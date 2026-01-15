PROGRAM SequenceTaskGE_No4  (*  100ms  process sequence task*)
VAR_IN_OUT
	IN:GE_Typ;
END_VAR
VAR
	EngineNumber:UINT:=4;
	iSequenceCnt:UINT:=0;
	DosingUnitRunningGE:DosingUnitRunningFB;
	test: INT;
	SootBlowingmanualstart: BOOL; (*1 start, 0 stop*)
	bFirstRun: BOOL;

	lowsulfur_value_update: BOOL:=TRUE;
	countsupplypump1: UINT;
	countsupplypump2: UINT;
	countsupplypump3: UINT;
	countsupplypump4: UINT;
	LIDosingSP: BOOL;
	rOutputSet_ChamberLowLowAlarmSP: REAL;
	rOutputSet_ChamberLowAlarmSP: REAL;
END_VAR
iSequenceCnt:=iSequenceCnt+1;
No4.EngineNumber:=EngineNumber;
GE_Operating_Status_NO4();


	IF (No4.Engage_SCR.PV) THEN (* G/E Tier III preparation mode*)
		IF (No4.Engage_SCR_Temp=0) THEN
			No4.SCR_Allowed_Stop_Temp:=0;
			No4.Engage_SCR_Temp:=1;
			No4.SCR_Allowed_Start_Temp:=0;
(*			No4.GE_TIER2_MODE_Active := 0;
			No4.bDosingUnitStop := 0;*)
		ELSE
			No4.SCR_Allowed_Stop_Temp:=0;
			No4.Engage_SCR_Temp:=1;
			No4.SCR_Allowed_Start_Temp:=0;
(*			No4.GE_TIER2_MODE_Active := 0;
			No4.bDosingUnitStop := 0;*)
		END_IF;
	END_IF;

	IF (No4.SCR_Allowed_Start.PV) THEN (* G/E Tier III mode'  *)
		IF (No4.SCR_Allowed_Start_Temp=0) THEN
			No4.SCR_Allowed_Stop_Temp:=0;
			No4.Engage_SCR_Temp:=0;
			No4.SCR_Allowed_Start_Temp:=1;
(*			No4.GE_TIER2_MODE_Active := 0;
			No4.bDosingUnitStop := 0;*)
		ELSE
			No4.SCR_Allowed_Stop_Temp:=0;
			No4.Engage_SCR_Temp:=0;
			No4.SCR_Allowed_Start_Temp:=1;
(*			No4.GE_TIER2_MODE_Active := 0;
			No4.bDosingUnitStop := 0;*)
		END_IF;
	END_IF;


	IF (No4.SCR_Allowed_Stop.PV) THEN (*G/E Tier II mode'   *)
		IF (No4.SCR_Allowed_Stop_Temp=0) THEN
			No4.SCR_Allowed_Stop_Temp:=1;
			No4.Engage_SCR_Temp:=0;
			No4.SCR_Allowed_Start_Temp:=0;
			(*No4.GE_TIER2_MODE_Active := 0;

			No4.bDosingUnitStop := 0;*)
		ELSE
			No4.SCR_Allowed_Stop_Temp:=1;
			No4.Engage_SCR_Temp:=0;
			No4.SCR_Allowed_Start_Temp:=0;
(*			No4.GE_TIER2_MODE_Active := 0;

			No4.bDosingUnitStop := 0;*)
		END_IF;
	END_IF;

	IF( No4.SCR_Allowed_Stop_Temp=0
		AND No4.Engage_SCR_Temp=0
		AND No4.SCR_Allowed_Start_Temp=0) THEN
(*		No4.GE_TIER2_MODE_Active := 1;*)
			No4.SCR_Allowed_Stop_Temp:=1;
	END_IF;

	IF( No4.SCR_Allowed_Stop_Temp=1
		AND No4.SCR_Allowed_Start_Temp=1) THEN
(*		No1.GE_TIER2_MODE_Active := 1;*)
			No4.SCR_Allowed_Stop_Temp:=1;
			No4.SCR_Allowed_Start_Temp:=0;
	END_IF;

	IF(No4.SCR_Allowed_Stop_Temp=1)THEN
			No4.bDosingUnitStop := 0;
			No4.bSootBlowingStop :=0;

			No4.iDosingPIDCnt:=0;
	END_IF;


IF (LP_SET.stSystemParam[9].VAL=1) THEN   (*  GE No1 enabled *)
(*	Check_Alarm_GE(IN:=No3);*)

	HMIDownload_GE_NO4(); (* HMI Parameter Update *)
	IF (No4.Engine_Running.PV ) THEN (* engine running *)
			(* soot blowing *)
			IF (No4.SCR_Remote_Mode.PV) AND ( No4.bDosingUnitStop=0) AND (No4.bSootBlowingStop=0) THEN  (* Remote mode and Dosing Unit Stop *)
				IF ( No4.Blower_Air_Inlet_PT.LL=0) THEN
					IF (No4.GE_SET.stControlParam[2].VAL)THEN  (* with Bypass system  *)
							IF (No4.Bypass_Sys_Active.PV) THEN
								IF (No4.bSootBlowing =0) THEN
									No4.bSootBlowing :=1;
									No4.iSootBlowingState:=0;
									No4.iSootBlowingCnt:=0;
								END_IF;
							END_IF;
					ELSE  								(* without By pass system  *)
						IF (No4.bSootBlowing =0) THEN
							No4.bSootBlowing :=1;
							No4.iSootBlowingState:=0;
							No4.iSootBlowingCnt:=0;
						END_IF;
					END_IF;
				END_IF;
			END_IF;


			IF (
				(No4.SCR_Allowed_Start_Temp) AND (*  Dosing allowed , Tier III mode on*)
				(No4.SCR_Ready.PV) AND (* scr ready on*)
				(No4.SCR_Remote_Mode.PV) AND  (*GE SCR remote mode *)
				(No4.Chamber_Inlet_Temp.PV >= No4.Chamber_Inlet_Temp.VLO) AND
				(No4.Chamber_Outlet_Temp.PV >= No4.Chamber_Outlet_Temp.VLO) AND
				(No4.Engine_Load.PV >=10) (*engine load > 10%*)AND
				(bScrStopFromSupplyUnit=0)AND
				No4.PROCESS_SCR.bDosingAutomode=0
				) THEN
						IF (No4.iFlushingEnable=0) THEN
							Supply_Req.Request_GE[EngineNumber] :=1; (* Supply pump start *)
							IF( SupplyStarter.iNo1SupplyPumpRunning=0 AND SupplyStarter.iNo2SupplyPumpRunning=0)THEN
									countsupplypump1:=countsupplypump1+1;
									IF( countsupplypump1< 30)THEN
										SupplyPumpStart:=1;
									END_IF;
							ELSE
								countsupplypump1:=0;
											IF (No4.CoolingRun=1) THEN
												IF (No4.CoolingActive) THEN
														IF (No4.bUreaInjection=0) THEN
																	IF (No4.GE_SET.stControlParam[2].VAL) THEN
																		IF (No4.Bypass_Sys_Active.PV) THEN
																			No4.bUreaInjection:=1;(* wait until bypass sys is active  safety code *)
																			No4.iCoolingState :=30;
																			No4.iCoolingCnt:=0;
																		END_IF;
																	ELSE
																			IF( SupplyStarter.iNo1SupplyPumpRunning=1 OR SupplyStarter.iNo2SupplyPumpRunning=1)THEN
																					No4.bUreaInjection:=1;
																					No4.iCoolingState :=30;
																					No4.iCoolingCnt:=0;
																			END_IF
																	END_IF;
														END_IF;
												END_IF;
											ELSE
												IF (No4.bUreaInjection=0) THEN
													No4.CoolingRun:=1;
												END_IF;
											END_IF;
							END_IF;

						END_IF;
			ELSIF (
				(No4.SCR_Allowed_Start_Temp=0) OR (*  Dosing allowed , Tier III mode on*)
				(No4.SCR_Ready.PV=0) OR (* scr ready on*)
				(No4.SCR_Remote_Mode.PV=0) OR  (*GE SCR remote mode *)
				(No4.Chamber_Inlet_Temp.PV < No4.Chamber_Inlet_Temp.VLL) OR
				(No4.Chamber_Outlet_Temp.PV < No4.Chamber_Outlet_Temp.VLL) OR
				(No4.Engine_Load.PV <10) (*engine load > 10%*)OR
				(bScrStopFromSupplyUnit=1)
				) THEN(*dosing allowed is not*)
				countsupplypump1:=0;
				IF (No4.CoolingRun) THEN
			 		IF (No4.iCoolingState<30) THEN
						No4.iCoolingState :=30;
						No4.iCoolingCnt:=0;
					END_IF;
				END_IF;
				IF ( SupplyUnitRunning) AND (Supply_Req.Request_GE[EngineNumber]) THEN
						Supply_Req.Request_GE[EngineNumber]:=0;

				END_IF;
				IF (No4.CoolingActive) THEN
					No4.CoolingActive:=0;
				END_IF;


			END_IF;
	ELSE (* Engine stopped*)
		countsupplypump1:=0;
		IF ( SupplyUnitRunning) AND (Supply_Req.Request_GE[EngineNumber]) THEN
				Supply_Req.Request_GE[EngineNumber]:=0;

		END_IF;
		No4.bDosingUnitStop:=0;
		No4.bSootBlowingStop :=0;
		(* safety code for cooling run *)
		IF (No4.CoolingRun AND No4.PROCESS_SCR.bDosingAutomode=0) THEN
			IF (No4.iCoolingState<30) THEN
				No4.iCoolingState :=30;
				No4.iCoolingCnt:=0;
			END_IF;
		END_IF;
		IF (No4.CoolingActive) THEN
			No4.CoolingActive:=0;
		END_IF;
		(***)
	(*sootblower manual control*)
		IF ( No4.PROCESS_SCR.bSootBlowingAutomode=1) THEN
				IF ((No4.PROCESS_SCR.bSootBlowingManStart=1) AND ( bSootBlowing =FALSE) AND (No4.Blower_Air_Inlet_PT.PV >No4.Blower_Air_Inlet_PT.VLL)) THEN
					 No4.bSootBlowing :=TRUE;
					 No4.iSootBlowingState :=0;
					 No4.iSootBlowingCnt :=0;
					 manmode_cmd_Run.Bits.SootblowingLocalStart :=LP.PROCESS_SCR.bSootBlowingManStart:=0;
				END_IF
		
				IF ( No4.PROCESS_SCR.bSootBlowingManStop=1) AND ( bSootBlowing =TRUE ) THEN
					 No4.iSootBlowingVVno:=0;
					 No4.iSootBlowingState :=30;
					 No4.iSootBlowingCnt :=0;
					 manmode_cmd_Stop.Bits.SootblowingLocalStop:=LP.PROCESS_SCR.bSootBlowingManStop:=0;
				END_IF
		ELSE
	
	(*sootblower auto control*)
			IF (No4.bSootBlowing) THEN
				IF (No4.iSootBlowingState<30) THEN
					No4.iSootBlowingState:=30;
					No4.iSootBlowingCnt:=0;
				END_IF;
			END_IF;

		END_IF
(**)

	END_IF;


	IF (No4.CoolingRun) THEN
		(*CoolingProcessGE(IN:=No3);*)
		CoolingFB_NO4();
	END_IF;

	IF (No4.bUreaInjection) THEN
(*		UreaInjProcessGE(IN:=No3);*)
		UreaInjectionFB_NO4();
		IF ( No4.Dosing_Air_Sol_VV.PV) AND ( No4.Dosing_Urea_Sol_VV.PV) THEN
			DosingUnitRunningGE(IN:=No3);
		END_IF

	END_IF;

	IF (No4.iFlushingEnable) THEN
	(* flushing process *)
		FlushingFB_NO4();
	END_IF;


	IF (No4.bSootBlowing) THEN
	(* soot blowing process *)
(*		SootBlowingProcessGE(IN:=No3);*)
		SootBlowingFB_NO4(IN:=No4);
	END_IF;

	IF (No4.fPIDEnable =0) THEN
		No4.Dosing_Urea_Flowmeter.AV :=0;
	END_IF;

	IF (No4.Bypass_Remote_Mode.PV) THEN  (* remote mode*)
		IF (No4.Bypass_Sys_Ready.PV) THEN
			IF (No4.Engine_Running.PV=1)THEN
				IF (No4.GE_SET.stControlParam[2].VAL)THEN(*bypass option on?*)
					IF(No4.Engage_SCR_Temp=1)THEN	(* Tier III pre mode on*)
						IF (No4.bBypassStart=0) THEN
							No4.bBypassStart:=1;
							No4.iBypassStartState:=0;
							No4.iBypassStartCnt:=0;
							No4.bBypassStop:=0;
							No4.iBypassStopState:=0;
							No4.iBypassStopCnt:=0;
						END_IF;
					ELSE
						IF (No4.bBypassStop=0) THEN
							No4.bBypassStart:=0;
							No4.iBypassStartState:=0;
							No4.iBypassStartCnt:=0;
							No4.bBypassStop:=1;
							No4.iBypassStopState:=0;
							No4.iBypassStopCnt:=0;
						END_IF;
					END_IF
				ELSIF (No4.GE_SET.stControlParam[2].VAL=0)THEN(*bypass option on?*)
					IF(No4.SCR_Allowed_Start_Temp=1)THEN	(* Tier III pre mode on*)
						IF (No4.bBypassStart=0) THEN
							No4.bBypassStart:=1;
							No4.iBypassStartState:=0;
							No4.iBypassStartCnt:=0;
							No4.bBypassStop:=0;
							No4.iBypassStopState:=0;
							No4.iBypassStopCnt:=0;
						END_IF;
					ELSE
						IF (No4.bBypassStop=0) THEN
							No4.bBypassStart:=0;
							No4.iBypassStartState:=0;
							No4.iBypassStartCnt:=0;
							No4.bBypassStop:=1;
							No4.iBypassStopState:=0;
							No4.iBypassStopCnt:=0;
						END_IF;
					END_IF
				END_IF
			ELSE (*engine run off*)
				IF (No4.iFlushingEnable=0) THEN
					 No4.RBV.oValveCmdAuto :=1; (*1=open*)
					 No4.RSV.oValveCmdAuto :=0; (*1=open*)
					 No4.Bypass_Sys_Active.AV :=0;
				ELSE
					 No4.RBV.oValveCmdAuto :=0; (*1=open*)
					 No4.RSV.oValveCmdAuto :=1; (*1=open*)

				END_IF
			END_IF;
		END_IF;
	END_IF;

(*	IF (No4.Bypass_Sys_Active.PV) THEN
		IF (No4.Engage_SCR.PV=0) THEN
			IF (No4.iFlushingEnable=0) THEN
				IF (No4.bBypassStop=0) THEN
					No4.bBypassStop :=1;
				END_IF;
			END_IF;
		END_IF;
	END_IF;
*)
	IF (No4.bBypassStart) THEN
		(* BypassStartProcessGE(IN:=No3);*)
		BypassStart_NO4(IN:=No3);
		No4.bBypassStop:=0;
	ELSIF (No4.bBypassStop) THEN
		IF (No4.iFlushingEnable=0) THEN
			(*BypassStopProcessGE(IN:=No3);*)
			BypassStop_NO4(IN:=No3);
			No4.bBypassStart:=0;
		END_IF;
	END_IF;
END_IF;
END_PROGRAM