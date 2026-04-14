PROGRAM SupplyPumpStopProcess
VAR
	iTmpCnt2:INT:=0;
	iChangeOverCnt:INT:=0;
	iStartTrial:INT:=2;
	icountpump2run: INT;
	icountpump1run: INT;
END_VAR
	SupplyPumpStopCnt:= SupplyPumpStopCnt+1;

	CASE  SupplyPumpStopState OF
	 	0:(*supply pump run check *)

			IF(SupplyStarter.iNo1SupplyPumpRunning =1 OR SupplyStarter.iNo2SupplyPumpRunning =1) THEN
				SupplyPumpStopState :=SupplyPumpStopState+1;
				SupplyPumpStopCnt:=0;
			ELSE
				SupplyPumpStopState :=40;
			END_IF

	 	1: (*check pump control 1: remote/ 0:local*)
			IF( CMN.Supply_Pump_Auto.PV=1)THEN
				 SupplyPumpStopState := SupplyPumpStopState+1; (*auto stop*)
				 SupplyPumpStopCnt:=0;
			ELSE
				 SupplyPumpStopState :=20; (*manual stop*)
				 SupplyPumpStopCnt:=0;
			END_IF
		2: (*check pump run number*)
			IF(SupplyStarter.iNo1SupplyPumpRunning =1) THEN
				 SupplyPumpStopState := SupplyPumpStopState+1; (* no1 *)
				 SupplyPumpStopCnt:=0;
			ELSIF(SupplyStarter.iNo2SupplyPumpRunning =1) THEN (* no2 *)
				 SupplyPumpStopState :=10;
				 SupplyPumpStopCnt:=0;
			ELSIF(SupplyStarter.iNo1SupplyPumpRunning =0 AND SupplyStarter.iNo1SupplyPumpRunning =0)  THEN
				 SupplyPumpStopState :=40;
				 SupplyPumpStopCnt:=0;
			END_IF

			IF (SupplyPumpStopCnt> 10* uliTick100ms	) THEN
					SupplyPumpStopState :=40;
					SupplyPumpStopCnt:=0;
			END_IF

		3: (* check supply no1 pump remote and abnormal*)
			IF ( SupplyStarter.iNo1SupplyPumpRemote =1 AND
				 SupplyStarter.iNo1SupplyPumpAbnormal =0
			) THEN
				SupplyPumpStopState := SupplyPumpStopState+1;
				SupplyPumpStopCnt:=0;
			ELSE
				SupplyPumpStopState :=40;
				SupplyPumpStopCnt:=0;
			END_IF
		4: (* no1 supply pump stop flag=1*)
			iNo1PumpStop:=1;
			IF ( SupplyPumpStopCnt> 1* uliTick100ms	) THEN
				SupplyPumpStopState :=SupplyPumpStopState+1;
				SupplyPumpStopCnt:=0;
			END_IF
		5: (* check no1 supply pump run off*)
			IF(SupplyStarter.iNo1SupplyPumpRunning =0) THEN
				SupplyPumpStopState :=40;
				SupplyPumpStopCnt:=0;
			ELSE
				IF (SupplyPumpStopCnt> 10* uliTick100ms	) THEN
					SupplyPumpStopState :=40;
					SupplyPumpStopCnt:=0;
				END_IF
			END_IF


		10: (* check supply no2 pump remote and abnormal*)
			IF ( SupplyStarter.iNo2SupplyPumpRemote =1 AND
				 SupplyStarter.iNo2SupplyPumpAbnormal =0
			) THEN
				SupplyPumpStopState := SupplyPumpStopState+1;
				SupplyPumpStopCnt:=0;
			ELSE
				SupplyPumpStopState :=40;
				SupplyPumpStopCnt:=0;
			END_IF
		11: (* no2 supply pump stop flag=1*)
			iNo2PumpStop:=1;
			IF ( SupplyPumpStopCnt> 1* uliTick100ms	) THEN
				SupplyPumpStopState :=SupplyPumpStopState+1;
				SupplyPumpStopCnt:=0;
			END_IF
		12: (* check no2 supply pump run off*)
			IF(SupplyStarter.iNo2SupplyPumpRunning =0) THEN
				SupplyPumpStopState :=40;
				SupplyPumpStopCnt:=0;
			ELSE
				IF (SupplyPumpStopCnt> 10* uliTick100ms	) THEN
					SupplyPumpStopState :=40;
					SupplyPumpStopCnt:=0;
				END_IF
			END_IF

		20: (* check supply pump number manual start*)
			IF( Supply_Pump1_Manual_Stop_flag=1)THEN
				SupplyPumpStopState :=SupplyPumpStopState+1;
				SupplyPumpStopCnt:=0;
			ELSIF (Supply_Pump2_Manual_Stop_flag=1)THEN
				SupplyPumpStopState :=30;
				SupplyPumpStopCnt:=0;
			END_IF

			IF (SupplyPumpStopCnt> 10* uliTick100ms	) THEN
					SupplyPumpStopState :=40;
					SupplyPumpStopCnt:=0;
			END_IF
		21:(* check supply pump 1 manual run request off*)
			Supply_Req.Request_Manual_1 :=0;
			IF ( SupplyPumpStopCnt> 1* uliTick100ms	) THEN
				SupplyPumpStopState :=SupplyPumpStopState+1;
				SupplyPumpStopCnt:=0;
			END_IF
		22:
			(* check supply no1 pump remote and abnormal*)
			IF ( SupplyStarter.iNo1SupplyPumpRemote =1 AND
				 SupplyStarter.iNo1SupplyPumpAbnormal =0
			) THEN
				SupplyPumpStopState := SupplyPumpStopState+1;
				SupplyPumpStopCnt:=0;
			ELSE
				SupplyPumpStopState :=40;
				SupplyPumpStopCnt:=0;
			END_IF
		23: (* set no1 supply pump stop flag=1*)
				iNo1PumpStop:=1;
			IF ( SupplyPumpStopCnt> 1* uliTick100ms	) THEN
				SupplyPumpStopState :=SupplyPumpStopState+1;
				SupplyPumpStopCnt:=0;
			END_IF

		24: (* check no1 supply pump run off*)
			IF(SupplyStarter.iNo1SupplyPumpRunning =0) THEN
				SupplyPumpStopState :=40;
				SupplyPumpStopCnt:=0;
			ELSE
				IF (SupplyPumpStopCnt> 10* uliTick100ms	) THEN
					SupplyPumpStopState :=40;
					SupplyPumpStopCnt:=0;
				END_IF
			END_IF

		30: (* set supply pump 2 manual run request off*)
				Supply_Req.Request_Manual_2 :=0;

			IF ( SupplyPumpStopCnt> 1* uliTick100ms	) THEN
				SupplyPumpStopState :=SupplyPumpStopState+1;
				SupplyPumpStopCnt:=0;
			END_IF
		31:
			(* check supply no2 pump remote and abnormal*)
			IF ( SupplyStarter.iNo2SupplyPumpRemote =1 AND
				 SupplyStarter.iNo2SupplyPumpAbnormal =0
			) THEN
				SupplyPumpStopState := SupplyPumpStopState+1;
				SupplyPumpStopCnt:=0;
			ELSE
				SupplyPumpStopState :=40;
				SupplyPumpStopCnt:=0;
			END_IF
		32: (* set no2 supply pump stop flag=1*)
				iNo2PumpStop:=1;
			IF ( SupplyPumpStopCnt> 1* uliTick100ms	) THEN
				SupplyPumpStopState :=SupplyPumpStopState+1;
				SupplyPumpStopCnt:=0;
			END_IF
		33: (* check no2 supply pump run off*)
			IF(SupplyStarter.iNo2SupplyPumpRunning =0) THEN
				SupplyPumpStopState :=40;
				SupplyPumpStopCnt:=0;
			ELSE
				IF (SupplyPumpStopCnt> 10* uliTick100ms	) THEN
					SupplyPumpStopState :=40;
					SupplyPumpStopCnt:=0;
				END_IF
			END_IF

		40: (* supply pump start flag off  *)

			IF ( SupplyPumpStopCnt >5) THEN  (*// wait 10 sec, supply pump is not running  *)
				SupplyPumpStop:=FALSE;
				Supply_Pump1_Manual_Stop_flag:=FALSE;
				Supply_Pump2_Manual_Stop_flag:=FALSE;
				SupplyPumpStopState :=0;
				SupplyPumpStopCnt:=0;
			END_IF
	END_CASE
END_PROGRAM