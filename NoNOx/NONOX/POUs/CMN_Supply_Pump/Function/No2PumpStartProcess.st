PROGRAM No2PumpStartProcess (*manual no1 pump start process*)
VAR

END_VAR
  iNo2PumpStartCnt:= iNo2PumpStartCnt+1;

	CASE  iNo2PumpStartState OF
0: 	(* check pump run signal  *)
		 	IF ( SupplyStarter.iNo2SupplyPumpRunning =0) THEN
				 iNo2PumpStartState := iNo2PumpStartState+1;
				 iNo2PumpStartCnt:=0;
			ELSE
				 iNo2PumpStartState :=30;
				 iNo2PumpStartCnt:=0;
			END_IF

		1:	(* delay  *)
			IF ( iNo2PumpStartCnt >1) THEN
				 iNo2PumpStartState := iNo2PumpStartState+1;
				 iNo2PumpStartCnt:=0;
			END_IF;

		2: 	 (* //pump start signal on *)
				No2_Supply.Pump_Start_Cmd.AV :=1;
				No2_Supply.Pump_Stop_Cmd.AV :=0;
				SupplyStarter.iNo2SupplyPumpStartCmd:=1;
				SupplyStarter.iNo2SupplyPumpStopCmd:=0;
				IF ( iNo2PumpStartCnt >1) THEN
					 iNo2PumpStartState := iNo2PumpStartState+1;
					 iNo2PumpStartCnt:=0;
				END_IF;
		3:	 (*check supply pump run on*)
			IF(SupplyStarter.iNo2SupplyPumpRunning =1) THEN
					datPump2Start:= datDateNow;
					uiRunningSupplyPumpNo:=2;
					iNo2PumpStartState :=30;
					iNo2PumpStartCnt:=0;
			ELSE
				IF ( iNo2PumpStartCnt > 10* uliTick100ms) THEN (*//delay 10sec and check pumpfail   *)
					 al_CMN_SystemAlarm.Bits.No2SupplyPumpFail:=1;

					 iNo2PumpStartState :=30;
					 iNo2PumpStartCnt:=0;
				END_IF
			END_IF

		30:

			IF ( iNo2PumpStartCnt >1* uliTick100ms) THEN
				uiRunningSupplyPumpNo:=2;
				No2_Supply.Pump_Start_Cmd.AV :=0;
				No2_Supply.Pump_Stop_Cmd.AV :=0;
				SupplyStarter.iNo2SupplyPumpStartCmd:=0;
				SupplyStarter.iNo2SupplyPumpStopCmd:=0;
				 iNo2PumpStart :=FALSE;
				 iNo2PumpStartState :=0;
				 iNo2PumpStartCnt:=0;
			END_IF;

	END_CASE
END_PROGRAM