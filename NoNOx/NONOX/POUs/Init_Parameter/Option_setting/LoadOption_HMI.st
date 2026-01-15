PROGRAM LoadOption_HMI
(* $Id: FirstLoadParam.pou 2018-02-12 $
$ Only run one time at program start process   $
Description: Initialize system parameters range and description *)
VAR

END_VAR

(*Setting>> PLC controller >> HMI*)


	stHMIParam.Data.0 :=stHMIParam.Bits.option01				:=LP_SET.stHMIParam[1].VAL;
	stHMIParam.Data.1 :=stHMIParam.Bits.option02				:=LP_SET.stHMIParam[2].VAL;
	stHMIParam.Data.2 :=stHMIParam.Bits.option03				:=LP_SET.stHMIParam[3].VAL;
	stHMIParam.Data.3 :=stHMIParam.Bits.option04				:=LP_SET.stHMIParam[4].VAL;
	stHMIParam.Data.4 :=stHMIParam.Bits.option05				:=LP_SET.stHMIParam[5].VAL;
	stHMIParam.Data.5 :=stHMIParam.Bits.option06				:=LP_SET.stHMIParam[6].VAL;
	stHMIParam.Data.6 :=stHMIParam.Bits.option07				:=LP_SET.stHMIParam[7].VAL;
	stHMIParam.Data.7 :=stHMIParam.Bits.option08				:=LP_SET.stHMIParam[8].VAL;
	stHMIParam.Data.8 :=stHMIParam.Bits.option09				:=LP_SET.stHMIParam[9].VAL;
	stHMIParam.Data.9 :=stHMIParam.Bits.option10				:=LP_SET.stHMIParam[10].VAL;
	stHMIParam.Data.10 :=stHMIParam.Bits.option11				:=LP_SET.stHMIParam[11].VAL;
	stHMIParam.Data.11 :=stHMIParam.Bits.option12				:=LP_SET.stHMIParam[12].VAL;
	stHMIParam.Data.12 :=stHMIParam.Bits.option13				:=LP_SET.stHMIParam[13].VAL;
	stHMIParam.Data.13 :=stHMIParam.Bits.option14				:=LP_SET.stHMIParam[14].VAL;
	stHMIParam.Data.14 :=stHMIParam.Bits.option15				:=LP_SET.stHMIParam[15].VAL;
	stHMIParam.Data.15 :=stHMIParam.Bits.option16				:=LP_SET.stHMIParam[16].VAL;
END_PROGRAM