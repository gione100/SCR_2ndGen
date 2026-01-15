PROGRAM CheckIO_GE_No3
VAR_IN_OUT
IN :GE_Typ;
END_VAR

VAR
	iCnt:UINT:=0;
END_VAR
iCnt:=iCnt+1;

IF ( No3.Dosing_Urea_Flowmeter.PV> No3.GE_SET.stDosingReadyParamArr[12].VAL) AND ( No3.Dosing_Urea_Sol_VV.PV=1) THEN

(*	 rUreaConsumptionNow:= rUreaConsumptionNow + aiDosingFlowMeter.rAIValue/(3600.0*50.0);     *)(* // l/h --> 60 min x 60 sec x 50(sampling time) / 10 ( multiplier)  *)
	rNO3UreaConsumptionNow:= rNO3UreaConsumptionNow + No3.Dosing_Urea_Flowmeter.PV/(3600.0*50.0); (* // l/h --> 60 min x 60 sec x 50(sampling time) / 10 ( multiplier)  *)
   No3.PROCESS_SCR.UreaConsumptionNow := REAL_TO_UDINT( rNO3UreaConsumptionNow);
  END_IF

No3.PROCESS_SCR.bSootBlowingMERun :=No3.Engine_Running.VAL;

		(* Low sulfur value %  0.1 - 10.0 % *)
			No3.stA4Lowsulfur[1]:= No3.GE_SET.stA4Lowsulfur[1].VAL;
		  	No3.stA4Lowsulfur[2]:= No3.GE_SET.stA4Lowsulfur[2].VAL;
			No3.stA4Lowsulfur[3]:= No3.GE_SET.stA4Lowsulfur[3].VAL;
			No3.stA4Lowsulfur[4]:= No3.GE_SET.stA4Lowsulfur[4].VAL;
			No3.stA4Lowsulfur[5]:= No3.GE_SET.stA4Lowsulfur[5].VAL;
			No3.stA4Lowsulfur[6]:= No3.GE_SET.stA4Lowsulfur[6].VAL;
			No3.stA4Lowsulfur[7]:= No3.GE_SET.stA4Lowsulfur[7].VAL;
			No3.stA4Lowsulfur[8]:= No3.GE_SET.stA4Lowsulfur[8].VAL;
			No3.stA4Lowsulfur[9]:= No3.GE_SET.stA4Lowsulfur[9].VAL;
			(* chamber inlet temp lowlow alarm point degC 0-800*)
			No3.stB4Lowsulfur[1]:=No3.GE_SET.stB4Lowsulfur[1].VAL;
			No3.stB4Lowsulfur[2]:=No3.GE_SET.stB4Lowsulfur[2].VAL;
			No3.stB4Lowsulfur[3]:=No3.GE_SET.stB4Lowsulfur[3].VAL;
			No3.stB4Lowsulfur[4]:=No3.GE_SET.stB4Lowsulfur[4].VAL;
			No3.stB4Lowsulfur[5]:=No3.GE_SET.stB4Lowsulfur[5].VAL;
			No3.stB4Lowsulfur[6]:=No3.GE_SET.stB4Lowsulfur[6].VAL;
			No3.stB4Lowsulfur[7]:=No3.GE_SET.stB4Lowsulfur[7].VAL;
			No3.stB4Lowsulfur[8]:=No3.GE_SET.stB4Lowsulfur[8].VAL;
			No3.stB4Lowsulfur[9]:=No3.GE_SET.stB4Lowsulfur[9].VAL;
END_PROGRAM