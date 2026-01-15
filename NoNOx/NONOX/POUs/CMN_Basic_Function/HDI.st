FUNCTION_BLOCK HDI
VAR_IN_OUT
	IN		: DI_Typ;
END_VAR
VAR
	X1		: SH_1;
	X2		: FT_AVG;
	MAMode		: SR;
	Mode		: BOOL;
	FIL		:	REAL;	(* FILTER VALUE*			*)
(*	DelayTime	: TIME; *)
	IntTime		: TIME;
END_VAR
(*
	Description: select mode(auto=0/manual=1) and then 
	auto:	write value (in.val --> in)
	manual:	write value (in.SV --> in)
	val= value (value of hardware input)
	sv= set value (value of user control)
	by MJKIM 2019-04-04
*)


(*     DelayTime := REAL_TO_TIME(IN.DLY*1000); *)
    IntTime := REAL_TO_TIME(IN.DLY*1000/16);
(*     IntTime	:= DelayTime; *)
(*	IntTime	:= DelayTime/16; *)


	IF IN.SET = TRUE THEN
		MAMode(SET1:= IN.Man, RESET:= TRUE, Q1=> Mode);
	END_IF

	IF Mode = FALSE	THEN			(* AUTO CONTROL *)
			IN.AV := IN.VAL;
			X1(in := BOOL_TO_REAL(IN.VAL), PT := IntTime);
			
			IN.SV := IN.AV;
	ELSE							(* Manual CONTROL *)
			X1(in := BOOL_TO_REAL(IN.SV), PT := IntTime);
	END_IF

	 	X2(IN := X1.out, E := X1.Trig, N := 16);
		FIL := X2.AVG;

		IF FIL >= 1 THEN       (* High-High Alarm *)
			IN.PV := TRUE;
		ELSIF FIL = 0 THEN
			IN.PV := FALSE;
		END_IF
END_FUNCTION_BLOCK