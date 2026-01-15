PROGRAM SequenceTask_CMN  (*  100ms  process sequence task*)
VAR
	iSequenceCnt:UINT:=0;
	iState :UINT:=0;
(*	//bUPS_POWER:BOOL; *)
	SUPPLY_ACTIVE:TON;
	SUPPLY_ACTIVE2:TON;
	SUPPLY_RUNOFF:TON;
	supplychangeoverdelay:UINT;
	PT15S:TIME:=T#15S;
	PT60S:TIME:=T#60S;
	PT10S:TIME:=T#10S;
	PT12S:TIME:=T#12S;
	PT2S:TIME:=T#2S;
	cntSupplyUnitStop:DINT:=0;
	cntSupplyUnitStart:DINT:=0;
	cntpumprun:DINT:=0;

	cntPumpfail2: UINT;
	cntPumpfail1: UINT;
	no2manualpumprundelay: INT;
	no1manualpumprundelay: INT;
	NO1PumpfailwaitTime:UINT:=15; (*sec*)
	NO2PumpfailwaitTime:UINT:=15; (*sec*)
	cntSupplytrial_reset2: INT;
	noautopumprundelay2: INT;

END_VAR
VAR_INPUT
	noautopumprundelay: INT;
	cntSupplytrial_reset1: INT;
END_VAR
iSequenceCnt:=iSequenceCnt+1;
cntSupplyUnitStart:=cntSupplyUnitStart+1;
(*  ////////////////////////////////////////////////////////////////////////////////////// *)
	 	UreaTankInterlockProcess();
		UreaTankMonitoringProcess();
		SupplyPumpMonitoringProcess();
		SupplyPumpShutdownProcess();
(*	//////////////////////////////////////////////////////////////////////////////////////// *)
(*	// pump manual start process  *)
(*
	IF (Supply_Pump1_Manual_Start_flag=1)THEN
		iNo1PumpStart:=1;
	END_IF;

	IF (	Supply_Pump2_Manual_Start_flag=1)THEN
		iNo2PumpStart:=1;
	END_IF;
(*	// pump manual stop process  *)
	IF (	Supply_Pump1_Manual_Stop_flag=1 )THEN
		iNo1PumpStop:=1;
	END_IF;

	IF (	Supply_Pump2_Manual_Stop_flag=1	)THEN
		iNo2PumpStop:=1;
	END_IF;
*)
(*	// pump auto start/stop process  *)
	(*IF (
		(No1_supply.Supply_Automode=1 AND
		(SupplyStarter.iNo1SupplyPumpRemote =1 AND SupplyStarter.iNo1SupplyPumpAbnormal =0) OR
		(No2_supply.Supply_Automode=1 AND
		(SupplyStarter.iNo2SupplyPumpRemote =1 AND SupplyStarter.iNo2SupplyPumpAbnormal =0)
		)THEN *)
	IF( Supply_Req.Request_Main=1 AND SupplyPumpStart=1)THEN
		SupplyPumpStartProcess();(* start*)

	ELSIF ( SupplyPumpStop=1)THEN
		SupplyPumpStopProcess();(* stop*)
	END_IF

	IF(SupplyUnitRunning=1)THEN
		SupplyUnitRunningProcess();
	END_IF

	IF ( SupplyUnitChangeOver ) THEN
		SupplyUnitChangeOverProcess();
	END_IF

	IF(iNo1PumpStart)THEN
		No1PumpStartProcess();
	END_IF

	IF(iNo2PumpStart)THEN
		No2PumpStartProcess();
	END_IF

	IF(iNo1PumpStop)THEN
		No1PumpStopProcess();
	END_IF

	IF(iNo2PumpStop)THEN
		No2PumpStopProcess();
	END_IF



END_PROGRAM