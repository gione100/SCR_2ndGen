FUNCTION_BLOCK EventCheckFB
VAR_IN_OUT
	IN:GE_Typ;
END_VAR
VAR
	iSequenceCnt:UINT:=0;
	generationStart:CheckRising;
	generationStop:CheckFalling;
END_VAR
iSequenceCnt :=iSequenceCnt+1;
END_FUNCTION_BLOCK