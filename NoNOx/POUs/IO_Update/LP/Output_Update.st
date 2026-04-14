PROGRAM Output_Update
VAR
	iCnt:INT:=0;
	First_Run:BOOL:=TRUE;
	SAVV_Update_ASV:SAVV_Update_Goback_close;
	SAVV_Update_BTV:SAVV_Update_Reverse_Goback_close;
	SAVV_Update_RBV:SAVV_Update_Reverse_Goback_open;
	SAVV_Update_RSV:SAVV_Update_Reverse_Goback_close;
	SAVV_Update_EGB_SV:SAVV_Update_Reverse_Goback_close;

END_VAR
iCnt:=iCnt+1;

IF (First_Run) THEN
 	First_Run:=0;
	(*  Define Valve Initial position *)
	EGB_SV.oValveCmdAuto:=CLOSE;
	BTV.oValveCmdAuto:=CLOSE;
	ASV.oValveCmdAuto:=CLOSE;
	RBV.oValveCmdAuto:=OPEN;
	RSV.oValveCmdAuto:=CLOSE;
	RTV.CmdPositionAuto :=0.0; (* 0-100 % ; 0=close, 100=open*)
	BSV.CmdPositionAuto :=0.0; (* 0-100 % ; 0=close, 100=open*)
	EGB_BV.CmdPositionAuto :=100.0; (* 0-100 % ; 0=close, 100=open*)
END_IF


(*  burner.oFlowmeter4EG.rAOValue := rMassFlowRate;  *)
(* //  AO m2C3    *)
(*  burner.oEngineLoad.rAOValue := aiMainEngineLoad.rAIValue; *)
(* //////////////////////////////////////////////////////////////// *)
(* /// REMARK!!!  WARNING !! only commissioning mode  *)
(* //  safety function test code   at 2017.07.25.  *)
(* /////////////////////////////////////////////////////////////// LP.Reducing_Agent_Setpoint.PV *)
(* IF ( stControlParam.Bits.DosingSafetyCheck) AND ( aiReducingAgentSetpoint.flag.Bits.fManual) THEN *)

IF ( stControlParam.Bits.DosingSafetyCheck) AND ( LP.Reducing_Agent_Setpoint.Man ) THEN
(*	 ercs.oReducingAgentFB.rAOValue := aiReducingAgentSetpoint.rAIValueReal -2.0; *)
	 LP.Reducing_Agent_Feedback.AV := LP.Reducing_Agent_Setpoint.AV  -2.0;
ELSE
	IF (stControlParam.Bits.DosingSafetyCheck) OR (bDosingSafetyCheck)  THEN
(*		 ercs.oReducingAgentFB.rAOValue := aiReducingAgentSetpoint.rAIValue -0.5; *)
		LP.Reducing_Agent_Feedback.AV := LP.Reducing_Agent_Setpoint.AV -0.5;
	ELSE
(*		 ercs.oReducingAgentFB.rAOValue := rDosingFMCalibrated; *)
		LP.Reducing_Agent_Feedback.AV := LP.Dosing_Urea_Flowmeter.PV;
	END_IF;
END_IF;

	 LP.Regeneration_Active.AV := ercs.oRegenerationActive;

     LP.Ext_Valve_Sys_Ready.AV:=   iStatusActive.Bits.ExtVVReady ;

    LP.Local_Stop_AMS.AV := (NOT( bDosingUnitShutDown)) AND (NOT( al_LP_SystemAlarm.Bits.Emergency_Stop));
(*    // modified at 2018.04.03. for DNV-GL   *)
(* // NOT( DI_1.Bits.EmergencyStop);   //// modified at 2018.01.12. for safety rule , N.O --> N.C  *)
    LP.SCR_Auto_Mode_AMS.AV:= DI_3.Bits.SCRControlAuto;
    LP.Dosing_System_Ready.AV:= iStatusActive.Bits.DosingSystemReady;

(* /////////////////////////////////////////////////////////////// valve fail test VAL -> PL 20190513 *)
  ASV.iValveOpen :=LP.ASV_Open.PV;
  ASV.iValveClose :=LP.ASV_Close.PV;
  SAVV_Update_ASV(inV:= ASV,outV:= LP.ASV_Open_Cmd);
(*   ASV_out(inV:= ASV,outV=> ASV); *)
  BTV.iValveOpen :=LP.BTV_Open.PV;
  BTV.iValveClose :=LP.BTV_Close.PV;
  SAVV_Update_BTV(inV:= BTV,outV:= LP.BTV_Open_Cmd);

  EGB_SV.iValveOpen :=LP.EGB_SV_Open.PV;
  EGB_SV.iValveClose :=LP.EGB_SV_Close.PV;
  SAVV_Update_EGB_SV(inV:= EGB_SV,outV:= LP.EGB_SV_Open_Cmd);
  
  RBV.iValveOpen :=LP.RBV_Open.PV;
  RBV.iValveClose :=LP.RBV_Close.PV;
  SAVV_Update_RBV(inV:= RBV,outV:= LP.RBV_Open_Cmd);
(*
  (*  Safety code for PDT 4 RBV *)
IF ( LP.RBV_PDT.PV> LP.RBV_PDT.VHH) THEN
(*	IF ( RBV.iValveClose) THEN *)
		LP.RBV_Open_Cmd.AV :=0; (*0 open*)
(*	END_IF *)
END_IF
*)
  RSV.iValveOpen :=LP.RSV_Open.PV;
  RSV.iValveClose :=LP.RSV_Close.PV;
  SAVV_Update_RSV(inV:= RSV,outV:= LP.RSV_Open_Cmd);

	(*	IF ( LP.Dosing_Control_VV.AV >5.0) AND ( bUreaInjection) THEN
			 iStatusActive.Bits.DosingRunningActive:=1;
		ELSE
			 iStatusActive.Bits.DosingRunningActive:=0;
		END_IF*)
(*	 LP.Dosing_Running_AMS.AV := iStatusActive.Bits.DosingRunningActive;*)
		LP.Dosing_Running_AMS.AV :=	iStatusActive.Bits.UreaInjectionActive;

	IF ( HmiCmdOperation.Bits.BurnerManual) THEN
		IF ( HmiCmdOperation.Bits.BurnerAOUpdate) THEN
			 burner.oOutValue:= hmiAOCmd.Burner_Setpoint/10.0;
			 HmiCmdOperation.Bits.BurnerAOUpdate:=0;
END_IF
		

		IF ( HmiCmdOperation.Bits.BurnerDOUpdate) THEN
			 LP_BURNER.Burner_Allowed.AV:= HmiCmdOperation.Bits.BurnerAllowwed;
			 BurnerFORunStop:= LP_BURNER.Burner_FO_Enable.AV:= HmiCmdOperation.Bits.BurnerFOEnable;

			 HmiCmdOperation.Bits.BurnerDOUpdate:=0;
		END_IF;
	END_IF

	IF ( HmiCmdOperation.Bits.BlowerManual)  THEN

		IF ( HmiCmdOperation.Bits.BlowerAOUpdate) THEN
			 blower.oOutValue:= hmiAOCmd.Blower_Setpoint/10.0;
			 HmiCmdOperation.Bits.BlowerAOUpdate:=0;
		END_IF;
		IF ( HmiCmdOperation.Bits.BlowerDOUpdate) THEN
			 LP_BURNER.Blower_Allowed.AV:= HmiCmdOperation.Bits.BlowerAllowed;
			 LP_BURNER.Blower_Reset.AV:= HmiCmdOperation.Bits.BlowerReset;
			 HmiCmdOperation.Bits.BlowerDOUpdate:=0;
		END_IF;
	END_IF
	
(*	AO_Convert(rInput:= burner.oOutValue);     *)
(*	AO_Convert(rInput:= blower.oOutValue);    *)

	 DO_0.Bits.SCR_CommonAlarm2ECR :=LP.SCR_Common_Alarm_AMS.PV;
(*	IF (( ercs.iEngageSCR=0) AND ( ams.iMERunning=0) AND ( burner.iReady) AND ( blower.iReady) AND ( iStatusActive.Bits.ExtVVReady)) THEN
		 DO_2.Bits.StandbyHeatReady :=1;
	ELSE
		 DO_2.Bits.StandbyHeatReady :=0;
	END_IF
*)	
	IF (  LP_BURNER.Burner_Allowed.VAL=1   ) THEN
(*  //safety code 20191106 mjkim check plz *)
		 BurnerFORunStop :=1;
(*		 // BURNER F.O Run *)
	END_IF; 
	
	 LP_BURNER.Burner_FO_Enable.AV := BurnerFORunStop;
(*	// Burner F.O enable signal to Burner   *)
(*  //	 DO_2.Bits.BurnerFOStop :=NOT( DO_2.Bits.BurnerFORunStop); *)

	
END_PROGRAM