FUNCTION_BLOCK HAI

VAR_IN_OUT
	IN		: AI_Typ;
END_VAR

VAR
	X1			: SH_1;
	X2			: FT_AVG;
	X3			: MEAN;
	MAMode		: SR;
	Mode		: BOOL;
	DelayTime	: TIME;
	IntTime		: TIME;
	DelayHH		: TON;
	DelayHI		: TON;
	DelayLL		: TON;
	DelayLO		: TON;
	DelaySF		: TON;

	DelayHH_Temp: TOF;
	DelayHI_Temp: TOF;
	DelayLL_Temp: TOF;
	DelayLO_Temp: TOF;
	DelaySF_Temp: TOF;
	CovValue	: REAL;
	MinStep		: REAL;
	OldValue	: REAL;
	OffsetFactor: REAL;
	Filter	    :INT:=32;
(*	16; *)

	RealValue   :REAL :=0.0;
	HH_flag	:BOOL;
	HI_flag	:BOOL;
	LO_flag	:BOOL;
	LL_flag	:BOOL;

END_VAR

	CovValue := (IN.HV - IN.LV)*20/(65535*16);  (* 4~20mA to 0~ 20mA*)
	MinStep	 := (IN.HV - IN.LV)/20; (* 5% Step *)

	IF IN.SCD = 4096 THEN						(* 65536/16   20mA - 4mA = 16 *)
		OffsetFactor	:= 0;					(* 4~20mA *)
	ELSE
		OffsetFactor    := 65535/5;				(* 0~20mA *)
	END_IF

(*	DelayTime := REAL_TO_TIME(IN.DLY*1000); *)
	DelayTime := REAL_TO_TIME(0.02*1000);
(*	DelayTime := REAL_TO_TIME(Delay*1000); *)
(*	IntTime	:= DelayTime/Filter; *)
	IntTime	:= DelayTime;
(*	Filtering(X:= REAL_TO_INT(IN.VAL), T:=T#2S); *)
(*  *)
(*	IN.VAL :=INT_TO_REAL(Filtering.Y); *)


	IF IN.SCD = 4096 THEN
		IN.PRV	   := (IN.VAL*16.0)/65535.0;
		IN.PSV	   := (IN.SV - IN.LV)*16.0/(IN.HV - IN.LV);
	ELSE
		IN.PRV	   := (IN.VAL*20.0)/65535.0;
		IN.PSV	   := ((IN.SV - IN.LV)*16.0/(IN.HV - IN.LV)) + 4.0;
	END_IF

	(* rAIValue:=(DINT_TO_REAL(rInput.iRawInput)*(rInput.rMax-rInput.rMin)/(16000.0)+(rInput.rMin-(rInput.rMax-rInput.rMin)/4))*rInput.rRatio+rInput.rOffset; *)
	RealValue :=(IN.PRV)*(IN.HV-IN.LV)/16.0 + (IN.LV- (IN.HV-IN.LV)/4.0);

	IF (EnFilter=0) THEN
		X1(in := RealValue, PT := IntTime);
 		X2(IN := X1.out, E := X1.Trig, N := Filter);
 	ELSE
		X3(IN := RealValue, N := Filter);  	
 	END_IF;	


	IF IN.SET = TRUE THEN
		MAMode(SET1:= IN.Man, RESET:= TRUE, Q1=> Mode);
	END_IF

	IF Mode = FALSE THEN					(* AUTO CONTROL *)
		IF (EnFilter=0) THEN
			IN.AV := ROUND(X2.AVG,1);
		ELSE
			IN.AV := ROUND(X3.AVG,1);
		END_IF;	
(*		END_IF *)
		IN.PV := ROUND(IN.AV,1);
		IN.SV := ROUND(IN.AV,1);
	ELSE								(* Manual CONTROL *)
			IN.PV := ROUND(IN.SV,1);
(*		END_IF *)
	END_IF

	OldValue := ROUND(IN.PV,1);

IF (IN.ENA_RA=0) THEN
	IF (IN.PV >IN.HV) THEN
	IN.PV:=IN.HV;
	END_IF;
	IF (IN.PV <IN.LV) THEN
	IN.PV:=IN.LV;
	END_IF;
END_IF;


(*	IF IN.ENA_SF = TRUE AND (IN.PRV > 23 OR IN.PRV < 1 OR IN.PV > (IN.HV + 3*MinStep) OR IN.PV < (IN.LV - 3*MinStep) ) THEN *)
IF(gbtestmode=0)THEN
	(*IF IN.ENA_SF = TRUE AND (IN.PRV > 22.0 OR IN.PRV < 2.0 ) THEN
			IN.SF_Temp := TRUE;
	ELSE
			IN.SF_Temp := FALSE;
	END_IF*)

	IF IN.ENA_SF = TRUE AND (IN.PRV > 22.0 OR IN.PRV < 2.0 ) THEN     (* SF Alarm *)
		DelaySF(IN:= IN.ENA_SF, PT:= REAL_TO_TIME(1*1000), Q=> IN.SF_Temp, ET=> );
	ELSE
		DelaySF(IN:= FALSE, PT:= REAL_TO_TIME(1*1000), Q=> IN.SF_Temp, ET=> );
	END_IF
ELSE
	IN.SF_Temp;
END_IF

	IF (IN.SF =0) THEN

		IF ((IN.PV >= IN.VHH) AND (IN.ENA_SF=1)) AND ((IN.ENA_SP=0) OR ((IN.ENA_SP=1) AND (IN.SP_OPT=2))) THEN       (* High-High Alarm *)
			HH_flag:=1;
		ELSE
			HH_flag:=0;
		END_IF

		IF ((IN.PV >= IN.VHI) AND (IN.ENA_SF=1)) AND ((IN.ENA_SP=0) OR ((IN.ENA_SP=1) AND (IN.SP_OPT=2))) THEN       (* High Alarm *)
			HI_flag:=1;
		ELSE
			HI_flag:=0;
		END_IF

		IF ((IN.PV <= IN.VLL) AND (IN.ENA_SF=1)) AND ((IN.ENA_SP=0) OR ((IN.ENA_SP=1) AND (IN.SP_OPT=1))) THEN       (* Low-Low Alarm *)
			LL_flag:=1;
		ELSE
			LL_flag:=0;
		END_IF

		IF ((IN.PV <= IN.VLO) AND (IN.ENA_SF=1)) AND ((IN.ENA_SP=0) OR ((IN.ENA_SP=1) AND (IN.SP_OPT=1))) THEN       (* Low Alarm *)
			LO_flag:=1;
		ELSE
			LO_flag:=0;
		END_IF

		IF (HH_flag) THEN       (* High-High Alarm *)
			DelayHH(IN:= IN.ENA_HH, PT:= REAL_TO_TIME(IN.DLY_HH*1000), Q=> IN.HH_Temp, ET=> );
		ELSE
			DelayHH(IN:= FALSE, PT:= REAL_TO_TIME(IN.DLY_HH*1000), Q=> IN.HH_Temp, ET=> );
		END_IF

		IF (HI_flag) THEN       (* High Alarm *)
			DelayHI(IN:= IN.ENA_HI, PT:= REAL_TO_TIME(IN.DLY_HI*1000), Q=> IN.HI_Temp, ET=> );
		ELSE
			DelayHI(IN:= FALSE, PT:= REAL_TO_TIME(IN.DLY_HI*1000), Q=> IN.HI_Temp, ET=> );
		END_IF

		IF (LL_flag) THEN       (* Low-Low Alarm *)
			DelayLL(IN:= IN.ENA_LL, PT:= REAL_TO_TIME(IN.DLY_LL*1000), Q=> IN.LL_Temp, ET=> );
		ELSE
			DelayLL(IN:= FALSE, PT:= REAL_TO_TIME(IN.DLY_LL*1000), Q=> IN.LL_Temp, ET=> );
		END_IF

		IF (LO_flag) THEN       (* Low Alarm *)
			DelayLO(IN:= IN.ENA_LO, PT:= REAL_TO_TIME(IN.DLY_LO*1000), Q=> IN.LO_Temp, ET=> );
		ELSE
			DelayLO(IN:= FALSE, PT:= REAL_TO_TIME(IN.DLY_LO*1000), Q=> IN.LO_Temp, ET=> );
		END_IF

	ELSE
		(* BUG FIXED AT 2020.11.05.  *)
		DelayHH(IN:= FALSE, PT:= REAL_TO_TIME(IN.DLY_HH*1000), Q=> IN.HH_Temp, ET=> );
		DelayHI(IN:= FALSE, PT:= REAL_TO_TIME(IN.DLY_HI*1000), Q=> IN.HI_Temp, ET=> );
		DelayLL(IN:= FALSE, PT:= REAL_TO_TIME(IN.DLY_LL*1000), Q=> IN.LL_Temp, ET=> );
		DelayLO(IN:= FALSE, PT:= REAL_TO_TIME(IN.DLY_LO*1000), Q=> IN.LO_Temp, ET=> );
		IN.HH_Temp := FALSE;
		IN.HI_Temp := FALSE;
		IN.LO_Temp := FALSE;
		IN.LL_Temp := FALSE;

	END_IF;

	DelayLO_Temp(IN:= IN.LO_Temp, PT:= REAL_TO_TIME(200), Q=> IN.LO, ET=> );
	DelayLL_Temp(IN:= IN.LL_Temp, PT:= REAL_TO_TIME(200), Q=> IN.LL, ET=> );
	DelayHH_Temp(IN:= IN.HH_Temp, PT:= REAL_TO_TIME(200), Q=> IN.HH, ET=> );
	DelayHI_Temp(IN:= IN.HI_Temp, PT:= REAL_TO_TIME(200), Q=> IN.HI, ET=> );
	DelaySF_Temp(IN:= IN.SF_Temp, PT:= REAL_TO_TIME(200), Q=> IN.SF, ET=> );

	IN.HSF :=IN.HH;

		
END_FUNCTION_BLOCK