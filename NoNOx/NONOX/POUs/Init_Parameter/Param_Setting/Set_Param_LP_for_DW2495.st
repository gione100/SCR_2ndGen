PROGRAM Set_Param_LP_for_DW2495
(* $Id: FirstLoadParam.pou 2018-02-12 $
$ Only run one time at program start process   $
Description: Initialize system parameters range and description *)

(*20191001 load parameter PID and process parm setup, calibration for 3024series LP SCR*)
VAR

END_VAR

(*Setting>> Main engine >> calibration >> dosing control*)
	LP_SET.uiDosingLaw:=6;
	(* Target Dosing control valve setpoint*)
 	 LP_SET.stB4Dosing[1].VAL:=0.0;
	 LP_SET.stB4Dosing[2].VAL:=58.0;
	 LP_SET.stB4Dosing[3].VAL:=67.0;
	 LP_SET.stB4Dosing[4].VAL:=74.0;
	 LP_SET.stB4Dosing[5].VAL:=75.0;
	 LP_SET.stB4Dosing[6].VAL:=75.0;
	 LP_SET.stB4Dosing[7].VAL:=75.0;
	 LP_SET.stB4Dosing[8].VAL:=75.0;
	 LP_SET.stB4Dosing[9].VAL:=75.0;
	 LP_SET.stB4Dosing[10].VAL:=75.0;
	 LP_SET.stB4Dosing[11].VAL:=75.0;
	 LP_SET.stB4Dosing[12].VAL:=75.0;

	(* Reducing Agent Set point % *)
	LP_SET.stC4Dosing[1].VAL:=0.0;
	LP_SET.stC4Dosing[2].VAL:=90.0;
	LP_SET.stC4Dosing[3].VAL:=158.0;
	LP_SET.stC4Dosing[4].VAL:=244.0;
	LP_SET.stC4Dosing[5].VAL:=245.0;
	LP_SET.stC4Dosing[6].VAL:=245.0;
	LP_SET.stC4Dosing[7].VAL:=245.0;
	LP_SET.stC4Dosing[8].VAL:=245.0;
	LP_SET.stC4Dosing[9].VAL:=245.0;
	LP_SET.stC4Dosing[10].VAL:=245.0;
	LP_SET.stC4Dosing[11].VAL:=245.0;
	LP_SET.stC4Dosing[12].VAL:=245.0;


	(* Engine Load %  0 - 120 % *)
 	LP_SET.stA4Dosing[1].VAL:=0.0;
	 LP_SET.stA4Dosing[2].VAL:=25.0;
	 LP_SET.stA4Dosing[3].VAL:=50.0;
	 LP_SET.stA4Dosing[4].VAL:=75.0;
	 LP_SET.stA4Dosing[5].VAL:=100.0;
	 LP_SET.stA4Dosing[6].VAL:=110.0;
	 LP_SET.stA4Dosing[7].VAL:=110.0;
	 LP_SET.stA4Dosing[8].VAL:=110.0;
	 LP_SET.stA4Dosing[9].VAL:=110.0;
	 LP_SET.stA4Dosing[10].VAL:=110.0;
	 LP_SET.stA4Dosing[11].VAL:=110.0;
	 LP_SET.stA4Dosing[12].VAL:=110.0;

(*	 Mass flowrate Target calibration parameter *)
(*Setting>> Main engine >> calibration >> Burner flow*)
	LP_SET.uiMassFlowLaw:=6;

	(* Engine Load *)
	 LP_SET.stC4MassFlowrateArr[1].VAL:=0.0;
	 LP_SET.stC4MassFlowrateArr[2].VAL:=25.0;
	 LP_SET.stC4MassFlowrateArr[3].VAL:=50.0;
	 LP_SET.stC4MassFlowrateArr[4].VAL:=75.0;
	 LP_SET.stC4MassFlowrateArr[5].VAL:=100.0;
	 LP_SET.stC4MassFlowrateArr[6].VAL:=110.0;
	 LP_SET.stC4MassFlowrateArr[7].VAL:=110.0;
	 LP_SET.stC4MassFlowrateArr[8].VAL:=110.0;
	 LP_SET.stC4MassFlowrateArr[9].VAL:=110.0;
	 LP_SET.stC4MassFlowrateArr[10].VAL:=110.0;
	 LP_SET.stC4MassFlowrateArr[11].VAL:=110.0;
	 LP_SET.stC4MassFlowrateArr[12].VAL:=110.0;

	(* Target flow kg/h*)
(* MassFlowrate Target value *)
	LP_SET.stB4MassFlowrateArr[1].VAL:=0.0;
	LP_SET.stB4MassFlowrateArr[2].VAL:=1482.4;
	LP_SET.stB4MassFlowrateArr[3].VAL:=2523.3;
	LP_SET.stB4MassFlowrateArr[4].VAL:=3566.7;
	LP_SET.stB4MassFlowrateArr[5].VAL:=4434.6;
	LP_SET.stB4MassFlowrateArr[6].VAL:=4434.6;
	LP_SET.stB4MassFlowrateArr[7].VAL:=4434.6;
	LP_SET.stB4MassFlowrateArr[8].VAL:=4434.6;
	LP_SET.stB4MassFlowrateArr[9].VAL:=4434.6;
	LP_SET.stB4MassFlowrateArr[10].VAL:=4434.6;
	LP_SET.stB4MassFlowrateArr[11].VAL:=4434.6;
	LP_SET.stB4MassFlowrateArr[12].VAL:=4434.6;

(*	  flowrate Target setting parameter *)
(*	flowrateParamArr:ARRAY [1..16] OF Set_Typ; *)
	LP_SET.flowrateParamArr[1].VAL:=4554.3;
	LP_SET.flowrateParamArr[2].VAL:=4554.3;
	LP_SET.flowrateParamArr[3].VAL:=1482.4;

(*	  PID gain parameters*)


(*	Dosing_control vv PID_GainArr:ARRAY [1..16] OF Set_Typ; *)

	LP_SET.Dosing_PID_GainArr[1].VAL:=0.1;
	LP_SET.Dosing_PID_GainArr[2].VAL:=0.01;
	LP_SET.Dosing_PID_GainArr[3].VAL:=0;
	LP_SET.Dosing_PID_GainArr[4].VAL:=3.0;
	LP_SET.Dosing_PID_GainArr[5].VAL:=0.3;
	LP_SET.Dosing_PID_GainArr[6].VAL:=0.01;
	LP_SET.Dosing_PID_GainArr[7].VAL:=85.0;
	LP_SET.Dosing_PID_GainArr[8].VAL:=7.0;
	LP_SET.Dosing_PID_GainArr[9].VAL:=15.0;
	LP_SET.Dosing_PID_GainArr[10].VAL:=5.0;
	LP_SET.Dosing_PID_GainArr[11].VAL:=0;
	LP_SET.Dosing_PID_GainArr[12].VAL:=0;
	LP_SET.Dosing_PID_GainArr[13].VAL:=0;
	LP_SET.Dosing_PID_GainArr[14].VAL:=0;
	LP_SET.Dosing_PID_GainArr[15].VAL:=0;
	LP_SET.Dosing_PID_GainArr[16].VAL:=0;

(*	EGB-BV  Mass Flowrate Target Kg/h *)
	LP_SET.EGB_BV_PID_GainArr[1].VAL:=0.3;
	LP_SET.EGB_BV_PID_GainArr[2].VAL:=0.0020;
	LP_SET.EGB_BV_PID_GainArr[3].VAL:=0.0;
	LP_SET.EGB_BV_PID_GainArr[4].VAL:=200.0;
	LP_SET.EGB_BV_PID_GainArr[5].VAL:=0.7;
	LP_SET.EGB_BV_PID_GainArr[6].VAL:=0.1;
	LP_SET.EGB_BV_PID_GainArr[7].VAL:=130.0;
	LP_SET.EGB_BV_PID_GainArr[8].VAL:=0.0;
	LP_SET.EGB_BV_PID_GainArr[9].VAL:=1500.0;
	LP_SET.EGB_BV_PID_GainArr[10].VAL:=500.0;
	LP_SET.EGB_BV_PID_GainArr[11].VAL:=0;
	LP_SET.EGB_BV_PID_GainArr[12].VAL:=0;
	LP_SET.EGB_BV_PID_GainArr[13].VAL:=0;
	LP_SET.EGB_BV_PID_GainArr[14].VAL:=0;
	LP_SET.EGB_BV_PID_GainArr[15].VAL:=0;
	LP_SET.EGB_BV_PID_GainArr[16].VAL:=0;



(*	BSV_PID_GainArr:ARRAY [1..16] OF Set_Typ; *)

	LP_SET.BSV_PID_GainArr[1].VAL:=0.3;
	LP_SET.BSV_PID_GainArr[2].VAL:=0.0020;
	LP_SET.BSV_PID_GainArr[3].VAL:=0;
	LP_SET.BSV_PID_GainArr[4].VAL:=200;
	LP_SET.BSV_PID_GainArr[5].VAL:=0.005;
	LP_SET.BSV_PID_GainArr[6].VAL:=0.001;
	LP_SET.BSV_PID_GainArr[7].VAL:=100;
	LP_SET.BSV_PID_GainArr[8].VAL:=0;
	LP_SET.BSV_PID_GainArr[9].VAL:=1500;
	LP_SET.BSV_PID_GainArr[10].VAL:=500;
(*	LP_SET.BSV_PID_GainArr[11].Val:=0; *)
(*	LP_SET.BSV_PID_GainArr[12].Val:=0; *)
(*	LP_SET.BSV_PID_GainArr[13].Val:=0; *)
(*	LP_SET.BSV_PID_GainArr[14].Val:=0; *)
(*	LP_SET.BSV_PID_GainArr[15].Val:=0; *)
(*	LP_SET.BSV_PID_GainArr[16].Val:=0; *)

(*	Blower_PDT_PID_GainArr:ARRAY [1..16] OF Set_Typ; *)

	LP_SET.Blower_PDT_PID_GainArr[1].VAL:=0.01;
	LP_SET.Blower_PDT_PID_GainArr[2].VAL:=0.001;
	LP_SET.Blower_PDT_PID_GainArr[3].VAL:=0.0;
	LP_SET.Blower_PDT_PID_GainArr[4].VAL:=2.0;
	LP_SET.Blower_PDT_PID_GainArr[5].VAL:=1.0;
	LP_SET.Blower_PDT_PID_GainArr[6].VAL:=0.1;
	LP_SET.Blower_PDT_PID_GainArr[7].VAL:=58.0;
	LP_SET.Blower_PDT_PID_GainArr[8].VAL:=0;
	LP_SET.Blower_PDT_PID_GainArr[9].VAL:=15;
	LP_SET.Blower_PDT_PID_GainArr[10].VAL:=5;
(*	LP_SET.Blower_PDT_PID_GainArr[11].Val:=0; *)
(*	LP_SET.Blower_PDT_PID_GainArr[12].Val:=0; *)
(*	LP_SET.Blower_PDT_PID_GainArr[13].Val:=0; *)
(*	LP_SET.Blower_PDT_PID_GainArr[14].Val:=0; *)
(*	LP_SET.Blower_PDT_PID_GainArr[15].Val:=0; *)
(*	LP_SET.Blower_PDT_PID_GainArr[16].Val:=0; *)

(*	Blower_Flow_PID_GainArr:ARRAY [1..16] OF Set_Typ; *)

	LP_SET.Blower_Flow_PID_GainArr[1].VAL:=0.01;
	LP_SET.Blower_Flow_PID_GainArr[2].VAL:=0.001;
	LP_SET.Blower_Flow_PID_GainArr[3].VAL:=0.0;
	LP_SET.Blower_Flow_PID_GainArr[4].VAL:=200.0;
	LP_SET.Blower_Flow_PID_GainArr[5].VAL:=0.005;
	LP_SET.Blower_Flow_PID_GainArr[6].VAL:=0.001;
	LP_SET.Blower_Flow_PID_GainArr[7].VAL:=58.0;
	LP_SET.Blower_Flow_PID_GainArr[8].VAL:=0;
	LP_SET.Blower_Flow_PID_GainArr[9].VAL:=1500.0;
	LP_SET.Blower_Flow_PID_GainArr[10].VAL:=500.0;
(*	LP_SET.Blower_Flow_PID_GainArr[11].Val:=0; *)
(*	LP_SET.Blower_Flow_PID_GainArr[12].Val:=0; *)
(*	LP_SET.Blower_Flow_PID_GainArr[13].Val:=0; *)
(*	LP_SET.Blower_Flow_PID_GainArr[14].Val:=0; *)
(*	LP_SET.Blower_Flow_PID_GainArr[15].Val:=0; *)
(*	LP_SET.Blower_Flow_PID_GainArr[16].Val:=0; *)

(* PARM. setup*)

(*	  Process Parm. setup *)
(*	Venting setting parameter *)
(*	stVentingParamArr:ARRAY [1..16] OF Set_Typ; *)

	LP_SET.stVentingParamArr[1].VAL:=5;
	LP_SET.stVentingParamArr[2].VAL:=5;
	LP_SET.stVentingParamArr[3].VAL:=30;
	LP_SET.stVentingParamArr[4].VAL:=10;
(*	LP_SET.stVentingParamArr[5].Val:=0; *)
(*	LP_SET.stVentingParamArr[6].Val:=0; *)
(*	LP_SET.stVentingParamArr[7].Val:=0; *)
(*	LP_SET.stVentingParamArr[8].Val:=0; *)
(*	LP_SET.stVentingParamArr[9].Val:=0; *)
(*	LP_SET.stVentingParamArr[10].Val:=0; *)
(*	LP_SET.stVentingParamArr[11].Val:=0; *)
(*	LP_SET.stVentingParamArr[12].Val:=0; *)
(*	LP_SET.stVentingParamArr[13].Val:=0; *)
(*	LP_SET.stVentingParamArr[14].Val:=0; *)
(*	LP_SET.stVentingParamArr[15].Val:=0; *)
(*	LP_SET.stVentingParamArr[16].Val:=0; *)

(*	  Regeneration setting parameter*)
(*	stRegenerationParamArr:ARRAY [1..16] OF Set_Typ; *)

	LP_SET.stRegenerationParamArr[1].VAL:=5;
	LP_SET.stRegenerationParamArr[2].VAL:=30;
	LP_SET.stRegenerationParamArr[3].VAL:=100;
	LP_SET.stRegenerationParamArr[4].VAL:=395;
	LP_SET.stRegenerationParamArr[5].VAL:=380;
	LP_SET.stRegenerationParamArr[6].VAL:=1;
	LP_SET.stRegenerationParamArr[7].VAL:=2;
(*	LP_SET.stRegenerationParamArr[1].VAL:=5;  *)
(*	LP_SET.stRegenerationParamArr[9].Val:=0; *)
(*	LP_SET.stRegenerationParamArr[10].Val:=0; *)
(*	LP_SET.stRegenerationParamArr[11].Val:=0; *)
(*	LP_SET.stRegenerationParamArr[12].Val:=0; *)
(*	LP_SET.stRegenerationParamArr[13].Val:=0; *)
(*	LP_SET.stRegenerationParamArr[14].Val:=0; *)
(*	LP_SET.stRegenerationParamArr[15].Val:=0; *)
(*	LP_SET.stRegenerationParamArr[16].Val:=0; *)




(*	  Dosing Ready setting parameter*)
(*	stDosingReadyParamArr:ARRAY [1..16] OF Set_Typ; *)

	LP_SET.stDosingReadyParamArr[1].VAL:=450;
	LP_SET.stDosingReadyParamArr[2].VAL:=410;
	LP_SET.stDosingReadyParamArr[3].VAL:=230;
	LP_SET.stDosingReadyParamArr[4].VAL:=35;
	LP_SET.stDosingReadyParamArr[5].VAL:=10;
	LP_SET.stDosingReadyParamArr[6].VAL:=23;
	LP_SET.stDosingReadyParamArr[7].VAL:=0;
(*	LP_SET.stDosingReadyParamArr[8].Val:=0; *)
(*	LP_SET.stDosingReadyParamArr[9].Val:=0; *)
(*	LP_SET.stDosingReadyParamArr[10].Val:=0; *)
(*	LP_SET.stDosingReadyParamArr[11].Val:=0; *)
(*	LP_SET.stDosingReadyParamArr[12].Val:=0; *)
(*	LP_SET.stDosingReadyParamArr[13].Val:=0; *)
(*	LP_SET.stDosingReadyParamArr[14].Val:=0; *)
(*	LP_SET.stDosingReadyParamArr[15].Val:=0; *)
(*	LP_SET.stDosingReadyParamArr[16].Val:=0; *)

(*	  Flushing setting parameter*)
(*	stFlushingParamArr:ARRAY [1..16] OF Set_Typ; *)

	LP_SET.stFlushingParamArr[1].VAL:=600;
	LP_SET.stFlushingParamArr[2].VAL:=0;
	LP_SET.stFlushingParamArr[3].VAL:=240;
	LP_SET.stFlushingParamArr[4].VAL:=360;
(*	LP_SET.stFlushingParamArr[5].Val:=1000.0; *)
(*	LP_SET.stFlushingParamArr[6].Val:=800.0; *)
(*	LP_SET.stFlushingParamArr[7].Val:=100.0; *)
(*	LP_SET.stFlushingParamArr[8].Val:=100.0; *)
(*	LP_SET.stFlushingParamArr[9].Val:=100.0; *)
(*	LP_SET.stFlushingParamArr[10].Val:=100.0; *)
(*	LP_SET.stFlushingParamArr[11].Val:=100.0; *)
(*	LP_SET.stFlushingParamArr[12].Val:=100.0; *)
(*	LP_SET.stFlushingParamArr[13].Val:=100.0; *)
(*	LP_SET.stFlushingParamArr[14].Val:=100.0; *)
(*	LP_SET.stFlushingParamArr[15].Val:=100.0; *)
(*	LP_SET.stFlushingParamArr[16].Val:=100.0; *)

(*	  Sootblowing setting parameter*)
(*	stSootBlowParamArr:ARRAY [1..16] OF Set_Typ; *)

	LP_SET.stSootBlowParamArr[1].VAL:= 18; (* 'Number of Solenoid Values(ST)';  *)
	LP_SET.stSootBlowParamArr[2].VAL:=120;(* 'Normal Soot Blowing Cycle(MIN)';   default 60 min *)
	LP_SET.stSootBlowParamArr[3].VAL:=60; (* 'Abnormal Soot Blowing Cycle(MIN)'; default 30 min*)
	LP_SET.stSootBlowParamArr[4].VAL:=1; (* 'Solenoid Valve On time(sec)';  *)
	LP_SET.stSootBlowParamArr[5].VAL:=3; (* 'Solenoid Valve Off time';  *)
	LP_SET.stSootBlowParamArr[6].Val:=199;
	LP_SET.stSootBlowParamArr[7].Val:=399;
(*	LP_SET.stSootBlowParamArr[8].Val:=''; *)
(*	LP_SET.stSootBlowParamArr[9].Val:=''; *)
(*	LP_SET.stSootBlowParamArr[10].Val:=''; *)
(*	LP_SET.stSootBlowParamArr[11].Val:=''; *)
(*	LP_SET.stSootBlowParamArr[12].Val:=''; *)
(*	LP_SET.stSootBlowParamArr[13].Val:=''; *)
(*	LP_SET.stSootBlowParamArr[14].Val:=''; *)
(*	LP_SET.stSootBlowParamArr[15].Val:=''; *)
(*	LP_SET.stSootBlowParamArr[16].Val:=''; *)
(*	 *)

(*	  Burner temp setting parameter*)
(*	BurnerSetPointArr:ARRAY [1..16] OF Set_Typ; *)

	LP_SET.BurnerSetPointArr[1].VAL:=500;
	LP_SET.BurnerSetPointArr[2].VAL:=450;
	LP_SET.BurnerSetPointArr[3].VAL:=430;
	LP_SET.BurnerSetPointArr[4].VAL:=450;
	LP_SET.BurnerSetPointArr[5].VAL:=400;
	LP_SET.BurnerSetPointArr[6].VAL:=390;
	LP_SET.BurnerSetPointArr[7].VAL:=320;
	LP_SET.BurnerSetPointArr[8].VAL:=300;
	LP_SET.BurnerSetPointArr[9].VAL:=320;
	LP_SET.BurnerSetPointArr[10].VAL:=250;
	LP_SET.BurnerSetPointArr[11].VAL:=230;
(*	LP_SET.BurnerSetPointArr[12].Val:=0; *)
(*	LP_SET.BurnerSetPointArr[13].Val:=0; *)
(*	LP_SET.BurnerSetPointArr[14].Val:=0; *)
(*	LP_SET.BurnerSetPointArr[15].Val:=0; *)
(*	LP_SET.BurnerSetPointArr[16].Val:=0; *)

(*	  Blower speed setting parameter*)
(*	BlowerSetPointArr:ARRAY [1..16] OF Set_Typ; *)

	LP_SET.BlowerSetPointArr[1].VAL:=40;
	LP_SET.BlowerSetPointArr[2].VAL:=50;
	LP_SET.BlowerSetPointArr[3].VAL:=40;
	LP_SET.BlowerSetPointArr[4].VAL:=12;
	LP_SET.BlowerSetPointArr[5].VAL:=12;
(*	LP_SET.BlowerSetPointArr[6].Val:=0; *)
(*	LP_SET.BlowerSetPointArr[7].Val:=0; *)
(*	LP_SET.BlowerSetPointArr[8].Val:=0; *)
(*	LP_SET.BlowerSetPointArr[9].Val:=0; *)
(*	LP_SET.BlowerSetPointArr[10].Val:=0; *)
(*	LP_SET.BlowerSetPointArr[11].Val:=0; *)
(*	LP_SET.BlowerSetPointArr[12].Val:=0; *)
(*	LP_SET.BlowerSetPointArr[13].Val:=0; *)
(*	LP_SET.BlowerSetPointArr[14].Val:=0; *)
(*	LP_SET.BlowerSetPointArr[15].Val:=0; *)
(*	LP_SET.BlowerSetPointArr[16].Val:=0; *)


(*	stCommonParamArr:ARRAY [1..16] OF Set_Typ; *)

	LP_SET.stCommonParamArr[1].VAL:=60;
	LP_SET.stCommonParamArr[2].VAL:=1000.0;
	LP_SET.stCommonParamArr[3].VAL:=150.0;
	LP_SET.stCommonParamArr[4].VAL:=6;
	LP_SET.stCommonParamArr[5].VAL:=343.6;
	LP_SET.stCommonParamArr[6].VAL:=230.0;
	LP_SET.stCommonParamArr[7].VAL:=10;
	LP_SET.stCommonParamArr[8].VAL:=0;
	LP_SET.stCommonParamArr[9].VAL:=0;
	LP_SET.stCommonParamArr[10].VAL:=0;
	LP_SET.stCommonParamArr[11].VAL:=0;
	LP_SET.stCommonParamArr[12].VAL:=0;
	LP_SET.stCommonParamArr[13].VAL:=0;
	LP_SET.stCommonParamArr[14].VAL:=0;
	LP_SET.stCommonParamArr[15].VAL:=0;
	LP_SET.stCommonParamArr[16].VAL:=0;


END_PROGRAM