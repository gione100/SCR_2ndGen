PROGRAM old_First_Init_Param_LP
(* $Id: First_Init_Param.pou 2018-02-12 $
$ Only run one time at program install process   $
Description: Initialize system parameters *)
VAR

END_VAR

	 uiDosingLaw:=6;

(* Dosing Set point *)
 stC4Dosing[1]:=0.0;
 stC4Dosing[2]:=295;
 stC4Dosing[3]:=595;
 stC4Dosing[4]:=642;
 stC4Dosing[5]:=645;
 stC4Dosing[6]:=645;
 stC4Dosing[7]:=800.0;
 stC4Dosing[8]:=800.0;
 stC4Dosing[9]:=800.0;
 stC4Dosing[10]:=800.0;
 stC4Dosing[11]:=800.0;
 stC4Dosing[12]:=800.0;

 stB4Dosing[1]:=0.0;
 stB4Dosing[2]:=56.0;
 stB4Dosing[3]:=75.0;
 stB4Dosing[4]:=79.6;
 stB4Dosing[5]:=82.6;
 stB4Dosing[6]:=82.6;
 stB4Dosing[7]:=84.4;
 stB4Dosing[8]:=84.4;
 stB4Dosing[9]:=84.4;
 stB4Dosing[10]:=84.4;
 stB4Dosing[11]:=84.4;
 stB4Dosing[12]:=84.4;

 stA4Dosing[1]:=0.0;
 stA4Dosing[2]:=25.0;
 stA4Dosing[3]:=50.0;
 stA4Dosing[4]:=75.0; 
 stA4Dosing[5]:=100.0;
 stA4Dosing[6]:=110.0; 
 stA4Dosing[7]:=100.0; 
 stA4Dosing[8]:=100.0; 
 stA4Dosing[9]:=100.0;
 stA4Dosing[10]:=100.0; 
 stA4Dosing[11]:=100.0; 
 stA4Dosing[12]:=100.0; 

 uiMassFlowLaw:=6;
(* MassFlowrate Engine Load *)
 stC4MassFlowrate[1]:=0.0;
 stC4MassFlowrate[2]:=25.0;
 stC4MassFlowrate[3]:=50.0;
 stC4MassFlowrate[4]:=75.0;
 stC4MassFlowrate[5]:=100.0;
 stC4MassFlowrate[6]:=110.0;
 stC4MassFlowrate[7]:=110.0;
 stC4MassFlowrate[8]:=110.0;
 stC4MassFlowrate[9]:=110.0;
 stC4MassFlowrate[10]:=110.0;
 stC4MassFlowrate[11]:=110.0;
 stC4MassFlowrate[12]:=110.0;

(* MassFlowrate Target value *)
stB4MassFlowrate[1]:=0.0;
 stB4MassFlowrate[2]:=4261.0;
 stB4MassFlowrate[3]:=8164.0;
 stB4MassFlowrate[4]:=10829.0;
 stB4MassFlowrate[5]:=13242.0;
 stB4MassFlowrate[6]:=13242.0;
 stB4MassFlowrate[7]:=14057.5;
 stB4MassFlowrate[8]:=14057.5;
 stB4MassFlowrate[9]:=14057.5;
 stB4MassFlowrate[10]:=14057.5;
 stB4MassFlowrate[11]:=14057.5;
 stB4MassFlowrate[12]:=14057.5;

 rhmiCalParameter.BurnerReferenc4Dosing :=18217.0;
 rhmiCalParameter.BurnerReferenc4Regeneration :=18217.0;
 rhmiCalParameter.BurnerReferenc4StandbyHeat:=5000.0;


(*process parm. setup*)
(*veting/sealing*)
	 stVentParam.VentTimeDelay1 :=5 ;
	 stVentParam.MinVentTime4Flushing :=5;
 	 stVentParam.BlowerOnTime :=30;
 	 stVentParam.SealingPDTLowMinTime :=10; (*// min SealingPDTLowMinTime*)
(*Regeneration*)
 (*	 stRegenerationParam.RegenerationTimeDelay1 :=5 ;  *)
	 stRegenerationParam.RegenerationTimeDelay3 :=5 ;
	 stRegenerationParam.RegenerationRunTime :=30 ;
	 stRegenerationParam.RegenerationPeriod :=100 ;
	 stRegenerationParam.rChamberInletTempStable :=395.0 ;
	 stRegenerationParam.rChamberInletTempStableLow :=380.0 ;
	 stRegenerationParam.ChamberInletTempHighHour :=1;
	 stRegenerationParam.ChamberOutletTempHighHour :=2;
(*  stRegenerationParam.RegenerationTimeDelay1 := REAL_TO_UINT(LP_SET.stRegenerationParamArr[1].VAL) ;  *)
(*	 stRegenerationParam.RegenerationRunTime :=REAL_TO_UINT(LP_SET.stRegenerationParamArr[2].VAL);   *)
(*	 stRegenerationParam.RegenerationTimeDelay3 :=REAL_TO_UINT(LP_SET.stRegenerationParamArr[3].VAL);   *)
(*	 stRegenerationParam.RegenerationPeriod :=REAL_TO_UINT(LP_SET.stRegenerationParamArr[4].VAL) ;   *)
(*    *)
(*    	stRegenerationParam.rChamberInletTempStable:=	LP_SET.stRegenerationParamArr[5].VAL ; *)
(*	stRegenerationParam.rChamberInletTempStableLow :=	LP_SET.stRegenerationParamArr[6].VAL;   *)
(*	stRegenerationParam.ChamberInletTempHighHour :=	REAL_TO_UINT(LP_SET.stRegenerationParamArr[7].VAL) ; *)
(*	stRegenerationParam.ChamberOutletTempHighHour := REAL_TO_UINT(LP_SET.stRegenerationParamArr[8].VAL) ;   *)

	 stStandbyHeatParam.StandbyHeatTimeDelay1 :=5 ;   (* sec *)
	 stStandbyHeatParam.rUDCinletTempMaxDeviation :=150.0; (* degC *)
	 stStandbyHeatParam.BurnerMaxRunTime4Alarm :=6;  (* HOUR  *)
	 stStandbyHeatParam.FlowrateStableTimeDelay4Burner:= 60;  (* SEC *)
	 stStandbyHeatParam.FlowrateStableDeviation4Burner:= 1000.0;  (* L/HOUR  *)
(*Dosing*)
	 stDosingReadyParam.UDCinletTempSetValue :=450.0 ;
	 stDosingReadyParam.UDCoutletTempSetValue :=410.0 ;
	 stDosingReadyParam.ChamberTempLowLimit :=230.0 ;
	 stDosingReadyParam.rDosingReadyPIDsetPOSwEGB :=35.0 ;
	 stDosingReadyParam.rDosingReadyPIDsetPOS :=10.0 ;
	 stDosingReadyParam.rEngineLoadMinLimit :=23.0;
	 stDosingReadyParam.rDosingSetpointMinLimit :=0.0;

	 stDosingReadyParam.rUDCinletCoolingStartTemp :=400.0;

(*cooling flushing*)
	 stDosingReadyParam.NozzleCoolingTime  :=240;
	 stDosingReadyParam.NozzlePurgingTime  :=360;
	 stDosingParam.FlushingTimeDelay1 :=240 ;
	 stDosingParam.FlushingTimeDelay2 :=360;


(*sootblowing*)
	 stSootBlowParam.SootBlowingSolVVCount :=36 ;
  	 stSootBlowParam.NormalSootBlowFrequency :=60  ; (*  sec 1 hr 60x60sec/sol.vv no(14)= 257, valve on time 5 sec ///4*60*60= 4 hours, 70 sec, scale =1 *)
     stSootBlowParam.AbnormalSootBlowFrequency := 30  ; (* sec 1*60*60 = 1 hours, 60 sec, scale =1 *)
  	 stSootBlowParam.rSootBlowingVVOnTime :=1.0 ;
	 stSootBlowParam.SootBlowingTimeDelay4 :=9 ;  (*  Soot blowing off time, sec*)
	 stSootBlowParam.SootBlowingVVOnTime :=REAL_TO_WORD( stSootBlowParam.rSootBlowingVVOnTime) ;
(*  normal soot blower cycle time *)
(*	stSootBlowParam.SootBlowingTimeDelay2 :=(( stSootBlowParam.NormalSootBlowFrequency*60.0)); *)
	(*  abnormal soot blower cycle time *)
(*	stSootBlowParam.SootBlowingTimeDelay3 :=(( stSootBlowParam.AbnormalSootBlowFrequency*60.0)); *)
     stSootBlowParam.SootBlowingTimeDelay2 :=REAL_TO_WORD(( stSootBlowParam.NormalSootBlowFrequency*60.0- stSootBlowParam.rSootBlowingVVOnTime* stSootBlowParam.SootBlowingSolVVCount)/ stSootBlowParam.SootBlowingSolVVCount); (* sec, (7200 - VVVount*3)/VVVount  SCALE 10  *)
     stSootBlowParam.SootBlowingTimeDelay3 :=REAL_TO_WORD(( stSootBlowParam.AbnormalSootBlowFrequency*60.0- stSootBlowParam.rSootBlowingVVOnTime* stSootBlowParam.SootBlowingSolVVCount)/ stSootBlowParam.SootBlowingSolVVCount); (* sec, (7200 - VVVount*3)/VVVount  SCALE 10  *)


     stSootBlowParam.PurgingFreqDosingUreainletSolVVClosed := 3600  ; (* sec 1*60*60 = 1 hours, 60 sec, scale =1 *)
	 stSootBlowParam.SupplypumpNormalChangeoverFrequency :=0.4 ;  
	 stSootBlowParam.DosingBlowTime :=5  ;
	 stSootBlowParam.ValveExerciseTime :=24  ;  
	 stSootBlowParam.SupplypumpNormalChangeoverHour:=10;
	 stSootBlowParam.SupplypumpNormalChangeoverMin:=0;


	(*process parm. setup*)
	 BurnerSetPoint.BurnerTemp4Dosing :=500.0;
	 BurnerSetPoint.BurnerTemp4Regeneration :=450.0;
	 BurnerSetPoint.HighSP4Regeneration :=430.0;
	 BurnerSetPoint.LowSP4Regeneration:=450.0;
	 BurnerSetPoint.ChamberInletTempMax4Regeneration :=400.0;
	 BurnerSetPoint.ChamberInletTempMin4Regeneration :=390.0;
	 BurnerSetPoint.BurnerTemp4StandbyHeat :=320.0;
	 BurnerSetPoint.HighSP4StandbyHeat :=300.0;
	 BurnerSetPoint.LowSP4StandbyHeat :=320.0;
	 BurnerSetPoint.ChamberInletTempMax4StandbyHeat :=250.0;
	 BurnerSetPoint.ChamberInletTempMin4StandbyHeat :=230.0;

	 rhmiCalParameter.BlowerReferenc4Venting :=40.0; 
	 rhmiCalParameter.BlowerReferenc4Regeneration :=50.0;
	 rhmiCalParameter.BlowerReferenc4Dosing :=40.0;
	 rhmiCalParameter.BlowerReferenc4StandbyHeat :=12.0;
	 rhmiCalParameter.BlowerReferenc4Sealing :=30.0;

	 

	 Dosing_PID_Gain.Kp :=0.1;
	 Dosing_PID_Gain.Ki :=0.01;
	 Dosing_PID_Gain.Kd :=0.0;
	 Dosing_PID_Gain.Settling_Error:=3.0;
	 Dosing_PID_Gain.MaxUpdate :=0.3;
	 Dosing_PID_Gain.MinUpdate :=0.01;
	 Dosing_PID_Gain.MaxOutput :=85.0;
	 Dosing_PID_Gain.MinOutput :=7.0;
	 Dosing_PID_Gain.Error_Window_Max :=10.0;
	 Dosing_PID_Gain.Error_Window_Min :=6.0;


	 EGB_BV_PID_Gain.Kp :=0.03; 
	 EGB_BV_PID_Gain.Ki :=0.002;
	 EGB_BV_PID_Gain.Kd :=0.0;
	 EGB_BV_PID_Gain.Settling_Error :=200.0;
	 EGB_BV_PID_Gain.MaxUpdate :=0.7;
	 EGB_BV_PID_Gain.MinUpdate :=0.1;
	 EGB_BV_PID_Gain.MaxOutput :=130.0;
	 EGB_BV_PID_Gain.MinOutput :=0.0;
	 EGB_BV_PID_Gain.Error_Window_Max :=1500.0;
	 EGB_BV_PID_Gain.Error_Window_Min :=500.0;


	 BSV_PID_Gain.Kp :=0.3;
	 BSV_PID_Gain.Ki :=0.002;
	 BSV_PID_Gain.Kd :=0.0;
	 BSV_PID_Gain.Settling_Error :=200.0;
	 BSV_PID_Gain.MaxUpdate :=0.005;
	 BSV_PID_Gain.MinUpdate :=0.001;
	 BSV_PID_Gain.MaxOutput :=100.0;
	 BSV_PID_Gain.MinOutput :=0.0;
	 BSV_PID_Gain.Error_Window_Max :=1500.0;
	 BSV_PID_Gain.Error_Window_Min :=500.0;

	(*Blower Mass flowrate PID, Blower PID*)
	 Blower_Flow_PID_Gain.Kp :=0.01;
	 Blower_Flow_PID_Gain.Ki :=0.001;
	 Blower_Flow_PID_Gain.Kd :=0.0; 
	 Blower_Flow_PID_Gain.Settling_Error :=200.0; 
	 Blower_Flow_PID_Gain.MaxUpdate :=0.005;
	 Blower_Flow_PID_Gain.MinUpdate :=0.001;
	 Blower_Flow_PID_Gain.MaxOutput :=58.0;
	 Blower_Flow_PID_Gain.MinOutput :=0.0;
	 Blower_Flow_PID_Gain.Error_Window_Max :=1500.0;
	 Blower_Flow_PID_Gain.Error_Window_Min :=500.0;

	(*Blower PDT PID, Sealing PID*)
	 Blower_PDT_PID_Gain.Kp :=3.0;
	 Blower_PDT_PID_Gain.Ki :=0.05; 
	 Blower_PDT_PID_Gain.Kd :=0.0;
	 Blower_PDT_PID_Gain.Settling_Error :=2.0;
	 Blower_PDT_PID_Gain.MaxUpdate :=1.0;
	 Blower_PDT_PID_Gain.MinUpdate :=0.1;
	 Blower_PDT_PID_Gain.MaxOutput :=58.0;
	 Blower_PDT_PID_Gain.MinOutput :=0.0;
	 Blower_PDT_PID_Gain.Error_Window_Max :=500.0;
	 Blower_PDT_PID_Gain.Error_Window_Min :=5.0;


	 Burner_PID_Gain.Kp :=0.3;
	 Burner_PID_Gain.Ki :=0.02; 
	 Burner_PID_Gain.Kd :=0.0; 
	 Burner_PID_Gain.Settling_Error:=2.0;
	 Burner_PID_Gain.Error_Window_Max :=25.0;
	 Burner_PID_Gain.Error_Window_Min :=6.0; 
	 Burner_PID_Gain.MaxUpdate :=1.0;
	 Burner_PID_Gain.MinUpdate :=0.1;
	 Burner_PID_Gain.MaxOutput :=98.0;
	 Burner_PID_Gain.MinOutput :=0.0; 
		
	(* PID_Gain_Ratio  *)
	 PID_Gain_Ratio.Kp :=100.0; 
	 PID_Gain_Ratio.Ki :=10000.0; 
	 PID_Gain_Ratio.Kd :=100.0; 
	 PID_Gain_Ratio.Settling_Error :=1;
	 PID_Gain_Ratio.Error_Window_Max :=1.0;
	 PID_Gain_Ratio.Error_Window_Min :=1.0;
	 PID_Gain_Ratio.MaxUpdate :=1000.0;
	 PID_Gain_Ratio.MinUpdate :=1000.0; 
	 PID_Gain_Ratio.MaxOutput :=100.0;
	 PID_Gain_Ratio.MinOutput :=100.0;

	 rSulfurInFuelSetValue:=0.1;
	
	 datPump1RunningTime :=T#0MS;
	 datPump2RunningTime :=T#0MS;
	(* 131010s 919s series  *)
	stIoRangeParam.Dosing_Urea_Flowmeter_HV:=1200.0;
	stIoRangeParam.Reducing_Agent_Feedback_HV :=1200.0;
	stIoRangeParam.Reducing_Agent_Setpoint_HV :=1200.0;
END_PROGRAM