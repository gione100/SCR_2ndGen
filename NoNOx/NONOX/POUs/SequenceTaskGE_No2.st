PROGRAM SequenceTaskGE_No2  (*  100ms  process sequence task*)
VAR_IN_OUT
	IN:GE_Typ;
END_VAR
VAR
	EngineNumber:UINT:=2;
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
No2.EngineNumber:=EngineNumber;
GE_Operating_Status_NO2();



	IF (No2.Engage_SCR.PV) THEN (* G/E Tier III preparation mode*)
		IF (No2.Engage_SCR_Temp=0) THEN
			No2.SCR_Allowed_Stop_Temp:=0;
			No2.Engage_SCR_Temp:=1;
			No2.SCR_Allowed_Start_Temp:=0;
(*			No2.GE_TIER2_MODE_Active := 0;
			No2.bDosingUnitStop := 0;*)
		ELSE
			No2.SCR_Allowed_Stop_Temp:=0;
			No2.Engage_SCR_Temp:=1;
			No2.SCR_Allowed_Start_Temp:=0;
(*			No2.GE_TIER2_MODE_Active := 0;
			No2.bDosingUnitStop := 0;*)
		END_IF;
	END_IF;

	IF (No2.SCR_Allowed_Start.PV) THEN (* G/E Tier III mode'  *)
		IF (No2.SCR_Allowed_Start_Temp=0) THEN
			No2.SCR_Allowed_Stop_Temp:=0;
			No2.Engage_SCR_Temp:=0;
			No2.SCR_Allowed_Start_Temp:=1;
(*			No2.GE_TIER2_MODE_Active := 0;
			No2.bDosingUnitStop := 0;*)
		ELSE
			No2.SCR_Allowed_Stop_Temp:=0;
			No2.Engage_SCR_Temp:=0;
			No2.SCR_Allowed_Start_Temp:=1;
(*			No2.GE_TIER2_MODE_Active := 0;
			No2.bDosingUnitStop := 0;*)
		END_IF;
	END_IF;

	IF (No2.SCR_Allowed_Stop.PV) THEN (*G/E Tier II mode'   *)
		IF (No2.SCR_Allowed_Stop_Temp=0) THEN
			No2.SCR_Allowed_Stop_Temp:=1;
			No2.Engage_SCR_Temp:=0;
			No2.SCR_Allowed_Start_Temp:=0;
			(*No2.GE_TIER2_MODE_Active := 0;

			No2.bDosingUnitStop := 0;*)
		ELSE
			No2.SCR_Allowed_Stop_Temp:=1;
			No2.Engage_SCR_Temp:=0;
			No2.SCR_Allowed_Start_Temp:=0;
(*			No2.GE_TIER2_MODE_Active := 0;

			No2.bDosingUnitStop := 0;*)
		END_IF;
	END_IF;

	IF( No2.SCR_Allowed_Stop_Temp=0
		AND No2.Engage_SCR_Temp=0
		AND No2.SCR_Allowed_Start_Temp=0) THEN
(*		No2.GE_TIER2_MODE_Active := 1;*)
			No2.SCR_Allowed_Stop_Temp:=1;
	END_IF;

	IF( No2.SCR_Allowed_Stop_Temp=1
		AND No2.SCR_Allowed_Start_Temp=1) THEN
(*		No1.GE_TIER2_MODE_Active := 1;*)
			No2.SCR_Allowed_Stop_Temp:=1;
			No2.SCR_Allowed_Start_Temp:=0;
	END_IF;


	IF(No2.SCR_Allowed_Stop_Temp=1)THEN
			No2.bDosingUnitStop := 0;
			No2.bSootBlowingStop :=0;

			No2.iDosingPIDCnt:=0;
	END_IF;


IF (LP_SET.stSystemParam[7].VAL=1) THEN   (*  GE No1 enabled *)
(*	Check_Alarm_GE(IN:=No3);*)

	HMIDownload_GE_NO2(); (* HMI Parameter Update *)
	IF (No2.Engine_Running.PV ) THEN (* engine running *)
			(* soot blowing *)
			IF (No2.SCR_Remote_Mode.PV) AND ( No2.bDosingUnitStop=0) AND (No2.bSootBlowingStop=0) THEN  (* Remote mode and Dosing Unit Stop *)
				IF ( No2.Blower_Air_Inlet_PT.LL=0) THEN
					IF (No2.GE_SET.stControlParam[2].VAL)THEN  (* with Bypass system  *)
							IF (No2.Bypass_Sys_Active.PV) THEN
								IF (No2.bSootBlowing =0) THEN
									No2.bSootBlowing :=1;
									No2.iSootBlowingState:=0;
									No2.iSootBlowingCnt:=0;
								END_IF;
							END_IF;
					ELSE  								(* without By pass system  *)
						IF (No2.bSootBlowing =0) THEN
							No2.bSootBlowing :=1;
							No2.iSootBlowingState:=0;
							No2.iSootBlowingCnt:=0;
						END_IF;
					END_IF;
				END_IF;
			END_IF;


			IF (
				(No2.SCR_Allowed_Start_Temp) AND (*  Dosing allowed , Tier III mode on*)
				(No2.SCR_Ready.PV) AND (* scr ready on*)
				(No2.SCR_Remote_Mode.PV) AND  (*GE SCR remote mode *)
				(No2.Chamber_Inlet_Temp.PV >= No2.Chamber_Inlet_Temp.VLO) AND
				(No2.Chamber_Outlet_Temp.PV >= No2.Chamber_Outlet_Temp.VLO) AND
				(No2.Engine_Load.PV >=10) (*engine load > 10%*)AND
				(bScrStopFromSupplyUnit=0)AND
				No2.PROCESS_SCR.bDosingAutomode=0
				) THEN
						IF (No2.iFlushingEnable=0) THEN
							Supply_Req.Request_GE[EngineNumber] :=1; (* Supply pump start *)
							IF( SupplyStarter.iNo1SupplyPumpRunning=0 AND SupplyStarter.iNo2SupplyPumpRunning=0)THEN
									countsupplypump1:=countsupplypump1+1;
									IF( countsupplypump1< 30)THEN
										SupplyPumpStart:=1;
									END_IF;
							ELSE
								countsupplypump1:=0;
											IF (No2.CoolingRun=1) THEN
												IF (No2.CoolingActive) THEN
														IF (No2.bUreaInjection=0) THEN
																	IF (No2.GE_SET.stControlParam[2].VAL) THEN
																		IF (No2.Bypass_Sys_Active.PV) THEN
																			No2.bUreaInjection:=1;(* wait until bypass sys is active  safety code *)
																			No2.iCoolingState :=30;
																			No2.iCoolingCnt:=0;
																		END_IF;
																	ELSE
																			IF( SupplyStarter.iNo1SupplyPumpRunning=1 OR SupplyStarter.iNo2SupplyPumpRunning=1)THEN
																					No2.bUreaInjection:=1;
																					No2.iCoolingState :=30;
																					No2.iCoolingCnt:=0;
																			END_IF
																	END_IF;
														END_IF;
												END_IF;
											ELSE
												IF (No2.bUreaInjection=0) THEN
													No2.CoolingRun:=1;
												END_IF;
											END_IF;
							END_IF;

						END_IF;
			ELSIF (
				(No2.SCR_Allowed_Start_Temp=0) OR (*  Dosing allowed , Tier III mode on*)
				(No2.SCR_Ready.PV=0) OR (* scr ready on*)
				(No2.SCR_Remote_Mode.PV=0) OR  (*GE SCR remote mode *)
				(No2.Chamber_Inlet_Temp.PV < No2.Chamber_Inlet_Temp.VLL) OR
				(No2.Chamber_Outlet_Temp.PV < No2.Chamber_Outlet_Temp.VLL) OR
				(No2.Engine_Load.PV <10) (*engine load > 10%*)OR
				(bScrStopFromSupplyUnit=1)
				) THEN(*dosing allowed is not*)
				countsupplypump1:=0;
				IF (No2.CoolingRun) THEN
			 		IF (No2.iCoolingState<30) THEN
						No2.iCoolingState :=30;
						No2.iCoolingCnt:=0;
					END_IF;
				END_IF;
				IF ( SupplyUnitRunning) AND (Supply_Req.Request_GE[EngineNumber]) THEN
						Supply_Req.Request_GE[EngineNumber]:=0;

				END_IF;
				IF (No2.CoolingActive) THEN
					No2.CoolingActive:=0;
				END_IF;


			END_IF;
	ELSE (* Engine stopped*)
		countsupplypump1:=0;
		IF ( SupplyUnitRunning) AND (Supply_Req.Request_GE[EngineNumber]) THEN
				Supply_Req.Request_GE[EngineNumber]:=0;

		END_IF;
		No2.bDosingUnitStop:=0;
		No2.bSootBlowingStop :=0;
		(* safety code for cooling run *)
		IF (No2.CoolingRun AND No2.PROCESS_SCR.bDosingAutomode=0) THEN
			IF (No2.iCoolingState<30) THEN
				No2.iCoolingState :=30;
				No2.iCoolingCnt:=0;
			END_IF;
		END_IF;
		IF (No2.CoolingActive) THEN
			No2.CoolingActive:=0;
		END_IF;
		(***)
	(*sootblower manual control*)
		IF ( No2.PROCESS_SCR.bSootBlowingAutomode=1) THEN
				IF ((No2.PROCESS_SCR.bSootBlowingManStart=1) AND ( bSootBlowing =FALSE) AND (No2.Blower_Air_Inlet_PT.PV >No2.Blower_Air_Inlet_PT.VLL)) THEN
					 No2.bSootBlowing :=TRUE;
					 No2.iSootBlowingState :=0;
					 No2.iSootBlowingCnt :=0;
					 manmode_cmd_Run.Bits.SootblowingLocalStart :=LP.PROCESS_SCR.bSootBlowingManStart:=0;
				END_IF
		
				IF ( No2.PROCESS_SCR.bSootBlowingManStop=1) AND ( bSootBlowing =TRUE ) THEN
					 No2.iSootBlowingVVno:=0;
					 No2.iSootBlowingState :=30;
					 No2.iSootBlowingCnt :=0;
					 manmode_cmd_Stop.Bits.SootblowingLocalStop:=LP.PROCESS_SCR.bSootBlowingManStop:=0;
				END_IF
		ELSE
			(*sootblower auto control*)
			IF (No2.bSootBlowing) THEN
				IF (No2.iSootBlowingState<30) THEN
					No2.iSootBlowingState:=30;
					No2.iSootBlowingCnt:=0;
				END_IF;
			END_IF;
		END_IF
(**)
	END_IF;


	IF (No2.CoolingRun) THEN
		(*CoolingProcessGE(IN:=No3);*)
		CoolingFB_NO2();
	END_IF;

	IF (No2.bUreaInjection) THEN
(*		UreaInjProcessGE(IN:=No3);*)
		UreaInjectionFB_NO2();
		IF ( No2.Dosing_Air_Sol_VV.PV) AND ( No2.Dosing_Urea_Sol_VV.PV) THEN
			DosingUnitRunningGE(IN:=No3);
		END_IF

	END_IF;

	IF (No2.iFlushingEnable) THEN
	(* flushing process *)
		FlushingFB_NO2();
	END_IF;


	IF (No2.bSootBlowing) THEN
	(* soot blowing process *)
(*		SootBlowingProcessGE(IN:=No3);*)
		SootBlowingFB_NO2(IN:=No2);
	END_IF;

	IF (No2.fPIDEnable =0) THEN
		No2.Dosing_Urea_Flowmeter.AV :=0;
	END_IF;

	IF (No2.Bypass_Remote_Mode.PV) THEN  (* remote mode*)
		IF (No2.Bypass_Sys_Ready.PV) THEN
			IF (No2.Engine_Running.PV=1)THEN
				IF (No2.GE_SET.stControlParam[2].VAL)THEN(*bypass option on?*)
					IF(No2.Engage_SCR_Temp=1)THEN	(* Tier III pre mode on*)
						IF (No2.bBypassStart=0) THEN
							No2.bBypassStart:=1;
							No2.iBypassStartState:=0;
							No2.iBypassStartCnt:=0;
							No2.bBypassStop:=0;
							No2.iBypassStopState:=0;
							No2.iBypassStopCnt:=0;
						END_IF;
					ELSE
						IF (No2.bBypassStop=0) THEN
							No2.bBypassStart:=0;
							No2.iBypassStartState:=0;
							No2.iBypassStartCnt:=0;
							No2.bBypassStop:=1;
							No2.iBypassStopState:=0;
							No2.iBypassStopCnt:=0;
						END_IF;
					END_IF
				ELSIF (No2.GE_SET.stControlParam[2].VAL=0)THEN(*bypass option on?*)
					IF(No2.SCR_Allowed_Start_Temp=1)THEN	(* Tier III pre mode on*)
						IF (No2.bBypassStart=0) THEN
							No2.bBypassStart:=1;
							No2.iBypassStartState:=0;
							No2.iBypassStartCnt:=0;
							No2.bBypassStop:=0;
							No2.iBypassStopState:=0;
							No2.iBypassStopCnt:=0;
						END_IF;
					ELSE
						IF (No2.bBypassStop=0) THEN
							No2.bBypassStart:=0;
							No2.iBypassStartState:=0;
							No2.iBypassStartCnt:=0;
							No2.bBypassStop:=1;
							No2.iBypassStopState:=0;
							No2.iBypassStopCnt:=0;
						END_IF;
					END_IF
				END_IF
			ELSE (*engine run off*)
				IF (No2.iFlushingEnable=0) THEN
					 No2.RBV.oValveCmdAuto :=1; (*1=open*)
					 No2.RSV.oValveCmdAuto :=0; (*1=open*)
					 No2.Bypass_Sys_Active.AV :=0;
				ELSE
					 No2.RBV.oValveCmdAuto :=0; (*1=open*)
					 No2.RSV.oValveCmdAuto :=1; (*1=open*)

				END_IF
			END_IF;
		END_IF;
	END_IF;

(*	IF (No2.Bypass_Sys_Active.PV) THEN
		IF (No2.Engage_SCR.PV=0) THEN
			IF (No2.iFlushingEnable=0) THEN
				IF (No2.bBypassStop=0) THEN
					No2.bBypassStop :=1;
				END_IF;
			END_IF;
		END_IF;
	END_IF;
*)
	IF (No2.bBypassStart) THEN
		(* BypassStartProcessGE(IN:=No3);*)
		BypassStart_NO2(IN:=No3);
		No2.bBypassStop:=0;
	ELSIF (No2.bBypassStop) THEN
		IF (No2.iFlushingEnable=0) THEN
			(*BypassStopProcessGE(IN:=No3);*)
			BypassStop_NO2(IN:=No3);
			No2.bBypassStart:=0;
		END_IF;
	END_IF;
END_IF;
END_PROGRAM