PROGRAM Set_Param_LP_for_test
(* $Id: FirstLoadParam.pou 2018-02-12 $
$ Only run one time at program start process   $
Description: Initialize system parameters range and description *)
(*20191001 load parameter PID and process parm setup, calibration for test LP SCR*)

VAR

END_VAR

(*Setting>> Main engine >> calibration >> dosing control*)

(*	  Process Parm. setup *)
(*	Venting setting parameter *)

	LP_SET.stVentingParamArr[1].VAL:=1;
	LP_SET.stVentingParamArr[2].VAL:=1;
	LP_SET.stVentingParamArr[3].VAL:=30;
	LP_SET.stVentingParamArr[4].VAL:=10;

	(* stVentParam.VentTimeDelay1 :=		REAL_TO_UINT(LP_SET.stVentingParamArr[1].VAL);
	 stVentParam.MinVentTime4Flushing :=REAL_TO_UINT(LP_SET.stVentingParamArr[2].VAL);*)

	 stVentParam.MinVentTime4Flushing :=REAL_TO_UINT(LP_SET.stVentingParamArr[1].VAL);
	 stVentParam.VentTimeDelay1 :=		REAL_TO_UINT(LP_SET.stVentingParamArr[2].VAL);
	 stVentParam.BlowerOnTime:=			REAL_TO_UINT(LP_SET.stVentingParamArr[3].VAL);
	 stVentParam.SealingPDTLowMinTime :=REAL_TO_UINT(LP_SET.stVentingParamArr[4].VAL);

(*	  Flushing setting parameter*)
(*	stFlushingParamArr:ARRAY [1..16] OF Set_Typ; *)

	LP_SET.stFlushingParamArr[1].VAL:=24;
	LP_SET.stFlushingParamArr[2].VAL:=36;
	LP_SET.stFlushingParamArr[3].VAL:=24;
	LP_SET.stFlushingParamArr[4].VAL:=36;


	 stDosingReadyParam.NozzleCoolingTime := REAL_TO_UINT(LP_SET.stFlushingParamArr[1].VAL);
	 stDosingReadyParam.NozzlePurgingTime := REAL_TO_UINT(LP_SET.stFlushingParamArr[2].VAL);
	 stDosingParam.FlushingTimeDelay1 :=REAL_TO_UINT(LP_SET.stFlushingParamArr[3].VAL);
	 stDosingParam.FlushingTimeDelay2 :=REAL_TO_UINT(LP_SET.stFlushingParamArr[4].VAL);

	LP_SET.stRegenerationParamArr[2].VAL:=5; (*regeneration time 30 ->5 min for test*)
	 stRegenerationParam.RegenerationRunTime :=REAL_TO_UINT(LP_SET.stRegenerationParamArr[2].VAL);
END_PROGRAM