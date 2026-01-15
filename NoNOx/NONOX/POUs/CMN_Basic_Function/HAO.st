FUNCTION_BLOCK HAO
VAR_IN_OUT
	IN		: AO_Typ;
END_VAR
VAR
	X1		: SH_1;
(*	X2		: FT_AVG; *)
	X2		: MEAN;
	MAMode		: SR;
	Mode		: BOOL;
	DelayTime	: TIME;
	IntTime		: TIME;
	CovValue	: REAL;

	Filter	    :INT:=16;
END_VAR
	CovValue := 65536/(IN.HV - IN.LV);

	DelayTime := REAL_TO_TIME(IN.DLY*1000);
	IntTime	:= DelayTime/16;

	IF IN.SET = TRUE THEN
		MAMode(SET1:= IN.Man, RESET:= TRUE, Q1=> Mode);
	END_IF

	IF Mode = FALSE	THEN			(* AUTO CONTROL *)
(*			X1(in := IN.AV, PT := IntTime); *)
(*		X2(IN := IN.AV, E := TRUE, N := Filter); *)
		X2(IN := IN.AV, N := Filter);
			IN.SV := IN.AV;
	ELSE							(* Manual CONTROL *)
(*			X1(in := IN.SV, PT := IntTime); *)
(*		X2(IN := IN.SV, E := TRUE, N := Filter); *)
		X2(IN := IN.SV, N := Filter);
	END_IF

(*  	X2(IN := X1.out, E := X1.Trig, N := 16); *)
(*  	X2(IN := X1.out, E := TRUE, N := 16); *)
	IN.PV := IN.SV;

	IF IN.PV >= IN.HV THEN       (* MAX LIMIT *)
		IN.PV := IN.HV;
	END_IF

	IF IN.PV <= IN.LV THEN       (* MIN LIMIT *)
		IN.PV := IN.LV;
	END_IF

	IN.VAL := IN.PV*CovValue;

(*	IF IN.SCD = 4096 THEN								 4~20mA *)
		IN.PRV	   := (IN.AV)*16/(IN.HV - IN.LV) + 4;
		IN.PSV	   := (IN.SV)*16/(IN.HV - IN.LV) + 4;
(*	ELSE												 0~20mA *)
(*		IN.PRV	   := (IN.AV)*20/(IN.HV - IN.LV); *)
(*		IN.PSV	   := (IN.SV)*20/(IN.HV - IN.LV); *)
(*	END_IF *)

	IF(IN.Man=1)THEN (*manual mode on?*)
		IN.PRV	   := (IN.SV)*16/(IN.HV - IN.LV) + 4;
		IN.PSV	   := (IN.SV)*16/(IN.HV - IN.LV) + 4;
	ELSE
		IN.PRV	   := (IN.AV)*16/(IN.HV - IN.LV) + 4;
		IN.PSV	   := (IN.SV)*16/(IN.HV - IN.LV) + 4;
	END_IF



END_FUNCTION_BLOCK