PROGRAM LoadOption_GE_From_MEM
(* $Id: FirstLoadParam.pou 2018-02-12 $
$ Only run one time at program start process   $
Description: Initialize system parameters range and description *)
VAR

	Setvalue:ARRAY [1..16] OF BOOL;
END_VAR
(*Setting>> PLC controller >> GE no1 engine*)

	Setvalue[1]:=	NO1.GE_SET.stControlParam[1].VAL:=Ge_stSettingParamArr[1,1];
	Setvalue[2]:=	NO1.GE_SET.stControlParam[2].VAL:=Ge_stSettingParamArr[1,2];
	Setvalue[3]:=	NO1.GE_SET.stControlParam[3].VAL:=Ge_stSettingParamArr[1,3];
	Setvalue[4]:=	NO1.GE_SET.stControlParam[4].VAL:=Ge_stSettingParamArr[1,4];
	Setvalue[5]:=	NO1.GE_SET.stControlParam[5].VAL:=Ge_stSettingParamArr[1,5];
	Setvalue[6]:=	NO1.GE_SET.stControlParam[6].VAL:=Ge_stSettingParamArr[1,6];
	Setvalue[7]:=	NO1.GE_SET.stControlParam[7].VAL:=Ge_stSettingParamArr[1,7];
	Setvalue[8]:=	NO1.GE_SET.stControlParam[8].VAL:=Ge_stSettingParamArr[1,8];
	Setvalue[9]:=	NO1.GE_SET.stControlParam[9].VAL:=Ge_stSettingParamArr[1,9];
	Setvalue[10]:=	NO1.GE_SET.stControlParam[10].VAL:=Ge_stSettingParamArr[1,10];
	Setvalue[11]:=	NO1.GE_SET.stControlParam[11].VAL:=Ge_stSettingParamArr[1,11];
	Setvalue[12]:=	NO1.GE_SET.stControlParam[12].VAL:=Ge_stSettingParamArr[1,12];
	Setvalue[13]:=	NO1.GE_SET.stControlParam[13].VAL:=Ge_stSettingParamArr[1,13];
	Setvalue[14]:=	NO1.GE_SET.stControlParam[14].VAL:=Ge_stSettingParamArr[1,14];
	Setvalue[15]:=	NO1.GE_SET.stControlParam[15].VAL:=Ge_stSettingParamArr[1,15];
	Setvalue[16]:=	NO1.GE_SET.stControlParam[16].VAL:=Ge_stSettingParamArr[1,16];

(*Setting>> PLC controller >> GE no2 engine*)

	NO2.GE_SET.stControlParam[1].VAL:=Ge_stSettingParamArr[2,1]:=Setvalue[1];
	NO2.GE_SET.stControlParam[2].VAL:=Ge_stSettingParamArr[2,2]:=Setvalue[2];
	NO2.GE_SET.stControlParam[3].VAL:=Ge_stSettingParamArr[2,3]:=Setvalue[3];
	NO2.GE_SET.stControlParam[4].VAL:=Ge_stSettingParamArr[2,4]:=Setvalue[4];
	NO2.GE_SET.stControlParam[5].VAL:=Ge_stSettingParamArr[2,5]:=Setvalue[5];
	NO2.GE_SET.stControlParam[6].VAL:=Ge_stSettingParamArr[2,6]:=Setvalue[6];
	NO2.GE_SET.stControlParam[7].VAL:=Ge_stSettingParamArr[2,7]:=Setvalue[7];
	NO2.GE_SET.stControlParam[8].VAL:=Ge_stSettingParamArr[2,8]:=Setvalue[8];
	NO2.GE_SET.stControlParam[9].VAL:=Ge_stSettingParamArr[2,9]:=Setvalue[9];
	NO2.GE_SET.stControlParam[10].VAL:=Ge_stSettingParamArr[2,10]:=Setvalue[10];
	NO2.GE_SET.stControlParam[11].VAL:=Ge_stSettingParamArr[2,11]:=Setvalue[11];
	NO2.GE_SET.stControlParam[12].VAL:=Ge_stSettingParamArr[2,12]:=Setvalue[12];
	NO2.GE_SET.stControlParam[13].VAL:=Ge_stSettingParamArr[2,13]:=Setvalue[13];
	NO2.GE_SET.stControlParam[14].VAL:=Ge_stSettingParamArr[2,14]:=Setvalue[14];
	NO2.GE_SET.stControlParam[15].VAL:=Ge_stSettingParamArr[2,15]:=Setvalue[15];
	NO2.GE_SET.stControlParam[16].VAL:=Ge_stSettingParamArr[2,16]:=Setvalue[16];
(*Setting>> PLC controller >> GE no3 engine*)

	NO3.GE_SET.stControlParam[1].VAL:=Ge_stSettingParamArr[3,1]:=Setvalue[1];
	NO3.GE_SET.stControlParam[2].VAL:=Ge_stSettingParamArr[3,2]:=Setvalue[2];
	NO3.GE_SET.stControlParam[3].VAL:=Ge_stSettingParamArr[3,3]:=Setvalue[3];
	NO3.GE_SET.stControlParam[4].VAL:=Ge_stSettingParamArr[3,4]:=Setvalue[4];
	NO3.GE_SET.stControlParam[5].VAL:=Ge_stSettingParamArr[3,5]:=Setvalue[5];
	NO3.GE_SET.stControlParam[6].VAL:=Ge_stSettingParamArr[3,6]:=Setvalue[6];
	NO3.GE_SET.stControlParam[7].VAL:=Ge_stSettingParamArr[3,7]:=Setvalue[7];
	NO3.GE_SET.stControlParam[8].VAL:=Ge_stSettingParamArr[3,8]:=Setvalue[8];
	NO3.GE_SET.stControlParam[9].VAL:=Ge_stSettingParamArr[3,9]:=Setvalue[9];
	NO3.GE_SET.stControlParam[10].VAL:=Ge_stSettingParamArr[3,10]:=Setvalue[10];
	NO3.GE_SET.stControlParam[11].VAL:=Ge_stSettingParamArr[3,11]:=Setvalue[11];
	NO3.GE_SET.stControlParam[12].VAL:=Ge_stSettingParamArr[3,12]:=Setvalue[12];
	NO3.GE_SET.stControlParam[13].VAL:=Ge_stSettingParamArr[3,13]:=Setvalue[13];
	NO3.GE_SET.stControlParam[14].VAL:=Ge_stSettingParamArr[3,14]:=Setvalue[14];
	NO3.GE_SET.stControlParam[15].VAL:=Ge_stSettingParamArr[3,15]:=Setvalue[15];
	NO3.GE_SET.stControlParam[16].VAL:=Ge_stSettingParamArr[3,16]:=Setvalue[16];
(*Setting>> PLC controller >> GE no4 engine*)
	NO4.GE_SET.stControlParam[1].VAL:=Ge_stSettingParamArr[4,1]:=Setvalue[1];
	NO4.GE_SET.stControlParam[2].VAL:=Ge_stSettingParamArr[4,2]:=Setvalue[2];
	NO4.GE_SET.stControlParam[3].VAL:=Ge_stSettingParamArr[4,3]:=Setvalue[3];
	NO4.GE_SET.stControlParam[4].VAL:=Ge_stSettingParamArr[4,4]:=Setvalue[4];
	NO4.GE_SET.stControlParam[5].VAL:=Ge_stSettingParamArr[4,5]:=Setvalue[5];
	NO4.GE_SET.stControlParam[6].VAL:=Ge_stSettingParamArr[4,6]:=Setvalue[6];
	NO4.GE_SET.stControlParam[7].VAL:=Ge_stSettingParamArr[4,7]:=Setvalue[7];
	NO4.GE_SET.stControlParam[8].VAL:=Ge_stSettingParamArr[4,8]:=Setvalue[8];
	NO4.GE_SET.stControlParam[9].VAL:=Ge_stSettingParamArr[4,9]:=Setvalue[9];
	NO4.GE_SET.stControlParam[10].VAL:=Ge_stSettingParamArr[4,10]:=Setvalue[10];
	NO4.GE_SET.stControlParam[11].VAL:=Ge_stSettingParamArr[4,11]:=Setvalue[11];
	NO4.GE_SET.stControlParam[12].VAL:=Ge_stSettingParamArr[4,12]:=Setvalue[12];
	NO4.GE_SET.stControlParam[13].VAL:=Ge_stSettingParamArr[4,13]:=Setvalue[13];
	NO4.GE_SET.stControlParam[14].VAL:=Ge_stSettingParamArr[4,14]:=Setvalue[14];
	NO4.GE_SET.stControlParam[15].VAL:=Ge_stSettingParamArr[4,15]:=Setvalue[15];
	NO4.GE_SET.stControlParam[16].VAL:=Ge_stSettingParamArr[4,16]:=Setvalue[16];


END_PROGRAM