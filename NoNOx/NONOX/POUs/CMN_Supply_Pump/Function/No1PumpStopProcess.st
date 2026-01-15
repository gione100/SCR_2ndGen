PROGRAM No1PumpStopProcess(*manual no1 pump stop process*)
VAR

END_VAR
iNo1PumpStopCnt:= iNo1PumpStopCnt+1;

	CASE  iNo1PumpStopState OF 
	0: 	(* check pump run signal  *)
		 	IF ( SupplyStarter.iNo1SupplyPumpRunning =1) THEN
				 iNo1PumpStopState := iNo1PumpStopState+1;
				 iNo1PumpStopCnt:=0;
			ELSE
				 iNo1PumpStopState :=30;
				 iNo1PumpStopCnt:=0;
			END_IF

		1: 	  (*delay*)
			IF ( iNo1PumpStopCnt > 1) THEN
				 iNo1PumpStopState := iNo1PumpStopState+1;
				 iNo1PumpStopCnt:=0;
			END_IF

		2:	(* supply pump stop signal on*)
			 	No1_Supply.Pump_Start_Cmd.AV :=0;
				No1_Supply.Pump_Stop_Cmd.AV :=1;
				SupplyStarter.iNo1SupplyPumpStartCmd:=0;
				SupplyStarter.iNo1SupplyPumpStopCmd:=1;

				IF ( iNo1PumpStopCnt >1) THEN
					 iNo1PumpStopState := iNo1PumpStopState+1;
					 iNo1PumpStopCnt:=0;
				END_IF;

		3:	 (* check supply pump run off*)
			IF(SupplyStarter.iNo1SupplyPumpRunning =0) THEN
					iNo1PumpStopState :=30;
					iNo1PumpStopCnt:=0;
					datPump1RunningTime :=T#0S;
			ELSE
				IF ( iNo1PumpStopCnt > 10* uliTick100ms) THEN (* delay 10sec and check pumpfail   *)
					 al_CMN_SystemAlarm.Bits.No1SupplyPumpFail:=1;
					 iNo1PumpStopState :=30;
					 iNo1PumpStopCnt:=0;
				END_IF
			END_IF

		30:
			IF ( iNo1PumpStopCnt >1* uliTick100ms) THEN
					No1_Supply.Pump_Start_Cmd.AV :=0;
					No1_Supply.Pump_Stop_Cmd.AV :=0;
					SupplyStarter.iNo1SupplyPumpStartCmd:=0;
					SupplyStarter.iNo1SupplyPumpStopCmd:=0;

					iNo1PumpStop :=FALSE;
					iNo1PumpStopState :=0;
					iNo1PumpStopCnt:=0;
			END_IF;

	END_CASE
END_PROGRAM