PROGRAM ModbusUpdateSetting
VAR
iCnt:UINT:=0;

END_VAR
iCnt:=iCnt+1;
(*Modbus update
it's not updatflag on 
*)

IF (LP_SET.stSystemParam[12].VAL = 1) THEN									(* gabi 1017 *)
	LP.Reset.VAL      			:=   modbusmap[1103].1;		(* gabi 1017 *)

	No1_Supply.Man_Start		:= 	modbusmap[1108].1;	(* gabi 1112 *)
	No1_Supply.Man_Stop			:= 	modbusmap[1108].2;	(* gabi 1112 *)
	No2_Supply.Man_Start		:= 	modbusmap[1108].3;	(* gabi 1112 *)
	No2_Supply.Man_Stop			:= 	modbusmap[1108].4;	(* gabi 1112 *)

END_IF


IF (stControlParam.Bits.HiLS_Operation= 1) THEN	(*Hils mode*)(* mjkim 20200714 for auto test *)

(*	LP.Reset.VAL      			:=  modbusmap[1108].1; *)
	LP.Reset.VAL      			:=   modbusmap[1103].1;		(* gabi 1017 *)

END_IF

IF (LP_SET.UpdateFlag.bDosingFlowrate=1) OR  (LP_SET.UpdateFlag.bFileReloadRun=1) THEN
(*retain*)
LP_SET.uiDosingLaw:=uiDosingLaw;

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



LP_SET.stC4Dosing[1].EN:=uiDosingLawFlag.0;
LP_SET.stC4Dosing[2].EN:=uiDosingLawFlag.1;
LP_SET.stC4Dosing[3].EN:=uiDosingLawFlag.2;
LP_SET.stC4Dosing[4].EN:=uiDosingLawFlag.3;
LP_SET.stC4Dosing[5].EN:=uiDosingLawFlag.4;
LP_SET.stC4Dosing[6].EN:=uiDosingLawFlag.5;
LP_SET.stC4Dosing[7].EN:=uiDosingLawFlag.6;
LP_SET.stC4Dosing[8].EN:=uiDosingLawFlag.7;
LP_SET.stC4Dosing[9].EN:=uiDosingLawFlag.8;
LP_SET.stC4Dosing[10].EN:=uiDosingLawFlag.9;
LP_SET.stC4Dosing[11].EN:=uiDosingLawFlag.10;
LP_SET.stC4Dosing[12].EN:=uiDosingLawFlag.11;
LP_SET.stC4Dosing[13].EN:=uiDosingLawFlag.12;
LP_SET.stC4Dosing[14].EN:=uiDosingLawFlag.13;
LP_SET.stC4Dosing[15].EN:=uiDosingLawFlag.14;
LP_SET.stC4Dosing[16].EN:=uiDosingLawFlag.15;


LP_SET.stB4Dosing[1].EN:=uiDosingLawFlag.0;
LP_SET.stB4Dosing[2].EN:=uiDosingLawFlag.1;
LP_SET.stB4Dosing[3].EN:=uiDosingLawFlag.2;
LP_SET.stB4Dosing[4].EN:=uiDosingLawFlag.3;
LP_SET.stB4Dosing[5].EN:=uiDosingLawFlag.4;
LP_SET.stB4Dosing[6].EN:=uiDosingLawFlag.5;
LP_SET.stB4Dosing[7].EN:=uiDosingLawFlag.6;
LP_SET.stB4Dosing[8].EN:=uiDosingLawFlag.7;
LP_SET.stB4Dosing[9].EN:=uiDosingLawFlag.8;
LP_SET.stB4Dosing[10].EN:=uiDosingLawFlag.9;
LP_SET.stB4Dosing[11].EN:=uiDosingLawFlag.10;
LP_SET.stB4Dosing[12].EN:=uiDosingLawFlag.11;
LP_SET.stB4Dosing[13].EN:=uiDosingLawFlag.12;
LP_SET.stB4Dosing[14].EN:=uiDosingLawFlag.13;
LP_SET.stB4Dosing[15].EN:=uiDosingLawFlag.14;
LP_SET.stB4Dosing[16].EN:=uiDosingLawFlag.15;

LP_SET.stA4Dosing[1].EN:=uiDosingLawFlag.0;
LP_SET.stA4Dosing[2].EN:=uiDosingLawFlag.1;
LP_SET.stA4Dosing[3].EN:=uiDosingLawFlag.2;
LP_SET.stA4Dosing[4].EN:=uiDosingLawFlag.3;
LP_SET.stA4Dosing[5].EN:=uiDosingLawFlag.4;
LP_SET.stA4Dosing[6].EN:=uiDosingLawFlag.5;
LP_SET.stA4Dosing[7].EN:=uiDosingLawFlag.6;
LP_SET.stA4Dosing[8].EN:=uiDosingLawFlag.7;
LP_SET.stA4Dosing[9].EN:=uiDosingLawFlag.8;
LP_SET.stA4Dosing[10].EN:=uiDosingLawFlag.9;
LP_SET.stA4Dosing[11].EN:=uiDosingLawFlag.10;
LP_SET.stA4Dosing[12].EN:=uiDosingLawFlag.11;
LP_SET.stA4Dosing[13].EN:=uiDosingLawFlag.12;
LP_SET.stA4Dosing[14].EN:=uiDosingLawFlag.13;
LP_SET.stA4Dosing[15].EN:=uiDosingLawFlag.14;
LP_SET.stA4Dosing[16].EN:=uiDosingLawFlag.15;


LP.Dosing_Urea_Flowmeter.HV :=stIoRangeParam.Dosing_Urea_Flowmeter_HV;
LP.Reducing_Agent_Setpoint.HV :=stIoRangeParam.Reducing_Agent_Setpoint_HV ;
LP.Reducing_Agent_Feedback.HV :=stIoRangeParam.Reducing_Agent_Feedback_HV;
END_IF;


IF (LP_SET.UpdateFlag.bMassFlowrate=1) OR  (LP_SET.UpdateFlag.bFileReloadRun=1) THEN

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


LP_SET.stC4MassFlowrateArr[1].EN:=uiMassFlowLawFlag.0;
LP_SET.stC4MassFlowrateArr[2].EN:=uiMassFlowLawFlag.1;
LP_SET.stC4MassFlowrateArr[3].EN:=uiMassFlowLawFlag.2;
LP_SET.stC4MassFlowrateArr[4].EN:=uiMassFlowLawFlag.3;
LP_SET.stC4MassFlowrateArr[5].EN:=uiMassFlowLawFlag.4;
LP_SET.stC4MassFlowrateArr[6].EN:=uiMassFlowLawFlag.5;
LP_SET.stC4MassFlowrateArr[7].EN:=uiMassFlowLawFlag.6;
LP_SET.stC4MassFlowrateArr[8].EN:=uiMassFlowLawFlag.7;
LP_SET.stC4MassFlowrateArr[9].EN:=uiMassFlowLawFlag.8;
LP_SET.stC4MassFlowrateArr[10].EN:=uiMassFlowLawFlag.9;
LP_SET.stC4MassFlowrateArr[11].EN:=uiMassFlowLawFlag.10;
LP_SET.stC4MassFlowrateArr[12].EN:=uiMassFlowLawFlag.11;
LP_SET.stC4MassFlowrateArr[13].EN:=uiMassFlowLawFlag.12;
LP_SET.stC4MassFlowrateArr[14].EN:=uiMassFlowLawFlag.13;
LP_SET.stC4MassFlowrateArr[15].EN:=uiMassFlowLawFlag.14;
LP_SET.stC4MassFlowrateArr[16].EN:=uiMassFlowLawFlag.15;

LP_SET.stB4MassFlowrateArr[1].EN:=uiMassFlowLawFlag.0;
LP_SET.stB4MassFlowrateArr[2].EN:=uiMassFlowLawFlag.1;
LP_SET.stB4MassFlowrateArr[3].EN:=uiMassFlowLawFlag.2;
LP_SET.stB4MassFlowrateArr[4].EN:=uiMassFlowLawFlag.3;
LP_SET.stB4MassFlowrateArr[5].EN:=uiMassFlowLawFlag.4;
LP_SET.stB4MassFlowrateArr[6].EN:=uiMassFlowLawFlag.5;
LP_SET.stB4MassFlowrateArr[7].EN:=uiMassFlowLawFlag.6;
LP_SET.stB4MassFlowrateArr[8].EN:=uiMassFlowLawFlag.7;
LP_SET.stB4MassFlowrateArr[9].EN:=uiMassFlowLawFlag.8;
LP_SET.stB4MassFlowrateArr[10].EN:=uiMassFlowLawFlag.9;
LP_SET.stB4MassFlowrateArr[11].EN:=uiMassFlowLawFlag.10;
LP_SET.stB4MassFlowrateArr[12].EN:=uiMassFlowLawFlag.11;
LP_SET.stB4MassFlowrateArr[13].EN:=uiMassFlowLawFlag.12;
LP_SET.stB4MassFlowrateArr[14].EN:=uiMassFlowLawFlag.13;
LP_SET.stB4MassFlowrateArr[15].EN:=uiMassFlowLawFlag.14;
LP_SET.stB4MassFlowrateArr[16].EN:=uiMassFlowLawFlag.15;

	LP_SET.flowrateParamArr[1].VAL:=flowrateParam.Flowrate4Regeneration;
	LP_SET.flowrateParamArr[2].VAL:= flowrateParam.Flowrate4StandbyHeat;
	LP_SET.flowrateParamArr[3].VAL:=flowrateParam.MinFlowrate4BurnerStart;
(*	LP_SET.flowrateParamArr[4].VAL:=flowrateParam.MaxFlowrate;*)


END_IF;

IF (LP_SET.UpdateFlag.bControlParam =1) OR  (LP_SET.UpdateFlag.bFileReloadRun=1) THEN

	LP_SET.stControlParam[1].VAL :=stControlParam.Data.0 :=stControlParam.Bits.WithEGB;
	LP_SET.stControlParam[2].VAL :=stControlParam.Data.1 :=stControlParam.Bits.WINGDMANEngineMakerSelect;
	LP_SET.stControlParam[3].VAL :=stControlParam.Data.2 :=stControlParam.Bits.UreaTankNo2;
	LP_SET.stControlParam[4].VAL :=stControlParam.Data.3 :=stControlParam.Bits.MGOPumpNo2;
	LP_SET.stControlParam[5].VAL :=stControlParam.Data.4 :=stControlParam.Bits.MGOPumpStartSigPulse;
	LP_SET.stControlParam[6].VAL :=stControlParam.Data.5 :=stControlParam.Bits.RTVisOnTheLine;
	LP_SET.stControlParam[7].VAL :=stControlParam.Data.6 :=stControlParam.Bits.DosingSafetyCheck;
	LP_SET.stControlParam[8].VAL :=stControlParam.Data.7 :=stControlParam.Bits.WithNOxSensor;
	LP_SET.stControlParam[9].VAL :=stControlParam.Data.8 :=stControlParam.Bits.ABSSelect;
	LP_SET.stControlParam[10].VAL :=stControlParam.Data.9 :=stControlParam.Bits.BurnerFOEnable;
	LP_SET.stControlParam[11].VAL :=stControlParam.Data.10 :=stControlParam.Bits.HiLS_Operation;
	LP_SET.stControlParam[12].VAL :=stControlParam.Data.11 :=stControlParam.Bits.VentingManual;
	LP_SET.stControlParam[13].VAL :=stControlParam.Data.12 :=stControlParam.Bits.ChamberShutdownDelayOff;
	LP_SET.stControlParam[14].VAL :=stControlParam.Data.13 :=stControlParam.Bits.SiLS_Operation;
	LP_SET.stControlParam[15].VAL :=stControlParam.Data.14 :=stControlParam.Bits.SealingBlowerEnable;
	LP_SET.stControlParam[16].VAL :=stControlParam.Data.15 :=stControlParam.Bits.EngineTypeWINGD;

END_IF;


IF (LP_SET.UpdateFlag.bHMIParam =1) OR  (LP_SET.UpdateFlag.bFileReloadRun=1) THEN

	LP_SET.stHMIParam[1].VAL :=stHMIParam.Data.0 :=stHMIParam.Bits.option01;
	LP_SET.stHMIParam[2].VAL :=stHMIParam.Data.1 :=stHMIParam.Bits.option02;
	LP_SET.stHMIParam[3].VAL :=stHMIParam.Data.2 :=stHMIParam.Bits.option03;
	LP_SET.stHMIParam[4].VAL :=stHMIParam.Data.3 :=stHMIParam.Bits.option04;
	LP_SET.stHMIParam[5].VAL :=stHMIParam.Data.4 :=stHMIParam.Bits.option05;
	LP_SET.stHMIParam[6].VAL :=stHMIParam.Data.5 :=stHMIParam.Bits.option06;
	LP_SET.stHMIParam[7].VAL :=stHMIParam.Data.6 :=stHMIParam.Bits.option07;
	LP_SET.stHMIParam[8].VAL :=stHMIParam.Data.7 :=stHMIParam.Bits.option08;
	LP_SET.stHMIParam[9].VAL :=stHMIParam.Data.8 :=stHMIParam.Bits.option09;
	LP_SET.stHMIParam[10].VAL :=stHMIParam.Data.9 :=stHMIParam.Bits.option10;
	LP_SET.stHMIParam[11].VAL :=stHMIParam.Data.10 :=stHMIParam.Bits.option11;
	LP_SET.stHMIParam[12].VAL :=stHMIParam.Data.11 :=stHMIParam.Bits.option12;
	LP_SET.stHMIParam[13].VAL :=stHMIParam.Data.12 :=stHMIParam.Bits.option13;
	LP_SET.stHMIParam[14].VAL :=stHMIParam.Data.13 :=stHMIParam.Bits.option14;
	LP_SET.stHMIParam[15].VAL :=stHMIParam.Data.14 :=stHMIParam.Bits.option15;
	LP_SET.stHMIParam[16].VAL :=stHMIParam.Data.15 :=stHMIParam.Bits.option16;

END_IF;


IF (LP_SET.UpdateFlag.bSystemParam=1) OR  (LP_SET.UpdateFlag.bFileReloadRun=1) THEN
		LP_SET.stSystemParam[1].VAL := stSystemParam.Data.0:= stSystemParam.Bits.MeScrEnable ;(* with ME SCR :=1, without :=0*)
		LP_SET.stSystemParam[2].VAL :=stSystemParam.Data.1:=stSystemParam.Bits.MeScrType  ;(* 1=HP 0= LP  *)
		LP_SET.stSystemParam[3].VAL :=stSystemParam.Data.2:=stSystemParam.Bits.GeScrEnable ;(* 1=Enable GE SCR, 0=Disable GE SCR *)
		LP_SET.stSystemParam[4].VAL :=stSystemParam.Data.3:=stSystemParam.Bits.EnableSetValueFirstTime ;
		LP_SET.stSystemParam[5].VAL :=stSystemParam.Data.4:=stSystemParam.Bits.XFD_FAN ;
		LP_SET.stSystemParam[6].VAL :=stSystemParam.Data.5:= stSystemParam.Bits.GeScrNo1Enable ; (*  1= Enable, 0= Disable *)
		LP_SET.stSystemParam[7].VAL :=stSystemParam.Data.6:=stSystemParam.Bits.GeScrNo2Enable ; (*  1= Enable, 0= Disable *)
		LP_SET.stSystemParam[8].VAL :=stSystemParam.Data.7:=stSystemParam.Bits.GeScrNo3Enable ; (*  1= Enable, 0= Disable *)
		LP_SET.stSystemParam[9].VAL :=stSystemParam.Data.8:=stSystemParam.Bits.GeScrNo4Enable ; (*  1= Enable, 0= Disable *)
		LP_SET.stSystemParam[10].VAL :=stSystemParam.Data.9:=stSystemParam.Bits.GeScrNo5Enable ; (*  1= Enable, 0= Disable *)
		LP_SET.stSystemParam[11].VAL :=stSystemParam.Data.10:=stSystemParam.Bits.GeScrNo6Enable ; (*  1= Enable, 0= Disable *)
		LP_SET.stSystemParam[12].VAL :=stSystemParam.Data.11:=stSystemParam.Bits.FactoryTestMode ; (*  1= Enable, 0= Disable *)
		LP_SET.stSystemParam[13].VAL :=stSystemParam.Data.12:=stSystemParam.Bits.CommissioningMode ;(*   1=CommissioningMode *)
		LP_SET.stSystemParam[14].VAL :=stSystemParam.Data.13:=stSystemParam.Bits.spare2 ;(*   1= With , 0= Without  *)
		LP_SET.stSystemParam[15].VAL :=stSystemParam.Data.14:=stSystemParam.Bits.WithBurnerControl ;(*   1= With , 0= Without  *)
		LP_SET.stSystemParam[16].VAL :=stSystemParam.Data.15:=stSystemParam.Bits.BurnerType ;(*   1= Plasma burner , 0= Duct burner  *)

END_IF;

IF ( LP_SET.UpdateFlag.bVentingParam=1) OR  (LP_SET.UpdateFlag.bFileReloadRun=1) THEN

	LP_SET.stVentingParamArr[1].VAL:= stVentParam.MinVentTime4Flushing   ;
	LP_SET.stVentingParamArr[2].VAL:=	stVentParam.VentTimeDelay1   ;
	LP_SET.stVentingParamArr[3].VAL:= stVentParam.BlowerOnTime;
	LP_SET.stVentingParamArr[4].VAL:=stVentParam.SealingPDTLowMinTime;

END_IF;

IF ( LP_SET.UpdateFlag.bRegenerationParam=1) OR  (LP_SET.UpdateFlag.bFileReloadRun=1) THEN
	LP_SET.stRegenerationParamArr[1].VAL:= stRegenerationParam.RegenerationTimeDelay3   ;
	LP_SET.stRegenerationParamArr[2].VAL:=stRegenerationParam.RegenerationRunTime;
	LP_SET.stRegenerationParamArr[3].VAL:= stRegenerationParam.RegenerationPeriod ;
	LP_SET.stRegenerationParamArr[4].VAL:= stRegenerationParam.rChamberInletTempStable ;
	LP_SET.stRegenerationParamArr[5].VAL:= stRegenerationParam.rChamberInletTempStableLow ;
	LP_SET.stRegenerationParamArr[6].VAL:= stRegenerationParam.ChamberInletTempHighHour ;
	LP_SET.stRegenerationParamArr[7].VAL:= stRegenerationParam.ChamberOutletTempHighHour ;

END_IF;

IF ( LP_SET.UpdateFlag.bFlushingParam =1) OR  (LP_SET.UpdateFlag.bFileReloadRun=1) THEN

	LP_SET.stFlushingParamArr[1].VAL := stDosingReadyParam.NozzleCoolingTime   ;
	LP_SET.stFlushingParamArr[2].VAL := stDosingReadyParam.NozzlePurgingTime   ;
	LP_SET.stFlushingParamArr[3].VAL := stDosingParam.FlushingTimeDelay1   ;
	LP_SET.stFlushingParamArr[4].VAL := stDosingParam.FlushingTimeDelay2   ;
END_IF;


IF ( LP_SET.UpdateFlag.bCommonParam=1) OR (LP_SET.UpdateFlag.bFileReloadRun=1) THEN
	LP_SET.stCommonParamArr[1].VAL:=stStandbyHeatParam.FlowrateStableTimeDelay4Burner;
	LP_SET.stCommonParamArr[2].VAL:=stStandbyHeatParam.FlowrateStableDeviation4Burner;
	LP_SET.stCommonParamArr[3].VAL:=stStandbyHeatParam.rUDCinletTempMaxDeviation;
	LP_SET.stCommonParamArr[4].VAL:=stStandbyHeatParam.BurnerMaxRunTime4Alarm ;
	LP_SET.stCommonParamArr[5].VAL:= stStandbyHeatParam.rDiameter1;
	LP_SET.stCommonParamArr[6].VAL:= stStandbyHeatParam.rDiameter2;
	LP_SET.stCommonParamArr[7].VAL:=stSootBlowParam.SupplypumpNormalChangeoverHour;
	LP_SET.stCommonParamArr[8].VAL:=stSootBlowParam.SupplypumpNormalChangeoverMin;

(*rDiameter1:=0.6424; *)(*  Pipe inside dia*)
(*rDiameter2:=0.414; *)(*  Orificie hole dia*)
END_IF;


IF ( LP_SET.UpdateFlag.bDosingReadyParam=1) OR  (LP_SET.UpdateFlag.bFileReloadRun=1) THEN
	LP_SET.stDosingReadyParamArr[1].VAL:= stDosingReadyParam.UDCinletTempSetValue;
	LP_SET.stDosingReadyParamArr[2].VAL:=stDosingReadyParam.UDCoutletTempSetValue;
	LP_SET.stDosingReadyParamArr[3].VAL:=stDosingReadyParam.ChamberTempLowLimit;
	LP_SET.stDosingReadyParamArr[4].VAL:= stDosingReadyParam.rDosingReadyPIDsetPOSwEGB;
	LP_SET.stDosingReadyParamArr[5].VAL:=stDosingReadyParam.rDosingReadyPIDsetPOS;
	LP_SET.stDosingReadyParamArr[6].VAL:=stDosingReadyParam.rEngineLoadMinLimit;
	LP_SET.stDosingReadyParamArr[7].VAL:=stDosingReadyParam.rDosingSetpointMinLimit;

END_IF;

IF ( LP_SET.UpdateFlag.bSootBlowParam=1) OR (LP_SET.UpdateFlag.bFileReloadRun=1) THEN
	LP_SET.stSootBlowParamArr[1].VAL:= stSootBlowParam.SootBlowingSolVVCount   ;
	LP_SET.stSootBlowParamArr[2].VAL:=stSootBlowParam.NormalSootBlowFrequency;
	LP_SET.stSootBlowParamArr[3].VAL:=stSootBlowParam.AbnormalSootBlowFrequency   ;
	LP_SET.stSootBlowParamArr[4].VAL:=stSootBlowParam.rSootBlowingVVOnTime;
	LP_SET.stSootBlowParamArr[5].VAL:=stSootBlowParam.SootBlowingTimeDelay4;
	LP_SET.stSootBlowParamArr[6].VAL:=stSootBlowParam.SootBlowingTimeDelay3;
	LP_SET.stSootBlowParamArr[7].VAL:=stSootBlowParam.SootBlowingTimeDelay2;
END_IF;

IF (LP_SET.UpdateFlag.bBurnerSetPoint=1) OR  (LP_SET.UpdateFlag.bFileReloadRun=1) THEN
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
END_IF


IF ( LP_SET.UpdateFlag.bBlowerSetPoint=1) OR (LP_SET.UpdateFlag.bFileReloadRun=1) THEN
	LP_SET.BlowerSetPointArr[1].VAL:=rhmiCalParameter.BlowerReferenc4Venting;
	LP_SET.BlowerSetPointArr[2].VAL:=rhmiCalParameter.BlowerReferenc4Regeneration;
	LP_SET.BlowerSetPointArr[3].VAL:=rhmiCalParameter.BlowerReferenc4Dosing;
	LP_SET.BlowerSetPointArr[4].VAL:=rhmiCalParameter.BlowerReferenc4StandbyHeat;
	LP_SET.BlowerSetPointArr[5].VAL:=rhmiCalParameter.BlowerReferenc4Sealing;
END_IF;


IF ( LP_SET.UpdateFlag.bEGB_BV_PID_Gain =1) OR  (LP_SET.UpdateFlag.bFileReloadRun=1) THEN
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
END_IF;

IF ( LP_SET.UpdateFlag.bDosing_PID_Gain=1) OR  (LP_SET.UpdateFlag.bFileReloadRun=1) THEN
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
END_IF;

IF ( LP_SET.UpdateFlag.bBSV_PID_Gain=1) OR  (LP_SET.UpdateFlag.bFileReloadRun=1) THEN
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
END_IF;

IF ( LP_SET.UpdateFlag.bBlower_PDT_PID_Gain=1) OR  (LP_SET.UpdateFlag.bFileReloadRun=1) THEN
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
END_IF;

IF ( LP_SET.UpdateFlag.bBlower_Flow_PID_Gain=1) OR (LP_SET.UpdateFlag.bFileReloadRun=0) THEN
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
END_IF;

END_PROGRAM