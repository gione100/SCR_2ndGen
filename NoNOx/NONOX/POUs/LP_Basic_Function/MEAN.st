FUNCTION_BLOCK MEAN
VAR_INPUT
	IN:REAL;
	N:INT:=50;
	Reset:BOOL;
END_VAR

VAR_OUTPUT
	AVG:REAL;

	EN:BOOL:=FALSE;
END_VAR

VAR
	i:INT:=0;
	icnt:INT:=1;
(*	iTotal:INT:=0; *)
	rArray:ARRAY [1..100] OF REAL;
	rSum:REAL;
	rOld:REAL:=0.0;
(*	MaxCnt:INT:=100; *)
	bFirst:BOOL:=TRUE;
END_VAR
IF (EN=0) OR (Reset) THEN
	FOR i:=1 TO 100 DO
		rArray[i]:=0.0;
	END_FOR

	EN:= TRUE;
	AVG:= 0.0;
	icnt :=1;
(*	iTotal :=0; *)
	rSum:=0.0;
	bFirst :=1;
ELSE

	IF (bFirst) THEN
		rArray[icnt]:=IN;
		rSum:=rSum+IN;
		AVG:=rSum/INT_TO_REAL(icnt);
	ELSE
		rOld:=rArray[icnt];
		rArray[icnt]:=IN;
		rSum:=rSum-rOld+IN;
		AVG:=rSum/INT_TO_REAL(N);
	END_IF
	(*  low limit is applied  *)
	
	icnt:=icnt+1;
	IF (icnt>N) THEN
		icnt:=1;
		bFirst:=0;
	END_IF

END_IF;
END_FUNCTION_BLOCK