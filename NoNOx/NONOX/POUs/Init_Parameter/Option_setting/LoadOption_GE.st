PROGRAM LoadOption_GE
(* $Id: FirstLoadParam.pou 2018-02-12 $
$ Only run one time at program start process   $
Description: Initialize system parameters range and description *)
VAR


END_VAR
(*Setting>> PLC controller >> GE no1 engine*)
	Ge_stSettingParamArr[1,1]:=NO1.GE_SET.stControlParam[1].VAL; (* ScrWithTransfer*)
	Ge_stSettingParamArr[1,2]:=NO1.GE_SET.stControlParam[2].VAL; (* ScrWithBypassVV*)
	Ge_stSettingParamArr[1,7]:=NO1.GE_SET.stControlParam[7].VAL;
	Ge_stSettingParamArr[1,8]:=NO1.GE_SET.stControlParam[8].VAL; (* with nox sensor*)

(*Setting>> PLC controller >> GE no2 engine*)
	Ge_stSettingParamArr[2,1]:=NO1.GE_SET.stControlParam[1].VAL; (* ScrWithTransfer*)
	Ge_stSettingParamArr[2,2]:=NO1.GE_SET.stControlParam[2].VAL; (* ScrWithBypassVV*)
	Ge_stSettingParamArr[2,7]:=NO1.GE_SET.stControlParam[7].VAL;
	Ge_stSettingParamArr[2,8]:=NO1.GE_SET.stControlParam[8].VAL; (* with nox sensor*)
(*Setting>> PLC controller >> GE no3 engine*)
	Ge_stSettingParamArr[3,1]:=NO1.GE_SET.stControlParam[1].VAL; (* ScrWithTransfer*)
	Ge_stSettingParamArr[3,2]:=NO1.GE_SET.stControlParam[2].VAL; (* ScrWithBypassVV*)
	Ge_stSettingParamArr[3,7]:=NO1.GE_SET.stControlParam[7].VAL;
	Ge_stSettingParamArr[3,8]:=NO1.GE_SET.stControlParam[8].VAL; (* with nox sensor*)
(*Setting>> PLC controller >> GE no4 engine*)
	Ge_stSettingParamArr[4,1]:=NO1.GE_SET.stControlParam[1].VAL; (* ScrWithTransfer*)
	Ge_stSettingParamArr[4,2]:=NO1.GE_SET.stControlParam[2].VAL; (* ScrWithBypassVV*)
	Ge_stSettingParamArr[4,7]:=NO1.GE_SET.stControlParam[7].VAL;
	Ge_stSettingParamArr[4,8]:=NO1.GE_SET.stControlParam[8].VAL; (* with nox sensor*)

END_PROGRAM