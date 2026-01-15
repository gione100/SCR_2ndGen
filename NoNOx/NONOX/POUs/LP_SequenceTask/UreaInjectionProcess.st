PROGRAM UreaInjectionProcess
VAR
	iTmpCnt2:INT:=0;
 
	EngineLoadLawCnt:UINT:=0;
	EngineLoadLawTime :UINT:=65;



 iBurnerFault:UINT:=0;
END_VAR
IF ( HmiCmdOperation2.Bits.UreaInjectManual=0) THEN
	IF (iUreaInjectionState>2 AND iUreaInjectionState <= 20) THEN

		IF ((LP.Ext_Valve_Sys_Ready.PV=0) OR (iStatusActive.Bits.ExtVVReady=0) OR ( stInterface.Bits.DosingUnitInterfaceOkay =0)OR ( ercs.iEngageSCR=0)	OR ( ams.iLowSulfurSupplied=0) ) THEN

			 iUreaInjectionState := 30;
			 iUreaInjectionCnt:=0;
			 bQuickDosingStop:=1;
			iTmpCnt2:=77;
		END_IF

		IF ( burner.iReady=0) OR ( burner.iCommonAlarm=1) THEN
			iBurnerFault:=iBurnerFault+1;
			IF (iBurnerFault > 5* uliTick100ms) THEN
				 iUreaInjectionState := 30;
				 iUreaInjectionCnt:=0;
				 bQuickDosingStop:=1;
				iTmpCnt2:=66;
			END_IF;
		ELSE
			iBurnerFault:=0;
		END_IF

	END_IF;


(*	// safety stop code  *)
	IF (ercs.iReducingAgentAllowed=0)THEN
		IF ( iUreaInjectionState <30) THEN
			 iUreaInjectionState :=40;
			 iUreaInjectionCnt:=0;
		END_IF;
	 	iTmpCnt2:=22;
		 bQuickDosingStop:=0;
	END_IF;

	IF ( LP.Engine_Load.PV <  MinLoad) THEN
		EngineLoadLawCnt:=EngineLoadLawCnt+1;
		IF (EngineLoadLawCnt > EngineLoadLawTime* uliTick100ms) THEN
			IF ( iUreaInjectionState <30) THEN
				 iUreaInjectionState :=40;
				 iUreaInjectionCnt:=0;
				 (*warningCode.Bits.EngineLoadLows:=1;*)

				 bDosingSafetyCheck:=1;
			END_IF;
	 		iTmpCnt2:=33;
			 bQuickDosingStop:=0;
		END_IF;
	ELSE

		EngineLoadLawCnt:=0;
	END_IF;

	IF ( ams.iMERunning=0) THEN  (* // quick shutdown for engine shutdown *)
		IF ( iUreaInjectionState <30) THEN
			 iUreaInjectionState :=40;
			 iUreaInjectionCnt:=0;
		END_IF;
	 	iTmpCnt2:=44;
		 bQuickDosingStop:=1;
	END_IF;

	IF ( bDosingUnitStop=1) THEN  (* // quick shutdown for engine shutdown *)
		IF ( iUreaInjectionState <30) THEN
			 iUreaInjectionState :=40;
			 iUreaInjectionCnt:=0;
		END_IF;
	 	iTmpCnt2:=55;
		 bQuickDosingStop:=1;
	END_IF;
END_IF;

(* //safety code for EmergencyStop  *)
IF ( al_LP_SystemAlarm.Bits.Emergency_Stop) THEN
	IF ( iUreaInjectionState <30) THEN
		 iUreaInjectionState :=40;
		 iUreaInjectionCnt:=0;
	END_IF;

	 bQuickDosingStop:=1;
END_IF;

IF (LP.Dosing_Urea_Flowmeter.SF  ) THEN (*dosing flowmeter LL, HH shutdown 20190514*)
	IF ( iUreaInjectionState <30) THEN
		iTmpCnt2:=61;
		 iUreaInjectionState :=40;
		 iUreaInjectionCnt:=0;
	END_IF;
	(*  REMARK!!!  Check for the rule*)
	(*  code is complementy *)
	 uiDosingFMerrorCnt:= uiDosingFMerrorCnt+1;
	IF ( uiDosingFMerrorCnt > 30* uliTick100ms) THEN
		iTmpCnt2:=1;
(* // alarm code generation dosing flowmeter no reply  *)
		 iUreaInjectionState :=30;
		 iUreaInjectionCnt:=0;
		ioFault2.Bits.DosingFlowMeterFail:=1;
	END_IF
	ELSIF (LP.Dosing_Urea_Flowmeter.SF =0)THEN
	 uiDosingFMerrorCnt:=0;
	ioFault2.Bits.DosingFlowMeterFail:=0;
END_IF;

 iUreaInjectionCnt:= iUreaInjectionCnt+1;

CASE  iUreaInjectionState OF
	0:
		iStatusActive.Bits.UreaInjectionActive:=0;
		 iStatus.Data:= stUreaInjection;
(*			// Dosing air inlet Sol. v/v open  *)

		 LP.Dosing_Air_Inlet_Sol_VV.AV :=1;	
		 LP.Dosing_Purging_Sol_VV.AV :=0;
		
		IF ( bCoolingEnabled) THEN
			 iCoolingState :=0;
			 iCoolingCnt :=0;
			 bCoolingEnabled:=0;
		END_IF;	
		

	 	 (*// Dosing PARAMETER SETTING FOR UDC CHAMBER  *)
		IF ( iUreaInjectionCnt> (  uliTick100ms)) THEN
			 iUreaInjectionState := iUreaInjectionState+1;
			 iUreaInjectionCnt:=0; 
		END_IF;	
		 
		1:  iStatus.Data:= stUreaInjection;  
			LP.Dosing_Air_Inlet_Sol_VV.AV :=1;	
	
			IF ( iUreaInjectionCnt> (  uliTick100ms)) THEN
		
				 iUreaInjectionState := iUreaInjectionState+1;
				 iUreaInjectionCnt:=0;
			END_IF


		2:  iStatus.Data:= stUreaInjection;(* // Dosing urea sol. v/v open  *)
			 LP.Dosing_Air_Inlet_Sol_VV.AV :=1;
	
			 LP.Dosing_Urea_Inlet_Sol_VV.AV :=1;
			 rUreaConsumptionNow:=0;
		
		 	IF ( iUreaInjectionCnt> (2* uliTick100ms)) THEN

					 iUreaInjectionState := iUreaInjectionState+1;
					 iUreaInjectionCnt:=0; 
				END_IF
		3: 	 iStatus.Data:= stUreaInjection;  
					DosingPIDbFirstTime:=TRUE;
					 iDosingPIDCnt:=0;
					 PIDFirstTimeReleaseCnt :=0;
				IF ( iUreaInjectionCnt>   uliTick100ms) THEN
					 iUreaInjectionState := iUreaInjectionState+1;
					 iUreaInjectionCnt:=0; 
				END_IF
		4:   iStatus.Data:= stUreaInjection;   (* // wait Reducing Agent Setpoint  *) 
(*				IF ( aiReducingAgentSetpoint.rAIValue > 5.0) THEN  *)
				IF (LP.Reducing_Agent_Setpoint.PV >=5.0) THEN
					 iUreaInjectionState := iUreaInjectionState+1;
					 iUreaInjectionCnt:=0;
					 Dosing.fPIDEnable:=1;  (* // pid control enable  *)

		
				END_IF
		5: 	 iStatus.Data:= stUreaInjection;	 
 
		 		IF ( iUreaInjectionCnt>  uliTick100ms) THEN
					 iUreaInjectionState := iUreaInjectionState+1;
					 iUreaInjectionCnt:=0;
(*					 LP.Dosing_Air_Outlet_PT.ENA_SP:=0; *)
(*					  aiDosingAirOutletPT.flag.Bits.fSuppress:=0; *)
					 datDateSCRRuningNowStart:= datDateNow;
					 bDosingSafetyCheck:=0;
				END_IF

		6:  iStatus.Data:= stUreaInjection;
		 		IF ( iUreaInjectionCnt> 1* uliTick100ms) THEN
					 iUreaInjectionState := iUreaInjectionState+1;
					 iUreaInjectionCnt:=0;
				END_IF		 
		 	
		7:  iStatus.Data:= stUreaInjection;
(* // Dosing Flowmeter sig. fail for 2 sec  *)
(*		 		IF ( aiDosingFlowMeter.flag.Bits.oSF =1) THEN  *)
(*				IF (LP.Dosing_Urea_Flowmeter.SF) then *)
(*					 *)
(*						iTmpCnt2:=61; *)
(*					 iUreaInjectionState :=40; *)
(*					 iUreaInjectionCnt:=0;  *)
(*						 *)
(*				END_IF  *)
				IF ( iUreaInjectionCnt>  uliTick100ms) THEN 
					 iUreaInjectionState := iUreaInjectionState+1;
					 iUreaInjectionCnt:=0; 
					 uiDosingFMerrorCnt:=0;
				END_IF

		8:  iStatus.Data:= stUreaInjection;
(*  // Dosing Flowmeter sig.=4mA fail for 10 sec  *) 	
(*	 			IF ( aiDosingFlowMeter.iRawInput <=3800) THEN  *)
(*					 uiDosingFMerrorCnt:= uiDosingFMerrorCnt+1; *)
(*					IF ( uiDosingFMerrorCnt > 30* uliTick100ms) THEN  *)
(*						iTmpCnt2:=1; *)
 (*						// alarm code generation dosing flowmeter no reply  *)
(*						 iUreaInjectionState :=30; *)
(*						 iUreaInjectionCnt:=0;  *)
(*						 ioFault2.Bits.DosingFlowMeterFail:=1; *)
(*					END_IF *)
(*				ELSE *)
(*					 uiDosingFMerrorCnt:=0; *)
(*					ioFault2.Bits.DosingFlowMeterFail:=0; *)
(*   *)
(*				END_IF *)
				IF ( iUreaInjectionCnt>  uliTick100ms) THEN  
(*			//////////////////???????????
			  flow meter sig. fail  *) 
					 iUreaInjectionState :=20;
					 iUreaInjectionCnt:=0; 
					 bDosingSafetyCheck:=0;
				END_IF	
		20:  iStatus.Data:= stUreaInjection;
		(* // Urea Injection RUN
		// dosing PID control valve 
		//
		// 3.0bar  *) 
			 timSCRRunningNow:= datDateNow- datDateSCRRuningNowStart;
			 sdtRemainTime:=CNT_TO_SDT(iUreaInjectionCnt);
			iStatusActive.Bits.UreaInjectionActive:=1;

		21: (* //wait for 10 sec and urea injection stop  *)		
		 iStatus.Data:= stUreaInjection;
			IF ( iUreaInjectionCnt> 10* uliTick100ms) THEN
				 iUreaInjectionState :=40;
				 iUreaInjectionCnt:=0;
			END_IF
		22: (* //  wait 60 sec and urea injection stop  *) 
		 iStatus.Data:= stUreaInjection;
			IF ( iUreaInjectionCnt> 60* uliTick100ms) THEN
				 iUreaInjectionState :=40;
				 iUreaInjectionCnt:=0;
			END_IF



		30:
		 	iStatus.Data:= stUreaInjection;
			iStatusActive.Bits.UreaInjectionActive:=0;
			 timSCRRunningNow:= datDateNow- datDateSCRRuningNowStart;
			 timSCRRunningTotal:= timSCRRunningTotal+ timSCRRunningNow;
			 Dosing.fPIDEnable:=0;
			 DosingPIDbFirstTime:=TRUE;
			iDosingPIDCnt:=0;
(*		  		//aiUDCInletTempAll *)
			CMN.Supply_Urea_Outlet_PT.ENA_SP := 1;
(*			aiSupplyUreaOutletPT.flag.Bits.fSuppress:=1; *)
(*				//	Dosing Time calculation
//			 timSCRRunningNow:= datDateNow- datDateSCRRuningNowStart;
//			 timSCRRunningTotal:= timSCRRunningTotal+ timSCRRunningNow;
//////////////////////////////////////////////////////////////
////  REMARK!!!!
////  Blower off Why??
//////////////////////////////////////////////////////////////	
	*)		IF ( DI_2.Bits.BlowerRunning =1) THEN
				 LP_BURNER.Blower_Allowed.AV :=0;
				 blower.oOutValue :=0;
			END_IF
			 MainStatus := stDosingReady;
			 bUreaInjection:=0;
			 iUreaInjectionState :=0;
			 iUreaInjectionCnt :=0;
			 iFlushingState:=0;
			 iFlushingCnt:=0;
			 iFlushingEnable:=1;
			 IF ( iDosingReadyState <30) THEN
				 iDosingReadyState :=30;
				 iDosingReadyCnt:=0;
			 END_IF;


		 40: (* // set point is less than 5 liter/h then wait dosing  *)
		 	iStatus.Data:= stUreaInjection;
			iStatusActive.Bits.UreaInjectionActive:=0;
		 	 timSCRRunningNow:= datDateNow- datDateSCRRuningNowStart;
			 timSCRRunningTotal:= timSCRRunningTotal+ timSCRRunningNow;

			IF ( HmiCmdOperation2.Bits.UreaInjectManual=0) THEN
				 MainStatus := stDosingReady;
				 iDosingReadyState :=15;
				 iDosingReadyCnt:=0;
			ELSE
				 MainStatus := stReady;
				 HmiCmdOperation2.Bits.DosingStart:=0;
			END_IF;

			 bDosingUnitStop:=0;
			 bUreaInjection:=0;
			 iUreaInjectionState :=0;
			 iUreaInjectionCnt :=0;
			 iFlushingState:=0;
			 iFlushingCnt:=0;
			 iFlushingEnable:=1;
	END_CASE

END_PROGRAM