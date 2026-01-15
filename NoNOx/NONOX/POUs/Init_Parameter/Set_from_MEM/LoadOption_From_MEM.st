PROGRAM LoadOption_From_MEM
(* $Id: FirstLoadParam.pou 2018-02-12 $
$ Only run one time at program start process   $
Description: Initialize system parameters range and description *)
VAR
END_VAR
	LP_SET.stSystemParam[1].VAL := 	stSystemParam.Data.0:= stSystemParam.Bits.MeScrEnable ;(* with ME SCR :=1, without :=0*)
	LP_SET.stSystemParam[2].VAL :=	stSystemParam.Data.1:=stSystemParam.Bits.MeScrType  ;(* 1=HP 0= LP  *)
	LP_SET.stSystemParam[3].VAL :=	stSystemParam.Data.2:=stSystemParam.Bits.GeScrEnable ;(* 1=Enable GE SCR, 0=Disable GE SCR *)
	LP_SET.stSystemParam[4].VAL :=	stSystemParam.Data.3:=stSystemParam.Bits.EnableSetValueFirstTime ; (*  1= Enable Set value First time, 0=Disable Set value First time, call data from memory*)
	LP_SET.stSystemParam[5].VAL :=	stSystemParam.Data.4:=stSystemParam.Bits.XFD_FAN ; (*  1= XFD Fan enable, blower remove*)
	LP_SET.stSystemParam[6].VAL :=	stSystemParam.Data.5:=stSystemParam.Bits.GeScrNo1Enable ; (*  1= Enable, 0= Disable *)
	LP_SET.stSystemParam[7].VAL :=	stSystemParam.Data.6:=stSystemParam.Bits.GeScrNo2Enable ; (*  1= Enable, 0= Disable *)
	LP_SET.stSystemParam[8].VAL :=	stSystemParam.Data.7:=stSystemParam.Bits.GeScrNo3Enable ; (*  1= Enable, 0= Disable *)
	LP_SET.stSystemParam[9].VAL :=	stSystemParam.Data.8:=stSystemParam.Bits.GeScrNo4Enable ; (*  1= Enable, 0= Disable *)
	LP_SET.stSystemParam[10].VAL :=	stSystemParam.Data.9:=stSystemParam.Bits.GeScrNo5Enable ; (*  1= Enable, 0= Disable *)
	LP_SET.stSystemParam[11].VAL :=	stSystemParam.Data.10:=stSystemParam.Bits.GeScrNo6Enable ; (*  1= Enable, 0= Disable *)
	LP_SET.stSystemParam[12].VAL :=	stSystemParam.Data.11:=stSystemParam.Bits.FactoryTestMode ; (*  1= Enable, 0= Disable *)
	LP_SET.stSystemParam[13].VAL :=	stSystemParam.Data.12:=stSystemParam.Bits.CommissioningMode ;(*   1= CommissioningMode*)
	LP_SET.stSystemParam[14].VAL :=	stSystemParam.Data.13:=stSystemParam.Bits.spare2 ;(*   1= With , 0= Without  *)
	LP_SET.stSystemParam[15].VAL :=	stSystemParam.Data.14:=stSystemParam.Bits.WithBurnerControl ;(*   1= With , 0= Without  *)
	LP_SET.stSystemParam[16].VAL :=	stSystemParam.Data.15:=stSystemParam.Bits.BurnerType ;(*   1= Plasma burner , 0= Duct burner  *)

	LP_SET.stControlParam[1].VAL :=		stControlParam.Data.0 :=stControlParam.Bits.WithEGB;
	LP_SET.stControlParam[2].VAL :=		stControlParam.Data.1 :=stControlParam.Bits.WINGDMANEngineMakerSelect;
	LP_SET.stControlParam[3].VAL :=		stControlParam.Data.2 :=stControlParam.Bits.UreaTankNo2;
	LP_SET.stControlParam[4].VAL :=		stControlParam.Data.3 :=stControlParam.Bits.MGOPumpNo2;
	LP_SET.stControlParam[5].VAL :=		stControlParam.Data.4 :=stControlParam.Bits.MGOPumpStartSigPulse;
	LP_SET.stControlParam[6].VAL :=		stControlParam.Data.5 :=stControlParam.Bits.RTVisOnTheLine;
	LP_SET.stControlParam[7].VAL :=		stControlParam.Data.6 :=stControlParam.Bits.DosingSafetyCheck;
	LP_SET.stControlParam[8].VAL :=		stControlParam.Data.7 :=stControlParam.Bits.WithNOxSensor;
	LP_SET.stControlParam[9].VAL :=		stControlParam.Data.8 :=stControlParam.Bits.ABSSelect;
	LP_SET.stControlParam[10].VAL :=	stControlParam.Data.9 :=stControlParam.Bits.BurnerFOEnable;
	LP_SET.stControlParam[11].VAL :=	stControlParam.Data.10 :=stControlParam.Bits.HiLS_Operation;
	LP_SET.stControlParam[12].VAL :=	stControlParam.Data.11 :=stControlParam.Bits.VentingManual;
	LP_SET.stControlParam[13].VAL :=	stControlParam.Data.12 :=stControlParam.Bits.ChamberShutdownDelayOff;
	LP_SET.stControlParam[14].VAL :=	stControlParam.Data.13 :=stControlParam.Bits.SiLS_Operation;
	LP_SET.stControlParam[15].VAL :=	stControlParam.Data.14 :=stControlParam.Bits.SealingBlowerEnable;
	LP_SET.stControlParam[16].VAL :=	stControlParam.Data.15 :=stControlParam.Bits.EngineTypeWINGD;
END_PROGRAM