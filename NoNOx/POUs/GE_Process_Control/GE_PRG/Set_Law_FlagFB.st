FUNCTION_BLOCK Set_Law_FlagFB
VAR_IN_OUT
	IN:GE_Typ;
END_VAR
VAR
	iTmp: UINT;
END_VAR
  	IN.GE_SET.uiDosingLawFlag :=0;

	 IF ( IN.GE_SET.uiDosingLaw=0) THEN
		  IN.GE_SET.uiDosingLaw:=7;
	 END_IF

	FOR iTmp:=0 TO  ( IN.GE_SET.uiDosingLaw-1) DO
	 IN.GE_SET.uiDosingLawFlag:= PUTBIT( IN.GE_SET.uiDosingLawFlag,iTmp,TRUE);
	END_FOR
END_FUNCTION_BLOCK