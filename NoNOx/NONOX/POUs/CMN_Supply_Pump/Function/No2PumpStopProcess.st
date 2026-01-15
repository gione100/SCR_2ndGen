PROGRAM No2PumpStopProcess(*manual no1 pump stop process*)
VAR

END_VAR
	iNo2PumpStopCnt:= iNo2PumpStopCnt+1;

	CASE  iNo2PumpStopState OF
			0: 	(* check pump run signal  *)
		 	IF ( SupplyStarter.iNo2SupplyPumpRunning =1) THEN
				 iNo2PumpStopState := iNo2PumpStopState+1;
				 iNo2PumpStopCnt:=0;
			ELSE
				 iNo2PumpStopState :=30;
				 iNo2PumpStopCnt:=0;
			END_IF

		1: 	  (*delay*)
			IF ( iNo2PumpStopCnt > 1) THEN
				 iNo2PumpStopState := iNo2PumpStopState+1;
				 iNo2PumpStopCnt:=0;
			END_IF

		2:	(* supply pump stop signal on*)
			 	No2_Supply.Pump_Start_Cmd.AV :=0;
				No2_Supply.Pump_Stop_Cmd.AV :=1;
				SupplyStarter.iNo2SupplyPumpStartCmd:=0;
				SupplyStarter.iNo2SupplyPumpStopCmd:=1;
				IF ( iNo2PumpStopCnt > 1) THEN
					 iNo2PumpStopState := iNo2PumpStopState+1;
					 iNo2PumpStopCnt:=0;
				END_IF


		3:	 (* check supply pump run off*)
			IF(SupplyStarter.iNo2SupplyPumpRunning =0) THEN
					iNo2PumpStopState :=30;
					iNo2PumpStopCnt:=0;
					datPump2RunningTime :=T#0S;
			ELSE
				IF ( iNo2PumpStopCnt > 10* uliTick100ms) THEN (* delay 10sec and check pumpfail   *)
					 al_CMN_SystemAlarm.Bits.No2SupplyPumpFail:=1;
					 iNo2PumpStopState :=30;
					 iNo2PumpStopCnt:=0;
				END_IF
			END_IF

		30:
			IF ( iNo2PumpStopCnt >1* uliTick100ms) THEN
					No2_Supply.Pump_Start_Cmd.AV :=0;
					No2_Supply.Pump_Stop_Cmd.AV :=0;
					SupplyStarter.iNo2SupplyPumpStartCmd:=0;
					SupplyStarter.iNo2SupplyPumpStopCmd:=0;
					iNo2PumpStop :=FALSE;
					iNo2PumpStopState :=0;
					iNo2PumpStopCnt:=0;
			END_IF;

	END_CASE
END_PROGRAM