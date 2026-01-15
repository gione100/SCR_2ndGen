FUNCTION_BLOCK HAI_Temp

VAR_IN_OUT
	IN		: AI_Typ;
	
END_VAR

VAR
	X1		: SH_1;
	X2		: FT_AVG;
	MAMode		: SR;
	Mode		: BOOL;


	ActVal		: REAL;

	DelayTime	: TIME;
	IntTime		: TIME;
	DelayHH		: TON;
	DelayHI		: TON;
	DelayLL		: TON;
	DelayLO		: TON;

	OldValue	: REAL;

		MinStep		: REAL;
END_VAR
(* CovValue := (IN.HV - IN.LV)*5/(65536*4); *)
(*	IF IN.SCD = 4096 THEN *)
(*		OFactor	   := 0; *)
(*	ELSE *)
(*		OFactor    := IN.HV - ((IN.HV - IN.LV)*5/4); *)
(*	END_IF *)
(*  *)
	DelayTime := REAL_TO_TIME(IN.DLY*1000);
	IntTime	:= DelayTime/16;
(*  *)
	MinStep	 := (IN.HV - IN.LV)/20; (* 5% Step *)

IF (IN.VAL>65535) THEN
IN.VAL :=0;
END_IF;

IF (IN.VAL<0) THEN
IN.VAL :=0;
END_IF;

IN.PRV :=((IN.VAL)/10.0);
ActVal :=((IN.VAL-2721)/10.0);


IN.PSV :=IN.VAL;

	X1(in := ActVal, PT := IntTime);

 	X2(IN := X1.out, E := X1.Trig, N := 16);
	IN.PV := X2.AVG;


	IF IN.ENA_SF = TRUE AND ((IN.PV > IN.HV +10) OR (IN.PV < IN.LV - 10) ) THEN
		IN.SF := TRUE;
	ELSE
		IN.SF := FALSE;
	END_IF

	IF IN.SET = TRUE THEN
		MAMode(SET1:= IN.Man, RESET:= TRUE, Q1=> Mode);
	END_IF

	IF Mode = FALSE THEN					(* AUTO CONTROL *)

		IF (X2.AVG - OldValue) > MinStep THEN				(* Plus Step Limit *)
			IN.AV := ROUND(OldValue + MinStep,1);
		ELSIF (OldValue - X2.AVG) > MinStep THEN			(* Minus Step Limit *)
			IN.AV := ROUND(OldValue - MinStep,1);
		ELSE												(* Exact Value *)
			IN.AV := ROUND(X2.AVG,1);
		END_IF
		IN.PV := ROUND(IN.AV,1);
		IN.SV := ROUND(IN.AV,1);
	ELSE								(* Manual CONTROL *)
		IF (IN.SV - OldValue) > MinStep THEN				(* Plus Step Limit *)
			IN.PV := ROUND(OldValue + MinStep,1);
		ELSIF (OldValue - IN.SV) > MinStep THEN			(* Minus Step Limit *)
			IN.PV := ROUND(OldValue - MinStep,1);
		ELSE												(* Exact Value *)
			IN.PV := ROUND(IN.SV,1);
		END_IF
	END_IF

	OldValue := IN.PV;
	 
		
	IF (IN.SF =0)  THEN
		IF (IN.PV >= IN.VHH) AND (IN.ENA_SP=0) AND (IN.SF =0)  THEN       (* High-High Alarm *)
			DelayHH(IN:= IN.ENA_HH, PT:= REAL_TO_TIME(IN.DLY_HH*1000), Q=> IN.HH, ET=> );
		ELSE
			DelayHH(IN:= FALSE, PT:= REAL_TO_TIME(IN.DLY_HH*1000), Q=> IN.HH, ET=> );
		END_IF

		IF (IN.PV >= IN.VHI) AND (IN.ENA_SP=0) AND (IN.SF=0)  THEN       (* High Alarm *)
			DelayHI(IN:= IN.ENA_HI, PT:= REAL_TO_TIME(IN.DLY_HI*1000), Q=> IN.HI, ET=> );
		ELSE
			DelayHI(IN:= FALSE, PT:= REAL_TO_TIME(IN.DLY_HI*1000), Q=> IN.HI, ET=> );
		END_IF

		IF (IN.PV <= IN.VLL) AND (IN.ENA_SP=0) AND (IN.SF=0) THEN       (* Low-Low Alarm *)
			DelayLL(IN:= IN.ENA_LL, PT:= REAL_TO_TIME(IN.DLY_LL*1000), Q=> IN.LL, ET=> );
		ELSE
			DelayLL(IN:= FALSE, PT:= REAL_TO_TIME(IN.DLY_LL*1000), Q=> IN.LL, ET=> );
		END_IF

		IF (IN.PV <= IN.VLO) AND (IN.ENA_SP=0) AND (IN.SF=0) THEN       (* Low Alarm *)
			DelayLO(IN:= IN.ENA_LO, PT:= REAL_TO_TIME(IN.DLY_LO*1000), Q=> IN.LO, ET=> );
		ELSE
			DelayLO(IN:= FALSE, PT:= REAL_TO_TIME(IN.DLY_LO*1000), Q=> IN.LO, ET=> );
		END_IF



	END_IF;
		
END_FUNCTION_BLOCK