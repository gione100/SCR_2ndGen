FUNCTION_BLOCK HAI_Alarm

VAR_IN_OUT
	IN		: AI_Typ;
END_VAR

VAR
	X1		: SH_1;
	X2		: FT_AVG;
	OldMode	: BOOL;
	DiffVal		: REAL;
	ActVal		: REAL;
	WaitCnt		: INT;
	DelayTime	: TIME;
	IntTime		: TIME;
	DelayHH		: TON;
	DelayHI		: TON;
	DelayLL		: TON;
	DelayLO		: TON;
	CovValue	: REAL;

	OFactor:REAL:=0.0;
END_VAR
CovValue := 1.0;

(* CovValue := (IN.HV - IN.LV)*5/(65536*4); *)
(*	IF IN.SCD = 4096 THEN *)
(*		OFactor	   := 0; *)
(*	ELSE *)
(*		OFactor    := IN.HV - ((IN.HV - IN.LV)*5/4); *)
(*	END_IF *)

	DelayTime := REAL_TO_TIME(IN.DLY*1000);
	IntTime	:= DelayTime/16;

IF (IN.VAL>65535) THEN
IN.VAL :=0;
END_IF;

IF (IN.VAL<0) THEN
IN.VAL :=0;
END_IF;

	IF IN.Man = FALSE THEN					(* AUTO CONTROL *)
		IF OldMode = TRUE THEN
			DiffVal := (IN.VAL*CovValue - IN.SV)/100;
			ActVal := IN.SV + DiffVal;
			WaitCnt := WaitCnt + 1;
			IF WaitCnt >= 100 THEN
				WaitCnt := 0;
				ActVal  := ROUND(IN.VAL*CovValue + OFactor,1);
				OldMode := IN.Man;
			END_IF
		ELSE
			ActVal  := ROUND(IN.VAL*CovValue + OFactor,1);
			OldMode := IN.Man;
		END_IF
	ELSE								(* Manual CONTROL *)
		IF OldMode = FALSE THEN
			DiffVal:= (IN.SV - IN.VAL*CovValue)/100;
			ActVal := IN.VAL*CovValue + DiffVal;
			WaitCnt:= WaitCnt + 1;
			IF WaitCnt >= 1000 THEN
				WaitCnt := 0;
				ActVal  := ROUND(IN.SV,1);
				OldMode := IN.Man;
			END_IF
		ELSE
			ActVal  := ROUND(IN.SV,1);
			OldMode := IN.Man;
		END_IF
	END_IF

	IF IN.SCD = 4096 THEN
		IN.PRV	   := ROUND(IN.VAL/IN.SCD + 4,1);
		IN.PSV	   := ROUND((IN.SV - OFactor)/(CovValue*IN.SCD) + 4,1);
	ELSE
		IN.PRV	   := ROUND(IN.VAL/IN.SCD,1);
		IN.PSV	   := ROUND((IN.SV - OFactor)/(CovValue*IN.SCD),1);
	END_IF


	X1(in := ActVal, PT := IntTime);

 	X2(IN := X1.out, E := X1.Trig, N := 16);
	IN.PV := ROUND(X2.AVG,1);
		

(*		IF IN.ENA_SF = 0 AND (IN.PRV > 23 OR IN.PRV < 1) THEN *)
(*			IN.SF := TRUE; *)
(*		ELSE *)
			IN.SF := FALSE;
(*		END_IF *)
		
		IF ((IN.SF =0)) AND (IN.ENA_SP=0)  THEN
			IF IN.PV > IN.VHH  THEN       (* High-High Alarm *)
				DelayHH(IN:= IN.ENA_HH, PT:= REAL_TO_TIME(IN.DLY_HH*1000), Q=> IN.HH, ET=> );
			ELSE
				DelayHH(IN:= FALSE, PT:= REAL_TO_TIME(IN.DLY_HH*1000), Q=> IN.HH, ET=> );
			END_IF

			IF IN.PV > IN.VHI  THEN       (* High Alarm *)
				DelayHI(IN:= IN.ENA_HI, PT:= REAL_TO_TIME(IN.DLY_HI*1000), Q=> IN.HI, ET=> );
			ELSE
				DelayHI(IN:= FALSE, PT:= REAL_TO_TIME(IN.DLY_HI*1000), Q=> IN.HI, ET=> );
			END_IF

			IF IN.PV < IN.VLL THEN       (* Low-Low Alarm *)
				DelayLL(IN:= IN.ENA_LL, PT:= REAL_TO_TIME(IN.DLY_LL*1000), Q=> IN.LL, ET=> );
			ELSE
				DelayLL(IN:= FALSE, PT:= REAL_TO_TIME(IN.DLY_LL*1000), Q=> IN.LL, ET=> );
			END_IF

			IF IN.PV < IN.VLO THEN       (* Low Alarm *)
				DelayLO(IN:= IN.ENA_LO, PT:= REAL_TO_TIME(IN.DLY_LO*1000), Q=> IN.LO, ET=> );
			ELSE
				DelayLO(IN:= FALSE, PT:= REAL_TO_TIME(IN.DLY_LO*1000), Q=> IN.LO, ET=> );
			END_IF
		ELSE
			(* BUG FIXED AT 2020.11.05.  *)
			DelayLO(IN:= FALSE, PT:= REAL_TO_TIME(IN.DLY_LO*1000), Q=> IN.LO, ET=> );
			DelayLL(IN:= FALSE, PT:= REAL_TO_TIME(IN.DLY_LL*1000), Q=> IN.LL, ET=> );
			DelayHI(IN:= FALSE, PT:= REAL_TO_TIME(IN.DLY_HI*1000), Q=> IN.HI, ET=> );
			DelayHH(IN:= FALSE, PT:= REAL_TO_TIME(IN.DLY_HH*1000), Q=> IN.HH, ET=> );
		END_IF;

END_FUNCTION_BLOCK