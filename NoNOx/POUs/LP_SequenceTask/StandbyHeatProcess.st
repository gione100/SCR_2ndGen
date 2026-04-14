PROGRAM StandbyHeatProcess
VAR
	iLeftTime :UDINT:= 0;
	iTmpCnt2:INT:=0;
	lBurnerRunningTime :UDINT :=0 ;
	lStandbyHeatStableTime:UDINT:=0;
	rRTV_SetPOS:REAL:=7.0;
END_VAR
 	IF ( iStandbyHeatState>2 AND iStandbyHeatState <= 20) THEN
	(*// standby heat stop check 
	//	IF (( ercs.iEngageSCR=1) OR ( ams.iMERunning=1) OR ( blower.iReady=0) OR ( blower.iRunning=0) OR ( blower.iCommonAlarm=1) OR ( burner.iReady=0) OR ( burner.iRunning=0)  OR ( iStatusActive.Bits.ExtVVReady=0)) THEN
//		IF (( ercs.iEngageSCR=1) OR ( ams.iMERunning=1) OR ( blower.iReady=0) OR ( blower.iRunning=0)  OR ( burner.iReady=0) OR ( burner.iRunning=0)  OR ( iStatusActive.Bits.ExtVVReady=0)) THEN
		//	IF (( ercs.iEngageSCR=1) OR ( ams.iMERunning=1) OR ( blower.iReady=0) OR ( burner.iReady=0) OR ( iStatusActive.Bits.ExtVVReady=0)) THEN  *)
		IF (( ercs.iEngageSCR=1)
			OR ( ams.iMERunning=1)
			OR (LP.Ext_Valve_Sys_Ready.PV=0) OR (iStatusActive.Bits.ExtVVReady=0)
			 OR ( blower.iCommonAlarm=1) OR ( blower.iReady=0)
			OR ( burner.iCommonAlarm=1) OR ( burner.iReady=0)
		) THEN
		(*	// standby heat stop process  *)
				 iStandbyHeatState := 30;
				iStandbyHeatfault:=11;
				 iStandbyHeatCnt:=0;
				iTmpCnt2:=1223;
		END_IF
	END_IF

	IF ( iStandbyHeatState <=20) THEN
		IF ( al_LP_SystemAlarm.Bits.Emergency_Stop =1) THEN
			 iStandbyHeatState := 30;
			iStandbyHeatfault:=12;
			 iStandbyHeatCnt:=0;
		END_IF
	END_IF;

	IF ( DI_2.Bits.BurnerRunning =1) THEN
		lBurnerRunningTime:=lBurnerRunningTime+1;
	END_IF

	 iStandbyHeatCnt:= iStandbyHeatCnt+1;
	CASE  iStandbyHeatState OF
		0:
			iStatusActive.Bits.StandbyHeatActive:=0;
			iStandbyHeatfault:=0;
			iStatus.Data:= stStandbyHeat;
		 	BurnerFORunStop :=1;
			lStandbyHeatFailTime:=0;
			lStandbyHeatStableTime:=0;
			lBurnerRunningTime:=0;
			bDosingSafetyCheck:=0;
			iLeftTime:=0;

			IF ( iStandbyHeatCnt>1) THEN
				 iStandbyHeatState := iStandbyHeatState+1;
				 iStandbyHeatCnt:=0;
			END_IF
		1:  iStatus.Data:= stStandbyHeat;
			RTV.CmdPositionAuto :=rRTV_SetPOS;
			LP.Standby_Heat_Running_AMS.AV:=1;
			IF ( iStandbyHeatCnt>  stOpTime.RTV* uliTick100ms) THEN
				 iStatusActive.Bits.ExtVVReady :=0;
				 iStandbyHeatState := 30;
				 iStandbyHeatCnt:=0;
			END_IF

(*			IF ( ABS( RTV.iFeedbackPosition.rAIValue - RTV.oSetPosition.rAOValue )<10) THEN *)
			IF ( ABS( LP.RTV_Feedback.PV - LP.RTV_Setpoint.PV )<10.0) THEN
				 iStandbyHeatState := iStandbyHeatState+1;
				 iStandbyHeatCnt:=0;
			END_IF
		2: (* //soot blower start  *)
			 bSootBlowing:=1;
			 iStatus.Data:= stStandbyHeat;
			 blower.oOutValue := rhmiCalParameter.BlowerReferenc4StandbyHeat;
			IF ( iStandbyHeatCnt>1) THEN
				 iStandbyHeatState := iStandbyHeatState+1;
				 iStandbyHeatCnt:=0;
			END_IF

		3: 	 iStatus.Data:= stStandbyHeat;    
			IF ( iStandbyHeatCnt> 1) THEN
				 iStandbyHeatState := iStandbyHeatState+1;
				 iStandbyHeatCnt:=0;
			END_IF

		4:   iStatus.Data:= stStandbyHeat;
			 bSootBlowing:=1;
			  LP_BURNER.Blower_Allowed.AV :=1;
			IF ( iStandbyHeatCnt>1) THEN
				 iStandbyHeatState := iStandbyHeatState+1;
				 iStandbyHeatCnt:=0;	
			END_IF
		5:	  iStatus.Data:= stStandbyHeat;
			IF ( iStandbyHeatCnt>  stOpTime.Blower* uliTick100ms) THEN
			(*	ioFault1.Data.15:= ioFault1.Bits.Blower_Fault:=1;  *)
				 iStandbyHeatState := 30; 
				 iStandbyHeatCnt:=0;
			END_IF

(*			IF ( DI_2.Bits.BlowerRunning =1) AND ( aiBlowSpeed.rAIValue> 10.0) THEN *)
			IF ( DI_2.Bits.BlowerRunning =1) AND ( LP_BURNER.Blower_Feedback.PV > 10.0) THEN
				 iStandbyHeatState := iStandbyHeatState+1;
				 iStandbyHeatCnt:=0;
			END_IF
		6:    iStatus.Data:= stStandbyHeat;
			IF ( iStandbyHeatCnt>  1* uliTick100ms) THEN
				 iStandbyHeatState := iStandbyHeatState+1;
				 iStandbyHeatCnt:=0;

			END_IF
		7:   iStatus.Data:= stStandbyHeat;
			 BTV.oValveCmdAuto:=1;
			IF ( iStandbyHeatCnt>  stOpTime.BTV* uliTick100ms) THEN
				 iStandbyHeatState := 30;
				 iStandbyHeatCnt:=0;
			END_IF
			IF (  DI_0.Bits.BTV_Open =1) THEN
				 iStandbyHeatState := iStandbyHeatState+1;
				 iStandbyHeatCnt:=0;
				 eventList3.Bits.BTVOpen :=1;
			END_IF


		8:   iStatus.Data:= stStandbyHeat;
			IF ( iStandbyHeatCnt>1* uliTick100ms) THEN
				 iStandbyHeatState := iStandbyHeatState+1;
				 iStandbyHeatCnt:=0;
			END_IF


		9: 	  iStatus.Data:= stStandbyHeat;
			 ASV.oValveCmdAuto:=1;
			IF ( iStandbyHeatCnt>  stOpTime.ASV* uliTick100ms) THEN
				 iStandbyHeatState := 30;
				 iStandbyHeatCnt:=0;
			END_IF
			IF (  DI_0.Bits.ASV_Open =1) THEN
				 iStandbyHeatState := iStandbyHeatState+1;
				 iStandbyHeatCnt:=0;
			   	 bBlowerFlow_fPIDEnable:=1;
				 iBlowerPIDCnt:=0;
			END_IF
		10:	  iStatus.Data:= stStandbyHeat;
			IF ( iStandbyHeatCnt>5* uliTick100ms) THEN
				 iStandbyHeatState := iStandbyHeatState+1;
				 iStandbyHeatCnt:=0;
			END_IF

		11:  iStatus.Data:= stStandbyHeat;
			IF ( iStandbyHeatCnt>  1* uliTick100ms) THEN
				 iStandbyHeatState := iStandbyHeatState+1;
				 iStandbyHeatCnt:=0;
			END_IF

		12:  iStatus.Data:= stStandbyHeat;
			IF (ABS( rMassFlowRate- flowrateParam.MinFlowrate4BurnerStart)<1000.0) OR ( iStandbyHeatCnt> stStandbyHeatParam.FlowrateStableTimeDelay4Burner*10* uliTick100ms) THEN(*wait flowrate or 60*10sec=10min*)
					 iStandbyHeatState := iStandbyHeatState+1;
					 iStandbyHeatCnt:=0;
			 END_IF
			IF ( iStandbyHeatCnt>  stStandbyHeatParam.FlowrateStableTimeDelay4Burner* uliTick100ms) THEN
				 iStandbyHeatState := iStandbyHeatState+1;
				 iStandbyHeatCnt:=0;
			END_IF

		13:   iStatus.Data:= stStandbyHeat;
			 burner.oOutValue := BurnerSetPoint.BurnerTemp4StandbyHeat;
			 LP_UDC.Temp_For_Udc_Inlet_TP.VAL := LP_SET.BurnerSetPointArr[7].VAL   ;  	(* Temp. Condition for Dosing, UDC Inlet Temp is greater than 450,  *)

			IF ( iStandbyHeatCnt> 1* uliTick100ms) THEN
				 iStandbyHeatState := iStandbyHeatState+1;
				 iStandbyHeatCnt:=0;
			END_IF
		14:	  iStatus.Data:= stStandbyHeat;
(* 		// start burner on   *)
			 LP_BURNER.Burner_Allowed.AV :=1;
			IF ( iStandbyHeatCnt>  1) THEN
				 iStandbyHeatState := iStandbyHeatState+1;
				 iStandbyHeatCnt:=0;
			END_IF
		15:   iStatus.Data:= stStandbyHeat;
			IF ( iStandbyHeatCnt>  stOpTime.Burner* uliTick100ms) THEN
				 ioFault2.Bits.BurnerCommonAlarm:=1;
				 iStatusActive.Bits.ExtVVReady :=0;
				 iStandbyHeatState := 30;
				 iStandbyHeatCnt:=0;
			END_IF

			IF ( DI_2.Bits.BurnerRunning =1) THEN
				 iStandbyHeatState :=20;
				 iStandbyHeatCnt:=0;
				lBurnerRunningTime:=0;
				 bStandbyHeatRun:=1;
				StandbyHeatRunProcess.lBurnerRunningTime :=0;
			END_IF
		(* Standby Heat Run Process  *)	
		20:   iStatus.Data:= stStandbyHeat;	
			iLeftTime:=iLeftTime+1;
			IF ( DI_2.Bits.BurnerRunning =1) THEN
				iStatusActive.Bits.StandbyHeatActive:=1;
			ELSIF(al_LP_SystemAlarm.Bits.Burner_seq_fail=1)THEN
				 iStandbyHeatState :=30;
				 iStandbyHeatCnt:=0;
			END_IF

		(* Standby Heat Stop Process  *)
		30:  
			 iStatus.Data:= stStandbyHeat;
			 bStandbyHeatRun:=0;
			BurnerFORunStop:=0;
			 bBlowerFlow_fPIDEnable:=0;
(*			iLeftTime:=((1+ 120+5)* uliTick100ms);*)
			iLeftTime:=0;
			 LP.Standby_Heat_Running_AMS.AV :=0; (* // DO Standby Heat Running is off  *)
			IF ( iStandbyHeatCnt>  uliTick100ms) THEN
				 iStandbyHeatState := iStandbyHeatState+1;
				 iStandbyHeatCnt:=0;
			END_IF

		31:	 iStatus.Data:= stStandbyHeat;
			LP_BURNER.Burner_Allowed.AV :=0;
			 burner.oOutValue :=0;
			(*IF (iLeftTime>1) THEN
				iLeftTime:=iLeftTime-1;
			END_IF*)
			IF ( iStandbyHeatCnt>  stOpTime.Burner* uliTick100ms) THEN
			 	 ioFault2.Bits.BurnerCommonAlarm:=1;
				 iStatusActive.Bits.ExtVVReady :=0;
				 iStandbyHeatState := iStandbyHeatState+1;
				 iStandbyHeatCnt:=0;
			END_IF
			IF ( DI_2.Bits.BurnerRunning =0) THEN
				 iStandbyHeatState := iStandbyHeatState+1;;
				 iStandbyHeatCnt:=0;
				 eventList2.Bits.BurnerStop :=1;
			END_IF
			
		32: 	 iStatus.Data:= stStandbyHeat;
			(*IF (iLeftTime>1) THEN
				iLeftTime:=iLeftTime-1;
			END_IF*)
			IF ( iStandbyHeatCnt> 1) THEN
				 iStandbyHeatState := iStandbyHeatState+1;
				 iStandbyHeatCnt:=0;
			END_IF
		33:		 iStatus.Data:= stStandbyHeat;
			 ASV.oValveCmdAuto:=0;
			IF ( iStandbyHeatCnt>  stOpTime.ASV* uliTick100ms) THEN
				 iStandbyHeatState := iStandbyHeatState+1;
				 iStandbyHeatCnt:=0;
			END_IF
			IF (  DI_0.Bits.ASV_Close =1) THEN
				 iStandbyHeatState := iStandbyHeatState+1;
				 iStandbyHeatCnt:=0;
				 ASV.fValveStatus.Bits.OP_flag :=0;
			END_IF
		34: 	 iStatus.Data:= stStandbyHeat;
			IF ( iStandbyHeatCnt> 1) THEN
				 iStandbyHeatState := iStandbyHeatState+1;
				 iStandbyHeatCnt:=0;
			END_IF

(*  // blower off   *)
		35:	 iStatus.Data:= stStandbyHeat;
			  LP_BURNER.Blower_Allowed.AV :=0;  
			  blower.oOutValue :=0;
			(*IF (iLeftTime>1) THEN
				iLeftTime:=iLeftTime-1;
			END_IF*)
			IF ( iStandbyHeatCnt>  stOpTime.Blower* uliTick100ms) THEN
		(*		ioFault1.Data.15:= ioFault1.Bits.Blower_Fault:=1;  *)
				 iStatusActive.Bits.ExtVVReady :=0;
				 iStandbyHeatState := iStandbyHeatState+1;
				 iStandbyHeatCnt:=0;
			END_IF

			IF ( DI_2.Bits.BlowerRunning =0) THEN
				 iStandbyHeatState := iStandbyHeatState+1;
				 iStandbyHeatCnt:=0;
				 eventList2.Bits.BlowingStop :=1;
			END_IF
			
		36:		 iStatus.Data:= stStandbyHeat;
			IF ( iStandbyHeatCnt> 1) THEN
				 iStandbyHeatState := iStandbyHeatState+1;
				 iStandbyHeatCnt:=0;
			END_IF

		37: 	 iStatus.Data:= stStandbyHeat;
			 BTV.oValveCmdAuto:=0;
			IF ( iStandbyHeatCnt>  stOpTime.BTV* uliTick100ms) THEN
				 iStandbyHeatState := iStandbyHeatState+1;
				 iStandbyHeatCnt:=0;
			END_IF
			
			IF (  DI_0.Bits.BTV_Close =1) THEN
				 BTV.fValveStatus.Bits.OP_flag :=0;  
				 iStandbyHeatState := iStandbyHeatState+1;
				 iStandbyHeatCnt:=0;
			END_IF

		38:		 iStatus.Data:= stStandbyHeat;

			IF ( iStandbyHeatCnt> 1) THEN
				 iStandbyHeatState := iStandbyHeatState+1;
				 iStandbyHeatCnt:=0;
			END_IF
		39:		 iStatus.Data:= stStandbyHeat;
			 RTV.CmdPositionAuto :=0.0;
			 RTV.fValveStatus.Bits.OP_flag:=1;
			 bSootBlowing:=0;
			IF ( iStandbyHeatCnt> 1) THEN
				 iStandbyHeatState := iStandbyHeatState+1;
				 iStandbyHeatCnt:=0;
			END_IF
		40:  iStatus.Data:= stStandbyHeat;
			 bSootBlowing:=0;
 			iLeftTime:=0;
		 	ioFault1.Data.12:= ioFault1.Bits.ChamberInletTempLow:=0;
			iStatusActive.Bits.StandbyHeatActive:=0;
			IF ( iStandbyHeatCnt>  stOpTime.RTV* uliTick100ms) THEN 
				IF ( ams.iMERunning=1) THEN
					 iStandbyHeatState :=0;
					 iStandbyHeatCnt:=0;
					 MainStatus := stPrepare_Ready;  (* // state transition to Ready  *)
				ELSE
					 iVentingState :=0;
					 iVentingCnt:=0;
					 MainStatus := stVenting;
					 fVentingEnable:=1;
					iStandbyHeatState :=0;
					 iStandbyHeatCnt:=0;
				END_IF;
			END_IF
			
(*			IF ( ABS( RTV.iFeedbackPosition.rAIValue - RTV.oSetPosition.rAOValue )<10.0) THEN *)
			IF ( ABS( LP.RTV_Feedback.PV - LP.RTV_Setpoint.PV )<10.0) THEN
				IF ( ams.iMERunning=1) THEN
					 iStandbyHeatState :=0;
					 iStandbyHeatCnt:=0;
					 MainStatus := stPrepare_Ready;
				ELSE
					 iVentingState :=0;
					 iVentingCnt:=0;
					 MainStatus := stVenting;
					 fVentingEnable:=1;
					iStandbyHeatState :=0;
					 iStandbyHeatCnt:=0;
				END_IF;
			END_IF
		
	END_CASE

	IF (iLeftTime < 0) THEN 
		iLeftTime:=0;
	END_IF
	
	 sdtRemainTime:=CNT_TO_SDT(iLeftTime);

END_PROGRAM