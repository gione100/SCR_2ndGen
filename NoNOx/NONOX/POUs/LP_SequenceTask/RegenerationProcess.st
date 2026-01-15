PROGRAM RegenerationProcess
VAR
	iTmpCnt2:INT:=0;
 	iLeftTime :UDINT:= 0;
 	rBSVSetpos:REAL:=65.0;
	lBurnerRunningTime :UDINT :=0 ;
	iStableTime:UDINT:=30;
 	rRTVSetpos:REAL:=9.0;
	iBurnerFault: UINT:=0;
	iBlowerFault: UINT:=0;
END_VAR
IF ( iRegenerationState>2 AND iRegenerationState < 30) THEN
(*	// Regeneration stop check  *)
		IF (( ams.iMERunning=0) OR ( ams.iLowSulfurSupplied =0) OR ( ercs.iEngageSCR=1) ) THEN
(*  		// Regeneration  stop process *)
			 iRegenerationState := 30;
			 iRegenerationCnt:=0;

		END_IF

		IF (  (LP.Ext_Valve_Sys_Ready.PV=0) OR (iStatusActive.Bits.ExtVVReady=0) ) THEN
(*		// Regeneration  stop process *)
			 iRegenerationState := 30;
			 iRegenerationCnt:=0;
		END_IF

		 IF ( blower.iReady=0) OR ( blower.iCommonAlarm=1) THEN
			iBlowerFault:=iBlowerFault+1;
			IF (iBlowerFault > 5* uliTick100ms) THEN
				 iRegenerationState := 30;
				 iRegenerationCnt:=0;
			END_IF;
		ELSE
			iBlowerFault:=0;
		END_IF 

		 IF ( burner.iReady=0) OR ( burner.iCommonAlarm=1) THEN
			iBurnerFault:=iBurnerFault+1;
			IF (iBurnerFault > 5* uliTick100ms) THEN
				 iRegenerationState := 30;
				 iRegenerationCnt:=0;
			END_IF;
		ELSE 
			iBurnerFault:=0;
		END_IF 
		(* safety code for Emergency Stop  *)
		IF ( al_LP_SystemAlarm.Bits.Emergency_Stop =1) THEN
			 iRegenerationState := 30;   
			 iRegenerationCnt:=0;
		END_IF
	
END_IF

LP.Standby_Heat_Ready_AMS.AV :=0;

IF ( DI_2.Bits.BurnerRunning =1) THEN
	lBurnerRunningTime:=lBurnerRunningTime+1;
END_IF
	  

 iRegenerationCnt:= iRegenerationCnt+1;
CASE  iRegenerationState OF 
		0:
			iStatusActive.Bits.RegenerationActive:=0;
(*		// RTV open   // mod 2016.11.26. by op guide *)
(*			// OP Status display *)
			 iStatus.Data:= stRegeneration;
			 RTV.CmdPositionAuto:= rRTVSetpos;
(*			 //15.0; // define rtv regeneration position *)
			 RTV.fValveStatus.Bits.OP_flag :=1;
			 ams.oRegenerationRunning:=LP.Regeneration_Running_AMS.AV :=1;
			 ercs.oRegenerationActive:=1;
			 BurnerFORunStop :=1;
(*			 // BURNER F.O Run *)
			lBurnerRunningTime:=0;
			bDosingSafetyCheck:=0;

			(*iLeftTime:= ( stStandbyHeatParam.FlowrateStableTimeDelay4Burner+ stRegenerationParam.RegenerationTimeDelay3)*60* uliTick100ms;*)
			IF ( ASV.iValveOpen) THEN
				 ASV.oValveCmdAuto:=0;
			END_IF
(*			// EGB_BV open *)
			IF ( stControlParam.Bits.WithEGB=1) THEN
				IF ( LP.EGB_Feedback.PV <90.0) THEN
					 EGB_BV.CmdPositionAuto :=100.0;
				END_IF 
			END_IF
			IF ( iRegenerationCnt> 1* uliTick100ms) THEN
				 iRegenerationState := iRegenerationState+1;
				 iRegenerationCnt:=0;
				 iRegenerationFailCount:=0;
			END_IF
		1:  	 iStatus.Data:= stRegeneration;
			IF ( iRegenerationCnt>  stOpTime.RTV* uliTick100ms) THEN
				 iStatusActive.Bits.ExtVVReady :=0;
				 iRegenerationState :=30;
				 iRegenerationCnt:=0;
			END_IF

(*			IF ( ABS( RTV.iFeedbackPosition.rAIValue - RTV.oSetPosition.rAOValue )<10) THEN *)
			IF ( ABS( LP.RTV_Feedback.PV - LP.RTV_Setpoint.PV )<10.0) THEN
				 iRegenerationState := iRegenerationState+1;
				 iRegenerationCnt:=0;
				 RTV.fValveStatus.Bits.OP_flag :=0;
			END_IF
(*			// EGB_SV Close *)
			IF ( stControlParam.Bits.WithEGB=1) THEN
				IF ( EGB_SV.iValveOpen) THEN
					 EGB_SV.oValveCmdAuto:=0;
				END_IF 
			END_IF


		2: 	 iStatus.Data:= stRegeneration;
			 bSootBlowing:=1;
(*			//Blower on  60Hz--> 40Hz *)
			 blower.oOutValue := rhmiCalParameter.BlowerReferenc4Regeneration;

			IF ( iRegenerationCnt> 1* uliTick100ms) THEN
				 iRegenerationState := iRegenerationState+1;
				 iRegenerationCnt:=0;

			END_IF

		3: 		 iStatus.Data:= stRegeneration;

				 iRegenerationState := iRegenerationState+1;
				 iRegenerationCnt:=0;

		4: 	 iStatus.Data:= stRegeneration;
(*			//blower on *)
			LP_BURNER.Blower_Allowed.AV :=1;
			IF ( DI_2.Bits.BlowerRunning =1) AND ( LP_BURNER.Blower_Feedback.PV > 10.0) THEN
				 iRegenerationState := iRegenerationState+1;
				 iRegenerationCnt:=0;
				 eventList2.Bits.BlowingRunning:=1;
			END_IF

			IF ( iRegenerationCnt>  stOpTime.Blower* uliTick100ms) THEN
				 iStatusActive.Bits.ExtVVReady :=0;
				 iRegenerationState :=30;
				 iRegenerationCnt:=0;
			END_IF
		5: 		 iStatus.Data:= stRegeneration;
(*				// BTV open *)
				BTV.oValveCmdAuto:=1;
				BSV.CmdPositionAuto := LP.BSV_Setpoint.AV  := rBSVSetpos;
				 BSV.fValveStatus.Bits.OP_flag :=1;
				IF ( iRegenerationCnt> 1) THEN
					 iRegenerationState := iRegenerationState+1;
					 iRegenerationCnt:=0;
				END_IF
		6:			 iStatus.Data:= stRegeneration;
				IF ( iRegenerationCnt>  stOpTime.BTV* uliTick100ms) THEN
					 iRegenerationState :=30;
					 iRegenerationCnt:=0;
				END_IF

				IF (  DI_0.Bits.BTV_Open =1) THEN
					 iRegenerationState := iRegenerationState+1;
					 iRegenerationCnt:=0;
					 eventList3.Bits.BTVOpen:=1;
					 BTV.fValveStatus.Bits.OP_flag :=1;
				END_IF
(*				// remark!! *)
		7: 		 iStatus.Data:= stRegeneration;
				 iRegenerationState := iRegenerationState+1;
				 iRegenerationCnt:=0;

		8: 	 iStatus.Data:= stRegeneration;
(*				// time delay for BSV open   		 *)
			IF ( iRegenerationCnt>  stOpTime.BSV* uliTick100ms) THEN
				 iRegenerationState :=30;
				 iRegenerationCnt:=0;
			END_IF

			IF ( ABS( LP.BSV_Feedback.PV - LP.BSV_Setpoint.PV )<10.0) THEN
				 iRegenerationState := iRegenerationState+1;
				 iRegenerationCnt:=0;
				 BSV.fValveStatus.Bits.OP_flag :=0;
			END_IF
		9: 	 iStatus.Data:= stRegeneration;
			IF ( iRegenerationCnt>  10* uliTick100ms) THEN
				 iRegenerationState := iRegenerationState+1;
				 iRegenerationCnt:=0;
				 bBlowerFlow_fPIDEnable :=1;
				 iBlowerPIDCnt:=0;
(* stStandbyHeatParam.BurnerMaxRunTime4Alarm  *)

				(*iLeftTime:= stStandbyHeatParam.BurnerMaxRunTime4Alarm*60* uliTick100ms;*)
			END_IF

		10:		 iStatus.Data:= stRegeneration;
(*
			IF (iLeftTime>1) THEN
				iLeftTime:=iLeftTime-1;
			END_IF*)
			 IF ( iRegenerationCnt> 1* uliTick100ms) THEN
				 iRegenerationState := iRegenerationState+1;
				 iRegenerationCnt:=0;
			END_IF
		
		11:  	 iStatus.Data:= stRegeneration;
				 iRegenerationState := iRegenerationState+1;
				 iRegenerationCnt:=0;

		12: 	 iStatus.Data:= stRegeneration;
(*		  	// burner on  *)
			 burner.oOutValue := BurnerSetPoint.BurnerTemp4Regeneration;
	 		 LP_UDC.Temp_For_Udc_Inlet_TP.VAL := BurnerSetPoint.BurnerTemp4Regeneration ;  	(* Temp. Condition for Dosing, UDC Inlet Temp is greater than 450,  *)

			IF ( iRegenerationCnt> 1* uliTick100ms) THEN
				 iRegenerationState := iRegenerationState+1;
				 iRegenerationCnt:=0;
			END_IF
		13:		 iStatus.Data:= stRegeneration;
			IF (ABS( rMassFlowRate- flowrateParam.MinFlowrate4BurnerStart)<1000.0) THEN
				 iRegenerationState := iRegenerationState+1;
				 iRegenerationCnt:=0;
			END_IF

			IF ( iRegenerationCnt>  stStandbyHeatParam.FlowrateStableTimeDelay4Burner* uliTick100ms) THEN
				 iRegenerationState := iRegenerationState+1;
				 iRegenerationCnt:=0;
			END_IF

		14: 	 iStatus.Data:= stRegeneration;
(*			// start burner on  *)
				 LP_BURNER.Burner_Allowed.AV :=1;
				 fVentingEnable:=1;
			IF ( DI_2.Bits.BurnerRunning =1) THEN
				 iRegenerationState := iRegenerationState+1;
				 iRegenerationCnt:=0;
				iLeftTime :=iStableTime*60* uliTick100ms;
			END_IF

			IF ( iRegenerationCnt>  stOpTime.Burner* uliTick100ms) THEN
				 iStatusActive.Bits.ExtVVReady :=0;
				 iRegenerationState :=30;
				 iRegenerationCnt:=0;
			END_IF
		15: 	 iStatus.Data:= stRegeneration;
				 iRegenerationState :=20;
				 iRegenerationCnt:=0;
				 bRegenerationRun:=1;
				 RegenerationRunProcess.lBurnerRunningTime :=0;
				iLeftTime:= stRegenerationParam.RegenerationRunTime*60* uliTick100ms;
		20: 	 iStatus.Data:= stRegeneration;
				iTmpCnt2:=iTmpCnt2+1;
				iStatusActive.Bits.RegenerationActive:=1;
				(*check regeneration run process*)
(*		/// regeneration stop 	 *)
		30:	 iStatus.Data:= stRegeneration;
			 bRegenerationRun:=0;	
			 iRegenerationEnable :=0;
			iLeftTime:=0;
(*			// burner off *)
			 burner.oOutValue :=0;
			BurnerFORunStop:=0;
			 LP_BURNER.Burner_Allowed.AV :=0;
(*			  // 20msec  *)
(*			// BSV.fPIDEnable :=0; *)
			 bBlowerFlow_fPIDEnable :=0;
			IF ( iRegenerationCnt>  stOpTime.Burner* uliTick100ms) THEN
(*				// fault generation *)
				 ioFault2.Bits.BurnerCommonAlarm:=1;
				 iStatusActive.Bits.ExtVVReady :=0;
				 iRegenerationState := iRegenerationState+1;;

				 iRegenerationCnt:=0;
			END_IF
			
			IF ( DI_2.Bits.BurnerRunning =0) THEN
				 iRegenerationState := iRegenerationState+1;;
				 iRegenerationCnt:=0;
				 eventList2.Bits.BurnerStop :=1;
			END_IF
(*			//blower off	 *)
		31:		 iStatus.Data:= stRegeneration;
				  LP_BURNER.Blower_Allowed.AV :=0;
				  blower.oOutValue :=0;
(*				  // 20msec  *)
				IF ( iRegenerationCnt> 1) THEN
				 iRegenerationState := iRegenerationState+1;
				 iRegenerationCnt:=0;
			END_IF			

		32:		 iStatus.Data:= stRegeneration;
			IF ( iRegenerationCnt>  stOpTime.Blower* uliTick100ms) THEN 
(*				// fault generation *)
			(*	ioFault1.Data.15:= ioFault1.Bits.Blower_Fault:=1;  *)
				 iStatusActive.Bits.ExtVVReady :=0;
				 iRegenerationState := iRegenerationState+1;;
				 iRegenerationCnt:=0;
			END_IF
			
			IF ( DI_2.Bits.BlowerRunning =0) THEN
				 iRegenerationState := iRegenerationState+1;
				 iRegenerationCnt:=0;
				 eventList2.Bits.BlowingStop :=1;
			END_IF

			
		33: 	 iStatus.Data:= stRegeneration;
(*			// RTV Close 100% *)
			 RTV.CmdPositionAuto :=0.0;
			 RTV.fValveStatus.Bits.OP_flag:=1;
			IF ( iRegenerationCnt>  stOpTime.RTV* uliTick100ms) THEN

				 iStatusActive.Bits.ExtVVReady :=0;
				 iRegenerationState := iRegenerationState+1;
				 iRegenerationCnt:=0;
				
				 ams.oRegenerationRunning:=0;
				 ercs.oRegenerationActive:=0;
				LP.Regeneration_Running_AMS.AV :=0;
(*				 // DO Regeneration Running is off *)
			END_IF

			IF ( ABS( LP.RTV_Feedback.PV - LP.RTV_Setpoint.PV )<10.0) THEN
				 iRegenerationState := iRegenerationState+1;
				 iRegenerationCnt:=0;
				 RTV.fValveStatus.Bits.OP_flag:=1;
				 ams.oRegenerationRunning:=0;
				 ercs.oRegenerationActive:=0;
				 LP.Regeneration_Running_AMS.AV :=0;
			END_IF

		34:    	 iStatus.Data:= stRegeneration;
			IF ( iRegenerationCnt> 1) THEN
				 iRegenerationState := iRegenerationState+1;
				 iRegenerationCnt:=0;
			END_IF
		35: 	 iStatus.Data:= stRegeneration;
		 		 BTV.oValveCmdAuto:=0;
				IF ( iRegenerationCnt>  stOpTime.BTV* uliTick100ms) THEN
					 iRegenerationState := iRegenerationState+1;
					 iRegenerationCnt:=0;
				END_IF

				IF (  DI_0.Bits.BTV_Close =1) THEN
					 BTV.fValveStatus.Bits.OP_flag :=0;
					 iRegenerationState := iRegenerationState+1;
					 iRegenerationCnt:=0;
	
				END_IF

		36:		 iStatus.Data:= stRegeneration;

			IF ( iRegenerationCnt>  1) THEN
				 iRegenerationState := iRegenerationState+1;
				 iRegenerationCnt:=0;
			END_IF

		37: 	 iStatus.Data:= stRegeneration;
(*			// BSV Close   		 *)
			 bSootBlowing:=0;
			 BSV.CmdPositionAuto :=LP.BSV_Setpoint.AV :=0.0;
			 BSV.fValveStatus.Bits.OP_flag:=1;
			IF ( iRegenerationCnt>  stOpTime.BSV* uliTick100ms) THEN
				 iRegenerationState := iRegenerationState+1;
				 iRegenerationCnt:=0;
			END_IF
			
			IF ( ABS( LP.BSV_Feedback.PV - LP.BSV_Setpoint.PV )<10.0) THEN
				 iRegenerationState := iRegenerationState+1;
				 iRegenerationCnt:=0;

			END_IF

		38:		 iStatus.Data:= stRegeneration;
			IF ( iRegenerationCnt>  1) THEN
				 iRegenerationState := iRegenerationState+1;
				 iRegenerationCnt:=0;
			END_IF
		39:  iStatus.Data:= stRegeneration;
			iStatusActive.Bits.RegenerationActive:=0;
			IF ( iRegenerationCnt>  uliTick100ms) THEN  
			(*	// stop now  *)
				 iRegenerationState :=0;
				 iRegenerationCnt:=0;
				 MainStatus := stVenting;
				 iVentingState :=0;
				 iVentingCnt:=0;
			 END_IF
	END_CASE

	IF ( iRegenerationState <> 20) THEN
		IF (iLeftTime <= 0) THEN 
			iLeftTime:=0;
		END_IF
		 sdtRemainTime:=CNT_TO_SDT(iLeftTime);
	END_IF;	

LP.PROCESS_SCR.iRegenerationTime:=	iLeftTime;

END_PROGRAM