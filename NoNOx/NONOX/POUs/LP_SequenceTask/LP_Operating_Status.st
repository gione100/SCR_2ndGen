PROGRAM LP_Operating_Status

VAR
		operation:STRING;
	operation_LED: BOOL;
END_VAR
VAR_INPUT
	operation_Time: UDINT;
END_VAR
(*Show op status is high priority status*)

	IF(stInterface.Bits.UreaTankInterlockOkay=0 OR
	stInterface.Bits.SupplyUnitInterfaceOkay=0 OR
	stInterface.Bits.DosingUnitInterfaceOkay=0 OR
	stInterface.Bits.SootblowerInterfaceOkay=0 OR
	stInterface.Bits.BypassInterfaceOkay=0 OR
	iStatusActive.Bits.DosingSystemReady=0
	)THEN
			LP.OP_Status_Priority:=0;
			operation:='-'; (*abnormal status*)
	END_IF
	
	IF(iStatusActive.Bits.DosingSystemReady=1)THEN
		operation:='Dosing SYS. Ready'; (*normal status*)
		iStatusActive.Bits.DosingSystemReady;
		LP.OP_Status_Priority:=1;
		operation_Time:=0;
	END_IF



	IF(iStatus.Data= stHeatingEG OR (LP.Engage_SCR.PV=1 AND ams.iLowSulfurSupplied=1))THEN (*512*)
		operation:='Heating';
		LP.OP_Status_Priority:=2;
	END_IF



	IF(	LP.Engine_Running.PV=1 AND LP.Engine_Load.PV >=10 AND LP.Engage_SCR.PV=1 AND
		LP.Chamber_Inlet_Temp.PV >LP.Chamber_Inlet_Temp.VLO AND
		LP_UDC.Temp_For_Udc_Inlet_Mean.PV > LP_UDC.Temp_For_Udc_Inlet_TP.VAL AND
		LP_UDC.Temp_For_Udc_Outlet.PV > LP_UDC.Temp_For_Udc_Outlet_TP.VAL)THEN
		operation:='Heating Complete';
		LP.HeatingComplete:=1;
		LP.OP_Status_Priority:=3;
	ELSIF(
			(LP.Enable_Reducing_Agent.PV=0)
			OR(LP.All_Flow_Through.PV=0)
			OR(  LP.Chamber_Inlet_Temp.PV <=  stDosingReadyParam.ChamberTempLowLimit-5)
			OR( aiUDCinletTempMean <=  stDosingReadyParam.UDCinletTempSetValue-5)
			OR( LP_UDC.Temp_For_Udc_Outlet.PV <=  stDosingReadyParam.UDCoutletTempSetValue-5)
			OR (  LP.Dosing_Air_Inlet_PT.PV<= LP.Dosing_Air_Inlet_PT.VLL)
			OR (LP.Dosing_Air_Outlet_PT.PV<= LP.Dosing_Air_Outlet_PT.VLL)
		) THEN
		LP.HeatingComplete:=0;
	END_IF


	IF(iStatus.Data= stCooling)THEN
		operation:='Dosing Cooling';
		operation_Time:=LP.PROCESS_SCR.iCoolingTime;
		operation_LED:=CoolingActive;
		(*LP.PROCESS_SCR.bCoolingTimeEnable =1 -> show time*)
		(* LP.sdtRemainTime;  time value *)
		(* LP.CoolingActive:=1;  -> led on and time value off*)
		LP.OP_Status_Priority:=4;
	END_IF
	IF(iStatus.Data= stUreaInjection)THEN
		operation:='Dosing Run';
		operation_Time:=TIME_TO_UDINT(timSCRRunningNow);
		operation_LED:=LP.PROCESS_SCR.bDosingRun;
		(* LP.sdtRemainTime;  time value *)
		LP.OP_Status_Priority:=5;
		(*LP.SCR_Active.PV =1 -> show time value and led on*)
	END_IF
	IF( iStatus.Data= stFlushing)THEN
		operation:='Dosing Flushing';
		 operation_Time:=LP.PROCESS_SCR.iFlushingTime;
		operation_LED:=LP.PROCESS_SCR.bFlushingRun;
		(* LP.sdtRemainTime;  time value *)
		LP.OP_Status_Priority:=6;
		(*LP.PROCESS_SCR.bFlushingTimeEnable =1-> show time and led on*)
	END_IF

	IF(  iStatus.Data= stVenting)THEN
		operation:='Venting';
		(* LP.sdtRemainTime;  time value *)
		operation_Time:=LP.PROCESS_SCR.iVentingTime;
		LP.OP_Status_Priority:=7;
	END_IF
	IF( iStatus.Data= stSealing)THEN
		operation:='Sealing';
		operation_Time:=LP.PROCESS_SCR.iSealingTime;
		LP.OP_Status_Priority:=8;
		operation_Time:=0;
	END_IF



	IF( iStatus.Data= stRegeneration )THEN
		operation:='Regeneration';
		(* LP.sdtRemainTime;  time value *)
		LP.OP_Status_Priority:=9;

		IF (  LP.Chamber_Inlet_Temp.PV >=  stRegenerationParam.rChamberInletTempStable) THEN
			operation_LED:=1;
		ELSIF (  LP.Chamber_Inlet_Temp.PV <  stRegenerationParam.rChamberInletTempStableLow) THEN
			operation_LED:=0;
		END_IF;
		operation_Time := LP.PROCESS_SCR.iRegenerationTime;
		(*LP.PROCESS_SCR.bFlushingTimeEnable =1-> show time and led on*)
	END_IF


	IF(iStatus.Data= stStandbyHeat )THEN
		operation:='Standby Heat';
		(* LP.sdtRemainTime;  time value *)
		LP.OP_Status_Priority:=10;
		(*LP.PROCESS_SCR.bFlushingTimeEnable =1-> show time and led on*)
	END_IF
	
	LP.OP_Status:=operation;
END_PROGRAM