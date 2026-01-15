PROGRAM MGOPumpOperation_3097
VAR
	PTonTime:TIME:=T#4S;
	MGOPumpNo:INT:=0;
	MGO_ACTIVE:TON;
	count:UINT:=0;
	MGOEmcystopcount1:UINT:=0;
	MGOEmcystopcount2:UINT:=0;
	count2:UINT:=0;
	MGOStartRising:CheckRising;
	MGOStartFalling:CheckFalling;
	MGOStartRisingFlag:BOOL:=FALSE;
	MGOStartFallingFlag:BOOL:=FALSE;
	
	MGOAutoStart:BOOL;
	MGOAutoStop:BOOL;
	EmergencyRisingFlag:BOOL:=FALSE;
	EmergencyRising:CheckRising;
	MGOstartcount: UINT;
	MGOstopcount: UINT;
	MGOstartFlag: BOOL;
	MGOstopFlag: BOOL;
	MGOPumpOp: UINT;
	MGOpumpalarmcount:UINT:=300;
END_VAR
MGOPumpOp:=MGOPumpOp+1;

IF ( stControlParam.Bits.MGOPumpNo2) THEN
	   IF ( manMode2.Bits.MGOPumpNo) THEN
		   MGOPumpNo:=2;
		ELSE
		   MGOPumpNo:=1;
	   END_IF
ELSE
   MGOPumpNo:=1;
END_IF

IF ( al_LP_SystemAlarm.Bits.Emergency_Stop =1) THEN (*   Alarm....  Emergency stop: normal: 0, alarm: 1*)
		IF ( stControlParam.Bits.MGOPumpStartSigPulse) THEN
			MGOEmcystopcount1:=MGOEmcystopcount1+1;
			IF(MGOEmcystopcount1 <= 1*uSeqTick)THEN (*4sec delay *)

					LP.Burner_FO_Stop_AMS.AV:=1;
					LP.Burner_FO_No2_Stop_AMS.AV:=1;
			ELSE(*4sec delay stop signal on -> off*)
				LP.Burner_FO_Stop_AMS.AV:=0;
				LP.Burner_FO_No2_Stop_AMS.AV:=0;
			END_IF
		ELSE
			BurnerFORunStop:=0;
			LP.Burner_FO_Run_AMS.AV:=0;
			LP.Burner_FO_No2_Run_AMS.AV:=0;
			LP.Burner_FO_Stop_AMS.AV:=1;
			LP.Burner_FO_No2_Stop_AMS.AV:=1;
			MGOstartFlag:=0;
			MGOstopFlag:=0;
		END_IF

ELSE	(*   Normal....  Emergency stop: normal: 0, alarm: 1*)
		MGOEmcystopcount1:=	MGOEmcystopcount2:=0;
		IF ( manMode1.Bits.MGOPump_ManMode=1) THEN	(* 1: auto 0:manual *)
				IF ( stControlParam.Bits.MGOPumpStartSigPulse) THEN (* Pulse type  *)
						IF ( BurnerFORunStop=TRUE) THEN (*MGO pump start *)
								MGOstartFlag:=TRUE;
								MGOstopFlag:=FALSE;
						ELSE 					(*MGO pump stop*)
								MGOstartFlag:=FALSE;
								MGOstopFlag:=TRUE;
						END_IF

						IF (MGOstartFlag=TRUE)THEN
						 		MGOstartcount:=MGOstartcount+1;

								IF ( manMode2.Bits.MGOPumpNo) THEN (*	// No. 2 pump is selected *)
										LP.Burner_FO_Run_AMS.AV:=0;
										LP.Burner_FO_No2_Run_AMS.AV:=1;
										LP.Burner_FO_Stop_AMS.AV:=0;
										LP.Burner_FO_No2_Stop_AMS.AV:=0;
										IF(LP_burner.NO2_Burner_FO_Pump_Run.PV=1)THEN
												LP.Burner_FO_No2_Run_AMS.AV:=0;
												MGOstartcount:=0;
										ELSE
											IF( uiShipNo= 11)THEN
												IF(MGOstartcount >= MGOpumpalarmcount*uSeqTick)THEN (*10sec delay *)
													iofault2.Bits.Burner_fuel_pump_Fail_alarm:=1;
												END_IF
											END_IF
										END_IF
								ELSE(*	// No. 1 pump is selected *)
										LP.Burner_FO_Run_AMS.AV:=1;
										LP.Burner_FO_No2_Run_AMS.AV:=0;
										LP.Burner_FO_Stop_AMS.AV:=0;
										LP.Burner_FO_No2_Stop_AMS.AV:=0;
										IF(LP_burner.NO1_Burner_FO_Pump_Run.PV=1)THEN
												LP.Burner_FO_Run_AMS.AV:=0;
												MGOstartcount:=0;
										ELSE
											IF( uiShipNo= 11)THEN
												IF(MGOstartcount >= MGOpumpalarmcount*uSeqTick)THEN (*10sec delay *)
													iofault2.Bits.Burner_fuel_pump_Fail_alarm:=1;
												END_IF
											END_IF
										END_IF
								 END_IF;
						ELSE
							MGOstartcount:=0;
						END_IF

						IF(MGOstopFlag=TRUE)THEN
						 		MGOstopcount:=MGOstopcount+1;

							   	IF ( manMode2.Bits.MGOPumpNo) THEN
									(*	// No. 2 pump is selected *)
										LP.Burner_FO_Run_AMS.AV:=0;
										LP.Burner_FO_No2_Run_AMS.AV:=0;
										LP.Burner_FO_Stop_AMS.AV:=0;
										LP.Burner_FO_No2_Stop_AMS.AV:=1;

										IF(LP_burner.NO1_Burner_FO_Pump_Run.PV=0)THEN
												LP.Burner_FO_No2_Stop_AMS.AV:=0;
												MGOstopcount:=0;
										ELSE
											IF( uiShipNo= 11)THEN
												IF(MGOstopcount >= MGOpumpalarmcount*uSeqTick)THEN (*10sec delay *)
													iofault2.Bits.Burner_fuel_pump_Fail_alarm:=1;
												END_IF
											END_IF
										END_IF

								ELSE
									(*	// No. 1 pump is selected *)
										LP.Burner_FO_Run_AMS.AV:=0;
										LP.Burner_FO_No2_Run_AMS.AV:=0;
										 LP.Burner_FO_Stop_AMS.AV:=1;
										 LP.Burner_FO_No2_Stop_AMS.AV:=0;

										IF(LP_burner.NO1_Burner_FO_Pump_Run.PV=0)THEN
												LP.Burner_FO_Stop_AMS.AV:=0;
												MGOstopcount:=0;
										ELSE
											IF( uiShipNo= 11)THEN
												IF(MGOstopcount >= MGOpumpalarmcount*uSeqTick)THEN (*10sec delay *)
													iofault2.Bits.Burner_fuel_pump_Fail_alarm:=1;
												END_IF
											END_IF
										END_IF

							    END_IF;
						ELSE
							MGOstopcount:=0;
						END_IF;
				ELSE  (* IF ( stControlParam.Bits.MGOPumpStartSigPulse) THEN  *)
						IF ( BurnerFORunStop) THEN
							MGOstartcount:=MGOstartcount+1;
							IF ( manMode2.Bits.MGOPumpNo) THEN			(*					// No. 2 pump is selected *)
								LP.Burner_FO_Run_AMS.AV:=0;
								LP.Burner_FO_No2_Run_AMS.AV:=1;
								LP.Burner_FO_Stop_AMS.AV:=0;
								LP.Burner_FO_No2_Stop_AMS.AV:=0;
									IF( uiShipNo= 11)THEN
										IF(LP_burner.NO2_Burner_FO_Pump_Run.PV=0)THEN
												IF(MGOstartcount >= MGOpumpalarmcount*uSeqTick)THEN (*10sec delay *)
														iofault2.Bits.Burner_fuel_pump_Fail_alarm:=1;
												END_IF
										END_IF
									END_IF
							ELSE
			(*					// No. 1 pump is selected *)
								 LP.Burner_FO_Run_AMS.AV:=1;
								 LP.Burner_FO_No2_Run_AMS.AV:=0;
								LP.Burner_FO_Stop_AMS.AV:=0;
								LP.Burner_FO_No2_Stop_AMS.AV:=0;
									IF( uiShipNo= 11)THEN
										IF(LP_burner.NO1_Burner_FO_Pump_Run.PV=0)THEN
												IF(MGOstartcount >= MGOpumpalarmcount*uSeqTick)THEN (*10sec delay *)
														iofault2.Bits.Burner_fuel_pump_Fail_alarm:=1;
												END_IF
										END_IF
									END_IF
							END_IF;

						ELSE
							MGOstopcount:=MGOstopcount+1;
							LP.Burner_FO_Run_AMS.AV:=0;
							LP.Burner_FO_No2_Run_AMS.AV:=0;
							IF ( manMode2.Bits.MGOPumpNo) THEN 		(*	// No. 2 pump is selected *)
								LP.Burner_FO_No2_Stop_AMS.AV:=1;
									IF( uiShipNo= 11)THEN
										IF(LP_burner.NO1_Burner_FO_Pump_Run.PV=1)THEN
												IF(MGOstopcount >= MGOpumpalarmcount*uSeqTick)THEN (*10sec delay *)
													iofault2.Bits.Burner_fuel_pump_Fail_alarm:=1;
												END_IF
										END_IF
									END_IF
							ELSE									(*	// No. 1 pump is selected *)
								LP.Burner_FO_Stop_AMS.AV:=1;
									IF( uiShipNo= 11)THEN
										IF(LP_burner.NO1_Burner_FO_Pump_Run.PV=1)THEN
												IF(MGOstopcount >= MGOpumpalarmcount*uSeqTick)THEN (*10sec delay *)
													iofault2.Bits.Burner_fuel_pump_Fail_alarm:=1;
												END_IF
										END_IF
									END_IF
							END_IF
						END_IF;
				END_IF;
	   ELSE	(*	    // manual operation *)
		   IF ( stControlParam.Bits.MGOPumpStartSigPulse) THEN (*MGO pump start signal type: pulse*)
						IF ( manMode1.Bits.MGOManualStartStop=TRUE) THEN (*manual MGO pump start *)
								MGOstartFlag:=TRUE;
								MGOstopFlag:=FALSE;
						END_IF

						IF ( manMode1.Bits.MGOManualStop=TRUE) THEN (*manual MGO pump stop *)
								MGOstartFlag:=FALSE;
								MGOstopFlag:=TRUE;
						END_IF

						IF (MGOstartFlag=TRUE)THEN
						 		MGOstartcount:=MGOstartcount+1;

								IF ( manMode2.Bits.MGOPumpNo) THEN (*	// No. 2 pump is selected *)
										LP.Burner_FO_Run_AMS.AV:=0;
										LP.Burner_FO_No2_Run_AMS.AV:=1;
										LP.Burner_FO_Stop_AMS.AV:=0;
										LP.Burner_FO_No2_Stop_AMS.AV:=0;
										IF(MGOstartcount >= 3*uSeqTick)THEN (*4sec delay *)
											LP.Burner_FO_No2_Run_AMS.AV:=0;
											MGOstartFlag:=0;
										END_IF
								ELSE(*	// No. 1 pump is selected *)
										LP.Burner_FO_Run_AMS.AV:=1;
										LP.Burner_FO_No2_Run_AMS.AV:=0;
										LP.Burner_FO_Stop_AMS.AV:=0;
										LP.Burner_FO_No2_Stop_AMS.AV:=0;
										IF(MGOstartcount >= 3*uSeqTick)THEN (*4sec delay *)
											LP.Burner_FO_Run_AMS.AV:=0;
											MGOstartFlag:=0;
										END_IF
								 END_IF;
						ELSE
								MGOstartcount:=0;
						END_IF

						IF(MGOstopFlag=TRUE)THEN
						 		MGOstopcount:=MGOstopcount+1;

							   	IF ( manMode2.Bits.MGOPumpNo) THEN
									(*	// No. 2 pump is selected *)
										LP.Burner_FO_Run_AMS.AV:=0;
										LP.Burner_FO_No2_Run_AMS.AV:=0;
										LP.Burner_FO_Stop_AMS.AV:=0;
										LP.Burner_FO_No2_Stop_AMS.AV:=1;
					   					(*IF (MGO_ACTIVE.Q) THEN*)
										IF(MGOstopcount >= 3*uSeqTick)THEN (*4sec delay *)
											LP.Burner_FO_No2_Stop_AMS.AV:=0;
											MGOstopFlag:=0;
										END_IF
								ELSE
									(*	// No. 1 pump is selected *)
										LP.Burner_FO_Run_AMS.AV:=0;
										LP.Burner_FO_No2_Run_AMS.AV:=0;
										 LP.Burner_FO_Stop_AMS.AV:=1;
										 LP.Burner_FO_No2_Stop_AMS.AV:=0;
										IF(MGOstopcount >= 3*uSeqTick)THEN (*4sec delay *)
										(*IF (MGO_ACTIVE.Q) THEN*)
											LP.Burner_FO_Stop_AMS.AV:=0;
											MGOstopFlag:=0;
										END_IF
							    END_IF;
						ELSE
							MGOstopcount:=0;
						END_IF;

			ELSE	(*  pump signal is not pulse signal*)
			(* Continue signal *)
				IF (MGOPumpRun=0) THEN
					 	IF ( manMode1.Bits.MGOManualStartStop) THEN
						 	manMode1.Bits.MGOManualStop:=0;
							(* manMode1.Bits.MGOManualStartStop := LP_BURNER.bMgoPumpManStart; *)
							LP_BURNER.bMgoPumpManStop:=0;
							MGOPumpRun:=1;
						   IF ( manMode2.Bits.MGOPumpNo) THEN
							(*	// No. 2 pump is selected *)
									LP.Burner_FO_Run_AMS.AV :=0;
									LP.Burner_FO_No2_Run_AMS.AV:=1;
									LP.Burner_FO_Stop_AMS.AV:=0;
									LP.Burner_FO_No2_Stop_AMS.AV:=0;
							ELSE
							(*	// No. 1 pump is selected *)
									 LP.Burner_FO_Run_AMS.AV :=1;
									 LP.Burner_FO_No2_Run_AMS.AV:=0;
									LP.Burner_FO_Stop_AMS.AV:=0;
									LP.Burner_FO_No2_Stop_AMS.AV:=0;
						   	END_IF;
						END_IF;

						IF ( manMode1.Bits.MGOManualStop) THEN
							manMode1.Bits.MGOManualStop:=0;
							LP_BURNER.bMgoPumpManStop:=0;
						END_IF;
				ELSE
					IF ( manMode1.Bits.MGOManualStartStop) THEN
						 manMode1.Bits.MGOManualStartStop:=0;
						 LP_BURNER.bMgoPumpManStart:=0;
					END_IF;

					IF ( manMode1.Bits.MGOManualStop) THEN
						 manMode1.Bits.MGOManualStartStop:=0;
						 LP_BURNER.bMgoPumpManStart:=0;
						 LP.Burner_FO_Run_AMS.AV :=0;
						 LP.Burner_FO_No2_Run_AMS.AV:=0;
						 LP.Burner_FO_Run_AMS.AV :=0;
						 LP.Burner_FO_No2_Run_AMS.AV:=0;
						 MGOPumpRun:=0;
				   END_IF;
				END_IF;
			END_IF;   (*  IF ( stControlParam.Bits.MGOPumpStartSigPulse) THEN *)
	   END_IF	(* IF ( manMode1.Bits.MGOPump_ManMode=0) THEN  *)
END_IF; (*  IF ( al_LP_SystemAlarm.Bits.Emergency_Stop =1) THEN  *)

END_PROGRAM