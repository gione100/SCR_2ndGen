FUNCTION_BLOCK SAVALVE_CHECK_FB
VAR_IN_OUT
	inVV:SAVV;
END_VAR
 

VAR

END_VAR
    IF ((inVV.iValveClose=TRUE) AND (inVV.iValveOpen=TRUE)) THEN
		IF (inVV.fValveStatus.Bits.OP_flag=0) THEN
			 inVV.fRunTime :=inVV.fRunTime +1;
			 IF (inVV.fRunTime > 2*uliTick) THEN
				   (*inVV.fValveStatus.Bits.Fault_flag:=1;*)
				   inVV.fValveStatus.Bits.SensorFail_flag:=1;
			 END_IF;
	    END_IF
	END_IF


	   IF ((inVV.iValveClose=1) AND (inVV.iValveOpen=0)) THEN
		   inVV.iValveStatus:=0;
	    END_IF

		IF ((inVV.iValveClose=0) AND (inVV.iValveOpen=1)) THEN
		   inVV.iValveStatus:=1;

	    END_IF

	  IF (inVV.fValveStatus.Bits.OP_flag) THEN
			IF (inVV.oValveCmd=1) THEN
				IF  (inVV.iValveOpen=1) THEN
					inVV.fValveStatus.Bits.OP_flag:=0;
					inVV.fValveStatus.Bits.Fault_flag:=0;
					inVV.fValveStatus.Bits.SensorFail_flag:=0;
					inVV.fRunTime :=0;
				ELSE
					IF (inVV.fRunTime > inVV.fOpTime*uliTick  ) THEN
					   inVV.fValveStatus.Bits.Fault_flag:=1;
					ELSE
					  inVV.fRunTime :=inVV.fRunTime +1;
				   END_IF

				END_IF;
			ELSE	(*   *)
				IF (inVV.iValveClose=1) THEN
					inVV.fValveStatus.Bits.OP_flag:=0;
					inVV.fValveStatus.Bits.Fault_flag:=0;
					inVV.fValveStatus.Bits.SensorFail_flag:=0;
					inVV.fRunTime :=0;
				ELSE


					IF (inVV.fRunTime > inVV.fOpTime*uliTick  ) THEN
					   inVV.fValveStatus.Bits.Fault_flag:=1;
					ELSE
					  inVV.fRunTime :=inVV.fRunTime +1;
				   END_IF
				END_IF;
			END_IF;
	END_IF;
END_FUNCTION_BLOCK