PROGRAM CheckIO_GE_No1
VAR_IN_OUT
IN :GE_Typ;
END_VAR
VAR
	iCnt:UINT:=0;
	Engine_Load_temp1: INT;
	icnt2: UINT;
END_VAR
iCnt:=iCnt+1;
iCnt2:=iCnt2+1;

IF ( No1.Dosing_Urea_Flowmeter.PV> No1.GE_SET.stDosingReadyParamArr[12].VAL) AND ( No1.Dosing_Urea_Sol_VV.PV=1) THEN

(*	 rUreaConsumptionNow:= rUreaConsumptionNow + aiDosingFlowMeter.rAIValue/(3600.0*50.0);     *)(* // l/h --> 60 min x 60 sec x 50(sampling time) / 10 ( multiplier)  *)
	rNO1UreaConsumptionNow:= rNO1UreaConsumptionNow + No1.Dosing_Urea_Flowmeter.PV/(3600.0*50.0); (* // l/h --> 60 min x 60 sec x 50(sampling time) / 10 ( multiplier)  *)
  	 No1.PROCESS_SCR.UreaConsumptionNow := REAL_TO_UDINT( rNO1UreaConsumptionNow);
  END_IF


No1.PROCESS_SCR.bSootBlowingMERun :=No1.Engine_Running.VAL;

(*
	IF(icnt> 1*uMainTick)THEN
		Engine_Load_temp1:=No1.Engine_Load.PV;
		IF(icnt2> 1*uMainTick)THEN
			Engine_Load_temp2:=No1.Engine_Load.PV;
*)


		(* Low sulfur value %  0.1 - 10.0 % *)
			No1.stA4Lowsulfur[1]:= No1.GE_SET.stA4Lowsulfur[1].VAL;
		  	No1.stA4Lowsulfur[2]:= No1.GE_SET.stA4Lowsulfur[2].VAL;
			No1.stA4Lowsulfur[3]:= No1.GE_SET.stA4Lowsulfur[3].VAL;
			No1.stA4Lowsulfur[4]:= No1.GE_SET.stA4Lowsulfur[4].VAL;
			No1.stA4Lowsulfur[5]:= No1.GE_SET.stA4Lowsulfur[5].VAL;
			No1.stA4Lowsulfur[6]:= No1.GE_SET.stA4Lowsulfur[6].VAL;
			No1.stA4Lowsulfur[7]:= No1.GE_SET.stA4Lowsulfur[7].VAL;
			No1.stA4Lowsulfur[8]:= No1.GE_SET.stA4Lowsulfur[8].VAL;
			No1.stA4Lowsulfur[9]:= No1.GE_SET.stA4Lowsulfur[9].VAL;
			(* chamber inlet temp lowlow alarm point degC 0-800*)
			No1.stB4Lowsulfur[1]:=No1.GE_SET.stB4Lowsulfur[1].VAL;
			No1.stB4Lowsulfur[2]:=No1.GE_SET.stB4Lowsulfur[2].VAL;
			No1.stB4Lowsulfur[3]:=No1.GE_SET.stB4Lowsulfur[3].VAL;
			No1.stB4Lowsulfur[4]:=No1.GE_SET.stB4Lowsulfur[4].VAL;
			No1.stB4Lowsulfur[5]:=No1.GE_SET.stB4Lowsulfur[5].VAL;
			No1.stB4Lowsulfur[6]:=No1.GE_SET.stB4Lowsulfur[6].VAL;
			No1.stB4Lowsulfur[7]:=No1.GE_SET.stB4Lowsulfur[7].VAL;
			No1.stB4Lowsulfur[8]:=No1.GE_SET.stB4Lowsulfur[8].VAL;
			No1.stB4Lowsulfur[9]:=No1.GE_SET.stB4Lowsulfur[9].VAL;
END_PROGRAM