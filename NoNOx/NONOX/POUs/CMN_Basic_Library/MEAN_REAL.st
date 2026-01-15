FUNCTION_BLOCK MEAN_REAL
VAR_INPUT
	rInput:REAL;
	bRst:BOOL;
END_VAR

VAR_OUTPUT
rOutput:REAL;
END_VAR

VAR
	MaxCnt:INT:=50;
	rArray:ARRAY [1..50] OF REAL;
	bFirst:BOOL:=TRUE;
	iCnt:INT:=1;
	i: INT;
	rSum:REAL;
	rOld:REAL:=0.0;
END_VAR
IF (bRst) THEN
	FOR i:=1 TO MaxCnt DO
		rArray[i]:=0.0;
		
	END_FOR
	rSum:=0.0;
	bFirst:=1; 
	rOutput:=0.0;
	iCnt:=1;
ELSE
	
	IF (bFirst) THEN
		rArray[iCnt]:=rInput;
		rSum:=rSum+rInput;
		rOutput:=rSum/INT_TO_REAL(iCnt);
	ELSE
		rOld:=rArray[iCnt];
		rArray[iCnt]:=rInput;
		rSum:=rSum-rOld+rInput;
		rOutput:=rSum/INT_TO_REAL(MaxCnt);
	END_IF

	iCnt:=iCnt+1;
	IF (iCnt>MaxCnt) THEN
		iCnt:=1;
		bFirst:=0;
	END_IF
END_IF
END_FUNCTION_BLOCK