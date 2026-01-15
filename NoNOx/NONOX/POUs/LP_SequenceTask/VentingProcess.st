PROGRAM VentingProcess
VAR
	rBlowerMinSpeed:REAL:=5.0;
	rDeltaBlowerSpeed:REAL:=1;
	iLeftTime :UDINT:= 0;
	RTVCmdPosition:REAL:=35.0;
	now_time: UDINT;
END_VAR
 iVentingCnt:= iVentingCnt+1;
(* Vent/Sealing stop condition check routine  *)
IF ( iVentingState  > 1 AND iVentingState  < 30) THEN
	IF (( blower.iReady=0)  OR ( blower.iCommonAlarm=1)  OR
		(LP.Ext_Valve_Sys_Ready.PV=0) OR ( iStatusActive.Bits.ExtVVReady=0) OR ( iRegenerationEnable=1)) THEN
		IF ( iFlushingEnable=0) THEN
			 iVentingState := 30;
			 iVentingCnt:=0;
		END_IF
	END_IF

	IF ( ercs.iEngageSCR=1) AND ( ams.iLowSulfurSupplied) THEN
		IF ( iFlushingEnable=0) THEN
			 iVentingState := 30;
			 iVentingCnt:=0;
		END_IF;
	END_IF;

	IF ( ams.iMERunning=0) THEN
		IF  (( fVentingEnable=0) AND ( iFlushingEnable=0)) THEN
			 iVentingState := 30;
			 iVentingCnt:=0;
		END_IF;
	END_IF;

	IF( fVentingEnable=0) AND ( LP.PROCESS_SCR.bVentingManStop=1) THEN
(*	IF( LP.PROCESS_SCR.bVentingManStop=1) THEN*)
			 iVentingState := 30;
			 iVentingCnt:=0;
	END_IF;
END_IF;

IF (  LP_BURNER.Burner_Allowed.AV =0) AND ( HmiCmdOperation.Bits.BurnerManual=0) THEN
	 BurnerFORunStop :=0;
END_IF;
LP.Standby_Heat_Ready_AMS.AV:=0;
iStatusActive.Bits.HeatingEGActive:=0;
(*LP.RBV_Open_Cmd.AV:=0;(*RBV open*)*)
(* RBV.oValveCmdAuto:=OPEN;  *)
CASE  iVentingState OF
(*  venting Start Process ////////////////////////////////////////////////////////*)
		0:  iStatus.Data:= stVenting; (*// OP Status display  *)
			iSealingState:=0;
			iStatusActive.Bits.VentingActive:=0;
			BSV.fPIDEnable:=0;
			EGB_BV.fPIDEnable:=0;
			bDosingSafetyCheck:=0;
(*  Safety code for cooling enabled *)
			IF ( bCoolingEnabled) THEN
				IF ( iFlushingEnable=0) THEN
					 iCoolingState :=30;
					 iCoolingCnt:=0;
				ELSE
					 bCoolingEnabled:=0;
					 iCoolingState :=0;
					 iCoolingCnt:=0;
				END_IF;
			END_IF;

			IF ( iVentingCnt> 1* uliTick100ms) THEN
				 iVentingState := iVentingState+1;
				 iVentingCnt:=0;

			END_IF
(* Bypass VV check for venting  //////////////////////////////////////////////////*)
		1:	 iStatus.Data:= stVenting;
(*Set RBV open*)
			RBV.oValveCmdAuto:= OPEN;
			IF ( iVentingCnt> 1* uliTick100ms) THEN
				 iVentingState := iVentingState+1;
				 iVentingCnt:=0;
			END_IF
		2:	 iStatus.Data:= stVenting;
(*Check RBV open*)
			IF (  DI_0.Bits.RBV_Open =1) THEN
				 iVentingState := iVentingState+1;
				 iVentingCnt:=0;
(*Wait RBV operating time*)
			ELSE
				IF ( iVentingCnt>  (stOpTime.RBV)* uliTick100ms) THEN
					 iVentingState :=30;
					 iVentingCnt:=0;
				END_IF
			END_IF
		3:  iStatus.Data:= stVenting;
(*Set EGB_BV full open with EGB*)
			EGB_BV.CmdPositionAuto :=100.0;
			IF ( iVentingCnt>  1* uliTick100ms) THEN
				 iVentingState :=iVentingState+1;
				 iVentingCnt:=0;
			END_IF

		4:  iStatus.Data:= stVenting;
(*check EGB_BV full open with EGB*)
			IF ( LP.EGB_Feedback.PV >= 90.0) THEN
				 iVentingState := iVentingState+1;
				 iVentingCnt:=0;
			END_IF
			IF ( iVentingCnt>  stOpTime.EGB_BV * uliTick100ms) THEN
				 iVentingState :=30;
				 iVentingCnt:=0;
			END_IF
		5:		 iStatus.Data:= stVenting;
(*Set EGB-SV close*)
			EGB_SV.oValveCmdAuto:= CLOSE;
			IF ( iVentingCnt>  1 * uliTick100ms) THEN
				 iVentingState :=iVentingState+1;
				 iVentingCnt:=0;
			END_IF

		6:		 iStatus.Data:= stVenting;
(*Check EGB-SV close*)
			IF ( DI_0.Bits.EGB_SV_Close=TRUE ) THEN
				 iVentingState := iVentingState+1;
				 iVentingCnt:=0;
			END_IF

			IF ( iVentingCnt>  stOpTime.EGB_BV * uliTick100ms) THEN
				 iVentingState :=30;
				 iVentingCnt:=0;
			END_IF

		7:		 iStatus.Data:= stVenting;
(*Set BSV close*)
			 BSV.CmdPositionAuto :=0.0;
			IF ( iVentingCnt> 1* uliTick100ms) THEN
				 iVentingState := iVentingState+1;
				 iVentingCnt:=0;
			END_IF
		8:		 iStatus.Data:= stVenting;
(*Check BSV close*)
			IF (LP.BSV_Feedback.PV<=10 ) THEN
				 iVentingState := iVentingState+1;
				 iVentingCnt:=0;
			END_IF

			IF ( iVentingCnt>  stOpTime.EGB_BV * uliTick100ms) THEN
				 iVentingState :=30;
				 iVentingCnt:=0;
			END_IF

		9:	 iStatus.Data:= stVenting;
(*Set RSV close*)
			RSV.oValveCmdAuto:= CLOSE;
			IF ( iVentingCnt> 1* uliTick100ms) THEN
				 iVentingState := iVentingState+1;
				 iVentingCnt:=0;
			END_IF

			IF ( stControlParam.Bits.WithEGB) THEN
				IF ( iFlushingEnable=0) THEN
					IF(  EGB_SV.iValveOpen) THEN
						 EGB_SV.oValveCmdAuto:=0;
					END_IF
				END_IF;
			END_IF;

		10:	 iStatus.Data:= stVenting;
(*Check RSV close*)
			IF (  DI_0.Bits.RSV_Close =1) THEN
				 iVentingState := iVentingState+1;
				 iVentingCnt:=0;
			END_IF

			IF ( iVentingCnt>  stOpTime.RSV* uliTick100ms) THEN
				 iVentingState :=30;
				 iVentingCnt:=0;
			END_IF


 (*  venting Start Process ////////////////////////////////////////////////////////*)

		11: 	 iStatus.Data:= stVenting;
(* Set RTV to RTV Vent ref  *)

			RTV.CmdPositionAuto :=RTVCmdPosition;

			IF ( iVentingCnt> 1* uliTick100ms) THEN
			 	 iVentingState := iVentingState+1;
				 iVentingCnt:=0;
			END_IF
		12:	 iStatus.Data:= stVenting;
(*  Check RTV  target position  *)
			IF ( ABS( LP.RTV_Feedback.PV - LP.RTV_Setpoint.PV )<=10.0) THEN
				 iVentingState := iVentingState+1;
				 iVentingCnt:=0;
			END_IF
			IF ( iVentingCnt>  stOpTime.RTV* uliTick100ms) THEN
				 iVentingState :=30;
				 iVentingCnt:=0;
			END_IF

		13:	 iStatus.Data:= stVenting;
(*Set Hz blower for venting*)
			IF ( DI_2.Bits.BlowerRunning =FALSE) THEN
				IF ( LP_BURNER.Blower_Feedback.PV >=rBlowerMinSpeed) THEN
(*				IF ( aiBlowSpeed.rAIValue>rBlowerMinSpeed) THEN  *)
					IF ( iVentingCnt> stOpTime.Blower* uliTick100ms) THEN  (* // wait 3 min for blower stop  *)
						 iVentingState := iVentingState+1;
						 iVentingCnt:=0;
						 blower.oOutValue := rhmiCalParameter.BlowerReferenc4Venting; 
					END_IF;
				ELSE
					 blower.oOutValue := rhmiCalParameter.BlowerReferenc4Venting;
					(* // wait blower is ready to op.  *)  
					IF ( iVentingCnt> 1* uliTick100ms) THEN  (* // wait 1 sec  *)
						 iVentingState := iVentingState+1;
						 iVentingCnt:=0;
					END_IF;

				END_IF;
			ELSE
				(* //  if blower is running then change blower speed as slower as possible 
					  //100 vent/sealing 40Hz  *) 
				IF ( blower.oOutValue > rhmiCalParameter.BlowerReferenc4Venting) THEN
					 blower.oOutValue := blower.oOutValue- rDeltaBlowerSpeed;
					IF ( blower.oOutValue < rhmiCalParameter.BlowerReferenc4Venting) THEN
						 blower.oOutValue:= rhmiCalParameter.BlowerReferenc4Venting;
						 iVentingState := iVentingState+1;
						 iVentingCnt:=0;
					END_IF
				ELSIF ( blower.oOutValue < rhmiCalParameter.BlowerReferenc4Venting) THEN
					 blower.oOutValue := blower.oOutValue + rDeltaBlowerSpeed;

					IF ( blower.oOutValue > rhmiCalParameter.BlowerReferenc4Venting) THEN
						 blower.oOutValue := rhmiCalParameter.BlowerReferenc4Venting;
						 iVentingState := iVentingState+1;
						 iVentingCnt:=0;
					END_IF
				ELSE	(*  Safety code for venting holding  *)
	 					iVentingState := iVentingState+1;
						iVentingCnt:=0;
				END_IF
			END_IF;

		14:	 iStatus.Data:= stVenting;
(* Set blower run command    *)
			LP_BURNER.Blower_Allowed.AV :=1;
			IF ( iVentingCnt>  stOpTime.Blower* uliTick100ms) THEN
			(*	ioFault1.Data.15:= ioFault1.Bits.Blower_Fault:=1;  *)
				 iVentingState :=30;
				 iVentingCnt:=0;
				iofault2.Bits.Blower_Minor_Alarm:=1;
			END_IF

			IF ( DI_2.Bits.BlowerRunning =1) AND ( LP_BURNER.Blower_Feedback.PV >= 10.0) THEN
				 iVentingState := iVentingState+1;
				 iVentingCnt:=0;
				 eventList2.Bits.BlowingRunning:=1;
			END_IF
		15:  iStatus.Data:= stVenting;
(*Set BTV open*)
			BTV.oValveCmdAuto:= OPEN;
			IF ( iVentingCnt> 1* uliTick100ms) THEN
			 	 iVentingState := iVentingState+1;
				 iVentingCnt:=0;
			END_IF

		16:	 iStatus.Data:= stVenting;
(*check BTV open *)
			IF (  DI_0.Bits.BTV_Open =1) THEN
				 iVentingState := iVentingState+1;
				 iVentingCnt:=0;
			END_IF
	    	IF ( iVentingCnt>  stOpTime.BTV* uliTick100ms) THEN
				 iVentingState :=30;
				 iVentingCnt:=0;
			END_IF

		17: 	 iStatus.Data:= stVenting;
(*	Set ASV Open  *)
			 ASV.oValveCmdAuto:= OPEN;

			IF ( iVentingCnt>1* uliTick100ms) THEN
			 	 iVentingState := iVentingState+1;
				 iVentingCnt:=0;
			END_IF

		18:		 iStatus.Data:= stVenting;
(*Check ASV open*)
			IF (  DI_0.Bits.ASV_Open =1) THEN
				 iVentingState := iVentingState+1;
				 iVentingCnt:=0;
			END_IF
			IF ( iVentingCnt>  stOpTime.ASV* uliTick100ms) THEN
				 iVentingState :=30;
				 iVentingCnt:=0;
			END_IF
		19:		 iStatus.Data:= stVenting;
(* set venting time *)

			iLeftTime:=(( stVentParam.VentTimeDelay1+ stVentParam.MinVentTime4Flushing)*60* uliTick100ms);
			IF ( iVentingCnt>  1* uliTick100ms) THEN
				 iVentingState :=iVentingState+1;
				 iVentingCnt:=0;
				 now_time:= seccountup;
			END_IF

(*  venting Run Process ///////////////////////////////////////////////////////////////*)
		(* // wait for vening during 10 min(default)  *)
		20:	 iStatus.Data:= stVenting;
			iStatusActive.Bits.VentingActive:=1;
			(*wait for minimum venting time 5min*)
			iLeftTime:= ((stVentParam.MinVentTime4Flushing + stVentParam.VentTimeDelay1)*60* uliTick100ms)+ (now_time-seccountup)*uliTick100ms;

			IF ( iLeftTime<=  (stVentParam.VentTimeDelay1 )*60* uliTick100ms) THEN
				 iVentingState := iVentingState+1;
				 iVentingCnt:=0;
				now_time:= seccountup;
				IF ( fVentingEnable) THEN
					 fVentingEnable:=0;
				END_IF;
			END_IF


		21:	 iStatus.Data:= stVenting; (*wait for extra venting time*)

	  		iLeftTime:= ((stVentParam.VentTimeDelay1)*60* uliTick100ms )+ (now_time-seccountup)*uliTick100ms;
			IF ( iLeftTime= 0) THEN
				 iVentingState := 30;
				 iVentingCnt:=0;
			END_IF


(*  venting Stop Process ///////////////////////////////////////////////////////////////*)
		30:iStatus.Data:= stVenting;
			iStatusActive.Bits.VentingActive:=0;
			iLeftTime:=0;
			IF ( LP_BURNER.Blower_Feedback.PV > rhmiCalParameter.BlowerReferenc4Sealing) THEN
(*				 blower.oOutValue := blower.oOutValue- rDeltaBlowerSpeed;*)
				blower.oOutValue :=rhmiCalParameter.BlowerReferenc4Sealing;
				IF ( blower.oOutValue <= rhmiCalParameter.BlowerReferenc4Sealing) THEN
					 blower.oOutValue:= rhmiCalParameter.BlowerReferenc4Sealing;
					 iVentingState := iVentingState+1;
					 iVentingCnt:=0;
				END_IF;
			ELSE
					 iVentingState := iVentingState+1;
					 iVentingCnt:=0;
			END_IF;
(*Set ASV close*)
			ASV.oValveCmdAuto:= CLOSE;
			IF ( iVentingCnt>  uliTick100ms) THEN
			 	 iVentingState := iVentingState+1;
				 iVentingCnt:=0;
			END_IF

			IF ( fVentingEnable) THEN
				 fVentingEnable:=0;
			END_IF;
		31:	 iStatus.Data:= stVenting;
(* // Check for ASV Cloe  *)
			IF (  DI_0.Bits.ASV_Close =1) THEN
				 ASV.fValveStatus.Bits.OP_flag :=0;
				 iVentingState := iVentingState+1;
				 iVentingCnt:=0;
			END_IF
			IF ( iVentingCnt>  stOpTime.ASV* uliTick100ms) THEN
				 iVentingState := iVentingState+1;
				 iVentingCnt:=0;
			END_IF

		32:	 iStatus.Data:= stVenting;
(*Set BTV close*)
			 BTV.oValveCmdAuto := CLOSE;
			 BTV.fValveStatus.Bits.OP_flag:=1;
			IF ( iVentingCnt>  uliTick100ms) THEN
			 	 iVentingState := iVentingState+1;
				 iVentingCnt:=0;
			END_IF
		33:  iStatus.Data:= stVenting;
(*check BTV close*)
			IF (  DI_0.Bits.BTV_Close =1) THEN
				 iVentingState := iVentingState+1;
				 iVentingCnt:=0;
			END_IF
			IF ( iVentingCnt>  stOpTime.BTV* uliTick100ms) THEN
				 iVentingState := iVentingState+1;
				 iVentingCnt:=0;
			END_IF

		34:		iStatus.Data:= stVenting;
(*Set blower off *)
			  LP_BURNER.Blower_Allowed.AV :=0;
			  blower.oOutValue :=0;
			IF ( iVentingCnt>  uliTick100ms) THEN
			 	 iVentingState := iVentingState+1;
				 iVentingCnt:=0;
			END_IF

		35:	  	 iStatus.Data:= stVenting;
(*check blower stop*)
			IF ( iVentingCnt>  stOpTime.Blower* uliTick100ms) THEN

 				 iVentingState := iVentingState+1;
				 iVentingCnt:=0;
			END_IF
			IF ( LP_BURNER.Blower_Feedback.PV <=rBlowerMinSpeed) OR ( DI_2.Bits.BlowerRunning =0) THEN
				 iVentingState := iVentingState+1;
				 iVentingCnt:=0;
				 eventList2.Bits.BlowingStop:=1;
			END_IF

		36:		 iStatus.Data:= stVenting;
(*Set RTV 0%*)
			RTV.CmdPositionAuto :=0.0;
			IF ( iVentingCnt>  uliTick100ms) THEN
			 	 iVentingState := iVentingState+1;
				 iVentingCnt:=0;
			END_IF;	
		37:		 iStatus.Data:= stVenting;
(*Check RTV 0%*)
			IF ( ABS( LP.RTV_Feedback.PV - LP.RTV_Setpoint.PV )<=10.0) THEN
				 iVentingState := iVentingState+1;
				 iVentingCnt:=0;
			END_IF
			IF ( iVentingCnt>  stOpTime.RTV* uliTick100ms) THEN
				 iVentingState :=iVentingState+1;
				 iVentingCnt:=0;
			END_IF
		38:  iStatus.Data:= stVenting;
(*check mode Tier III/ TierII/ Regeneration*)

			IF ( iRegenerationEnable=1) THEN
(*regeneration mode -> regeneration*)
				 MainStatus := stRegeneration;
				 iRegenerationState :=0;
				 iRegenerationCnt:=0;
			ELSE
				IF (( ams.iMERunning=1)) THEN
					IF ( ercs.iEngageSCR=1 AND ams.iLowSulfurSupplied=1)THEN
(*engine run and engage scr on mode -> heating*)
						MainStatus := stHeatingEG;
						iHeatingEGState :=0;
						iHeatingEGCnt:=0;
					ELSE
(*engine run and engage scr off mode -> sealing*)
						 MainStatus :=  stSealing;
						 iSealingState := 0;
						 iSealingCnt:=0;
					END_IF
				ELSE
(*engine run off -> inital*)
					 MainStatus := stPrepare_Ready;
				END_IF;
			END_IF;

END_CASE

	IF (iLeftTime <= 0) THEN 
		iLeftTime:=0;
	END_IF
	 sdtRemainTime:=CNT_TO_SDT(iLeftTime);
	LP.PROCESS_SCR.iVentingTime:=	iLeftTime;
END_PROGRAM