PROGRAM Check_ShutdownCondition
VAR
	iTmp:WORD;
 (*ConvertBit:ConvertBit2Word;*)
	Emergencystop_value1:BOOL;
	Emergencystop_value2:BOOL;
	Emergencystop_value3:BOOL;

	PT0S:TIME:=T#0S;
	PT2S:TIME:=T#2S;
	PT3S:TIME:=T#3S;
	PT6S:TIME:=T#6S;
	PT10S:TIME:=T#10S;
	PT30S:TIME:=T#30S;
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

	oldSupplyUnitChangeOverTrial: INT;
	oldSupplyUnitChangeOverTrial2: INT;
	count: UINT;
	countstop: UINT;
	countstop2: UINT;
	Dosing_Urea_Inlet_PT_TON: TON;
	Dosing_Air_Inlet_PT_TON_Alarm: BOOL;
	Dosing_Air_Outlet_PT_TON_Alarm: BOOL;
	Dosing_Urea_Inlet_PT_TON_Alarm: BOOL;
	Safety_RBV_position1: BOOL;
	Safety_RBV_position2: BOOL;
	RBV_PDT_OverPressure_cnt1: UINT;
	RBV_PDT_OverPressure_cnt2: UINT;
	Dosing_Urea_flowmter_shutdown: INT;
	Dosing_Urea_flowmter_shutdown_count: UINT;
	sootblowing_Air_Inlet_PT_shtdown: INT;
	sootblowing_Air_Inlet_PT_shtdown_count: UINT;
END_VAR
count:=count+1;
	IF(bScrStopFromSupplyUnit=1)THEN
		bDosingUnitStop :=1;
	END_IF

	IF (
		LP.Dosing_Urea_Flowmeter.SF
		OR LP.Dosing_Urea_Inlet_PT.SF
		OR LP.Dosing_Air_Inlet_PT.SF
		OR LP.Dosing_Air_Outlet_PT.SF
		OR LP.Chamber_Inlet_Temp.SF
		OR LP.Chamber_Outlet_Temp.SF
		OR LP.Blower_Air_Inlet_PT.SF
		OR LP.Chamber_PDT.SF
		) THEN
			bDosingUnitStop :=1;
	END_IF

(*scr shutdown condition -> dosing shutdown debug code number based by functional description*)
	IF ( DI_3.Bits.EmergencyStop=0 ) THEN
		LP_Dosing_Shutdown_Debug_Code[6]:=TRUE;
	END_IF
	IF ( DI_1.Bits.ESDBridge=0 ) THEN
		LP_Dosing_Shutdown_Debug_Code[7]:=TRUE;
	END_IF
	IF ( DI_1.Bits.ESDECR=0 ) THEN
		LP_Dosing_Shutdown_Debug_Code[8]:=TRUE;
	END_IF

	IF ( LP.Low_Sulfur_Supplied.PV=0 ) THEN
		LP_Dosing_Shutdown_Debug_Code[9]:=TRUE;
	END_IF

	IF ( LP.Dosing_Urea_Flowmeter.LL =1	)THEN
		bDosingUnitStop :=1;
		LP_Dosing_Shutdown_Debug_Code[23]:=TRUE;
	END_IF
	IF ( LP.Dosing_Urea_Flowmeter.HH =1	)THEN
		bDosingUnitStop :=1;
		LP_Dosing_Shutdown_Debug_Code[24]:=TRUE;
	END_IF



	IF (uiShipNo=11)THEN
		 IF (LP.Dosing_Air_Inlet_PT.LL=1) THEN
			bDosingUnitStop :=1;
			LP_Dosing_Shutdown_Debug_Code[28]:=TRUE;
		 END_IF
		IF (LP.Dosing_Air_Outlet_PT.LL=1) THEN
		   	bDosingUnitStop :=1;
			LP_Dosing_Shutdown_Debug_Code[30]:=TRUE;
		 END_IF
	ELSE
		IF (LP.Dosing_Urea_Inlet_PT.LL=1) THEN
			bDosingUnitStop :=1;
			LP_Dosing_Shutdown_Debug_Code[26]:=TRUE;
		 END_IF
		IF (LP.Dosing_Air_Inlet_PT.LL=1) THEN
			bDosingUnitStop :=1;
			LP_Dosing_Shutdown_Debug_Code[28]:=TRUE;
		 END_IF
		IF (LP.Dosing_Air_Outlet_PT.LL=1) THEN
			bDosingUnitStop :=1;
			LP_Dosing_Shutdown_Debug_Code[30]:=TRUE;
		 END_IF
	END_IF

	 IF (LP.Chamber_Inlet_Temp.LL=1	) THEN
		bDosingUnitStop :=1;
		LP_Dosing_Shutdown_Debug_Code[32]:=TRUE;
	 END_IF

	IF (LP.Chamber_Inlet_Temp.HH=1 ) THEN
		bDosingUnitStop :=1;
		LP_Dosing_Shutdown_Debug_Code[33]:=TRUE;
	 END_IF

	IF (LP.Chamber_Outlet_Temp.HH=1 ) THEN
		bDosingUnitStop :=1;
		LP_Dosing_Shutdown_Debug_Code[35]:=TRUE;
	 END_IF

	IF (LP.Blower_Air_Inlet_PT.LL=1 ) THEN
		bDosingUnitStop :=1;
		LP_Dosing_Shutdown_Debug_Code[37]:=TRUE;
	 END_IF

	IF (LP.Chamber_PDT.LO =1) THEN
		bDosingUnitStop :=1;
		LP_Dosing_Shutdown_Debug_Code[39]:=TRUE;
	 END_IF

	IF (LP.Chamber_PDT.HH =1 ) THEN
		bDosingUnitStop :=1;
		LP_Dosing_Shutdown_Debug_Code[40]:=TRUE;
	 END_IF

	IF( LP_UDC.Temp_For_Udc_Inlet_1.HH=1 )THEN
		 bDosingUnitStop :=1;
		LP_Dosing_Shutdown_Debug_Code[42]:=TRUE;
	END_IF
	IF( LP_UDC.Temp_For_Udc_Inlet_2.HH=1 )THEN
		 bDosingUnitStop :=1;
		LP_Dosing_Shutdown_Debug_Code[43]:=TRUE;
	END_IF
	IF( LP_UDC.Temp_For_Udc_Inlet_3.HH=1 )THEN
		 bDosingUnitStop :=1;
		LP_Dosing_Shutdown_Debug_Code[44]:=TRUE;
	END_IF
	IF( LP_UDC.Temp_For_Udc_Inlet_1.SF=1 AND LP_UDC.Temp_For_Udc_Inlet_2.SF=1 )THEN
		 bDosingUnitStop :=1;
		LP_Dosing_Shutdown_Debug_Code[45]:=TRUE;
	END_IF

	IF( LP_UDC.Temp_For_Udc_Inlet_1.SF=1 AND LP_UDC.Temp_For_Udc_Inlet_3.SF=1 )THEN
		 bDosingUnitStop :=1;
		LP_Dosing_Shutdown_Debug_Code[46]:=TRUE;
	END_IF

	IF( LP_UDC.Temp_For_Udc_Inlet_2.SF=1 AND LP_UDC.Temp_For_Udc_Inlet_3.SF=1 )THEN
		 bDosingUnitStop :=1;
		LP_Dosing_Shutdown_Debug_Code[47]:=TRUE;
	END_IF

	IF( LP.RBV_PDT.HH= TRUE )THEN
		 bDosingUnitStop :=1;
		LP_Dosing_Shutdown_Debug_Code[51]:=TRUE;
	END_IF


	IF (ioFault2.Bits.UDCInletTempDeviationFaultAlarm)THEN
		 bDosingUnitStop :=1;
	 END_IF
(********************** burner emcy stop *************)
	(*IF(bDosingUnitStop =1)THEN
		LP_Burner.Emcy_Stop_For_Burner_Fuel_Pump.AV:=1;
	ELSE
		LP_Burner.Emcy_Stop_For_Burner_Fuel_Pump.AV:=0;
	END_IF*)

	IF( bDosingUnitStop=1)THEN
		countstop:=countstop+1;
		IF(countstop>10)THEN
			(*Supply_Req.Request_LP:=0;*);
		END_IF
	ELSE
		countstop:=0;
	END_IF

	IF (al_LP_SystemAlarm.Bits.Emergency_Stop) THEN
			bDosingUnitStop :=1;
			LP.Engage_SCR.AV:=0;
	END_IF


IF (LP_BURNER.iBlower_Reset.PV=TRUE) THEN
	LP_BURNER.Blower_Reset.AV:=TRUE;

ELSE
	LP_BURNER.Blower_Reset.AV:=FALSE;
END_IF

END_PROGRAM