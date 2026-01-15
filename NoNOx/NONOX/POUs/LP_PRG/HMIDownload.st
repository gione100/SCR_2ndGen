PROGRAM HMIDownload
(* $Id: HMIDownload.st 2018-01-09 06:56:52Z hhi\yb.Kim $
Description: HMI setting download and update 
*)
VAR
	UpdateSetup:BOOL:=FALSE;
	sdtDosing:SDT2;
	sdtDosingNow:SDT2;
	Time_TO_SDT:Time_TO_SDT_S;
	ControlCnt: INT;
	SystemCnt: INT;
	uiMassFlowLawLP: BOOL;
	iBuzzerbuttondelay:INT;
	Time_delay:INT:=0;
END_VAR
VAR_INPUT
	ME: BOOL;
END_VAR

  IF (LP_SET.UpdateFlag.bSystemParam) THEN (*LP, HP, GE SCR system parameter*)
	IF SystemCnt < 10 THEN
		SystemCnt := SystemCnt + 1;
	ELSE
		stSystemParam.Bits.MeScrEnable 					:=LP_SET.stSystemParam[1].VAL;
		stSystemParam.Bits.MeScrType					:=LP_SET.stSystemParam[2].VAL;
		stSystemParam.Bits.GeScrEnable					:=LP_SET.stSystemParam[3].VAL;
		stSystemParam.Bits.EnableSetValueFirstTime		:=LP_SET.stSystemParam[4].VAL;
		stSystemParam.Bits.XFD_FAN  					:=LP_SET.stSystemParam[5].VAL;
		stSystemParam.Bits.GeScrNo1Enable  				:=LP_SET.stSystemParam[6].VAL;
		stSystemParam.Bits.GeScrNo2Enable				:=LP_SET.stSystemParam[7].VAL;
		stSystemParam.Bits.GeScrNo3Enable				:=LP_SET.stSystemParam[8].VAL;
		stSystemParam.Bits.GeScrNo4Enable				:=LP_SET.stSystemParam[9].VAL;
		stSystemParam.Bits.GeScrNo5Enable				:=LP_SET.stSystemParam[10].VAL;
		stSystemParam.Bits.GeScrNo6Enable				:=LP_SET.stSystemParam[11].VAL;
		stSystemParam.Bits.FactoryTestMode				:=LP_SET.stSystemParam[12].VAL;
		stSystemParam.Bits.CommissioningMode			:=LP_SET.stSystemParam[13].VAL;
		stSystemParam.Bits.spare2				:=LP_SET.stSystemParam[14].VAL;
		stSystemParam.Bits.WithBurnerControl			:=LP_SET.stSystemParam[15].VAL;
		stSystemParam.Bits.BurnerType					:=LP_SET.stSystemParam[16].VAL;
		LP_SET.UpdateFlag.bSystemParam :=0;
		UpdateSetup:=1;
		SystemCnt := 0;
	END_IF
 END_IF;

 	IF (LP_SET.UpdateFlag.bControlParam) THEN
		IF ControlCnt < 10 THEN
			ControlCnt := ControlCnt + 1;
		ELSE
			stControlParam.Bits.WithEGB 				:=LP_SET.stControlParam[1].VAL;
			stControlParam.Bits.WINGDMANEngineMakerSelect			:=LP_SET.stControlParam[2].VAL;
			stControlParam.Bits.UreaTankNo2				:=LP_SET.stControlParam[3].VAL;
			stControlParam.Bits.MGOPumpNo2				:=LP_SET.stControlParam[4].VAL;
			stControlParam.Bits.MGOPumpStartSigPulse 	:=LP_SET.stControlParam[5].VAL;
			stControlParam.Bits.RTVisOnTheLine  		:=LP_SET.stControlParam[6].VAL;
			stControlParam.Bits.DosingSafetyCheck		:=LP_SET.stControlParam[7].VAL;
			stControlParam.Bits.WithNOxSensor			:=LP_SET.stControlParam[8].VAL;
			stControlParam.Bits.ABSSelect				:=LP_SET.stControlParam[9].VAL;
			stControlParam.Bits.BurnerFOEnable			:=LP_SET.stControlParam[10].VAL;
			stControlParam.Bits.HiLS_Operation			:=LP_SET.stControlParam[11].VAL;
			stControlParam.Bits.VentingManual 			:=LP_SET.stControlParam[12].VAL;
			stControlParam.Bits.ChamberShutdownDelayOff	:=LP_SET.stControlParam[13].VAL;
			stControlParam.Bits.SiLS_Operation			:=LP_SET.stControlParam[14].VAL;
			stControlParam.Bits.SealingBlowerEnable		:=LP_SET.stControlParam[15].VAL;
			stControlParam.Bits.EngineTypeWINGD			:=LP_SET.stControlParam[16].VAL;
			LP_SET.UpdateFlag.bControlParam :=0;
			UpdateSetup:=1;
			ControlCnt := 0;
	END_IF
 END_IF;

 	IF (LP_SET.UpdateFlag.bHMIParam) THEN
		IF ControlCnt < 10 THEN
			ControlCnt := ControlCnt + 1;
		ELSE
			stHMIParam.Bits.option01 			:=LP_SET.stHMIParam[1].VAL;
			stHMIParam.Bits.option02			:=LP_SET.stHMIParam[2].VAL;
			stHMIParam.Bits.option03			:=LP_SET.stHMIParam[3].VAL;
			stHMIParam.Bits.option04			:=LP_SET.stHMIParam[4].VAL;
			stHMIParam.Bits.option05 			:=LP_SET.stHMIParam[5].VAL;
			stHMIParam.Bits.option06  			:=LP_SET.stHMIParam[6].VAL;
			stHMIParam.Bits.option07			:=LP_SET.stHMIParam[7].VAL;
			stHMIParam.Bits.option08			:=LP_SET.stHMIParam[8].VAL;
			stHMIParam.Bits.option09			:=LP_SET.stHMIParam[9].VAL;
			stHMIParam.Bits.option10			:=LP_SET.stHMIParam[10].VAL;
			stHMIParam.Bits.option11			:=LP_SET.stHMIParam[11].VAL;
			stHMIParam.Bits.option12 			:=LP_SET.stHMIParam[12].VAL;
			stHMIParam.Bits.option13			:=LP_SET.stHMIParam[13].VAL;
			stHMIParam.Bits.option14			:=LP_SET.stHMIParam[14].VAL;
			stHMIParam.Bits.option15			:=LP_SET.stHMIParam[15].VAL;
			stHMIParam.Bits.option16			:=LP_SET.stHMIParam[16].VAL;

			LP_SET.UpdateFlag.bHMIParam :=0;
			UpdateSetup:=1;
			ControlCnt := 0;
	END_IF
 END_IF;


IF (uiDosingLaw <> LP_SET.uiDosingLaw) THEN
	uiDosingLaw :=LP_SET.uiDosingLaw;
	IF (uiDosingLaw>16) THEN
		uiDosingLaw :=LP_SET.uiDosingLaw:=16;
	END_IF;

	IF (uiDosingLaw<1) THEN
		uiDosingLaw:= LP_SET.uiDosingLaw:=6;
	END_IF;
	Set_Law_Flag();
END_IF;


 IF( LP_SET.UpdateFlag.bDosingFlowrate=1) THEN
	uiDosingLaw :=LP_SET.uiDosingLaw;
	Set_Law_Flag();

	stC4Dosing[1]:=LP_SET.stC4Dosing[1].VAL;
	stC4Dosing[2]:=LP_SET.stC4Dosing[2].VAL;
	stC4Dosing[3]:=LP_SET.stC4Dosing[3].VAL;
	stC4Dosing[4]:=LP_SET.stC4Dosing[4].VAL;
	stC4Dosing[5]:=LP_SET.stC4Dosing[5].VAL;
	stC4Dosing[6]:=LP_SET.stC4Dosing[6].VAL;
	stC4Dosing[7]:=LP_SET.stC4Dosing[7].VAL;
	stC4Dosing[8]:=LP_SET.stC4Dosing[8].VAL;
	stC4Dosing[9]:=LP_SET.stC4Dosing[9].VAL;
	stC4Dosing[10]:=LP_SET.stC4Dosing[10].VAL;
	stC4Dosing[11]:=LP_SET.stC4Dosing[11].VAL;
	stC4Dosing[12]:=LP_SET.stC4Dosing[12].VAL;
	stC4Dosing[13]:=LP_SET.stC4Dosing[13].VAL;
	stC4Dosing[14]:=LP_SET.stC4Dosing[14].VAL;
	stC4Dosing[15]:=LP_SET.stC4Dosing[15].VAL;
	stC4Dosing[16]:=LP_SET.stC4Dosing[16].VAL;

	stB4Dosing[1]:=LP_SET.stB4Dosing[1].VAL;
	stB4Dosing[2]:=LP_SET.stB4Dosing[2].VAL;
	stB4Dosing[3]:=LP_SET.stB4Dosing[3].VAL;
	stB4Dosing[4]:=LP_SET.stB4Dosing[4].VAL;
	stB4Dosing[5]:=LP_SET.stB4Dosing[5].VAL;
	stB4Dosing[6]:=LP_SET.stB4Dosing[6].VAL;
	stB4Dosing[7]:=LP_SET.stB4Dosing[7].VAL;
	stB4Dosing[8]:=LP_SET.stB4Dosing[8].VAL;
	stB4Dosing[9]:=LP_SET.stB4Dosing[9].VAL;
	stB4Dosing[10]:=LP_SET.stB4Dosing[10].VAL;
	stB4Dosing[11]:=LP_SET.stB4Dosing[11].VAL;
	stB4Dosing[12]:=LP_SET.stB4Dosing[12].VAL;
	stB4Dosing[13]:=LP_SET.stB4Dosing[13].VAL;
	stB4Dosing[14]:=LP_SET.stB4Dosing[14].VAL;
	stB4Dosing[15]:=LP_SET.stB4Dosing[15].VAL;
	stB4Dosing[16]:=LP_SET.stB4Dosing[16].VAL;
	
	stA4Dosing[1]:=LP_SET.stA4Dosing[1].VAL;
	stA4Dosing[2]:=LP_SET.stA4Dosing[2].VAL;
	stA4Dosing[3]:=LP_SET.stA4Dosing[3].VAL;
	stA4Dosing[4]:=LP_SET.stA4Dosing[4].VAL;
	stA4Dosing[5]:=LP_SET.stA4Dosing[5].VAL;
	stA4Dosing[6]:=LP_SET.stA4Dosing[6].VAL;
	stA4Dosing[7]:=LP_SET.stA4Dosing[7].VAL;
	stA4Dosing[8]:=LP_SET.stA4Dosing[8].VAL;
	stA4Dosing[9]:=LP_SET.stA4Dosing[9].VAL;
	stA4Dosing[10]:=LP_SET.stA4Dosing[10].VAL;
	stA4Dosing[11]:=LP_SET.stA4Dosing[11].VAL;
	stA4Dosing[12]:=LP_SET.stA4Dosing[12].VAL;
	stA4Dosing[13]:=LP_SET.stA4Dosing[13].VAL;
	stA4Dosing[14]:=LP_SET.stA4Dosing[14].VAL;
	stA4Dosing[15]:=LP_SET.stA4Dosing[15].VAL;
	stA4Dosing[16]:=LP_SET.stA4Dosing[16].VAL;

	LP_SET.UpdateFlag.bDosingFlowrate :=0;
	UpdateSetup:=1;
 END_IF;
 
 IF (uiMassFlowLaw<> LP_SET.uiMassFlowLaw) THEN
	uiMassFlowLaw:= LP_SET.uiMassFlowLaw;

	(*  Safety code for 1 to 16 range*)
	IF (uiMassFlowLaw>16) THEN
		uiMassFlowLaw:= LP_SET.uiMassFlowLaw:=16;
	END_IF;
	IF (uiMassFlowLaw<1) THEN
		uiMassFlowLaw:= LP_SET.uiMassFlowLaw:=6;
	END_IF;
	
	Set_Law_Flag();
END_IF;
 

 IF (LP_SET.UpdateFlag.bMassFlowrate) THEN
	uiMassFlowLaw :=LP_SET.uiDosingLaw;

	Set_Law_Flag();

	stC4MassFlowrate[1]:=LP_SET.stC4MassFlowrateArr[1].VAL;
	stC4MassFlowrate[2]:=LP_SET.stC4MassFlowrateArr[2].VAL;
	stC4MassFlowrate[3]:=LP_SET.stC4MassFlowrateArr[3].VAL;
	stC4MassFlowrate[4]:=LP_SET.stC4MassFlowrateArr[4].VAL;
	stC4MassFlowrate[5]:=LP_SET.stC4MassFlowrateArr[5].VAL;
	stC4MassFlowrate[6]:=LP_SET.stC4MassFlowrateArr[6].VAL;
	stC4MassFlowrate[7]:=LP_SET.stC4MassFlowrateArr[7].VAL;
	stC4MassFlowrate[8]:=LP_SET.stC4MassFlowrateArr[8].VAL;
	stC4MassFlowrate[9]:=LP_SET.stC4MassFlowrateArr[9].VAL;
	stC4MassFlowrate[10]:=LP_SET.stC4MassFlowrateArr[10].VAL;
	stC4MassFlowrate[11]:=LP_SET.stC4MassFlowrateArr[11].VAL;
	stC4MassFlowrate[12]:=LP_SET.stC4MassFlowrateArr[12].VAL;
	stC4MassFlowrate[13]:=LP_SET.stC4MassFlowrateArr[13].VAL;
	stC4MassFlowrate[14]:=LP_SET.stC4MassFlowrateArr[14].VAL;
	stC4MassFlowrate[15]:=LP_SET.stC4MassFlowrateArr[15].VAL;
	stC4MassFlowrate[16]:=LP_SET.stC4MassFlowrateArr[16].VAL;

	stB4MassFlowrate[1]:=LP_SET.stB4MassFlowrateArr[1].VAL;
	stB4MassFlowrate[2]:=LP_SET.stB4MassFlowrateArr[2].VAL;
	stB4MassFlowrate[3]:=LP_SET.stB4MassFlowrateArr[3].VAL;
	stB4MassFlowrate[4]:=LP_SET.stB4MassFlowrateArr[4].VAL;
	stB4MassFlowrate[5]:=LP_SET.stB4MassFlowrateArr[5].VAL;
	stB4MassFlowrate[6]:=LP_SET.stB4MassFlowrateArr[6].VAL;
	stB4MassFlowrate[7]:=LP_SET.stB4MassFlowrateArr[7].VAL;
	stB4MassFlowrate[8]:=LP_SET.stB4MassFlowrateArr[8].VAL;
	stB4MassFlowrate[9]:=LP_SET.stB4MassFlowrateArr[9].VAL;
	stB4MassFlowrate[10]:=LP_SET.stB4MassFlowrateArr[10].VAL;
	stB4MassFlowrate[11]:=LP_SET.stB4MassFlowrateArr[11].VAL;
	stB4MassFlowrate[12]:=LP_SET.stB4MassFlowrateArr[12].VAL;
	stB4MassFlowrate[13]:=LP_SET.stB4MassFlowrateArr[13].VAL;
	stB4MassFlowrate[14]:=LP_SET.stB4MassFlowrateArr[14].VAL;
	stB4MassFlowrate[15]:=LP_SET.stB4MassFlowrateArr[15].VAL;
	stB4MassFlowrate[16]:=LP_SET.stB4MassFlowrateArr[16].VAL;
	

	 flowrateParam.Flowrate4Regeneration :=LP_SET.flowrateParamArr[1].VAL;
	 flowrateParam.Flowrate4StandbyHeat :=LP_SET.flowrateParamArr[2].VAL;
	 flowrateParam.MinFlowrate4BurnerStart :=LP_SET.flowrateParamArr[3].VAL;

	 LP_SET.UpdateFlag.bMassFlowrate :=0;
	 UpdateSetup:=1;
 END_IF;

IF ( LP_SET.UpdateFlag.bEGB_BV_PID_Gain) THEN

	 EGB_BV_PID_Gain.Kp :=				LP_SET.EGB_BV_PID_GainArr[1].VAL;(*  Kp Gain *)
	 EGB_BV_PID_Gain.Ki :=  			LP_SET.EGB_BV_PID_GainArr[2].VAL;(*  Ki Gain *)
	 EGB_BV_PID_Gain.Kd := 				LP_SET.EGB_BV_PID_GainArr[3].VAL;(*  Kd Gain *)
	 EGB_BV_PID_Gain.Settling_Error :=  LP_SET.EGB_BV_PID_GainArr[4].VAL;(*  Settling error *)
	 EGB_BV_PID_Gain.MaxUpdate := 		LP_SET.EGB_BV_PID_GainArr[5].VAL;(*  Max update rate *)
	 EGB_BV_PID_Gain.MinUpdate := 		LP_SET.EGB_BV_PID_GainArr[6].VAL;(*  Min update rate *)
	 EGB_BV_PID_Gain.MaxOutput := 		LP_SET.EGB_BV_PID_GainArr[7].VAL;(*  Max Output *)
	 EGB_BV_PID_Gain.MinOutput := 		LP_SET.EGB_BV_PID_GainArr[8].VAL;(*  Min Output  *)
	 EGB_BV_PID_Gain.Error_Window_Max := LP_SET.EGB_BV_PID_GainArr[9].VAL;(*  Error Window Max *)
	 EGB_BV_PID_Gain.Error_Window_Min := LP_SET.EGB_BV_PID_GainArr[10].VAL;(*  Error Window min *)

	 LP_SET.UpdateFlag.bEGB_BV_PID_Gain :=0;
	 UpdateSetup:=1;
END_IF



IF ( LP_SET.UpdateFlag.bDosing_PID_Gain) THEN

	 Dosing_PID_Gain.Kp :=				LP_SET.Dosing_PID_GainArr[1].VAL;(*  Kp Gain *)
	 Dosing_PID_Gain.Ki :=  			LP_SET.Dosing_PID_GainArr[2].VAL;(*  Ki Gain *)
	 Dosing_PID_Gain.Kd := 				LP_SET.Dosing_PID_GainArr[3].VAL;(*  Kd Gain *)
	 Dosing_PID_Gain.Settling_Error :=  LP_SET.Dosing_PID_GainArr[4].VAL;(*  Settling error *)
	 Dosing_PID_Gain.MaxUpdate := 		LP_SET.Dosing_PID_GainArr[5].VAL;(*  Max update rate *)
	 Dosing_PID_Gain.MinUpdate := 		LP_SET.Dosing_PID_GainArr[6].VAL;(*  Min update rate *)
	 Dosing_PID_Gain.MaxOutput := 		LP_SET.Dosing_PID_GainArr[7].VAL;(*  Max Output *)
	 Dosing_PID_Gain.MinOutput := 		LP_SET.Dosing_PID_GainArr[8].VAL;(*  Min Output  *)
	 Dosing_PID_Gain.Error_Window_Max := LP_SET.Dosing_PID_GainArr[9].VAL;(*  Error Window Max *)
	 Dosing_PID_Gain.Error_Window_Min := LP_SET.Dosing_PID_GainArr[10].VAL;(*  Error Window min *)
	 
	 LP_SET.UpdateFlag.bDosing_PID_Gain :=0;
	 UpdateSetup:=1;
END_IF


IF ( LP_SET.UpdateFlag.bBSV_PID_Gain) THEN

	 BSV_PID_Gain.Kp :=				LP_SET.BSV_PID_GainArr[1].VAL;(*  Kp Gain *)
	 BSV_PID_Gain.Ki :=  			LP_SET.BSV_PID_GainArr[2].VAL;(*  Ki Gain *)
	 BSV_PID_Gain.Kd := 				LP_SET.BSV_PID_GainArr[3].VAL;(*  Kd Gain *)
	 BSV_PID_Gain.Settling_Error :=  LP_SET.BSV_PID_GainArr[4].VAL;(*  Settling error *)
	 BSV_PID_Gain.MaxUpdate := 		LP_SET.BSV_PID_GainArr[5].VAL;(*  Max update rate *)
	 BSV_PID_Gain.MinUpdate := 		LP_SET.BSV_PID_GainArr[6].VAL;(*  Min update rate *)
	 BSV_PID_Gain.MaxOutput := 		LP_SET.BSV_PID_GainArr[7].VAL;(*  Max Output *)
	 BSV_PID_Gain.MinOutput := 		LP_SET.BSV_PID_GainArr[8].VAL;(*  Min Output  *)
	 BSV_PID_Gain.Error_Window_Max := LP_SET.BSV_PID_GainArr[9].VAL;(*  Error Window Max *)
	 BSV_PID_Gain.Error_Window_Min := LP_SET.BSV_PID_GainArr[10].VAL;(*  Error Window min *)
	 
	 LP_SET.UpdateFlag.bBSV_PID_Gain :=0;
	 UpdateSetup:=1;
END_IF

IF ( LP_SET.UpdateFlag.bBlower_PDT_PID_Gain) THEN

	 Blower_PDT_PID_Gain.Kp :=				LP_SET.Blower_PDT_PID_GainArr[1].VAL;(*  Kp Gain *)
	 Blower_PDT_PID_Gain.Ki :=  			LP_SET.Blower_PDT_PID_GainArr[2].VAL;(*  Ki Gain *)
	 Blower_PDT_PID_Gain.Kd := 				LP_SET.Blower_PDT_PID_GainArr[3].VAL;(*  Kd Gain *)
	 Blower_PDT_PID_Gain.Settling_Error :=  LP_SET.Blower_PDT_PID_GainArr[4].VAL;(*  Settling error *)
	 Blower_PDT_PID_Gain.MaxUpdate := 		LP_SET.Blower_PDT_PID_GainArr[5].VAL;(*  Max update rate *)
	 Blower_PDT_PID_Gain.MinUpdate := 		LP_SET.Blower_PDT_PID_GainArr[6].VAL;(*  Min update rate *)
	 Blower_PDT_PID_Gain.MaxOutput := 		LP_SET.Blower_PDT_PID_GainArr[7].VAL;(*  Max Output *)
	 Blower_PDT_PID_Gain.MinOutput := 		LP_SET.Blower_PDT_PID_GainArr[8].VAL;(*  Min Output  *)
	 Blower_PDT_PID_Gain.Error_Window_Max := LP_SET.Blower_PDT_PID_GainArr[9].VAL;(*  Error Window Max *)
	 Blower_PDT_PID_Gain.Error_Window_Min := LP_SET.Blower_PDT_PID_GainArr[10].VAL;(*  Error Window min *)
	 
	 LP_SET.UpdateFlag.bBlower_PDT_PID_Gain :=0;
	 UpdateSetup:=1;
END_IF

IF ( LP_SET.UpdateFlag.bBlower_Flow_PID_Gain) THEN

	 Blower_Flow_PID_Gain.Kp :=				LP_SET.Blower_Flow_PID_GainArr[1].VAL;(*  Kp Gain *)
	 Blower_Flow_PID_Gain.Ki :=  			LP_SET.Blower_Flow_PID_GainArr[2].VAL;(*  Ki Gain *)
	 Blower_Flow_PID_Gain.Kd := 				LP_SET.Blower_Flow_PID_GainArr[3].VAL;(*  Kd Gain *)
	 Blower_Flow_PID_Gain.Settling_Error :=  LP_SET.Blower_Flow_PID_GainArr[4].VAL;(*  Settling error *)
	 Blower_Flow_PID_Gain.MaxUpdate := 		LP_SET.Blower_Flow_PID_GainArr[5].VAL;(*  Max update rate *)
	 Blower_Flow_PID_Gain.MinUpdate := 		LP_SET.Blower_Flow_PID_GainArr[6].VAL;(*  Min update rate *)
	 Blower_Flow_PID_Gain.MaxOutput := 		LP_SET.Blower_Flow_PID_GainArr[7].VAL;(*  Max Output *)
	 Blower_Flow_PID_Gain.MinOutput := 		LP_SET.Blower_Flow_PID_GainArr[8].VAL;(*  Min Output  *)
	 Blower_Flow_PID_Gain.Error_Window_Max := LP_SET.Blower_Flow_PID_GainArr[9].VAL;(*  Error Window Max *)
	 Blower_Flow_PID_Gain.Error_Window_Min := LP_SET.Blower_Flow_PID_GainArr[10].VAL;(*  Error Window min *)
	 
	 LP_SET.UpdateFlag.bBlower_Flow_PID_Gain :=0;
	 UpdateSetup:=1;
END_IF
 
IF (LP_SET.UpdateFlag.bBurnerSetPoint) THEN

	 BurnerSetPoint.BurnerTemp4Dosing :=		LP_SET.BurnerSetPointArr[1].VAL;
	 BurnerSetPoint.BurnerTemp4Regeneration :=	LP_SET.BurnerSetPointArr[2].VAL;
	 BurnerSetPoint.HighSP4Regeneration :=		LP_SET.BurnerSetPointArr[3].VAL;
	 BurnerSetPoint.LowSP4Regeneration :=		LP_SET.BurnerSetPointArr[4].VAL;
	 BurnerSetPoint.ChamberInletTempMax4Regeneration :=LP_SET.BurnerSetPointArr[5].VAL;
	 BurnerSetPoint.ChamberInletTempMin4Regeneration :=LP_SET.BurnerSetPointArr[6].VAL;
	 BurnerSetPoint.BurnerTemp4StandbyHeat :=			LP_SET.BurnerSetPointArr[7].VAL;
	 BurnerSetPoint.HighSP4StandbyHeat :=				LP_SET.BurnerSetPointArr[8].VAL;
	 BurnerSetPoint.LowSP4StandbyHeat :=				LP_SET.BurnerSetPointArr[9].VAL;
	 BurnerSetPoint.ChamberInletTempMax4StandbyHeat :=LP_SET.BurnerSetPointArr[10].VAL;
	 BurnerSetPoint.ChamberInletTempMin4StandbyHeat :=LP_SET.BurnerSetPointArr[11].VAL;
	
	 LP_SET.UpdateFlag.bBurnerSetPoint:=0;
	 UpdateSetup:=1;
END_IF


IF ( LP_SET.UpdateFlag.bBlowerSetPoint) THEN
	 rhmiCalParameter.BlowerReferenc4Venting :=LP_SET.BlowerSetPointArr[1].VAL;
	 rhmiCalParameter.BlowerReferenc4Regeneration :=LP_SET.BlowerSetPointArr[2].VAL;
	 rhmiCalParameter.BlowerReferenc4Dosing :=LP_SET.BlowerSetPointArr[3].VAL;
	 rhmiCalParameter.BlowerReferenc4StandbyHeat :=LP_SET.BlowerSetPointArr[4].VAL; 
	 rhmiCalParameter.BlowerReferenc4Sealing :=LP_SET.BlowerSetPointArr[5].VAL; 

	 LP_SET.UpdateFlag.bBlowerSetPoint:=0;
	 UpdateSetup:=1;
END_IF
 

 
IF ( LP_SET.UpdateFlag.bVentingParam) THEN
	 stVentParam.MinVentTime4Flushing:=		REAL_TO_UINT(LP_SET.stVentingParamArr[1].VAL);
	 stVentParam.VentTimeDelay1  :=REAL_TO_UINT(LP_SET.stVentingParamArr[2].VAL);
	 stVentParam.BlowerOnTime:=			REAL_TO_UINT(LP_SET.stVentingParamArr[3].VAL);
	 stVentParam.SealingPDTLowMinTime :=REAL_TO_UINT(LP_SET.stVentingParamArr[4].VAL);
	 LP_SET.UpdateFlag.bVentingParam:=0;
	 UpdateSetup:=1;
END_IF

IF ( LP_SET.UpdateFlag.bRegenerationParam) THEN
	(* stRegenerationParam.RegenerationTimeDelay1 := REAL_TO_UINT(LP_SET.stRegenerationParamArr[1].VAL) ;   *)
	 stRegenerationParam.RegenerationTimeDelay3 :=REAL_TO_UINT(LP_SET.stRegenerationParamArr[1].VAL);
	 stRegenerationParam.RegenerationRunTime :=REAL_TO_UINT(LP_SET.stRegenerationParamArr[2].VAL);

	 stRegenerationParam.RegenerationPeriod :=REAL_TO_UINT(LP_SET.stRegenerationParamArr[3].VAL) ;

   	stRegenerationParam.rChamberInletTempStable:=	LP_SET.stRegenerationParamArr[4].VAL ;
	stRegenerationParam.rChamberInletTempStableLow :=	LP_SET.stRegenerationParamArr[5].VAL;
	stRegenerationParam.ChamberInletTempHighHour :=	REAL_TO_UINT(LP_SET.stRegenerationParamArr[6].VAL) ;
	stRegenerationParam.ChamberOutletTempHighHour := REAL_TO_UINT(LP_SET.stRegenerationParamArr[7].VAL) ;
  
  
	 LP_SET.UpdateFlag.bRegenerationParam:=0;
	 UpdateSetup:=1;
END_IF


	
IF ( LP_SET.UpdateFlag.bDosingReadyParam) THEN
	 stDosingReadyParam.UDCinletTempSetValue := LP_SET.stDosingReadyParamArr[1].VAL;
	 stDosingReadyParam.UDCoutletTempSetValue := LP_SET.stDosingReadyParamArr[2].VAL;  
	 stDosingReadyParam.ChamberTempLowLimit := LP_SET.stDosingReadyParamArr[3].VAL;
	 
(*	 stDosingReadyParam.rUDCinletCoolingStartTemp :=LP_SET.stDosingReadyParamArr[6].VAL;   *)
	 stDosingReadyParam.rDosingReadyPIDsetPOSwEGB :=LP_SET.stDosingReadyParamArr[4].VAL;  
	 stDosingReadyParam.rDosingReadyPIDsetPOS :=LP_SET.stDosingReadyParamArr[5].VAL;  
	 stDosingReadyParam.rEngineLoadMinLimit :=LP_SET.stDosingReadyParamArr[6].VAL;
	 stDosingReadyParam.rDosingSetpointMinLimit :=LP_SET.stDosingReadyParamArr[7].VAL;


 	 LP_SET.UpdateFlag.bDosingReadyParam:=0;
 	 UpdateSetup:=1;
END_IF

IF ( LP_SET.UpdateFlag.bFlushingParam) THEN
	 
	 stDosingReadyParam.NozzleCoolingTime := REAL_TO_UINT(LP_SET.stFlushingParamArr[1].VAL);
(*	 stDosingReadyParam.NozzlePurgingTime := REAL_TO_UINT(LP_SET.stFlushingParamArr[2].VAL);*)

	 stDosingParam.FlushingTimeDelay1 :=REAL_TO_UINT(LP_SET.stFlushingParamArr[3].VAL);
	 stDosingParam.FlushingTimeDelay2 :=REAL_TO_UINT(LP_SET.stFlushingParamArr[4].VAL);
   
	 LP_SET.UpdateFlag.bFlushingParam:=0;
	 UpdateSetup:=1;
END_IF


IF ( LP_SET.UpdateFlag.bCommonParam) THEN

	stStandbyHeatParam.FlowrateStableTimeDelay4Burner :=REAL_TO_WORD(LP_SET.stCommonParamArr[1].VAL);
	stStandbyHeatParam.FlowrateStableDeviation4Burner:=REAL_TO_WORD(LP_SET.stCommonParamArr[2].VAL);
	stStandbyHeatParam.rUDCinletTempMaxDeviation:=LP_SET.stCommonParamArr[3].VAL;
	stStandbyHeatParam.BurnerMaxRunTime4Alarm :=REAL_TO_WORD(LP_SET.stCommonParamArr[4].VAL);
	stStandbyHeatParam.rDiameter1 := LP_SET.stCommonParamArr[5].VAL;
	stStandbyHeatParam.rDiameter2 := LP_SET.stCommonParamArr[6].VAL;
	stSootBlowParam.SupplypumpNormalChangeoverHour:=REAL_TO_WORD(LP_SET.stCommonParamArr[7].VAL);
	stSootBlowParam.SupplypumpNormalChangeoverMin:=	REAL_TO_WORD(LP_SET.stCommonParamArr[8].VAL);

	 LP_SET.UpdateFlag.bCommonParam:=0;
	 UpdateSetup:=1;
END_IF



IF ( LP_SET.UpdateFlag.bSootBlowParam) THEN
	 stSootBlowParam.SootBlowingSolVVCount :=REAL_TO_WORD(LP_SET.stSootBlowParamArr[1].VAL) ;  (*  soot blower solenoid vv count*)
	 stSootBlowParam.rSootBlowingVVOnTime :=LP_SET.stSootBlowParamArr[4].VAL ;  				(*  soot blower on time *)
	 stSootBlowParam.SootBlowingVVOnTime :=REAL_TO_WORD( stSootBlowParam.rSootBlowingVVOnTime);
	 stSootBlowParam.SootBlowingTimeDelay4 :=REAL_TO_WORD(LP_SET.stSootBlowParamArr[5].VAL) ;  (*  soot blower off time *)
     stSootBlowParam.NormalSootBlowFrequency :=REAL_TO_WORD(LP_SET.stSootBlowParamArr[2].VAL)   ;  (*  normal soot blower cycle time *)
     stSootBlowParam.AbnormalSootBlowFrequency := REAL_TO_WORD(LP_SET.stSootBlowParamArr[3].VAL)  ;  (*  abnormal soot blower cycle time *)
    stSootBlowParam.SootBlowingTimeDelay2 :=REAL_TO_WORD(( stSootBlowParam.NormalSootBlowFrequency*60.0- stSootBlowParam.rSootBlowingVVOnTime* stSootBlowParam.SootBlowingSolVVCount)/ stSootBlowParam.SootBlowingSolVVCount); (* sec, (7200 - VVVount*3)/VVVount  SCALE 10  *)
    stSootBlowParam.SootBlowingTimeDelay3 :=REAL_TO_WORD(( stSootBlowParam.AbnormalSootBlowFrequency*60.0- stSootBlowParam.rSootBlowingVVOnTime* stSootBlowParam.SootBlowingSolVVCount)/ stSootBlowParam.SootBlowingSolVVCount); (* sec, (7200 - VVVount*3)/VVVount  SCALE 10  *)

	Set_Sol_VV();

	 LP_SET.UpdateFlag.bSootBlowParam:=0;
	 UpdateSetup:=1;
END_IF

IF (LP.Dosing_Urea_Flowmeter.HV <> stIoRangeParam.Dosing_Urea_Flowmeter_HV) THEN
	stIoRangeParam.Dosing_Urea_Flowmeter_HV:=LP.Dosing_Urea_Flowmeter.HV;
END_IF;

IF (LP.Reducing_Agent_Setpoint.HV <>stIoRangeParam.Reducing_Agent_Setpoint_HV) THEN
	stIoRangeParam.Reducing_Agent_Setpoint_HV :=LP.Reducing_Agent_Setpoint.HV;

END_IF;
IF (LP.Reducing_Agent_Feedback.HV <> stIoRangeParam.Reducing_Agent_Feedback_HV) THEN
	stIoRangeParam.Reducing_Agent_Feedback_HV :=LP.Reducing_Agent_Feedback.HV;
END_IF;


 HmiCmdOperation2.Bits.DosingStart :=LP.PROCESS_SCR.bDosingManStart;
HmiCmdOperation2.Bits.UreaInjectManual :=LP.PROCESS_SCR.bDosingAutomode;
 HmiCmdOperation2.Bits.DosingStop :=LP.PROCESS_SCR.bDosingManStop;
IF ( HmiCmdOperation2.Bits.DosingStart) AND ( HmiCmdOperation2.Bits.UreaInjectManual) THEN
	IF ( iFlushingEnable=0) THEN
		IF ( bUreaInjection=0) THEN
			 bUreaInjection:=1;
			 iUreaInjectionState :=0;
			 iUreaInjectionCnt:=0;

			  HmiCmdOperation2.Bits.DosingStop:=LP.PROCESS_SCR.bDosingManStop:=0;
		ELSE
			  HmiCmdOperation2.Bits.DosingStart:=LP.PROCESS_SCR.bDosingManStart:=0;
		END_IF;
	END_IF;
	
END_IF;


IF ( HmiCmdOperation2.Bits.DosingStop) AND ( HmiCmdOperation2.Bits.UreaInjectManual) THEN
	IF ( bUreaInjection) THEN
		IF ( iUreaInjectionState<40) THEN
			 iUreaInjectionState :=40;
			 iUreaInjectionCnt:=0;
		END_IF;
	END_IF;

	 HmiCmdOperation2.Bits.DosingStart:=LP.PROCESS_SCR.bDosingManStart:=0;
END_IF;

(* input  auto =0, remote=0, *)
manMode1.Bits.SootBlow_Manmode  :=LP.PROCESS_SCR.bSootBlowingAutomode;
manmode_cmd_Run.Bits.SootblowingLocalStart :=LP.PROCESS_SCR.bSootBlowingManStart;
manmode_cmd_Stop.Bits.SootblowingLocalStop:=LP.PROCESS_SCR.bSootBlowingManStop;

 LP.PROCESS_SCR.iSootBlowingCurrnetVV := iSootBlowingVVno+1;
 LP.PROCESS_SCR.iSootBlowingWaitTime :=iSootblowerDelayTime;
 LP.PROCESS_SCR.bSootBlowingMERun :=DI_0.Bits.ME_Running;
 LP.PROCESS_SCR.bSootBlowingRTVOpen  :=stDosingManCond.Bits.RTVisOPEN;

manMode1.Bits.StandbyHeat_Remote :=(LP.PROCESS_SCR.bStandbyHeatAutomode);
manmode_cmd_Run.Bits.StandbyHeatLocalStart := LP.PROCESS_SCR.bStandbyHeatManStart;
manmode_cmd_Stop.Bits.StandbyHeatLocalStop := LP.PROCESS_SCR.bStandbyHeatManStop;

 LP.PROCESS_SCR.bStandbyBlowerReady := DI_2.Bits.BlowerReady ;
 LP.PROCESS_SCR.bStandbyBurnerReady := DI_2.Bits.BurnerReady ;
 LP.PROCESS_SCR.bStandbyHeatEngageSCR := DI_0.Bits.EngageSCR;
 LP.PROCESS_SCR.bStandbyHeatEngineStop := DI_0.Bits.ME_Running;
 LP.PROCESS_SCR.bStandbyVVReady := iStatusActive.Bits.ExtVVReady ;
 LP.PROCESS_SCR.bStandbyHeatReady :=LP.Standby_Heat_Ready_AMS.VAL ;


(*		bVentingManStop:BOOL; *)(*  Standby Heat manual stop command*)
LP.PROCESS_SCR.bVentingEngageSCR:= DI_0.Bits.EngageSCR;
LP.PROCESS_SCR.bVentingEngineRun:= DI_0.Bits.ME_Running;
LP.PROCESS_SCR.bVentingBlowerReady:= DI_2.Bits.BlowerReady ;
LP.PROCESS_SCR.bVentingVVReady:= iStatusActive.Bits.ExtVVReady ;
 

manMode1.Bits.Regeneration_Remote :=(LP.PROCESS_SCR.bRegenAutomode);
manmode_cmd_Run.Bits.RegenerationLocalStart := LP.PROCESS_SCR.bRegenManStart;
manmode_cmd_Stop.Bits.RegenerationLocalStop := LP.PROCESS_SCR.bRegenManStop;
 LP.PROCESS_SCR.bRegenBlowerReady := DI_2.Bits.BlowerReady ;
 LP.PROCESS_SCR.bRegenBurnerReady := DI_2.Bits.BurnerReady ;
 LP.PROCESS_SCR.bRegenEngageSCR := DI_0.Bits.EngageSCR;
 LP.PROCESS_SCR.bRegenEngineRun := DI_0.Bits.ME_Running;
 LP.PROCESS_SCR.bRegenLowSulfSupplied := DI_0.Bits.LowSulfurSupplied ;
 LP.PROCESS_SCR.bRegenRequested :=LP.Regeneration_Ready_AMS.VAL ;
LP.PROCESS_SCR.bRegenVVReady :=iStatusActive.Bits.ExtVVReady ;



IF (LP.PROCESS_SCR.bUreaConsumptionClear=1)THEN
	iUreaConsumptionTotal:= 0; (*  Urea Consumption total value*)
	iUreaConsumptionNow:= 0;   (*  Urea Consumption Now value*)
	LP.PROCESS_SCR.bUreaConsumptionClear:=0;
ELSE
	LP.PROCESS_SCR.UreaConsumptionTotal:=iUreaConsumptionTotal; (*  Urea Consumption total value*)
	LP.PROCESS_SCR.UreaConsumptionNow:= (iUreaConsumptionNow);   (*  Urea Consumption Now value*)

END_IF

hmiCmd.Bits.BuzzerClear:=LP.PROCESS_SCR.BuzzerClear ;
IF (LP.PROCESS_SCR.BuzzerClear) THEN
	LP.PROCESS_SCR.BuzzerClear := FALSE;
	LP.PROCESS_SCR.BuzzerOff := TRUE;
END_IF;
(*   0530 gabi  *)

 TIME_TO_SDT(TI:= datPump1RunningTime, OUT=>sdtPump1);
 TIME_TO_SDT(TI:= datPump2RunningTime, OUT=>sdtPump2);

LP.PROCESS_SCR.No1PumpRunningTime:=sdtPump1.HOUR*60 +(INT_TO_REAL(sdtPump1.MINUTE));   (*  No. 1 Supply Pump Running Hour*)
LP.PROCESS_SCR.No2PumpRunningTime:=sdtPump2.HOUR*60 +(INT_TO_REAL(sdtPump2.MINUTE));   (*  No. 2 Supply Pump Running Hour*)

(*mjkim*)
	IF(LP.PROCESS_SCR.bDosingTimeClear=1)THEN
		timRegenerationLast:=T#0ms;
		timSCRRunningTotal:=T#0ms;
		timSCRRunningNow:=T#0ms;
		LP.PROCESS_SCR.TotalDosingTimeHour:=0;   (*  Total Dosing time Hour*)
		LP.PROCESS_SCR.TotalDosingTimeMin:=0;   (*  Total Dosing time Min*)
		LP.PROCESS_SCR.TotalDosingTimeSec:=0;	   (*  Total Dosing time sec*)

		LP.PROCESS_SCR.CurrentDosingTimeHour:=0;    (*  Current Dosing time Hour*)
		LP.PROCESS_SCR.CurrentDosingTimeMin:=0;	  (*  Current Dosing time Min*)
		LP.PROCESS_SCR.CurrentDosingTimeSec:=0;	  (*  Current Dosing time Sec*)
		LP.PROCESS_SCR.bDosingTimeClear:=0;
	ELSE

		TIME_TO_SDT(TI:= timSCRRunningTotal, OUT=>sdtDosing);
		TIME_TO_SDT(TI:= timSCRRunningNow, OUT=>sdtDosingNow);

		LP.PROCESS_SCR.TotalDosingTimeHour:=sdtDosing.HOUR;   (*  Total Dosing time Hour*)
		LP.PROCESS_SCR.TotalDosingTimeMin:=sdtDosing.MINUTE;   (*  Total Dosing time Min*)
		LP.PROCESS_SCR.TotalDosingTimeSec:=sdtDosing.SECOND;	   (*  Total Dosing time sec*)

		LP.PROCESS_SCR.CurrentDosingTimeHour:=sdtDosingNow.HOUR;    (*  Current Dosing time Hour*)
		LP.PROCESS_SCR.CurrentDosingTimeMin:=sdtDosingNow.MINUTE;	  (*  Current Dosing time Min*)
		LP.PROCESS_SCR.CurrentDosingTimeSec:=sdtDosingNow.SECOND;	  (*  Current Dosing time Sec*)
	END_IF

manMode1.Bits.MGOPump_ManMode := LP_BURNER.bMgoPumpAutomode;
manMode1.Bits.MGOManualStartStop := LP_BURNER.bMgoPumpManStart;
manMode1.Bits.MGOManualStop := LP_BURNER.bMgoPumpManStop;
manMode2.Bits.MGOPumpNo := LP_BURNER.bMgoPumpNo ;

gbSupplyPumpNo := LP.PROCESS_SCR.bSupplyPumpNo ;

IF (stControlParam.Bits.VentingManual =0 ) THEN
	IF ( LP.PROCESS_SCR.bVentingManStart) THEN
		 IF ( DI_3.Bits.SCRControlAuto=1) THEN
				 IF ( ams.iMERunning=1) THEN
					IF ( ercs.iEngageSCR=0) THEN
						IF ( iRegenerationEnable=0) THEN
							IF ( blower.iReady) AND ( iStatusActive.Bits.ExtVVReady) THEN
								fVentingEnable:=1;
								LP.PROCESS_SCR.bVentingManStart:=0;
							END_IF;
						END_IF
					END_IF
				END_IF
		 END_IF

	END_IF;
END_IF;

 IF (UpdateSetup) THEN
 (*  File writing, --> system halt!!!!1*)
(*  	IF (flag_Write=0) THEN *)
(*  		flag_Write:=1; *)
(*  	END_IF; *)
(*	Save_Setting(); *)
	UpdateSetup:=0;

 END_IF;
   



END_PROGRAM