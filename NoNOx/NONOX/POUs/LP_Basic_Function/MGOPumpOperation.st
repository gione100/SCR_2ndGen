PROGRAM MGOPumpOperation
VAR
	MGOPumpNo:INT:=0;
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
	MGOonflag: BOOL:=FALSE;
	MGOoffflag: BOOL:=FALSE;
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
						IF ( BurnerFORunStop=TRUE) THEN
						(*MGO pump start *)
							IF(MGOonflag=FALSE)THEN
									MGOstartFlag:=TRUE;
							ELSE
									MGOstartFlag:=FALSE;
							END_IF
						ELSE
						(*MGO pump stop*)
							IF(MGOoffflag=FALSE)THEN
									MGOstopFlag:=TRUE;
							ELSE
									MGOstopFlag:=FALSE;
							END_IF
						END_IF

						IF (MGOstartFlag=TRUE)THEN
								MGOstopcount:=0;
								MGOoffflag:=0;
						 		IF ( manMode2.Bits.MGOPumpNo) THEN (*	// No. 2 pump is selected *)
										MGOstartcount:=MGOstartcount+1;
										IF(MGOstartcount>3* uSeqTick AND MGOonflag=0)THEN
												LP.Burner_FO_No2_Run_AMS.AV:=0;
												MGOstartcount:=0;
												MGOonflag:=1;
										ELSE
												LP.Burner_FO_No2_Run_AMS.AV:=1;
										END_IF

								ELSE(*	// No. 1 pump is selected *)
										MGOstartcount:=MGOstartcount+1;
										IF(MGOstartcount>3* uSeqTick AND MGOonflag=0)THEN
												LP.Burner_FO_Run_AMS.AV:=0;
												MGOstartcount:=0;
												MGOonflag:=1;
										ELSE
												LP.Burner_FO_Run_AMS.AV:=1;
										END_IF
								 END_IF;

						END_IF

						IF(MGOstopFlag=TRUE)THEN
								MGOonflag:=0;
								MGOstartcount:=0;
						 		MGOstopcount:=MGOstopcount+1;
							   	IF ( manMode2.Bits.MGOPumpNo) THEN
									(*	// No. 2 pump is selected *)
										IF(MGOstopcount>=3* uSeqTick AND MGOoffflag=0)THEN
												LP.Burner_FO_No2_Stop_AMS.AV:=0;
												MGOstopcount:=0;
												MGOoffflag:=1;
										ELSE
												LP.Burner_FO_No2_Stop_AMS.AV:=1;
										END_IF
								ELSE
									(*	// No. 1 pump is selected *)
										IF(MGOstopcount>=3* uSeqTick AND MGOoffflag=0)THEN
												LP.Burner_FO_Stop_AMS.AV:=0;
												MGOstopcount:=0;
												MGOoffflag:=1;
										ELSE
												LP.Burner_FO_Stop_AMS.AV:=1;
										END_IF
							    END_IF;

						END_IF;
				ELSE  (* signal continue type  *)
						IF ( BurnerFORunStop) THEN
					(*fo pump run*)
							MGOstartcount:=MGOstartcount+1;
							IF ( manMode2.Bits.MGOPumpNo) THEN			(*					// No. 2 pump is selected *)
								LP.Burner_FO_Run_AMS.AV:=0;
								LP.Burner_FO_No2_Run_AMS.AV:=1;
								LP.Burner_FO_Stop_AMS.AV:=0;
								LP.Burner_FO_No2_Stop_AMS.AV:=0;
							ELSE			(*	// No. 1 pump is selected *)
								 LP.Burner_FO_Run_AMS.AV:=1;
								 LP.Burner_FO_No2_Run_AMS.AV:=0;
								LP.Burner_FO_Stop_AMS.AV:=0;
								LP.Burner_FO_No2_Stop_AMS.AV:=0;
							END_IF;
						ELSE(*fo pump stop*)
							MGOstopcount:=MGOstopcount+1;

							IF ( manMode2.Bits.MGOPumpNo) THEN 		(*	// No. 2 pump is selected *)
								LP.Burner_FO_Run_AMS.AV:=0;
								LP.Burner_FO_No2_Run_AMS.AV:=0;
								LP.Burner_FO_Stop_AMS.AV:=0;
								LP.Burner_FO_No2_Stop_AMS.AV:=1;
							ELSE									(*	// No. 1 pump is selected *)
								LP.Burner_FO_Run_AMS.AV:=0;
								LP.Burner_FO_No2_Run_AMS.AV:=0;
								LP.Burner_FO_Stop_AMS.AV:=1;
								LP.Burner_FO_No2_Stop_AMS.AV:=0;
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
												LP.Burner_FO_Stop_AMS.AV:=0;
												MGOstopFlag:=0;
										END_IF
							    END_IF;
						ELSE
							MGOstopcount:=0;
						END_IF;	   

			ELSE	(*  pump signal is not pulse signal*)(* Continue signal *)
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