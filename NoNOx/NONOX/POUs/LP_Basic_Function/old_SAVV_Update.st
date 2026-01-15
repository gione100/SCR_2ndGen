FUNCTION_BLOCK old_SAVV_Update

VAR_IN_OUT
inV:SAVV;
outV:DO_Typ;
END_VAR

VAR

	inVV: savv;
	SaveTheValvePosition: BOOL;
END_VAR
(*  VV Status update*)
IF(INV.fValveStatus.Bits.Fault_flag=0)THEN
	IF (outV.Man=0) THEN (*set value auto:0, manual:1  *)
	  outV.AV := INV.oValveCmdAuto;
	END_IF

	IF (INV.fValveStatus.Bits.Fault_flag=0)THEN
		INV.oValveCmdAuto:=SaveTheValvePosition;
	END_IF
   IF ((INV.iValveClose=1) AND (INV.iValveOpen=0)) THEN
	   INV.iValveStatus:=0;
	   INV.fValveStatus.Bits.Fault_flag:=0;
		INV.fValveStatus.Bits.SensorFail_flag:=0;
    END_IF

	IF ((INV.iValveClose=0) AND (INV.iValveOpen=1)) THEN
	   INV.iValveStatus:=1;
	   INV.fValveStatus.Bits.Fault_flag:=0;
	   INV.fValveStatus.Bits.SensorFail_flag:=0;

    END_IF

    IF ((INV.iValveClose=1) AND (INV.iValveOpen=1)) THEN
(*		IF (INV.fValveStatus.Bits.OP_flag=0) THEN*)
			 INV.fRunTime2 :=INV.fRunTime2 +1;
			 IF (INV.fRunTime2 > INV.fOpTime*uliTick) THEN
				   INV.fValveStatus.Bits.Fault_flag:=1;
				   INV.fValveStatus.Bits.SensorFail_flag:=1;

			 END_IF;
(*		 END_IF*)
	ELSE
		INV.fRunTime2:=0;

	END_IF

  IF ((INV.iValveClose=0) AND (INV.iValveOpen=0)) THEN
(*		IF (INV.fValveStatus.Bits.OP_flag=0) THEN*)
			 INV.fRunTime3 :=INV.fRunTime3 +1;
			 IF (INV.fRunTime3 > INV.fOpTime*uliTick) THEN
				   INV.fValveStatus.Bits.Fault_flag:=1;
				   INV.fValveStatus.Bits.SensorFail_flag:=1;

			 END_IF;
(*		 END_IF*)
	ELSE
		INV.fRunTime3:=0;
	END_IF

	IF (BOOL_TO_INT(outV.VAL)<> INV.iValveStatus)THEN
		     INV.fValveStatus.Bits.OP_flag:=1;
		  	 INV.fRunTime :=INV.fRunTime +1;
			SaveTheValvePosition:=outV.AV;
			IF ( INV.fRunTime> INV.fOpTime* uliTick) THEN (*2500= 50*(50*20msec), 50 = 1sec*, 1500=30sec*)
				 INV.fValveStatus.Bits.Fault_flag:=1;
			END_IF
	ELSE
		   INV.fValveStatus.Bits.OP_flag:=0;
		    INV.fRunTime:=0;
	END_IF;

ELSE
	 outV.AV:=0; (* "close" ASV valve (on/off) position for valve fail*)


	IF(LP.Reset.PV=1)THEN
		INV.oValveCmdAuto:=SaveTheValvePosition;
		INV.fValveStatus.Bits.Fault_flag:=0;
		INV.fValveStatus.Bits.SensorFail_flag:=0;
		INV.fValveStatus.Bits.OP_flag:=0;
		INV.fRunTime:=0;
		INV.fRunTime2:=0;
		INV.fRunTime3:=0;
	END_IF

END_IF



END_FUNCTION_BLOCK