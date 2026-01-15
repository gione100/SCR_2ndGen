PROGRAM First_Init_Param_LP
(* $Id: FirstLoadParam.pou 2018-02-12 $
$ Only run one time at program start process   $
Description: Initialize system parameters range and description *)
VAR

END_VAR

(*Setting>> Main engine >> calibration >> dosing control*)
	LP_SET.uiDosingLaw:=6;
	(* Target Dosing control valve setpoint*)

	LP_SET.stC4Dosing[1].EN:=1;
	LP_SET.stC4Dosing[2].EN:=1;
	LP_SET.stC4Dosing[3].EN:=1;
	LP_SET.stC4Dosing[4].EN:=1;
	LP_SET.stC4Dosing[5].EN:=1;
	LP_SET.stC4Dosing[6].EN:=1;
	LP_SET.stC4Dosing[7].EN:=1;
	LP_SET.stC4Dosing[8].EN:=0;
	LP_SET.stC4Dosing[9].EN:=0;
	LP_SET.stC4Dosing[10].EN:=0;
	LP_SET.stC4Dosing[11].EN:=0;
	LP_SET.stC4Dosing[12].EN:=0;
	LP_SET.stC4Dosing[13].EN:=0;
	LP_SET.stC4Dosing[14].EN:=0;
	LP_SET.stC4Dosing[15].EN:=0;
	LP_SET.stC4Dosing[16].EN:=0;

	LP_SET.stC4Dosing[1].Name:='';
	LP_SET.stC4Dosing[2].Name:='';
	LP_SET.stC4Dosing[3].Name:='';
	LP_SET.stC4Dosing[4].Name:='';
	LP_SET.stC4Dosing[5].Name:='';
	LP_SET.stC4Dosing[6].Name:='';
	LP_SET.stC4Dosing[7].Name:='';
	LP_SET.stC4Dosing[8].Name:='';
	LP_SET.stC4Dosing[9].Name:='';
	LP_SET.stC4Dosing[10].Name:='';
	LP_SET.stC4Dosing[11].Name:='';
	LP_SET.stC4Dosing[12].Name:='';
	LP_SET.stC4Dosing[13].Name:='';
	LP_SET.stC4Dosing[14].Name:='';
	LP_SET.stC4Dosing[15].Name:='';
	LP_SET.stC4Dosing[16].Name:='';

	LP_SET.stC4Dosing[1].HV:=15000.0;
	LP_SET.stC4Dosing[2].HV:=15000.0;
	LP_SET.stC4Dosing[3].HV:=15000.0;
	LP_SET.stC4Dosing[4].HV:=15000.0;
	LP_SET.stC4Dosing[5].HV:=15000.0;
	LP_SET.stC4Dosing[6].HV:=15000.0;
	LP_SET.stC4Dosing[7].HV:=15000.0;
	LP_SET.stC4Dosing[8].HV:=15000.0;
	LP_SET.stC4Dosing[9].HV:=15000.0;
	LP_SET.stC4Dosing[10].HV:=15000.0;
	LP_SET.stC4Dosing[11].HV:=15000.0;
	LP_SET.stC4Dosing[12].HV:=15000.0;
	LP_SET.stC4Dosing[13].HV:=15000.0;
	LP_SET.stC4Dosing[14].HV:=15000.0;
	LP_SET.stC4Dosing[15].HV:=15000.0;
	LP_SET.stC4Dosing[16].HV:=15000.0;
	
	LP_SET.stC4Dosing[1].LV:=0.0;
	LP_SET.stC4Dosing[2].LV:=0.0;
	LP_SET.stC4Dosing[3].LV:=0.0;
	LP_SET.stC4Dosing[4].LV:=0.0;
	LP_SET.stC4Dosing[5].LV:=0.0;
	LP_SET.stC4Dosing[6].LV:=0.0;
	LP_SET.stC4Dosing[7].LV:=0.0;
	LP_SET.stC4Dosing[8].LV:=0.0;
	LP_SET.stC4Dosing[9].LV:=0.0;
	LP_SET.stC4Dosing[10].LV:=0.0;
	LP_SET.stC4Dosing[11].LV:=0.0;
	LP_SET.stC4Dosing[12].LV:=0.0;
	LP_SET.stC4Dosing[13].LV:=0.0;
	LP_SET.stC4Dosing[14].LV:=0.0;
	LP_SET.stC4Dosing[15].LV:=0.0;
	LP_SET.stC4Dosing[16].LV:=0.0;

	LP_SET.stC4Dosing[1].VAL:=0.0;
	LP_SET.stC4Dosing[2].VAL:=295;
	LP_SET.stC4Dosing[3].VAL:=595;
	LP_SET.stC4Dosing[4].VAL:=642;
	LP_SET.stC4Dosing[5].VAL:=645;
	LP_SET.stC4Dosing[6].VAL:=645;
	LP_SET.stC4Dosing[7].VAL:=645;
	LP_SET.stC4Dosing[8].VAL:=645;
	LP_SET.stC4Dosing[9].VAL:=645;
	LP_SET.stC4Dosing[10].VAL:=645;
	LP_SET.stC4Dosing[11].VAL:=645;
	LP_SET.stC4Dosing[12].VAL:=645;

(*Setting>> Main engine >> calibration >> dosing control*)
	(* Reducing Agent Set point % *)
	LP_SET.stB4Dosing[1].EN:=1;
	LP_SET.stB4Dosing[2].EN:=1;
	LP_SET.stB4Dosing[3].EN:=1;
	LP_SET.stB4Dosing[4].EN:=1;
	LP_SET.stB4Dosing[5].EN:=1;
	LP_SET.stB4Dosing[6].EN:=1;
	LP_SET.stB4Dosing[7].EN:=1;
	LP_SET.stB4Dosing[8].EN:=0;
	LP_SET.stB4Dosing[9].EN:=0;
	LP_SET.stB4Dosing[10].EN:=0;
	LP_SET.stB4Dosing[11].EN:=0;
	LP_SET.stB4Dosing[12].EN:=0;
	LP_SET.stB4Dosing[13].EN:=0;
	LP_SET.stB4Dosing[14].EN:=0;
	LP_SET.stB4Dosing[15].EN:=0;
	LP_SET.stB4Dosing[16].EN:=0;


	LP_SET.stB4Dosing[1].Name:='';
	LP_SET.stB4Dosing[2].Name:='';
	LP_SET.stB4Dosing[3].Name:='';
	LP_SET.stB4Dosing[4].Name:='';
	LP_SET.stB4Dosing[5].Name:='';
	LP_SET.stB4Dosing[6].Name:='';
	LP_SET.stB4Dosing[7].Name:='';
	LP_SET.stB4Dosing[8].Name:='';
	LP_SET.stB4Dosing[9].Name:='';
	LP_SET.stB4Dosing[10].Name:='';
	LP_SET.stB4Dosing[11].Name:='';
	LP_SET.stB4Dosing[12].Name:='';
	LP_SET.stB4Dosing[13].Name:='';
	LP_SET.stB4Dosing[14].Name:='';
	LP_SET.stB4Dosing[15].Name:='';
	LP_SET.stB4Dosing[16].Name:='';

	LP_SET.stB4Dosing[1].HV:=15000.0;
	LP_SET.stB4Dosing[2].HV:=15000.0;
	LP_SET.stB4Dosing[3].HV:=15000.0;
	LP_SET.stB4Dosing[4].HV:=15000.0;
	LP_SET.stB4Dosing[5].HV:=15000.0;
	LP_SET.stB4Dosing[6].HV:=15000.0;
	LP_SET.stB4Dosing[7].HV:=15000.0;
	LP_SET.stB4Dosing[8].HV:=15000.0;
	LP_SET.stB4Dosing[9].HV:=15000.0;
	LP_SET.stB4Dosing[10].HV:=15000.0;
	LP_SET.stB4Dosing[11].HV:=15000.0;
	LP_SET.stB4Dosing[12].HV:=15000.0;
	LP_SET.stB4Dosing[13].HV:=15000.0;
	LP_SET.stB4Dosing[14].HV:=15000.0;
	LP_SET.stB4Dosing[15].HV:=15000.0;
	LP_SET.stB4Dosing[16].HV:=15000.0;
	
	LP_SET.stB4Dosing[1].LV:=0.0;
	LP_SET.stB4Dosing[2].LV:=0.0;
	LP_SET.stB4Dosing[3].LV:=0.0;
	LP_SET.stB4Dosing[4].LV:=0.0;
	LP_SET.stB4Dosing[5].LV:=0.0;
	LP_SET.stB4Dosing[6].LV:=0.0;
	LP_SET.stB4Dosing[7].LV:=0.0;
	LP_SET.stB4Dosing[8].LV:=0.0;
	LP_SET.stB4Dosing[9].LV:=0.0;
	LP_SET.stB4Dosing[10].LV:=0.0;
	LP_SET.stB4Dosing[11].LV:=0.0;
	LP_SET.stB4Dosing[12].LV:=0.0;
	LP_SET.stB4Dosing[13].LV:=0.0;
	LP_SET.stB4Dosing[14].LV:=0.0;
	LP_SET.stB4Dosing[15].LV:=0.0;
	LP_SET.stB4Dosing[16].LV:=0.0;	 
	(*  Dosing Control VV Position *)

	LP_SET.stB4Dosing[1].VAL:=0.0;
	 LP_SET.stB4Dosing[2].VAL:=56.0;
	 LP_SET.stB4Dosing[3].VAL:=75.0;
	 LP_SET.stB4Dosing[4].VAL:=79.6;
	 LP_SET.stB4Dosing[5].VAL:=82.6;
	 LP_SET.stB4Dosing[6].VAL:=82.6;
	 LP_SET.stB4Dosing[7].VAL:=83.0;
	 LP_SET.stB4Dosing[8].VAL:=83.0;
	 LP_SET.stB4Dosing[9].VAL:=83.0;
	 LP_SET.stB4Dosing[10].VAL:=83.0;
	 LP_SET.stB4Dosing[11].VAL:=83.0;
	 LP_SET.stB4Dosing[12].VAL:=83.0;


	(* Engine Load %  0 - 120 % *)

	LP_SET.stA4Dosing[1].EN:=1;
	LP_SET.stA4Dosing[2].EN:=1;
	LP_SET.stA4Dosing[3].EN:=1;
	LP_SET.stA4Dosing[4].EN:=1;
	LP_SET.stA4Dosing[5].EN:=1;
	LP_SET.stA4Dosing[6].EN:=1;
	LP_SET.stA4Dosing[7].EN:=1;
	LP_SET.stA4Dosing[8].EN:=0;
	LP_SET.stA4Dosing[9].EN:=0;
	LP_SET.stA4Dosing[10].EN:=0;
	LP_SET.stA4Dosing[11].EN:=0;
	LP_SET.stA4Dosing[12].EN:=0;
	LP_SET.stA4Dosing[13].EN:=0;
	LP_SET.stA4Dosing[14].EN:=0;
	LP_SET.stA4Dosing[15].EN:=0;
	LP_SET.stA4Dosing[16].EN:=0;

	LP_SET.stA4Dosing[1].Name:='';
	LP_SET.stA4Dosing[2].Name:='';
	LP_SET.stA4Dosing[3].Name:='';
	LP_SET.stA4Dosing[4].Name:='';
	LP_SET.stA4Dosing[5].Name:='';
	LP_SET.stA4Dosing[6].Name:='';
	LP_SET.stA4Dosing[7].Name:='';
	LP_SET.stA4Dosing[8].Name:='';
	LP_SET.stA4Dosing[9].Name:='';
	LP_SET.stA4Dosing[10].Name:='';
	LP_SET.stA4Dosing[11].Name:='';
	LP_SET.stA4Dosing[12].Name:='';
	LP_SET.stA4Dosing[13].Name:='';
	LP_SET.stA4Dosing[14].Name:='';
	LP_SET.stA4Dosing[15].Name:='';
	LP_SET.stA4Dosing[16].Name:='';

	LP_SET.stA4Dosing[1].HV:=120.0;
	LP_SET.stA4Dosing[2].HV:=120.0;
	LP_SET.stA4Dosing[3].HV:=120.0;
	LP_SET.stA4Dosing[4].HV:=120.0;
	LP_SET.stA4Dosing[5].HV:=120.0;
	LP_SET.stA4Dosing[6].HV:=120.0;
	LP_SET.stA4Dosing[7].HV:=120.0;
	LP_SET.stA4Dosing[8].HV:=120.0;
	LP_SET.stA4Dosing[9].HV:=120.0;
	LP_SET.stA4Dosing[10].HV:=120.0;
	LP_SET.stA4Dosing[11].HV:=120.0;
	LP_SET.stA4Dosing[12].HV:=120.0;
	LP_SET.stA4Dosing[13].HV:=120.0;
	LP_SET.stA4Dosing[14].HV:=120.0;
	LP_SET.stA4Dosing[15].HV:=120.0;
	LP_SET.stA4Dosing[16].HV:=120.0;
	
	LP_SET.stA4Dosing[1].LV:=0.0;
	LP_SET.stA4Dosing[2].LV:=0.0;
	LP_SET.stA4Dosing[3].LV:=0.0;
	LP_SET.stA4Dosing[4].LV:=0.0;
	LP_SET.stA4Dosing[5].LV:=0.0;
	LP_SET.stA4Dosing[6].LV:=0.0;
	LP_SET.stA4Dosing[7].LV:=0.0;
	LP_SET.stA4Dosing[8].LV:=0.0;
	LP_SET.stA4Dosing[9].LV:=0.0;
	LP_SET.stA4Dosing[10].LV:=0.0;
	LP_SET.stA4Dosing[11].LV:=0.0;
	LP_SET.stA4Dosing[12].LV:=0.0;
	LP_SET.stA4Dosing[13].LV:=0.0;
	LP_SET.stA4Dosing[14].LV:=0.0;
	LP_SET.stA4Dosing[15].LV:=0.0;
	LP_SET.stA4Dosing[16].LV:=0.0;	 
	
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
(*	uiMassFlowLaw:UINT; *)
(*	stC4MassFlowrateArr:ARRAY [1..16] OF Set_Typ; *)
(*	stB4MassFlowrateArr:ARRAY [1..16] OF Set_Typ; *)

(*Setting>> Main engine >> calibration >> Burner flow*)
	LP_SET.uiMassFlowLaw:=6;
	(* Engineload % *)
	LP_SET.stC4MassFlowrateArr[1].EN:=1;
	LP_SET.stC4MassFlowrateArr[2].EN:=1;
	LP_SET.stC4MassFlowrateArr[3].EN:=1;
	LP_SET.stC4MassFlowrateArr[4].EN:=1;
	LP_SET.stC4MassFlowrateArr[5].EN:=1;
	LP_SET.stC4MassFlowrateArr[6].EN:=1;
	LP_SET.stC4MassFlowrateArr[7].EN:=0;
	LP_SET.stC4MassFlowrateArr[8].EN:=0;
	LP_SET.stC4MassFlowrateArr[9].EN:=0;
	LP_SET.stC4MassFlowrateArr[10].EN:=0;
	LP_SET.stC4MassFlowrateArr[11].EN:=0;
	LP_SET.stC4MassFlowrateArr[12].EN:=0;
	LP_SET.stC4MassFlowrateArr[13].EN:=0;
	LP_SET.stC4MassFlowrateArr[14].EN:=0;
	LP_SET.stC4MassFlowrateArr[15].EN:=0;
	LP_SET.stC4MassFlowrateArr[16].EN:=0;


	LP_SET.stC4MassFlowrateArr[1].Name:='';
	LP_SET.stC4MassFlowrateArr[2].Name:='';
	LP_SET.stC4MassFlowrateArr[3].Name:='';
	LP_SET.stC4MassFlowrateArr[4].Name:='';
	LP_SET.stC4MassFlowrateArr[5].Name:='';
	LP_SET.stC4MassFlowrateArr[6].Name:='';
	LP_SET.stC4MassFlowrateArr[7].Name:='';
	LP_SET.stC4MassFlowrateArr[8].Name:='';
	LP_SET.stC4MassFlowrateArr[9].Name:='';
	LP_SET.stC4MassFlowrateArr[10].Name:='';
	LP_SET.stC4MassFlowrateArr[11].Name:='';
	LP_SET.stC4MassFlowrateArr[12].Name:='';
	LP_SET.stC4MassFlowrateArr[13].Name:='';
	LP_SET.stC4MassFlowrateArr[14].Name:='';
	LP_SET.stC4MassFlowrateArr[15].Name:='';
	LP_SET.stC4MassFlowrateArr[16].Name:='';

	LP_SET.stC4MassFlowrateArr[1].HV:=120.0;
	LP_SET.stC4MassFlowrateArr[2].HV:=120.0;
	LP_SET.stC4MassFlowrateArr[3].HV:=120.0;
	LP_SET.stC4MassFlowrateArr[4].HV:=120.0;
	LP_SET.stC4MassFlowrateArr[5].HV:=120.0;
	LP_SET.stC4MassFlowrateArr[6].HV:=120.0;
	LP_SET.stC4MassFlowrateArr[7].HV:=120.0;
	LP_SET.stC4MassFlowrateArr[8].HV:=120.0;
	LP_SET.stC4MassFlowrateArr[9].HV:=120.0;
	LP_SET.stC4MassFlowrateArr[10].HV:=120.0;
	LP_SET.stC4MassFlowrateArr[11].HV:=120.0;
	LP_SET.stC4MassFlowrateArr[12].HV:=120.0;
	LP_SET.stC4MassFlowrateArr[13].HV:=120.0;
	LP_SET.stC4MassFlowrateArr[14].HV:=120.0;
	LP_SET.stC4MassFlowrateArr[15].HV:=120.0;
	LP_SET.stC4MassFlowrateArr[16].HV:=120.0;
	
	LP_SET.stC4MassFlowrateArr[1].LV:=0.0;
	LP_SET.stC4MassFlowrateArr[2].LV:=0.0;
	LP_SET.stC4MassFlowrateArr[3].LV:=0.0;
	LP_SET.stC4MassFlowrateArr[4].LV:=0.0;
	LP_SET.stC4MassFlowrateArr[5].LV:=0.0;
	LP_SET.stC4MassFlowrateArr[6].LV:=0.0;
	LP_SET.stC4MassFlowrateArr[7].LV:=0.0;
	LP_SET.stC4MassFlowrateArr[8].LV:=0.0;
	LP_SET.stC4MassFlowrateArr[9].LV:=0.0;
	LP_SET.stC4MassFlowrateArr[10].LV:=0.0;
	LP_SET.stC4MassFlowrateArr[11].LV:=0.0;
	LP_SET.stC4MassFlowrateArr[12].LV:=0.0;
	LP_SET.stC4MassFlowrateArr[13].LV:=0.0;
	LP_SET.stC4MassFlowrateArr[14].LV:=0.0;
	LP_SET.stC4MassFlowrateArr[15].LV:=0.0;
	LP_SET.stC4MassFlowrateArr[16].LV:=0.0;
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
	LP_SET.stB4MassFlowrateArr[1].EN:=1;
	LP_SET.stB4MassFlowrateArr[2].EN:=1;
	LP_SET.stB4MassFlowrateArr[3].EN:=1;
	LP_SET.stB4MassFlowrateArr[4].EN:=1;
	LP_SET.stB4MassFlowrateArr[5].EN:=1;
	LP_SET.stB4MassFlowrateArr[6].EN:=1;
	LP_SET.stB4MassFlowrateArr[7].EN:=0;
	LP_SET.stB4MassFlowrateArr[8].EN:=0;
	LP_SET.stB4MassFlowrateArr[9].EN:=0;
	LP_SET.stB4MassFlowrateArr[10].EN:=0;
	LP_SET.stB4MassFlowrateArr[11].EN:=0;
	LP_SET.stB4MassFlowrateArr[12].EN:=0;
	LP_SET.stB4MassFlowrateArr[13].EN:=0;
	LP_SET.stB4MassFlowrateArr[14].EN:=0;
	LP_SET.stB4MassFlowrateArr[15].EN:=0;
	LP_SET.stB4MassFlowrateArr[16].EN:=0;

	LP_SET.stB4MassFlowrateArr[1].Name:='';
	LP_SET.stB4MassFlowrateArr[2].Name:='';
	LP_SET.stB4MassFlowrateArr[3].Name:='';
	LP_SET.stB4MassFlowrateArr[4].Name:='';
	LP_SET.stB4MassFlowrateArr[5].Name:='';
	LP_SET.stB4MassFlowrateArr[6].Name:='';
	LP_SET.stB4MassFlowrateArr[7].Name:='';
	LP_SET.stB4MassFlowrateArr[8].Name:='';
	LP_SET.stB4MassFlowrateArr[9].Name:='';
	LP_SET.stB4MassFlowrateArr[10].Name:='';
	LP_SET.stB4MassFlowrateArr[11].Name:='';
	LP_SET.stB4MassFlowrateArr[12].Name:='';
	LP_SET.stB4MassFlowrateArr[13].Name:='';
	LP_SET.stB4MassFlowrateArr[14].Name:='';
	LP_SET.stB4MassFlowrateArr[15].Name:='';
	LP_SET.stB4MassFlowrateArr[16].Name:='';

	LP_SET.stB4MassFlowrateArr[1].HV:=15000.0;
	LP_SET.stB4MassFlowrateArr[2].HV:=15000.0;
	LP_SET.stB4MassFlowrateArr[3].HV:=15000.0;
	LP_SET.stB4MassFlowrateArr[4].HV:=15000.0;
	LP_SET.stB4MassFlowrateArr[5].HV:=15000.0;
	LP_SET.stB4MassFlowrateArr[6].HV:=15000.0;
	LP_SET.stB4MassFlowrateArr[7].HV:=15000.0;
	LP_SET.stB4MassFlowrateArr[8].HV:=15000.0;
	LP_SET.stB4MassFlowrateArr[9].HV:=15000.0;
	LP_SET.stB4MassFlowrateArr[10].HV:=15000.0;
	LP_SET.stB4MassFlowrateArr[11].HV:=15000.0;
	LP_SET.stB4MassFlowrateArr[12].HV:=15000.0;
	LP_SET.stB4MassFlowrateArr[13].HV:=15000.0;
	LP_SET.stB4MassFlowrateArr[14].HV:=15000.0;
	LP_SET.stB4MassFlowrateArr[15].HV:=15000.0;
	LP_SET.stB4MassFlowrateArr[16].HV:=15000.0;
	
	LP_SET.stB4MassFlowrateArr[1].LV:=0.0;
	LP_SET.stB4MassFlowrateArr[2].LV:=0.0;
	LP_SET.stB4MassFlowrateArr[3].LV:=0.0;
	LP_SET.stB4MassFlowrateArr[4].LV:=0.0;
	LP_SET.stB4MassFlowrateArr[5].LV:=0.0;
	LP_SET.stB4MassFlowrateArr[6].LV:=0.0;
	LP_SET.stB4MassFlowrateArr[7].LV:=0.0;
	LP_SET.stB4MassFlowrateArr[8].LV:=0.0;
	LP_SET.stB4MassFlowrateArr[9].LV:=0.0;
	LP_SET.stB4MassFlowrateArr[10].LV:=0.0;
	LP_SET.stB4MassFlowrateArr[11].LV:=0.0;
	LP_SET.stB4MassFlowrateArr[12].LV:=0.0;
	LP_SET.stB4MassFlowrateArr[13].LV:=0.0;
	LP_SET.stB4MassFlowrateArr[14].LV:=0.0;
	LP_SET.stB4MassFlowrateArr[15].LV:=0.0;
	LP_SET.stB4MassFlowrateArr[16].LV:=0.0;	 

(* MassFlowrate Target value *)
	LP_SET.stB4MassFlowrateArr[1].VAL:=0.0;
	LP_SET.stB4MassFlowrateArr[2].VAL:=4261.0;
	LP_SET.stB4MassFlowrateArr[3].VAL:=8164.0;
	LP_SET.stB4MassFlowrateArr[4].VAL:=10829.0;
	LP_SET.stB4MassFlowrateArr[5].VAL:=13242.0;
	LP_SET.stB4MassFlowrateArr[6].VAL:=13242.0;
	LP_SET.stB4MassFlowrateArr[7].VAL:=13242.0;
	LP_SET.stB4MassFlowrateArr[8].VAL:=13242.0;
	LP_SET.stB4MassFlowrateArr[9].VAL:=13242.0;
	LP_SET.stB4MassFlowrateArr[10].VAL:=13242.0;
	LP_SET.stB4MassFlowrateArr[11].VAL:=13242.0;
	LP_SET.stB4MassFlowrateArr[12].VAL:=13242.0;

(*	  flowrate Target setting parameter *)
(*	flowrateParamArr:ARRAY [1..16] OF Set_Typ; *)

	LP_SET.flowrateParamArr[1].Name:='Regeneration target flow(kg/h)';
	LP_SET.flowrateParamArr[2].Name:='Standby Heat target flow(kg/h)';
	LP_SET.flowrateParamArr[3].Name:='Burner Min. flow(kg/h)';
	LP_SET.flowrateParamArr[4].Name:='';
	LP_SET.flowrateParamArr[5].Name:='';
	LP_SET.flowrateParamArr[6].Name:='';
	LP_SET.flowrateParamArr[7].Name:='';
	LP_SET.flowrateParamArr[8].Name:='';
	LP_SET.flowrateParamArr[9].Name:='';
	LP_SET.flowrateParamArr[10].Name:='';
	LP_SET.flowrateParamArr[11].Name:='';
	LP_SET.flowrateParamArr[12].Name:='';
	LP_SET.flowrateParamArr[13].Name:='';
	LP_SET.flowrateParamArr[14].Name:='';
	LP_SET.flowrateParamArr[15].Name:='';
	LP_SET.flowrateParamArr[16].Name:='';


	LP_SET.flowrateParamArr[1].VAL:=18217;
	LP_SET.flowrateParamArr[2].VAL:=18217;
	LP_SET.flowrateParamArr[3].VAL:=5000;

	LP_SET.flowrateParamArr[1].EN:=1;
	LP_SET.flowrateParamArr[2].EN:=1;
	LP_SET.flowrateParamArr[3].EN:=1;
	LP_SET.flowrateParamArr[4].EN:=0;
	LP_SET.flowrateParamArr[5].EN:=0;
	LP_SET.flowrateParamArr[6].EN:=0;
	LP_SET.flowrateParamArr[7].EN:=0;
	LP_SET.flowrateParamArr[8].EN:=0;
	LP_SET.flowrateParamArr[9].EN:=0;
	LP_SET.flowrateParamArr[10].EN:=0;
	LP_SET.flowrateParamArr[11].EN:=0;
	LP_SET.flowrateParamArr[12].EN:=0;
	LP_SET.flowrateParamArr[13].EN:=0;
	LP_SET.flowrateParamArr[14].EN:=0;
	LP_SET.flowrateParamArr[15].EN:=0;
	LP_SET.flowrateParamArr[16].EN:=0;

	LP_SET.flowrateParamArr[1].HV:=15000.0;
	LP_SET.flowrateParamArr[2].HV:=15000.0;
	LP_SET.flowrateParamArr[3].HV:=15000.0;
	LP_SET.flowrateParamArr[4].HV:=15000.0;
	LP_SET.flowrateParamArr[5].HV:=15000.0;
	LP_SET.flowrateParamArr[6].HV:=15000.0;
	LP_SET.flowrateParamArr[7].HV:=15000.0;
	LP_SET.flowrateParamArr[8].HV:=15000.0;
	LP_SET.flowrateParamArr[9].HV:=15000.0;
	LP_SET.flowrateParamArr[10].HV:=15000.0;
	LP_SET.flowrateParamArr[11].HV:=15000.0;
	LP_SET.flowrateParamArr[12].HV:=15000.0;
	LP_SET.flowrateParamArr[13].HV:=15000.0;
	LP_SET.flowrateParamArr[14].HV:=15000.0;
	LP_SET.flowrateParamArr[15].HV:=15000.0;
	LP_SET.flowrateParamArr[16].HV:=15000.0;
	
	LP_SET.flowrateParamArr[1].LV:=0.0;
	LP_SET.flowrateParamArr[2].LV:=0.0;
	LP_SET.flowrateParamArr[3].LV:=0.0;
	LP_SET.flowrateParamArr[4].LV:=0.0;
	LP_SET.flowrateParamArr[5].LV:=0.0;
	LP_SET.flowrateParamArr[6].LV:=0.0;
	LP_SET.flowrateParamArr[7].LV:=0.0;
	LP_SET.flowrateParamArr[8].LV:=0.0;
	LP_SET.flowrateParamArr[9].LV:=0.0;
	LP_SET.flowrateParamArr[10].LV:=0.0;
	LP_SET.flowrateParamArr[11].LV:=0.0;
	LP_SET.flowrateParamArr[12].LV:=0.0;
	LP_SET.flowrateParamArr[13].LV:=0.0;
	LP_SET.flowrateParamArr[14].LV:=0.0;
	LP_SET.flowrateParamArr[15].LV:=0.0;
	LP_SET.flowrateParamArr[16].LV:=0.0;



(*	 *)
(*	  PID gain parameters*)
(*	EGB_BV_PID_GainArr:ARRAY [1..16] OF Set_Typ; *)

(* Mass Flowrate Target Kg/h *)
	LP_SET.EGB_BV_PID_GainArr[1].Name:='P Gain';
	LP_SET.EGB_BV_PID_GainArr[2].Name:='I Gain';
	LP_SET.EGB_BV_PID_GainArr[3].Name:='D Gain';
	LP_SET.EGB_BV_PID_GainArr[4].Name:='Setting Error(output is holding)';
	LP_SET.EGB_BV_PID_GainArr[5].Name:='Update rate at error > Min. window ';
	LP_SET.EGB_BV_PID_GainArr[6].Name:='Update rate at error < Min. window';
	LP_SET.EGB_BV_PID_GainArr[7].Name:='Max. Output';
	LP_SET.EGB_BV_PID_GainArr[8].Name:='Min. Output';
	LP_SET.EGB_BV_PID_GainArr[9].Name:='Error window Max(0=Not used)';
	LP_SET.EGB_BV_PID_GainArr[10].Name:='Error Min. window';
	LP_SET.EGB_BV_PID_GainArr[11].Name:='';
	LP_SET.EGB_BV_PID_GainArr[12].Name:='';
	LP_SET.EGB_BV_PID_GainArr[13].Name:='';
	LP_SET.EGB_BV_PID_GainArr[14].Name:='';
	LP_SET.EGB_BV_PID_GainArr[15].Name:='';
	LP_SET.EGB_BV_PID_GainArr[16].Name:='';

	LP_SET.EGB_BV_PID_GainArr[1].VAL:=0.3;
	LP_SET.EGB_BV_PID_GainArr[2].VAL:=0.0020;
	LP_SET.EGB_BV_PID_GainArr[3].VAL:=0.0;
	LP_SET.EGB_BV_PID_GainArr[4].VAL:=200.0;
	LP_SET.EGB_BV_PID_GainArr[5].VAL:=0.5;
	LP_SET.EGB_BV_PID_GainArr[6].VAL:=0.1;
	LP_SET.EGB_BV_PID_GainArr[7].VAL:=100.0;
	LP_SET.EGB_BV_PID_GainArr[8].VAL:=0.0;
	LP_SET.EGB_BV_PID_GainArr[9].VAL:=1500.0;
	LP_SET.EGB_BV_PID_GainArr[10].VAL:=100.0;
	LP_SET.EGB_BV_PID_GainArr[11].VAL:=0;
	LP_SET.EGB_BV_PID_GainArr[12].VAL:=0;
	LP_SET.EGB_BV_PID_GainArr[13].VAL:=0;
	LP_SET.EGB_BV_PID_GainArr[14].VAL:=0;
	LP_SET.EGB_BV_PID_GainArr[15].VAL:=0;
	LP_SET.EGB_BV_PID_GainArr[16].VAL:=0;
	
	LP_SET.EGB_BV_PID_GainArr[1].EN:=1;
	LP_SET.EGB_BV_PID_GainArr[2].EN:=1;
	LP_SET.EGB_BV_PID_GainArr[3].EN:=1;
	LP_SET.EGB_BV_PID_GainArr[4].EN:=1;
	LP_SET.EGB_BV_PID_GainArr[5].EN:=1;
	LP_SET.EGB_BV_PID_GainArr[6].EN:=1;
	LP_SET.EGB_BV_PID_GainArr[7].EN:=1;
	LP_SET.EGB_BV_PID_GainArr[8].EN:=1;
	LP_SET.EGB_BV_PID_GainArr[9].EN:=1;
	LP_SET.EGB_BV_PID_GainArr[10].EN:=1;
	LP_SET.EGB_BV_PID_GainArr[11].EN:=0;
	LP_SET.EGB_BV_PID_GainArr[12].EN:=0;
	LP_SET.EGB_BV_PID_GainArr[13].EN:=0;
	LP_SET.EGB_BV_PID_GainArr[14].EN:=0;
	LP_SET.EGB_BV_PID_GainArr[15].EN:=0;
	LP_SET.EGB_BV_PID_GainArr[16].EN:=0;

	LP_SET.EGB_BV_PID_GainArr[1].HV:=150.0;
	LP_SET.EGB_BV_PID_GainArr[2].HV:=150.0;
	LP_SET.EGB_BV_PID_GainArr[3].HV:=150.0;
	LP_SET.EGB_BV_PID_GainArr[4].HV:=1000.0;
	LP_SET.EGB_BV_PID_GainArr[5].HV:=10.0;
	LP_SET.EGB_BV_PID_GainArr[6].HV:=10.0;
	LP_SET.EGB_BV_PID_GainArr[7].HV:=150.0;
	LP_SET.EGB_BV_PID_GainArr[8].HV:=100.0;
	LP_SET.EGB_BV_PID_GainArr[9].HV:=1000.0;
	LP_SET.EGB_BV_PID_GainArr[10].HV:=100.0;
	LP_SET.EGB_BV_PID_GainArr[11].HV:=15000.0;
	LP_SET.EGB_BV_PID_GainArr[12].HV:=15000.0;
	LP_SET.EGB_BV_PID_GainArr[13].HV:=15000.0;
	LP_SET.EGB_BV_PID_GainArr[14].HV:=15000.0;
	LP_SET.EGB_BV_PID_GainArr[15].HV:=15000.0;
	LP_SET.EGB_BV_PID_GainArr[16].HV:=15000.0;
	
	LP_SET.EGB_BV_PID_GainArr[1].LV:=0.0;
	LP_SET.EGB_BV_PID_GainArr[2].LV:=0.0;
	LP_SET.EGB_BV_PID_GainArr[3].LV:=0.0;
	LP_SET.EGB_BV_PID_GainArr[4].LV:=0.0;
	LP_SET.EGB_BV_PID_GainArr[5].LV:=0.0;
	LP_SET.EGB_BV_PID_GainArr[6].LV:=0.0;
	LP_SET.EGB_BV_PID_GainArr[7].LV:=0.0;
	LP_SET.EGB_BV_PID_GainArr[8].LV:=0.0;
	LP_SET.EGB_BV_PID_GainArr[9].LV:=0.0;
	LP_SET.EGB_BV_PID_GainArr[10].LV:=0.0;
	LP_SET.EGB_BV_PID_GainArr[11].LV:=0.0;
	LP_SET.EGB_BV_PID_GainArr[12].LV:=0.0;
	LP_SET.EGB_BV_PID_GainArr[13].LV:=0.0;
	LP_SET.EGB_BV_PID_GainArr[14].LV:=0.0;
	LP_SET.EGB_BV_PID_GainArr[15].LV:=0.0;
	LP_SET.EGB_BV_PID_GainArr[16].LV:=0.0;	 


(*	Dosing_PID_GainArr:ARRAY [1..16] OF Set_Typ; *)

	LP_SET.Dosing_PID_GainArr[1].Name:='P Gain';
	LP_SET.Dosing_PID_GainArr[2].Name:='I Gain';
	LP_SET.Dosing_PID_GainArr[3].Name:='D Gain';
	LP_SET.Dosing_PID_GainArr[4].Name:='Setting Error(output is holding)';
	LP_SET.Dosing_PID_GainArr[5].Name:='Update rate at error > Min. window ';
	LP_SET.Dosing_PID_GainArr[6].Name:='Update rate at error < Min. window';
	LP_SET.Dosing_PID_GainArr[7].Name:='Max. Output';
	LP_SET.Dosing_PID_GainArr[8].Name:='Min. Output';
	LP_SET.Dosing_PID_GainArr[9].Name:='Error window Max(0=Not used)';
	LP_SET.Dosing_PID_GainArr[10].Name:='Error Min. window';
	LP_SET.Dosing_PID_GainArr[11].Name:='';
	LP_SET.Dosing_PID_GainArr[12].Name:='';
	LP_SET.Dosing_PID_GainArr[13].Name:='';
	LP_SET.Dosing_PID_GainArr[14].Name:='';
	LP_SET.Dosing_PID_GainArr[15].Name:='';
	LP_SET.Dosing_PID_GainArr[16].Name:='';
	
	LP_SET.Dosing_PID_GainArr[1].VAL:=0.1;
	LP_SET.Dosing_PID_GainArr[2].VAL:=0.01;
	LP_SET.Dosing_PID_GainArr[3].VAL:=0;
	LP_SET.Dosing_PID_GainArr[4].VAL:=3.0;
	LP_SET.Dosing_PID_GainArr[5].VAL:=0.3;
	LP_SET.Dosing_PID_GainArr[6].VAL:=0.01;
	LP_SET.Dosing_PID_GainArr[7].VAL:=80.0;
	LP_SET.Dosing_PID_GainArr[8].VAL:=2.0;
	LP_SET.Dosing_PID_GainArr[9].VAL:=10.0;
	LP_SET.Dosing_PID_GainArr[10].VAL:=5.0;
	LP_SET.Dosing_PID_GainArr[11].VAL:=0;
	LP_SET.Dosing_PID_GainArr[12].VAL:=0;
	LP_SET.Dosing_PID_GainArr[13].VAL:=0;
	LP_SET.Dosing_PID_GainArr[14].VAL:=0;
	LP_SET.Dosing_PID_GainArr[15].VAL:=0;
	LP_SET.Dosing_PID_GainArr[16].VAL:=0;
	
	LP_SET.Dosing_PID_GainArr[1].EN:=1;
	LP_SET.Dosing_PID_GainArr[2].EN:=1;
	LP_SET.Dosing_PID_GainArr[3].EN:=1;
	LP_SET.Dosing_PID_GainArr[4].EN:=1;
	LP_SET.Dosing_PID_GainArr[5].EN:=1;
	LP_SET.Dosing_PID_GainArr[6].EN:=1;
	LP_SET.Dosing_PID_GainArr[7].EN:=1;
	LP_SET.Dosing_PID_GainArr[8].EN:=1;
	LP_SET.Dosing_PID_GainArr[9].EN:=1;
	LP_SET.Dosing_PID_GainArr[10].EN:=1;
	LP_SET.Dosing_PID_GainArr[11].EN:=0;
	LP_SET.Dosing_PID_GainArr[12].EN:=0;
	LP_SET.Dosing_PID_GainArr[13].EN:=0;
	LP_SET.Dosing_PID_GainArr[14].EN:=0;
	LP_SET.Dosing_PID_GainArr[15].EN:=0;
	LP_SET.Dosing_PID_GainArr[16].EN:=0;
	
	LP_SET.Dosing_PID_GainArr[1].HV:=150.0;
	LP_SET.Dosing_PID_GainArr[2].HV:=150.0;
	LP_SET.Dosing_PID_GainArr[3].HV:=150.0;
	LP_SET.Dosing_PID_GainArr[4].HV:=1000.0;
	LP_SET.Dosing_PID_GainArr[5].HV:=10.0;
	LP_SET.Dosing_PID_GainArr[6].HV:=10.0;
	LP_SET.Dosing_PID_GainArr[7].HV:=150.0;
	LP_SET.Dosing_PID_GainArr[8].HV:=100.0;
	LP_SET.Dosing_PID_GainArr[9].HV:=1000.0;
	LP_SET.Dosing_PID_GainArr[10].HV:=100.0;
	LP_SET.Dosing_PID_GainArr[11].HV:=15000.0;
	LP_SET.Dosing_PID_GainArr[12].HV:=15000.0;
	LP_SET.Dosing_PID_GainArr[13].HV:=15000.0;
	LP_SET.Dosing_PID_GainArr[14].HV:=15000.0;
	LP_SET.Dosing_PID_GainArr[15].HV:=15000.0;
	LP_SET.Dosing_PID_GainArr[16].HV:=15000.0;
	
	LP_SET.Dosing_PID_GainArr[1].LV:=0.0;
	LP_SET.Dosing_PID_GainArr[2].LV:=0.0;
	LP_SET.Dosing_PID_GainArr[3].LV:=0.0;
	LP_SET.Dosing_PID_GainArr[4].LV:=0.0;
	LP_SET.Dosing_PID_GainArr[5].LV:=0.0;
	LP_SET.Dosing_PID_GainArr[6].LV:=0.0;
	LP_SET.Dosing_PID_GainArr[7].LV:=0.0;
	LP_SET.Dosing_PID_GainArr[8].LV:=0.0;
	LP_SET.Dosing_PID_GainArr[9].LV:=0.0;
	LP_SET.Dosing_PID_GainArr[10].LV:=0.0;
	LP_SET.Dosing_PID_GainArr[11].LV:=0.0;
	LP_SET.Dosing_PID_GainArr[12].LV:=0.0;
	LP_SET.Dosing_PID_GainArr[13].LV:=0.0;
	LP_SET.Dosing_PID_GainArr[14].LV:=0.0;
	LP_SET.Dosing_PID_GainArr[15].LV:=0.0;
	LP_SET.Dosing_PID_GainArr[16].LV:=0.0;

(*	BSV_PID_GainArr:ARRAY [1..16] OF Set_Typ; *)

	LP_SET.BSV_PID_GainArr[1].Name:='P Gain';
	LP_SET.BSV_PID_GainArr[2].Name:='I Gain';
	LP_SET.BSV_PID_GainArr[3].Name:='D Gain';
	LP_SET.BSV_PID_GainArr[4].Name:='Setting Error(output is holding)';
	LP_SET.BSV_PID_GainArr[5].Name:='Update rate at error > Min. window ';
	LP_SET.BSV_PID_GainArr[6].Name:='Update rate at error < Min. window';
	LP_SET.BSV_PID_GainArr[7].Name:='Max. Output';
	LP_SET.BSV_PID_GainArr[8].Name:='Min. Output';
	LP_SET.BSV_PID_GainArr[9].Name:='Error window Max(0=Not used)';
	LP_SET.BSV_PID_GainArr[10].Name:='Error Min. window';
	LP_SET.BSV_PID_GainArr[11].Name:='';
	LP_SET.BSV_PID_GainArr[12].Name:='';
	LP_SET.BSV_PID_GainArr[13].Name:='';
	LP_SET.BSV_PID_GainArr[14].Name:='';
	LP_SET.BSV_PID_GainArr[15].Name:='';
	LP_SET.BSV_PID_GainArr[16].Name:='';
	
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
 
	LP_SET.BSV_PID_GainArr[1].EN:=1;
	LP_SET.BSV_PID_GainArr[2].EN:=1;
	LP_SET.BSV_PID_GainArr[3].EN:=1;
	LP_SET.BSV_PID_GainArr[4].EN:=1;
	LP_SET.BSV_PID_GainArr[5].EN:=1;
	LP_SET.BSV_PID_GainArr[6].EN:=1;
	LP_SET.BSV_PID_GainArr[7].EN:=1;
	LP_SET.BSV_PID_GainArr[8].EN:=1;
	LP_SET.BSV_PID_GainArr[9].EN:=1;
	LP_SET.BSV_PID_GainArr[10].EN:=1;
	LP_SET.BSV_PID_GainArr[11].EN:=0;
	LP_SET.BSV_PID_GainArr[12].EN:=0;
	LP_SET.BSV_PID_GainArr[13].EN:=0;
	LP_SET.BSV_PID_GainArr[14].EN:=0;
	LP_SET.BSV_PID_GainArr[15].EN:=0;
	LP_SET.BSV_PID_GainArr[16].EN:=0;
	
	LP_SET.BSV_PID_GainArr[1].HV:=150.0;
	LP_SET.BSV_PID_GainArr[2].HV:=150.0;
	LP_SET.BSV_PID_GainArr[3].HV:=150.0;
	LP_SET.BSV_PID_GainArr[4].HV:=1000.0;
	LP_SET.BSV_PID_GainArr[5].HV:=10.0;
	LP_SET.BSV_PID_GainArr[6].HV:=10.0;
	LP_SET.BSV_PID_GainArr[7].HV:=150.0;
	LP_SET.BSV_PID_GainArr[8].HV:=100.0;
	LP_SET.BSV_PID_GainArr[9].HV:=1000.0;
	LP_SET.BSV_PID_GainArr[10].HV:=100.0;
	LP_SET.BSV_PID_GainArr[11].HV:=15000.0;
	LP_SET.BSV_PID_GainArr[12].HV:=15000.0;
	LP_SET.BSV_PID_GainArr[13].HV:=15000.0;
	LP_SET.BSV_PID_GainArr[14].HV:=15000.0;
	LP_SET.BSV_PID_GainArr[15].HV:=15000.0;
	LP_SET.BSV_PID_GainArr[16].HV:=15000.0;
	
	LP_SET.BSV_PID_GainArr[1].LV:=0.0;
	LP_SET.BSV_PID_GainArr[2].LV:=0.0;
	LP_SET.BSV_PID_GainArr[3].LV:=0.0;
	LP_SET.BSV_PID_GainArr[4].LV:=0.0;
	LP_SET.BSV_PID_GainArr[5].LV:=0.0;
	LP_SET.BSV_PID_GainArr[6].LV:=0.0;
	LP_SET.BSV_PID_GainArr[7].LV:=0.0;
	LP_SET.BSV_PID_GainArr[8].LV:=0.0;
	LP_SET.BSV_PID_GainArr[9].LV:=0.0;
	LP_SET.BSV_PID_GainArr[10].LV:=0.0;
	LP_SET.BSV_PID_GainArr[11].LV:=0.0;
	LP_SET.BSV_PID_GainArr[12].LV:=0.0;
	LP_SET.BSV_PID_GainArr[13].LV:=0.0;
	LP_SET.BSV_PID_GainArr[14].LV:=0.0;
	LP_SET.BSV_PID_GainArr[15].LV:=0.0;
	LP_SET.BSV_PID_GainArr[16].LV:=0.0;	 
(*	Blower_PDT_PID_GainArr:ARRAY [1..16] OF Set_Typ; *)

	LP_SET.Blower_PDT_PID_GainArr[1].Name:='P Gain';
	LP_SET.Blower_PDT_PID_GainArr[2].Name:='I Gain';
	LP_SET.Blower_PDT_PID_GainArr[3].Name:='D Gain';
	LP_SET.Blower_PDT_PID_GainArr[4].Name:='Setting Error(output is holding)';
	LP_SET.Blower_PDT_PID_GainArr[5].Name:='Update rate at error > Min. window ';
	LP_SET.Blower_PDT_PID_GainArr[6].Name:='Update rate at error < Min. window';
	LP_SET.Blower_PDT_PID_GainArr[7].Name:='Max. Output';
	LP_SET.Blower_PDT_PID_GainArr[8].Name:='Min. Output';
	LP_SET.Blower_PDT_PID_GainArr[9].Name:='Error window Max(0=Not used)';
	LP_SET.Blower_PDT_PID_GainArr[10].Name:='Error Min. window';
	LP_SET.Blower_PDT_PID_GainArr[11].Name:='';
	LP_SET.Blower_PDT_PID_GainArr[12].Name:='';
	LP_SET.Blower_PDT_PID_GainArr[13].Name:='';
	LP_SET.Blower_PDT_PID_GainArr[14].Name:='';
	LP_SET.Blower_PDT_PID_GainArr[15].Name:='';
	LP_SET.Blower_PDT_PID_GainArr[16].Name:='';
	
	LP_SET.Blower_PDT_PID_GainArr[1].VAL:=0.01;
	LP_SET.Blower_PDT_PID_GainArr[2].VAL:=0.001;
	LP_SET.Blower_PDT_PID_GainArr[3].VAL:=0.0;
	LP_SET.Blower_PDT_PID_GainArr[4].VAL:=200.0;
	LP_SET.Blower_PDT_PID_GainArr[5].VAL:=0.005;
	LP_SET.Blower_PDT_PID_GainArr[6].VAL:=0.001;
	LP_SET.Blower_PDT_PID_GainArr[7].VAL:=58.0;
	LP_SET.Blower_PDT_PID_GainArr[8].VAL:=0;
	LP_SET.Blower_PDT_PID_GainArr[9].VAL:=1500;
	LP_SET.Blower_PDT_PID_GainArr[10].VAL:=500;
(*	LP_SET.Blower_PDT_PID_GainArr[11].Val:=0; *)
(*	LP_SET.Blower_PDT_PID_GainArr[12].Val:=0; *)
(*	LP_SET.Blower_PDT_PID_GainArr[13].Val:=0; *)
(*	LP_SET.Blower_PDT_PID_GainArr[14].Val:=0; *)
(*	LP_SET.Blower_PDT_PID_GainArr[15].Val:=0; *)
(*	LP_SET.Blower_PDT_PID_GainArr[16].Val:=0; *)
	
	
	LP_SET.Blower_PDT_PID_GainArr[1].EN:=1;
	LP_SET.Blower_PDT_PID_GainArr[2].EN:=1;
	LP_SET.Blower_PDT_PID_GainArr[3].EN:=1;
	LP_SET.Blower_PDT_PID_GainArr[4].EN:=1;
	LP_SET.Blower_PDT_PID_GainArr[5].EN:=1;
	LP_SET.Blower_PDT_PID_GainArr[6].EN:=1;
	LP_SET.Blower_PDT_PID_GainArr[7].EN:=1;
	LP_SET.Blower_PDT_PID_GainArr[8].EN:=1;
	LP_SET.Blower_PDT_PID_GainArr[9].EN:=1;
	LP_SET.Blower_PDT_PID_GainArr[10].EN:=1;
	LP_SET.Blower_PDT_PID_GainArr[11].EN:=0;
	LP_SET.Blower_PDT_PID_GainArr[12].EN:=0;
	LP_SET.Blower_PDT_PID_GainArr[13].EN:=0;
	LP_SET.Blower_PDT_PID_GainArr[14].EN:=0;
	LP_SET.Blower_PDT_PID_GainArr[15].EN:=0;
	LP_SET.Blower_PDT_PID_GainArr[16].EN:=0;
	
	LP_SET.Blower_PDT_PID_GainArr[1].HV:=150.0;
	LP_SET.Blower_PDT_PID_GainArr[2].HV:=150.0;
	LP_SET.Blower_PDT_PID_GainArr[3].HV:=150.0;
	LP_SET.Blower_PDT_PID_GainArr[4].HV:=1000.0;
	LP_SET.Blower_PDT_PID_GainArr[5].HV:=10.0;
	LP_SET.Blower_PDT_PID_GainArr[6].HV:=10.0;
	LP_SET.Blower_PDT_PID_GainArr[7].HV:=150.0;
	LP_SET.Blower_PDT_PID_GainArr[8].HV:=100.0;
	LP_SET.Blower_PDT_PID_GainArr[9].HV:=1000.0;
	LP_SET.Blower_PDT_PID_GainArr[10].HV:=100.0;
	LP_SET.Blower_PDT_PID_GainArr[11].HV:=15000.0;
	LP_SET.Blower_PDT_PID_GainArr[12].HV:=15000.0;
	LP_SET.Blower_PDT_PID_GainArr[13].HV:=15000.0;
	LP_SET.Blower_PDT_PID_GainArr[14].HV:=15000.0;
	LP_SET.Blower_PDT_PID_GainArr[15].HV:=15000.0;
	LP_SET.Blower_PDT_PID_GainArr[16].HV:=15000.0;
	
	LP_SET.Blower_PDT_PID_GainArr[1].LV:=0.0;
	LP_SET.Blower_PDT_PID_GainArr[2].LV:=0.0;
	LP_SET.Blower_PDT_PID_GainArr[3].LV:=0.0;
	LP_SET.Blower_PDT_PID_GainArr[4].LV:=0.0;
	LP_SET.Blower_PDT_PID_GainArr[5].LV:=0.0;
	LP_SET.Blower_PDT_PID_GainArr[6].LV:=0.0;
	LP_SET.Blower_PDT_PID_GainArr[7].LV:=0.0;
	LP_SET.Blower_PDT_PID_GainArr[8].LV:=0.0;
	LP_SET.Blower_PDT_PID_GainArr[9].LV:=0.0;
	LP_SET.Blower_PDT_PID_GainArr[10].LV:=0.0;
	LP_SET.Blower_PDT_PID_GainArr[11].LV:=0.0;
	LP_SET.Blower_PDT_PID_GainArr[12].LV:=0.0;
	LP_SET.Blower_PDT_PID_GainArr[13].LV:=0.0;
	LP_SET.Blower_PDT_PID_GainArr[14].LV:=0.0;
	LP_SET.Blower_PDT_PID_GainArr[15].LV:=0.0;
	LP_SET.Blower_PDT_PID_GainArr[16].LV:=0.0;	 
(*	Blower_Flow_PID_GainArr:ARRAY [1..16] OF Set_Typ; *)
	LP_SET.Blower_Flow_PID_GainArr[1].Name:='P Gain';
	LP_SET.Blower_Flow_PID_GainArr[2].Name:='I Gain';
	LP_SET.Blower_Flow_PID_GainArr[3].Name:='D Gain';
	LP_SET.Blower_Flow_PID_GainArr[4].Name:='Setting Error(output is holding)';
	LP_SET.Blower_Flow_PID_GainArr[5].Name:='Update rate at error > Min. window ';
	LP_SET.Blower_Flow_PID_GainArr[6].Name:='Update rate at error < Min. window';
	LP_SET.Blower_Flow_PID_GainArr[7].Name:='Max. Output';
	LP_SET.Blower_Flow_PID_GainArr[8].Name:='Min. Output';
	LP_SET.Blower_Flow_PID_GainArr[9].Name:='Error window Max(0=Not used)';
	LP_SET.Blower_Flow_PID_GainArr[10].Name:='Error Min. window';
	LP_SET.Blower_Flow_PID_GainArr[11].Name:='';
	LP_SET.Blower_Flow_PID_GainArr[12].Name:='';
	LP_SET.Blower_Flow_PID_GainArr[13].Name:='';
	LP_SET.Blower_Flow_PID_GainArr[14].Name:='';
	LP_SET.Blower_Flow_PID_GainArr[15].Name:='';
	LP_SET.Blower_Flow_PID_GainArr[16].Name:='';
	
	LP_SET.Blower_Flow_PID_GainArr[1].VAL:=0.3;
	LP_SET.Blower_Flow_PID_GainArr[2].VAL:=0.0015;
	LP_SET.Blower_Flow_PID_GainArr[3].VAL:=0.0;
	LP_SET.Blower_Flow_PID_GainArr[4].VAL:=200.0;
	LP_SET.Blower_Flow_PID_GainArr[5].VAL:=0.005;
	LP_SET.Blower_Flow_PID_GainArr[6].VAL:=0.001;
	LP_SET.Blower_Flow_PID_GainArr[7].VAL:=58.0;
	LP_SET.Blower_Flow_PID_GainArr[8].VAL:=0;
	LP_SET.Blower_Flow_PID_GainArr[9].VAL:=1500;
	LP_SET.Blower_Flow_PID_GainArr[10].VAL:=500;
(*	LP_SET.Blower_Flow_PID_GainArr[11].Val:=0; *)
(*	LP_SET.Blower_Flow_PID_GainArr[12].Val:=0; *)
(*	LP_SET.Blower_Flow_PID_GainArr[13].Val:=0; *)
(*	LP_SET.Blower_Flow_PID_GainArr[14].Val:=0; *)
(*	LP_SET.Blower_Flow_PID_GainArr[15].Val:=0; *)
(*	LP_SET.Blower_Flow_PID_GainArr[16].Val:=0; *)
	
	
	LP_SET.Blower_Flow_PID_GainArr[1].EN:=1;
	LP_SET.Blower_Flow_PID_GainArr[2].EN:=1;
	LP_SET.Blower_Flow_PID_GainArr[3].EN:=1;
	LP_SET.Blower_Flow_PID_GainArr[4].EN:=1;
	LP_SET.Blower_Flow_PID_GainArr[5].EN:=1;
	LP_SET.Blower_Flow_PID_GainArr[6].EN:=1;
	LP_SET.Blower_Flow_PID_GainArr[7].EN:=1;
	LP_SET.Blower_Flow_PID_GainArr[8].EN:=1;
	LP_SET.Blower_Flow_PID_GainArr[9].EN:=1;
	LP_SET.Blower_Flow_PID_GainArr[10].EN:=1;
	LP_SET.Blower_Flow_PID_GainArr[11].EN:=0;
	LP_SET.Blower_Flow_PID_GainArr[12].EN:=0;
	LP_SET.Blower_Flow_PID_GainArr[13].EN:=0;
	LP_SET.Blower_Flow_PID_GainArr[14].EN:=0;
	LP_SET.Blower_Flow_PID_GainArr[15].EN:=0;
	LP_SET.Blower_Flow_PID_GainArr[16].EN:=0;
	
	LP_SET.Blower_Flow_PID_GainArr[1].HV:=150.0;
	LP_SET.Blower_Flow_PID_GainArr[2].HV:=150.0;
	LP_SET.Blower_Flow_PID_GainArr[3].HV:=150.0;
	LP_SET.Blower_Flow_PID_GainArr[4].HV:=1000.0;
	LP_SET.Blower_Flow_PID_GainArr[5].HV:=10.0;
	LP_SET.Blower_Flow_PID_GainArr[6].HV:=10.0;
	LP_SET.Blower_Flow_PID_GainArr[7].HV:=150.0;
	LP_SET.Blower_Flow_PID_GainArr[8].HV:=100.0;
	LP_SET.Blower_Flow_PID_GainArr[9].HV:=1000.0;
	LP_SET.Blower_Flow_PID_GainArr[10].HV:=100.0;
	LP_SET.Blower_Flow_PID_GainArr[11].HV:=15000.0;
	LP_SET.Blower_Flow_PID_GainArr[12].HV:=15000.0;
	LP_SET.Blower_Flow_PID_GainArr[13].HV:=15000.0;
	LP_SET.Blower_Flow_PID_GainArr[14].HV:=15000.0;
	LP_SET.Blower_Flow_PID_GainArr[15].HV:=15000.0;
	LP_SET.Blower_Flow_PID_GainArr[16].HV:=15000.0;
	
	LP_SET.Blower_Flow_PID_GainArr[1].LV:=0.0;
	LP_SET.Blower_Flow_PID_GainArr[2].LV:=0.0;
	LP_SET.Blower_Flow_PID_GainArr[3].LV:=0.0;
	LP_SET.Blower_Flow_PID_GainArr[4].LV:=0.0;
	LP_SET.Blower_Flow_PID_GainArr[5].LV:=0.0;
	LP_SET.Blower_Flow_PID_GainArr[6].LV:=0.0;
	LP_SET.Blower_Flow_PID_GainArr[7].LV:=0.0;
	LP_SET.Blower_Flow_PID_GainArr[8].LV:=0.0;
	LP_SET.Blower_Flow_PID_GainArr[9].LV:=0.0;
	LP_SET.Blower_Flow_PID_GainArr[10].LV:=0.0;
	LP_SET.Blower_Flow_PID_GainArr[11].LV:=0.0;
	LP_SET.Blower_Flow_PID_GainArr[12].LV:=0.0;
	LP_SET.Blower_Flow_PID_GainArr[13].LV:=0.0;
	LP_SET.Blower_Flow_PID_GainArr[14].LV:=0.0;
	LP_SET.Blower_Flow_PID_GainArr[15].LV:=0.0;
	LP_SET.Blower_Flow_PID_GainArr[16].LV:=0.0;	 


(* PARM. setup*)
(*	  Burner temp setting parameter*)
(*	BurnerSetPointArr:ARRAY [1..16] OF Set_Typ; *)

	LP_SET.BurnerSetPointArr[1].Name:='Dosing set point(°C)';
	LP_SET.BurnerSetPointArr[2].Name:='Regeneration normal set point(°C)';
	LP_SET.BurnerSetPointArr[3].Name:='Regeneration upper limit set point(°C)';
	LP_SET.BurnerSetPointArr[4].Name:='Regeneration lower limit set point(°C)';
	LP_SET.BurnerSetPointArr[5].Name:='Regeneration upper limit temp(°C)';
	LP_SET.BurnerSetPointArr[6].Name:='Regeneration lower limit temp(°C)';
	LP_SET.BurnerSetPointArr[7].Name:='Standby Heat normal set point(°C)';
	LP_SET.BurnerSetPointArr[8].Name:='Standby Heat upper limit set point(°C)';
	LP_SET.BurnerSetPointArr[9].Name:='Standby Heat lower limit set point(°C)';
	LP_SET.BurnerSetPointArr[10].Name:='Standby Heat upper limit temp(°C)';
	LP_SET.BurnerSetPointArr[11].Name:='Standby Heat lower limit temp(°C)';
	LP_SET.BurnerSetPointArr[12].Name:='';
	LP_SET.BurnerSetPointArr[13].Name:='';
	LP_SET.BurnerSetPointArr[14].Name:='';
	LP_SET.BurnerSetPointArr[15].Name:='';
	LP_SET.BurnerSetPointArr[16].Name:='';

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

	LP_SET.BurnerSetPointArr[1].EN:=1;
	LP_SET.BurnerSetPointArr[2].EN:=1;
	LP_SET.BurnerSetPointArr[3].EN:=1;
	LP_SET.BurnerSetPointArr[4].EN:=1;
	LP_SET.BurnerSetPointArr[5].EN:=1;
	LP_SET.BurnerSetPointArr[6].EN:=1;
	LP_SET.BurnerSetPointArr[7].EN:=1;
	LP_SET.BurnerSetPointArr[8].EN:=1;
	LP_SET.BurnerSetPointArr[9].EN:=1;
	LP_SET.BurnerSetPointArr[10].EN:=1;
	LP_SET.BurnerSetPointArr[11].EN:=1;
	LP_SET.BurnerSetPointArr[12].EN:=0;
	LP_SET.BurnerSetPointArr[13].EN:=0;
	LP_SET.BurnerSetPointArr[14].EN:=0;
	LP_SET.BurnerSetPointArr[15].EN:=0;
	LP_SET.BurnerSetPointArr[16].EN:=0;
	
	LP_SET.BurnerSetPointArr[1].HV:=800.0;
	LP_SET.BurnerSetPointArr[2].HV:=800.0;
	LP_SET.BurnerSetPointArr[3].HV:=800.0;
	LP_SET.BurnerSetPointArr[4].HV:=800.0;
	LP_SET.BurnerSetPointArr[5].HV:=800.0;
	LP_SET.BurnerSetPointArr[6].HV:=800.0;
	LP_SET.BurnerSetPointArr[7].HV:=800.0;
	LP_SET.BurnerSetPointArr[8].HV:=800.0;
	LP_SET.BurnerSetPointArr[9].HV:=800.0;
	LP_SET.BurnerSetPointArr[10].HV:=800.0;
	LP_SET.BurnerSetPointArr[11].HV:=800.0;
	LP_SET.BurnerSetPointArr[12].HV:=800.0;
	LP_SET.BurnerSetPointArr[13].HV:=800.0;
	LP_SET.BurnerSetPointArr[14].HV:=800.0;
	LP_SET.BurnerSetPointArr[15].HV:=800.0;
	LP_SET.BurnerSetPointArr[16].HV:=800.0;
	
	LP_SET.BurnerSetPointArr[1].LV:=0.0;
	LP_SET.BurnerSetPointArr[2].LV:=0.0;
	LP_SET.BurnerSetPointArr[3].LV:=0.0;
	LP_SET.BurnerSetPointArr[4].LV:=0.0;
	LP_SET.BurnerSetPointArr[5].LV:=0.0;
	LP_SET.BurnerSetPointArr[6].LV:=0.0;
	LP_SET.BurnerSetPointArr[7].LV:=0.0;
	LP_SET.BurnerSetPointArr[8].LV:=0.0;
	LP_SET.BurnerSetPointArr[9].LV:=0.0;
	LP_SET.BurnerSetPointArr[10].LV:=0.0;
	LP_SET.BurnerSetPointArr[11].LV:=0.0;
	LP_SET.BurnerSetPointArr[12].LV:=0.0;
	LP_SET.BurnerSetPointArr[13].LV:=0.0;
	LP_SET.BurnerSetPointArr[14].LV:=0.0;
	LP_SET.BurnerSetPointArr[15].LV:=0.0;
	LP_SET.BurnerSetPointArr[16].LV:=0.0;	 
(*	 *)
(*	  Blower speed setting parameter*)
(*	BlowerSetPointArr:ARRAY [1..16] OF Set_Typ; *)
	LP_SET.BlowerSetPointArr[1].Name:='Venting blower set point(Hz)';
	LP_SET.BlowerSetPointArr[2].Name:='Regeneration blower set point(Hz)';
	LP_SET.BlowerSetPointArr[3].Name:='Dosing blower set point(Hz)';
	LP_SET.BlowerSetPointArr[4].Name:='Standby Heat blower set point(Hz)';
	LP_SET.BlowerSetPointArr[5].Name:='Sealing blower set point(Hz)';
	LP_SET.BlowerSetPointArr[6].Name:='';
	LP_SET.BlowerSetPointArr[7].Name:='';
	LP_SET.BlowerSetPointArr[8].Name:='';
	LP_SET.BlowerSetPointArr[9].Name:='';
	LP_SET.BlowerSetPointArr[10].Name:='';
	LP_SET.BlowerSetPointArr[11].Name:='';
	LP_SET.BlowerSetPointArr[12].Name:='';
	LP_SET.BlowerSetPointArr[13].Name:='';
	LP_SET.BlowerSetPointArr[14].Name:='';
	LP_SET.BlowerSetPointArr[15].Name:='';
	LP_SET.BlowerSetPointArr[16].Name:='';

	LP_SET.BlowerSetPointArr[1].VAL:=40;
	LP_SET.BlowerSetPointArr[2].VAL:=50;
	LP_SET.BlowerSetPointArr[3].VAL:=40;
	LP_SET.BlowerSetPointArr[4].VAL:=12;
	LP_SET.BlowerSetPointArr[5].VAL:=15;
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
	
	LP_SET.BlowerSetPointArr[1].EN:=1;
	LP_SET.BlowerSetPointArr[2].EN:=1;
	LP_SET.BlowerSetPointArr[3].EN:=1;
	LP_SET.BlowerSetPointArr[4].EN:=1;
	LP_SET.BlowerSetPointArr[5].EN:=1;
	LP_SET.BlowerSetPointArr[6].EN:=0;
	LP_SET.BlowerSetPointArr[7].EN:=0;
	LP_SET.BlowerSetPointArr[8].EN:=0;
	LP_SET.BlowerSetPointArr[9].EN:=0;
	LP_SET.BlowerSetPointArr[10].EN:=0;
	LP_SET.BlowerSetPointArr[11].EN:=0;
	LP_SET.BlowerSetPointArr[12].EN:=0;
	LP_SET.BlowerSetPointArr[13].EN:=0;
	LP_SET.BlowerSetPointArr[14].EN:=0;
	LP_SET.BlowerSetPointArr[15].EN:=0;
	LP_SET.BlowerSetPointArr[16].EN:=0;
	
	LP_SET.BlowerSetPointArr[1].HV:=60.0;
	LP_SET.BlowerSetPointArr[2].HV:=60.0;
	LP_SET.BlowerSetPointArr[3].HV:=60.0;
	LP_SET.BlowerSetPointArr[4].HV:=60.0;
	LP_SET.BlowerSetPointArr[5].HV:=60.0;
	LP_SET.BlowerSetPointArr[6].HV:=60.0;
	LP_SET.BlowerSetPointArr[7].HV:=60.0;
	LP_SET.BlowerSetPointArr[8].HV:=60.0;
	LP_SET.BlowerSetPointArr[9].HV:=60.0;
	LP_SET.BlowerSetPointArr[10].HV:=60.0;
	LP_SET.BlowerSetPointArr[11].HV:=60.0;
	LP_SET.BlowerSetPointArr[12].HV:=60.0;
	LP_SET.BlowerSetPointArr[13].HV:=60.0;
	LP_SET.BlowerSetPointArr[14].HV:=60.0;
	LP_SET.BlowerSetPointArr[15].HV:=60.0;
	LP_SET.BlowerSetPointArr[16].HV:=60.0;
	
	LP_SET.BlowerSetPointArr[1].LV:=0.0;
	LP_SET.BlowerSetPointArr[2].LV:=0.0;
	LP_SET.BlowerSetPointArr[3].LV:=0.0;
	LP_SET.BlowerSetPointArr[4].LV:=0.0;
	LP_SET.BlowerSetPointArr[5].LV:=0.0;
	LP_SET.BlowerSetPointArr[6].LV:=0.0;
	LP_SET.BlowerSetPointArr[7].LV:=0.0;
	LP_SET.BlowerSetPointArr[8].LV:=0.0;
	LP_SET.BlowerSetPointArr[9].LV:=0.0;
	LP_SET.BlowerSetPointArr[10].LV:=0.0;
	LP_SET.BlowerSetPointArr[11].LV:=0.0;
	LP_SET.BlowerSetPointArr[12].LV:=0.0;
	LP_SET.BlowerSetPointArr[13].LV:=0.0;
	LP_SET.BlowerSetPointArr[14].LV:=0.0;
	LP_SET.BlowerSetPointArr[15].LV:=0.0;
	LP_SET.BlowerSetPointArr[16].LV:=0.0;	

(*	  Process Parm. setup *)
(*	Venting setting parameter *)
(*	stVentingParamArr:ARRAY [1..16] OF Set_Typ; *)
	LP_SET.stVentingParamArr[1].Name:='Venting Min. time(min)';
	LP_SET.stVentingParamArr[2].Name:='Venting extra time(min)';
	LP_SET.stVentingParamArr[3].Name:='RTV PDT low time delay for blower operation(min)';
	LP_SET.stVentingParamArr[4].Name:='RTV PDT low blower Max. operation(min)';
	LP_SET.stVentingParamArr[5].Name:='';
	LP_SET.stVentingParamArr[6].Name:='';
	LP_SET.stVentingParamArr[7].Name:='';
	LP_SET.stVentingParamArr[8].Name:='';
	LP_SET.stVentingParamArr[9].Name:='';
	LP_SET.stVentingParamArr[10].Name:='';
	LP_SET.stVentingParamArr[11].Name:='';
	LP_SET.stVentingParamArr[12].Name:='';
	LP_SET.stVentingParamArr[13].Name:='';
	LP_SET.stVentingParamArr[14].Name:='';
	LP_SET.stVentingParamArr[15].Name:='';
	LP_SET.stVentingParamArr[16].Name:='';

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
	
	LP_SET.stVentingParamArr[1].EN:=1;
	LP_SET.stVentingParamArr[2].EN:=1;
	LP_SET.stVentingParamArr[3].EN:=1;
	LP_SET.stVentingParamArr[4].EN:=1;
	LP_SET.stVentingParamArr[5].EN:=0;
	LP_SET.stVentingParamArr[6].EN:=0;
	LP_SET.stVentingParamArr[7].EN:=0;
	LP_SET.stVentingParamArr[8].EN:=0;
	LP_SET.stVentingParamArr[9].EN:=0;
	LP_SET.stVentingParamArr[10].EN:=0;
	LP_SET.stVentingParamArr[11].EN:=0;
	LP_SET.stVentingParamArr[12].EN:=0;
	LP_SET.stVentingParamArr[13].EN:=0;
	LP_SET.stVentingParamArr[14].EN:=0;
	LP_SET.stVentingParamArr[15].EN:=0;
	LP_SET.stVentingParamArr[16].EN:=0;
	
	LP_SET.stVentingParamArr[1].HV:=100.0;
	LP_SET.stVentingParamArr[2].HV:=100.0;
	LP_SET.stVentingParamArr[3].HV:=100.0;
	LP_SET.stVentingParamArr[4].HV:=100.0;
	LP_SET.stVentingParamArr[5].HV:=100.0;
	LP_SET.stVentingParamArr[6].HV:=100.0;
	LP_SET.stVentingParamArr[7].HV:=100.0;
	LP_SET.stVentingParamArr[8].HV:=100.0;
	LP_SET.stVentingParamArr[9].HV:=100.0;
	LP_SET.stVentingParamArr[10].HV:=100.0;
	LP_SET.stVentingParamArr[11].HV:=100.0;
	LP_SET.stVentingParamArr[12].HV:=100.0;
	LP_SET.stVentingParamArr[13].HV:=100.0;
	LP_SET.stVentingParamArr[14].HV:=100.0;
	LP_SET.stVentingParamArr[15].HV:=100.0;
	LP_SET.stVentingParamArr[16].HV:=100.0;
	
	LP_SET.stVentingParamArr[1].LV:=0.0;
	LP_SET.stVentingParamArr[2].LV:=0.0;
	LP_SET.stVentingParamArr[3].LV:=0.0;
	LP_SET.stVentingParamArr[4].LV:=0.0;
	LP_SET.stVentingParamArr[5].LV:=0.0;
	LP_SET.stVentingParamArr[6].LV:=0.0;
	LP_SET.stVentingParamArr[7].LV:=0.0;
	LP_SET.stVentingParamArr[8].LV:=0.0;
	LP_SET.stVentingParamArr[9].LV:=0.0;
	LP_SET.stVentingParamArr[10].LV:=0.0;
	LP_SET.stVentingParamArr[11].LV:=0.0;
	LP_SET.stVentingParamArr[12].LV:=0.0;
	LP_SET.stVentingParamArr[13].LV:=0.0;
	LP_SET.stVentingParamArr[14].LV:=0.0;
	LP_SET.stVentingParamArr[15].LV:=0.0;
	LP_SET.stVentingParamArr[16].LV:=0.0;	
(*	  Regeneration setting parameter*)
(*	stRegenerationParamArr:ARRAY [1..16] OF Set_Typ; *)

	LP_SET.stRegenerationParamArr[1].Name:='-';
	LP_SET.stRegenerationParamArr[2].Name:='Regeneration run timeout(min)';
	LP_SET.stRegenerationParamArr[3].Name:='Regeneration request time(hour)';
	LP_SET.stRegenerationParamArr[4].Name:='Chamber inlet Min. Temp. for regen. run count(°C)';
	LP_SET.stRegenerationParamArr[5].Name:='Chamber inlet low Temp. for regen. unstable(°C)'; (*  default 360 sec*)
	LP_SET.stRegenerationParamArr[6].Name:='Regen. burner OP. time limit with Chamber inlet Temp. High(hour)';
	LP_SET.stRegenerationParamArr[7].Name:='Regen. burner OP. time limit with Chamber outlet Temp. High(hour)';
	LP_SET.stRegenerationParamArr[8].Name:='';
	LP_SET.stRegenerationParamArr[9].Name:='';
	LP_SET.stRegenerationParamArr[10].Name:='';
	LP_SET.stRegenerationParamArr[11].Name:='';
	LP_SET.stRegenerationParamArr[12].Name:='';
	LP_SET.stRegenerationParamArr[13].Name:='';
	LP_SET.stRegenerationParamArr[14].Name:='';
	LP_SET.stRegenerationParamArr[15].Name:='';
	LP_SET.stRegenerationParamArr[16].Name:='';
(*	 stRegenerationParam.RegenerationTimeDelay1 := REAL_TO_UINT(LP_SET.stRegenerationParamArr[1].VAL) ;  *)
(*	 stRegenerationParam.RegenerationRunTime :=REAL_TO_UINT(LP_SET.stRegenerationParamArr[2].VAL);   *)
(*	 stRegenerationParam.RegenerationTimeDelay3 :=REAL_TO_UINT(LP_SET.stRegenerationParamArr[3].VAL);   *)
(*	 stRegenerationParam.RegenerationPeriod :=REAL_TO_UINT(LP_SET.stRegenerationParamArr[4].VAL) ;   *)
(*    *)
(*    	stRegenerationParam.rChamberInletTempStable:=	LP_SET.stRegenerationParamArr[5].VAL ; *)
(*	stRegenerationParam.rChamberInletTempStableLow :=	LP_SET.stRegenerationParamArr[6].VAL;   *)
(*	stRegenerationParam.ChamberInletTempHighHour :=	REAL_TO_UINT(LP_SET.stRegenerationParamArr[7].VAL) ; *)
(*	stRegenerationParam.ChamberOutletTempHighHour := REAL_TO_UINT(LP_SET.stRegenerationParamArr[8].VAL) ;   *)

	LP_SET.stRegenerationParamArr[1].VAL:=0;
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

	LP_SET.stRegenerationParamArr[1].EN:=0;
	LP_SET.stRegenerationParamArr[2].EN:=1;
	LP_SET.stRegenerationParamArr[3].EN:=1;
	LP_SET.stRegenerationParamArr[4].EN:=1;
	LP_SET.stRegenerationParamArr[5].EN:=1;
	LP_SET.stRegenerationParamArr[6].EN:=1;
	LP_SET.stRegenerationParamArr[7].EN:=1;
	LP_SET.stRegenerationParamArr[8].EN:=0;
	LP_SET.stRegenerationParamArr[9].EN:=0;
	LP_SET.stRegenerationParamArr[10].EN:=0;
	LP_SET.stRegenerationParamArr[11].EN:=0;
	LP_SET.stRegenerationParamArr[12].EN:=0;
	LP_SET.stRegenerationParamArr[13].EN:=0;
	LP_SET.stRegenerationParamArr[14].EN:=0;
	LP_SET.stRegenerationParamArr[15].EN:=0;
	LP_SET.stRegenerationParamArr[16].EN:=0;

	LP_SET.stRegenerationParamArr[1].HV:=100.0;
	LP_SET.stRegenerationParamArr[2].HV:=100.0;
	LP_SET.stRegenerationParamArr[3].HV:=300.0;
	LP_SET.stRegenerationParamArr[4].HV:=800.0;
	LP_SET.stRegenerationParamArr[5].HV:=10.0;
	LP_SET.stRegenerationParamArr[6].HV:=10.0;
	LP_SET.stRegenerationParamArr[7].HV:=100.0;
	LP_SET.stRegenerationParamArr[8].HV:=100.0;
	LP_SET.stRegenerationParamArr[9].HV:=100.0;
	LP_SET.stRegenerationParamArr[10].HV:=100.0;
	LP_SET.stRegenerationParamArr[11].HV:=100.0;
	LP_SET.stRegenerationParamArr[12].HV:=100.0;
	LP_SET.stRegenerationParamArr[13].HV:=100.0;
	LP_SET.stRegenerationParamArr[14].HV:=100.0;
	LP_SET.stRegenerationParamArr[15].HV:=100.0;
	LP_SET.stRegenerationParamArr[16].HV:=100.0;
	
	LP_SET.stRegenerationParamArr[1].LV:=0.0;
	LP_SET.stRegenerationParamArr[2].LV:=0.0;
	LP_SET.stRegenerationParamArr[3].LV:=0.0;
	LP_SET.stRegenerationParamArr[4].LV:=0.0;
	LP_SET.stRegenerationParamArr[5].LV:=0.0;
	LP_SET.stRegenerationParamArr[6].LV:=0.0;
	LP_SET.stRegenerationParamArr[7].LV:=0.0;
	LP_SET.stRegenerationParamArr[8].LV:=0.0;
	LP_SET.stRegenerationParamArr[9].LV:=0.0;
	LP_SET.stRegenerationParamArr[10].LV:=0.0;
	LP_SET.stRegenerationParamArr[11].LV:=0.0;
	LP_SET.stRegenerationParamArr[12].LV:=0.0;
	LP_SET.stRegenerationParamArr[13].LV:=0.0;
	LP_SET.stRegenerationParamArr[14].LV:=0.0;
	LP_SET.stRegenerationParamArr[15].LV:=0.0;
	LP_SET.stRegenerationParamArr[16].LV:=0.0;	
(*	  Dosing Ready setting parameter*)
(*	stDosingReadyParamArr:ARRAY [1..16] OF Set_Typ; *)
	LP_SET.stDosingReadyParamArr[1].Name:='UDC inlet Temp. for dosing(°C)';
	LP_SET.stDosingReadyParamArr[2].Name:='UDC outlet Temp. for dosing(°C)';
	LP_SET.stDosingReadyParamArr[3].Name:='Chamber inlet Temp. for dosing(°C)';
	LP_SET.stDosingReadyParamArr[4].Name:='EGB-BV PID initial value for dosing(%)';
	LP_SET.stDosingReadyParamArr[5].Name:='BSV PID initial value for dosing(%)';
	LP_SET.stDosingReadyParamArr[6].Name:='M/E load limit(%)';
	LP_SET.stDosingReadyParamArr[7].Name:='Reducing agent setpoint limit(l/h)';
	LP_SET.stDosingReadyParamArr[8].Name:='';
	LP_SET.stDosingReadyParamArr[9].Name:='';
	LP_SET.stDosingReadyParamArr[10].Name:='';
	LP_SET.stDosingReadyParamArr[11].Name:='';
	LP_SET.stDosingReadyParamArr[12].Name:='';
	LP_SET.stDosingReadyParamArr[13].Name:='';
	LP_SET.stDosingReadyParamArr[14].Name:='';
	LP_SET.stDosingReadyParamArr[15].Name:='';
	LP_SET.stDosingReadyParamArr[16].Name:='';

	LP_SET.stDosingReadyParamArr[1].VAL:=450;
	LP_SET.stDosingReadyParamArr[2].VAL:=410;
	LP_SET.stDosingReadyParamArr[3].VAL:=230;
	LP_SET.stDosingReadyParamArr[4].VAL:=75;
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
	

	LP_SET.stDosingReadyParamArr[1].EN:=1;
	LP_SET.stDosingReadyParamArr[2].EN:=1;
	LP_SET.stDosingReadyParamArr[3].EN:=1;
	LP_SET.stDosingReadyParamArr[4].EN:=1;
	LP_SET.stDosingReadyParamArr[5].EN:=1;
	LP_SET.stDosingReadyParamArr[6].EN:=1;
	LP_SET.stDosingReadyParamArr[7].EN:=1;
	LP_SET.stDosingReadyParamArr[8].EN:=0;
	LP_SET.stDosingReadyParamArr[9].EN:=0;
	LP_SET.stDosingReadyParamArr[10].EN:=0;
	LP_SET.stDosingReadyParamArr[11].EN:=0;
	LP_SET.stDosingReadyParamArr[12].EN:=0;
	LP_SET.stDosingReadyParamArr[13].EN:=0;
	LP_SET.stDosingReadyParamArr[14].EN:=0;
	LP_SET.stDosingReadyParamArr[15].EN:=0;
	LP_SET.stDosingReadyParamArr[16].EN:=0;
	

	
	LP_SET.stDosingReadyParamArr[1].HV:=800.0;
	LP_SET.stDosingReadyParamArr[2].HV:=800.0;
	LP_SET.stDosingReadyParamArr[3].HV:=800.0;
	LP_SET.stDosingReadyParamArr[4].HV:=1000.0;
	LP_SET.stDosingReadyParamArr[5].HV:=1000.0;
	LP_SET.stDosingReadyParamArr[6].HV:=800.0;
	LP_SET.stDosingReadyParamArr[7].HV:=100.0;
	LP_SET.stDosingReadyParamArr[8].HV:=100.0;
	LP_SET.stDosingReadyParamArr[9].HV:=100.0;
	LP_SET.stDosingReadyParamArr[10].HV:=100.0;
	LP_SET.stDosingReadyParamArr[11].HV:=100.0;
	LP_SET.stDosingReadyParamArr[12].HV:=100.0;
	LP_SET.stDosingReadyParamArr[13].HV:=100.0;
	LP_SET.stDosingReadyParamArr[14].HV:=100.0;
	LP_SET.stDosingReadyParamArr[15].HV:=100.0;
	LP_SET.stDosingReadyParamArr[16].HV:=100.0;
	
	LP_SET.stDosingReadyParamArr[1].LV:=0.0;
	LP_SET.stDosingReadyParamArr[2].LV:=0.0;
	LP_SET.stDosingReadyParamArr[3].LV:=0.0;
	LP_SET.stDosingReadyParamArr[4].LV:=0.0;
	LP_SET.stDosingReadyParamArr[5].LV:=0.0;
	LP_SET.stDosingReadyParamArr[6].LV:=0.0;
	LP_SET.stDosingReadyParamArr[7].LV:=0.0;
	LP_SET.stDosingReadyParamArr[8].LV:=0.0;
	LP_SET.stDosingReadyParamArr[9].LV:=0.0;
	LP_SET.stDosingReadyParamArr[10].LV:=0.0;
	LP_SET.stDosingReadyParamArr[11].LV:=0.0;
	LP_SET.stDosingReadyParamArr[12].LV:=0.0;
	LP_SET.stDosingReadyParamArr[13].LV:=0.0;
	LP_SET.stDosingReadyParamArr[14].LV:=0.0;
	LP_SET.stDosingReadyParamArr[15].LV:=0.0;
	LP_SET.stDosingReadyParamArr[16].LV:=0.0;	
(*	  Flushing setting parameter*)
(*	stFlushingParamArr:ARRAY [1..16] OF Set_Typ; *)
	LP_SET.stFlushingParamArr[1].Name:='Cooling - air line & purging line (sec)';
	LP_SET.stFlushingParamArr[2].Name:='';
	LP_SET.stFlushingParamArr[3].Name:='Flushing - air line & purging line(sec)';
	LP_SET.stFlushingParamArr[4].Name:='Flushing - purging line only(sec)';
	LP_SET.stFlushingParamArr[5].Name:='';
	LP_SET.stFlushingParamArr[6].Name:='';
	LP_SET.stFlushingParamArr[7].Name:='';
	LP_SET.stFlushingParamArr[8].Name:='';
	LP_SET.stFlushingParamArr[9].Name:='';
	LP_SET.stFlushingParamArr[10].Name:='';
	LP_SET.stFlushingParamArr[11].Name:='';
	LP_SET.stFlushingParamArr[12].Name:='';
	LP_SET.stFlushingParamArr[13].Name:='';
	LP_SET.stFlushingParamArr[14].Name:='';
	LP_SET.stFlushingParamArr[15].Name:='';
	LP_SET.stFlushingParamArr[16].Name:='';
	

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
	

	LP_SET.stFlushingParamArr[1].EN:=1;
	LP_SET.stFlushingParamArr[2].EN:=0;
	LP_SET.stFlushingParamArr[3].EN:=1;
	LP_SET.stFlushingParamArr[4].EN:=1;
	LP_SET.stFlushingParamArr[5].EN:=0;
	LP_SET.stFlushingParamArr[6].EN:=0;
	LP_SET.stFlushingParamArr[7].EN:=0;
	LP_SET.stFlushingParamArr[8].EN:=0;
	LP_SET.stFlushingParamArr[9].EN:=0;
	LP_SET.stFlushingParamArr[10].EN:=0;
	LP_SET.stFlushingParamArr[11].EN:=0;
	LP_SET.stFlushingParamArr[12].EN:=0;
	LP_SET.stFlushingParamArr[13].EN:=0;
	LP_SET.stFlushingParamArr[14].EN:=0;
	LP_SET.stFlushingParamArr[15].EN:=0;
	LP_SET.stFlushingParamArr[16].EN:=0;

	
	
	LP_SET.stFlushingParamArr[1].HV:=1000.0;
	LP_SET.stFlushingParamArr[2].HV:=1000.0;
	LP_SET.stFlushingParamArr[3].HV:=1000.0;
	LP_SET.stFlushingParamArr[4].HV:=1000.0;
	LP_SET.stFlushingParamArr[5].HV:=1000.0;
	LP_SET.stFlushingParamArr[6].HV:=800.0;
	LP_SET.stFlushingParamArr[7].HV:=100.0;
	LP_SET.stFlushingParamArr[8].HV:=100.0;
	LP_SET.stFlushingParamArr[9].HV:=100.0;
	LP_SET.stFlushingParamArr[10].HV:=100.0;
	LP_SET.stFlushingParamArr[11].HV:=100.0;
	LP_SET.stFlushingParamArr[12].HV:=100.0;
	LP_SET.stFlushingParamArr[13].HV:=100.0;
	LP_SET.stFlushingParamArr[14].HV:=100.0;
	LP_SET.stFlushingParamArr[15].HV:=100.0;
	LP_SET.stFlushingParamArr[16].HV:=100.0;
	
	LP_SET.stFlushingParamArr[1].LV:=0.0;
	LP_SET.stFlushingParamArr[2].LV:=0.0;
	LP_SET.stFlushingParamArr[3].LV:=0.0;
	LP_SET.stFlushingParamArr[4].LV:=0.0;
	LP_SET.stFlushingParamArr[5].LV:=0.0;
	LP_SET.stFlushingParamArr[6].LV:=0.0;
	LP_SET.stFlushingParamArr[7].LV:=0.0;
	LP_SET.stFlushingParamArr[8].LV:=0.0;
	LP_SET.stFlushingParamArr[9].LV:=0.0;
	LP_SET.stFlushingParamArr[10].LV:=0.0;
	LP_SET.stFlushingParamArr[11].LV:=0.0;
	LP_SET.stFlushingParamArr[12].LV:=0.0;
	LP_SET.stFlushingParamArr[13].LV:=0.0;
	LP_SET.stFlushingParamArr[14].LV:=0.0;
	LP_SET.stFlushingParamArr[15].LV:=0.0;
	LP_SET.stFlushingParamArr[16].LV:=0.0;
(*	  Sootblowing setting parameter*)
(*	stSootBlowParamArr:ARRAY [1..16] OF Set_Typ; *)
	LP_SET.stSootBlowParamArr[1].Name:='Number of solenoid values(ST)';
	LP_SET.stSootBlowParamArr[2].Name:='Normal soot blowing cycle(min)';  (* default 60 min *)
	LP_SET.stSootBlowParamArr[3].Name:='Abnormal soot blowing cycle(min)';(* default 30 min*)
	LP_SET.stSootBlowParamArr[4].Name:='Solenoid valve on time(sec)';
	LP_SET.stSootBlowParamArr[5].Name:='Solenoid valve delay time(sec)';
	LP_SET.stSootBlowParamArr[6].Name:='Solenoid valve off time at Abnormal(sec) ';
	LP_SET.stSootBlowParamArr[7].Name:='Solenoid valve off time at Normal(sec) ';
	LP_SET.stSootBlowParamArr[8].Name:='';
	LP_SET.stSootBlowParamArr[9].Name:='';
	LP_SET.stSootBlowParamArr[10].Name:='';
	LP_SET.stSootBlowParamArr[11].Name:='';
	LP_SET.stSootBlowParamArr[12].Name:='';
	LP_SET.stSootBlowParamArr[13].Name:='';
	LP_SET.stSootBlowParamArr[14].Name:='';
	LP_SET.stSootBlowParamArr[15].Name:='';
	LP_SET.stSootBlowParamArr[16].Name:='';
	
	LP_SET.stSootBlowParamArr[1].VAL:= 34; (* 'Number of Solenoid Values(ST)';  *)
	LP_SET.stSootBlowParamArr[2].VAL:=60;(* 'Normal Soot Blowing Cycle(MIN)';   default 60 min *)
	LP_SET.stSootBlowParamArr[3].VAL:=30; (* 'Abnormal Soot Blowing Cycle(MIN)'; default 30 min*)
	LP_SET.stSootBlowParamArr[4].VAL:=1; (* 'Solenoid Valve On time(sec)';  *)
	LP_SET.stSootBlowParamArr[5].VAL:=2; (* 'Solenoid Valve Off time';  *)
	LP_SET.stSootBlowParamArr[6].VAL:=49;
	LP_SET.stSootBlowParamArr[7].VAL:=99;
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

	LP_SET.stSootBlowParamArr[1].EN:=1;
	LP_SET.stSootBlowParamArr[2].EN:=1;
	LP_SET.stSootBlowParamArr[3].EN:=1;
	LP_SET.stSootBlowParamArr[4].EN:=1;
	LP_SET.stSootBlowParamArr[5].EN:=1;
	LP_SET.stSootBlowParamArr[6].EN:=1;
	LP_SET.stSootBlowParamArr[7].EN:=1;
	LP_SET.stSootBlowParamArr[8].EN:=0;
	LP_SET.stSootBlowParamArr[9].EN:=0;
	LP_SET.stSootBlowParamArr[10].EN:=0;
	LP_SET.stSootBlowParamArr[11].EN:=0;
	LP_SET.stSootBlowParamArr[12].EN:=0;
	LP_SET.stSootBlowParamArr[13].EN:=0;
	LP_SET.stSootBlowParamArr[14].EN:=0;
	LP_SET.stSootBlowParamArr[15].EN:=0;
	LP_SET.stSootBlowParamArr[16].EN:=0;
	
	LP_SET.stSootBlowParamArr[1].HV:=50.0;
	LP_SET.stSootBlowParamArr[2].HV:=1000.0;
	LP_SET.stSootBlowParamArr[3].HV:=800.0;
	LP_SET.stSootBlowParamArr[4].HV:=10.0;
	LP_SET.stSootBlowParamArr[5].HV:=10.0;
	LP_SET.stSootBlowParamArr[6].HV:=800.0;
	LP_SET.stSootBlowParamArr[7].HV:=800.0;
	LP_SET.stSootBlowParamArr[8].HV:=100.0;
	LP_SET.stSootBlowParamArr[9].HV:=100.0;
	LP_SET.stSootBlowParamArr[10].HV:=100.0;
	LP_SET.stSootBlowParamArr[11].HV:=100.0;
	LP_SET.stSootBlowParamArr[12].HV:=100.0;
	LP_SET.stSootBlowParamArr[13].HV:=100.0;
	LP_SET.stSootBlowParamArr[14].HV:=100.0;
	LP_SET.stSootBlowParamArr[15].HV:=100.0;
	LP_SET.stSootBlowParamArr[16].HV:=100.0;
	
	LP_SET.stSootBlowParamArr[1].LV:=0.0;
	LP_SET.stSootBlowParamArr[2].LV:=0.0;
	LP_SET.stSootBlowParamArr[3].LV:=0.0;
	LP_SET.stSootBlowParamArr[4].LV:=0.0;
	LP_SET.stSootBlowParamArr[5].LV:=0.0;
	LP_SET.stSootBlowParamArr[6].LV:=0.0;
	LP_SET.stSootBlowParamArr[7].LV:=0.0;
	LP_SET.stSootBlowParamArr[8].LV:=0.0;
	LP_SET.stSootBlowParamArr[9].LV:=0.0;
	LP_SET.stSootBlowParamArr[10].LV:=0.0;
	LP_SET.stSootBlowParamArr[11].LV:=0.0;
	LP_SET.stSootBlowParamArr[12].LV:=0.0;
	LP_SET.stSootBlowParamArr[13].LV:=0.0;
	LP_SET.stSootBlowParamArr[14].LV:=0.0;
	LP_SET.stSootBlowParamArr[15].LV:=0.0;
	LP_SET.stSootBlowParamArr[16].LV:=0.0;

(*	stCommonParamArr:ARRAY [1..16] OF Set_Typ; *)
	LP_SET.stCommonParamArr[1].Name:='Flowrate stable time delay for burner start(sec)';
	LP_SET.stCommonParamArr[2].Name:='Flowrate stable deviation(l/h)';
	LP_SET.stCommonParamArr[3].Name:='UDC inlet Temp. deviation(°C)';
	LP_SET.stCommonParamArr[4].Name:='Standby heat timeout for chamber inlet Temp. low(HOUR)';
	LP_SET.stCommonParamArr[5].Name:='Burner Pipe Diameter(mm)';
	LP_SET.stCommonParamArr[6].Name:='Burner Pipe Orifis Diameter(mm)';
	LP_SET.stCommonParamArr[7].Name:='Supply pump Changeover Time(HOUR)';
	LP_SET.stCommonParamArr[8].Name:='Supply pump Changeover Time(MIN)';
	LP_SET.stCommonParamArr[9].Name:='';
	LP_SET.stCommonParamArr[10].Name:='';
	LP_SET.stCommonParamArr[11].Name:='';
	LP_SET.stCommonParamArr[12].Name:='';
	LP_SET.stCommonParamArr[13].Name:='';
	LP_SET.stCommonParamArr[14].Name:='';
	LP_SET.stCommonParamArr[15].Name:='';
	LP_SET.stCommonParamArr[16].Name:='';


	LP_SET.stCommonParamArr[1].VAL:=60;
	LP_SET.stCommonParamArr[2].VAL:=1000.0;
	LP_SET.stCommonParamArr[3].VAL:=150.0;
	LP_SET.stCommonParamArr[4].VAL:=6;
	LP_SET.stCommonParamArr[5].VAL:=642.4;
	LP_SET.stCommonParamArr[6].VAL:=414.0;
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
	
	LP_SET.stCommonParamArr[1].EN:=1;
	LP_SET.stCommonParamArr[2].EN:=1;
	LP_SET.stCommonParamArr[3].EN:=1;
	LP_SET.stCommonParamArr[4].EN:=1;
	LP_SET.stCommonParamArr[5].EN:=1;
	LP_SET.stCommonParamArr[6].EN:=1;
	LP_SET.stCommonParamArr[7].EN:=1;
	LP_SET.stCommonParamArr[8].EN:=1;
	LP_SET.stCommonParamArr[9].EN:=0;
	LP_SET.stCommonParamArr[10].EN:=0;
	LP_SET.stCommonParamArr[11].EN:=0;
	LP_SET.stCommonParamArr[12].EN:=0;
	LP_SET.stCommonParamArr[13].EN:=0;
	LP_SET.stCommonParamArr[14].EN:=0;
	LP_SET.stCommonParamArr[15].EN:=0;
	LP_SET.stCommonParamArr[16].EN:=0;
	
	LP_SET.stCommonParamArr[1].HV:=800.0;
	LP_SET.stCommonParamArr[2].HV:=100.0;
	LP_SET.stCommonParamArr[3].HV:=10.0;
	LP_SET.stCommonParamArr[4].HV:=15000.0;
	LP_SET.stCommonParamArr[5].HV:=10000.0;
	LP_SET.stCommonParamArr[6].HV:=10000.0;
	LP_SET.stCommonParamArr[7].HV:=800.0;
	LP_SET.stCommonParamArr[8].HV:=100.0;
	LP_SET.stCommonParamArr[9].HV:=100.0;
	LP_SET.stCommonParamArr[10].HV:=100.0;
	LP_SET.stCommonParamArr[11].HV:=100.0;
	LP_SET.stCommonParamArr[12].HV:=100.0;
	LP_SET.stCommonParamArr[13].HV:=100.0;
	LP_SET.stCommonParamArr[14].HV:=100.0;
	LP_SET.stCommonParamArr[15].HV:=100.0;
	LP_SET.stCommonParamArr[16].HV:=100.0;
	
	LP_SET.stCommonParamArr[1].LV:=0.0;
	LP_SET.stCommonParamArr[2].LV:=0.0;
	LP_SET.stCommonParamArr[3].LV:=0.0;
	LP_SET.stCommonParamArr[4].LV:=0.0;
	LP_SET.stCommonParamArr[5].LV:=0.0;
	LP_SET.stCommonParamArr[6].LV:=0.0;
	LP_SET.stCommonParamArr[7].LV:=0.0;
	LP_SET.stCommonParamArr[8].LV:=0.0;
	LP_SET.stCommonParamArr[9].LV:=0.0;
	LP_SET.stCommonParamArr[10].LV:=0.0;
	LP_SET.stCommonParamArr[11].LV:=0.0;
	LP_SET.stCommonParamArr[12].LV:=0.0;
	LP_SET.stCommonParamArr[13].LV:=0.0;
	LP_SET.stCommonParamArr[14].LV:=0.0;
	LP_SET.stCommonParamArr[15].LV:=0.0;
	LP_SET.stCommonParamArr[16].LV:=0.0;

END_PROGRAM