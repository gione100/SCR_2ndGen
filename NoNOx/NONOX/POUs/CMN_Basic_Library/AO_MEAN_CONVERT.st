FUNCTION_BLOCK AO_MEAN_CONVERT

VAR_INPUT
	rInput:AOCONFIG;
	bRst:BOOL;
END_VAR
VAR_OUTPUT
rOutput:AOCONFIG;
END_VAR
VAR
	rOutValue:REAL;
	MaxCnt:INT:=100;
	rArray:ARRAY [1..100] OF REAL;
	bFirst:BOOL:=TRUE;
	iCnt: INT:=1;
	i: INT;
	rSum:REAL;
	rOld:REAL:=0.0;
END_VAR
rOutput:=rInput;

IF (rInput.flag.Bits.oInvert) THEN
	rOutValue:=rInput.rMax-rInput.rAOValue;
ELSE
	rOutValue:=rInput.rAOValue;
END_IF

IF (rInput.flag.Bits.fFilter) THEN

	IF (bRst) THEN
		FOR i:=1 TO MaxCnt DO
			rArray[i]:=0.0;
			
		END_FOR
		rSum:=0.0;
		bFirst:=1; 
		iCnt:=1;
	ELSE
		
		IF (bFirst) THEN
			rArray[iCnt]:=rOutValue;
			rSum:=rSum+rOutValue;
			rOutput.rAOValue:=rSum/INT_TO_REAL(iCnt);
		ELSE
			rOld:=rArray[iCnt];
			rArray[iCnt]:=rOutValue;
			rSum:=rSum-rOld+rOutValue;
			rOutput.rAOValue:=rSum/INT_TO_REAL(MaxCnt);
		END_IF
		
		iCnt:=iCnt+1;
		IF (iCnt>MaxCnt) THEN
			iCnt:=1;
			bFirst:=0;
		END_IF
		
	END_IF
ELSE
	rOutput.rAOValue:=rOutValue;
END_IF

rOutput.rAOValue:=LIMIT(rInput.rMin,rOutput.rAOValue,rInput.rMax);
	
rOutput.wAODisplay :=  REAL_TO_WORD(rOutput.rAOValue*rInput.rScale);

rOutput.oRawOutput := REAL_TO_WORD((rOutput.rAOValue)*16000.0/(rInput.rMax-rInput.rMin)+4000.0+rInput.rOffset);
END_FUNCTION_BLOCK