PROGRAM ReloadSetting
(* $Id: HMIDownload.st 2018-01-09 06:56:52Z hhi\yb.Kim $

Description: HMI setting download and update *)
VAR

 UpdateSetup:BOOL:=FALSE;
 sdtDosing:SDT2;
 sdtDosingNow:SDT2;
 Time_TO_SDT:TIME_TO_SDT_S;
 
END_VAR

	 stControlParam.Bits.WithEGB 				:=LP_SET.stControlParam[1].VAL;
	 stControlParam.Bits.WINGDMANEngineMakerSelect		:=LP_SET.stControlParam[2].VAL;
	 stControlParam.Bits.UreaTankNo2			:=LP_SET.stControlParam[3].VAL;
	 stControlParam.Bits.MGOPumpNo2				:=LP_SET.stControlParam[4].VAL;
	 stControlParam.Bits.MGOPumpStartSigPulse 	:=LP_SET.stControlParam[5].VAL;
	 stControlParam.Bits.RTVisOnTheLine  		:=LP_SET.stControlParam[6].VAL;
	 stControlParam.Bits.DosingSafetyCheck		:=LP_SET.stControlParam[7].VAL;
	 stControlParam.Bits.WithNOxSensor			:=LP_SET.stControlParam[8].VAL;
	stControlParam.Bits.ABSSelect	:=LP_SET.stControlParam[9].VAL;
	 stControlParam.Bits.BurnerFOEnable			:=LP_SET.stControlParam[10].VAL;
	 stControlParam.Bits.HiLS_Operation			:=LP_SET.stControlParam[11].VAL;
	 stControlParam.Bits.VentingManual 			:=LP_SET.stControlParam[12].VAL;
	 stControlParam.Bits.ChamberShutdownDelayOff:=LP_SET.stControlParam[13].VAL;
	 stControlParam.Bits.SiLS_Operation			:=LP_SET.stControlParam[14].VAL;
 	stControlParam.Bits.SealingBlowerEnable		:=LP_SET.stControlParam[15].VAL;
	 stControlParam.Bits.EngineTypeWINGD		:=LP_SET.stControlParam[16].VAL;


	 stSystemParam.Bits.MeScrEnable 				:=LP_SET.stSystemParam[1].VAL;
	 stSystemParam.Bits.MeScrType					:=LP_SET.stSystemParam[2].VAL;
	 stSystemParam.Bits.GeScrEnable					:=LP_SET.stSystemParam[3].VAL;
	 stSystemParam.Bits.EnableSetValueFirstTime  	:=LP_SET.stSystemParam[4].VAL;
	 stSystemParam.Bits.XFD_FAN  					:=LP_SET.stSystemParam[5].VAL;
	 stSystemParam.Bits.GeScrNo1Enable  			:=LP_SET.stSystemParam[6].VAL;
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

	LoadOption_HMI();

	uiDosingLaw :=LP_SET.uiDosingLaw;
	IF (uiDosingLaw>16) THEN
		uiDosingLaw :=LP_SET.uiDosingLaw:=16;
	END_IF;

	IF (uiDosingLaw<1) THEN
		uiDosingLaw :=LP_SET.uiDosingLaw:=6;
	END_IF;
	Set_Law_Flag();

	uiDosingLaw :=LP_SET.uiDosingLaw;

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



	uiMassFlowLaw :=LP_SET.uiMassFlowLaw;

	(*  Safety code for 1 to 16 range*)
	IF (uiMassFlowLaw>16) THEN
		uiMassFlowLaw :=LP_SET.uiMassFlowLaw:=16;
	END_IF;
	IF (uiMassFlowLaw<1) THEN
		uiMassFlowLaw :=LP_SET.uiMassFlowLaw:=6;
	END_IF;

	uiMassFlowLaw :=LP_SET.uiMassFlowLaw;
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

 rhmiCalParameter.BlowerReferenc4Venting :=LP_SET.BlowerSetPointArr[1].VAL;
 rhmiCalParameter.BlowerReferenc4Regeneration :=LP_SET.BlowerSetPointArr[2].VAL;
 rhmiCalParameter.BlowerReferenc4Dosing :=LP_SET.BlowerSetPointArr[3].VAL;
 rhmiCalParameter.BlowerReferenc4StandbyHeat :=LP_SET.BlowerSetPointArr[4].VAL;
 rhmiCalParameter.BlowerReferenc4Sealing :=LP_SET.BlowerSetPointArr[5].VAL;


	stVentParam.MinVentTime4Flushing:=		REAL_TO_UINT(LP_SET.stVentingParamArr[1].VAL);
	  stVentParam.VentTimeDelay1  :=REAL_TO_UINT(LP_SET.stVentingParamArr[2].VAL);
	 stVentParam.BlowerOnTime:=			REAL_TO_UINT(LP_SET.stVentingParamArr[3].VAL);
	 stVentParam.SealingPDTLowMinTime :=REAL_TO_UINT(LP_SET.stVentingParamArr[4].VAL);

	(* stRegenerationParam.RegenerationTimeDelay1 := REAL_TO_UINT(LP_SET.stRegenerationParamArr[1].VAL) ;   *)
	 stRegenerationParam.RegenerationTimeDelay3 :=REAL_TO_UINT(LP_SET.stRegenerationParamArr[1].VAL);
	 stRegenerationParam.RegenerationRunTime :=REAL_TO_UINT(LP_SET.stRegenerationParamArr[2].VAL);
	 stRegenerationParam.RegenerationPeriod :=REAL_TO_UINT(LP_SET.stRegenerationParamArr[3].VAL) ;
   	stRegenerationParam.rChamberInletTempStable:=	LP_SET.stRegenerationParamArr[4].VAL ;
	stRegenerationParam.rChamberInletTempStableLow :=	LP_SET.stRegenerationParamArr[5].VAL;
	stRegenerationParam.ChamberInletTempHighHour :=	REAL_TO_UINT(LP_SET.stRegenerationParamArr[6].VAL) ;
	stRegenerationParam.ChamberOutletTempHighHour := REAL_TO_UINT(LP_SET.stRegenerationParamArr[7].VAL) ;


	 stDosingReadyParam.UDCinletTempSetValue := LP_SET.stDosingReadyParamArr[1].VAL;
	 stDosingReadyParam.UDCoutletTempSetValue := LP_SET.stDosingReadyParamArr[2].VAL;
	 stDosingReadyParam.ChamberTempLowLimit := LP_SET.stDosingReadyParamArr[3].VAL;
(*	 stDosingReadyParam.rUDCinletCoolingStartTemp :=LP_SET.stDosingReadyParamArr[6].VAL;   *)
	 stDosingReadyParam.rDosingReadyPIDsetPOSwEGB :=LP_SET.stDosingReadyParamArr[4].VAL;
	 stDosingReadyParam.rDosingReadyPIDsetPOS :=LP_SET.stDosingReadyParamArr[5].VAL;
	 stDosingReadyParam.rEngineLoadMinLimit :=LP_SET.stDosingReadyParamArr[6].VAL;
	 stDosingReadyParam.rDosingSetpointMinLimit :=LP_SET.stDosingReadyParamArr[7].VAL;


	 stDosingReadyParam.NozzleCoolingTime := REAL_TO_UINT(LP_SET.stFlushingParamArr[1].VAL);
	 stDosingReadyParam.NozzlePurgingTime := REAL_TO_UINT(LP_SET.stFlushingParamArr[2].VAL);
	 stDosingParam.FlushingTimeDelay1 :=REAL_TO_UINT(LP_SET.stFlushingParamArr[3].VAL);
	 stDosingParam.FlushingTimeDelay2 :=REAL_TO_UINT(LP_SET.stFlushingParamArr[4].VAL);


	stStandbyHeatParam.FlowrateStableTimeDelay4Burner :=REAL_TO_WORD(LP_SET.stCommonParamArr[1].VAL);
	stStandbyHeatParam.FlowrateStableDeviation4Burner:=REAL_TO_WORD(LP_SET.stCommonParamArr[2].VAL);
	stStandbyHeatParam.rUDCinletTempMaxDeviation:=LP_SET.stCommonParamArr[3].VAL;
	stStandbyHeatParam.BurnerMaxRunTime4Alarm :=REAL_TO_WORD(LP_SET.stCommonParamArr[4].VAL);
	stStandbyHeatParam.rDiameter1 := LP_SET.stCommonParamArr[5].VAL;
	stStandbyHeatParam.rDiameter2 := LP_SET.stCommonParamArr[6].VAL;
stSootBlowParam.SupplypumpNormalChangeoverHour:=REAL_TO_WORD(LP_SET.stCommonParamArr[7].VAL);
	stSootBlowParam.SupplypumpNormalChangeoverMin:=REAL_TO_WORD(LP_SET.stCommonParamArr[8].VAL);

	 stSootBlowParam.SootBlowingSolVVCount :=REAL_TO_WORD(LP_SET.stSootBlowParamArr[1].VAL) ;  (*  soot blower solenoid vv count*)
     stSootBlowParam.NormalSootBlowFrequency :=REAL_TO_WORD(LP_SET.stSootBlowParamArr[2].VAL)   ;  (*  normal soot blower cycle time *)
     stSootBlowParam.AbnormalSootBlowFrequency := REAL_TO_WORD(LP_SET.stSootBlowParamArr[3].VAL)  ;  (*  abnormal soot blower cycle time *)
	 stSootBlowParam.SootBlowingVVOnTime :=REAL_TO_WORD( stSootBlowParam.rSootBlowingVVOnTime);(*  soot blower on time *)
	 stSootBlowParam.SootBlowingTimeDelay4 :=REAL_TO_WORD(LP_SET.stSootBlowParamArr[5].VAL) ;  (*  soot blower off time *)
  	(*  normal soot blower cycle time *)
(*	stSootBlowParam.SootBlowingTimeDelay2 :=(( stSootBlowParam.NormalSootBlowFrequency*60.0)); *)
	(*  abnormal soot blower cycle time *)
(*	stSootBlowParam.SootBlowingTimeDelay3 :=(( stSootBlowParam.AbnormalSootBlowFrequency*60.0)); *)
	stSootBlowParam.SootBlowingTimeDelay2 :=REAL_TO_WORD(( stSootBlowParam.NormalSootBlowFrequency*60.0- stSootBlowParam.rSootBlowingVVOnTime* stSootBlowParam.SootBlowingSolVVCount)/ stSootBlowParam.SootBlowingSolVVCount); (* sec, (7200 - VVVount*3)/VVVount  SCALE 10  *)
    stSootBlowParam.SootBlowingTimeDelay3 :=REAL_TO_WORD(( stSootBlowParam.AbnormalSootBlowFrequency*60.0- stSootBlowParam.rSootBlowingVVOnTime* stSootBlowParam.SootBlowingSolVVCount)/ stSootBlowParam.SootBlowingSolVVCount); (* sec, (7200 - VVVount*3)/VVVount  SCALE 10  *)

	Set_Sol_VV();

	stIoRangeParam.Dosing_Urea_Flowmeter_HV:=LP.Dosing_Urea_Flowmeter.HV;
	stIoRangeParam.Reducing_Agent_Feedback_HV :=LP.Reducing_Agent_Feedback.HV;
	stIoRangeParam.Reducing_Agent_Setpoint_HV :=LP.Reducing_Agent_Setpoint.HV;
END_PROGRAM