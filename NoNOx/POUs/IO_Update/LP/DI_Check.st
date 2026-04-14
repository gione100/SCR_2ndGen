FUNCTION_BLOCK DI_Check
VAR_INPUT
	iIn:BOOL;
	iDelay:INT;
END_VAR

VAR_OUTPUT
	oOut:BOOL;
END_VAR

VAR
	inputOld:BOOL:=FALSE;
	inputCnt:INT:=0;
END_VAR
IF (iIn <>  inputOld) THEN
	inputCnt :=inputCnt+1;
	IF (inputCnt> iDelay*50) THEN
		inputOld:=iIn;
		inputCnt:=0;
	END_IF
	 oOut :=inputOld;
ELSE 
	inputCnt:=0;
	oOut :=inputOld;
END_IF
END_FUNCTION_BLOCK