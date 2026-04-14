FUNCTION_BLOCK old_Check_ShutdownCondition_GE
VAR_IN_OUT
	IN:GE_Typ;
END_VAR
VAR
	iTmp:WORD;
 (*ConvertBit:ConvertBit2Word;*)
	Emergencystop_value1:BOOL;
	Emergencystop_value2:BOOL;
	Emergencystop_value3:BOOL;
	SupplyUreaPTLow_TON: TON;
	SupplyUreaOutletLL_TON: TON;
	Dosing_Air_Inlet_PT_TON: TON;
	Dosing_Air_Outlet_PT_TON: TON;
	Chamber_PDT_HH_TON: TON;
	Chamber_Inlet_TEMP_HH_TON: TON;
	Chamber_Inlet_TEMP_LL_TON: TON;
	Chamber_Outlet_TEMP_HH_TON: TON;
	UDC_Inlet_Mean_TEMP_HH_TON: TON;
	UDC_Inlet_TEMP_1_HH_TON: TON;
	UDC_Inlet_TEMP_2_HH_TON: TON;
	UDC_Inlet_TEMP_3_HH_TON: TON;
	Dosing_Urea_Flowmeter_LL_TON: TON;
	Dosing_Urea_Flowmeter_HH_TON: TON;
	PT0S:TIME:=T#0S;
	PT2S:TIME:=T#2S;
	PT3S:TIME:=T#3S;
	PT6S:TIME:=T#6S;
	PT10S:TIME:=T#10S;
	PT60S:TIME:=T#60S;
	PT120S:TIME:=T#120S;
	cntChangeOver:UINT:=0;
	iSequenceCnt:UINT:=0;(* running cnt *)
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
	cntSupplytrial_reset1:UINT;

	Temp_For_Udc_Inlet_1_HH_TON: TON;
	Temp_For_Udc_Inlet_2_HH_TON: TON;
	Temp_For_Udc_Inlet_3_HH_TON: TON;
	cntReset_Alarm_Delay: BOOL;

	cntGEshutdown: UINT;
END_VAR
cntGEshutdown:=cntGEshutdown+1;
(* dosing stop condition check with no delay time /////////////////////////////////////////////////////////////////////////*)
(* GE  emcy stop
	IF (IN.Emcy_Stop_Cmd.PV=0) THEN 
		IN.bDosingUnitStop :=1;
	END_IF*)

	IF ( IN.Dosing_Urea_Flowmeter.HH OR
		IN.Dosing_Urea_Flowmeter.LL ) THEN
		IN.bDosingUnitStop :=1;
	END_IF

	IF (  IN.Dosing_Urea_Inlet_PT.LL) THEN
		 IN.bDosingUnitStop :=1;
		 IN.stDosingStopCond.Bits.DosingUreaInletPTFail:=1;
	END_IF

	IF (  IN.Dosing_Air_Inlet_PT.LL) THEN
		 IN.bDosingUnitStop :=1;
		 IN.stDosingStopCond.Bits.DosingAirInletPTFail:=1;
	END_IF

	IF ( IN.Dosing_Air_Outlet_PT.LL) THEN
			 IN.bDosingUnitStop :=1;
			 IN.stDosingStopCond.Bits.DosingAirOutletPTFail:=1;
	END_IF

	IF ( IN.Chamber_PDT.HH OR IN.Chamber_PDT.LO) THEN
			 IN.bDosingUnitStop :=1;
			 IN.stDosingStopCond.Bits.ChamberPDTFail:=1;
	END_IF

	IF (  IN.Chamber_Inlet_Temp.LL) THEN
			 IN.bDosingUnitStop :=1;
			 IN.stDosingStopCond.Bits.ChamberInletTempLL:=1;
	END_IF

	IF ( IN.Chamber_Inlet_Temp.HH) THEN
			 IN.bDosingUnitStop :=1;
			 IN.stDosingStopCond.Bits.ChamberInletTempHH :=1;
	END_IF

	IF ( IN.Chamber_Outlet_Temp.LL) THEN
			 IN.bDosingUnitStop :=1;
			 IN.stDosingStopCond.Bits.ChamberOutletTempLL:=1;
	END_IF

	IF ( IN.Chamber_Outlet_Temp.HH) THEN
			 IN.bDosingUnitStop :=1;
			 IN.stDosingStopCond.Bits.ChamberOutletTempHH :=1;
			 IN.bSootFire :=1;
	END_IF


	IF (   IN.Dosing_Air_Inlet_PT.SF
			OR IN.Dosing_Air_Outlet_PT.SF
			OR IN.Chamber_Inlet_Temp.SF
			OR IN.Chamber_Outlet_Temp.SF
			OR IN.Chamber_PDT.SF
			OR IN.Dosing_Urea_Flowmeter.SF
			OR IN.Dosing_Urea_Inlet_PT.SF

		) THEN
		IN.bDosingUnitStop :=1;
	END_IF

	IF (IN.OP_Status ='Dosing Flushing')THEN
		Supply_Req.Request_GE[IN.EngineNumber] :=0; (* Supply start *)
	END_IF

(* soot blowing stop condition check with no delay time /////////////////////////////////////////////////////////////////////////*)

	IF(IN.Blower_Air_Inlet_PT.LL=1
	OR IN.Blower_Air_Inlet_PT.SF)THEN
		IN.bSootBlowingStop:=1;
		Supply_Req.Request_GE[IN.EngineNumber]:=0;
	END_IF


END_FUNCTION_BLOCK