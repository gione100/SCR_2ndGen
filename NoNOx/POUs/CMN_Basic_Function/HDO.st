FUNCTION_BLOCK HDO
VAR_IN_OUT
	IN		: DO_Typ;
END_VAR
VAR
	X1		: SH_1;
	X2		: FT_AVG;
	MAMode		: SR;
	Mode		: BOOL;
	FIL		:	REAL;	(* FILTER VALUE*			*)
	DelayTime	: TIME;
	IntTime		: TIME;
END_VAR
(* IF (IN.DLY=0) THEN *)
(* IN.DLY:=1; *)
(* END_IF; *)

DelayTime := REAL_TO_TIME(IN.DLY*1000);
	IntTime	:= DelayTime/16;


	IF IN.SET = TRUE THEN
		MAMode(SET1:= IN.Man, RESET:= TRUE, Q1=> Mode);
	END_IF

	IF Mode = FALSE	THEN			(* AUTO CONTROL *)
			X1(in := BOOL_TO_REAL(IN.AV), PT := IntTime);

			IN.SV := IN.AV;
			IF (IN.REV) THEN (*for display HMI*)
				IN.SV := NOT(IN.AV);
			END_IF
	ELSE							(* Manual CONTROL *)
			X1(in := BOOL_TO_REAL(IN.SV), PT := IntTime);

			IF (IN.REV) THEN (* 190508 park chan gab *)(*for display HMI*)
			X1(in := BOOL_TO_REAL(NOT(IN.SV)), PT := IntTime);

			(*	IN.SV := NOT(IN.SV);*)
			END_IF
	END_IF

	 	X2(IN := X1.out, E := X1.Trig, N := 16);
		FIL := X2.AVG;

		IF FIL >= 1 THEN       (* High-High Alarm *)
			IF (IN.REV) THEN
				IN.PV := FALSE;
			ELSE
				IN.PV := TRUE;
			END_IF;
		ELSE
			IF (IN.REV) THEN
				IN.PV := TRUE;
			ELSE
				IN.PV := FALSE;
			END_IF;
		END_IF;


(*		IF (IN.REV) THEN
			IN.PV := NOT(IN.PV);
		END_IF;
*)
		IN.VAL:= IN.PV;
END_FUNCTION_BLOCK