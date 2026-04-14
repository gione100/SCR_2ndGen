PROGRAM PLC_PRG
VAR
	iCnt: INT:=0;
	LP_status:INT:=0;
	GE_status:INT:=0;
	LP_SCR: BOOL:=FALSE;
	GE_SCR: BOOL:=FALSE;
	LP_BURNER: BOOL:=FALSE;
	GE_Bypass: BOOL:=FALSE;
	GE_Transfer: BOOL:=FALSE;
	table_apply: BOOL;
END_VAR
	iCnt:=iCnt+1;
	IF (flagFirstRun=TRUE) THEN
		Init_Param(); (*Parameter Initial at start up process  *)
		flagFirstRun:=FALSE;

	ELSIF(flagFirstRun=FALSE) THEN
		(* If the system param is changed then load_param should be enabled to load IO setting   *)
		IF (load_param) THEN

			IF(LP_SET.stSystemParam[1].VAL=1 AND LP_SET.stSystemParam[2].VAL=0) THEN	(*ME LP SCR on *)
				(*LoadIOSettings_LP_3024();*)
				LP_SCR:=TRUE;
			END_IF
			IF(LP_SET.stSystemParam[1].VAL=0 AND LP_SET.stSystemParam[2].VAL=0) THEN
					LP_SCR:=FALSE;
			END_IF
			(*Setting GE engine type*)
			IF (LP_SET.stSystemParam[3].VAL=1 ) THEN(*GE SCR= on and no1=on*)
				LoadIOSettings_GE_1();
				LoadIOSettings_GE_2();
				LoadIOSettings_GE_3();
				LoadIOSettings_GE_4();
				LoadIOSettings_GE_CMN();
				GE_SCR:=TRUE;
			ELSE
				GE_SCR:=FALSE;
			END_IF
			load_param :=0;
		END_IF
	END_IF


	IF (flagFirstRun=FALSE) THEN  (* Safety code, after initial, this routine is run *)
		(* Common component process   *)
		PLC_PRG_CMN();
		PLC_PRG_LP_SCR(); (* LP SCR *)

		IF (LP_SET.stSystemParam[3].VAL=1 ) THEN		(*1 = GE SCR on, 0 = GE SCR off *)
			PLC_PRG_GE_SCR();
			GE_SCR:=TRUE;
		ELSE
			GE_SCR:=FALSE;
		END_IF;

		SetDOValue_CMN();  (* Common DO output  *)
	END_IF;
END_PROGRAM