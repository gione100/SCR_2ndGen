
FUNCTION_BLOCK HRTD

VAR_IN_OUT
	IN		: AI_Typ;
END_VAR

VAR
	X1			: SH_1;
	X2			: FT_AVG;
	MAMode		: SR;
(*	FManual		: SH;
	FAuto		: SH;
	ChangeOver	: FADE;
	OldMode		: BOOL;
	DiffVal		: REAL;*)


	DelayTime	: TIME;
	IntTime		: TIME;
	DelayHH		: TON;
	DelayHI		: TON;
	DelayLL		: TON;
	DelayLO		: TON;
	Mode		: BOOL;
	CovValue	: REAL;
	MinStep		: REAL;



	OffsetFactor: REAL;
(*	X2: BOOL; *)
END_VAR
(* Input value should be hold for delay time(DLY) after that Input value(VAL) will be apply to Output value(PV) *)
(* Input Value > VHH then HH = true *)
(* Input Value > VHI then HI = true *)
(* Input Value < VLO then LO = true *)
(* Input Value < VLL then LL = true *)
(* Input value is keeping more then Max Value  or less then Min value for 16 second, SF(Sensor Fault) = true *)


CovValue := (IN.HV - IN.LV)*20/(65536*16);  (* 4~20mA to 0~ 20mA*)
	MinStep	 := (IN.HV - IN.LV)/20; (* 5% Step *)

	IF IN.SCD = 4096 THEN						(* 65536/16   20mA - 4mA = 16 *)
		OffsetFactor	:= 0;					(* 4~20mA *)
	ELSE
		OffsetFactor    := 65536/5;				(* 0~20mA *)
	END_IF

	DelayTime := REAL_TO_TIME(IN.DLY*1000);
	IntTime	:= DelayTime/16;


		IN.PRV	   := IN.VAL/10;
		IN.PSV	   := IN.SV;


	X1(in := IN.VAL, PT := IntTime);
 	X2(IN := X1.out, E := X1.Trig, N := 16);

	IF IN.SET = TRUE THEN
		MAMode(SET1:= IN.Man, RESET:= TRUE, Q1=> Mode);
	END_IF

	IF IN.Man = FALSE THEN					(* AUTO CONTROL *)
		IN.AV := X2.AVG/10;					(* Exact Value *)
		IN.PV := IN.AV;
		IN.SV := IN.AV;					(* Exact Value *)
	ELSE								(* Manual CONTROL *)
		IN.PV := IN.SV;
	END_IF

	IF (IN.SF =0)  THEN
		IF (IN.PV >= IN.VHH) AND (IN.ENA_SP=0) AND (IN.ENA_SF=1)  THEN       (* High-High Alarm *)
			DelayHH(IN:= IN.ENA_HH, PT:= REAL_TO_TIME(IN.DLY_HH*1000), Q=> IN.HH, ET=> );
		ELSE
			DelayHH(IN:= FALSE, PT:= REAL_TO_TIME(IN.DLY_HH*1000), Q=> IN.HH, ET=> );
		END_IF

		IF (IN.PV >= IN.VHI) AND (IN.ENA_SP=0) AND (IN.ENA_SF=1)  THEN       (* High Alarm *)
			DelayHI(IN:= IN.ENA_HI, PT:= REAL_TO_TIME(IN.DLY_HI*1000), Q=> IN.HI, ET=> );
		ELSE
			DelayHI(IN:= FALSE, PT:= REAL_TO_TIME(IN.DLY_HI*1000), Q=> IN.HI, ET=> );
		END_IF

		IF (IN.PV <= IN.VLL) AND (IN.ENA_SP=0) AND (IN.ENA_SF=1) THEN       (* Low-Low Alarm *)
			DelayLL(IN:= IN.ENA_LL, PT:= REAL_TO_TIME(IN.DLY_LL*1000), Q=> IN.LL, ET=> );
		ELSE
			DelayLL(IN:= FALSE, PT:= REAL_TO_TIME(IN.DLY_LL*1000), Q=> IN.LL, ET=> );
		END_IF

		IF (IN.PV <= IN.VLO) AND (IN.ENA_SP=0) AND (IN.ENA_SF=1) THEN       (* Low Alarm *)
			DelayLO(IN:= IN.ENA_LO, PT:= REAL_TO_TIME(IN.DLY_LO*1000), Q=> IN.LO, ET=> );
		ELSE
			DelayLO(IN:= FALSE, PT:= REAL_TO_TIME(IN.DLY_LO*1000), Q=> IN.LO, ET=> );
		END_IF

	ELSE
		IN.HH := FALSE;
		IN.HI := FALSE;
		IN.LO := FALSE;
		IN.LL := FALSE;

	END_IF;
END_FUNCTION_BLOCK