PROGRAM LoadParam_GE_NO1_From_MEM
(* $Id: FirstLoadParam.pou 2018-02-12 $
$ Only run one time at program start process   $
Description: Initialize system parameters range and description *)
VAR

END_VAR
VAR_INPUT
	v: BOOL;
END_VAR

	NO1.GE_SET.uiDosingLaw:=Ge_uiDosingLaw[1];
(*Reducing agent setpoint l/h*)
	NO1.GE_SET.stC4Dosing[1].VAL	:=NO1.stC4Dosing[1]:=Ge_stC4Dosing[1,1];
	NO1.GE_SET.stC4Dosing[2].VAL	:=NO1.stC4Dosing[2]:=Ge_stC4Dosing[1,2];
	NO1.GE_SET.stC4Dosing[3].VAL    :=NO1.stC4Dosing[3]:=Ge_stC4Dosing[1,3];
	NO1.GE_SET.stC4Dosing[4].VAL    :=NO1.stC4Dosing[4]:=Ge_stC4Dosing[1,4];
	NO1.GE_SET.stC4Dosing[5].VAL    :=NO1.stC4Dosing[5]:=Ge_stC4Dosing[1,5];
	NO1.GE_SET.stC4Dosing[6].VAL    :=NO1.stC4Dosing[6]:=Ge_stC4Dosing[1,6];
	NO1.GE_SET.stC4Dosing[7].VAL    :=NO1.stC4Dosing[7]:=Ge_stC4Dosing[1,7];
	NO1.GE_SET.stC4Dosing[8].VAL    :=NO1.stC4Dosing[8]:=Ge_stC4Dosing[1,8];
	NO1.GE_SET.stC4Dosing[9].VAL    :=NO1.stC4Dosing[9]:=Ge_stC4Dosing[1,9];
	NO1.GE_SET.stC4Dosing[10].VAL   :=NO1.stC4Dosing[10]:=Ge_stC4Dosing[1,10];
	NO1.GE_SET.stC4Dosing[11].VAL   :=NO1.stC4Dosing[11]:=Ge_stC4Dosing[1,11];
	NO1.GE_SET.stC4Dosing[12].VAL   :=NO1.stC4Dosing[12]:=Ge_stC4Dosing[1,12];
(*dosing control valve initial setpoint*)
	NO1.GE_SET.stB4Dosing[1].VAL	:=NO1.stB4Dosing[1]:=Ge_stB4Dosing[1,1];
	NO1.GE_SET.stB4Dosing[2].VAL	:=NO1.stB4Dosing[2]:=Ge_stB4Dosing[1,2];
	NO1.GE_SET.stB4Dosing[3].VAL    :=NO1.stB4Dosing[3]:=Ge_stB4Dosing[1,3];
	NO1.GE_SET.stB4Dosing[4].VAL    :=NO1.stB4Dosing[4]:=Ge_stB4Dosing[1,4];
	NO1.GE_SET.stB4Dosing[5].VAL    :=NO1.stB4Dosing[5]:=Ge_stB4Dosing[1,5];
	NO1.GE_SET.stB4Dosing[6].VAL    :=NO1.stB4Dosing[6]:=Ge_stB4Dosing[1,6];
	NO1.GE_SET.stB4Dosing[7].VAL    :=NO1.stB4Dosing[7]:=Ge_stB4Dosing[1,7];
	NO1.GE_SET.stB4Dosing[8].VAL    :=NO1.stB4Dosing[8]:=Ge_stB4Dosing[1,8];
	NO1.GE_SET.stB4Dosing[9].VAL    :=NO1.stB4Dosing[9]:=Ge_stB4Dosing[1,9];
	NO1.GE_SET.stB4Dosing[10].VAL   :=NO1.stB4Dosing[10]:=Ge_stB4Dosing[1,10];
	NO1.GE_SET.stB4Dosing[11].VAL   :=NO1.stB4Dosing[11]:=Ge_stB4Dosing[1,11];
	NO1.GE_SET.stB4Dosing[12].VAL   :=NO1.stB4Dosing[12]:=Ge_stB4Dosing[1,12];
(*engine load point*)
	NO1.GE_SET.stA4Dosing[1].VAL	:=NO1.stA4Dosing[1]:=Ge_stA4Dosing[1,1];
	NO1.GE_SET.stA4Dosing[2].VAL	:=NO1.stA4Dosing[2]:=Ge_stA4Dosing[1,2];
	NO1.GE_SET.stA4Dosing[3].VAL    :=NO1.stA4Dosing[3]:=Ge_stA4Dosing[1,3];
	NO1.GE_SET.stA4Dosing[4].VAL    :=NO1.stA4Dosing[4]:=Ge_stA4Dosing[1,4];
	NO1.GE_SET.stA4Dosing[5].VAL    :=NO1.stA4Dosing[5]:=Ge_stA4Dosing[1,5];
	NO1.GE_SET.stA4Dosing[6].VAL    :=NO1.stA4Dosing[6]:=Ge_stA4Dosing[1,6];
	NO1.GE_SET.stA4Dosing[7].VAL    :=NO1.stA4Dosing[7]:=Ge_stA4Dosing[1,7];
	NO1.GE_SET.stA4Dosing[8].VAL    :=NO1.stA4Dosing[8]:=Ge_stA4Dosing[1,8];
	NO1.GE_SET.stA4Dosing[9].VAL    :=NO1.stA4Dosing[9]:=Ge_stA4Dosing[1,9];
	NO1.GE_SET.stA4Dosing[10].VAL   :=NO1.stA4Dosing[10]:=Ge_stA4Dosing[1,10];
	NO1.GE_SET.stA4Dosing[11].VAL   :=NO1.stA4Dosing[11]:=Ge_stA4Dosing[1,11];
	NO1.GE_SET.stA4Dosing[12].VAL   :=NO1.stA4Dosing[12]:=Ge_stA4Dosing[1,12];

	NO1.GE_SET.Dosing_PID_GainArr[1].VAL   :=Ge_Dosing_PID_GainArr[1,1];
	NO1.GE_SET.Dosing_PID_GainArr[2].VAL   :=Ge_Dosing_PID_GainArr[1,2];
	NO1.GE_SET.Dosing_PID_GainArr[3].VAL   :=Ge_Dosing_PID_GainArr[1,3];
	NO1.GE_SET.Dosing_PID_GainArr[4].VAL   :=Ge_Dosing_PID_GainArr[1,4];
	NO1.GE_SET.Dosing_PID_GainArr[5].VAL   :=Ge_Dosing_PID_GainArr[1,5];
	NO1.GE_SET.Dosing_PID_GainArr[6].VAL   :=Ge_Dosing_PID_GainArr[1,6];
 	NO1.GE_SET.Dosing_PID_GainArr[7].VAL   :=Ge_Dosing_PID_GainArr[1,7];
	NO1.GE_SET.Dosing_PID_GainArr[8].VAL   :=Ge_Dosing_PID_GainArr[1,8];
	NO1.GE_SET.Dosing_PID_GainArr[9].VAL   :=Ge_Dosing_PID_GainArr[1,9];
	NO1.GE_SET.Dosing_PID_GainArr[10].VAL   :=Ge_Dosing_PID_GainArr[1,10];
	NO1.GE_SET.Dosing_PID_GainArr[11].VAL   :=Ge_Dosing_PID_GainArr[1,11];
	NO1.GE_SET.Dosing_PID_GainArr[12].VAL   :=Ge_Dosing_PID_GainArr[1,12];
	NO1.GE_SET.Dosing_PID_GainArr[13].VAL   :=Ge_Dosing_PID_GainArr[1,13];
	NO1.GE_SET.Dosing_PID_GainArr[14].VAL   :=Ge_Dosing_PID_GainArr[1,14];
	NO1.GE_SET.Dosing_PID_GainArr[15].VAL   :=Ge_Dosing_PID_GainArr[1,15];
	NO1.GE_SET.Dosing_PID_GainArr[16].VAL   :=Ge_Dosing_PID_GainArr[1,16];

	NO1.GE_SET.stDosingReadyParamArr[1].VAL :=Ge_stControlParamArr[1,1];
	NO1.GE_SET.stDosingReadyParamArr[2].VAL :=Ge_stControlParamArr[1,2];
	NO1.GE_SET.stDosingReadyParamArr[3].VAL :=Ge_stControlParamArr[1,3];
	NO1.GE_SET.stDosingReadyParamArr[4].VAL :=Ge_stControlParamArr[1,4];
	NO1.GE_SET.stDosingReadyParamArr[5].VAL :=Ge_stControlParamArr[1,5];
	NO1.GE_SET.stDosingReadyParamArr[6].VAL :=Ge_stControlParamArr[1,6];
	NO1.GE_SET.stDosingReadyParamArr[7].VAL :=Ge_stControlParamArr[1,7];
	NO1.GE_SET.stDosingReadyParamArr[8].VAL :=Ge_stControlParamArr[1,8];
	NO1.GE_SET.stDosingReadyParamArr[9].VAL :=Ge_stControlParamArr[1,9];
	NO1.GE_SET.stDosingReadyParamArr[10].VAL :=Ge_stControlParamArr[1,10];
	NO1.GE_SET.stDosingReadyParamArr[11].VAL :=Ge_stControlParamArr[1,11];
	NO1.GE_SET.stDosingReadyParamArr[12].VAL :=Ge_stControlParamArr[1,12];
	NO1.GE_SET.stDosingReadyParamArr[13].VAL :=Ge_stControlParamArr[1,13];
	NO1.GE_SET.stDosingReadyParamArr[14].VAL :=Ge_stControlParamArr[1,14];
	NO1.GE_SET.stDosingReadyParamArr[15].VAL :=Ge_stControlParamArr[1,15];
	NO1.GE_SET.stDosingReadyParamArr[16].VAL :=Ge_stControlParamArr[1,16];



	NO1.GE_SET.uiLowsulfurLaw:=Ge_uiLowsulfurLaw[1];
(*dosing control valve initial setpoint*)
	NO1.GE_SET.stB4Lowsulfur[1].VAL		:=NO1.stB4Lowsulfur[1]:=	Ge_stB4Lowsulfur[1,1];
	NO1.GE_SET.stB4Lowsulfur[2].VAL		:=NO1.stB4Lowsulfur[2]:=	Ge_stB4Lowsulfur[1,2];
	NO1.GE_SET.stB4Lowsulfur[3].VAL    	:=NO1.stB4Lowsulfur[3]:=	Ge_stB4Lowsulfur[1,3];
	NO1.GE_SET.stB4Lowsulfur[4].VAL    	:=NO1.stB4Lowsulfur[4]:=	Ge_stB4Lowsulfur[1,4];
	NO1.GE_SET.stB4Lowsulfur[5].VAL    	:=NO1.stB4Lowsulfur[5]:=	Ge_stB4Lowsulfur[1,5];
	NO1.GE_SET.stB4Lowsulfur[6].VAL    	:=NO1.stB4Lowsulfur[6]:=	Ge_stB4Lowsulfur[1,6];
	NO1.GE_SET.stB4Lowsulfur[7].VAL    	:=NO1.stB4Lowsulfur[7]:=	Ge_stB4Lowsulfur[1,7];
	NO1.GE_SET.stB4Lowsulfur[8].VAL    	:=NO1.stB4Lowsulfur[8]:=	Ge_stB4Lowsulfur[1,8];
	NO1.GE_SET.stB4Lowsulfur[9].VAL    	:=NO1.stB4Lowsulfur[9]:=	Ge_stB4Lowsulfur[1,9];
	NO1.GE_SET.stB4Lowsulfur[10].VAL   	:=NO1.stB4Lowsulfur[10]:=	Ge_stB4Lowsulfur[1,10];
	NO1.GE_SET.stB4Lowsulfur[11].VAL   	:=NO1.stB4Lowsulfur[11]:=	Ge_stB4Lowsulfur[1,11];
	NO1.GE_SET.stB4Lowsulfur[12].VAL   	:=NO1.stB4Lowsulfur[12]:=	Ge_stB4Lowsulfur[1,12];
(*engine load point*)
	NO1.GE_SET.stA4Lowsulfur[1].VAL		:=NO1.stA4Lowsulfur[1]:=	Ge_stA4Lowsulfur[1,1];
	NO1.GE_SET.stA4Lowsulfur[2].VAL		:=NO1.stA4Lowsulfur[2]:=	Ge_stA4Lowsulfur[1,2];
	NO1.GE_SET.stA4Lowsulfur[3].VAL    	:=NO1.stA4Lowsulfur[3]:=	Ge_stA4Lowsulfur[1,3];
	NO1.GE_SET.stA4Lowsulfur[4].VAL    	:=NO1.stA4Lowsulfur[4]:=	Ge_stA4Lowsulfur[1,4];
	NO1.GE_SET.stA4Lowsulfur[5].VAL    	:=NO1.stA4Lowsulfur[5]:=	Ge_stA4Lowsulfur[1,5];
	NO1.GE_SET.stA4Lowsulfur[6].VAL    	:=NO1.stA4Lowsulfur[6]:=	Ge_stA4Lowsulfur[1,6];
	NO1.GE_SET.stA4Lowsulfur[7].VAL    	:=NO1.stA4Lowsulfur[7]:=	Ge_stA4Lowsulfur[1,7];
	NO1.GE_SET.stA4Lowsulfur[8].VAL    	:=NO1.stA4Lowsulfur[8]:=	Ge_stA4Lowsulfur[1,8];
	NO1.GE_SET.stA4Lowsulfur[9].VAL    	:=NO1.stA4Lowsulfur[9]:=	Ge_stA4Lowsulfur[1,9];
	NO1.GE_SET.stA4Lowsulfur[10].VAL   	:=NO1.stA4Lowsulfur[10]:=	Ge_stA4Lowsulfur[1,10];
	NO1.GE_SET.stA4Lowsulfur[11].VAL   	:=NO1.stA4Lowsulfur[11]:=	Ge_stA4Lowsulfur[1,11];
	NO1.GE_SET.stA4Lowsulfur[12].VAL   	:=NO1.stA4Lowsulfur[12]:=	Ge_stA4Lowsulfur[1,12];

	 No1.Low_Sulfur_Fuel_Supplied_value:=GE_Low_Sulfur_Fuel_Supplied_value;



	NO1.GE_SET.uiNOXLaw:=Ge_uiNOXLaw[1];
(*dosing flowmeter l/h*)
	NO1.GE_SET.stC4NOX[1].VAL	:=NO1.stC4NOX[1]:=Ge_stC4NOX[1,1];
	NO1.GE_SET.stC4NOX[2].VAL	:=NO1.stC4NOX[2]:=Ge_stC4NOX[1,2];
	NO1.GE_SET.stC4NOX[3].VAL    :=NO1.stC4NOX[3]:=Ge_stC4NOX[1,3];
	NO1.GE_SET.stC4NOX[4].VAL    :=NO1.stC4NOX[4]:=Ge_stC4NOX[1,4];
	NO1.GE_SET.stC4NOX[5].VAL    :=NO1.stC4NOX[5]:=Ge_stC4NOX[1,5];
	NO1.GE_SET.stC4NOX[6].VAL    :=NO1.stC4NOX[6]:=Ge_stC4NOX[1,6];
	NO1.GE_SET.stC4NOX[7].VAL    :=NO1.stC4NOX[7]:=Ge_stC4NOX[1,7];
	NO1.GE_SET.stC4NOX[8].VAL    :=NO1.stC4NOX[8]:=Ge_stC4NOX[1,8];
	NO1.GE_SET.stC4NOX[9].VAL    :=NO1.stC4NOX[9]:=Ge_stC4NOX[1,9];
	NO1.GE_SET.stC4NOX[10].VAL   :=NO1.stC4NOX[10]:=Ge_stC4NOX[1,10];
	NO1.GE_SET.stC4NOX[11].VAL   :=NO1.stC4NOX[11]:=Ge_stC4NOX[1,11];
	NO1.GE_SET.stC4NOX[12].VAL   :=NO1.stC4NOX[12]:=Ge_stC4NOX[1,12];
(*NOX target ppm*)
	NO1.GE_SET.stB4NOX[1].VAL	:=NO1.stB4NOX[1]:=Ge_stB4NOX[1,1];
	NO1.GE_SET.stB4NOX[2].VAL	:=NO1.stB4NOX[2]:=Ge_stB4NOX[1,2];
	NO1.GE_SET.stB4NOX[3].VAL    :=NO1.stB4NOX[3]:=Ge_stB4NOX[1,3];
	NO1.GE_SET.stB4NOX[4].VAL    :=NO1.stB4NOX[4]:=Ge_stB4NOX[1,4];
	NO1.GE_SET.stB4NOX[5].VAL    :=NO1.stB4NOX[5]:=Ge_stB4NOX[1,5];
	NO1.GE_SET.stB4NOX[6].VAL    :=NO1.stB4NOX[6]:=Ge_stB4NOX[1,6];
	NO1.GE_SET.stB4NOX[7].VAL    :=NO1.stB4NOX[7]:=Ge_stB4NOX[1,7];
	NO1.GE_SET.stB4NOX[8].VAL    :=NO1.stB4NOX[8]:=Ge_stB4NOX[1,8];
	NO1.GE_SET.stB4NOX[9].VAL    :=NO1.stB4NOX[9]:=Ge_stB4NOX[1,9];
	NO1.GE_SET.stB4NOX[10].VAL   :=NO1.stB4NOX[10]:=Ge_stB4NOX[1,10];
	NO1.GE_SET.stB4NOX[11].VAL   :=NO1.stB4NOX[11]:=Ge_stB4NOX[1,11];
	NO1.GE_SET.stB4NOX[12].VAL   :=NO1.stB4NOX[12]:=Ge_stB4NOX[1,12];
(*engine load point*)
	NO1.GE_SET.stA4NOX[1].VAL	:=NO1.stA4NOX[1]:=Ge_stA4NOX[1,1];
	NO1.GE_SET.stA4NOX[2].VAL	:=NO1.stA4NOX[2]:=Ge_stA4NOX[1,2];
	NO1.GE_SET.stA4NOX[3].VAL    :=NO1.stA4NOX[3]:=Ge_stA4NOX[1,3];
	NO1.GE_SET.stA4NOX[4].VAL    :=NO1.stA4NOX[4]:=Ge_stA4NOX[1,4];
	NO1.GE_SET.stA4NOX[5].VAL    :=NO1.stA4NOX[5]:=Ge_stA4NOX[1,5];
	NO1.GE_SET.stA4NOX[6].VAL    :=NO1.stA4NOX[6]:=Ge_stA4NOX[1,6];
	NO1.GE_SET.stA4NOX[7].VAL    :=NO1.stA4NOX[7]:=Ge_stA4NOX[1,7];
	NO1.GE_SET.stA4NOX[8].VAL    :=NO1.stA4NOX[8]:=Ge_stA4NOX[1,8];
	NO1.GE_SET.stA4NOX[9].VAL    :=NO1.stA4NOX[9]:=Ge_stA4NOX[1,9];
	NO1.GE_SET.stA4NOX[10].VAL   :=NO1.stA4NOX[10]:=Ge_stA4NOX[1,10];
	NO1.GE_SET.stA4NOX[11].VAL   :=NO1.stA4NOX[11]:=Ge_stA4NOX[1,11];
	NO1.GE_SET.stA4NOX[12].VAL   :=NO1.stA4NOX[12]:=Ge_stA4NOX[1,12];


	NO1.GE_SET.NOX_PID_GainArr[1].VAL   :=Ge_NOX_PID_GainArr[1,1];
	NO1.GE_SET.NOX_PID_GainArr[2].VAL   :=Ge_NOX_PID_GainArr[1,2];
	NO1.GE_SET.NOX_PID_GainArr[3].VAL   :=Ge_NOX_PID_GainArr[1,3];
	NO1.GE_SET.NOX_PID_GainArr[4].VAL   :=Ge_NOX_PID_GainArr[1,4];
	NO1.GE_SET.NOX_PID_GainArr[5].VAL   :=Ge_NOX_PID_GainArr[1,5];
	NO1.GE_SET.NOX_PID_GainArr[6].VAL   :=Ge_NOX_PID_GainArr[1,6];
 	NO1.GE_SET.NOX_PID_GainArr[7].VAL   :=Ge_NOX_PID_GainArr[1,7];
	NO1.GE_SET.NOX_PID_GainArr[8].VAL   :=Ge_NOX_PID_GainArr[1,8];
	NO1.GE_SET.NOX_PID_GainArr[9].VAL   :=Ge_NOX_PID_GainArr[1,9];
	NO1.GE_SET.NOX_PID_GainArr[10].VAL   :=Ge_NOX_PID_GainArr[1,10];
	NO1.GE_SET.NOX_PID_GainArr[11].VAL   :=Ge_NOX_PID_GainArr[1,11];
	NO1.GE_SET.NOX_PID_GainArr[12].VAL   :=Ge_NOX_PID_GainArr[1,12];
	NO1.GE_SET.NOX_PID_GainArr[13].VAL   :=Ge_NOX_PID_GainArr[1,13];
	NO1.GE_SET.NOX_PID_GainArr[14].VAL   :=Ge_NOX_PID_GainArr[1,14];
	NO1.GE_SET.NOX_PID_GainArr[15].VAL   :=Ge_NOX_PID_GainArr[1,15];
	NO1.GE_SET.NOX_PID_GainArr[16].VAL   :=Ge_NOX_PID_GainArr[1,16];
END_PROGRAM