PROGRAM No1PumpStartProcess (*manual no1 pump start process*)
VAR

END_VAR
  iNo1PumpStartCnt:= iNo1PumpStartCnt+1;

	CASE  iNo1PumpStartState OF
		0: 	(* check pump run signal  *)
		 	IF ( SupplyStarter.iNo1SupplyPumpRunning =0) THEN
				 iNo1PumpStartState := iNo1PumpStartState+1;
				 iNo1PumpStartCnt:=0;
			ELSE
				 iNo1PumpStartState :=30;
				 iNo1PumpStartCnt:=0;
			END_IF

		1:	(* delay  *)
			IF ( iNo1PumpStartCnt >1) THEN
				 iNo1PumpStartState := iNo1PumpStartState+1;
				 iNo1PumpStartCnt:=0;
			END_IF;
		2: 	 (* //pump start signal on *)
				No1_Supply.Pump_Start_Cmd.AV :=1;
				No1_Supply.Pump_Stop_Cmd.AV :=0;
				SupplyStarter.iNo1SupplyPumpStartCmd:=1;
				SupplyStarter.iNo1SupplyPumpStopCmd:=0;
				IF ( iNo1PumpStartCnt >1) THEN
					 iNo1PumpStartState := iNo1PumpStartState+1;
					 iNo1PumpStartCnt:=0;
				END_IF;
		3:	 (*check supply pump run on*)
			IF(SupplyStarter.iNo1SupplyPumpRunning =1) THEN
 					datPump1Start:= datDateNow;
					uiRunningSupplyPumpNo:=1;
					iNo1PumpStartState :=30;
					iNo1PumpStartCnt:=0;
			ELSE
				IF ( iNo1PumpStartCnt > 10* uliTick100ms) THEN (*//delay 10sec and check pumpfail   *)
					 al_CMN_SystemAlarm.Bits.No1SupplyPumpFail:=1;

					 iNo1PumpStartState :=30;
					 iNo1PumpStartCnt:=0;
				END_IF
			END_IF

		30:
			IF ( iNo1PumpStartCnt >1* uliTick100ms) THEN

				No1_Supply.Pump_Start_Cmd.AV :=0;
				No1_Supply.Pump_Stop_Cmd.AV :=0;
				SupplyStarter.iNo1SupplyPumpStartCmd:=0;
				SupplyStarter.iNo1SupplyPumpStopCmd:=0;
				 iNo1PumpStart :=FALSE;
				 iNo1PumpStartState :=0;
				 iNo1PumpStartCnt:=0;
			END_IF;
	END_CASE
END_PROGRAM