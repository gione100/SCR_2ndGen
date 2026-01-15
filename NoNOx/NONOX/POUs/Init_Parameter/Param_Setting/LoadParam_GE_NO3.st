PROGRAM LoadParam_GE_NO3
(* $Id: FirstLoadParam.pou 2018-02-12 $
$ Only run one time at program start process   $
Description: Initialize system parameters range and description *)
(*20191001 save parameter (PID and process parm setup, calibration for default LP SCR) from logic value to memory*)
VAR
	engine_number: INT:=3;
END_VAR
(* Save data from SW program value to memory *)

		Ge_uiDosingLaw[engine_number] :=No3.GE_SET.uiDosingLaw;
(*Reducing agent setpoint l/h*)
			Ge_stC4Dosing[3,1]:=No3.stC4Dosing[1]:=(No3.GE_SET.stC4Dosing[1].VAL);
			Ge_stC4Dosing[3,2]:=No3.stC4Dosing[2]:=(No3.GE_SET.stC4Dosing[2].VAL);
			Ge_stC4Dosing[3,3]:=No3.stC4Dosing[3]:=(No3.GE_SET.stC4Dosing[3].VAL);
			Ge_stC4Dosing[3,4]:=No3.stC4Dosing[4]:=(No3.GE_SET.stC4Dosing[4].VAL);
			Ge_stC4Dosing[3,5]:=No3.stC4Dosing[5]:=(No3.GE_SET.stC4Dosing[5].VAL);
			Ge_stC4Dosing[3,6]:=No3.stC4Dosing[6]:=(No3.GE_SET.stC4Dosing[6].VAL);
			Ge_stC4Dosing[3,7]:=No3.stC4Dosing[7]:=(No3.GE_SET.stC4Dosing[7].VAL);
			Ge_stC4Dosing[3,8]:=No3.stC4Dosing[8]:=(No3.GE_SET.stC4Dosing[8].VAL);
			Ge_stC4Dosing[3,9]:=No3.stC4Dosing[9]:=(No3.GE_SET.stC4Dosing[9].VAL);
			Ge_stC4Dosing[3,10]:=No3.stC4Dosing[10]:=(No3.GE_SET.stC4Dosing[10].VAL);
			Ge_stC4Dosing[3,11]:=No3.stC4Dosing[11]:=(No3.GE_SET.stC4Dosing[11].VAL);
			Ge_stC4Dosing[3,12]:=No3.stC4Dosing[12]:=(No3.GE_SET.stC4Dosing[12].VAL);
(*dosing control valve initial setpoint*)
			Ge_stB4Dosing[3,1]:=No3.stB4Dosing[1]:=(No3.GE_SET.stB4Dosing[1].VAL);
			Ge_stB4Dosing[3,2]:=No3.stB4Dosing[2]:=(No3.GE_SET.stB4Dosing[2].VAL);
			Ge_stB4Dosing[3,3]:=No3.stB4Dosing[3]:=(No3.GE_SET.stB4Dosing[3].VAL);
			Ge_stB4Dosing[3,4]:=No3.stB4Dosing[4]:=(No3.GE_SET.stB4Dosing[4].VAL);
			Ge_stB4Dosing[3,5]:=No3.stB4Dosing[5]:=(No3.GE_SET.stB4Dosing[5].VAL);
			Ge_stB4Dosing[3,6]:=No3.stB4Dosing[6]:=(No3.GE_SET.stB4Dosing[6].VAL);
			Ge_stB4Dosing[3,7]:=No3.stB4Dosing[7]:=(No3.GE_SET.stB4Dosing[7].VAL);
			Ge_stB4Dosing[3,8]:=No3.stB4Dosing[8]:=(No3.GE_SET.stB4Dosing[8].VAL);
			Ge_stB4Dosing[3,9]:=No3.stB4Dosing[9]:=(No3.GE_SET.stB4Dosing[9].VAL);
			Ge_stB4Dosing[3,10]:=No3.stB4Dosing[10]:=(No3.GE_SET.stB4Dosing[10].VAL);
			Ge_stB4Dosing[3,11]:=No3.stB4Dosing[11]:=(No3.GE_SET.stB4Dosing[11].VAL);
			Ge_stB4Dosing[3,12]:=No3.stB4Dosing[12]:=(No3.GE_SET.stB4Dosing[12].VAL);
(*engine load point*)
			Ge_stA4Dosing[3,1]:=No3.stA4Dosing[1]:=(No3.GE_SET.stA4Dosing[1].VAL);
			Ge_stA4Dosing[3,2]:=No3.stA4Dosing[2]:=(No3.GE_SET.stA4Dosing[2].VAL);
			Ge_stA4Dosing[3,3]:=No3.stA4Dosing[3]:=(No3.GE_SET.stA4Dosing[3].VAL);
			Ge_stA4Dosing[3,4]:=No3.stA4Dosing[4]:=(No3.GE_SET.stA4Dosing[4].VAL);
			Ge_stA4Dosing[3,5]:=No3.stA4Dosing[5]:=(No3.GE_SET.stA4Dosing[5].VAL);
			Ge_stA4Dosing[3,6]:=No3.stA4Dosing[6]:=(No3.GE_SET.stA4Dosing[6].VAL);
			Ge_stA4Dosing[3,7]:=No3.stA4Dosing[7]:=(No3.GE_SET.stA4Dosing[7].VAL);
			Ge_stA4Dosing[3,8]:=No3.stA4Dosing[8]:=(No3.GE_SET.stA4Dosing[8].VAL);
			Ge_stA4Dosing[3,9]:=No3.stA4Dosing[9]:=(No3.GE_SET.stA4Dosing[9].VAL);
			Ge_stA4Dosing[3,10]:=No3.stA4Dosing[10]:=(No3.GE_SET.stA4Dosing[10].VAL);
			Ge_stA4Dosing[3,11]:=No3.stA4Dosing[11]:=(No3.GE_SET.stA4Dosing[11].VAL);
			Ge_stA4Dosing[3,12]:=No3.stA4Dosing[12]:=(No3.GE_SET.stA4Dosing[12].VAL);

			Ge_Dosing_PID_GainArr[3,1]:=(No3.GE_SET.Dosing_PID_GainArr[1].VAL);
			Ge_Dosing_PID_GainArr[3,2]:=(No3.GE_SET.Dosing_PID_GainArr[2].VAL);
			Ge_Dosing_PID_GainArr[3,3]:=(No3.GE_SET.Dosing_PID_GainArr[3].VAL);
			Ge_Dosing_PID_GainArr[3,4]:=(No3.GE_SET.Dosing_PID_GainArr[4].VAL);
			Ge_Dosing_PID_GainArr[3,5]:=(No3.GE_SET.Dosing_PID_GainArr[5].VAL);
			Ge_Dosing_PID_GainArr[3,6]:=(No3.GE_SET.Dosing_PID_GainArr[6].VAL);
			Ge_Dosing_PID_GainArr[3,7]:=(No3.GE_SET.Dosing_PID_GainArr[7].VAL);
			Ge_Dosing_PID_GainArr[3,8]:=(No3.GE_SET.Dosing_PID_GainArr[8].VAL);
			Ge_Dosing_PID_GainArr[3,9]:=(No3.GE_SET.Dosing_PID_GainArr[9].VAL);
			Ge_Dosing_PID_GainArr[3,10]:=(No3.GE_SET.Dosing_PID_GainArr[10].VAL);
			Ge_Dosing_PID_GainArr[3,11]:=(No3.GE_SET.Dosing_PID_GainArr[11].VAL);
			Ge_Dosing_PID_GainArr[3,12]:=(No3.GE_SET.Dosing_PID_GainArr[12].VAL);
			Ge_Dosing_PID_GainArr[3,13]:=(No3.GE_SET.Dosing_PID_GainArr[13].VAL);
			Ge_Dosing_PID_GainArr[3,14]:=(No3.GE_SET.Dosing_PID_GainArr[14].VAL);
			Ge_Dosing_PID_GainArr[3,15]:=(No3.GE_SET.Dosing_PID_GainArr[15].VAL);
			Ge_Dosing_PID_GainArr[3,16]:=(No3.GE_SET.Dosing_PID_GainArr[16].VAL);

			Ge_stControlParamArr[3,1]:= 	No3.GE_SET.stDosingReadyParamArr[1].VAL;  (*  Soot blower Sol. VV Number *)
			Ge_stControlParamArr[3,2]:= 	No3.GE_SET.stDosingReadyParamArr[2].VAL; (*  Soot blower normal cycle  *)
			Ge_stControlParamArr[3,3]:= 	No3.GE_SET.stDosingReadyParamArr[3].VAL; (*  Soot blower abnormal cycle *)
			Ge_stControlParamArr[3,4]:= 	No3.GE_SET.stDosingReadyParamArr[4].VAL;  (* Sol. On time  *)
			Ge_stControlParamArr[3,5]:= 	No3.GE_SET.stDosingReadyParamArr[5].Val;  (*  Sol. valve Off. time *)
			Ge_stControlParamArr[3,6]:= 	No3.GE_SET.stDosingReadyParamArr[6].Val; (* 300 Cooling air and urea line for test only  *)
			Ge_stControlParamArr[3,7]:= 	No3.GE_SET.stDosingReadyParamArr[7].Val;
			Ge_stControlParamArr[3,8]:= 	No3.GE_SET.stDosingReadyParamArr[8].Val; (* Flushing air line and purging line pulsing   *)
			Ge_stControlParamArr[3,9]:= 	No3.GE_SET.stDosingReadyParamArr[9].Val; (* Flushing purging line only *)
			Ge_stControlParamArr[3,10]:= 	No3.GE_SET.stDosingReadyParamArr[10].Val;
			Ge_stControlParamArr[3,11]:= 	No3.GE_SET.stDosingReadyParamArr[11].Val;
			Ge_stControlParamArr[3,12]:= 	No3.GE_SET.stDosingReadyParamArr[12].Val;
			Ge_stControlParamArr[3,13]:= 	No3.GE_SET.stDosingReadyParamArr[13].Val;
			Ge_stControlParamArr[3,14]:= 	No3.GE_SET.stDosingReadyParamArr[14].Val;
			Ge_stControlParamArr[3,15]:= 	No3.GE_SET.stDosingReadyParamArr[15].Val;
			Ge_stControlParamArr[3,16]:= 	No3.GE_SET.stDosingReadyParamArr[16].Val;



(*
			Ge_uiNOXLaw[engine_number] :=No3.GE_SET.uiNOXLaw;
	(*  NOX target point *)
			Ge_stC4NOX[3,1]:=No3.stC4NOX[1]:=(No3.GE_SET.stC4NOX[1].VAL);
			Ge_stC4NOX[3,2]:=No3.stC4NOX[2]:=(No3.GE_SET.stC4NOX[2].VAL);
			Ge_stC4NOX[3,3]:=No3.stC4NOX[3]:=(No3.GE_SET.stC4NOX[3].VAL);
			Ge_stC4NOX[3,4]:=No3.stC4NOX[4]:=(No3.GE_SET.stC4NOX[4].VAL);
			Ge_stC4NOX[3,5]:=No3.stC4NOX[5]:=(No3.GE_SET.stC4NOX[5].VAL);
			Ge_stC4NOX[3,6]:=No3.stC4NOX[6]:=(No3.GE_SET.stC4NOX[6].VAL);
			Ge_stC4NOX[3,7]:=No3.stC4NOX[7]:=(No3.GE_SET.stC4NOX[7].VAL);
			Ge_stC4NOX[3,8]:=No3.stC4NOX[8]:=(No3.GE_SET.stC4NOX[8].VAL);
			Ge_stC4NOX[3,9]:=No3.stC4NOX[9]:=(No3.GE_SET.stC4NOX[9].VAL);
			Ge_stC4NOX[3,10]:=No3.stC4NOX[10]:=(No3.GE_SET.stC4NOX[10].VAL);
			Ge_stC4NOX[3,11]:=No3.stC4NOX[11]:=(No3.GE_SET.stC4NOX[11].VAL);
			Ge_stC4NOX[3,12]:=No3.stC4NOX[12]:=(No3.GE_SET.stC4NOX[12].VAL);
(*  Dosing Control VV Position *)
			Ge_stB4NOX[3,1]:=No3.stB4NOX[1]:=(No3.GE_SET.stB4NOX[1].VAL);
			Ge_stB4NOX[3,2]:=No3.stB4NOX[2]:=(No3.GE_SET.stB4NOX[2].VAL);
			Ge_stB4NOX[3,3]:=No3.stB4NOX[3]:=(No3.GE_SET.stB4NOX[3].VAL);
			Ge_stB4NOX[3,4]:=No3.stB4NOX[4]:=(No3.GE_SET.stB4NOX[4].VAL);
			Ge_stB4NOX[3,5]:=No3.stB4NOX[5]:=(No3.GE_SET.stB4NOX[5].VAL);
			Ge_stB4NOX[3,6]:=No3.stB4NOX[6]:=(No3.GE_SET.stB4NOX[6].VAL);
			Ge_stB4NOX[3,7]:=No3.stB4NOX[7]:=(No3.GE_SET.stB4NOX[7].VAL);
			Ge_stB4NOX[3,8]:=No3.stB4NOX[8]:=(No3.GE_SET.stB4NOX[8].VAL);
			Ge_stB4NOX[3,9]:=No3.stB4NOX[9]:=(No3.GE_SET.stB4NOX[9].VAL);
			Ge_stB4NOX[3,10]:=No3.stB4NOX[10]:=(No3.GE_SET.stB4NOX[10].VAL);
			Ge_stB4NOX[3,11]:=No3.stB4NOX[11]:=(No3.GE_SET.stB4NOX[11].VAL);
			Ge_stB4NOX[3,12]:=No3.stB4NOX[12]:=(No3.GE_SET.stB4NOX[12].VAL);
(*engine load point*)
			Ge_stA4NOX[3,1]:=No3.stA4NOX[1]:=(No3.GE_SET.stA4NOX[1].VAL);
			Ge_stA4NOX[3,2]:=No3.stA4NOX[2]:=(No3.GE_SET.stA4NOX[2].VAL);
			Ge_stA4NOX[3,3]:=No3.stA4NOX[3]:=(No3.GE_SET.stA4NOX[3].VAL);
			Ge_stA4NOX[3,4]:=No3.stA4NOX[4]:=(No3.GE_SET.stA4NOX[4].VAL);
			Ge_stA4NOX[3,5]:=No3.stA4NOX[5]:=(No3.GE_SET.stA4NOX[5].VAL);
			Ge_stA4NOX[3,6]:=No3.stA4NOX[6]:=(No3.GE_SET.stA4NOX[6].VAL);
			Ge_stA4NOX[3,7]:=No3.stA4NOX[7]:=(No3.GE_SET.stA4NOX[7].VAL);
			Ge_stA4NOX[3,8]:=No3.stA4NOX[8]:=(No3.GE_SET.stA4NOX[8].VAL);
			Ge_stA4NOX[3,9]:=No3.stA4NOX[9]:=(No3.GE_SET.stA4NOX[9].VAL);
			Ge_stA4NOX[3,10]:=No3.stA4NOX[10]:=(No3.GE_SET.stA4NOX[10].VAL);
			Ge_stA4NOX[3,11]:=No3.stA4NOX[11]:=(No3.GE_SET.stA4NOX[11].VAL);
			Ge_stA4NOX[3,12]:=No3.stA4NOX[12]:=(No3.GE_SET.stA4NOX[12].VAL);

(*dosing pid gain parameter *)
			Ge_NOX_PID_GainArr[3,1]:=(No3.GE_SET.NOX_PID_GainArr[1].VAL);
			Ge_NOX_PID_GainArr[3,2]:=(No3.GE_SET.NOX_PID_GainArr[2].VAL);
			Ge_NOX_PID_GainArr[3,3]:=(No3.GE_SET.NOX_PID_GainArr[3].VAL);
			Ge_NOX_PID_GainArr[3,4]:=(No3.GE_SET.NOX_PID_GainArr[4].VAL);
			Ge_NOX_PID_GainArr[3,5]:=(No3.GE_SET.NOX_PID_GainArr[5].VAL);
			Ge_NOX_PID_GainArr[3,6]:=(No3.GE_SET.NOX_PID_GainArr[6].VAL);
			Ge_NOX_PID_GainArr[3,7]:=(No3.GE_SET.NOX_PID_GainArr[7].VAL);
			Ge_NOX_PID_GainArr[3,8]:=(No3.GE_SET.NOX_PID_GainArr[8].VAL);
			Ge_NOX_PID_GainArr[3,9]:=(No3.GE_SET.NOX_PID_GainArr[9].VAL);
			Ge_NOX_PID_GainArr[3,10]:=(No3.GE_SET.NOX_PID_GainArr[10].VAL);
			Ge_NOX_PID_GainArr[3,11]:=(No3.GE_SET.NOX_PID_GainArr[11].VAL);
			Ge_NOX_PID_GainArr[3,12]:=(No3.GE_SET.NOX_PID_GainArr[12].VAL);
			Ge_NOX_PID_GainArr[3,13]:=(No3.GE_SET.NOX_PID_GainArr[13].VAL);
			Ge_NOX_PID_GainArr[3,14]:=(No3.GE_SET.NOX_PID_GainArr[14].VAL);
			Ge_NOX_PID_GainArr[3,15]:=(No3.GE_SET.NOX_PID_GainArr[15].VAL);
			Ge_NOX_PID_GainArr[3,16]:=(No3.GE_SET.NOX_PID_GainArr[16].VAL);

*)

END_PROGRAM