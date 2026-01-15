PROGRAM UreaInjectionFB_NO3


VAR
EngineLoadLawCnt:UINT:=0;
	EngineLoadLawTime :UINT:=65;
	EngineNumber: INT;
END_VAR

No3.iUreaInjectionCnt :=No3.iUreaInjectionCnt+1;
EngineNumber:= No3.EngineNumber;
IF ( No3.PROCESS_SCR.bDosingAutomode=0) THEN
	IF ( No3.SCR_Allowed_Stop_Temp =1)  THEN
		IF ( No3.iUreaInjectionState <30) THEN
			 No3.iUreaInjectionState :=30;
			 No3.iUreaInjectionCnt:=0;
		END_IF;
	END_IF;

	(*IF ( No3.Engine_Running.PV =0 OR No3.Engine_Load.PV <10) THEN  (* // quick shutdown for engine shutdown *)*)
	IF ( No3.Engine_Running.PV =0  ) THEN  (* // quick shutdown for engine shutdown *)
		IF ( No3.iUreaInjectionState <30) THEN
			 No3.iUreaInjectionState :=30;
			 No3.iUreaInjectionCnt:=0;
		END_IF;
(*	 	iTmpCnt2:=44; *)
(*		 bQuickDosingStop:=1; *)
	END_IF;
END_IF

IF ( al_GE_SystemAlarm.Bits.Emergency_Stop) THEN
	IF ( No3.iUreaInjectionState <30) THEN
		 No3.iUreaInjectionState :=30;
		 No3.iUreaInjectionCnt:=0;
	END_IF;
(*	 bQuickDosingStop:=1; *)
END_IF;

IF ( No3.bDosingUnitStop=1) OR (No3.bSootBlowingStop =1) THEN  (* // quick shutdown for engine shutdown *)
	IF ( No3.iUreaInjectionState <30) THEN
		 No3.iUreaInjectionState :=30;
		 No3.iUreaInjectionCnt:=0;
	END_IF;
END_IF;

(*  No3.DosingUnitInterfaceOK*)
IF ( No3.DosingUnitInterfaceOK= 0) THEN  (* Interface fault  *)
	IF ( No3.iUreaInjectionState <30) THEN
		 No3.iUreaInjectionState :=30;
		 No3.iUreaInjectionCnt:=0;
	END_IF;
END_IF;

IF (LP_SET.stSystemParam[14].VAL=1) THEN  (*  GE SCR with Bypass VV*)
	IF ( No3.BypassSysInterceOK= 0) THEN  (* Bypass system Interface fault  *)
		IF ( No3.iUreaInjectionState <30) THEN
			 No3.iUreaInjectionState :=30;
			 No3.iUreaInjectionCnt:=0;
		END_IF;
	END_IF;

END_IF;


No3.OP_Status :='Dosing Run';


CASE  No3.iUreaInjectionState OF
	0:
		No3.sdtRemainTime:=CNT_TO_SDT(0);
(*			// Dosing air inlet Sol. v/v open  *)
		 bSootFire :=0;
		 No3.Dosing_Air_Sol_VV.AV :=1;
		 No3.Dosing_Purging_Sol_VV.AV :=0;

		(* safety code *)
		IF ( No3.CoolingRun) THEN
			 No3.iCoolingState :=0;
			 No3.iCoolingCnt :=0;
			 No3.CoolingRun:=0;
		END_IF;	
		

	 	 (*// Dosing PARAMETER SETTING FOR UDC CHAMBER  *)
		IF ( No3.iUreaInjectionCnt> (  uliTick100ms)) THEN  
			 No3.iUreaInjectionState := No3.iUreaInjectionState+1;
			 No3.iUreaInjectionCnt:=0; 
		END_IF;
		 
		1:
			No3.Dosing_Air_Sol_VV.AV :=1;
			IF ( No3.iUreaInjectionCnt> (  uliTick100ms)) THEN
				 No3.iUreaInjectionState := No3.iUreaInjectionState+1;
				 No3.iUreaInjectionCnt:=0; 
			END_IF		 
		2:  (* // Dosing urea sol. v/v open  *)
			 No3.Dosing_Air_Sol_VV.AV :=1;	
			 No3.Dosing_Urea_Sol_VV.AV :=1;

		 	IF ( No3.iUreaInjectionCnt> (2* uliTick100ms)) THEN  
					 No3.iUreaInjectionState := No3.iUreaInjectionState+1;
					 No3.iUreaInjectionCnt:=0;
			END_IF
		3:
				IF ( No3.iUreaInjectionCnt>   uliTick100ms) THEN
					 No3.iUreaInjectionState := No3.iUreaInjectionState+1;
					 No3.iUreaInjectionCnt:=0; 
				END_IF
		4:    (* // wait Reducing Agent Setpoint  *)
(*				IF ( aiReducingAgentSetpoint.rAIValue > 5.0) THEN  *)
(*				IF (No3.   LP.Reducing_Agent_Setpoint.PV >=5.0) THEN *)
				IF ( No3.iUreaInjectionCnt>   uliTick100ms) THEN 
					 No3.iUreaInjectionState := No3.iUreaInjectionState+1;
					 No3.iUreaInjectionCnt:=0;
					 No3.fPIDEnable:=1;  (* // pid control enable  *)
					 No3.DosingPIDbFirstTime:=TRUE;
(*					 iDosingPIDCnt:=0; *)
(*					 PIDFirstTimeReleaseCnt :=0; *)
				END_IF
		5:
		 		IF ( No3.iUreaInjectionCnt>  uliTick100ms) THEN 
					 No3.iUreaInjectionState := No3.iUreaInjectionState+1;
					 No3.iUreaInjectionCnt:=0;
(*					 LP.Dosing_Air_Outlet_PT.ENA_SP:=0; *)
(*					  aiDosingAirOutletPT.flag.Bits.fSuppress:=0; *)
					(* No3.datDateSCRRuningNowStart:= datDateNow;*)
(*					 bDosingSafetyCheck:=0; *)
				END_IF
								
		6:
		 		IF ( No3.iUreaInjectionCnt> 1* uliTick100ms) THEN
				(* //  dosing sensor enable  *)

					 No3.iUreaInjectionState := No3.iUreaInjectionState+1;
					 No3.iUreaInjectionCnt:=0;
				END_IF
		 	
		7:
(* // Dosing Flowmeter sig. fail for 2 sec  *)

(*		 		IF ( aiDosingFlowMeter.flag.Bits.oSF =1) THEN  *)
(*				IF (LP.Dosing_Urea_Flowmeter.SF) then *)
(*					 *)
(*						iTmpCnt2:=61; *)
(*					 iUreaInjectionState :=40; *)
(*					 iUreaInjectionCnt:=0;  *)
(*						 *)
(*				END_IF  *)
				No3.datDateSCRRuningNowStart:=datDateNow;
				IF ( No3.iUreaInjectionCnt>  uliTick100ms) THEN 
					 No3.iUreaInjectionState := No3.iUreaInjectionState+1;
					 No3.iUreaInjectionCnt:=0;
					 uiDosingFMerrorCnt:=0;
				END_IF

		8:

				IF ( No3.iUreaInjectionCnt>  uliTick100ms) THEN  
(*			//////////////////???????????
			  flow meter sig. fail  *) 
					 No3.iUreaInjectionState :=20;
						 No3.iUreaInjectionCnt:=0;
(*					 bDosingSafetyCheck:=0; *)
				END_IF
		20:
		(* // Urea Injection RUN
		// dosing PID control valve 
		//
		// 3.0bar  *) 
			 No3.timSCRRunningNow:= datDateNow- No3.datDateSCRRuningNowStart;
 			 No3.sdtRemainTime:=CNT_TO_SDT(No3.iUreaInjectionCnt);
			IF (No3.Blower_Air_Inlet_PT.LL) THEN
				; (* shutdown delay   *)
			END_IF;

		30:
 			No3.sdtRemainTime:=CNT_TO_SDT(0);
			 No3.timSCRRunningNow:= datDateNow- No3.datDateSCRRuningNowStart;
			 No3.timSCRRunningTotal:= No3.timSCRRunningTotal+ No3.timSCRRunningNow;

			 No3.fPIDEnable:=0;

			No3.iUreaInjectionState :=40;

		 40: (* // set point is less than 5 liter/h then wait dosing  *)
		 	 No3.timSCRRunningNow:= datDateNow- No3.datDateSCRRuningNowStart;
			 No3.timSCRRunningTotal:= No3.timSCRRunningTotal+ No3.timSCRRunningNow;

		 	 No3.bUreaInjection:=0;
			 No3.iUreaInjectionState :=0;
			 No3.iUreaInjectionCnt :=0;
			 No3.iFlushingState:=1;
			 No3.iFlushingCnt:=0;
			 No3.iFlushingEnable:=1;

	END_CASE
END_PROGRAM