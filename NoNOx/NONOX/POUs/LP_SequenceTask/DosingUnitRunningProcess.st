PROGRAM DosingUnitRunningProcess
VAR
	iTmpCnt2:INT:=0;
	cntPumpRun_stop_delay:UINT:=0;
	cntPumpRun_stop_delay_time:UINT:=10; (*10sec delay*)
	cntChamberPDT_SHD_delay_time:UINT:=0;
	cntUDCInletTemp_SHD_delay_time:UINT:=0;
	cntDosingAirOutletPT_LL_SHD_delay_time:UINT:=10;
	cntDosingAirInletPT_LL_SHD_delay_time:UINT:=10;
	cntDosingAirInletPt:UINT:=0;
	cntDosingAirOutletPt:UINT:=0;
	cntChamberinletTempLL:UINT:=0;
	cntChamberinletTempLow:UINT:=0;
	cntChamberinletTempHigh:UINT:=0;
	cntChamberinletTempHH:UINT:=0;
	cntChamberOutletTempLL:UINT:=0;
	cntChamberOutletTempHH:UINT:=0;
	cntUDCInletTempHH:UINT:=0;
	cntDosingFMLL:UINT:=0;
	cntDosingFMHH:UINT:=0;
	cntChamberPDT:UINT:=0;
	cntAmmoniaSlip:UINT:=0;
	cntDosingFMError:UINT:=0;
	cntEmcystop:UINT:=0;
	IN: BOOL;
	cntUDCInletTempmeanHH: UINT;
	cntUDCInletTempmean_SHD_delay_time: UINT:=0;
	testnumber: INT;
END_VAR

(*Dosing stop condition check//////////////////////////////////////////*)
	IF ( LP.Dosing_Urea_Flowmeter.HH ) THEN
			iTmpCnt2:=9;
			 bDosingUnitStop :=1;
testnumber:=1;
			 stDosingStopCond.Bits.UreaFlowMeterFail:=1;
	END_IF

	IF ( LP.Dosing_Urea_Flowmeter.LL ) THEN
			iTmpCnt2:=9;
			 bDosingUnitStop :=1;
testnumber:=2;
	END_IF

	IF ( stInterface.Bits.DosingUnitInterfaceOkay=0) THEN
		 bDosingUnitStop:=1;
testnumber:=3;
		 stDosingStopCond.Bits.DosingUnitInterfaceFail:=1;
	END_IF;


	IF (  LP.Dosing_Air_Inlet_PT.LL ) THEN
		cntDosingAirInletPt:=cntDosingAirInletPt+1;
		IF (cntDosingAirInletPt> 10* uliTick100ms) THEN (*10sec delay and then shutdown*)
			iTmpCnt2:=2;
testnumber:=4;
			 bDosingUnitStop :=1;
			 stDosingStopCond.Bits.DosingAirOutletPTFail:=1;
		END_IF
	END_IF

	(*IF (LP.Dosing_Air_Outlet_PT.LL  ) THEN
		cntDosingAirOutletPt:=cntDosingAirOutletPt+1;
		IF (cntDosingAirOutletPt> cntDosingAirOutletPT_LL_SHD_delay_time* uliTick100ms) THEN
		(*			// alarm code generation  *)
			iTmpCnt2:=2;
testnumber:=5;
			bDosingUnitStop :=1;
			stDosingStopCond.Bits.DosingAirOutletPTFail:=1;
		END_IF
	ELSE
		cntDosingAirOutletPt:=0;
	END_IF*)

	IF ( LP.Chamber_PDT.HH ) THEN
			iTmpCnt2:=9;
			 bDosingUnitStop :=1;
testnumber:=6;
			 stDosingStopCond.Bits.ChamberPDTFail:=1;
	END_IF

	IF (  LP.Chamber_Inlet_Temp.LL) THEN
				iTmpCnt2:=3;
				 bDosingUnitStop :=1;
testnumber:=7;
				 stDosingStopCond.Bits.ChamberInletTempLL:=1;
	END_IF

	IF ( LP.Chamber_Inlet_Temp.HH) THEN
				iTmpCnt2:=6;
				 bDosingUnitStop :=1;
testnumber:=8;
				 stDosingStopCond.Bits.ChamberInletTempHH :=1;
	END_IF

	IF ( LP.Chamber_Outlet_Temp.HH) THEN
				iTmpCnt2:=8;
				 bDosingUnitStop :=1;
				 stDosingStopCond.Bits.ChamberOutletTempHH :=1;
				IOFAULT2.Bits.bsootfire :=1;
testnumber:=9;
	END_IF

	IF(
		  ( LP_UDC.Temp_For_Udc_Inlet_1.HH=1
		OR LP_UDC.Temp_For_Udc_Inlet_2.HH=1
		OR LP_UDC.Temp_For_Udc_Inlet_3.HH=1 ))THEN
			cntUDCInletTempHH:=cntUDCInletTempHH+1;
			IF (cntUDCInletTempHH> cntUDCInletTemp_SHD_delay_time* uliTick100ms) THEN
				(*  // alarm code generation , chamber outlet temp hh --> soot fire  *)
				iTmpCnt2:=8;
				 bDosingUnitStop :=1;
testnumber:=10;
			END_IF
	ELSE
		cntUDCInletTempHH:=0;
	END_IF

(*
	IF ( DI_3.Bits.SCRControlAuto=1) AND ((ercs.iReducingAgentAllowed=0) ) THEN
(*		 bDosingUnitStop :=1;*)
testnumber:=15;
		 stDosingStopCond.Bits.ReducingAgentAllowedFail :=1;
	END_IF;
*)
(*	IF (LP.Reducing_Agent_Setpoint.PV >=5.0) then *)

(*	IF ( DI_3.Bits.SCRControlAuto=1) AND ( ( aiReducingAgentSetpoint.flag.Bits.oSF=1)) THEN    *)
	IF ( DI_3.Bits.SCRControlAuto=1) AND ( ( LP.Reducing_Agent_Setpoint.SF =1)) THEN
(*		 bDosingUnitStop :=1;*)
testnumber:=16;
		 stDosingStopCond.Bits.ReducingAgentSetpoingSF :=1;
	END_IF;

(*	IF ( aiDosingFlowMeter.rAIValue > 1.3* aiReducingAgentSetpoint.rMax) THEN *)
(*	IF ( LP.Dosing_Urea_Flowmeter.PV > 1.3* LP.Reducing_Agent_Setpoint.HV) THEN (*check Dosing flowmeter 130%*)
		cntAmmoniaSlip:=cntAmmoniaSlip+1;
		IF (cntAmmoniaSlip > 300* uliTick100ms) THEN
			(*  // ammonia slip warning !!!   *)
			 uiPopupWarningCode:=3;
			warningcode.Bits.ChamberManualCleaning:=1;
		END_IF
	ELSE
		warningcode.Bits.ChamberManualCleaning:=0;
	END_IF*)

(*	IF ( aiDosingFlowMeter.flag.Bits.oSF) THEN *)
	IF ( LP.Dosing_Urea_Flowmeter.SF) THEN
		(* uiPopupWarningCode:=1;*)
			(*warningcode.Bits.DosingFlowmeterNoReply:=1;*)
testnumber:=17;
			 bDosingUnitStop :=1;
	ELSE
		warningcode.Bits.DosingFlowmeterNoReply:=0;
	END_IF


	IF (  	 LP.Dosing_Air_Inlet_PT.SF
			OR LP.Dosing_Air_Outlet_PT.SF
			OR LP.Dosing_Urea_Inlet_PT.SF
			OR LP.Chamber_Inlet_Temp.SF
			OR LP.Chamber_Outlet_Temp.SF
			OR LP.Chamber_PDT.SF
			OR LP.Blower_Air_Inlet_PT.SF
	 ) THEN
testnumber:=18;
		 bDosingUnitStop :=1;
	END_IF

	IF (al_LP_SystemAlarm.Bits.Emergency_Stop) THEN
			 bDosingUnitStop :=1;
testnumber:=19;
	ELSE
		cntEmcystop:=0;
	END_IF

	IF (ioFault2.Bits.UDCInletTempDeviationFaultAlarm)THEN
			bDosingUnitStop :=1;
testnumber:=20;
	 END_IF


	(*  //  Dosing unit stop process enable condition  *)
	IF ( stDosingManCond.Bits.Supply_Pump_Running=0) THEN
		cntPumpRun_stop_delay:=cntPumpRun_stop_delay+1; (* added time delay pump stop*)
		IF(cntPumpRun_stop_delay>cntPumpRun_stop_delay_time*uSeqTick) THEN
			 bDosingUnitStop :=1;
testnumber:=21;
(*			 stDosingStopCond.Bits.SupplyPumpStop :=1;*)
		END_IF
	ELSE
		cntPumpRun_stop_delay:=0;
	END_IF;
END_PROGRAM