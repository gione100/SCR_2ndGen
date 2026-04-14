PROGRAM SealingProcess
VAR
	iLeftTime :UDINT:= 0;
	PDTLowCount:UINT:=0;
(*	lBlowerRuningTime:UINT:=0;*)
	rXFD_Fan_Inlet_VVSetpos: REAL;(*%*)
	rXFD_Fan_Outlet_VVSetpos: REAL;(*%*)
	ubackup1_time: UINT:=10;(*min*)
	ubackup2_time: UINT:=10;(*min*)
	iRTV_PDTReferenc4Sealing:INT:=12; (*mbar*)
	RTV_PDT_OverPressure_cnt: UINT;

	RTV_before: REAL;
	test1: REAL;
	test2: REAL;
	test_RSV_VV: BOOL;
	test_RBV_VV: BOOL;
	RTVCmdPosition: REAL;
	test_RTVCmd: BOOL;
	test_RTV_VV: REAL;
	test3: INT;
	PDTLowCount2: UINT;
	lBlowerRuningTime:UINT;
	Safety_RTV_position1: BOOL;
	Safety_RTV_position2: BOOL;
	RTV_PDT_OverPressure_cnt1: UINT;
	RTV_PDT_OverPressure_cnt2: UINT;
	uiRTVPDTHI_alarm_cnt: UINT;
	now_time: UDINT;
END_VAR
(*// Vent/Sealing stop check routine *)
	IF (iSealingState>1 AND iSealingState  < 30) THEN
	 	IF ( ( blower.iReady=0)  OR ( blower.iCommonAlarm=1)  OR
			 ( iStatusActive.Bits.ExtVVReady=0) OR (LP.Ext_Valve_Sys_Ready.PV=0) OR
			 ( iRegenerationEnable=1)
			) THEN
			IF ( iFlushingEnable=0) THEN
				 iSealingState := 30;
				 iSealingCnt:=0;
			END_IF
		END_IF
		IF ( ercs.iEngageSCR=1) AND ( ams.iLowSulfurSupplied =1) THEN
				IF ( iFlushingEnable=0) THEN
					 iSealingState := 30;
					 iSealingCnt:=0;
				END_IF;
		END_IF;
		IF ( ams.iMERunning=0)  THEN
			 iSealingState := 30;
			 iSealingCnt:=0;
		END_IF;
		IF (fVentingEnable) THEN
			 iSealingState := 30;
			 iSealingCnt:=0;
		END_IF;
		IF (LP.RTV_PDT.LL) THEN
			iSealingState := 30;
			 iSealingCnt:=0;
		END_IF;
	END_IF;

(*safety code: RTV PDT check*)
	IF (LP.RTV_PDT.HH) THEN (*PDT for safety*)(*Added mjkim 20191015*)
		Safety_RTV_position1:=TRUE;
	ELSIF (LP.RTV_PDT.HI) THEN
		Safety_RTV_position2:=TRUE;
	END_IF
(*safety code: RTV HIHI*)
	IF(Safety_RTV_position1= TRUE)THEN
		RTV.CmdPositionAuto :=10; (*RTV open 10%*)
		RTV_PDT_OverPressure_cnt1:=RTV_PDT_OverPressure_cnt1+1;
		IF (RTV_PDT_OverPressure_cnt1>5*uSeqTick) THEN
			 RTV.CmdPositionAuto :=0;
			 Safety_RTV_position1:=FALSE;
		END_IF;
	ELSE
		RTV_PDT_OverPressure_cnt1:=0;
		RTV.CmdPositionAuto :=0;
	END_IF
(*safety code: RTV Hi*)
	IF(Safety_RTV_position2= TRUE)THEN
		RTV.CmdPositionAuto :=10; (*RTV open 10%*)
		RTV_PDT_OverPressure_cnt2:=RTV_PDT_OverPressure_cnt2+1;
		IF (RTV_PDT_OverPressure_cnt2>5*uSeqTick) THEN
			 RTV.CmdPositionAuto :=0;
			 Safety_RTV_position2:=FALSE;
		END_IF;
	ELSE
		RTV_PDT_OverPressure_cnt2:=0;
		RTV.CmdPositionAuto :=0;
	END_IF

(*safety code: burner FO pump*)
	IF (  LP_BURNER.Burner_Allowed.VAL =0) AND ( HmiCmdOperation.Bits.BurnerManual=0) THEN
		 BurnerFORunStop :=0;
	END_IF;

(* LP.RBV_Open_Cmd.AV:=0;(*RBV open*)*)
 (* RBV.oValveCmdAuto:=OPEN;  *)
 iSealingCnt:= iSealingCnt+1;
 iStatusActive.Bits.HeatingEGActive:=0;
	CASE  iSealingState OF
(*  Sealing Start Process *)
		0: 	iStatus.Data:= stSealing;
(*inital*)
			 bBlowerFlow_fPIDEnable :=0;
			bBlower_fPIDEnable:=0;
			iStatusActive.Bits.SealingActive:=0;
			iVentingState :=0;
			iVentingCnt:=0;
			PDTLowCount:=0;
			iLeftTime :=0;
			lBlowerRuningTime:=0;
(*for safety*)
			bDosingSafetyCheck:=0;
			IF ( bCoolingEnabled=1) THEN
				IF ( iFlushingEnable=0) THEN
					 iCoolingState :=30;
					 iCoolingCnt:=0;
				ELSE
					 bCoolingEnabled:=0;
					 iCoolingState :=0;
					 iCoolingCnt:=0;
				END_IF;
			END_IF
			IF ( iSealingCnt> 1* uliTick100ms) THEN
				 iSealingState := iSealingState+1;
					 iSealingCnt:=0;
			END_IF
(* Bypass VV check for venting  //////////////////////////////////////////////////*)
		1:	 iStatus.Data:= stSealing;
(*Set RBV open*)
			RBV.oValveCmdAuto:= OPEN;
			IF ( iSealingCnt> 1* uliTick100ms) THEN
				 iSealingState := iSealingState+1;
					 iSealingCnt:=0;
			END_IF
		2:	 iStatus.Data:= stSealing;
(*Check RBV open*)
			IF (  DI_0.Bits.RBV_Open =1) THEN
				  	iSealingState := iSealingState+1;
					iSealingCnt:=0;
(*Wait RBV operating time*)
			ELSE
				IF ( iSealingCnt>  (stOpTime.RBV)* uliTick100ms) THEN
					 iSealingState := 30;
					 iSealingCnt:=0;
				END_IF
			END_IF
		3:  iStatus.Data:= stSealing;
(*Set EGB_BV full open with EGB*)
			EGB_BV.CmdPositionAuto :=100.0;
			IF ( iSealingCnt>  1* uliTick100ms) THEN
				iSealingState := iSealingState+1;
				iSealingCnt:=0;
			END_IF

		4:  iStatus.Data:= stSealing;
(*check EGB_BV full open with EGB*)
			IF ( LP.EGB_Feedback.PV >= 90.0) THEN
					 iSealingState := iSealingState+1;
					iSealingCnt:=0;
			END_IF
			IF ( iSealingCnt>  stOpTime.EGB_BV * uliTick100ms) THEN
				 	iSealingState := 30;
					iSealingCnt:=0;
			END_IF
		5:		 iStatus.Data:= stSealing;
(*Set EGB-SV close*)
			IF ( stControlParam.Bits.WithEGB) THEN
				EGB_SV.oValveCmdAuto:= CLOSE;
				IF ( iSealingCnt>  1 * uliTick100ms) THEN
					 	iSealingState := iSealingState+1;
						iSealingCnt:=0;
				END_IF
			ELSE
				 iSealingState := iSealingState+1;
				iSealingCnt:=0;
			END_IF

		6:		 iStatus.Data:= stSealing;
(*Check EGB-SV close*)
			IF ( stControlParam.Bits.WithEGB) THEN
				IF ( DI_0.Bits.EGB_SV_Close=TRUE ) THEN
					 	iSealingState := iSealingState+1;
						iSealingCnt:=0;
				END_IF
	
				IF ( iSealingCnt>  stOpTime.EGB_BV * uliTick100ms) THEN
						iSealingState := 30;
						iSealingCnt:=0;
				END_IF
			ELSE
				 iSealingState := iSealingState+1;
				iSealingCnt:=0;
			END_IF

		7:		 iStatus.Data:= stSealing;
(*Set BSV close*)
			 BSV.CmdPositionAuto :=0.0;
			IF ( iSealingCnt> 1* uliTick100ms) THEN
					iSealingState := iSealingState+1;
					iSealingCnt:=0;
			END_IF
		8:		 iStatus.Data:= stSealing;
(*Check BSV close*)
			IF (LP.BSV_Feedback.PV<=10 ) THEN
				 	iSealingState := iSealingState+1;
					iSealingCnt:=0;
			END_IF

			IF ( iSealingCnt>  stOpTime.EGB_BV * uliTick100ms) THEN
					iSealingState := 30;
					iSealingCnt:=0;
			END_IF

		9:	 iStatus.Data:= stSealing;
(*Set RSV close*)
			RSV.oValveCmdAuto:= CLOSE;
			IF ( iSealingCnt> 1* uliTick100ms) THEN
				 iSealingState := iSealingState+1;
				 iSealingCnt:=0;
			END_IF

		10:	 iStatus.Data:= stSealing;
(*Check RSV close*)
			IF (  DI_0.Bits.RSV_Close =1) THEN
				 iSealingState := iSealingState+1;
					 iSealingCnt:=0;
			END_IF

			IF ( iSealingCnt>  stOpTime.RSV* uliTick100ms) THEN
				  iSealingState := 30;
				 iSealingCnt:=0;
			END_IF

		11:   iStatus.Data:= stSealing;
(*Set RTV valve 0% close*)
				RTV.CmdPositionAuto :=0.0;
				IF ( iSealingCnt> 1* uliTick100ms) THEN
					 iSealingState := iSealingState+1;
					 iSealingCnt:=0;
				END_IF
		12:   iStatus.Data:= stSealing;
(*check RSV valve <= 10%*)
				IF ( iSealingCnt>  stOpTime.RTV* uliTick100ms) THEN
					 iSealingState :=30;
					 iSealingCnt:=0;
				END_IF

				IF (( LP.RTV_Feedback.PV) <= 10) THEN
					 iSealingState := iSealingState+1;
					 iSealingCnt:=0;
				END_IF


	(*------------------------*)
	(*  Sealing Run Process *)
	(*------------------------*)
		13:	 iStatus.Data:= stSealing;
(*Check option blower continue   *)
			iStatusActive.Bits.SealingActive:=1;
			IF ( stControlParam.Bits.SealingBlowerEnable=1) THEN
					 iSealingState := 17; (*jump blower run case*)
					 iSealingCnt:=0;
			ELSE
					 iSealingState := iSealingState+1;
					 iSealingCnt:=0;
			END_IF

		14:	 iStatus.Data:= stSealing;
			IF ( stControlParam.Bits.SealingBlowerEnable=1) THEN
				 	iSealingState := 17;
					 iSealingCnt:=0;
			ELSE
				  LP_BURNER.Blower_Allowed.AV :=0;
				  blower.oOutValue :=0;
				  bBlower_fPIDEnable:=0;
			 	IF ( iSealingCnt>  1* uliTick100ms) THEN
					 iSealingState := iSealingState+1;
					 iSealingCnt:=0;
				 END_IF
			END_IF;

		15:	 iStatus.Data:= stSealing;
			 IF ( stControlParam.Bits.SealingBlowerEnable=1) THEN
					iSealingState := 17;
					iSealingCnt:=0;
			 ELSE
				 BTV.oValveCmdAuto := CLOSE;
				 ASV.oValveCmdAuto:= CLOSE;

				IF (DI_0.Bits.ASV_Close =1 AND DI_0.Bits.BTV_Close =1) THEN
					 iSealingState := iSealingState+1;
					 iSealingCnt:=0;
				END_IF
				IF ( iSealingCnt>  stOpTime.BTV* uliTick100ms) THEN
					 iSealingState :=30;
					 iSealingCnt:=0;
				END_IF
				IF ( iSealingCnt>  stOpTime.ASV* uliTick100ms) THEN
					 iSealingState :=30;
					 iVentingCnt:=0;
				END_IF
			 END_IF;
		16:	 iStatus.Data:= stSealing;
(*check RTV PDT <=low +3*)
			IF ( stControlParam.Bits.SealingBlowerEnable=1) THEN
					iSealingState := 17;
					iSealingCnt:=0;
			ELSIF ( LP.RTV_PDT.PV <=  (LP.RTV_PDT.VLO+3)) THEN
					 iSealingState := iSealingState+1;
					 iSealingCnt:=0;
			END_IF

		17: 	 iStatus.Data:= stSealing;
(*set blower sealing Hz*)
			 blower.oOutValue := rhmiCalParameter.BlowerReferenc4Sealing;
			IF ( iSealingCnt> 1* uliTick100ms) THEN
				 iSealingState := iSealingState+1;
				 iSealingCnt:=0;
			END_IF
		18: 	 iStatus.Data:= stSealing;
(*Set blower allowed on*)
			 LP_BURNER.Blower_Allowed.AV :=1;
			IF ( iSealingCnt> 1* uliTick100ms) THEN
				 iSealingState := iSealingState+1;
				 iSealingCnt:=0;
			END_IF
		19: 	 iStatus.Data:= stSealing;
(*Check  blower run and over 10Hz *)
			IF ( DI_2.Bits.BlowerRunning =1) AND ( LP_BURNER.Blower_Feedback.PV >= 10.0) THEN
				 iSealingState := iSealingState+1;
				 iSealingCnt:=0;
			END_IF

			IF ( iSealingCnt>  stOpTime.Blower* uliTick100ms) THEN
				 iSealingState := 30;
				 iSealingCnt:=0;

			END_IF
		20:  iStatus.Data:= stSealing;
(*Set BTV open*)
			BTV.oValveCmdAuto:= OPEN;
			IF ( iSealingCnt> 1* uliTick100ms) THEN
			 	  iSealingState := iSealingState+1;
				 iSealingCnt:=0;
			END_IF

		21:	 iStatus.Data:= stSealing;
(*check BTV open *)
			IF (  DI_0.Bits.BTV_Open =1) THEN
				 iSealingState := iSealingState+1;
				 iSealingCnt:=0;
			END_IF
	    	IF ( iSealingCnt>  stOpTime.BTV* uliTick100ms) THEN
				 iSealingState :=30;
				 iSealingCnt:=0;
			END_IF

		22: 	 iStatus.Data:= stSealing;
(*	Set ASV Open  *)
			 ASV.oValveCmdAuto:= OPEN;
			IF ( iSealingCnt>1* uliTick100ms) THEN
			 	  iSealingState := iSealingState+1;
				 iSealingCnt:=0;
			END_IF

		23:		 iStatus.Data:= stSealing;
(*Check ASV open*)
			IF (  DI_0.Bits.ASV_Open =1) THEN
				 iSealingState := iSealingState+1;
				 iSealingCnt:=0;
			END_IF
			IF ( iSealingCnt>  stOpTime.ASV* uliTick100ms) THEN
				 iSealingState :=30;
				 iVentingCnt:=0;
			END_IF
		24: 	 iStatus.Data:= stSealing;
			IF ( stControlParam.Bits.SealingBlowerEnable=0) THEN
				iLeftTime:=(( stVentParam.BlowerOnTime)*60* uliTick100ms);
				IF ( iSealingCnt>1* uliTick100ms) THEN
			 	  	iSealingState := iSealingState+1;
				 	iSealingCnt:=0;
				END_IF
			ELSIF ( iSealingCnt>10* uliTick100ms) THEN
			 	  iSealingState := iSealingState+1;
				 iSealingCnt:=0;
			END_IF

		25: 	 iStatus.Data:= stSealing;
(*blower PID control on*)
			bBlower_fPIDEnable:=1;
			IF ( stControlParam.Bits.SealingBlowerEnable=0) THEN
				iLeftTime:= (( stVentParam.BlowerOnTime)*60* uliTick100ms )+ (now_time-seccountup)*uliTick100ms;
(*when the option " blower continue" is off in sealing, seaing stop after 30min *)
					 IF ( iLeftTime= 0) THEN
				 	  	iSealingState := 30;
					 	iSealingCnt:=0;
					END_IF
			END_IF

(*  Sealing Stop Process *)
		30:iStatus.Data:= stSealing;
			iLeftTime :=0;
			iStatusActive.Bits.SealingActive:=0;
			 bBlower_fPIDEnable:=0;
(*set ASV close*)
			ASV.oValveCmdAuto:= CLOSE;
			IF ( iSealingCnt>  1* uliTick100ms) THEN
				 iSealingState := iSealingState+1;
				 iSealingCnt:=0;
			END_IF
		31:iStatus.Data:= stSealing;
(*check ASV close*)
			IF ( iSealingCnt>  stOpTime.ASV* uliTick100ms) THEN
				 iSealingState := iSealingState+1;
				 iSealingCnt:=0;
			END_IF
			IF (  DI_0.Bits.ASV_Close =1) THEN
				 iSealingState := iSealingState+1;
				 iSealingCnt:=0;
			END_IF
		32: iStatus.Data:= stSealing;
(*Set Blower off*)
				bBlower_fPIDEnable:=0;
				LP_BURNER.Blower_Allowed.AV :=0;
			 	blower.oOutValue :=0;
				IF ( iSealingCnt>  1* uliTick100ms) THEN
					 iSealingState := iSealingState+1;
					 iSealingCnt:=0;
				END_IF
		33: iStatus.Data:= stSealing;
(*check blower run off*)
			IF(DI_2.Bits.BlowerRunning =FALSE OR LP_BURNER.Blower_Feedback.PV <=15.0 )THEN
				 iSealingState := iSealingState+1;
				 iSealingCnt:=0;
			END_IF
			IF ( iSealingCnt>  stOpTime.Blower* uliTick100ms) THEN
					 iSealingState := iSealingState+1;
				 iSealingCnt:=0;
			END_IF

		34: iStatus.Data:= stSealing;
(*Set BTV close*)
			 BTV.oValveCmdAuto := CLOSE;
			IF ( iSealingCnt>  1* uliTick100ms) THEN
				 iSealingState := iSealingState+1;
				 iSealingCnt:=0;
			END_IF
		35:iStatus.Data:= stSealing;
(*check BTV close*)
			IF ( iSealingCnt>  stOpTime.BTV* uliTick100ms) THEN
				 iSealingState := iSealingState+1;
				 iSealingCnt:=0;
			END_IF
			
			IF (  DI_0.Bits.BTV_Close =1) THEN
				 iSealingState := iSealingState+1;
				 iSealingCnt:=0;
			END_IF

		36: iStatus.Data:= stSealing;
(*Set RTV valve 0% close*)
			RTV.CmdPositionAuto :=0.0;
			IF ( iSealingCnt> 1* uliTick100ms) THEN
				 iSealingState := iSealingState+1;
				 iSealingCnt:=0;
			END_IF
		37:   iStatus.Data:= stSealing;
(*check RSV valve <= 10%*)
			IF ( iSealingCnt>  stOpTime.RTV* uliTick100ms) THEN
				 iSealingState :=iSealingState+1;
				 iSealingCnt:=0;
			END_IF
			IF (( LP.RTV_Feedback.PV) <= 10) THEN
				 iSealingState := iSealingState+1;
				 iSealingCnt:=0;
			END_IF
		38:
(*check status for next step process*)
			IF (iRegenerationEnable=1) THEN
				MainStatus := stRegeneration;
				iRegenerationState :=0;
				iRegenerationCnt:=0;
			ELSE
				IF ( ( ams.iMERunning=1)) THEN
					 MainStatus :=  stReady;
					 iSealingState := 0;
					 iSealingCnt:=0;
				ELSE
					 MainStatus := stPrepare_Ready;
					 iSealingState := 0;
					 iSealingCnt:=0;
				END_IF;
			END_IF;
END_CASE

	IF (iLeftTime <= 0) THEN
		iLeftTime:=0;
	END_IF
 	sdtRemainTime:=CNT_TO_SDT(iLeftTime);
	LP.PROCESS_SCR.iSealingTime:=	iLeftTime;







END_PROGRAM