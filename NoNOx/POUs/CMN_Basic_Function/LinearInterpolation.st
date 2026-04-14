FUNCTION_BLOCK LinearInterpolation
VAR_INPUT
	iB:ARRAY [1..16] OF REAL; 	(*OUTPUT DATA table*)
 	iC:ARRAY [1..16] OF REAL;	(*input DATA table*)
	In1: REAL;					(*input value*)
	MaxID:UINT;					(*Array number*)
END_VAR

VAR_OUTPUT
Out1: REAL;
END_VAR

VAR
	frac: REAL;
	iRght: UINT;
	iLeft: UINT;
	bpIdx: UINT;
END_VAR
(* Lookup_n-D: '<S1>/1-D Lookup Table' incorporates:
 *  Inport: '<Root>/In1' *)
(* Lookup 1-D
   Search method: 'binary'
   Use previous index: 'off'
   Interpolation method: 'Linear'
   Extrapolation method: 'Linear'
   Use last breakpoint for index at or above upper limit: 'off'
   Remove protection against out-of-range input in generated code: 'off' *)
(* Prelookup - Index and Fraction
   Index Search method: 'binary'
   Extrapolation method: 'Linear'
   Use previous index: 'off'
   Use last breakpoint for index at or above upper limit: 'off'
   Remove protection against out-of-range input in generated code: 'off' *)
(*  function test --> min, max application or not *)
IF In1 <= iC[1] THEN
    iLeft := 0;
    frac := (In1 - iC[1]) / (iC[2]-iC[1]);
ELSIF In1 < iC[MaxID] THEN
    (* Binary Search *)
    bpIdx := 1;
    iLeft := 0;
    iRght := MaxID-1;
    WHILE (iRght - iLeft) > 1 DO

        IF In1 < iC[bpIdx] THEN 
            iRght := bpIdx;
        ELSE 
            iLeft := bpIdx;
        END_IF;

        bpIdx := (SHR((iRght + iLeft), 1));
    END_WHILE;
    frac := (In1 - iC[iLeft]) / (iC[iLeft + 1] - iC[iLeft]);
ELSIF IN1 > iC[MaxID] THEN
    iLeft := MaxID;
    frac := 2;
	(*(In1 - iC[MaxID-1]) / (iC[MaxID]-iC[MaxID-1]); mjkim 20191113*)
ELSIF IN1 = iC[MaxID] THEN
    iLeft := MaxID-1;
    frac := 2;
	(*(In1 - iC[MaxID-1]) / (iC[MaxID]-iC[MaxID-1]); mjkim 20191113*)
END_IF;

(* Interpolation 1-D
   Interpolation method: 'Linear'
   Use last breakpoint for index at or above upper limit: 'off'
   Overflow mode: 'wrapping' *)
(* Outport: '<Root>/Out1' incorporates:
 *  Lookup_n-D: '<S1>/1-D Lookup Table' *)
Out1 := ((iB[iLeft + 1] - iB[iLeft]) * frac) + iB[iLeft];
END_FUNCTION_BLOCK