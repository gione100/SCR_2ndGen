PROGRAM FirstLoadOption_GE
(* $Id: FirstLoadParam.pou 2018-02-12 $
$ Only run one time at program start process   $
Description: Initialize system parameters range and description *)
VAR

END_VAR

(*Setting>> PLC controller >> GE no1 engine*)

	NO1.GE_SET.stControlParam[1].Name:=NO2.GE_SET.stControlParam[1].Name:=NO3.GE_SET.stControlParam[1].Name:=NO4.GE_SET.stControlParam[1].Name:='-';
	NO1.GE_SET.stControlParam[2].Name:=NO2.GE_SET.stControlParam[2].Name:=NO3.GE_SET.stControlParam[2].Name:=NO4.GE_SET.stControlParam[2].Name:='-';
	NO1.GE_SET.stControlParam[7].Name:=NO2.GE_SET.stControlParam[7].Name:=NO3.GE_SET.stControlParam[7].Name:=NO4.GE_SET.stControlParam[7].Name:='-';
	NO1.GE_SET.stControlParam[8].Name:=NO2.GE_SET.stControlParam[8].Name:=NO3.GE_SET.stControlParam[8].Name:=NO4.GE_SET.stControlParam[8].Name:='G/E SCR With NOx Sensor';


	NO1.GE_SET.stControlParam[1].EN:=NO2.GE_SET.stControlParam[1].EN:=NO3.GE_SET.stControlParam[1].EN:=NO4.GE_SET.stControlParam[1].EN:=1;
	NO1.GE_SET.stControlParam[2].EN:=NO2.GE_SET.stControlParam[2].EN:=NO3.GE_SET.stControlParam[2].EN:=NO4.GE_SET.stControlParam[2].EN:=1;
	NO1.GE_SET.stControlParam[7].EN:=NO2.GE_SET.stControlParam[7].EN:=NO3.GE_SET.stControlParam[7].EN:=NO4.GE_SET.stControlParam[7].EN:=1;
	NO1.GE_SET.stControlParam[8].EN:=NO2.GE_SET.stControlParam[8].EN:=NO3.GE_SET.stControlParam[8].EN:=NO4.GE_SET.stControlParam[8].EN:=1;



	NO1.GE_SET.stControlParam[1].VAL:=NO2.GE_SET.stControlParam[1].VAL:=NO3.GE_SET.stControlParam[1].VAL:=NO4.GE_SET.stControlParam[1].VAL:=0;
	NO1.GE_SET.stControlParam[2].VAL:=NO2.GE_SET.stControlParam[2].VAL:=NO3.GE_SET.stControlParam[2].VAL:=NO4.GE_SET.stControlParam[2].VAL:=0;
	NO1.GE_SET.stControlParam[7].VAL:=NO2.GE_SET.stControlParam[7].VAL:=NO3.GE_SET.stControlParam[7].VAL:=NO4.GE_SET.stControlParam[7].VAL:=0;
	NO1.GE_SET.stControlParam[8].VAL:=NO2.GE_SET.stControlParam[8].VAL:=NO3.GE_SET.stControlParam[8].VAL:=NO4.GE_SET.stControlParam[8].VAL:=1;


END_PROGRAM