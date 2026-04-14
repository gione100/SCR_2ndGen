FUNCTION_BLOCK MEAN_AI
VAR_INPUT
	rInput:AISENSORCONFIG;
	bRst:BOOL;
END_VAR

VAR_OUTPUT
rOutput:AISENSORCONFIG;
END_VAR

VAR
MaxCnt:INT:=100;
	rArray:ARRAY [1..100] OF REAL;
	bFirst:BOOL:=TRUE;
	
	i: INT;
	rSum:REAL;
	rOld:REAL:=0.0;
	 iCnt: INT:=1;
END_VAR
rOutput:=rInput;
IF (bRst) THEN
	FOR i:=1 TO MaxCnt DO
		rArray[i]:=0.0;
		
	END_FOR
	rSum:=0.0;
	bFirst:=1; 
 	iCnt:=1;
ELSE
	
	IF (bFirst) THEN
		rArray[iCnt]:=rInput.rAIValue;
		rSum:=rSum+rInput.rAIValue;
		rOutput.rAIValue:=rSum/INT_TO_REAL(iCnt);
	ELSE
		rOld:=rArray[iCnt];
		rArray[iCnt]:=rInput.rAIValue;
		rSum:=rSum-rOld+rInput.rAIValue;
		rOutput.rAIValue:=rSum/INT_TO_REAL(MaxCnt);
	END_IF
	(*  low limit is applied  *)
	IF (rInput.flag.Bits.fLoNegative=0) THEN   
		IF (rOutput.rAIValue <rInput.rMin) THEN
			rOutput.rAIValue:=rInput.rMin;
		END_IF
	END_IF	
	
	IF (rOutput.rAIValue >rInput.rMax) THEN
		rOutput.rAIValue:=rInput.rMax;
	END_IF
	
	rOutput.wAIDisplay :=  REAL_TO_INT(rOutput.rAIValue*rInput.rScale);
	
	iCnt:=iCnt+1;
	IF (iCnt>MaxCnt) THEN
		iCnt:=1;
		bFirst:=0;
	END_IF
	
END_IF
END_FUNCTION_BLOCK