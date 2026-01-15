FUNCTION_BLOCK GE_Operating_Status
VAR_IN_OUT
	IN:GE_Typ;
END_VAR
VAR
		operation:STRING;
END_VAR
(*Show op status is high priority status*)

IF(IN.Engine_Running.PV=0 OR  IN.SCR_Ready.PV=0 OR CMN.Supply_Pump_Auto.PV=0)THEN
	IN.OP_Status_Priority:=0;
	IF (IN.GE_SET.stControlParam[2].VAL=0)THEN
		operation:='-'; (*abnormal status*)
	ELSE
		IF (IN.Bypass_Sys_Ready.PV=0 )THEN
			operation:='-';
		END_IF
	END_IF
END_IF

IF(IN.SCR_Ready.PV=1)THEN
	operation:='Dosing System Ready'; (*normal status*)
	IN.OP_Status_Priority:=1;
END_IF
IF(IN.Engine_Running.PV=1 AND in.Engine_Load.PV >10 AND IN.SCR_Allowed_Start_Temp=1)THEN
	operation:='Heating';
	IN.OP_Status_Priority:=2;
END_IF
IF(IN.Engine_Running.PV=1 AND in.Engine_Load.PV >10 AND IN.SCR_Allowed_Start_Temp=1 AND IN.Chamber_Inlet_Temp.PV >IN.Chamber_Inlet_Temp.VLO AND IN.Chamber_Outlet_Temp.PV >IN.Chamber_Outlet_Temp.VLO)THEN
	operation:='Heating Complete';
	IN.OP_Status_Priority:=3;
END_IF
IF(IN.PROCESS_SCR.bCooling=1)THEN
	operation:='Dosing Cooling';
	(*IN.PROCESS_SCR.bCoolingTimeEnable =1 -> show time*)
	(* IN.sdtRemainTime;  time value *)
	(* IN.CoolingActive:=1;  -> led on and time value off*)
	IN.OP_Status_Priority:=4;
END_IF
IF(IN.PROCESS_SCR.bDosingRun=1)THEN
	operation:='Dosing Run';
	(* IN.sdtRemainTime;  time value *)
	IN.OP_Status_Priority:=5;
	(*IN.SCR_Active.PV =1 -> show time value and led on*)
END_IF
IF( IN.PROCESS_SCR.bFlushingRun=1 )THEN
	operation:='Dosing Flushing';
	(* IN.sdtRemainTime;  time value *)
	IN.OP_Status_Priority:=6;
	(*IN.PROCESS_SCR.bFlushingTimeEnable =1-> show time and led on*)
END_IF


END_FUNCTION_BLOCK