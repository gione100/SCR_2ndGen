FUNCTION_BLOCK HAI_Compare

VAR_IN_OUT
	IN		: AI_Typ;
END_VAR

VAR_INPUT
	rIn	:REAL; (* compare value  *)
END_VAR
VAR
	temp	: REAL; (* 0514 gabi*)
	temp1:REAL;
	temp2:REAL;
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
	DelayHHOff	: TOF;
	DelayLLOff	: TOF;
	CovValue	: REAL;
	MinStep		: REAL;
	OldValue	: REAL;
	OffsetFactor: REAL;
	Filter	    :INT:=32;  
	LimitHH: REAL;
	LimitHI: REAL;
	LimitLL: REAL;
	LimitLO: REAL;
	RealValue   :REAL :=0.0;
	RoundRealValue   :REAL :=0.0;
END_VAR

	CovValue := (IN.HV - IN.LV)*20/(65536*16);  (* 4~20mA to 0~ 20mA*)
	MinStep	 := (IN.HV - IN.LV)/20; (* 5% Step *)

	IF IN.SCD = 4096 THEN						(* 65536/16   20mA - 4mA = 16 *)
		OffsetFactor	:= 0;					(* 4~20mA *)
	ELSE
		OffsetFactor    := 65536/5;				(* 0~20mA *)
	END_IF

	DelayTime := REAL_TO_TIME(IN.DLY*1000);
(*	DelayTime := REAL_TO_TIME(Delay*1000); *)
(*	IntTime	:= DelayTime/Filter; *)
	IntTime	:= DelayTime;
(*	Filtering(X:= REAL_TO_INT(IN.VAL), T:=T#2S); *)
(*  *)
(*	IN.VAL :=INT_TO_REAL(Filtering.Y); *)
	(*IF (IN.VAL>65535) THEN
	IN.VAL :=0;
	END_IF;*)

	IF (IN.VAL<0) THEN
	IN.VAL :=0;
	END_IF;

	IF IN.SCD = 4096 THEN
		IN.PRV	   := IN.VAL*16/65536;
		IN.PSV	   := (IN.SV - IN.LV)*16/(IN.HV - IN.LV);
	ELSE
		IN.PRV	   := IN.VAL*20/65536;
		IN.PSV	   := (IN.SV - IN.LV)*16/(IN.HV - IN.LV) + 4;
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
			IN.AV :=  ROUND(X2.AVG,1);
		ELSE
			IN.AV :=  ROUND(X3.AVG,1);
		END_IF;	
(*		END_IF *)
		IN.PV :=  ROUND(IN.AV,1);
		IN.SV :=  ROUND(IN.AV,1);
	ELSE								(* Manual CONTROL *)

			IN.PV :=  ROUND(IN.SV,1);
	END_IF

	OldValue := ROUND(IN.PV,1);

	IF IN.ENA_SF = TRUE AND (IN.PRV > 23 OR IN.PRV < 1 OR IN.PV > (IN.HV + 3*MinStep) OR IN.PV < (IN.LV - 3*MinStep) ) THEN
			IN.SF := TRUE;
	ELSE
			IN.SF := FALSE;
	END_IF

	temp1 := (rIn*IN.VLL);
	temp2 := (temp1/100.0);
	temp := (IN.VLL*rIn)/100.0; (* 0514 gabi*)
	LimitHH:=ROUND(IN.VHH*rIn/100.0,1);
	LimitHI:=ROUND(IN.VHI*rIn/100.0,1);
	LimitLL:=ROUND(IN.VLL*rIn/100.0,1);
	LimitLO:=ROUND(IN.VLO*rIn/100.0,1);

	IF (IN.SF =0) AND (IN.ENA_SP=0) AND (IN.ENA_SF=1) THEN


		IF (IN.ENA_HI ) AND (IN.PV >= LimitHI)  THEN       (* High Alarm *)
			DelayHI(IN:= IN.ENA_HI, PT:= REAL_TO_TIME((IN.DLY_HI)*1000), Q=> IN.HI, ET=> );
		ELSE
			DelayHI(IN:= FALSE, PT:= REAL_TO_TIME(IN.DLY_HI*1000), Q=> IN.HI, ET=> );
		END_IF


		IF (IN.ENA_HH ) AND (IN.PV >= LimitHH)  THEN       (* High-High Alarm *)
			DelayHH(IN:= IN.ENA_HH, PT:= REAL_TO_TIME((IN.DLY_HH+1)*1000), Q=> IN.HH_Temp, ET=> );
		ELSE
			DelayHH(IN:= FALSE, PT:= REAL_TO_TIME((IN.DLY_HH+1)*1000), Q=> IN.HH_Temp, ET=> );
		END_IF



		IF (IN.ENA_LO ) AND (IN.PV <= LimitLO)  THEN       (* Low Alarm *)
			DelayLO(IN:= IN.ENA_LO, PT:= REAL_TO_TIME(IN.DLY_LO*1000), Q=> IN.LO, ET=> );
		ELSE
			DelayLO(IN:= FALSE, PT:= REAL_TO_TIME(IN.DLY_LO*1000), Q=> IN.LO, ET=> );
		END_IF

		IF (IN.ENA_LL ) AND (IN.PV <= LimitLL)  THEN      (* Low-Low Alarm *)
			DelayLL(IN:= IN.ENA_LL, PT:= REAL_TO_TIME((IN.DLY_LL+1)*1000), Q=> IN.LL_Temp, ET=> );
		ELSE
			DelayLL(IN:= FALSE, PT:= REAL_TO_TIME((IN.DLY_LL+1)*1000), Q=> IN.LL_Temp, ET=> );
		END_IF
	ELSE
		(* BUG FIXED AT 2020.11.05.  *)
		DelayLL(IN:= FALSE, PT:= REAL_TO_TIME((IN.DLY_LL+1)*1000), Q=> IN.LL_Temp, ET=> );
		DelayLO(IN:= FALSE, PT:= REAL_TO_TIME(IN.DLY_LO*1000), Q=> IN.LO, ET=> );
		DelayHH(IN:= FALSE, PT:= REAL_TO_TIME((IN.DLY_HH+1)*1000), Q=> IN.HH_Temp, ET=> );
		DelayHI(IN:= FALSE, PT:= REAL_TO_TIME(IN.DLY_HI*1000), Q=> IN.HI, ET=> );
		IN.HH_Temp := FALSE;
		IN.LL_Temp := FALSE;
		IN.HI := FALSE;
		IN.LO := FALSE;
	END_IF;

	DelayHHOff(IN:=IN.HH_Temp, PT:=T#2S,Q=> IN.HH, ET=>);
	DelayLLOff(IN:=IN.LL_Temp, PT:=T#2S,Q=> IN.LL, ET=>);
END_FUNCTION_BLOCK