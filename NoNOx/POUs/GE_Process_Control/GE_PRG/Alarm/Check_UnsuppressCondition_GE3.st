(*PROGRAM Check_UnsuppressCondition_GE*)
PROGRAM Check_UnsuppressCondition_GE3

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
	suppressedDosingUreaFlowmeter1: INT;
	suppresschamberInletPT2: UINT;
	suppressedchamberoutTemp: UINT;
	suppressedchamberinTemp: UINT;
	nTestState: USINT;
END_VAR
(* // no unSuppress sensor check  *)
No3.Dosing_Urea_Outlet_PT.ENA_SP:= 0;

(* // suppress  condition air sol vv on *)
IF (  No3.Dosing_Air_Sol_VV.VAL =1) THEN
	 No3.Dosing_Air_Inlet_PT.ENA_SP:= 0;
	 UnsuppressedDosingAirOutletPT:=UnsuppressedDosingAirOutletPT+1;
		IF(UnsuppressedDosingAirOutletPT>Unsuppressed_TDelay_DosingAirOutletPT*uMainTick)THEN
		    No3.Dosing_Air_Outlet_PT.ENA_SP:= 0;
			UnsuppressedDosingAirOutletPT:= Unsuppressed_TDelay_DosingAirOutletPT*50 +1;
		END_IF
	SuppressedDosingAirOutletPT:=0;
ELSE
	SuppressedDosingAirOutletPT:=SuppressedDosingAirOutletPT +1;
	IF(SuppressedDosingAirOutletPT>10)THEN
		 No3.Dosing_Air_Outlet_PT.ENA_SP:= 1;
		 No3.Dosing_Air_Inlet_PT.ENA_SP:= 1;
		SuppressedDosingAirOutletPT:= SuppressedDosingAirOutletPT +2;
	END_IF
	UnsuppressedDosingAirOutletPT:=0;
END_IF



(* // suppress  condition urea sol vv on *)
IF (  No3.Dosing_Urea_Sol_VV.VAL =1) THEN
		UnsuppressedDosingUreaInletPT:=UnsuppressedDosingUreaInletPT+1;
		IF(UnsuppressedDosingUreaInletPT>Unsuppressed_TDelay_DosingUreaInletPT*uMainTick)THEN
			No3.Dosing_Urea_Inlet_PT.ENA_SP:= 0;
			UnsuppressedDosingUreaInletPT:= Unsuppressed_TDelay_DosingUreaInletPT*50+1;
		END_IF
	suppressedDosingUreaInletPT:=0;
ELSE
	suppressedDosingUreaInletPT:=suppressedDosingUreaInletPT+1;
	IF(suppressedDosingUreaInletPT>10)THEN
		 No3.Dosing_Urea_Inlet_PT.ENA_SP:= 1;
		suppressedDosingUreaInletPT:= 10+1;
	END_IF
	UnsuppressedDosingUreaInletPT:=0;
END_IF

IF (No3.PROCESS_SCR.bDosingAutomode=0) THEN
		(* // suppress  condition dosing run on*)
		IF ( No3.Dosing_Urea_Sol_VV.VAL =1 ) THEN
			No3.Chamber_Outlet_Temp.ENA_SP:=0;
			suppressedchamberoutTemp:=0;
		(*ELSIF( 	No3.Chamber_Outlet_Temp.LL=1 OR No3.Chamber_Outlet_Temp.HH=1 )THEN
				No3.Chamber_Outlet_Temp.ENA_SP:=1;
				No3.Chamber_Outlet_Temp.SP_OPT:=2;*)
		ELSE
				suppressedchamberoutTemp:=suppressedchamberoutTemp+1;
					IF(suppressedchamberoutTemp>5*uMainTick)THEN
						No3.Chamber_Outlet_Temp.ENA_SP:=1;
						No3.Chamber_Outlet_Temp.SP_OPT:=2;
						suppressedchamberoutTemp:= 5*50+1;
					END_IF
		END_IF
		
		
		IF ( No3.Dosing_Urea_Sol_VV.VAL =1 ) THEN
			No3.Chamber_Inlet_Temp.ENA_SP:= 0;
			suppressedchamberinTemp:=0;
		(*ELSIF( 	No3.Chamber_Inlet_Temp.LL=1 OR No3.Chamber_Inlet_Temp.HH=1)THEN
				No3.Chamber_Inlet_Temp.ENA_SP:= 1;
				No3.Chamber_Inlet_Temp.SP_OPT:= 2;
		*)
		ELSE
				suppressedchamberinTemp:=suppressedchamberinTemp+1;
					IF(suppressedchamberinTemp>5*uMainTick)THEN
						No3.Chamber_Inlet_Temp.ENA_SP:= 1;
						No3.Chamber_Inlet_Temp.SP_OPT:= 2;
						suppressedchamberinTemp:= 5*50+1;
					END_IF
		END_IF
END_IF


(* // suppress  condition dosing run on*)
IF ( No3.Dosing_Urea_Sol_VV.VAL =1 )THEN
		suppressedDosingUreaFlowmeter:=0;
		IF(No3.Dosing_Urea_Flowmeter.HH=0 AND No3.Dosing_Urea_Flowmeter.LL=0 ) THEN
			UnsuppressedDosingUreaFlowmeter:=UnsuppressedDosingUreaFlowmeter+1;
			IF( UnsuppressedDosingUreaFlowmeter>Unsuppressed_TDelay_DosingUreaFlowmeter*uMainTick)THEN
				No3.Dosing_Urea_Flowmeter.ENA_SP:= 0;
				UnsuppressedDosingUreaFlowmeter:= Unsuppressed_TDelay_DosingUreaFlowmeter*50+1;
			END_IF
		END_IF
(*ELSIF(No3.Dosing_Urea_Flowmeter.HH=1 OR No3.Dosing_Urea_Flowmeter.LL=1 ) THEN
		UnsuppressedDosingUreaFlowmeter:=0;
		No3.Dosing_Urea_Flowmeter.ENA_SP:= 1;
*)
ELSE
		suppressedDosingUreaFlowmeter:=suppressedDosingUreaFlowmeter+1;
		IF(suppressedDosingUreaFlowmeter>10*uMainTick)THEN
			No3.Dosing_Urea_Flowmeter.ENA_SP:= 1;
			suppressedDosingUreaFlowmeter:= 5*50+1;
			UnsuppressedDosingUreaFlowmeter:=0;
		END_IF
END_IF

(* // suppress  condition engine run on, GE tier III active*)
IF ( No3.Engine_Running.PV ) THEN
	IF (No3.GE_SET.stControlParam[2].VAL)THEN  (*bypass option on*)
		IF( No3.Bypass_Sys_Active.PV)THEN
			No3.Blower_Air_Inlet_PT.ENA_SP:= 0;
			suppressblowingairInletPT:=0;
		ELSE
			suppressblowingairInletPT:=suppressblowingairInletPT+1;
			IF(suppressblowingairInletPT>3*uMainTick)THEN
				No3.Blower_Air_Inlet_PT.ENA_SP:= 1;
				suppressblowingairInletPT:= 3*50+1;
			END_IF

		END_IF
	ELSE
		IF( No3.bSootBlowing)THEN
			No3.Blower_Air_Inlet_PT.ENA_SP:= 0;
			suppressblowingairInletPT:=0;
		ELSE
			suppressblowingairInletPT:=suppressblowingairInletPT+1;
			IF(suppressblowingairInletPT>3*uMainTick)THEN
				No3.Blower_Air_Inlet_PT.ENA_SP:= 1;
				suppressblowingairInletPT:=3*50+1;
			END_IF
		END_IF
	END_IF
END_IF
(* // suppress  condition engine run on, GE tier III active and engine load >25%*)
(*IF ( No3.Engine_Running.PV AND No3.SCR_Active.PV AND No3.Engine_Load.PV > 25) THEN*)
IF ( No3.Engine_Running.PV   ) THEN  (*Bypass_Sys_Active*)
		IF (No3.GE_SET.stControlParam[2].VAL)THEN  (*bypass option on*)
				IF( No3.Bypass_Sys_Active.PV)THEN
					No3.Chamber_PDT.ENA_SP :=0;
					No3.Chamber_PDT.SP_OPT :=0;
					suppresschamberInletPT:=0;
				ELSE
					suppresschamberInletPT:=suppresschamberInletPT+1;
					IF(suppresschamberInletPT>3*uMainTick)THEN
						No3.Chamber_PDT.ENA_SP :=1;
						No3.Chamber_PDT.SP_OPT :=2;
						suppresschamberInletPT:= 3*50+1;
					END_IF
		
				END_IF
		ELSE
				IF( No3.Dosing_Urea_Sol_VV.VAL =1)THEN
					No3.Chamber_PDT.ENA_SP :=0;
					No3.Chamber_PDT.SP_OPT :=0;
					suppresschamberInletPT:=0;
				(*ELSIF( No3.Chamber_PDT.HH=1 OR No3.Chamber_PDT.LO=1)THEN
						No3.Chamber_PDT.ENA_SP :=1;
						No3.Chamber_PDT.SP_OPT :=2;
*)
				ELSE
					suppresschamberInletPT:=suppresschamberInletPT+1;
					IF(suppresschamberInletPT>5*uMainTick)THEN
						No3.Chamber_PDT.ENA_SP :=1;
						No3.Chamber_PDT.SP_OPT :=2;
						suppresschamberInletPT:= 5*50+1;
					END_IF
				END_IF
		END_IF
		suppresschamberInletPT2:=0;
ELSE
			No3.Chamber_PDT.ENA_SP :=1;
			No3.Chamber_PDT.SP_OPT :=2;
END_IF



END_PROGRAM