PROGRAM CheckIO_GE_No4
VAR_IN_OUT
IN :GE_Typ;
END_VAR

VAR
	iCnt:UINT:=0;
END_VAR
iCnt:=iCnt+1;

IF ( No4.Dosing_Urea_Flowmeter.PV> No4.GE_SET.stDosingReadyParamArr[12].VAL) AND ( No4.Dosing_Urea_Sol_VV.PV=1) THEN

(*	 rUreaConsumptionNow:= rUreaConsumptionNow + aiDosingFlowMeter.rAIValue/(3600.0*50.0);     *)(* // l/h --> 60 min x 60 sec x 50(sampling time) / 10 ( multiplier)  *)
	rNO4UreaConsumptionNow:= rNO4UreaConsumptionNow + No4.Dosing_Urea_Flowmeter.PV/(3600.0*50.0); (* // l/h --> 60 min x 60 sec x 50(sampling time) / 10 ( multiplier)  *)
  	 No4.PROCESS_SCR.UreaConsumptionNow := REAL_TO_UDINT( rNO4UreaConsumptionNow);
  END_IF

No4.PROCESS_SCR.bSootBlowingMERun :=No4.Engine_Running.VAL;


		(* Low sulfur value %  0.1 - 10.0 % *)
			No4.stA4Lowsulfur[1]:= No4.GE_SET.stA4Lowsulfur[1].VAL;
		  	No4.stA4Lowsulfur[2]:= No4.GE_SET.stA4Lowsulfur[2].VAL;
			No4.stA4Lowsulfur[3]:= No4.GE_SET.stA4Lowsulfur[3].VAL;
			No4.stA4Lowsulfur[4]:= No4.GE_SET.stA4Lowsulfur[4].VAL;
			No4.stA4Lowsulfur[5]:= No4.GE_SET.stA4Lowsulfur[5].VAL;
			No4.stA4Lowsulfur[6]:= No4.GE_SET.stA4Lowsulfur[6].VAL;
			No4.stA4Lowsulfur[7]:= No4.GE_SET.stA4Lowsulfur[7].VAL;
			No4.stA4Lowsulfur[8]:= No4.GE_SET.stA4Lowsulfur[8].VAL;
			No4.stA4Lowsulfur[9]:= No4.GE_SET.stA4Lowsulfur[9].VAL;
			(* chamber inlet temp lowlow alarm point degC 0-800*)
			No4.stB4Lowsulfur[1]:=No4.GE_SET.stB4Lowsulfur[1].VAL;
			No4.stB4Lowsulfur[2]:=No4.GE_SET.stB4Lowsulfur[2].VAL;
			No4.stB4Lowsulfur[3]:=No4.GE_SET.stB4Lowsulfur[3].VAL;
			No4.stB4Lowsulfur[4]:=No4.GE_SET.stB4Lowsulfur[4].VAL;
			No4.stB4Lowsulfur[5]:=No4.GE_SET.stB4Lowsulfur[5].VAL;
			No4.stB4Lowsulfur[6]:=No4.GE_SET.stB4Lowsulfur[6].VAL;
			No4.stB4Lowsulfur[7]:=No4.GE_SET.stB4Lowsulfur[7].VAL;
			No4.stB4Lowsulfur[8]:=No4.GE_SET.stB4Lowsulfur[8].VAL;
			No4.stB4Lowsulfur[9]:=No4.GE_SET.stB4Lowsulfur[9].VAL;
END_PROGRAM