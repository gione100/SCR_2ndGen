PROGRAM GE_Operating_Status_NO3

VAR
	operation:STRING;
	operation_LED:BOOL;
	operation_Time:UDINT;
	delay_1: UINT;
END_VAR
(*Show op status is high priority status*)

IF(No3.Engine_Running.PV=0 OR  No3.SCR_Ready.PV=0 OR CMN.Supply_Pump_Auto.PV=0)THEN
	No3.OP_Status_Priority:=0;
	IF (No3.GE_SET.stControlParam[2].VAL=0)THEN
		operation:='-'; (*abnormal status*)
	ELSE
		IF (No3.Bypass_Sys_Ready.PV=0 )THEN
			operation:='-';
		END_IF
	END_IF
END_IF

IF(No3.SCR_Ready.PV=1)THEN
	delay_1:=	delay_1+1;
	IF(	delay_1>3)THEN
		operation:='Dosing SYS. Ready'; (*normal status*)
		No3.OP_Status_Priority:=1;
	END_IF
ELSE
	delay_1:=0;
END_IF
IF (No3.GE_SET.stControlParam[2].VAL=1)THEN  (* with Bypass system  *)
	IF(No3.Engine_Running.PV=1 AND No3.Engine_Load.PV >=10 AND No3.Engage_SCR_Temp=1)THEN
		operation:='Heating';
		No3.OP_Status_Priority:=2;
	END_IF
ELSE(* without Bypass system  *)
	IF(No3.Engine_Running.PV=1)THEN
		operation:='Heating';
		No3.OP_Status_Priority:=2;
	END_IF
END_IF

IF (No3.GE_SET.stControlParam[2].VAL=1)THEN  (* with Bypass system  *)
	IF( No3.Chamber_Inlet_Temp.PV >No3.Chamber_Inlet_Temp.VLO AND No3.Chamber_Outlet_Temp.PV >No3.Chamber_Outlet_Temp.VLO)THEN
		operation:='Heating Complete';
		No3.HeatingComplete:=1;
		No3.OP_Status_Priority:=3;
	ELSE
		No3.HeatingComplete:=0;
	END_IF
ELSE
	IF( No3.Chamber_Inlet_Temp.PV >No3.Chamber_Inlet_Temp.VLO AND No3.Chamber_Outlet_Temp.PV >No3.Chamber_Outlet_Temp.VLO)THEN
		operation:='Heating Complete';
		No3.HeatingComplete:=1;
		No3.OP_Status_Priority:=3;
	ELSE
		No3.HeatingComplete:=0;
	END_IF
END_IF

IF(No3.CoolingActive=0 AND  No3.iCoolingState>1)THEN
	operation:='Dosing Cooling';
     operation_Time:=No3.PROCESS_SCR.iCoolingTime;
	 operation_LED:=No3.PROCESS_SCR.bCoolingTimeEnable;

	(*No3.PROCESS_SCR.bCoolingTimeEnable =1 -> show time*)
	(* No3.sdtRemainTime;  time value *)
	(* No3.CoolingActive:=1;  -> led on and time value off cooling complete*)
	No3.OP_Status_Priority:=4;
END_IF
IF(No3.iUreaInjectionState =20)THEN
	operation:='Dosing Run';
  		operation_Time:=TIME_TO_UDINT(No3.timSCRRunningNow);
	operation_LED:=No3.PROCESS_SCR.bDosingRun;
	(* No3.sdtRemainTime;  time value *)
	No3.OP_Status_Priority:=5;
	(*No3.SCR_Active.PV =1 -> show time value and led on*)
END_IF
IF( No3.CoolingActive=0
AND (No3.iFlushingState >1 )
 )THEN
	operation:='Dosing Flushing';
 	operation_Time:=No3.PROCESS_SCR.iFlushingTime;
	operation_LED:=No3.PROCESS_SCR.bFlushingRun;
	(* No3.sdtRemainTime;  time value *)
	No3.OP_Status_Priority:=6;
	(*No3.PROCESS_SCR.bFlushingTimeEnable =1-> show time and led on*)
END_IF

No3.OP_Status:=operation;
END_PROGRAM