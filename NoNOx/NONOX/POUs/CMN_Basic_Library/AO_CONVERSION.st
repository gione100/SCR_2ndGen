FUNCTION_BLOCK AO_CONVERSION
VAR_IN_OUT
	rInput:AOCONFIG;
END_VAR

 
VAR

END_VAR
IF (rInput.flag.Bits.oInvert) THEN
	rInput.rAOValue:=rInput.rMax-rInput.rAOValue;
END_IF

rInput.wAODisplay := REAL_TO_WORD(rInput.rAOValue*rInput.rScale);
rInput.oRawOutput := REAL_TO_WORD((rInput.rAOValue)*16000.0/(rInput.rMax-rInput.rMin)+4000.0+rInput.rOffset);
END_FUNCTION_BLOCK