PROGRAM SupplyUnitChangeOverProcess
VAR

	iSequenceCnt:UINT:=0;(* running cnt *)
	SupplyUnitChangeOverState:INT:=0;(*process check*)
END_VAR
  SupplyUnitChangeOverCnt:= SupplyUnitChangeOverCnt+1;

	CASE  SupplyUnitChangeOverState OF
		0:	(* supply pump change number check*)
			IF ( SupplyUnitChangeOverTrial <SupplyUnitChangeOverTrial_number)THEN
				 SupplyUnitChangeOverState :=SupplyUnitChangeOverState+1;
				 SupplyUnitChangeOverCnt:=0;
			ELSE
				 SupplyUnitChangeOverState :=30;
				 SupplyUnitChangeOverCnt:=0;
			END_IF

		1: (* supply pump run check*)
				IF ( uiRunningSupplyPumpNo =1) THEN (* no1 pump run ?*)
					 SupplyUnitChangeOverState := 6;
					SupplyUnitChangeOverCnt:=0;
				ELSIF ( uiRunningSupplyPumpNo =2) THEN (* no2 pump run ?*)
					 SupplyUnitChangeOverState :=15;
					 SupplyUnitChangeOverCnt:=0;

				END_IF
	(*	2: (* check pump no2 remote*)
				IF ( SupplyStarter.iNo2SupplyPumpRemote =0) THEN
					 SupplyUnitChangeOverState :=30;
					 SupplyUnitChangeOverCnt:=0;
				ELSE
					IF ( SupplyUnitChangeOverCnt > 1) THEN
						 SupplyUnitChangeOverState := SupplyUnitChangeOverState+1;
						 SupplyUnitChangeOverCnt:=0;
					END_IF
				END_IF
		3: (* check pump no2 abnormal*)
			IF ( SupplyStarter.iNo2SupplyPumpAbnormal=1) THEN
				 SupplyUnitChangeOverState :=30;
				 SupplyUnitChangeOverCnt:=0;
			ELSE
				IF ( SupplyUnitChangeOverCnt > 1) THEN
					 SupplyUnitChangeOverState := SupplyUnitChangeOverState+1;
					 SupplyUnitChangeOverCnt:=0;
				END_IF
			END_IF

		4: (* check pump no2 pump fail*)
			IF ( al_CMN_SystemAlarm.Bits.No2SupplyPumpFail=1) THEN
				 SupplyUnitChangeOverState :=30;
				 SupplyUnitChangeOverCnt:=0;
			ELSE
				IF ( SupplyUnitChangeOverCnt > 1) THEN
					 SupplyUnitChangeOverState := SupplyUnitChangeOverState+1;
					 SupplyUnitChangeOverCnt:=0;
				END_IF
			END_IF
		5:
			IF ( SupplyUnitChangeOverCnt > 1) THEN
				 SupplyUnitChangeOverState := SupplyUnitChangeOverState+1;
				 SupplyUnitChangeOverCnt:=0;
			END_IF*)
		6: (* set no2 supply pump start flag on*)
			iNo2PumpStart:=1;
			IF ( SupplyUnitChangeOverCnt >  1) THEN
				 SupplyUnitChangeOverState := SupplyUnitChangeOverState+1;
				 SupplyUnitChangeOverCnt:=0;
			END_IF

		7: (* check no2 supply pump run on *)
			IF ( SupplyStarter.iNo2SupplyPumpRunning=1) THEN
					IF ( SupplyUnitChangeOverCnt > 10* uliTick100ms) THEN
						 SupplyUnitChangeOverState := SupplyUnitChangeOverState+1;
						 SupplyUnitChangeOverCnt:=0;
					END_IF
			ELSE
					IF ( SupplyUnitChangeOverCnt > 10* uliTick100ms) THEN
						 SupplyUnitChangeOverState := 30;
						 SupplyUnitChangeOverCnt:=0;
					END_IF
			END_IF

		8: (* set no1 supply pump stop flag on*)
			iNo1PumpStop:=1;
			IF ( SupplyUnitChangeOverCnt > 1) THEN
				SupplyUnitChangeOverState := SupplyUnitChangeOverState+1;
				 SupplyUnitChangeOverCnt:=0;
			END_IF


		9: (* check no1 supply pump run off *)
			IF ( SupplyStarter.iNo1SupplyPumpRunning=0) THEN
				SupplyUnitChangeOverState := 30;
				 SupplyUnitChangeOverCnt:=0;
			ELSE
					IF ( SupplyUnitChangeOverCnt > 10* uliTick100ms) THEN
						 SupplyUnitChangeOverState := 30;
						 SupplyUnitChangeOverCnt:=0;
					END_IF
			END_IF


	(*	11: (* check pump no1 remote*)
				IF ( SupplyStarter.iNo1SupplyPumpRemote =0) THEN
					 SupplyUnitChangeOverState :=30;
					 SupplyUnitChangeOverCnt:=0;
				ELSE
					IF ( SupplyUnitChangeOverCnt > 0.1* uliTick100ms) THEN
						 SupplyUnitChangeOverState := SupplyUnitChangeOverState+1;
						 SupplyUnitChangeOverCnt:=0;
					END_IF
				END_IF
		12: (* check pump no1 abnormal*)
			IF ( SupplyStarter.iNo1SupplyPumpAbnormal=1) THEN
				 SupplyUnitChangeOverState :=30;
				 SupplyUnitChangeOverCnt:=0;
			ELSE
				IF ( SupplyUnitChangeOverCnt > 0.1* uliTick100ms) THEN
					 SupplyUnitChangeOverState := SupplyUnitChangeOverState+1;
					 SupplyUnitChangeOverCnt:=0;
				END_IF
			END_IF

		13: (* check pump no1 pump fail*)
			IF ( al_CMN_SystemAlarm.Bits.No1SupplyPumpFail=1) THEN
				 SupplyUnitChangeOverState :=30;
				 SupplyUnitChangeOverCnt:=0;
			ELSE
				IF ( SupplyUnitChangeOverCnt > 0.1* uliTick100ms) THEN
					 SupplyUnitChangeOverState := SupplyUnitChangeOverState+1;
					 SupplyUnitChangeOverCnt:=0;
				END_IF
			END_IF
		14: (*time delay for 10sec  /////////////////////////////////////////////////////////////////////*)
			IF ( SupplyUnitChangeOverCnt > 3* uliTick100ms) THEN
				 SupplyUnitChangeOverState := SupplyUnitChangeOverState+1;
				 SupplyUnitChangeOverCnt:=0;
			END_IF*)
		15: (* set no1 supply pump start flag on*)
			iNo1PumpStart:=1;
			IF ( SupplyUnitChangeOverCnt > 1) THEN
				 SupplyUnitChangeOverState := SupplyUnitChangeOverState+1;
				 SupplyUnitChangeOverCnt:=0;
			END_IF

		16: (* check no1 supply pump run on *)
			IF ( SupplyStarter.iNo1SupplyPumpRunning=1) THEN
					IF ( SupplyUnitChangeOverCnt > 10* uliTick100ms) THEN
						 SupplyUnitChangeOverState := SupplyUnitChangeOverState+1;
						 SupplyUnitChangeOverCnt:=0;
					END_IF
			ELSE
					IF ( SupplyUnitChangeOverCnt > 10* uliTick100ms) THEN
						 SupplyUnitChangeOverState := 30;
						 SupplyUnitChangeOverCnt:=0;
					END_IF
			END_IF

		17: (* set no2 supply pump stop flag on*)
			iNo2PumpStop:=1;
			IF ( SupplyUnitChangeOverCnt > 1) THEN
				SupplyUnitChangeOverState := SupplyUnitChangeOverState+1;
				 SupplyUnitChangeOverCnt:=0;
			END_IF


		18: (* check no2 supply pump run off *)
			IF ( SupplyStarter.iNo2SupplyPumpRunning=0) THEN
				 SupplyUnitChangeOverState := 30;
				 SupplyUnitChangeOverCnt:=0;
			ELSE
					IF ( SupplyUnitChangeOverCnt > 10* uliTick100ms) THEN
						 SupplyUnitChangeOverState := 30;
						 SupplyUnitChangeOverCnt:=0;
					END_IF
			END_IF


		30: (* Set changeover number +1 and changeover flag =0 *)
			IF ( SupplyUnitChangeOverCnt > 10) THEN
				SupplyUnitChangeOverTrial:= SupplyUnitChangeOverTrial+1;
		 		 SupplyUnitChangeOver :=0;
				SupplyUnitChangeOverState := 0;
				 SupplyUnitChangeOverCnt:=0;
			END_IF


	END_CASE
END_PROGRAM