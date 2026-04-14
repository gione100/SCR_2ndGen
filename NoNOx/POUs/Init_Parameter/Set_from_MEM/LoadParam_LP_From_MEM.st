PROGRAM LoadParam_LP_From_MEM
(* $Id: FirstLoadParam.pou 2018-02-12 $
$ Only run one time at program start process   $
Description: Initialize system parameters range and description *)
VAR


END_VAR
(*Setting>> Main engine >> calibration >> dosing control*)
	(* Target Dosing control valve setpoint*)

	LP_SET.uiDosingLaw:= 	uiDosingLaw;
	LP_SET.stC4Dosing[1].VAL:=stC4Dosing[1];
	LP_SET.stC4Dosing[2].VAL:=stC4Dosing[2];
	LP_SET.stC4Dosing[3].VAL:=stC4Dosing[3];
	LP_SET.stC4Dosing[4].VAL:=stC4Dosing[4];
	LP_SET.stC4Dosing[5].VAL:=stC4Dosing[5];
	LP_SET.stC4Dosing[6].VAL:=stC4Dosing[6];
	LP_SET.stC4Dosing[7].VAL:=stC4Dosing[7];
	LP_SET.stC4Dosing[8].VAL:=stC4Dosing[8];
	LP_SET.stC4Dosing[9].VAL:=stC4Dosing[9];
	LP_SET.stC4Dosing[10].VAL:=stC4Dosing[10];
	LP_SET.stC4Dosing[11].VAL:=stC4Dosing[11];
	LP_SET.stC4Dosing[12].VAL:=stC4Dosing[12];
	LP_SET.stC4Dosing[13].VAL:=stC4Dosing[13];
	LP_SET.stC4Dosing[14].VAL:=stC4Dosing[14];
	LP_SET.stC4Dosing[15].VAL:=stC4Dosing[15];
	LP_SET.stC4Dosing[16].VAL:=stC4Dosing[16];
	
	
	LP_SET.stB4Dosing[1].VAL:=stB4Dosing[1];
	LP_SET.stB4Dosing[2].VAL:=stB4Dosing[2];
	LP_SET.stB4Dosing[3].VAL:=stB4Dosing[3];
	LP_SET.stB4Dosing[4].VAL:=stB4Dosing[4];
	LP_SET.stB4Dosing[5].VAL:=stB4Dosing[5];
	LP_SET.stB4Dosing[6].VAL:=stB4Dosing[6];
	LP_SET.stB4Dosing[7].VAL:=stB4Dosing[7];
	LP_SET.stB4Dosing[8].VAL:=stB4Dosing[8];
	LP_SET.stB4Dosing[9].VAL:=stB4Dosing[9];
	LP_SET.stB4Dosing[10].VAL:=stB4Dosing[10];
	LP_SET.stB4Dosing[11].VAL:=stB4Dosing[11];
	LP_SET.stB4Dosing[12].VAL:=stB4Dosing[12];
	LP_SET.stB4Dosing[13].VAL:=stB4Dosing[13];
	LP_SET.stB4Dosing[14].VAL:=stB4Dosing[14];
	LP_SET.stB4Dosing[15].VAL:=stB4Dosing[15];
	LP_SET.stB4Dosing[16].VAL:=stB4Dosing[16];
	
	LP_SET.stA4Dosing[1].VAL:=stA4Dosing[1];
	LP_SET.stA4Dosing[2].VAL:=stA4Dosing[2];
	LP_SET.stA4Dosing[3].VAL:=stA4Dosing[3];
	LP_SET.stA4Dosing[4].VAL:=stA4Dosing[4];
	LP_SET.stA4Dosing[5].VAL:=stA4Dosing[5];
	LP_SET.stA4Dosing[6].VAL:=stA4Dosing[6];
	LP_SET.stA4Dosing[7].VAL:=stA4Dosing[7];
	LP_SET.stA4Dosing[8].VAL:=stA4Dosing[8];
	LP_SET.stA4Dosing[9].VAL:=stA4Dosing[9];
	LP_SET.stA4Dosing[10].VAL:=stA4Dosing[10];
	LP_SET.stA4Dosing[11].VAL:=stA4Dosing[11];
	LP_SET.stA4Dosing[12].VAL:=stA4Dosing[12];
	LP_SET.stA4Dosing[13].VAL:=stA4Dosing[13];
	LP_SET.stA4Dosing[14].VAL:=stA4Dosing[14];
	LP_SET.stA4Dosing[15].VAL:=stA4Dosing[15];
	LP_SET.stA4Dosing[16].VAL:=stA4Dosing[16];

(*Setting>> Main engine >> calibration >> Burner flow*)
	LP_SET.uiMassFlowLaw:=uiMassFlowLaw;

	LP_SET.stC4MassFlowrateArr[1].VAL:=stC4MassFlowrate[1];
	LP_SET.stC4MassFlowrateArr[2].VAL:=stC4MassFlowrate[2];
	LP_SET.stC4MassFlowrateArr[3].VAL:=stC4MassFlowrate[3];
	LP_SET.stC4MassFlowrateArr[4].VAL:=stC4MassFlowrate[4];
	LP_SET.stC4MassFlowrateArr[5].VAL:=stC4MassFlowrate[5];
	LP_SET.stC4MassFlowrateArr[6].VAL:=stC4MassFlowrate[6];
	LP_SET.stC4MassFlowrateArr[7].VAL:=stC4MassFlowrate[7];
	LP_SET.stC4MassFlowrateArr[8].VAL:=stC4MassFlowrate[8];
	LP_SET.stC4MassFlowrateArr[9].VAL:=stC4MassFlowrate[9];
	LP_SET.stC4MassFlowrateArr[10].VAL:=stC4MassFlowrate[10];
	LP_SET.stC4MassFlowrateArr[11].VAL:=stC4MassFlowrate[11];
	LP_SET.stC4MassFlowrateArr[12].VAL:=stC4MassFlowrate[12];
	LP_SET.stC4MassFlowrateArr[13].VAL:=stC4MassFlowrate[13];
	LP_SET.stC4MassFlowrateArr[14].VAL:=stC4MassFlowrate[14];
	LP_SET.stC4MassFlowrateArr[15].VAL:=stC4MassFlowrate[15];
	LP_SET.stC4MassFlowrateArr[16].VAL:=stC4MassFlowrate[16];
	

	LP_SET.stB4MassFlowrateArr[1].VAL:=stB4MassFlowrate[1];
	LP_SET.stB4MassFlowrateArr[2].VAL:=stB4MassFlowrate[2];
	LP_SET.stB4MassFlowrateArr[3].VAL:=stB4MassFlowrate[3];
	LP_SET.stB4MassFlowrateArr[4].VAL:=stB4MassFlowrate[4];
	LP_SET.stB4MassFlowrateArr[5].VAL:=stB4MassFlowrate[5];
	LP_SET.stB4MassFlowrateArr[6].VAL:=stB4MassFlowrate[6];
	LP_SET.stB4MassFlowrateArr[7].VAL:=stB4MassFlowrate[7];
	LP_SET.stB4MassFlowrateArr[8].VAL:=stB4MassFlowrate[8];
	LP_SET.stB4MassFlowrateArr[9].VAL:=stB4MassFlowrate[9];
	LP_SET.stB4MassFlowrateArr[10].VAL:=stB4MassFlowrate[10];
	LP_SET.stB4MassFlowrateArr[11].VAL:=stB4MassFlowrate[11];
	LP_SET.stB4MassFlowrateArr[12].VAL:=stB4MassFlowrate[12];
	LP_SET.stB4MassFlowrateArr[13].VAL:=stB4MassFlowrate[13];
	LP_SET.stB4MassFlowrateArr[14].VAL:=stB4MassFlowrate[14];
	LP_SET.stB4MassFlowrateArr[15].VAL:=stB4MassFlowrate[15];
	LP_SET.stB4MassFlowrateArr[16].VAL:=stB4MassFlowrate[16];

	LP_SET.flowrateParamArr[1].VAL:=flowrateParam.Flowrate4Regeneration;
	LP_SET.flowrateParamArr[2].VAL:= flowrateParam.Flowrate4StandbyHeat;
	LP_SET.flowrateParamArr[3].VAL:=flowrateParam.MinFlowrate4BurnerStart;
(*	LP_SET.flowrateParamArr[4].VAL:=flowrateParam.MaxFlowrate;*)

(*	  PID gain parameters*)
(*	EGB_BV_PID_GainArr:ARRAY [1..16] OF Set_Typ; *)

(*	Dosing_PID_GainArr:ARRAY [1..16] OF Set_Typ; *)
	LP_SET.Dosing_PID_GainArr[1].VAL:=Dosing_PID_Gain.Kp;
	LP_SET.Dosing_PID_GainArr[2].VAL:=Dosing_PID_Gain.Ki;
	LP_SET.Dosing_PID_GainArr[3].VAL:=Dosing_PID_Gain.Kd;
	LP_SET.Dosing_PID_GainArr[4].VAL:=Dosing_PID_Gain.Settling_Error;
	LP_SET.Dosing_PID_GainArr[5].VAL:=Dosing_PID_Gain.MaxUpdate;
	LP_SET.Dosing_PID_GainArr[6].VAL:=Dosing_PID_Gain.MinUpdate;
	LP_SET.Dosing_PID_GainArr[7].VAL:=Dosing_PID_Gain.MaxOutput;
	LP_SET.Dosing_PID_GainArr[8].VAL:=Dosing_PID_Gain.MinOutput;
	LP_SET.Dosing_PID_GainArr[9].VAL:=Dosing_PID_Gain.Error_Window_Max;
	LP_SET.Dosing_PID_GainArr[10].VAL:=Dosing_PID_Gain.Error_Window_Min;

(* Mass Flowrate Target Kg/h *)
	LP_SET.EGB_BV_PID_GainArr[1].VAL:=EGB_BV_PID_Gain.Kp;
	LP_SET.EGB_BV_PID_GainArr[2].VAL:=EGB_BV_PID_Gain.Ki;
	LP_SET.EGB_BV_PID_GainArr[3].VAL:=EGB_BV_PID_Gain.Kd;
	LP_SET.EGB_BV_PID_GainArr[4].VAL:=EGB_BV_PID_Gain.Settling_Error;
	LP_SET.EGB_BV_PID_GainArr[5].VAL:=EGB_BV_PID_Gain.MaxUpdate;
	LP_SET.EGB_BV_PID_GainArr[6].VAL:=EGB_BV_PID_Gain.MinUpdate;
	LP_SET.EGB_BV_PID_GainArr[7].VAL:=EGB_BV_PID_Gain.MaxOutput;
	LP_SET.EGB_BV_PID_GainArr[8].VAL:=EGB_BV_PID_Gain.MinOutput;
	LP_SET.EGB_BV_PID_GainArr[9].VAL:=EGB_BV_PID_Gain.Error_Window_Max;
	LP_SET.EGB_BV_PID_GainArr[10].VAL:=EGB_BV_PID_Gain.Error_Window_Min;

(*	BSV_PID_GainArr:ARRAY [1..16] OF Set_Typ; *)
	LP_SET.BSV_PID_GainArr[1].VAL:=BSV_PID_Gain.Kp;
	LP_SET.BSV_PID_GainArr[2].VAL:=BSV_PID_Gain.Ki;
	LP_SET.BSV_PID_GainArr[3].VAL:=BSV_PID_Gain.Kd;
	LP_SET.BSV_PID_GainArr[4].VAL:=BSV_PID_Gain.Settling_Error;
	LP_SET.BSV_PID_GainArr[5].VAL:=BSV_PID_Gain.MaxUpdate;
	LP_SET.BSV_PID_GainArr[6].VAL:=BSV_PID_Gain.MinUpdate;
	LP_SET.BSV_PID_GainArr[7].VAL:=BSV_PID_Gain.MaxOutput;
	LP_SET.BSV_PID_GainArr[8].VAL:=BSV_PID_Gain.MinOutput;
	LP_SET.BSV_PID_GainArr[9].VAL:=BSV_PID_Gain.Error_Window_Max;
	LP_SET.BSV_PID_GainArr[10].VAL:=BSV_PID_Gain.Error_Window_Min;

(*	Blower_PDT_PID_GainArr:ARRAY [1..16] OF Set_Typ; *)
	LP_SET.Blower_PDT_PID_GainArr[1].VAL:=Blower_PDT_PID_Gain.Kp; (*Blower_PDT_PID_Gain.Kp //genebe25 20190517*)
	LP_SET.Blower_PDT_PID_GainArr[2].VAL:=Blower_PDT_PID_Gain.Ki;
	LP_SET.Blower_PDT_PID_GainArr[3].VAL:=Blower_PDT_PID_Gain.Kd;
	LP_SET.Blower_PDT_PID_GainArr[4].VAL:=Blower_PDT_PID_Gain.Settling_Error;
	LP_SET.Blower_PDT_PID_GainArr[5].VAL:=Blower_PDT_PID_Gain.MaxUpdate;
	LP_SET.Blower_PDT_PID_GainArr[6].VAL:=Blower_PDT_PID_Gain.MinUpdate;
	LP_SET.Blower_PDT_PID_GainArr[7].VAL:=Blower_PDT_PID_Gain.MaxOutput;
	LP_SET.Blower_PDT_PID_GainArr[8].VAL:=Blower_PDT_PID_Gain.MinOutput;
	LP_SET.Blower_PDT_PID_GainArr[9].VAL:=Blower_PDT_PID_Gain.Error_Window_Max;
	LP_SET.Blower_PDT_PID_GainArr[10].VAL:=Blower_PDT_PID_Gain.Error_Window_Min;

(*	Blower_Flow_PID_GainArr:ARRAY [1..16] OF Set_Typ; *)
	LP_SET.Blower_Flow_PID_GainArr[1].VAL:=Blower_Flow_PID_Gain.Kp;
	LP_SET.Blower_Flow_PID_GainArr[2].VAL:=Blower_Flow_PID_Gain.Ki;
	LP_SET.Blower_Flow_PID_GainArr[3].VAL:=Blower_Flow_PID_Gain.Kd;
	LP_SET.Blower_Flow_PID_GainArr[4].VAL:=Blower_Flow_PID_Gain.Settling_Error;
	LP_SET.Blower_Flow_PID_GainArr[5].VAL:=Blower_Flow_PID_Gain.MaxUpdate;
	LP_SET.Blower_Flow_PID_GainArr[6].VAL:=Blower_Flow_PID_Gain.MinUpdate;
	LP_SET.Blower_Flow_PID_GainArr[7].VAL:=Blower_Flow_PID_Gain.MaxOutput;
	LP_SET.Blower_Flow_PID_GainArr[8].VAL:=Blower_Flow_PID_Gain.MinOutput;
	LP_SET.Blower_Flow_PID_GainArr[9].VAL:=Blower_Flow_PID_Gain.Error_Window_Max;
	LP_SET.Blower_Flow_PID_GainArr[10].VAL:=Blower_Flow_PID_Gain.Error_Window_Min;


(*	  Process Parm. setup *)
(*	Venting setting parameter *)
(*	stVentingParamArr:ARRAY [1..16] OF Set_Typ; *)

	LP_SET.stVentingParamArr[1].VAL:= stVentParam.MinVentTime4Flushing   ;
	LP_SET.stVentingParamArr[2].VAL:= stVentParam.VentTimeDelay1   ;
	LP_SET.stVentingParamArr[3].VAL:= stVentParam.BlowerOnTime;
	LP_SET.stVentingParamArr[4].VAL:=stVentParam.SealingPDTLowMinTime;

(*	  Regeneration setting parameter*)
(*	stRegenerationParamArr:ARRAY [1..16] OF Set_Typ; *)
LP_SET.stRegenerationParamArr[1].VAL:= stRegenerationParam.RegenerationTimeDelay3   ;
	LP_SET.stRegenerationParamArr[2].VAL:=stRegenerationParam.RegenerationRunTime;
	LP_SET.stRegenerationParamArr[3].VAL:= stRegenerationParam.RegenerationPeriod ;
	LP_SET.stRegenerationParamArr[4].VAL:= stRegenerationParam.rChamberInletTempStable ;
	LP_SET.stRegenerationParamArr[5].VAL:= stRegenerationParam.rChamberInletTempStableLow ;
	LP_SET.stRegenerationParamArr[6].VAL:= stRegenerationParam.ChamberInletTempHighHour ;
	LP_SET.stRegenerationParamArr[7].VAL:= stRegenerationParam.ChamberOutletTempHighHour ;

(*	  Dosing Ready setting parameter*)
(*	stDosingReadyParamArr:ARRAY [1..16] OF Set_Typ; *)
	LP_SET.stDosingReadyParamArr[1].VAL:= stDosingReadyParam.UDCinletTempSetValue;
	LP_SET.stDosingReadyParamArr[2].VAL:=stDosingReadyParam.UDCoutletTempSetValue;
	LP_SET.stDosingReadyParamArr[3].VAL:=stDosingReadyParam.ChamberTempLowLimit;
	LP_SET.stDosingReadyParamArr[4].VAL:= stDosingReadyParam.rDosingReadyPIDsetPOSwEGB;
	LP_SET.stDosingReadyParamArr[5].VAL:=stDosingReadyParam.rDosingReadyPIDsetPOS;
	LP_SET.stDosingReadyParamArr[6].VAL:=stDosingReadyParam.rEngineLoadMinLimit;
	LP_SET.stDosingReadyParamArr[7].VAL:=stDosingReadyParam.rDosingSetpointMinLimit;

(*	  Flushing setting parameter*)
(*	stFlushingParamArr:ARRAY [1..16] OF Set_Typ; *)
	LP_SET.stFlushingParamArr[1].VAL := stDosingReadyParam.NozzleCoolingTime   ;
	LP_SET.stFlushingParamArr[2].VAL := stDosingReadyParam.NozzlePurgingTime   ;
	LP_SET.stFlushingParamArr[3].VAL := stDosingParam.FlushingTimeDelay1   ;
	LP_SET.stFlushingParamArr[4].VAL := stDosingParam.FlushingTimeDelay2   ;

(*	  Sootblowing setting parameter*)
(*	stSootBlowParamArr:ARRAY [1..16] OF Set_Typ; *)
LP_SET.stSootBlowParamArr[1].VAL:= stSootBlowParam.SootBlowingSolVVCount   ;
	LP_SET.stSootBlowParamArr[2].VAL:=stSootBlowParam.NormalSootBlowFrequency;
	LP_SET.stSootBlowParamArr[3].VAL:=stSootBlowParam.AbnormalSootBlowFrequency   ;
	LP_SET.stSootBlowParamArr[4].VAL:=stSootBlowParam.rSootBlowingVVOnTime;
	LP_SET.stSootBlowParamArr[5].VAL:=stSootBlowParam.SootBlowingTimeDelay4;
	LP_SET.stSootBlowParamArr[6].VAL:=stSootBlowParam.SootBlowingTimeDelay3;
	LP_SET.stSootBlowParamArr[7].VAL:=stSootBlowParam.SootBlowingTimeDelay2;

(*	  Burner temp setting parameter*)
(*	BurnerSetPointArr:ARRAY [1..16] OF Set_Typ; *)
LP_SET.BurnerSetPointArr[1].VAL:=BurnerSetPoint.BurnerTemp4Dosing;
	LP_SET.BurnerSetPointArr[2].VAL:=BurnerSetPoint.BurnerTemp4Regeneration;
	LP_SET.BurnerSetPointArr[3].VAL:=BurnerSetPoint.HighSP4Regeneration;
	LP_SET.BurnerSetPointArr[4].VAL:=BurnerSetPoint.LowSP4Regeneration;
	LP_SET.BurnerSetPointArr[5].VAL:=BurnerSetPoint.ChamberInletTempMax4Regeneration;
	LP_SET.BurnerSetPointArr[6].VAL:=BurnerSetPoint.ChamberInletTempMin4Regeneration;
	LP_SET.BurnerSetPointArr[7].VAL:=BurnerSetPoint.BurnerTemp4StandbyHeat;
	LP_SET.BurnerSetPointArr[8].VAL:=BurnerSetPoint.HighSP4StandbyHeat;
	LP_SET.BurnerSetPointArr[9].VAL:=BurnerSetPoint.LowSP4StandbyHeat;
	LP_SET.BurnerSetPointArr[10].VAL:=BurnerSetPoint.ChamberInletTempMax4StandbyHeat;
	LP_SET.BurnerSetPointArr[11].VAL:=BurnerSetPoint.ChamberInletTempMin4StandbyHeat;

(*	 *)
(*	  Blower speed setting parameter*)
(*	BlowerSetPointArr:ARRAY [1..16] OF Set_Typ; *)

	LP_SET.BlowerSetPointArr[1].VAL:=rhmiCalParameter.BlowerReferenc4Venting;
	LP_SET.BlowerSetPointArr[2].VAL:=rhmiCalParameter.BlowerReferenc4Regeneration;
	LP_SET.BlowerSetPointArr[3].VAL:=rhmiCalParameter.BlowerReferenc4Dosing;
	LP_SET.BlowerSetPointArr[4].VAL:=rhmiCalParameter.BlowerReferenc4StandbyHeat;
	LP_SET.BlowerSetPointArr[5].VAL:=rhmiCalParameter.BlowerReferenc4Sealing;


(*	stCommonParamArr:ARRAY [1..16] OF Set_Typ; *)
	LP_SET.stCommonParamArr[1].VAL:=stStandbyHeatParam.FlowrateStableTimeDelay4Burner;
	LP_SET.stCommonParamArr[2].VAL:=stStandbyHeatParam.FlowrateStableDeviation4Burner;
	LP_SET.stCommonParamArr[3].VAL:=stStandbyHeatParam.rUDCinletTempMaxDeviation;
	LP_SET.stCommonParamArr[4].VAL:=stStandbyHeatParam.BurnerMaxRunTime4Alarm ;
	LP_SET.stCommonParamArr[5].VAL:= stStandbyHeatParam.rDiameter1;
	LP_SET.stCommonParamArr[6].VAL:= stStandbyHeatParam.rDiameter2;
	LP_SET.stCommonParamArr[7].VAL:=stSootBlowParam.SupplypumpNormalChangeoverHour;
	LP_SET.stCommonParamArr[8].VAL:= stSootBlowParam.SupplypumpNormalChangeoverMin;


END_PROGRAM