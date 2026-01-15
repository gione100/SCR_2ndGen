FUNCTION_BLOCK POSVALVE_CHECK_FB_Goback100
VAR_IN_OUT
	inVV:POSVV;
END_VAR

VAR
	tmp:INT:=0;
	iErrorDeviatioin:INT:=2; (*10% under. deviation of setpoint and feedback *) (*10->2% change error window 2019-10-21 mjkim*)
	iShutdownDeviatioin:INT:=10; (*10% under. deviation of setpoint and feedback *) (*10->2% change error window 2019-10-21 mjkim*)
	RoundTheVVPosition: REAL;

END_VAR

IF( inVV.fValveStatus.Bits.Fault_flag=0)THEN
		RoundTheVVPosition:=ROUND( (inVV.oSetPosition),1);
		IF (ABS(inVV.iFeedbackPosition-RoundTheVVPosition) >=iShutdownDeviatioin) THEN
			IF (inVV.fValveStatus.Bits.OP_flag=0) THEN  (*  IF(inVV.cntOP>2*uliTick)THEN *)
				inVV.fValveStatus.Bits.OP_flag:=1;
				inVV.fValveStatus.Bits.OP_flag2:=0;
			ELSE
				inVV.cntOP :=inVV.cntOP +1;
			END_IF
		ELSE
			IF (ABS(inVV.iFeedbackPosition-RoundTheVVPosition) >=iErrorDeviatioin) THEN
				IF (inVV.fValveStatus.Bits.OP_flag2=0) THEN  (*  IF(inVV.cntOP>2*uliTick)THEN *)
					inVV.fValveStatus.Bits.OP_flag2:=1;
				ELSE
					inVV.cntOP2 :=inVV.cntOP2 +1;
				END_IF
			ELSIF(ABS(inVV.iFeedbackPosition-RoundTheVVPosition) <iErrorDeviatioin) THEN
(*				inVV.fValveStatus.Bits.Alarm_flag:=0;*)
(*	 	 		inVV.fValveStatus.Bits.Fault_flag:=0;*)
				inVV.cntOP :=0;
				inVV.cntOP2:=0;
			END_IF
		END_IF

		IF (inVV.fValveStatus.Bits.OP_flag2) THEN
			IF(inVV.fValveStatus.Bits.Fault_flag=0)THEN
				 inVV.cntOP2 :=inVV.cntOP2 +1;
				IF (ABS(inVV.iFeedbackPosition-RoundTheVVPosition) <iErrorDeviatioin) THEN (*2% under. deviation of setpoint and feedback *)
(*		 	 		inVV.fValveStatus.Bits.Alarm_flag:=0;*)
					inVV.fValveStatus.Bits.OP_flag2:=0;
					inVV.cntOP2 :=0;
				ELSE
					IF(inVV.cntOP2>=180*uliTick*2)THEN
						inVV.fValveStatus.Bits.Alarm_flag:=1;
					END_IF
				END_IF
			END_IF
		END_IF

		IF (inVV.fValveStatus.Bits.OP_flag) THEN
			inVV.cntOP :=inVV.cntOP +1;
			IF (ABS(inVV.iFeedbackPosition-RoundTheVVPosition) < iShutdownDeviatioin) THEN (*10% under. deviation of setpoint and feedback *)
					inVV.fValveStatus.Bits.OP_flag  :=0;
(*		 	 		inVV.fValveStatus.Bits.Fault_flag:=0;*)
				 	inVV.cntOP :=0;
			ELSE
				IF (inVV.cntOP >=inVV.fOpTime*uliTick*2 ) THEN
					inVV.fValveStatus.Bits.Fault_flag:=1;
				END_IF
			END_IF
		END_IF
		IF(LP.Reset.PV=1)THEN
			inVV.fValveStatus.Bits.Alarm_flag:=0;
			inVV.fValveStatus.Bits.OP_flag2:=0;
		 	inVV.cntOP2:=0;
		END_IF

ELSE
	 (* "100%" position valve  for valve fail*)
	inVV.CmdPositionAuto:=100;

	IF(LP.Reset.PV=1)THEN
(*		inVV.CmdPositionAuto:=SaveTheValvePosition;*)
		inVV.CmdPositionAuto:=100;
		inVV.fValveStatus.Bits.OP_flag  :=0;
 		inVV.fValveStatus.Bits.Fault_flag:=0;
		inVV.fValveStatus.Bits.Alarm_flag:=0;
		inVV.fValveStatus.Bits.OP_flag2:=0;
	 	inVV.cntOP :=inVV.cntOP2:=0;

	END_IF

END_IF

END_FUNCTION_BLOCK