PROGRAM PLC_PRG_GE_SCR
VAR
	
	 iCnt: INT:=0;

(*  flagFirstRun4Pump:BOOL:=1; *)
	(*VV_Update:VV_Update;*)
END_VAR
iCnt:=iCnt+1;

IF (LP_SET.stSystemParam[6].VAL=1) THEN   (*  GE No1 enabled *)

	CheckIO_GE_No1(IN:=No1);  (* Nothing, Check what to do!!!  *)
	InterfaceCheckOkayFB_NO1();
	(*InterfaceCheckOkayNo1(IN:=No1);*)
	(*  Dosing control vv pid *)
	IF (No1.fPIDEnable) THEN
		(*DosingPidNO1(IN:=No1);*)
		DosingPidFB_NO1();
	ELSE
		No1.Reducing_Agent_Setpoint.VAL:=0;
	END_IF;

	IF (No1.Nox_FB_Compenasator_active_flag)THEN
		NOX_FB_GE_NO1();
	END_IF
END_IF;

IF (LP_SET.stSystemParam[7].VAL=1) THEN   (*  GE No2 enabled *)

	CheckIO_GE_No2(IN:=No2);  (* Nothing, Check what to do!!!  *)
	InterfaceCheckOkayFB_NO2();
	(*  Dosing control vv pid *)
	IF (No2.fPIDEnable) THEN
(*		DosingPidNo2(IN:=No2);*)
		DosingPidFB_NO2();
	ELSE
		No2.Reducing_Agent_Setpoint.VAL:=0;
	END_IF;

END_IF;

IF (LP_SET.stSystemParam[8].VAL=1) THEN   (*  GE No3 enabled *)

	CheckIO_GE_No3(IN:=No3);  (* Nothing, Check what to do!!!  *)
	InterfaceCheckOkayFB_NO3();
	(*  Dosing control vv pid *)
	IF (No3.fPIDEnable) THEN
(*		DosingPidNo3(IN:=No3);*)
		DosingPidFB_NO3();
	ELSE
		No3.Reducing_Agent_Setpoint.VAL:=0;
	END_IF;

END_IF;


IF (LP_SET.stSystemParam[9].VAL=1) THEN   (*  GE No4 enabled *)

	CheckIO_GE_No4(IN:=No4);  (* Nothing, Check what to do!!!  *)
(*	InterfaceCheckOkay_No1();  *)
	InterfaceCheckOkayFB_NO4();
	(*  Dosing control vv pid *)
	IF (No4.fPIDEnable) THEN
(*		DosingPidNo4(IN:=No4);*)
		DosingPidFB_NO4();
	ELSE
		No4.Reducing_Agent_Setpoint.VAL:=0;
	END_IF;

END_IF;

IF (LP_SET.stSystemParam[6].VAL=1) THEN   (*  GE No1 enabled *)
	VV_Update_NO1();
	SetOutValue_No1();
END_IF;

IF (LP_SET.stSystemParam[7].VAL=1) THEN   (*  GE No2 enabled *)
	VV_Update_NO2();
	SetOutValue_No2();
END_IF;
IF (LP_SET.stSystemParam[8].VAL=1) THEN   (*  GE No3 enabled *)
	VV_Update_NO3();
	SetOutValue_No3();
END_IF;
IF (LP_SET.stSystemParam[9].VAL=1) THEN   (*  GE No4 enabled *)
	VV_Update_NO4();
	SetOutValue_No4();
END_IF;

DI_Conversion_GE();
Count_BitStatus_GE();
END_PROGRAM