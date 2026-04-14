PROGRAM LoadParam_GE_NO1
(* $Id: FirstLoadParam.pou 2018-02-12 $
$ Only run one time at program start process   $
Description: Initialize system parameters range and description *)

(*20191001 save parameter (PID and process parm setup, calibration for default LP SCR) from logic value to memory*)
VAR
	engine_number: INT:=1;
END_VAR
(* Save data from SW program value to memory *)
			Ge_uiDosingLaw[engine_number] :=No1.GE_SET.uiDosingLaw;
(*Reducing agent setpoint l/h*)
			Ge_stC4Dosing[1,1]:=No1.stC4Dosing[1]:=(No1.GE_SET.stC4Dosing[1].VAL);
			Ge_stC4Dosing[1,2]:=No1.stC4Dosing[2]:=(No1.GE_SET.stC4Dosing[2].VAL);
			Ge_stC4Dosing[1,3]:=No1.stC4Dosing[3]:=(No1.GE_SET.stC4Dosing[3].VAL);
			Ge_stC4Dosing[1,4]:=No1.stC4Dosing[4]:=(No1.GE_SET.stC4Dosing[4].VAL);
			Ge_stC4Dosing[1,5]:=No1.stC4Dosing[5]:=(No1.GE_SET.stC4Dosing[5].VAL);
			Ge_stC4Dosing[1,6]:=No1.stC4Dosing[6]:=(No1.GE_SET.stC4Dosing[6].VAL);
			Ge_stC4Dosing[1,7]:=No1.stC4Dosing[7]:=(No1.GE_SET.stC4Dosing[7].VAL);
			Ge_stC4Dosing[1,8]:=No1.stC4Dosing[8]:=(No1.GE_SET.stC4Dosing[8].VAL);
			Ge_stC4Dosing[1,9]:=No1.stC4Dosing[9]:=(No1.GE_SET.stC4Dosing[9].VAL);
			Ge_stC4Dosing[1,10]:=No1.stC4Dosing[10]:=(No1.GE_SET.stC4Dosing[10].VAL);
			Ge_stC4Dosing[1,11]:=No1.stC4Dosing[11]:=(No1.GE_SET.stC4Dosing[11].VAL);
			Ge_stC4Dosing[1,12]:=No1.stC4Dosing[12]:=(No1.GE_SET.stC4Dosing[12].VAL);
(*dosing control valve initial setpoint*)
			Ge_stB4Dosing[1,1]:=No1.stB4Dosing[1]:=(No1.GE_SET.stB4Dosing[1].VAL);
			Ge_stB4Dosing[1,2]:=No1.stB4Dosing[2]:=(No1.GE_SET.stB4Dosing[2].VAL);
			Ge_stB4Dosing[1,3]:=No1.stB4Dosing[3]:=(No1.GE_SET.stB4Dosing[3].VAL);
			Ge_stB4Dosing[1,4]:=No1.stB4Dosing[4]:=(No1.GE_SET.stB4Dosing[4].VAL);
			Ge_stB4Dosing[1,5]:=No1.stB4Dosing[5]:=(No1.GE_SET.stB4Dosing[5].VAL);
			Ge_stB4Dosing[1,6]:=No1.stB4Dosing[6]:=(No1.GE_SET.stB4Dosing[6].VAL);
			Ge_stB4Dosing[1,7]:=No1.stB4Dosing[7]:=(No1.GE_SET.stB4Dosing[7].VAL);
			Ge_stB4Dosing[1,8]:=No1.stB4Dosing[8]:=(No1.GE_SET.stB4Dosing[8].VAL);
			Ge_stB4Dosing[1,9]:=No1.stB4Dosing[9]:=(No1.GE_SET.stB4Dosing[9].VAL);
			Ge_stB4Dosing[1,10]:=No1.stB4Dosing[10]:=(No1.GE_SET.stB4Dosing[10].VAL);
			Ge_stB4Dosing[1,11]:=No1.stB4Dosing[11]:=(No1.GE_SET.stB4Dosing[11].VAL);
			Ge_stB4Dosing[1,12]:=No1.stB4Dosing[12]:=(No1.GE_SET.stB4Dosing[12].VAL);
(*engine load point*)
			Ge_stA4Dosing[1,1]:=No1.stA4Dosing[1]:=(No1.GE_SET.stA4Dosing[1].VAL);
			Ge_stA4Dosing[1,2]:=No1.stA4Dosing[2]:=(No1.GE_SET.stA4Dosing[2].VAL);
			Ge_stA4Dosing[1,3]:=No1.stA4Dosing[3]:=(No1.GE_SET.stA4Dosing[3].VAL);
			Ge_stA4Dosing[1,4]:=No1.stA4Dosing[4]:=(No1.GE_SET.stA4Dosing[4].VAL);
			Ge_stA4Dosing[1,5]:=No1.stA4Dosing[5]:=(No1.GE_SET.stA4Dosing[5].VAL);
			Ge_stA4Dosing[1,6]:=No1.stA4Dosing[6]:=(No1.GE_SET.stA4Dosing[6].VAL);
			Ge_stA4Dosing[1,7]:=No1.stA4Dosing[7]:=(No1.GE_SET.stA4Dosing[7].VAL);
			Ge_stA4Dosing[1,8]:=No1.stA4Dosing[8]:=(No1.GE_SET.stA4Dosing[8].VAL);
			Ge_stA4Dosing[1,9]:=No1.stA4Dosing[9]:=(No1.GE_SET.stA4Dosing[9].VAL);
			Ge_stA4Dosing[1,10]:=No1.stA4Dosing[10]:=(No1.GE_SET.stA4Dosing[10].VAL);
			Ge_stA4Dosing[1,11]:=No1.stA4Dosing[11]:=(No1.GE_SET.stA4Dosing[11].VAL);
			Ge_stA4Dosing[1,12]:=No1.stA4Dosing[12]:=(No1.GE_SET.stA4Dosing[12].VAL);

(*dosing pid gain parameter *)
			Ge_Dosing_PID_GainArr[1,1]:=(No1.GE_SET.Dosing_PID_GainArr[1].VAL);
			Ge_Dosing_PID_GainArr[1,2]:=(No1.GE_SET.Dosing_PID_GainArr[2].VAL);
			Ge_Dosing_PID_GainArr[1,3]:=(No1.GE_SET.Dosing_PID_GainArr[3].VAL);
			Ge_Dosing_PID_GainArr[1,4]:=(No1.GE_SET.Dosing_PID_GainArr[4].VAL);
			Ge_Dosing_PID_GainArr[1,5]:=(No1.GE_SET.Dosing_PID_GainArr[5].VAL);
			Ge_Dosing_PID_GainArr[1,6]:=(No1.GE_SET.Dosing_PID_GainArr[6].VAL);
			Ge_Dosing_PID_GainArr[1,7]:=(No1.GE_SET.Dosing_PID_GainArr[7].VAL);
			Ge_Dosing_PID_GainArr[1,8]:=(No1.GE_SET.Dosing_PID_GainArr[8].VAL);
			Ge_Dosing_PID_GainArr[1,9]:=(No1.GE_SET.Dosing_PID_GainArr[9].VAL);
			Ge_Dosing_PID_GainArr[1,10]:=(No1.GE_SET.Dosing_PID_GainArr[10].VAL);
			Ge_Dosing_PID_GainArr[1,11]:=(No1.GE_SET.Dosing_PID_GainArr[11].VAL);
			Ge_Dosing_PID_GainArr[1,12]:=(No1.GE_SET.Dosing_PID_GainArr[12].VAL);
			Ge_Dosing_PID_GainArr[1,13]:=(No1.GE_SET.Dosing_PID_GainArr[13].VAL);
			Ge_Dosing_PID_GainArr[1,14]:=(No1.GE_SET.Dosing_PID_GainArr[14].VAL);
			Ge_Dosing_PID_GainArr[1,15]:=(No1.GE_SET.Dosing_PID_GainArr[15].VAL);
			Ge_Dosing_PID_GainArr[1,16]:=(No1.GE_SET.Dosing_PID_GainArr[16].VAL);
		
			Ge_stControlParamArr[1,1]:= 	No1.GE_SET.stDosingReadyParamArr[1].VAL;  (*  Soot blower Sol. VV Number *)
			Ge_stControlParamArr[1,2]:= 	No1.GE_SET.stDosingReadyParamArr[2].VAL; (*  Soot blower normal cycle  *)
			Ge_stControlParamArr[1,3]:= 	No1.GE_SET.stDosingReadyParamArr[3].VAL; (*  Soot blower abnormal cycle *)
			Ge_stControlParamArr[1,4]:= 	No1.GE_SET.stDosingReadyParamArr[4].VAL;  (* Sol. On time  *)
			Ge_stControlParamArr[1,5]:= 	No1.GE_SET.stDosingReadyParamArr[5].Val;  (*  Sol. valve Off. time *)
			Ge_stControlParamArr[1,6]:= 	No1.GE_SET.stDosingReadyParamArr[6].Val; (* 300 Cooling air and urea line for test only  *)
			Ge_stControlParamArr[1,7]:= 	No1.GE_SET.stDosingReadyParamArr[7].Val;
			Ge_stControlParamArr[1,8]:= 	No1.GE_SET.stDosingReadyParamArr[8].Val; (* Flushing air line and purging line pulsing   *)
			Ge_stControlParamArr[1,9]:= 	No1.GE_SET.stDosingReadyParamArr[9].Val; (* Flushing purging line only *)
			Ge_stControlParamArr[1,10]:= 	No1.GE_SET.stDosingReadyParamArr[10].Val;
			Ge_stControlParamArr[1,11]:= 	No1.GE_SET.stDosingReadyParamArr[11].Val;
			Ge_stControlParamArr[1,12]:= 	No1.GE_SET.stDosingReadyParamArr[12].Val;
			Ge_stControlParamArr[1,13]:= 	No1.GE_SET.stDosingReadyParamArr[13].Val;
			Ge_stControlParamArr[1,14]:= 	No1.GE_SET.stDosingReadyParamArr[14].Val;
			Ge_stControlParamArr[1,15]:= 	No1.GE_SET.stDosingReadyParamArr[15].Val;
			Ge_stControlParamArr[1,16]:= 	No1.GE_SET.stDosingReadyParamArr[16].Val;

(*
Ge_uiLowsulfurLaw:ARRAY [1..10] OF UINT;
	Ge_stA4Lowsulfur:ARRAY [1..10,1..16] OF REAL;  (* lowsulfur  *)
	Ge_stB4Lowsulfur:ARRAY [1..10,1..16] OF REAL;
*)
(*Low sulfur setpoint to chamber inlet temp lowlow alarm point*)
			Ge_uiLowsulfurLaw[engine_number]:= No1.GE_SET.uiLowsulfurLaw:=8;

	(* Low sulfur value %  0.1 - 10.0 % *)

			Ge_stA4Lowsulfur[1,1]:=	No1.stA4Lowsulfur[1]:=		(No1.GE_SET.stA4Lowsulfur[1].VAL);
			Ge_stA4Lowsulfur[1,2]:=	No1.stA4Lowsulfur[2]:=		(No1.GE_SET.stA4Lowsulfur[2].VAL);
			Ge_stA4Lowsulfur[1,3]:=	No1.stA4Lowsulfur[3]:=		(No1.GE_SET.stA4Lowsulfur[3].VAL);
			Ge_stA4Lowsulfur[1,4]:=	No1.stA4Lowsulfur[4]:=		(No1.GE_SET.stA4Lowsulfur[4].VAL);
			Ge_stA4Lowsulfur[1,5]:=	No1.stA4Lowsulfur[5]:=		(No1.GE_SET.stA4Lowsulfur[5].VAL);
			Ge_stA4Lowsulfur[1,6]:=	No1.stA4Lowsulfur[6]:=		(No1.GE_SET.stA4Lowsulfur[6].VAL);
			Ge_stA4Lowsulfur[1,7]:=	No1.stA4Lowsulfur[7]:=		(No1.GE_SET.stA4Lowsulfur[7].VAL);
			Ge_stA4Lowsulfur[1,8]:=	No1.stA4Lowsulfur[8]:=		(No1.GE_SET.stA4Lowsulfur[8].VAL);
			Ge_stA4Lowsulfur[1,9]:=	No1.stA4Lowsulfur[9]:=		(No1.GE_SET.stA4Lowsulfur[9].VAL);
			Ge_stA4Lowsulfur[1,10]:=No1.stA4Lowsulfur[10]:=		(No1.GE_SET.stA4Lowsulfur[10].VAL);
			Ge_stA4Lowsulfur[1,11]:=No1.stA4Lowsulfur[11]:=		(No1.GE_SET.stA4Lowsulfur[11].VAL);
			Ge_stA4Lowsulfur[1,12]:=No1.stA4Lowsulfur[12]:=		(No1.GE_SET.stA4Lowsulfur[12].VAL);
	(* chamber inlet temp lowlow alarm point degC 0-800*)
			Ge_stB4Lowsulfur[1,1]:=	No1.stB4Lowsulfur[1]:=		(No1.GE_SET.stB4Lowsulfur[1].VAL);
			Ge_stB4Lowsulfur[1,2]:=	No1.stB4Lowsulfur[2]:=		(No1.GE_SET.stB4Lowsulfur[2].VAL);
			Ge_stB4Lowsulfur[1,3]:=	No1.stB4Lowsulfur[3]:=		(No1.GE_SET.stB4Lowsulfur[3].VAL);
			Ge_stB4Lowsulfur[1,4]:=	No1.stB4Lowsulfur[4]:=		(No1.GE_SET.stB4Lowsulfur[4].VAL);
			Ge_stB4Lowsulfur[1,5]:=	No1.stB4Lowsulfur[5]:=		(No1.GE_SET.stB4Lowsulfur[5].VAL);
			Ge_stB4Lowsulfur[1,6]:=	No1.stB4Lowsulfur[6]:=		(No1.GE_SET.stB4Lowsulfur[6].VAL);
			Ge_stB4Lowsulfur[1,7]:=	No1.stB4Lowsulfur[7]:=		(No1.GE_SET.stB4Lowsulfur[7].VAL);
			Ge_stB4Lowsulfur[1,8]:=	No1.stB4Lowsulfur[8]:=		(No1.GE_SET.stB4Lowsulfur[8].VAL);
			Ge_stB4Lowsulfur[1,9]:=	No1.stB4Lowsulfur[9]:=		(No1.GE_SET.stB4Lowsulfur[9].VAL);
			Ge_stB4Lowsulfur[1,10]:=No1.stB4Lowsulfur[10]:=		(No1.GE_SET.stB4Lowsulfur[10].VAL);
			Ge_stB4Lowsulfur[1,11]:=No1.stB4Lowsulfur[11]:=		(No1.GE_SET.stB4Lowsulfur[11].VAL);
			Ge_stB4Lowsulfur[1,12]:=No1.stB4Lowsulfur[12]:=		(No1.GE_SET.stB4Lowsulfur[12].VAL);
	
			GE_Low_Sulfur_Fuel_Supplied_value:= No1.Low_Sulfur_Fuel_Supplied_value:=0.1;
	(*
			Ge_uiNOXLaw[engine_number] :=No1.GE_SET.uiNOXLaw;
	(*  NOX target point *)
			Ge_stC4NOX[1,1]:=No1.stC4NOX[1]:=(No1.GE_SET.stC4NOX[1].VAL);
			Ge_stC4NOX[1,2]:=No1.stC4NOX[2]:=(No1.GE_SET.stC4NOX[2].VAL);
			Ge_stC4NOX[1,3]:=No1.stC4NOX[3]:=(No1.GE_SET.stC4NOX[3].VAL);
			Ge_stC4NOX[1,4]:=No1.stC4NOX[4]:=(No1.GE_SET.stC4NOX[4].VAL);
			Ge_stC4NOX[1,5]:=No1.stC4NOX[5]:=(No1.GE_SET.stC4NOX[5].VAL);
			Ge_stC4NOX[1,6]:=No1.stC4NOX[6]:=(No1.GE_SET.stC4NOX[6].VAL);
			Ge_stC4NOX[1,7]:=No1.stC4NOX[7]:=(No1.GE_SET.stC4NOX[7].VAL);
			Ge_stC4NOX[1,8]:=No1.stC4NOX[8]:=(No1.GE_SET.stC4NOX[8].VAL);
			Ge_stC4NOX[1,9]:=No1.stC4NOX[9]:=(No1.GE_SET.stC4NOX[9].VAL);
			Ge_stC4NOX[1,10]:=No1.stC4NOX[10]:=(No1.GE_SET.stC4NOX[10].VAL);
			Ge_stC4NOX[1,11]:=No1.stC4NOX[11]:=(No1.GE_SET.stC4NOX[11].VAL);
			Ge_stC4NOX[1,12]:=No1.stC4NOX[12]:=(No1.GE_SET.stC4NOX[12].VAL);
(*  Dosing Control VV Position *)
			Ge_stB4NOX[1,1]:=No1.stB4NOX[1]:=(No1.GE_SET.stB4NOX[1].VAL);
			Ge_stB4NOX[1,2]:=No1.stB4NOX[2]:=(No1.GE_SET.stB4NOX[2].VAL);
			Ge_stB4NOX[1,3]:=No1.stB4NOX[3]:=(No1.GE_SET.stB4NOX[3].VAL);
			Ge_stB4NOX[1,4]:=No1.stB4NOX[4]:=(No1.GE_SET.stB4NOX[4].VAL);
			Ge_stB4NOX[1,5]:=No1.stB4NOX[5]:=(No1.GE_SET.stB4NOX[5].VAL);
			Ge_stB4NOX[1,6]:=No1.stB4NOX[6]:=(No1.GE_SET.stB4NOX[6].VAL);
			Ge_stB4NOX[1,7]:=No1.stB4NOX[7]:=(No1.GE_SET.stB4NOX[7].VAL);
			Ge_stB4NOX[1,8]:=No1.stB4NOX[8]:=(No1.GE_SET.stB4NOX[8].VAL);
			Ge_stB4NOX[1,9]:=No1.stB4NOX[9]:=(No1.GE_SET.stB4NOX[9].VAL);
			Ge_stB4NOX[1,10]:=No1.stB4NOX[10]:=(No1.GE_SET.stB4NOX[10].VAL);
			Ge_stB4NOX[1,11]:=No1.stB4NOX[11]:=(No1.GE_SET.stB4NOX[11].VAL);
			Ge_stB4NOX[1,12]:=No1.stB4NOX[12]:=(No1.GE_SET.stB4NOX[12].VAL);
(*engine load point*)
			Ge_stA4NOX[1,1]:=No1.stA4NOX[1]:=(No1.GE_SET.stA4NOX[1].VAL);
			Ge_stA4NOX[1,2]:=No1.stA4NOX[2]:=(No1.GE_SET.stA4NOX[2].VAL);
			Ge_stA4NOX[1,3]:=No1.stA4NOX[3]:=(No1.GE_SET.stA4NOX[3].VAL);
			Ge_stA4NOX[1,4]:=No1.stA4NOX[4]:=(No1.GE_SET.stA4NOX[4].VAL);
			Ge_stA4NOX[1,5]:=No1.stA4NOX[5]:=(No1.GE_SET.stA4NOX[5].VAL);
			Ge_stA4NOX[1,6]:=No1.stA4NOX[6]:=(No1.GE_SET.stA4NOX[6].VAL);
			Ge_stA4NOX[1,7]:=No1.stA4NOX[7]:=(No1.GE_SET.stA4NOX[7].VAL);
			Ge_stA4NOX[1,8]:=No1.stA4NOX[8]:=(No1.GE_SET.stA4NOX[8].VAL);
			Ge_stA4NOX[1,9]:=No1.stA4NOX[9]:=(No1.GE_SET.stA4NOX[9].VAL);
			Ge_stA4NOX[1,10]:=No1.stA4NOX[10]:=(No1.GE_SET.stA4NOX[10].VAL);
			Ge_stA4NOX[1,11]:=No1.stA4NOX[11]:=(No1.GE_SET.stA4NOX[11].VAL);
			Ge_stA4NOX[1,12]:=No1.stA4NOX[12]:=(No1.GE_SET.stA4NOX[12].VAL);

(*dosing pid gain parameter *)
			Ge_NOX_PID_GainArr[1,1]:=(No1.GE_SET.NOX_PID_GainArr[1].VAL);
			Ge_NOX_PID_GainArr[1,2]:=(No1.GE_SET.NOX_PID_GainArr[2].VAL);
			Ge_NOX_PID_GainArr[1,3]:=(No1.GE_SET.NOX_PID_GainArr[3].VAL);
			Ge_NOX_PID_GainArr[1,4]:=(No1.GE_SET.NOX_PID_GainArr[4].VAL);
			Ge_NOX_PID_GainArr[1,5]:=(No1.GE_SET.NOX_PID_GainArr[5].VAL);
			Ge_NOX_PID_GainArr[1,6]:=(No1.GE_SET.NOX_PID_GainArr[6].VAL);
			Ge_NOX_PID_GainArr[1,7]:=(No1.GE_SET.NOX_PID_GainArr[7].VAL);
			Ge_NOX_PID_GainArr[1,8]:=(No1.GE_SET.NOX_PID_GainArr[8].VAL);
			Ge_NOX_PID_GainArr[1,9]:=(No1.GE_SET.NOX_PID_GainArr[9].VAL);
			Ge_NOX_PID_GainArr[1,10]:=(No1.GE_SET.NOX_PID_GainArr[10].VAL);
			Ge_NOX_PID_GainArr[1,11]:=(No1.GE_SET.NOX_PID_GainArr[11].VAL);
			Ge_NOX_PID_GainArr[1,12]:=(No1.GE_SET.NOX_PID_GainArr[12].VAL);
			Ge_NOX_PID_GainArr[1,13]:=(No1.GE_SET.NOX_PID_GainArr[13].VAL);
			Ge_NOX_PID_GainArr[1,14]:=(No1.GE_SET.NOX_PID_GainArr[14].VAL);
			Ge_NOX_PID_GainArr[1,15]:=(No1.GE_SET.NOX_PID_GainArr[15].VAL);
			Ge_NOX_PID_GainArr[1,16]:=(No1.GE_SET.NOX_PID_GainArr[16].VAL);

*)
END_PROGRAM