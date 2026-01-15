PROGRAM SequenceTaskGE_No3  (*  100ms  process sequence task*)
VAR_IN_OUT
	IN:GE_Typ;
END_VAR
VAR
	EngineNumber:UINT:=3;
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
No3.EngineNumber:=EngineNumber;
GE_Operating_Status_NO3();



	IF (No3.Engage_SCR.PV) THEN (* G/E Tier III preparation mode*)
		IF (No3.Engage_SCR_Temp=0) THEN
			No3.SCR_Allowed_Stop_Temp:=0;
			No3.Engage_SCR_Temp:=1;
			No3.SCR_Allowed_Start_Temp:=0;
(*			No3.GE_TIER2_MODE_Active := 0;
			No3.bDosingUnitStop := 0;*)
		ELSE
			No3.SCR_Allowed_Stop_Temp:=0;
			No3.Engage_SCR_Temp:=1;
			No3.SCR_Allowed_Start_Temp:=0;
(*			No3.GE_TIER2_MODE_Active := 0;
			No3.bDosingUnitStop := 0;*)
		END_IF;
	END_IF;

	IF (No3.SCR_Allowed_Start.PV) THEN (* G/E Tier III mode'  *)
		IF (No3.SCR_Allowed_Start_Temp=0) THEN
			No3.SCR_Allowed_Stop_Temp:=0;
			No3.Engage_SCR_Temp:=0;
			No3.SCR_Allowed_Start_Temp:=1;
(*			No3.GE_TIER2_MODE_Active := 0;
			No3.bDosingUnitStop := 0;*)
		ELSE
			No3.SCR_Allowed_Stop_Temp:=0;
			No3.Engage_SCR_Temp:=0;
			No3.SCR_Allowed_Start_Temp:=1;
(*			No3.GE_TIER2_MODE_Active := 0;
			No3.bDosingUnitStop := 0;*)
		END_IF;
	END_IF;

	IF (No3.SCR_Allowed_Stop.PV) THEN (*G/E Tier II mode'   *)
		IF (No3.SCR_Allowed_Stop_Temp=0) THEN
			No3.SCR_Allowed_Stop_Temp:=1;
			No3.Engage_SCR_Temp:=0;
			No3.SCR_Allowed_Start_Temp:=0;
			(*No3.GE_TIER2_MODE_Active := 0;

			No3.bDosingUnitStop := 0;*)
		ELSE
			No3.SCR_Allowed_Stop_Temp:=1;
			No3.Engage_SCR_Temp:=0;
			No3.SCR_Allowed_Start_Temp:=0;
(*			No3.GE_TIER2_MODE_Active := 0;

			No3.bDosingUnitStop := 0;*)
		END_IF;
	END_IF;

	IF( No3.SCR_Allowed_Stop_Temp=0
		AND No3.Engage_SCR_Temp=0
		AND No3.SCR_Allowed_Start_Temp=0) THEN
(*		No3.GE_TIER2_MODE_Active := 1;*)
			No3.SCR_Allowed_Stop_Temp:=1;
	END_IF;

	IF( No3.SCR_Allowed_Stop_Temp=1
		AND No3.SCR_Allowed_Start_Temp=1) THEN
(*		No1.GE_TIER2_MODE_Active := 1;*)
			No3.SCR_Allowed_Stop_Temp:=1;
			No3.SCR_Allowed_Start_Temp:=0;
	END_IF;

	IF(No3.SCR_Allowed_Stop_Temp=1)THEN
			No3.bDosingUnitStop := 0;
			No3.bSootBlowingStop :=0;

			No3.iDosingPIDCnt:=0;
	END_IF;


IF (LP_SET.stSystemParam[8].VAL=1) THEN   (*  GE No1 enabled *)
(*	Check_Alarm_GE(IN:=No3);*)

	HMIDownload_GE_NO3(); (* HMI Parameter Update *)
	IF (No3.Engine_Running.PV ) THEN (* engine running *)
			(* soot blowing *)
			IF (No3.SCR_Remote_Mode.PV) AND ( No3.bDosingUnitStop=0) AND (No3.bSootBlowingStop=0) THEN  (* Remote mode and Dosing Unit Stop *)
				IF ( No3.Blower_Air_Inlet_PT.LL=0) THEN
					IF (No3.GE_SET.stControlParam[2].VAL)THEN  (* with Bypass system  *)
							IF (No3.Bypass_Sys_Active.PV) THEN
								IF (No3.bSootBlowing =0) THEN
									No3.bSootBlowing :=1;
									No3.iSootBlowingState:=0;
									No3.iSootBlowingCnt:=0;
								END_IF;
							END_IF;
					ELSE  								(* without By pass system  *)
						IF (No3.bSootBlowing =0) THEN
							No3.bSootBlowing :=1;
							No3.iSootBlowingState:=0;
							No3.iSootBlowingCnt:=0;
						END_IF;
					END_IF;
				END_IF;
			END_IF;


			IF (
				(No3.SCR_Allowed_Start_Temp) AND (*  Dosing allowed , Tier III mode on*)
				(No3.SCR_Ready.PV) AND (* scr ready on*)
				(No3.SCR_Remote_Mode.PV) AND  (*GE SCR remote mode *)
				(No3.Chamber_Inlet_Temp.PV >= No3.Chamber_Inlet_Temp.VLO) AND
				(No3.Chamber_Outlet_Temp.PV >= No3.Chamber_Outlet_Temp.VLO) AND
				(No3.Engine_Load.PV >=10) (*engine load > 10%*)AND
				(bScrStopFromSupplyUnit=0) AND
				No3.PROCESS_SCR.bDosingAutomode=0

				) THEN
						IF (No3.iFlushingEnable=0) THEN
							Supply_Req.Request_GE[EngineNumber] :=1; (* Supply pump start *)
							IF( SupplyStarter.iNo1SupplyPumpRunning=0 AND SupplyStarter.iNo2SupplyPumpRunning=0)THEN
									countsupplypump1:=countsupplypump1+1;
									IF( countsupplypump1< 30)THEN
										SupplyPumpStart:=1;
									END_IF;
							ELSE
								countsupplypump1:=0;
											IF (No3.CoolingRun=1) THEN
												IF (No3.CoolingActive) THEN
														IF (No3.bUreaInjection=0) THEN
																	IF (No3.GE_SET.stControlParam[2].VAL) THEN
																		IF (No3.Bypass_Sys_Active.PV) THEN
																			No3.bUreaInjection:=1;(* wait until bypass sys is active  safety code *)
																			No3.iCoolingState :=30;
																			No3.iCoolingCnt:=0;
																		END_IF;
																	ELSE
																			IF( SupplyStarter.iNo1SupplyPumpRunning=1 OR SupplyStarter.iNo2SupplyPumpRunning=1)THEN
																					No3.bUreaInjection:=1;
																					No3.iCoolingState :=30;
																					No3.iCoolingCnt:=0;
																			END_IF
																	END_IF;
														END_IF;
												END_IF;
											ELSE
												IF (No3.bUreaInjection=0) THEN
													No3.CoolingRun:=1;
												END_IF;
											END_IF;
							END_IF;

						END_IF;
			ELSIF (
				((No3.SCR_Allowed_Start_Temp=0) OR (*  Dosing allowed , Tier III mode on*)
				(No3.SCR_Ready.PV=0) OR (* scr ready on*)
				(No3.SCR_Remote_Mode.PV=0) OR  (*GE SCR remote mode *)
				(No3.Chamber_Inlet_Temp.PV < No3.Chamber_Inlet_Temp.VLL) OR
				(No3.Chamber_Outlet_Temp.PV < No3.Chamber_Outlet_Temp.VLL) OR
				(No3.Engine_Load.PV <10) (*engine load > 10%*)OR
				(bScrStopFromSupplyUnit=1))AND
				(No3.PROCESS_SCR.bDosingAutomode=0)
				) THEN(*dosing allowed is not*)
				countsupplypump1:=0;
				IF (No3.CoolingRun) THEN
			 		IF (No3.iCoolingState<30) THEN
						No3.iCoolingState :=30;
						No3.iCoolingCnt:=0;
					END_IF;
				END_IF;
				IF ( SupplyUnitRunning) AND (Supply_Req.Request_GE[EngineNumber]) THEN
						Supply_Req.Request_GE[EngineNumber]:=0;

				END_IF;
				IF (No3.CoolingActive) THEN
					No3.CoolingActive:=0;
				END_IF;


			END_IF;
	ELSE (* Engine stopped*)
		countsupplypump1:=0;
		IF ( SupplyUnitRunning) AND (Supply_Req.Request_GE[EngineNumber]) THEN
				Supply_Req.Request_GE[EngineNumber]:=0;

		END_IF;
		No3.bDosingUnitStop:=0;
		No3.bSootBlowingStop :=0;
		(* safety code for cooling run *)
		IF (No3.CoolingRun AND No3.PROCESS_SCR.bDosingAutomode=0) THEN
			IF (No3.iCoolingState<30) THEN
				No3.iCoolingState :=30;
				No3.iCoolingCnt:=0;
			END_IF;
		END_IF;
		IF (No3.CoolingActive) THEN
			No3.CoolingActive:=0;
		END_IF;
		(***)
	(*sootblower manual control*)
		IF ( No3.PROCESS_SCR.bSootBlowingAutomode=1) THEN
				IF ((No3.PROCESS_SCR.bSootBlowingManStart=1) AND ( bSootBlowing =FALSE) AND (No3.Blower_Air_Inlet_PT.PV >No3.Blower_Air_Inlet_PT.VLL)) THEN
					 No3.bSootBlowing :=TRUE;
					 No3.iSootBlowingState :=0;
					 No3.iSootBlowingCnt :=0;
					 manmode_cmd_Run.Bits.SootblowingLocalStart :=LP.PROCESS_SCR.bSootBlowingManStart:=0;
				END_IF
		
				IF ( No3.PROCESS_SCR.bSootBlowingManStop=1) AND ( bSootBlowing =TRUE ) THEN
					 No3.iSootBlowingVVno:=0;
					 No3.iSootBlowingState :=30;
					 No3.iSootBlowingCnt :=0;
					 manmode_cmd_Stop.Bits.SootblowingLocalStop:=LP.PROCESS_SCR.bSootBlowingManStop:=0;
				END_IF
		ELSE
	
	(*sootblower auto control*)
			IF (No3.bSootBlowing) THEN
				IF (No3.iSootBlowingState<30) THEN
					No3.iSootBlowingState:=30;
					No3.iSootBlowingCnt:=0;
				END_IF;
			END_IF;

		END_IF
(**)

	END_IF;


	IF (No3.CoolingRun) THEN
		(*CoolingProcessGE(IN:=No3);*)
		CoolingFB_NO3();
	END_IF;

	IF (No3.bUreaInjection) THEN
(*		UreaInjProcessGE(IN:=No3);*)
		UreaInjectionFB_NO3();
		IF ( No3.Dosing_Air_Sol_VV.PV) AND ( No3.Dosing_Urea_Sol_VV.PV) THEN
			DosingUnitRunningGE(IN:=No3);
		END_IF

	END_IF;

	IF (No3.iFlushingEnable) THEN
	(* flushing process *)
		FlushingFB_NO3();
	END_IF;


	IF (No3.bSootBlowing) THEN
	(* soot blowing process *)
(*		SootBlowingProcessGE(IN:=No3);*)
		SootBlowingFB_NO3(IN:=No3);
	END_IF;

	IF (No3.fPIDEnable =0) THEN
		No3.Dosing_Urea_Flowmeter.AV :=0;
	END_IF;

	IF (No3.Bypass_Remote_Mode.PV) THEN  (* remote mode*)
		IF (No3.Bypass_Sys_Ready.PV) THEN
			IF (No3.Engine_Running.PV=1)THEN
				IF (No3.GE_SET.stControlParam[2].VAL)THEN(*bypass option on?*)
					IF(No3.Engage_SCR_Temp=1)THEN	(* Tier III pre mode on*)
						IF (No3.bBypassStart=0) THEN
							No3.bBypassStart:=1;
							No3.iBypassStartState:=0;
							No3.iBypassStartCnt:=0;
							No3.bBypassStop:=0;
							No3.iBypassStopState:=0;
							No3.iBypassStopCnt:=0;
						END_IF;
					ELSE
						IF (No3.bBypassStop=0) THEN
							No3.bBypassStart:=0;
							No3.iBypassStartState:=0;
							No3.iBypassStartCnt:=0;
							No3.bBypassStop:=1;
							No3.iBypassStopState:=0;
							No3.iBypassStopCnt:=0;
						END_IF;
					END_IF
				ELSIF (No3.GE_SET.stControlParam[2].VAL=0)THEN(*bypass option on?*)
					IF(No3.SCR_Allowed_Start_Temp=1)THEN	(* Tier III pre mode on*)
						IF (No3.bBypassStart=0) THEN
							No3.bBypassStart:=1;
							No3.iBypassStartState:=0;
							No3.iBypassStartCnt:=0;
							No3.bBypassStop:=0;
							No3.iBypassStopState:=0;
							No3.iBypassStopCnt:=0;
						END_IF;
					ELSE
						IF (No3.bBypassStop=0) THEN
							No3.bBypassStart:=0;
							No3.iBypassStartState:=0;
							No3.iBypassStartCnt:=0;
							No3.bBypassStop:=1;
							No3.iBypassStopState:=0;
							No3.iBypassStopCnt:=0;
						END_IF;
					END_IF
				END_IF
			ELSE (*engine run off*)
				IF (No3.iFlushingEnable=0) THEN
					 No3.RBV.oValveCmdAuto :=1; (*1=open*)
					 No3.RSV.oValveCmdAuto :=0; (*1=open*)
					 No3.Bypass_Sys_Active.AV :=0;
				ELSE
					 No3.RBV.oValveCmdAuto :=0; (*1=open*)
					 No3.RSV.oValveCmdAuto :=1; (*1=open*)

				END_IF
			END_IF;
		END_IF;
	END_IF;

(*	IF (No3.Bypass_Sys_Active.PV) THEN
		IF (No3.Engage_SCR.PV=0) THEN
			IF (No3.iFlushingEnable=0) THEN
				IF (No3.bBypassStop=0) THEN
					No3.bBypassStop :=1;
				END_IF;
			END_IF;
		END_IF;
	END_IF;
*)
	IF (No3.bBypassStart) THEN
		(* BypassStartProcessGE(IN:=No3);*)
		BypassStart_NO3(IN:=No3);
		No3.bBypassStop:=0;
	ELSIF (No3.bBypassStop) THEN
		IF (No3.iFlushingEnable=0) THEN
			(*BypassStopProcessGE(IN:=No3);*)
			BypassStop_NO3(IN:=No3);
			No3.bBypassStart:=0;
		END_IF;
	END_IF;
END_IF;
END_PROGRAM