PROGRAM GE_Operating_Status_NO4

VAR
	operation:STRING;
	operation_LED:BOOL;
	operation_Time:UDINT;
	delay_1: UINT;
END_VAR
(*Show op status is high priority status*)

IF(No4.Engine_Running.PV=0 OR  No4.SCR_Ready.PV=0 OR CMN.Supply_Pump_Auto.PV=0)THEN
	No4.OP_Status_Priority:=0;
	IF (No4.GE_SET.stControlParam[2].VAL=0)THEN
		operation:='-'; (*abnormal status*)
	ELSE
		IF (No4.Bypass_Sys_Ready.PV=0 )THEN
			operation:='-';
		END_IF
	END_IF
END_IF

IF(No4.SCR_Ready.PV=1)THEN
	delay_1:=	delay_1+1;
	IF(	delay_1>3)THEN
		operation:='Dosing SYS. Ready'; (*normal status*)
		No4.OP_Status_Priority:=1;
	END_IF
ELSE
	delay_1:=0;
END_IF
IF (No4.GE_SET.stControlParam[2].VAL=1)THEN  (* with Bypass system  *)
	IF(No4.Engine_Running.PV=1 AND No4.Engine_Load.PV >=10 AND No4.Engage_SCR_Temp=1)THEN
		operation:='Heating';
		No4.OP_Status_Priority:=2;
	END_IF
ELSE(* without Bypass system  *)
	IF(No4.Engine_Running.PV=1)THEN
		operation:='Heating';
		No4.OP_Status_Priority:=2;
	END_IF
END_IF

IF (No4.GE_SET.stControlParam[2].VAL=1)THEN  (* with Bypass system  *)
	IF( No4.Chamber_Inlet_Temp.PV >No4.Chamber_Inlet_Temp.VLO AND No4.Chamber_Outlet_Temp.PV >No4.Chamber_Outlet_Temp.VLO)THEN
		operation:='Heating Complete';
		No4.HeatingComplete:=1;
		No4.OP_Status_Priority:=3;
	ELSE
		No4.HeatingComplete:=0;
	END_IF
ELSE
	IF( No4.Chamber_Inlet_Temp.PV >No4.Chamber_Inlet_Temp.VLO AND No4.Chamber_Outlet_Temp.PV >No4.Chamber_Outlet_Temp.VLO)THEN
		operation:='Heating Complete';
		No4.HeatingComplete:=1;
		No4.OP_Status_Priority:=3;
	ELSE
		No4.HeatingComplete:=0;
	END_IF
END_IF

IF(No4.CoolingActive=0 AND  No4.iCoolingState>1)THEN
	operation:='Dosing Cooling';
     operation_Time:=No4.PROCESS_SCR.iCoolingTime;
	 operation_LED:=No4.PROCESS_SCR.bCoolingTimeEnable;

	(*No4.PROCESS_SCR.bCoolingTimeEnable =1 -> show time*)
	(* No4.sdtRemainTime;  time value *)
	(* No4.CoolingActive:=1;  -> led on and time value off cooling complete*)
	No4.OP_Status_Priority:=4;
END_IF
IF(No4.iUreaInjectionState =20)THEN
	operation:='Dosing Run';
  		operation_Time:=TIME_TO_UDINT(No4.timSCRRunningNow);
	operation_LED:=No4.PROCESS_SCR.bDosingRun;
	(* No4.sdtRemainTime;  time value *)
	No4.OP_Status_Priority:=5;
	(*No4.SCR_Active.PV =1 -> show time value and led on*)
END_IF
IF( No4.CoolingActive=0
AND (No4.iFlushingState >1 )
 )THEN
	operation:='Dosing Flushing';
 	operation_Time:=No4.PROCESS_SCR.iFlushingTime;
	operation_LED:=No4.PROCESS_SCR.bFlushingRun;
	(* No4.sdtRemainTime;  time value *)
	No4.OP_Status_Priority:=6;
	(*No4.PROCESS_SCR.bFlushingTimeEnable =1-> show time and led on*)
END_IF

No4.OP_Status:=operation;
END_PROGRAM