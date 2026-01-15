PROGRAM SequenceTask_LP_SCR  (*  100ms  process sequence task*)
VAR
	bRegenerationFlag:BOOL:=0;
	DosingRunTime:UINT:=0;
	iTime:UINT :=0;
	timRunTime:TIME;
	iSequenceCnt:UINT:=0;(* running cnt *)
(*	todayis:DT; *)
(*	My_LocalTime:  DATE_AND_TIME; *)

	bstop_regeneration: BOOL;
END_VAR
iSequenceCnt:=iSequenceCnt+1;
LP_Operating_Status();

IF ( flagFirstRun=0) THEN
	InterfaceCheckOkay();
	IF ( iFlushingEnable=1) THEN
		FlushingProcess();
	END_IF

(*	// Urea Injection  LP.Reducing_Agent_Setpoint*)
	IF ( bUreaInjection=1) THEN
		UreaInjectionProcess();
		IF ( LP.Dosing_Air_Inlet_Sol_VV.VAL) AND ( LP.Dosing_Urea_Inlet_Sol_VV.VAL) AND ( LP.Reducing_Agent_Setpoint.PV > 20.0) THEN
			IF ( bDosingUnitRunningProcess=0) THEN
				 bDosingUnitRunningProcess:=1;
			END_IF
		ELSE
			IF ( bDosingUnitRunningProcess) THEN
				 bDosingUnitRunningProcess:=0;
			END_IF
		END_IF
	ELSE
		IF ( bDosingUnitRunningProcess) THEN
			 bDosingUnitRunningProcess:=0;
		END_IF
	END_IF

	IF ( bCoolingEnabled=1) THEN
		CoolingProcess();
	END_IF

	IF ( bSootBlowing =1) THEN
		SootBlowingProcess();
	END_IF

	IF ( bStandbyHeatRun) THEN
		StandbyHeatRunProcess();
	END_IF

	IF ( bRegenerationRun) THEN
		RegenerationRunProcess();
	END_IF

(*sootblower manual control*)
	IF ( manMode1.Bits.SootBlow_Manmode=1) THEN
			IF (( manmode_cmd_Run.Bits.SootblowingLocalStart) AND ( bSootBlowing =FALSE) AND (LP.Blower_Air_Inlet_PT.PV >3.0 AND LP.Chamber_PDT.HH=0 AND LP.Blower_Air_Inlet_PT.LL=0)) THEN
				 bSootBlowing :=TRUE;
				 iSootBlowingState :=0;
				 iSootBlowingCnt :=0;
				 manmode_cmd_Run.Bits.SootblowingLocalStart :=LP.PROCESS_SCR.bSootBlowingManStart:=0;
			END_IF

			IF ( manmode_cmd_Stop.Bits.SootblowingLocalStop) AND ( bSootBlowing ) THEN
				iSootBlowingVVno:=0;
				(*wSootBlowingOnTime:=0;*)
				 (*bSootBlowing :=FALSE;   *)
				 iSootBlowingState :=30;
				 iSootBlowingCnt :=0;
				 DO_3.Data :=0;
				 DO_4.Data :=0;
			 	 DO_5.Data :=0;
				 bSootBlowingPDTHi:=0;
				 manmode_cmd_Stop.Bits.SootblowingLocalStop:=LP.PROCESS_SCR.bSootBlowingManStop:=0;
			END_IF
	END_IF  

(*sootblower auto control*)
	IF ( manMode1.Bits.SootBlow_Manmode=0 ) THEN
			IF(
				(ercs.iEngageSCR=1 AND  ams.iLowSulfurSupplied =1 AND LP.Engine_Running.PV =1 AND LP.Chamber_PDT.HH=0 AND LP.Blower_Air_Inlet_PT.LL=0) OR
				((MainStatus = stStandbyHeat )OR (MainStatus = stRegeneration ) OR (MainStatus = stHeatingEG )OR (MainStatus = stDosingReady ) OR (MainStatus = stUreaInjection ))AND
				 NOT(al_LP_SystemAlarm.Bits.Emergency_Stop)
				)  THEN
					IF ( bSootBlowing =FALSE) THEN
						 bSootBlowing :=TRUE;
						 iSootBlowingState :=0;
						 iSootBlowingCnt :=0;
					END_IF
		
					IF ( LP.Chamber_PDT.HI =0) THEN
						IF ( bSootBlowing =FALSE) THEN
							 bSootBlowing:=1;
							 bSootBlowingPDTHi:=1;
						END_IF
					ELSE
							IF ( bSootBlowing =TRUE) AND ( bSootBlowingPDTHi=1) THEN
									 iSootBlowingState :=0;
									 iSootBlowingCnt :=0;
									 DO_3.Data :=0;
									 DO_4.Data :=0;
								 	 DO_5.Data :=0;
									 bSootBlowingPDTHi:=0;
								IF(uiSootBlowingPDTErrCnt=1)THEN
										iSootBlowingVVno:=0;
									(*	iLeftTime:=0;*)
								END_IF
							END_IF
					END_IF
			ELSE
				IF ( bSootBlowing =TRUE) AND ( bSootBlowingPDTHi=0) THEN
						 iSootBlowingState :=30;
						 iSootBlowingCnt :=0;
						 DO_3.Data :=0;
						 DO_4.Data :=0;
					 	 DO_5.Data :=0;
						 iStatusActive.Bits.SootBlowingActive:=0;
				END_IF;
			END_IF;
	END_IF;

(*	 Regeneration request condition*)
		IF (( ercs.iEngageSCR=0 )AND ( ams.iMERunning=1)
		 AND ( iStatusActive.Bits.ExtVVReady) AND ( blower.iReady)
		 AND ( burner.iReady)  AND ( ams.iLowSulfurSupplied)) THEN
				timRunTime := timSCRRunningTotal - timRegenerationLast;
				DosingRunTime:=INT_TO_UINT(TIME2HR(TI:=timRunTime));
				(*timSCRRunningNow*)
							IF (DosingRunTime >=( stRegenerationParam.RegenerationPeriod))
							 OR ( iRegenerationFailCount>1) OR (bRegenerationFlag) THEN
								 LP.Regeneration_Ready_AMS.AV :=1;
								 warningCode.Bits.RegenerationAvailable:=1;
							ELSE
								 LP.Regeneration_Ready_AMS.AV :=0;
								 warningCode.Bits.RegenerationAvailable:=0;
							END_IF
		ELSE
				LP.Regeneration_Ready_AMS.AV :=0;
				(* warningCode.Bits.RegenerationAvailable:=0;*)
		END_IF
(*	// Regeneration is started by user command  *)
	IF (
		(( ams.iRegenerationStart)AND ( manMode1.Bits.Regeneration_Remote)) OR(*AMS remote start*)
	 	(( manmode_cmd_Run.Bits.RegenerationLocalStart) AND ( manMode1.Bits.Regeneration_Remote=0))

		) THEN (*manual start . 1: auto, 0: manual control*)
				IF ( ams.iMERunning=1) THEN
					IF ( ercs.iEngageSCR=0)  AND ( ams.iLowSulfurSupplied) THEN
						IF ( MainStatus <>  stRegeneration) THEN
		(*				 //safety code, only  *)
							 iRegenerationEnable:=1;
							 bstop_regeneration:=0;
						END_IF
	
					END_IF
				END_IF
		 manmode_cmd_Run.Bits.RegenerationLocalStart := LP.PROCESS_SCR.bRegenManStart:=0;
	END_IF
(*	// Regeneration is stopped by user command  *)
	IF (
	((ams.iRegenerationStop)AND ( manMode1.Bits.Regeneration_Remote)) OR(*AMS remote start*)
	(( manmode_cmd_Stop.Bits.RegenerationLocalStop) AND (manMode1.Bits.Regeneration_Remote=0))
	)THEN (*manual start . 1: auto, 0: manual control*)
			IF ( MainStatus =  stRegeneration) THEN
	(*		//safety code, only  *)
				IF(bstop_regeneration =0)THEN
					 iRegenerationState:=30;
					 iRegenerationCnt:=0;
 					 bstop_regeneration:=1;
				END_IF
			END_IF
			 manmode_cmd_Stop.Bits.RegenerationLocalStop := LP.PROCESS_SCR.bRegenManStop:=0;
	END_IF

	
(**********************************************************************************************************)
(* SCR main status define*)

	CASE  MainStatus OF
	stInitial: iTime:=0;
	(*	 // init initial value check  *)
	(*	// after boot process, only one time, process is done *)
			dwTimestampSCRNowStart :=  dwTimestampNow;
			MainStatus := stPrepare_Ready;
		 	stPrepare_Ready: iTime:= stPrepare_Ready;
			iStatus.Data:= stPrepare_Ready;
			(*LP.RBV_Open_Cmd.AV:=0;(*RBV open*)*)
			 IF (stControlParam.Bits.VentingManual) THEN
			 	fVentingEnable:=1;  (* added at 2018.07.02. at SH919 S/T that venting is limited to minimum run.   *)
			 ELSE
				 fVentingEnable:=0;  (* added at 2018.07.02. at SH919 S/T that venting is limited to minimum run.   *)
			END_IF;
	(*		// auto valve position change *)
	(*		//IF ( DI_1.Bits.SCRControlAuto=1) AND ( fAutoValveRun)   THEN *)
			IF ( fAutoValveRun) AND ( DI_3.Bits.SCRControlAuto=1) THEN
					 MainStatus := stValveInitial;
	(*				 // state transition to standbyheat *)
					 iValveInitialState :=0;
					 iValveInitialCnt:=0;
					 fAutoValveRun:=0;
			ELSE
	(*		// standby heat start check, if condition is ok, then changed to standby heat *)
					IF (
						(( ams.iStandbyHeatStart) AND ( manMode1.Bits.StandbyHeat_Remote)) OR
					 	(( manmode_cmd_Run.Bits.StandbyHeatLocalStart) AND ( manMode1.Bits.StandbyHeat_Remote=0))
						) THEN
							IF ( LP.Standby_Heat_Ready_AMS.VAL  ) THEN
								IF ( MainStatus <> stStandbyHeat) THEN
									 MainStatus := stStandbyHeat;
			(*						 // state transition to standbyheat *)
									 iStandbyHeatState :=0;
									 iStandbyHeatCnt:=0;
								END_IF
							END_IF
						 manmode_cmd_Run.Bits.StandbyHeatLocalStart := LP.PROCESS_SCR.bStandbyHeatManStart:=0;
					END_IF
		
		(*			// state transition when engagescr is on or LP_running is on, then change to the stReady state *)
					IF (( ercs.iEngageSCR=1) OR  ( ams.iMERunning=1)) THEN
							 MainStatus := stReady;
		(*					  // state transition to standbyheat *)
						
					END_IF;
			END_IF;
	
			IF (  LP_BURNER.Burner_Ready.VAL=0) AND ( HmiCmdOperation.Bits.BurnerManual=0) THEN
		(*	//safety code *)
				 BurnerFORunStop :=0;
		(*		 // BURNER F.O Run *)
			END_IF;
	
	
	stStandbyHeat:
		  iStatus.Data:= stStandbyHeat;
			IF (
				(( ams.iStandbyHeatStop) AND ( manMode1.Bits.StandbyHeat_Remote)) OR
				(( manmode_cmd_Stop.Bits.StandbyHeatLocalStop) AND ( manMode1.Bits.StandbyHeat_Remote=0))
				) THEN
				IF ( iStandbyHeatState<30) AND ( iStandbyHeatState>1) THEN
					 iStandbyHeatState :=30;
					 iStandbyHeatCnt:=0;
				END_IF
				 manmode_cmd_Stop.Bits.StandbyHeatLocalStop := LP.PROCESS_SCR.bStandbyHeatManStop:=0;
			END_IF
			StandbyHeatProcess();

	
	stRegeneration:
			RegenerationProcess();
	
	stReady:
	(*	 // engine is run  *)
			iTime:= stReady;
	(*		 // engine is running  *)
			 iStatus.Data:= stReady;
			ValveInitialProcess();
	(*		 // OP Status display *)
	(*	// heating by EG check  *)
	(*	//////////////////////////////////////////////////////// *)
	(*	//   test code for vent/sealing *)
	(*	// vent/sealing check, if condition is ok, then changed to vent/sealing *)
		IF ( iStopValveControl=0) THEN
			 IF ( DI_3.Bits.SCRControlAuto=1) THEN
				 IF ( ams.iMERunning=1) THEN
					IF ( ercs.iEngageSCR=0 ) THEN
							IF ( iRegenerationEnable=0) THEN
								IF ( blower.iReady) AND NOT( blower.iCommonAlarm) AND(( iStatusActive.Bits.ExtVVReady=1) AND (LP.Ext_Valve_Sys_Ready.PV=1)) THEN
										 (* added at 2018.07.02. at SH919 S/T   *)
							 		IF  ( fVentingEnable) THEN
										 MainStatus := stVenting;   (*// state transition to standbyheat  *)
										 iVentingState :=0;
										 iVentingCnt:=0;
									ELSE
										 MainStatus :=  stSealing;
										 iSealingState:=0;
										 iSealingCnt:=0;
									END_IF;
								END_IF
							ELSE
								IF (
									(ams.iLowSulfurSupplied=TRUE) AND
									( blower.iReady) AND NOT( blower.iCommonAlarm) AND
									( burner.iReady) AND NOT( burner.iCommonAlarm) AND
									( iStatusActive.Bits.ExtVVReady)
									) THEN
									 MainStatus := stRegeneration;
		(*							 // state transition to standbyheat *)
									 iRegenerationState :=0;
									 iRegenerationCnt:=0;
								END_IF;
							END_IF
					ELSE
						IF ( iStatusActive.Bits.DosingSystemReady=1) AND (( iStatusActive.Bits.ExtVVReady=1) AND (LP.Ext_Valve_Sys_Ready.PV=1)) AND ( ams.iLowSulfurSupplied) THEN
							 MainStatus := stHeatingEG;
							 Heatingflag:=1;
							 iHeatingEGState :=0;
							 iHeatingEGCnt:=0;
						ELSE
							 MainStatus := stSealing;
							iSealingState:=0;
							 iSealingCnt:=0;
						END_IF;
				
					END_IF;
	(*				//IF (( ercs.iEngageSCR=0) THEN *)
				 END_IF;
	(*			 //IF ( ams.iMERunning=1) THEN *)
			 END_IF;
	(*		 //IF ( DI_1.Bits.SCRControlAuto=1) THEN *)
		 
			IF (( ercs.iEngageSCR=0) AND  ( ams.iMERunning=0)) THEN
					 MainStatus := stPrepare_Ready;
	(*				 // state transition to stPrepare_Ready *)
			END_IF
		END_IF;
		
		IF (  LP_BURNER.Burner_Ready.VAL=0) AND ( HmiCmdOperation.Bits.BurnerManual=0) THEN
	(*	//safety code *)
			 BurnerFORunStop :=0;
	(*		  // BURNER F.O Run *)
		END_IF;
	
		
	stVenting:		(*   Venting process   *)
			VentingProcess();

	stSealing:  	(*   Sealing process   *)
			SealingProcess();

	stHeatingEG:
			(*   Dosing ready check   *)
			IF ( ercs.iEngageSCR=1) AND ( ams.iMERunning=1) AND (ams.iLowSulfurSupplied=1)AND
				( burner.iReady) AND ( iStatusActive.Bits.ExtVVReady=1) AND (LP.Ext_Valve_Sys_Ready.PV=1) THEN
	(*				  //bypass valve check for HeatEG *)
					IF ( ( RBV.iValveClose=1) AND ( RSV.iValveOpen) AND ( ASV.iValveClose)) THEN
						IF ( iStatusActive.Bits.HeatingEGActive=1 AND
							LP.Chamber_Inlet_Temp.PV >=LP.Chamber_Inlet_Temp.VLO AND LP_UDC.Temp_For_Udc_Inlet_Mean.PV >= LP_UDC.Temp_For_Udc_Inlet_TP.VAL AND
							LP_UDC.Temp_For_Udc_Outlet.PV >= LP_UDC.Temp_For_Udc_Outlet_TP.VAL AND
							LP.Enable_Reducing_Agent.PV=1
							) THEN
	(*							// start heating by EG process *)
							 MainStatus := stDosingReady;
							 iDosingReadyState :=0;
							 iDosingReadyCnt:=0;

						END_IF;	
					END_IF;
			END_IF;

			HeatingEGProcess();

	
	stDosingReady:
			iTime:= stDosingReady;  (*   Dosing Ready check   *)
		(*		// dosing start check  *)
			IF ( ercs.iEngageSCR=1 )THEN
						IF (ercs.iReducingAgentAllowed=1 AND ams.iLowSulfurSupplied=1) THEN
					(*				IF ( aiMainEngineLoad.rAIValue >=  MinLoad) THEN  LP.Engine_Load.PV *)
									IF (LP.Engine_Load.PV >=  MinLoad) THEN
						
										IF  (( iDosingReadyState=20) AND ( LP.All_Flow_Through.VAL=1) AND  ( iStatusActive.Bits.ExtVVReady=1) AND (LP.Ext_Valve_Sys_Ready.PV=1) AND ( CoolingActive) AND (( SupplyStarter.iNo1SupplyPumpRunning) OR ( SupplyStarter.iNo2SupplyPumpRunning))) THEN

					(*				  //bypass valve check for Urea Injection *)
					(*				  //  BSV  holding 100% ??? --> 20 *)
											IF (( RBV.iValveClose) AND ( RSV.iValveOpen) AND ( LP.RTV_Feedback.PV >  vvClose) AND ( ASV.iValveClose)) THEN
												IF ( stControlParam.Bits.WithEGB=1) THEN
													IF (( BTV.iValveClose) AND ( EGB_SV.iValveOpen) ) THEN
					(*										// start Urea Injection process *)
														IF ( LP.Chamber_Inlet_Temp.LO =0) AND ( CMN.Supply_Urea_Outlet_PT.LO=0) AND ( LP.Dosing_Air_Inlet_PT.LO=0) THEN
															IF ( bUreaInjection=0) THEN
																 bUreaInjection:=1;
																 iUreaInjectionState :=0;
																 iUreaInjectionCnt:=0;
															END_IF;
														END_IF;
	
													END_IF;
												ELSE    
													IF ( ( BTV.iValveOpen)) THEN
					(*									// start Urea Injection process *)
														IF ( LP.Chamber_Inlet_Temp.LO =0) AND ( CMN.Supply_Urea_Outlet_PT.LO =0) AND ( LP.Dosing_Air_Inlet_PT.LO=0) THEN
					(*										// MainStatus := stUreaInjection; *)
															IF ( bUreaInjection=0) THEN
																 bUreaInjection:=1;
																 iUreaInjectionState :=0;
																 iUreaInjectionCnt:=0;
															END_IF;	
														END_IF;	
													END_IF;
												END_IF;
											END_IF;
										END_IF;
									END_IF;
						END_IF;
			ELSE
				IF ( iDosingReadyState<30) THEN
					 iDosingReadyState := 30; 
					 iDosingReadyCnt:=0;
				END_IF
			END_IF;
	

			DosingReadyProcess(); (*Tier III enterence*)
	
	
	stValveInitial:
			iTime:= stValveInitial;
	(*		// engine is running  *)
			iStatus.Data:= stValveInitial;
	(*		// OP Status display *)
			ValveInitialProcess();
	
	END_CASE;

	(*   check event list   *)
	EventCheck();
	
	IF ( bDosingUnitRunningProcess) THEN
		DosingUnitRunningProcess();  (*   Dosing    *)
	END_IF

END_IF;

END_PROGRAM