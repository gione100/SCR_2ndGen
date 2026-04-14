PROGRAM BunerFOMonitoringProcess
VAR
	SUPPLY_RUNOFF:TON;
	PT15S:TIME:=T#15S;
	PT60S:TIME:=T#60S;
	PT10S:TIME:=T#10S;
	PT12S:TIME:=T#12S;
	PT2S:TIME:=T#2S;
	SUPPLY_ACTIVE:TON;
	cntSupplyUnitStop:DINT:=0;
	cntSupplyUnitStart:DINT:=0;
	cntSupplytrial_reset1: UINT;
	cntSupplytrial_reset2: UINT;
	countpumprunoff: UINT;
	countpumpstop: UINT;
	BurnerFOmonitoring: UINT;
END_VAR
	BurnerFOmonitoring:= BurnerFOmonitoring+1;

(*	Burner start interface okay  *)
	IF (
		( LP_BURNER.Burner_Common_Alarm.PV =1) AND
	 	(( LP_BURNER.NO1_Burner_FO_Pump_Abnormal.PV =1) OR
		( LP_BURNER.NO2_Burner_FO_Pump_Abnormal.PV =1))
		) THEN
		 stInterface.Bits.BurnerStartInterlockOkay :=1;
	ELSE
		 stInterface.Bits.BurnerStartInterlockOkay :=0;
	END_IF;
(*no1, no2 burner fuel pump abnormal*)
	IF(LP_BURNER.NO1_Burner_FO_Pump_Abnormal.PV=0 AND LP_BURNER.NO2_Burner_FO_Pump_Abnormal.PV=0)THEN
		LP.Engage_SCR.AV:=0;
	END_IF

END_PROGRAM