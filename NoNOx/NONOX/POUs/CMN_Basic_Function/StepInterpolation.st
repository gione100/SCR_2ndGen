FUNCTION_BLOCK StepInterpolation
VAR_INPUT
	In1: REAL;
	iB: ARRAY[1..16] OF REAL;
	iC:ARRAY[1..16] OF REAL;
	MaxID: UINT;
END_VAR

VAR_OUTPUT
	OutL: REAL;
	OutLL: REAL;
END_VAR

VAR
	iRght: UINT;
	iLeft: UINT;
	bpIdx: UINT;

END_VAR
    IF (In1 <= iC[1]) THEN
        iLeft   :=  0;
    ELSIF (In1 < iC[MaxID]) THEN

        FOR bpIdx:=1 TO MaxID DO
            IF (In1 >= iC[MaxID-bpIdx]) THEN
                iLeft   :=  MaxID-bpIdx;
                EXIT;
            END_IF;
        END_FOR;
    
    ELSIF (In1 >= iC[MaxID]) THEN
        iLeft   :=  MaxID;
    END_IF;
    
	OutL    :=  iB[iLeft];
	OutLL	:=	OutL - 5;
END_FUNCTION_BLOCK