FUNCTION_BLOCK old_UreaInjectionFB
VAR_IN_OUT
	IN:GE_Typ;
END_VAR

VAR
EngineLoadLawCnt:UINT:=0;
	EngineLoadLawTime :UINT:=65;
	EngineNumber: INT;
END_VAR
IN.iUreaInjectionCnt :=IN.iUreaInjectionCnt+1;
EngineNumber:= IN.EngineNumber;
IF ( IN.SCR_Allowed_Stop_Temp =1)  THEN
	IF ( IN.iUreaInjectionState <30) THEN
		 IN.iUreaInjectionState :=30;
		 IN.iUreaInjectionCnt:=0;
	END_IF;
END_IF;


IF ( IN.Engine_Load.PV <  MinLoad) THEN
		EngineLoadLawCnt:=EngineLoadLawCnt+1;
		IF (EngineLoadLawCnt > EngineLoadLawTime* uliTick100ms) THEN
			IF ( IN.iUreaInjectionState <30) THEN
				 IN.iUreaInjectionState :=30;
				 IN.iUreaInjectionCnt:=0;
(*				 IN.warningCode.Bits.EngineLoadLows:=1; *)
(*				 bDosingSafetyCheck:=1; *)
			END_IF;
(*	 		iTmpCnt2:=33; *)
(*			 bQuickDosingStop:=0; *)
		END_IF;
	ELSE
		EngineLoadLawCnt:=0;
	END_IF;
	
	IF ( IN.Engine_Running.PV =0) THEN  (* // quick shutdown for engine shutdown *)
		IF ( IN.iUreaInjectionState <30) THEN
			 IN.iUreaInjectionState :=30;
			 IN.iUreaInjectionCnt:=0;
		END_IF;
(*	 	iTmpCnt2:=44; *)
(*		 bQuickDosingStop:=1; *)
	END_IF;

IF ( al_LP_SystemAlarm.Bits.Emergency_Stop) THEN
	IF ( IN.iUreaInjectionState <30) THEN
		 IN.iUreaInjectionState :=30;
		 IN.iUreaInjectionCnt:=0;
	END_IF;

(*	 bQuickDosingStop:=1; *)
END_IF;

IF ( IN.bDosingUnitStop=1) OR (IN.bSootBlowingStop =1) THEN  (* // quick shutdown for engine shutdown *)
	IF ( IN.iUreaInjectionState <30) THEN
		 IN.iUreaInjectionState :=30;
		 IN.iUreaInjectionCnt:=0;
	END_IF;
END_IF;

(*  IN.DosingUnitInterfaceOK*)
IF ( IN.DosingUnitInterfaceOK= 0) THEN  (* Interface fault  *)
	IF ( IN.iUreaInjectionState <30) THEN
		 IN.iUreaInjectionState :=30;
		 IN.iUreaInjectionCnt:=0;
	END_IF;
END_IF;

IF (LP_SET.stSystemParam[14].VAL=1) THEN  (*  GE SCR with Bypass VV*)
	IF ( IN.BypassSysInterceOK= 0) THEN  (* Bypass system Interface fault  *)
		IF ( IN.iUreaInjectionState <30) THEN
			 IN.iUreaInjectionState :=30;
			 IN.iUreaInjectionCnt:=0;
		END_IF;
	END_IF;

END_IF;


IN.OP_Status :='Dosing Run';


CASE  IN.iUreaInjectionState OF
	0:
		IN.sdtRemainTime:=CNT_TO_SDT(0);
(*			// Dosing air inlet Sol. v/v open  *)
		 bSootFire :=0;
		 IN.Dosing_Air_Sol_VV.AV :=1;
		 IN.Dosing_Purging_Sol_VV.AV :=0;

		(* safety code *)
		IF ( IN.CoolingRun) THEN
			 IN.iCoolingState :=0;
			 IN.iCoolingCnt :=0;
			 IN.CoolingRun:=0;
		END_IF;	
		

	 	 (*// Dosing PARAMETER SETTING FOR UDC CHAMBER  *)
		IF ( IN.iUreaInjectionCnt> (  uliTick100ms)) THEN  
			 IN.iUreaInjectionState := IN.iUreaInjectionState+1;
			 IN.iUreaInjectionCnt:=0; 
		END_IF;
		 
		1:
			IN.Dosing_Air_Sol_VV.AV :=1;
			IF ( IN.iUreaInjectionCnt> (  uliTick100ms)) THEN
				 IN.iUreaInjectionState := IN.iUreaInjectionState+1;
				 IN.iUreaInjectionCnt:=0; 
			END_IF		 
		2:  (* // Dosing urea sol. v/v open  *)
			 IN.Dosing_Air_Sol_VV.AV :=1;	
			 IN.Dosing_Urea_Sol_VV.AV :=1;

		 	IF ( IN.iUreaInjectionCnt> (2* uliTick100ms)) THEN  
					 IN.iUreaInjectionState := IN.iUreaInjectionState+1;
					 IN.iUreaInjectionCnt:=0; 
			END_IF
		3:
				IF ( IN.iUreaInjectionCnt>   uliTick100ms) THEN
					 IN.iUreaInjectionState := IN.iUreaInjectionState+1;
					 IN.iUreaInjectionCnt:=0; 
				END_IF	
		4:    (* // wait Reducing Agent Setpoint  *)
(*				IF ( aiReducingAgentSetpoint.rAIValue > 5.0) THEN  *)
(*				IF (IN.   LP.Reducing_Agent_Setpoint.PV >=5.0) THEN *)
				IF ( IN.iUreaInjectionCnt>   uliTick100ms) THEN 
					 IN.iUreaInjectionState := IN.iUreaInjectionState+1;
					 IN.iUreaInjectionCnt:=0;
					 IN.fPIDEnable:=1;  (* // pid control enable  *)
(*					 IN.DosingPIDbFirstTime:=TRUE; *)
(*					 iDosingPIDCnt:=0; *)
(*					 PIDFirstTimeReleaseCnt :=0; *)
				END_IF
		5:
		 		IF ( IN.iUreaInjectionCnt>  uliTick100ms) THEN 
					 IN.iUreaInjectionState := IN.iUreaInjectionState+1;
					 IN.iUreaInjectionCnt:=0;
(*					 LP.Dosing_Air_Outlet_PT.ENA_SP:=0; *)
(*					  aiDosingAirOutletPT.flag.Bits.fSuppress:=0; *)
					(* IN.datDateSCRRuningNowStart:= datDateNow;*)
(*					 bDosingSafetyCheck:=0; *)
				END_IF
								
		6:
		 		IF ( IN.iUreaInjectionCnt> 1* uliTick100ms) THEN
				(* //  dosing sensor enable  *)

					 IN.iUreaInjectionState := IN.iUreaInjectionState+1;
					 IN.iUreaInjectionCnt:=0;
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

				IF ( IN.iUreaInjectionCnt>  uliTick100ms) THEN 
					 IN.iUreaInjectionState := IN.iUreaInjectionState+1;
					 IN.iUreaInjectionCnt:=0;
					 uiDosingFMerrorCnt:=0;
				END_IF

		8:
 			IN.SCR_Active.AV :=1;
				IF ( IN.iUreaInjectionCnt>  uliTick100ms) THEN  
(*			//////////////////???????????
			  flow meter sig. fail  *) 
					 IN.iUreaInjectionState :=20;
					 IN.iUreaInjectionCnt:=0; 
(*					 bDosingSafetyCheck:=0; *)
				END_IF
		20:IN.iStatus.Data :=stUreaInjection;
		(* // Urea Injection RUN
		// dosing PID control valve 
		//
		// 3.0bar  *) 
			 IN.timSCRRunningNow:= datDateNow- IN.datDateSCRRuningNowStart;
 			 IN.sdtRemainTime:=CNT_TO_SDT(IN.iUreaInjectionCnt);
			IF (IN.Blower_Air_Inlet_PT.LL) THEN
				; (* shutdown delay   *)
			END_IF;

		30:
			IN.sdtRemainTime:=CNT_TO_SDT(0);
			 IN.timSCRRunningNow:= datDateNow- IN.datDateSCRRuningNowStart;
			 IN.timSCRRunningTotal:= IN.timSCRRunningTotal+ IN.timSCRRunningNow;
			 Supply_Req.Request_GE[EngineNumber]:=0;

			 IN.fPIDEnable:=0;

			 IN.SCR_Active.AV :=0;
(*		  		//aiUDCInletTempAll *)
(*			CMN.Supply_Urea_Outlet_PT.ENA_SP := 1; *)
(*			 MainStatus := stDosingReady; *)
			 IN.bUreaInjection:=0;
			 IN.iUreaInjectionState :=0;
			 IN.iUreaInjectionCnt :=0;
			 IN.iFlushingState:=0;
			 IN.iFlushingCnt:=0;
			 IN.iFlushingEnable:=1;

			 IF (IN.bDosingUnitStop ) THEN
				IN.bDosingUnitStop :=0;
			 END_IF;

(*			 IN.iDosingReadyState :=30; *)
(*			 IN.iDosingReadyCnt:=0; *)


(*		 40:  // set point is less than 5 liter/h then wait dosing  *)
(*		 	 timSCRRunningNow:= datDateNow- datDateSCRRuningNowStart; *)
(*			 timSCRRunningTotal:= timSCRRunningTotal+ timSCRRunningNow; *)
(*	 *)
(*			IF ( HmiCmdOperation2.Bits.UreaInjectManual=0) THEN *)
(*				 MainStatus := stDosingReady; *)
(*				 iDosingReadyState :=15; *)
(*				 iDosingReadyCnt:=0; *)
(*			ELSE *)
(*				 MainStatus := stReady; *)
(*				 HmiCmdOperation2.Bits.DosingStart:=0; *)
(*			END_IF;	 *)
(*			 bSootFire :=0; *)
(*			 bDosingUnitStop:=0;			 *)
(*			 bUreaInjection:=0; *)
(*			 iUreaInjectionState :=0; *)
(*			 iUreaInjectionCnt :=0; *)
(*			 iFlushingState:=0; *)
(*			 iFlushingCnt:=0; *)
(*			 iFlushingEnable:=1; *)
(*			 *)
(*				  *)
				 
	END_CASE
END_FUNCTION_BLOCK