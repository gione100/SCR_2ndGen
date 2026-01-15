PROGRAM SequenceTaskGE_No1  (*  100ms  process sequence task*)
VAR_IN_OUT
	IN:GE_Typ;
END_VAR
VAR
	EngineNumber:UINT:=1;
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
No1.EngineNumber:=EngineNumber;
GE_Operating_Status_NO1();


	IF (No1.Engage_SCR.PV) THEN (* G/E Tier III preparation mode*)
		IF (No1.Engage_SCR_Temp=0) THEN
			No1.SCR_Allowed_Stop_Temp:=0;
			No1.Engage_SCR_Temp:=1;
			No1.SCR_Allowed_Start_Temp:=0;
(*			No1.GE_TIER2_MODE_Active := 0;
			No1.bDosingUnitStop := 0;*)
		ELSE
			No1.SCR_Allowed_Stop_Temp:=0;
			No1.Engage_SCR_Temp:=1;
			No1.SCR_Allowed_Start_Temp:=0;
(*			No1.GE_TIER2_MODE_Active := 0;
			No1.bDosingUnitStop := 0;*)
		END_IF;
	END_IF;

	IF (No1.SCR_Allowed_Start.PV) THEN (* G/E Tier III mode'  *)
		IF (No1.SCR_Allowed_Start_Temp=0) THEN
			No1.SCR_Allowed_Stop_Temp:=0;
			No1.Engage_SCR_Temp:=0;
			No1.SCR_Allowed_Start_Temp:=1;
(*			No1.GE_TIER2_MODE_Active := 0;
			No1.bDosingUnitStop := 0;*)
		ELSE
			No1.SCR_Allowed_Stop_Temp:=0;
			No1.Engage_SCR_Temp:=0;
			No1.SCR_Allowed_Start_Temp:=1;
(*			No1.GE_TIER2_MODE_Active := 0;
			No1.bDosingUnitStop := 0;*)
		END_IF;
	END_IF;


	IF (No1.SCR_Allowed_Stop.PV) THEN (*G/E Tier II mode'   *)
		IF (No1.SCR_Allowed_Stop_Temp=0) THEN
			No1.SCR_Allowed_Stop_Temp:=1;
			No1.Engage_SCR_Temp:=0;
			No1.SCR_Allowed_Start_Temp:=0;
			(*No1.GE_TIER2_MODE_Active := 0;

			No1.bDosingUnitStop := 0;*)
		ELSE
			No1.SCR_Allowed_Stop_Temp:=1;
			No1.Engage_SCR_Temp:=0;
			No1.SCR_Allowed_Start_Temp:=0;
(*			No1.GE_TIER2_MODE_Active := 0;

			No1.bDosingUnitStop := 0;*)
		END_IF;
	END_IF;

	IF( No1.SCR_Allowed_Stop_Temp=0
		AND No1.Engage_SCR_Temp=0
		AND No1.SCR_Allowed_Start_Temp=0) THEN
(*		No1.GE_TIER2_MODE_Active := 1;*)
			No1.SCR_Allowed_Stop_Temp:=1;
	END_IF;

	IF( No1.SCR_Allowed_Stop_Temp=1
		AND No1.SCR_Allowed_Start_Temp=1) THEN
(*		No1.GE_TIER2_MODE_Active := 1;*)
			No1.SCR_Allowed_Stop_Temp:=1;
			No1.SCR_Allowed_Start_Temp:=0;
	END_IF;

	IF(No1.SCR_Allowed_Stop_Temp=1)THEN
			No1.bDosingUnitStop := 0;
			No1.bSootBlowingStop :=0;
			No1.iDosingPIDCnt:=0;
	END_IF;


IF (LP_SET.stSystemParam[6].VAL=1) THEN   (*  GE No1 enabled *)


	HMIDownload_GE_NO1(); (* HMI Parameter Update *)
	IF (No1.Engine_Running.PV ) THEN (* engine running *)
			(* soot blowing *)
			IF (No1.SCR_Remote_Mode.PV) AND ( No1.bDosingUnitStop=0) AND (No1.bSootBlowingStop=0) THEN  (* Remote mode and Dosing Unit Stop *)
				IF ( No1.Blower_Air_Inlet_PT.LL=0) THEN
					IF (No1.GE_SET.stControlParam[2].VAL)THEN  (* with Bypass system  *)
							IF (No1.Bypass_Sys_Active.PV) THEN
								IF (No1.bSootBlowing =0) THEN
									No1.bSootBlowing :=1;
									No1.iSootBlowingState:=0;
									No1.iSootBlowingCnt:=0;
								END_IF;
							END_IF;
					ELSE  								(* without By pass system  *)
						IF (No1.bSootBlowing =0) THEN
							No1.bSootBlowing :=1;
							No1.iSootBlowingState:=0;
							No1.iSootBlowingCnt:=0;
						END_IF;
					END_IF;
				END_IF;
			END_IF;


			IF (
				(No1.SCR_Allowed_Start_Temp) AND (*  Dosing allowed , Tier III mode on*)
				(No1.SCR_Ready.PV) AND (* scr ready on*)
				(No1.SCR_Remote_Mode.PV) AND  (*GE SCR remote mode *)
				(No1.Chamber_Inlet_Temp.PV >= No1.Chamber_Inlet_Temp.VLO) AND
				(No1.Chamber_Outlet_Temp.PV >= No1.Chamber_Outlet_Temp.VLO) AND
				(No1.Engine_Load.PV >=10) (*engine load > 10%*)AND
				(bScrStopFromSupplyUnit=0)	AND
				 No1.PROCESS_SCR.bDosingAutomode=0
				) THEN
						IF (No1.iFlushingEnable=0) THEN
							Supply_Req.Request_GE[EngineNumber] :=1; (* Supply pump start *)
							IF( SupplyStarter.iNo1SupplyPumpRunning=0 AND SupplyStarter.iNo2SupplyPumpRunning=0)THEN
									countsupplypump1:=countsupplypump1+1;
									IF( countsupplypump1< 30)THEN
										SupplyPumpStart:=1;
									END_IF;
							ELSE
								countsupplypump1:=0;
											IF (No1.CoolingRun=1) THEN
												IF (No1.CoolingActive) THEN
														IF (No1.bUreaInjection=0) THEN
																	IF (No1.GE_SET.stControlParam[2].VAL) THEN
																		IF (No1.Bypass_Sys_Active.PV) THEN
																			No1.bUreaInjection:=1;(* wait until bypass sys is active  safety code *)
																			No1.iCoolingState :=30;
																			No1.iCoolingCnt:=0;
																		END_IF;
																	ELSE
																			IF( SupplyStarter.iNo1SupplyPumpRunning=1 OR SupplyStarter.iNo2SupplyPumpRunning=1)THEN
																					No1.bUreaInjection:=1;
																					No1.iCoolingState :=30;
																					No1.iCoolingCnt:=0;
																			END_IF
																	END_IF;
														END_IF;
												END_IF;
											ELSE
												IF (No1.bUreaInjection=0) THEN
													No1.CoolingRun:=1;
												END_IF;
											END_IF;
							END_IF;

						END_IF;
			ELSIF (
				(No1.SCR_Allowed_Start_Temp=0) OR (*  Dosing allowed , Tier III mode on*)
				(No1.SCR_Ready.PV=0) OR (* scr ready on*)
				(No1.SCR_Remote_Mode.PV=0) OR  (*GE SCR remote mode *)
				(No1.Chamber_Inlet_Temp.PV < No1.Chamber_Inlet_Temp.VLL) OR
				(No1.Chamber_Outlet_Temp.PV < No1.Chamber_Outlet_Temp.VLL) OR
				(No1.Engine_Load.PV <10) (*engine load > 10%*)OR
				(bScrStopFromSupplyUnit=1)
				) THEN(*dosing allowed is not*)
				countsupplypump1:=0;
				IF (No1.CoolingRun) THEN
			 		IF (No1.iCoolingState<30) THEN
						No1.iCoolingState :=30;
						No1.iCoolingCnt:=0;
					END_IF;
				END_IF;
				IF ( SupplyUnitRunning) AND (Supply_Req.Request_GE[EngineNumber]) THEN
						Supply_Req.Request_GE[EngineNumber]:=0;

				END_IF;
				IF (No1.CoolingActive) THEN
					No1.CoolingActive:=0;
				END_IF;


			END_IF;
	ELSE (* Engine stopped*)
		countsupplypump1:=0;
		IF ( SupplyUnitRunning) AND (Supply_Req.Request_GE[EngineNumber]) THEN
				Supply_Req.Request_GE[EngineNumber]:=0;

		END_IF;
		No1.bDosingUnitStop:=0;
		No1.bSootBlowingStop :=0;

(***)
	(*urea dosing manual control*)
		IF ( No1.PROCESS_SCR.bDosingAutomode=0) THEN

		(*urea dosing auto control*)
		(* safety code for cooling run *)
			IF (No1.CoolingRun) THEN
				IF (No1.iCoolingState<30) THEN
					No1.iCoolingState :=30;
					No1.iCoolingCnt:=0;
				END_IF;
			END_IF;
			IF (No1.CoolingActive) THEN
				No1.CoolingActive:=0;
			END_IF;

		END_IF
(**)
		IF ( No1.PROCESS_SCR.bSootBlowingAutomode=0) THEN
		(*sootblower auto control*)
			IF (No1.bSootBlowing) THEN
				IF (No1.iSootBlowingState<30) THEN
					No1.iSootBlowingState:=30;
					No1.iSootBlowingCnt:=0;
				END_IF;
			END_IF;

		END_IF
(**)
	END_IF;


	IF (No1.CoolingRun) THEN
		(*CoolingProcessGE(IN:=No3);*)
		CoolingFB_NO1();
	END_IF;

	IF (No1.bUreaInjection) THEN
(*		UreaInjProcessGE(IN:=No3);*)
		UreaInjectionFB_NO1();
		IF ( No1.Dosing_Air_Sol_VV.PV) AND ( No1.Dosing_Urea_Sol_VV.PV) THEN
			DosingUnitRunningGE(IN:=No3);
		END_IF

	END_IF;

	IF (No1.iFlushingEnable) THEN
	(* flushing process *)
		FlushingFB_NO1();
	END_IF;


	IF (No1.bSootBlowing) THEN
	(* soot blowing process *)
(*		SootBlowingProcessGE(IN:=No3);*)
		SootBlowingFB_NO1(IN:=No1);
	END_IF;

	IF (No1.fPIDEnable =0) THEN
		No1.Dosing_Urea_Flowmeter.AV :=0;
	END_IF;

	IF (No1.Bypass_Remote_Mode.PV) THEN  (* remote mode*)
		IF (No1.Bypass_Sys_Ready.PV) THEN
			IF (No1.Engine_Running.PV=1)THEN
				IF (No1.GE_SET.stControlParam[2].VAL)THEN(*bypass option on?*)
					IF(No1.Engage_SCR_Temp=1)THEN	(* Tier III pre mode on*)
						IF (No1.bBypassStart=0) THEN
							No1.bBypassStart:=1;
							No1.iBypassStartState:=0;
							No1.iBypassStartCnt:=0;
							No1.bBypassStop:=0;
							No1.iBypassStopState:=0;
							No1.iBypassStopCnt:=0;
						END_IF;
					ELSE
						IF (No1.bBypassStop=0) THEN
							No1.bBypassStart:=0;
							No1.iBypassStartState:=0;
							No1.iBypassStartCnt:=0;
							No1.bBypassStop:=1;
							No1.iBypassStopState:=0;
							No1.iBypassStopCnt:=0;
						END_IF;
					END_IF
				ELSIF (No1.GE_SET.stControlParam[2].VAL=0)THEN(*bypass option on?*)
					IF(No1.SCR_Allowed_Start_Temp=1)THEN	(* Tier III pre mode on*)
						IF (No1.bBypassStart=0) THEN
							No1.bBypassStart:=1;
							No1.iBypassStartState:=0;
							No1.iBypassStartCnt:=0;
							No1.bBypassStop:=0;
							No1.iBypassStopState:=0;
							No1.iBypassStopCnt:=0;
						END_IF;
					ELSE
						IF (No1.bBypassStop=0) THEN
							No1.bBypassStart:=0;
							No1.iBypassStartState:=0;
							No1.iBypassStartCnt:=0;
							No1.bBypassStop:=1;
							No1.iBypassStopState:=0;
							No1.iBypassStopCnt:=0;
						END_IF;
					END_IF
				END_IF
			ELSE (*engine run off*)
				IF (No1.iFlushingEnable=0) THEN
					 No1.RBV.oValveCmdAuto :=1; (*1=open*)
					 No1.RSV.oValveCmdAuto :=0; (*1=open*)
					 No1.Bypass_Sys_Active.AV :=0;
				ELSE
					 No1.RBV.oValveCmdAuto :=0; (*1=open*)
					 No1.RSV.oValveCmdAuto :=1; (*1=open*)

				END_IF
			END_IF;
		END_IF;
	END_IF;

(*	IF (No1.Bypass_Sys_Active.PV) THEN
		IF (No1.Engage_SCR.PV=0) THEN
			IF (No1.iFlushingEnable=0) THEN
				IF (No1.bBypassStop=0) THEN
					No1.bBypassStop :=1;
				END_IF;
			END_IF;
		END_IF;
	END_IF;
*)
	IF (No1.bBypassStart) THEN
		(* BypassStartProcessGE(IN:=No3);*)
		BypassStart_NO1(IN:=No3);
		No1.bBypassStop:=0;
	ELSIF (No1.bBypassStop) THEN
		IF (No1.iFlushingEnable=0) THEN
			(*BypassStopProcessGE(IN:=No3);*)
			BypassStop_NO1(IN:=No3);
			No1.bBypassStart:=0;
		END_IF;
	END_IF;
END_IF;
END_PROGRAM