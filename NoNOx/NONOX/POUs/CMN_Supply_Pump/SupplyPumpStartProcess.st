PROGRAM SupplyPumpStartProcess
VAR
	iTmpCnt2:INT:=0;
	iChangeOverCnt:INT:=0;
	iStartTrial:INT:=2;
	icountpump2run: INT;
	icountpump1run: INT;
END_VAR
	SupplyPumpStartCnt:= SupplyPumpStartCnt+1;

	CASE  SupplyPumpStartState OF
	 	0: (*supply pump run check *)
			IF(SupplyStarter.iNo1SupplyPumpRunning =1 OR SupplyStarter.iNo2SupplyPumpRunning =1) THEN
				SupplyPumpStartState :=40;
				SupplyPumpStartCnt:=0;
			ELSE
				SupplyPumpStartState :=SupplyPumpStartState+1;
			END_IF

		1:
			IF( CMN.Supply_Pump_Auto.PV=1)THEN (*check pump control 1: remote/ 0:local*)
				IF (SupplyPumpStartCnt> 1* uliTick100ms	) THEN
					SupplyPumpStartState :=SupplyPumpStartState+1; (*auto start*)
					SupplyPumpStartCnt:=0;
				END_IF
			ELSE
				IF (SupplyPumpStartCnt> 1* uliTick100ms	) THEN
					SupplyPumpStartState :=20; (*manual start*)
					SupplyPumpStartCnt:=0;
				END_IF
			END_IF

		2: (*check pump auto start number*)
			IF ( LP.PROCESS_SCR.bSupplyPumpNo =0) THEN(*no1 *)
				 SupplyPumpStartState := SupplyPumpStartState+1;
				 SupplyPumpStartCnt:=0;
			ELSE (*no2 *)
				 SupplyPumpStartState :=10;
				 SupplyPumpStartCnt:=0;
			END_IF

		3: (* check supply no1 pump remote and abnormal*)
			IF ( SupplyStarter.iNo1SupplyPumpRemote =1 AND
				 SupplyStarter.iNo1SupplyPumpAbnormal =0
			) THEN
				SupplyPumpStartState := SupplyPumpStartState+1;
				SupplyPumpStartCnt:=0;
			ELSE
				SupplyPumpStartState :=40;
				SupplyPumpStartCnt:=0;
			END_IF
		4: (* no1 supply pump start flag=1*)
			iNo1PumpStart:=1;
			IF ( SupplyPumpStartCnt> 1* uliTick100ms	) THEN
				SupplyPumpStartState :=SupplyPumpStartState+1;
				SupplyPumpStartCnt:=0;
			END_IF
		5: (* check no1 supply pump run on*)
			IF(SupplyStarter.iNo1SupplyPumpRunning =1) THEN
				SupplyPumpStartState :=40;
				SupplyPumpStartCnt:=0;
			ELSE
				IF (SupplyPumpStartCnt> 10* uliTick100ms	) THEN
					SupplyPumpStartState :=40;
					SupplyPumpStartCnt:=0;
				END_IF
			END_IF


		10: (* check supply no2 pump remote and abnormal*)
			IF ( SupplyStarter.iNo2SupplyPumpRemote =1 AND
				 SupplyStarter.iNo2SupplyPumpAbnormal =0
			) THEN
				SupplyPumpStartState := SupplyPumpStartState+1;
				SupplyPumpStartCnt:=0;
			ELSE
				SupplyPumpStartState :=40;
				SupplyPumpStartCnt:=0;
			END_IF
		11: (* no2 supply pump start flag=1*)
			iNo2PumpStart:=1;
			IF ( SupplyPumpStartCnt> 1* uliTick100ms	) THEN
				SupplyPumpStartState :=SupplyPumpStartState+1;
				SupplyPumpStartCnt:=0;
			END_IF
		12: (* check no2 supply pump run on*)
			IF(SupplyStarter.iNo2SupplyPumpRunning =1) THEN
				SupplyPumpStartState :=40;
				SupplyPumpStartCnt:=0;
			ELSE
				IF (SupplyPumpStartCnt> 10* uliTick100ms	) THEN
					SupplyPumpStartState :=40;
					SupplyPumpStartCnt:=0;
				END_IF
			END_IF

		20: (* check supply pump number manual start*)
			IF( Supply_Pump1_Manual_Start_flag=1)THEN
				SupplyPumpStartState :=SupplyPumpStartState+1;
				SupplyPumpStartCnt:=0;
			ELSIF (Supply_Pump2_Manual_Start_flag=1)THEN
				SupplyPumpStartState :=31;
				SupplyPumpStartCnt:=0;
			END_IF


		21: (* check supply pump 1 manual start*)
			IF(SupplyStarter.iNo1SupplyPumpRunning =0)THEN
				SupplyPumpStartState :=SupplyPumpStartState+1;
			ELSE
				SupplyPumpStartState :=40;
				SupplyPumpStartCnt:=0;
			END_IF

		22: (* check supply pump 1 manual run request on*)
			Supply_Req.Request_Manual_1 :=1;
			IF ( SupplyPumpStartCnt> 1* uliTick100ms	) THEN
				SupplyPumpStartState :=SupplyPumpStartState+1;
				SupplyPumpStartCnt:=0;
			END_IF
		23: (* set no1 supply pump start flag=1*)
				iNo1PumpStart:=1;
			IF ( SupplyPumpStartCnt> 1* uliTick100ms	) THEN
				SupplyPumpStartState :=SupplyPumpStartState+1;
				SupplyPumpStartCnt:=0;
			END_IF

		24: (* check no1 supply pump run on*)
			IF(SupplyStarter.iNo1SupplyPumpRunning =1) THEN

				SupplyPumpStartState :=40;
				SupplyPumpStartCnt:=0;
			ELSE
				IF (SupplyPumpStartCnt> 10* uliTick100ms	) THEN
					SupplyPumpStartState :=40;
					SupplyPumpStartCnt:=0;
				END_IF
			END_IF

		31: (* check supply pump 2 manual start*)
			IF(SupplyStarter.iNo2SupplyPumpRunning =0)THEN
				SupplyPumpStartState :=SupplyPumpStartState+1;
			ELSE
				SupplyPumpStartState :=40;
				SupplyPumpStartCnt:=0;
			END_IF
		32: (* set supply pump 2 manual run request on*)
				Supply_Req.Request_Manual_2 :=1;
			IF ( SupplyPumpStartCnt> 1* uliTick100ms	) THEN
				SupplyPumpStartState :=SupplyPumpStartState+1;
				SupplyPumpStartCnt:=0;
			END_IF

		33: (* set no2 supply pump start flag=1*)
				iNo2PumpStart:=1;
			IF ( SupplyPumpStartCnt> 1* uliTick100ms	) THEN
				SupplyPumpStartState :=SupplyPumpStartState+1;
				SupplyPumpStartCnt:=0;
			END_IF
		34: (* check no2 supply pump run on*)
			IF(SupplyStarter.iNo2SupplyPumpRunning =1) THEN
				SupplyPumpStartState :=40;
				SupplyPumpStartCnt:=0;
			ELSE
				IF (SupplyPumpStartCnt> 10* uliTick100ms	) THEN
					SupplyPumpStartState :=40;
					SupplyPumpStartCnt:=0;
				END_IF
			END_IF

		40: (* supply pump start flag off  *)
			IF ( SupplyPumpStartCnt >5) THEN  (*// wait 10 sec, supply pump is not running  *)
				SupplyPumpStart:=FALSE;
				Supply_Pump1_Manual_Start_flag:=FALSE;
				Supply_Pump2_Manual_Start_flag:=FALSE;
				SupplyPumpStartState :=0;
				SupplyPumpStartCnt:=0;
			END_IF
	END_CASE
END_PROGRAM