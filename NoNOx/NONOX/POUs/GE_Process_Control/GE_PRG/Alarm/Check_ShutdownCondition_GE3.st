PROGRAM Check_ShutdownCondition_GE3
VAR_IN_OUT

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


	cntReset_Alarm_Delay: BOOL;

	cntGEshutdown: UINT;
	countshutdown: UINT;
	count: UINT;
END_VAR
cntGEshutdown:=cntGEshutdown+1;

	IF (   No3.Dosing_Air_Inlet_PT.SF
			OR No3.Dosing_Air_Outlet_PT.SF
			OR No3.Chamber_Inlet_Temp.SF
			OR No3.Chamber_Outlet_Temp.SF
			OR No3.Chamber_PDT.SF
			OR No3.Dosing_Urea_Flowmeter.SF
			OR No3.Dosing_Urea_Inlet_PT.SF
		) THEN
		No3.bDosingUnitStop :=1;;

	END_IF

(* dosing stop condition check with no delay time /////////////////////////////////////////////////////////////////////////*)

	IF ( No3.Dosing_Urea_Flowmeter.HH OR
		No3.Dosing_Urea_Flowmeter.LL ) THEN
		No3.bDosingUnitStop :=1;

	END_IF

	IF (  No3.Dosing_Urea_Inlet_PT.LL) THEN
		 No3.bDosingUnitStop :=1;
		 No3.stDosingStopCond.Bits.DosingUreaInletPTFail:=1;

	END_IF

	IF (  No3.Dosing_Air_Inlet_PT.LL) THEN
		 No3.bDosingUnitStop :=1;
		 No3.stDosingStopCond.Bits.DosingAirInletPTFail:=1;

	END_IF

	IF ( No3.Dosing_Air_Outlet_PT.LL) THEN
			 No3.bDosingUnitStop :=1;
			 No3.stDosingStopCond.Bits.DosingAirOutletPTFail:=1;

	END_IF


	IF (  No3.Chamber_Inlet_Temp.LL) THEN
			 No3.bDosingUnitStop :=1;
			 No3.stDosingStopCond.Bits.ChamberInletTempLL:=1;

	END_IF

	IF ( No3.Chamber_Inlet_Temp.HH) THEN
			 No3.bDosingUnitStop :=1;
			 No3.stDosingStopCond.Bits.ChamberInletTempHH :=1;

	END_IF

	IF ( No3.Chamber_PDT.HH OR No3.Chamber_PDT.LO) THEN
			 No3.bDosingUnitStop :=1;
			 No3.stDosingStopCond.Bits.ChamberPDTFail:=1;

	END_IF

	IF ( No3.Chamber_Outlet_Temp.LL) THEN
			 No3.bDosingUnitStop :=1;
			 No3.stDosingStopCond.Bits.ChamberOutletTempLL:=1;

	END_IF

	IF ( No3.Chamber_Outlet_Temp.HH) THEN
			 No3.bDosingUnitStop :=1;
			 No3.stDosingStopCond.Bits.ChamberOutletTempHH :=1;
			 No3.bSootFire :=1;

	END_IF


	IF(bScrStopFromSupplyUnit=1)THEN
		No3.bDosingUnitStop :=1;
	END_IF

	IF(No3.ioFault.Bits.NOx_compensation_timeout=1)THEN
		No3.bDosingUnitStop :=1;
	END_IF

	IF( No3.bDosingUnitStop=1)THEN
		count:=count+1;
		IF(count>10)THEN
			Supply_Req.Request_GE[No3.EngineNumber] :=0;
			No3.Dosing_Urea_Sol_VV.AV:=0;
			No3.SCR_Allowed_Stop_Temp:=1;
			No3.Engage_SCR_Temp:=0;
			No3.SCR_Allowed_Start_Temp:=0;
			No3.GE_TIER2_MODE_Active := 0;
			No3.DosingPIDbFirstTime:=TRUE;
	(*		No3.iDosingPIDCnt:=0;*)
			No3.ioFault.Bits.NOx_compensation_timeout:=0;
			No3.bSootFire:=0;
		END_IF
	ELSE
		count:=0;
	END_IF

(* GE  emcy stop *)
	IF (al_GE_SystemAlarm.Bits.Emergency_Stop	) THEN
		No3.bDosingUnitStop :=1;
	END_IF

(* soot blowing stop condition check with no delay time /////////////////////////////////////////////////////////////////////////*)

	IF(No3.Blower_Air_Inlet_PT.LL=1
	OR No3.Blower_Air_Inlet_PT.SF)THEN
		No3.bSootBlowingStop:=1;
		Supply_Req.Request_GE[No3.EngineNumber]:=0;

	END_IF

END_PROGRAM