PROGRAM InterfaceCheckOkay
(*LPSCR interface check*)
VAR
	PT:TIME:=T#2S;
	VV_Manual:WORD:=0;
	DosingFM_TON: TON;
	PT3M:TIME:=T#3M;
	ET:TIME;
	BurnerAllowFalling:TOF;
	BurnerAllowFallingDelay:BOOL;
	FOStopCheck:CheckRising;
	FOStopFlag:BOOL;
	UnsuppressedDosingUreaFlowmeter:UINT:=0;
	Unsuppressed_TDelay_DosingUreaFlowmeter: UINT:=60;
	UnsuppressedDosingAirOutletPT:UINT:=0;
	Unsuppressed_TDelay_DosingAirOutletPT: UINT:=5;
	UnsuppressedDosingUreaInletPT:UINT:=0;
	Unsuppressed_TDelay_DosingUreaInletPT: UINT:=15;
	Emergencystop_value1:BOOL;
	Emergencystop_value2:BOOL;
	Emergencystop_value3:BOOL;
	UnsuppressedSupplyUreaInletPDS:UINT:=0;
	Unsuppressed_TDelay_SupplyUreaInletPDS: UINT:=10;
(*	UnsuppressedDosingUreaFlowmeter:UINT:=0;*)

	cntReset_Alarm_Delay: UINT;
	diSupplyUreaInletPDS_ENA_SP: BOOL;
	SuppressedDosingUreaFlowmeter: UINT;
	suppressed_TDelay_DosingAirOutletPT: UINT;
	chamber_suppress_delay: UINT;
	suppressed_TDelay_SupplyUreaInletPDS: UINT;
	suppressedDosingUreaInletPT: UINT;
	Delay_chamberPDT: UINT;
	chamber_temp_suppress_delay: UINT;
END_VAR
(*check valve manual mode*)
 IF ( DI_3.Bits.SCRControlAuto=1) THEN
	VV_Manual:= manMode1.Data AND 16#00FF;
ELSE
	VV_Manual:=0;
END_IF


(*internal signal 4-3*)
(*    // ExtVV Ready Check  *)
IF(DI_3.Bits.SCRControlAuto=1) AND( al_LP_SystemAlarm.Bits.Emergency_Stop=0) THEN
	IF (NOT( RSV.fValveStatus.Bits.Fault_flag) AND NOT( RSV.fValveStatus.Bits.SensorFail_flag)) THEN
		IF (NOT( ASV.fValveStatus.Bits.Fault_flag) AND NOT( ASV.fValveStatus.Bits.SensorFail_flag)) THEN
			IF (NOT( BTV.fValveStatus.Bits.Fault_flag) AND NOT( BTV.fValveStatus.Bits.SensorFail_flag)) THEN
				IF (NOT( RBV.fValveStatus.Bits.Fault_flag) AND NOT( RBV.fValveStatus.Bits.SensorFail_flag)) THEN
					IF (NOT( BSV.fValveStatus.Bits.Fault_flag) AND NOT( BSV.fValveStatus.Bits.SensorFail_flag)) THEN
						IF (NOT( RTV.fValveStatus.Bits.Fault_flag) AND NOT( RTV.fValveStatus.Bits.SensorFail_flag)) THEN
(*								//  with EGB *)
							  IF ( stControlParam.Bits.WithEGB=1) THEN
									IF (NOT( EGB_BV.fValveStatus.Bits.Fault_flag) AND NOT( EGB_BV.fValveStatus.Bits.SensorFail_flag)) THEN
										IF (NOT( EGB_SV.fValveStatus.Bits.Fault_flag) AND NOT( EGB_SV.fValveStatus.Bits.SensorFail_flag)) THEN
											IF (VV_Manual=0) THEN(* VV Manual then VVReady is false ; 2018.02.21. from SH909 *)
												 iStatusActive.Bits.ExtVVReady :=1;
											ELSE
												iStatusActive.Bits.ExtVVReady :=0; (* gabi 1017 *)
											END_IF;
										ELSE
										iStatusActive.Bits.ExtVVReady :=0;
										ioFault1.Bits.EGB_SV_Fault:=1;
										LP_Dosing_Shutdown_Debug_Code[17]:=TRUE;
										END_IF;
									ELSE
									iStatusActive.Bits.ExtVVReady :=0;
									ioFault1.Bits.EGB_BV_Fault:=1;
									LP_Dosing_Shutdown_Debug_Code[18]:=TRUE;
									END_IF;
							   ELSE(*  // without EGB then	 *)
									IF (VV_Manual=0) THEN
										warningCode.Bits.SetValveManualmode:=0;
	(*										//  VV Manual then VVReady is false ; 2018.02.21. from SH909 *)
										 iStatusActive.Bits.ExtVVReady :=1;
									ELSE
										iStatusActive.Bits.ExtVVReady :=0;
									END_IF;
							   END_IF;
						ELSE
						iStatusActive.Bits.ExtVVReady :=0;
						ioFault1.Bits.RTV_Fault:=1;
						LP_Dosing_Shutdown_Debug_Code[13]:=TRUE;
						END_IF;
					ELSE
					iStatusActive.Bits.ExtVVReady :=0;
					ioFault1.Bits.BSV_Fault:=1;
					LP_Dosing_Shutdown_Debug_Code[14]:=TRUE;
					 END_IF;
				ELSE
				iStatusActive.Bits.ExtVVReady :=0;
				ioFault1.Bits.RBV_Fault:=1;
				LP_Dosing_Shutdown_Debug_Code[12]:=TRUE;
				END_IF;
			ELSE
			iStatusActive.Bits.ExtVVReady :=0;
			ioFault1.Bits.BTV_Fault:=1;
			LP_Dosing_Shutdown_Debug_Code[15]:=TRUE;
			END_IF;
		ELSE
		iStatusActive.Bits.ExtVVReady :=0;
		ioFault1.Bits.ASV_Fault:=1;
		LP_Dosing_Shutdown_Debug_Code[16]:=TRUE;
		END_IF;
	ELSE
	iStatusActive.Bits.ExtVVReady :=0;
	ioFault1.Bits.RSV_Fault:=1;
	LP_Dosing_Shutdown_Debug_Code[11]:=TRUE;
	END_IF;
ELSE
	 iStatusActive.Bits.ExtVVReady :=0;
END_IF

	 iStatusActive.Bits.FlushingActive := LP.Dosing_Sys_Flush_Seq_Running.VAL;


(*	//////////////////////////////////////////////////////////////////////////////////////// *)
(*	//  Interface okay check routine *)
(*	Bypass sys. Interface Okay(1=Okay) *)
(*	IF (( iStatusActive.Bits.ExtVVReady =1) AND ( aiPDT4RBV.flag.Bits.oSF =0)) THEN *)
	IF (( iStatusActive.Bits.ExtVVReady =1) AND ( LP.RBV_PDT.SF =0)) THEN
		 stInterface.Bits.BypassInterfaceOkay :=1;
	ELSE
		 stInterface.Bits.BypassInterfaceOkay :=0;
	END_IF;


		IF (( ercs.iEngageSCR=0) AND ( ams.iMERunning=0) AND
			( burner.iReady) AND ( blower.iReady) AND
			( iStatusActive.Bits.ExtVVReady)) THEN
(*			//bypass valve check *)
				IF (( RBV.iValveOpen) AND ( RSV.iValveClose)) THEN
					IF ( stControlParam.Bits.WithEGB=1) THEN
						IF ( EGB_SV.iValveClose) THEN
							IF(iStatusActive.Bits.DosingSystemReady=1 AND NOT( iStatus.Data= stSealing) AND NOT( iStatus.Data= stVenting)  )THEN
								 LP.Standby_Heat_Ready_AMS.AV :=1;
							END_IF
						END_IF
					ELSE
						IF(iStatusActive.Bits.DosingSystemReady=1 AND NOT( iStatus.Data= stSealing) AND NOT( iStatus.Data= stVenting)  )THEN
							 LP.Standby_Heat_Ready_AMS.AV :=1;
						END_IF
					END_IF
				ELSE
							 LP.Standby_Heat_Ready_AMS.AV :=0;
				END_IF
		ELSE
			 LP.Standby_Heat_Ready_AMS.AV :=0;
		END_IF

   	MGOPumpOperation();

	IF (( ams.iMERunning=1) AND
		( RBV.iValveClose= TRUE AND RBV.iValveOpen =FALSE ) AND
		 ( RSV.iValveOpen=TRUE AND RSV.iValveClose= FALSE) AND
		 ( RTV.iFeedbackPosition >= 10.0)) THEN
		 LP.All_Flow_Through.AV :=1;
	ELSE
		 LP.All_Flow_Through.AV :=0;
	END_IF

(*	////////////////////////////////////////////////////////////////////////////// *)
(*	//   Dosing unit interface Okay   LP.Dosing_Urea_Flowmeter.PV*)
	 stInterface.Bits.DosingUnitInterfaceOkay :=0;

(*	IF ( aiDosingFlowMeter.flag.Bits.oSF =0) THEN *)
	IF ( LP.Dosing_Urea_Flowmeter.SF =0) THEN
		IF (  LP.Dosing_Urea_Outlet_PT.SF =0) THEN
			IF (  LP.Dosing_Air_Inlet_PT.SF =0) THEN
(*				IF (LP.Dosing_Air_Outlet_PT.SF =0) THEN*)
					IF (  LP.Chamber_Inlet_Temp.SF =0) THEN
						IF (LP.Chamber_Outlet_Temp.SF=0) THEN
							IF ( LP.Chamber_PDT.SF =0) THEN
								 stInterface.Bits.DosingUnitInterfaceOkay :=1;
							END_IF
						END_IF
					END_IF
				(*END_IF*)
			END_IF
 		END_IF;
	END_IF;

(* // Soot blower interface Okay *)
	IF (LP.Blower_Air_Inlet_PT.SF =0) THEN
		 stInterface.Bits.SootblowerInterfaceOkay  :=1;
	ELSE
		 stInterface.Bits.SootblowerInterfaceOkay  :=0;
	END_IF


(* //check dosing ready  or dosing system ready    *)
(*    iStatusActive.Bits.DosingSystemReady:=0;*)

	IF (( stInterface.Bits.UreaTankInterlockOkay=1) AND ( stInterface.Bits.DosingUnitInterfaceOkay =1))THEN
		 IF (
				( al_LP_SystemAlarm.Bits.Emergency_Stop=0) AND ( al_LP_SystemAlarm.Bits.POWER_Fail=0)  AND
				( burner.iReady) AND NOT( burner.iCommonAlarm) AND
				( manMode1.Bits.Suppply_Automode) AND
				(DI_3.Bits.SCRControlAuto=1)
			)THEN
						 iStatusActive.Bits.DosingSystemReady:=1;
			ELSE
						 iStatusActive.Bits.DosingSystemReady:=0;
			END_IF;
	ELSE
			iStatusActive.Bits.DosingSystemReady:=0;
	END_IF;



(*	//safety code update 20190708 mjkim : except case heating eg and standby heat*)
	IF ( ercs.iEngageSCR=0) THEN
		IF(iHeatingEGState=0) THEN
			IF(ercs.iReducingAgentAllowed=0) THEN
				IF( iStandbyHeatState=0 )THEN
					IF ( CoolingActive=1)THEN
						 CoolingActive:=0;
					END_IF;
				END_IF;
			END_IF;
		END_IF;
	END_IF;

	IF ( ( ercs.iEngageSCR=1) AND ( ams.iLowSulfurSupplied =1) ) THEN
		 fVentingEnable:=1;
(*		 // vent/sealing for 30 min  *)
	END_IF;	 	
(*	//FlushingActive *)
(*	//  chamber SCR status update *)
	 uiDosingStatus:=0;
	IF ( stDosingManCond.Bits.Supply_Pump_Running) THEN
		IF (LP.Reducing_Agent_Available.VAL) THEN
			 uiDosingStatus:=2;
		ELSE
			 uiDosingStatus:=1;	
		END_IF
	END_IF


(* /////////////////////////////////////////////////////////////////	 *)
(*	// manual start condition check  *)
(*	///////////////////////////////////////////////////////////////// *)

	 stSupplyManCond.Bits.No1_SCR_Manual_Mode:= stSupplyManCond.Bits.No2_SCR_Manual_Mode:= stDosingManCond.Bits.SCR_Manual_Mode :=NOT( DI_3.Bits.SCRControlAuto);
     stSupplyManCond.Bits.No1_Engine_Running := stSupplyManCond.Bits.No2_Engine_Running := stDosingManCond.Bits.Engine_Running := ams.iMERunning;

(*	//  Sootblower Status update *)

	IF ( bSootBlowing) THEN
		 uiSootblowerStatus:=2;
	ELSE
		(*IF (LP.Blower_Air_Inlet_PT.PV >4) THEN
			uiSootblowerStatus:=1;
		ELSE
			uiSootblowerStatus:=0;
		END_IF*)

		(*IF (LP.Blower_Air_Inlet_PT.LL=0) THEN
			uiSootblowerStatus:=2;
		ELSE
			uiSootblowerStatus:=0;
		END_IF*)
		uiSootblowerStatus:=0;
	END_IF

	(* Soot Blower Operation status display*)
	LP.SootBlowerOpStatus :=uiSootblowerStatus;

(*	IF ( aiMainEngineLoad.rAIValue >= MinLoad) THEN *)
(*
	IF ( LP.Engine_Load.PV >= MinLoad) THEN
		 warningCode.Bits.EngineLoadLows:=0;
	ELSE
		IF ( ercs.iReducingAgentAllowed) THEN
			 warningCode.Bits.EngineLoadLows:=1;
		ELSE
			 warningCode.Bits.EngineLoadLows:=0;
		END_IF;
	END_IF
*)
	IF ( CMN.Supply_Urea_Outlet_PT.PV >=  CMN.Supply_Urea_Outlet_PT.VLO) THEN
		 stDosingManCond.Bits.Supply_Urea_Outlet_PT_OK :=1;
	ELSE
		 stDosingManCond.Bits.Supply_Urea_Outlet_PT_OK :=0;
	END_IF

	IF (  LP.Chamber_Inlet_Temp.PV >=  LP.Chamber_Inlet_Temp.VLO) THEN
		 stDosingManCond.Bits.Chamber_inlet_Temp_OK :=1;
	ELSE
		 stDosingManCond.Bits.Chamber_inlet_Temp_OK :=0;
	END_IF

	IF (  LP.Dosing_Air_Inlet_PT.PV >=   LP.Dosing_Air_Inlet_PT.VLO) THEN
		 stDosingManCond.Bits.Dosing_Air_Inlet_PT_OK :=1;
	ELSE
		 stDosingManCond.Bits.Dosing_Air_Inlet_PT_OK :=0;
	END_IF

	IF ( LP.Dosing_Urea_Flowmeter.SF) THEN
		 stDosingManCond.Bits.Dosing_Flowmeter_OK :=0;
	ELSE
		 stDosingManCond.Bits.Dosing_Flowmeter_OK :=1;
	END_IF

(*	IF ( aiMainEngineLoad.rAIValue>=10.0) THEN *)

	IF ( LP.Engine_Load.PV>=MinLoad) THEN
		 stDosingManCond.Bits.Engine_Load_greater:=1;
	ELSE
		 stDosingManCond.Bits.Engine_Load_greater:=0;
	END_IF

	IF ( LP.RTV_Feedback.PV > 5.0) THEN
		 stDosingManCond.Bits.RTVisOPEN:=1;
	ELSE
		 stDosingManCond.Bits.RTVisOPEN:=0;
	END_IF


 iStatusActive.Bits.CoolingActive:= CoolingActive;
(*
BurnerAllowFalling(IN:=  LP_BURNER.Burner_Allowed.VAL ,PT:=PT3M,Q=>BurnerAllowFallingDelay,ET=>ET);
*)

FOStopCheck(CLK:=NOT(BurnerAllowFallingDelay),Q=>FOStopFlag);
IF (FOStopFlag) THEN
	IF (  LP_BURNER.Burner_Ready.VAL=0) THEN
		 BurnerFORunStop :=0;
	END_IF;
END_IF

END_PROGRAM