PROGRAM Set_Sol_VV
VAR

	iTmp: UINT;

	iSootBlowingVVR2: UINT;
END_VAR
 SOL_DO_3.Data :=0;
 SOL_DO_4.Data :=0;
 SOL_DO_5.Data :=0;

IF ( stSootBlowParam.SootBlowingSolVVCount > 16) AND ( stSootBlowParam.SootBlowingSolVVCount < 33) THEN
	iSootBlowingVVR2 := ( stSootBlowParam.SootBlowingSolVVCount-1) MOD 16;
	FOR iTmp:=0 TO  (iSootBlowingVVR2) DO
	 SOL_DO_4.Data:= PUTBIT( SOL_DO_4.Data,iTmp,TRUE);	
	END_FOR
	 SOL_DO_3.Data:= 16#FFFF;
	 SOL_DO_5.Data :=0;
ELSIF ( stSootBlowParam.SootBlowingSolVVCount > 32) THEN
	iSootBlowingVVR2 := ( stSootBlowParam.SootBlowingSolVVCount-1) MOD 16;
	FOR iTmp:=0 TO  (iSootBlowingVVR2) DO
	 SOL_DO_5.Data:= PUTBIT( SOL_DO_5.Data,iTmp,TRUE);
	END_FOR
	 SOL_DO_3.Data:= 16#FFFF;
	 SOL_DO_4.Data:= 16#FFFF;
 	
ELSE
	FOR iTmp:=0 TO  ( stSootBlowParam.SootBlowingSolVVCount-1) DO
	 SOL_DO_3.Data:= PUTBIT( SOL_DO_3.Data,iTmp,TRUE);	
	END_FOR

	 SOL_DO_4.Data :=0;
	 SOL_DO_5.Data :=0;
	
END_IF
END_PROGRAM