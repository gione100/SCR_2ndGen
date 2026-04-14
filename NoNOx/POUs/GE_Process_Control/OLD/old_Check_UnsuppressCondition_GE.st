(*PROGRAM Check_UnsuppressCondition_GE*)
FUNCTION_BLOCK old_Check_UnsuppressCondition_GE
VAR_IN_OUT
	IN:GE_Typ;
END_VAR

VAR
	iTmp:WORD;
 (*ConvertBit:ConvertBit2Word;*)
	Emergencystop_value1:BOOL;
	Emergencystop_value2:BOOL;
	Emergencystop_value3:BOOL;
	UnsuppressedSupplyUreaInletPDS:UINT:=0;
	Unsuppressed_TDelay_SupplyUreaInletPDS: UINT:=10;
	UnsuppressedDosingUreaFlowmeter:UINT:=0;
	Unsuppressed_TDelay_DosingUreaFlowmeter: UINT:=60;

	UnsuppressedDosingAirOutletPT:UINT:=0;
	Unsuppressed_TDelay_DosingAirOutletPT: UINT:=5;

	UnsuppressedDosingUreaInletPT:UINT:=0;
	Unsuppressed_TDelay_DosingUreaInletPT: UINT:=15;
	diSupplyUreaInletPDS_ENA_SP:BOOL:=FALSE;

	cntReset_Alarm_Delay: UINT;
	SuppressedDosingUreaFlowmeter: UINT;
	suppressed_TDelay_DosingAirOutletPT: UINT;
	chamber_suppress_delay: UINT;
	suppressed_TDelay_SupplyUreaInletPDS: UINT;
	suppressedDosingUreaInletPT: UINT;
	Delay_chamberPDT: UINT;
	chamber_temp_suppress_delay: UINT;

	SuppressedDosingAirOutletPT: UINT;
	suppressblowingairInletPT: UINT;
	suppresschamberInletPT: UINT;
END_VAR
(* // no unSuppress sensor check  *)
IN.Dosing_Urea_Outlet_PT.ENA_SP:= 0;

(* // suppress  condition air sol vv on *)
IF (  IN.Dosing_Air_Sol_VV.VAL ) THEN

	 IN.Dosing_Air_Inlet_PT.ENA_SP:= 0;
	 UnsuppressedDosingAirOutletPT:=UnsuppressedDosingAirOutletPT+1;
		IF(UnsuppressedDosingAirOutletPT>Unsuppressed_TDelay_DosingAirOutletPT*uSeqTick)THEN
		    LP.Dosing_Air_Outlet_PT.ENA_SP:= 0;
		END_IF
	SuppressedDosingAirOutletPT:=0;
ELSE
	SuppressedDosingAirOutletPT:=SuppressedDosingAirOutletPT +1;
	IF(SuppressedDosingAirOutletPT>3*uSeqTick)THEN
		 IN.Dosing_Air_Outlet_PT.ENA_SP:= 1;
		 IN.Dosing_Air_Inlet_PT.ENA_SP:= 1;
	END_IF
	UnsuppressedDosingAirOutletPT:=0;
END_IF



(* // suppress  condition urea sol vv on *)
IF (  IN.Dosing_Urea_Sol_VV.VAL ) THEN
		UnsuppressedDosingUreaInletPT:=UnsuppressedDosingUreaInletPT+1;
		IF(UnsuppressedDosingUreaInletPT>Unsuppressed_TDelay_DosingUreaInletPT*uSeqTick)THEN
			IN.Dosing_Urea_Inlet_PT.ENA_SP:= 0;
		END_IF
	suppressedDosingUreaInletPT:=0;
ELSE
	suppressedDosingUreaInletPT:=suppressedDosingUreaInletPT+1;
	IF(suppressedDosingUreaInletPT>3*uSeqTick)THEN
		 IN.Dosing_Urea_Inlet_PT.ENA_SP:= 1;
	END_IF
	UnsuppressedDosingUreaInletPT:=0;
END_IF


(* // suppress  condition dosing run on*)
IF (  IN.PROCESS_SCR.bDosingRun =1 ) THEN
	IN.Chamber_Inlet_Temp.ENA_SP:= 0;
	IN.Chamber_Inlet_Temp.SP_OPT:= 0;
	IN.Chamber_Outlet_Temp.ENA_SP:=0;
	IN.Chamber_Outlet_Temp.SP_OPT:=0;
	UnsuppressedDosingUreaFlowmeter:=UnsuppressedDosingUreaFlowmeter+1;
	IF( UnsuppressedDosingUreaFlowmeter>Unsuppressed_TDelay_DosingUreaFlowmeter*uSeqTick)THEN
		IN.Dosing_Urea_Flowmeter.ENA_SP:= 0;
	END_IF
	suppressedDosingUreaFlowmeter:=0;
ELSE
	suppressedDosingUreaFlowmeter:=suppressedDosingUreaFlowmeter+1;
	IF(suppressedDosingUreaFlowmeter>3*uSeqTick)THEN
		IN.Chamber_Inlet_Temp.ENA_SP:= 1;
		IN.Chamber_Inlet_Temp.SP_OPT:= 2;
		IN.Chamber_Outlet_Temp.ENA_SP:=1;
		IN.Chamber_Outlet_Temp.SP_OPT:=2;
		(*IN.Dosing_Urea_Flowmeter.ENA_SP:= 1;*)
	END_IF
	UnsuppressedDosingUreaFlowmeter:=0;
END_IF

(* // suppress  condition engine run on, GE tier III active*)
IF ( IN.Engine_Running.PV ) THEN
	IF (IN.GE_SET.stControlParam[2].VAL)THEN  (*bypass option on*)
		IF( IN.Bypass_Sys_Active.PV)THEN
			IN.Blower_Air_Inlet_PT.ENA_SP:= 0;
			suppressblowingairInletPT:=0;
		ELSE
			suppressblowingairInletPT:=suppressblowingairInletPT+1;
			IF(suppressblowingairInletPT>3*uSeqTick)THEN
				IN.Blower_Air_Inlet_PT.ENA_SP:= 1;
			END_IF

		END_IF
	ELSE
		IF( IN.SCR_Active.PV)THEN
			IN.Blower_Air_Inlet_PT.ENA_SP:= 0;
			suppressblowingairInletPT:=0;
		ELSE
			suppressblowingairInletPT:=suppressblowingairInletPT+1;
			IF(suppressblowingairInletPT>3*uSeqTick)THEN
				IN.Blower_Air_Inlet_PT.ENA_SP:= 1;
			END_IF
		END_IF
	END_IF
END_IF
(* // suppress  condition engine run on, GE tier III active and engine load >25%*)
(*IF ( IN.Engine_Running.PV AND IN.SCR_Active.PV AND IN.Engine_Load.PV > 25) THEN*)
IF ( IN.Engine_Running.PV AND IN.Engine_Load.PV > 25 ) THEN  (*Bypass_Sys_Active*)
	IF (IN.GE_SET.stControlParam[2].VAL)THEN  (*bypass option on*)
		IF( IN.Bypass_Sys_Active.PV)THEN

			IN.Chamber_PDT.ENA_SP :=0;
			IN.Chamber_PDT.SP_OPT :=0;
			suppresschamberInletPT:=0;
		ELSE
			suppresschamberInletPT:=suppresschamberInletPT+1;
			IF(suppresschamberInletPT>3*uSeqTick)THEN
				IN.Chamber_PDT.ENA_SP :=1;
				IN.Chamber_PDT.SP_OPT :=2;
			END_IF

		END_IF
	ELSE
		IF( IN.SCR_Active.PV)THEN
			IN.Chamber_PDT.ENA_SP :=0;
			IN.Chamber_PDT.SP_OPT :=0;
			suppresschamberInletPT:=0;
		ELSE
			suppresschamberInletPT:=suppresschamberInletPT+1;
			IF(suppresschamberInletPT>3*uSeqTick)THEN
				IN.Chamber_PDT.ENA_SP :=1;
				IN.Chamber_PDT.SP_OPT :=2;
			END_IF
		END_IF
	END_IF
END_IF



END_FUNCTION_BLOCK