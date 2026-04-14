PROGRAM FirstLoadOption_GE
(* $Id: FirstLoadParam.pou 2018-02-12 $
$ Only run one time at program start process   $
Description: Initialize system parameters range and description *)
VAR

END_VAR

(*Setting>> PLC controller >> GE no1 engine*)

	No1.GE_SET.stControlParam[1].Name:=No2.GE_SET.stControlParam[1].Name:=No3.GE_SET.stControlParam[1].Name:=No4.GE_SET.stControlParam[1].Name:='-';
	No1.GE_SET.stControlParam[2].Name:=No2.GE_SET.stControlParam[2].Name:=No3.GE_SET.stControlParam[2].Name:=No4.GE_SET.stControlParam[2].Name:='-';
	No1.GE_SET.stControlParam[7].Name:=No2.GE_SET.stControlParam[7].Name:=No3.GE_SET.stControlParam[7].Name:=No4.GE_SET.stControlParam[7].Name:='-';
	No1.GE_SET.stControlParam[8].Name:=No2.GE_SET.stControlParam[8].Name:=No3.GE_SET.stControlParam[8].Name:=No4.GE_SET.stControlParam[8].Name:='G/E SCR With NOx Sensor';


	No1.GE_SET.stControlParam[1].EN:=No2.GE_SET.stControlParam[1].EN:=No3.GE_SET.stControlParam[1].EN:=No4.GE_SET.stControlParam[1].EN:=1;
	No1.GE_SET.stControlParam[2].EN:=No2.GE_SET.stControlParam[2].EN:=No3.GE_SET.stControlParam[2].EN:=No4.GE_SET.stControlParam[2].EN:=1;
	No1.GE_SET.stControlParam[7].EN:=No2.GE_SET.stControlParam[7].EN:=No3.GE_SET.stControlParam[7].EN:=No4.GE_SET.stControlParam[7].EN:=1;
	No1.GE_SET.stControlParam[8].EN:=No2.GE_SET.stControlParam[8].EN:=No3.GE_SET.stControlParam[8].EN:=No4.GE_SET.stControlParam[8].EN:=1;



	No1.GE_SET.stControlParam[1].VAL:=No2.GE_SET.stControlParam[1].VAL:=No3.GE_SET.stControlParam[1].VAL:=No4.GE_SET.stControlParam[1].VAL:=0;
	No1.GE_SET.stControlParam[2].VAL:=No2.GE_SET.stControlParam[2].VAL:=No3.GE_SET.stControlParam[2].VAL:=No4.GE_SET.stControlParam[2].VAL:=0;
	No1.GE_SET.stControlParam[7].VAL:=No2.GE_SET.stControlParam[7].VAL:=No3.GE_SET.stControlParam[7].VAL:=No4.GE_SET.stControlParam[7].VAL:=0;
	No1.GE_SET.stControlParam[8].VAL:=No2.GE_SET.stControlParam[8].VAL:=No3.GE_SET.stControlParam[8].VAL:=No4.GE_SET.stControlParam[8].VAL:=0;


END_PROGRAM