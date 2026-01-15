PROGRAM FirstLoadOption_for_131010
(* $Id: FirstLoadParam.pou 2018-02-12 $
$ Only run one time at program start process   $
Description: Initialize system parameters range and description *)
VAR
END_VAR
	(*Setting>controller>system parameter LP and HP*)
(*Setting>> PLC controller >> system*)
	LP_SET.stSystemParam[1].VAL :=1; (*  1= Enable M/E SCR, 0=Disable M/E SCR*)
	LP_SET.stSystemParam[2].VAL :=0; (*  1= HP SCR, 0= LP SCR *)
	LP_SET.stSystemParam[3].VAL :=0; (*  1= Enable G/E SCR, 0=Disable G/E SCR*)
	LP_SET.stSystemParam[4].VAL :=0; (*  1= with bypass , 0 = without bypass*)
	LP_SET.stSystemParam[5].VAL :=0; (*  1= Enable NOx sensor, 0=Disable NOx sensor*)
	LP_SET.stSystemParam[6].VAL :=0; (*  1= Enable G/E SCR, 0=Disable G/E SCR*)
	LP_SET.stSystemParam[7].VAL :=0; (*  1= Enable G/E SCR, 0=Disable G/E SCR*)
	LP_SET.stSystemParam[8].VAL :=0; (*  1= Enable G/E SCR, 0=Disable G/E SCR*)
	LP_SET.stSystemParam[9].VAL :=0; (*  1= Enable G/E SCR, 0=Disable G/E SCR*)
	LP_SET.stSystemParam[10].VAL :=0; (*  1= Enable G/E SCR, 0=Disable G/E SCR*)
	LP_SET.stSystemParam[11].VAL :=0; (*  1= Enable G/E SCR, 0=Disable G/E SCR*)
	LP_SET.stSystemParam[12].VAL :=0; (*  1= Enable G/E SCR, 0=Disable G/E SCR*)
	LP_SET.stSystemParam[13].VAL :=0; (*  1= Enable CommissioningMode*)
	LP_SET.stSystemParam[14].VAL :=0; (*  1= Enable Bypass VV, 0=Disable Bypass VV*)
	LP_SET.stSystemParam[15].VAL :=0; (*  1= Enable Burner control, 0=Disable Burner control*)
	LP_SET.stSystemParam[16].VAL :=0; (*  1= Plazma Burner, 0=Duct Burner*)

	stSystemParam.Data.0:= stSystemParam.Bits.MeScrEnable 		:=LP_SET.stSystemParam[1].VAL;
	stSystemParam.Data.1:=stSystemParam.Bits.MeScrType  		:=LP_SET.stSystemParam[2].VAL;
	stSystemParam.Data.2:=stSystemParam.Bits.GeScrEnable 		:=LP_SET.stSystemParam[3].VAL;
	stSystemParam.Data.3:=stSystemParam.Bits.EnableSetValueFirstTime 		:=LP_SET.stSystemParam[4].VAL;
	stSystemParam.Data.4:=stSystemParam.Bits.XFD_FAN 			:=LP_SET.stSystemParam[5].VAL;
	stSystemParam.Data.5:=stSystemParam.Bits.GeScrNo1Enable 	:=LP_SET.stSystemParam[6].VAL;
	stSystemParam.Data.6:=stSystemParam.Bits.GeScrNo2Enable 	:=LP_SET.stSystemParam[7].VAL;
	stSystemParam.Data.7:=stSystemParam.Bits.GeScrNo3Enable 	:=LP_SET.stSystemParam[8].VAL;
	stSystemParam.Data.8:=stSystemParam.Bits.GeScrNo4Enable 	:=LP_SET.stSystemParam[9].VAL;
	stSystemParam.Data.9:=stSystemParam.Bits.GeScrNo5Enable 	:=LP_SET.stSystemParam[10].VAL;
	stSystemParam.Data.10:=stSystemParam.Bits.GeScrNo6Enable 	:=LP_SET.stSystemParam[11].VAL;
	stSystemParam.Data.11:=stSystemParam.Bits.FactoryTestMode 	:=LP_SET.stSystemParam[12].VAL;
	stSystemParam.Data.12:=stSystemParam.Bits.CommissioningMode 	:=LP_SET.stSystemParam[13].VAL;
	stSystemParam.Data.13:=stSystemParam.Bits.spare2 	:=LP_SET.stSystemParam[14].VAL;
	stSystemParam.Data.14:=stSystemParam.Bits.WithBurnerControl :=LP_SET.stSystemParam[15].VAL;
	stSystemParam.Data.15:=stSystemParam.Bits.BurnerType 		:=LP_SET.stSystemParam[16].VAL;

(*Setting>> PLC controller >> Main engine*)
	LP_SET.stControlParam[1].VAL :=1; (*  1= with EGB*)
	LP_SET.stControlParam[2].VAL :=0; (* 1= WINGD, 0=MAN   *)
	LP_SET.stControlParam[3].VAL :=0; (*  1=NO2 urea storage tank used*)
	LP_SET.stControlParam[4].VAL :=0; (*  1= No2 MGO pump used*)
	LP_SET.stControlParam[5].VAL :=1; (*  1= Burner FO run signal pulse*)
	LP_SET.stControlParam[6].VAL :=0; (*  1= RTV line seperated*)
	LP_SET.stControlParam[7].VAL :=0; (*  1= Dosing manual mode*)
	LP_SET.stControlParam[8].VAL :=1; (*  1= with nox sensor*)
	LP_SET.stControlParam[9].VAL :=0; (*  1= ABS 0=ABS off select*)
	LP_SET.stControlParam[10].VAL :=0; (*  1= Burner FO enable*)
	LP_SET.stControlParam[11].VAL :=0; (*  1= Hils mode*)
	LP_SET.stControlParam[12].VAL :=0; (*  1= Auto venting mode*)
	LP_SET.stControlParam[13].VAL :=0; (*  1= Chamber Shutdown Delay Off *)
	LP_SET.stControlParam[14].VAL :=0; (*  1= Sile mode*)
	LP_SET.stControlParam[15].VAL :=1; (*  1= Blower continue run for sealing*)
	LP_SET.stControlParam[16].VAL :=0; (*  1= ?*)

	stControlParam.Data.0 :=stControlParam.Bits.WithEGB						:=LP_SET.stControlParam[1].VAL;
	stControlParam.Data.1 :=stControlParam.Bits.WINGDMANEngineMakerSelect	:=LP_SET.stControlParam[2].VAL;
	stControlParam.Data.2 :=stControlParam.Bits.UreaTankNo2					:=LP_SET.stControlParam[3].VAL;
	stControlParam.Data.3 :=stControlParam.Bits.MGOPumpNo2					:=LP_SET.stControlParam[4].VAL;
	stControlParam.Data.4 :=stControlParam.Bits.MGOPumpStartSigPulse		:=LP_SET.stControlParam[5].VAL;
	stControlParam.Data.5 :=stControlParam.Bits.RTVisOnTheLine				:=LP_SET.stControlParam[6].VAL;
	stControlParam.Data.6 :=stControlParam.Bits.DosingSafetyCheck			:=LP_SET.stControlParam[7].VAL;
	stControlParam.Data.7 :=stControlParam.Bits.WithNOxSensor				:=LP_SET.stControlParam[8].VAL;
	stControlParam.Data.8 :=stControlParam.Bits.ABSSelect					:=LP_SET.stControlParam[9].VAL;
	stControlParam.Data.9 :=stControlParam.Bits.BurnerFOEnable				:=LP_SET.stControlParam[10].VAL;
	stControlParam.Data.10 :=stControlParam.Bits.HiLS_Operation				:=LP_SET.stControlParam[11].VAL;
	stControlParam.Data.11 :=stControlParam.Bits.VentingManual				:=LP_SET.stControlParam[12].VAL;
	stControlParam.Data.12 :=stControlParam.Bits.ChamberShutdownDelayOff	:=LP_SET.stControlParam[13].VAL;
	stControlParam.Data.13 :=stControlParam.Bits.SiLS_Operation				:=LP_SET.stControlParam[14].VAL;
	stControlParam.Data.14 :=stControlParam.Bits.SealingBlowerEnable		:=LP_SET.stControlParam[15].VAL;
	stControlParam.Data.15 :=stControlParam.Bits.EngineTypeWINGD 			:=LP_SET.stControlParam[16].VAL;

(*Setting>> PLC controller >> GE no1 engine*)

(*Ge_stSettingParamArr[1]*)
END_PROGRAM