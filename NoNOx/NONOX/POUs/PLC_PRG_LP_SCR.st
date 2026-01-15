PROGRAM PLC_PRG_LP_SCR
VAR
	flagFirstRun4Pump:BOOL:=1;
	iCnt: UINT:=0;
END_VAR
iCnt:=iCnt+1;
(*  Get Input value *)
GetDIValue_m1();(*  DI conversion *)
GetDIValue_m2();(*  DI conversion *)
GetAIValue();(*  AI conversion *)

DI_Conversion(); (* Di bit to word data converter to update modbus*)
CheckIOStatus();
(* //safety code for supply pump start time check  *)
(* // manual operation then  *)
(*IF (flagFirstRun4Pump) THEN
	IF ( DI_1.Bits.No1SupplyPumpRunning) THEN
		 datPump1Start:= datDateNow;
	END_IF
	IF ( DI_1.Bits.No2SupplyPumpRunning) THEN
		 datPump2Start:= datDateNow;
	END_IF
	flagFirstRun4Pump:=0;
END_IF*)

(* PID Control Loop *)
IF (stControlParam.Bits.WithEGB=1) THEN
	IF (EGB_BV.fPIDEnable) THEN
		EGB_BV_PID_Control();(*	 egb_bv pid control  *)
	END_IF
END_IF 

IF (BSV.fPIDEnable) THEN
	BSV_PID_Control();
END_IF

IF (Dosing.fPIDEnable) THEN
	Dosing_PID_Control();
END_IF;

IF (bBlower_fPIDEnable) THEN
	Blower_PID_Control();
END_IF;

IF (bBlowerFlow_fPIDEnable) THEN
	BlowerFlow_PID_Control();
END_IF;
(*  Output update *)
Output_Update();

SetAOValue();  (*	//Update AO Output value  *)
(*  DO_0_Law.Data := (( DO_0.Data AND NOT( DO_0_AutoFlag.Data)) OR ( DO_0_ManSet.Data AND  DO_0_AutoFlag.Data) ); *)
(*  DO_1_Law.Data := (( DO_1.Data AND NOT( DO_1_AutoFlag.Data)) OR ( DO_1_ManSet.Data AND  DO_1_AutoFlag.Data)); *)
(*  DO_2_Law.Data := (( DO_2.Data AND NOT( DO_2_AutoFlag.Data)) OR ( DO_2_ManSet.Data AND  DO_2_AutoFlag.Data)); *)
 DO_3_Law.Data := (( DO_3.Data AND NOT( DO_3_AutoFlag.Data)) OR ( DO_3_ManSet.Data AND  DO_3_AutoFlag.Data));
 DO_4_Law.Data := (( DO_4.Data AND NOT( DO_4_AutoFlag.Data)) OR ( DO_4_ManSet.Data AND  DO_4_AutoFlag.Data));
 DO_5_Law.Data := (( DO_5.Data AND NOT( DO_5_AutoFlag.Data)) OR ( DO_5_ManSet.Data AND  DO_5_AutoFlag.Data));

SetDOValue();
Count_BitStatus();
 
END_PROGRAM