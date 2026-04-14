PROGRAM LoadParam_GE_NO4_From_MEM
(* $Id: FirstLoadParam.pou 2018-02-12 $
$ Only run one time at program start process   $
Description: Initialize system parameters range and description *)
VAR

END_VAR

	NO4.GE_SET.uiDosingLaw:=Ge_uiDosingLaw[4];
(*Reducing agent setpoint l/h*)
	NO4.GE_SET.stC4Dosing[1].VAL	:=NO4.stC4Dosing[1]:=Ge_stC4Dosing[4,1];
	NO4.GE_SET.stC4Dosing[2].VAL	:=NO4.stC4Dosing[2]:=Ge_stC4Dosing[4,2];
	NO4.GE_SET.stC4Dosing[3].VAL    :=NO4.stC4Dosing[3]:=Ge_stC4Dosing[4,3];
	NO4.GE_SET.stC4Dosing[4].VAL    :=NO4.stC4Dosing[4]:=Ge_stC4Dosing[4,4];
	NO4.GE_SET.stC4Dosing[5].VAL    :=NO4.stC4Dosing[5]:=Ge_stC4Dosing[4,5];
	NO4.GE_SET.stC4Dosing[6].VAL    :=NO4.stC4Dosing[6]:=Ge_stC4Dosing[4,6];
	NO4.GE_SET.stC4Dosing[7].VAL    :=NO4.stC4Dosing[7]:=Ge_stC4Dosing[4,7];
	NO4.GE_SET.stC4Dosing[8].VAL    :=NO4.stC4Dosing[8]:=Ge_stC4Dosing[4,8];
	NO4.GE_SET.stC4Dosing[9].VAL    :=NO4.stC4Dosing[9]:=Ge_stC4Dosing[4,9];
	NO4.GE_SET.stC4Dosing[10].VAL   :=NO4.stC4Dosing[10]:=Ge_stC4Dosing[4,10];
	NO4.GE_SET.stC4Dosing[11].VAL   :=NO4.stC4Dosing[11]:=Ge_stC4Dosing[4,11];
	NO4.GE_SET.stC4Dosing[12].VAL   :=NO4.stC4Dosing[12]:=Ge_stC4Dosing[4,12];
(*dosing control valve initial setpoint*)
	NO4.GE_SET.stB4Dosing[1].VAL	:=NO4.stB4Dosing[1]:=Ge_stB4Dosing[4,1];
	NO4.GE_SET.stB4Dosing[2].VAL	:=NO4.stB4Dosing[2]:=Ge_stB4Dosing[4,2];
	NO4.GE_SET.stB4Dosing[3].VAL    :=NO4.stB4Dosing[3]:=Ge_stB4Dosing[4,3];
	NO4.GE_SET.stB4Dosing[4].VAL    :=NO4.stB4Dosing[4]:=Ge_stB4Dosing[4,4];
	NO4.GE_SET.stB4Dosing[5].VAL    :=NO4.stB4Dosing[5]:=Ge_stB4Dosing[4,5];
	NO4.GE_SET.stB4Dosing[6].VAL    :=NO4.stB4Dosing[6]:=Ge_stB4Dosing[4,6];
	NO4.GE_SET.stB4Dosing[7].VAL    :=NO4.stB4Dosing[7]:=Ge_stB4Dosing[4,7];
	NO4.GE_SET.stB4Dosing[8].VAL    :=NO4.stB4Dosing[8]:=Ge_stB4Dosing[4,8];
	NO4.GE_SET.stB4Dosing[9].VAL    :=NO4.stB4Dosing[9]:=Ge_stB4Dosing[4,9];
	NO4.GE_SET.stB4Dosing[10].VAL   :=NO4.stB4Dosing[10]:=Ge_stB4Dosing[4,10];
	NO4.GE_SET.stB4Dosing[11].VAL   :=NO4.stB4Dosing[11]:=Ge_stB4Dosing[4,11];
	NO4.GE_SET.stB4Dosing[12].VAL   :=NO4.stB4Dosing[12]:=Ge_stB4Dosing[4,12];
(*engine load point*)
	NO4.GE_SET.stA4Dosing[1].VAL	:=NO4.stA4Dosing[1]:=Ge_stA4Dosing[4,1];
	NO4.GE_SET.stA4Dosing[2].VAL	:=NO4.stA4Dosing[2]:=Ge_stA4Dosing[4,2];
	NO4.GE_SET.stA4Dosing[3].VAL    :=NO4.stA4Dosing[3]:=Ge_stA4Dosing[4,3];
	NO4.GE_SET.stA4Dosing[4].VAL    :=NO4.stA4Dosing[4]:=Ge_stA4Dosing[4,4];
	NO4.GE_SET.stA4Dosing[5].VAL    :=NO4.stA4Dosing[5]:=Ge_stA4Dosing[4,5];
	NO4.GE_SET.stA4Dosing[6].VAL    :=NO4.stA4Dosing[6]:=Ge_stA4Dosing[4,6];
	NO4.GE_SET.stA4Dosing[7].VAL    :=NO4.stA4Dosing[7]:=Ge_stA4Dosing[4,7];
	NO4.GE_SET.stA4Dosing[8].VAL    :=NO4.stA4Dosing[8]:=Ge_stA4Dosing[4,8];
	NO4.GE_SET.stA4Dosing[9].VAL    :=NO4.stA4Dosing[9]:=Ge_stA4Dosing[4,9];
	NO4.GE_SET.stA4Dosing[10].VAL   :=NO4.stA4Dosing[10]:=Ge_stA4Dosing[4,10];
	NO4.GE_SET.stA4Dosing[11].VAL   :=NO4.stA4Dosing[11]:=Ge_stA4Dosing[4,11];
	NO4.GE_SET.stA4Dosing[12].VAL   :=NO4.stA4Dosing[12]:=Ge_stA4Dosing[4,12];

	NO4.GE_SET.Dosing_PID_GainArr[1].VAL   :=Ge_Dosing_PID_GainArr[4,1];
	NO4.GE_SET.Dosing_PID_GainArr[2].VAL   :=Ge_Dosing_PID_GainArr[4,2];
	NO4.GE_SET.Dosing_PID_GainArr[3].VAL   :=Ge_Dosing_PID_GainArr[4,3];
	NO4.GE_SET.Dosing_PID_GainArr[4].VAL   :=Ge_Dosing_PID_GainArr[4,4];
	NO4.GE_SET.Dosing_PID_GainArr[5].VAL   :=Ge_Dosing_PID_GainArr[4,5];
	NO4.GE_SET.Dosing_PID_GainArr[6].VAL   :=Ge_Dosing_PID_GainArr[4,6];
 	NO4.GE_SET.Dosing_PID_GainArr[7].VAL   :=Ge_Dosing_PID_GainArr[4,7];
	NO4.GE_SET.Dosing_PID_GainArr[8].VAL   :=Ge_Dosing_PID_GainArr[4,8];
	NO4.GE_SET.Dosing_PID_GainArr[9].VAL   :=Ge_Dosing_PID_GainArr[4,9];
	NO4.GE_SET.Dosing_PID_GainArr[10].VAL   :=Ge_Dosing_PID_GainArr[4,10];
	NO4.GE_SET.Dosing_PID_GainArr[11].VAL   :=Ge_Dosing_PID_GainArr[4,11];
	NO4.GE_SET.Dosing_PID_GainArr[12].VAL   :=Ge_Dosing_PID_GainArr[4,12];
	NO4.GE_SET.Dosing_PID_GainArr[13].VAL   :=Ge_Dosing_PID_GainArr[4,13];
	NO4.GE_SET.Dosing_PID_GainArr[14].VAL   :=Ge_Dosing_PID_GainArr[4,14];
	NO4.GE_SET.Dosing_PID_GainArr[15].VAL   :=Ge_Dosing_PID_GainArr[4,15];
	NO4.GE_SET.Dosing_PID_GainArr[16].VAL   :=Ge_Dosing_PID_GainArr[4,16];


	NO4.GE_SET.stDosingReadyParamArr[1].VAL :=Ge_stControlParamArr[4,1];
	NO4.GE_SET.stDosingReadyParamArr[2].VAL :=Ge_stControlParamArr[4,2];
	NO4.GE_SET.stDosingReadyParamArr[3].VAL :=Ge_stControlParamArr[4,3];
	NO4.GE_SET.stDosingReadyParamArr[4].VAL :=Ge_stControlParamArr[4,4];
	NO4.GE_SET.stDosingReadyParamArr[5].VAL :=Ge_stControlParamArr[4,5];
	NO4.GE_SET.stDosingReadyParamArr[6].VAL :=Ge_stControlParamArr[4,6];
	NO4.GE_SET.stDosingReadyParamArr[7].VAL :=Ge_stControlParamArr[4,7];
	NO4.GE_SET.stDosingReadyParamArr[8].VAL :=Ge_stControlParamArr[4,8];
	NO4.GE_SET.stDosingReadyParamArr[9].VAL :=Ge_stControlParamArr[4,9];
	NO4.GE_SET.stDosingReadyParamArr[10].VAL :=Ge_stControlParamArr[4,10];
	NO4.GE_SET.stDosingReadyParamArr[11].VAL :=Ge_stControlParamArr[4,11];
	NO4.GE_SET.stDosingReadyParamArr[12].VAL :=Ge_stControlParamArr[4,12];
	NO4.GE_SET.stDosingReadyParamArr[13].VAL :=Ge_stControlParamArr[4,13];
	NO4.GE_SET.stDosingReadyParamArr[14].VAL :=Ge_stControlParamArr[4,14];
	NO4.GE_SET.stDosingReadyParamArr[15].VAL :=Ge_stControlParamArr[4,15];
	NO4.GE_SET.stDosingReadyParamArr[16].VAL :=Ge_stControlParamArr[4,16];

END_PROGRAM