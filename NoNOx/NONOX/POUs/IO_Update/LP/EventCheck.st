PROGRAM EventCheck
(* $Id: EventCheck.st 2018-01-09 hhi\yb.Kim $

Description: Check Input, out put event for modbus *)
VAR


	ReducingAgentAllowedOn:CheckRising;
	ReducingAgentAllowedOff:CheckFalling;
	EngageSCROn:CheckRising;
	EngageSCROff:CheckFalling;
	
	RegenerationStart:CheckRising;
	RegenerationStop:CheckFalling;
	RegenerationStop2:CheckRising;
	
	StandbyHeatStart:CheckRising;
	StandbyHeatStop:CheckFalling;
	StandbyHeatStop2:CheckRising;

	SCRControlAuto:CheckRising;
	SCRControlManual:CheckFalling;

	BlowerRunning:CheckRising;
	BlowerStop:CheckFalling;
	BlowerReadyOn:CheckRising;
	BlowerReadyOff:CheckFalling;
	BlowerAlarmOn:CheckRising;
	BlowerAlarmOff:CheckFalling;
	
	BlowerAllowedOn:CheckRising;
	BlowerAllowedOff:CheckFalling;
	
	BurnerRunning:CheckRising;
	BurnerStop:CheckFalling;
	
	BurnerAllowedOn:CheckRising;
	BurnerAllowedOff:CheckFalling;
	
	BurnerReadyOn:CheckRising;
	BurnerReadyOff:CheckFalling;
	BurnerAlarmOn:CheckRising;
	BurnerAlarmOff:CheckFalling;
	
	MERunning:CheckRising;
	MEStop:CheckFalling;
	
	SUPPLYAutoSelect:CheckRising;
	SUPPLYManualSelect:CheckFalling;   
	
	No1SupplyPumpRemote:CheckRising;
	No1SupplyPumpLocal:CheckFalling;
	No1SupplyPumpRun:CheckRising;
	No1SupplyPumpStop:CheckFalling;
	
	No2SupplyPumpRemote:CheckRising;
	No2SupplyPumpLocal:CheckFalling;
	No2SupplyPumpRun:CheckRising;
	No2SupplyPumpStop:CheckFalling;
	
	DosingSystemReadyOn:CheckRising;
	DosingSystemReadyOff:CheckFalling;
	ValveSystemReadyOn:CheckRising;
	ValveSystemReadyOff:CheckFalling;
	AllFlowThroughSCROn:CheckRising;
	AllFlowThroughSCROff:CheckFalling;
	
	ReducingAgentInjAvailableOn:CheckRising;
	ReducingAgentInjAvailableOff:CheckFalling;

	SupplyUreaInletPDSOn:CheckRising;
(*	SupplyUreaInletPDSOff:CheckFalling;  *)
	
	LowSulfurSuppliedOn:CheckRising;
	LowSulfurSuppliedOff:CheckFalling;

	DosingUreaInletSolOn:CheckRising;
	DosingUreaInletSolOff:CheckFalling;
	DosingPurgingSolOn:CheckRising;
	DosingPurgingSolOff:CheckFalling;
	DosingAirInletSolOn:CheckRising;
	DosingAirInletSolOff:CheckFalling;	
	FlushingOn:CheckRising;
	FlushingOff:CheckFalling;	
	
	CoolingOn:CheckRising;
	CoolingOff:CheckFalling;

	CmnAlarmOff:CheckRising;
	CmnAlarmOn:CheckFalling;

	ASVOpen:CheckRising;
	ASVClose:CheckRising;
	BTVOpen:CheckRising;
	BTVClose:CheckRising;
	RSVOpen:CheckRising;
	RSVClose:CheckRising;
	RBVOpen:CheckRising;
	RBVClose:CheckRising;
	EGB_SVOpen:CheckRising;
	EGB_SVClose:CheckRising;
	
(*	BurnerAllowFalling:TOF;
	BurnerAllowFallingDelay:BOOL;

	FOStopCheck:CheckRising;
	FOStopFlag:BOOL;  *)	
END_VAR
ReducingAgentAllowedOn(CLK := ercs.iReducingAgentAllowed, Q=> eventList0.Bits.ReducingAgentOn);

ReducingAgentAllowedOff(CLK := ercs.iReducingAgentAllowed, Q=> eventList0.Bits.ReducingAgentOff);

EngageSCROn(CLK :=  ercs.iEngageSCR, Q=> eventList0.Bits.EngageSCROn);

EngageSCROff(CLK :=  ercs.iEngageSCR, Q=> eventList0.Bits.EngageSCROff);

RegenerationStart(CLK :=  DO_2.Bits.RegenerationRunning, Q=> eventList0.Bits.RegenerationStart);
RegenerationStop2(CLK :=  ams.iRegenerationStop, Q=> eventList0.Bits.RegenerationStop);
(*RegenerationStop(CLK :=  DO_2.Bits.RegenerationRunning, Q=> eventList0.Bits.RegenerationStop);*)


StandbyHeatStart(CLK :=  DO_2.Bits.StandbyHeatRunning, Q=> eventList0.Bits.StandbyHeatStart);
StandbyHeatStop2(CLK :=  ams.iStandbyHeatStop, Q=> eventList0.Bits.StandbyHeatStop);
(*StandbyHeatStop(CLK :=  DO_2.Bits.StandbyHeatRunning, Q=> eventList0.Bits.StandbyHeatStop);*)


SCRControlAuto(CLK :=  DI_3.Bits.SCRControlAuto, Q=> eventList0.Bits.SCRControlAutoSelect );

SCRControlManual(CLK :=  DI_3.Bits.SCRControlAuto, Q=> eventList0.Bits.SCRControlManualSelect);

BlowerRunning(CLK :=  DI_2.Bits.BlowerRunning,Q=> eventList2.Bits.BlowingRunning );
IF ( ioFault2.Bits.BlowerCommonAlarm=1) AND ( DI_2.Bits.BlowerRunning=1) THEN
	ioFault2.Data.15:= ioFault2.Bits.BlowerCommonAlarm:=0;

END_IF

BlowerStop(CLK :=  DI_2.Bits.BlowerRunning,Q=> eventList2.Bits.BlowingStop);


BlowerReadyOn(CLK :=  DI_2.Bits.BlowerReady,Q=> eventList2.Bits.BlowerReadyOn );

BlowerReadyOff(CLK :=  DI_2.Bits.BlowerReady, Q=> eventList2.Bits.BlowerReadyOff);
(* // modified AT 2018.01.12. FOR safety rule , N.O --> N.C  *)
(* //BlowerAlarmOn(CLK :=  DI_2.Bits.BlowerCommonAlarm,Q=> eventList2.Bits.BlowerAlarmOn ); *)
(*  *)
(* //BlowerAlarmOff(CLK :=  DI_2.Bits.BlowerCommonAlarm, Q=> eventList2.Bits.BlowerAlarmOff); *)

BlowerAlarmOn(CLK :=  DI_2.Bits.BlowerCommonAlarm,Q=> eventList2.Bits.BlowerAlarmOff );

BlowerAlarmOff(CLK :=  DI_2.Bits.BlowerCommonAlarm, Q=> eventList2.Bits.BlowerAlarmOn);


BlowerAllowedOn(CLK :=  DO_1.Bits.BlowerAllowed,Q=> eventList4.Bits.BlowerAllowedOn );
BlowerAllowedOff(CLK :=  DO_1.Bits.BlowerAllowed, Q=> eventList4.Bits.BlowerAllowedOff);

BurnerAllowedOn(CLK :=  DO_1.Bits.BurnerAllowed,Q=> eventList4.Bits.BurnerAllowedOn );
BurnerAllowedOff(CLK :=  DO_1.Bits.BurnerAllowed, Q=> eventList4.Bits.BurnerAllowedOff);


BurnerRunning(CLK :=  DI_2.Bits.BurnerRunning,Q=> eventList2.Bits.BurnerRunning );
BurnerStop(CLK :=  DI_2.Bits.BurnerRunning, Q=> eventList2.Bits.BurnerStop);

BurnerReadyOn(CLK :=  DI_2.Bits.BurnerReady,Q=> eventList2.Bits.BurnerReadyOn );
BurnerReadyOff(CLK :=  DI_2.Bits.BurnerReady, Q=> eventList2.Bits.BurnerReadyOff);
(* // modified AT 2018.01.12. FOR safety rule , N.O --> N.C  *)

BurnerAlarmOn(CLK :=  DI_2.Bits.BurnerCommonAlarm,Q=> eventList2.Bits.BurnerMajorAlarmOff );
BurnerAlarmOff(CLK :=  DI_2.Bits.BurnerCommonAlarm, Q=> eventList2.Bits.BurnerMajorAlarmOn);
BurnerAlarmOn(CLK :=  DI_2.Bits.BurnerMinorAlarm,Q=> eventList7.Bits.BurnerMinorAlarmOff );
BurnerAlarmOff(CLK :=  DI_2.Bits.BurnerMinorAlarm, Q=> eventList7.Bits.BurnerMinorAlarmOn);

MERunning(CLK :=  DI_0.Bits.ME_Running ,Q=> eventList2.Bits.MainEngineRunning);

MEStop(CLK :=  DI_0.Bits.ME_Running,Q=> eventList2.Bits.MainEngineStop);

SUPPLYAutoSelect(CLK :=  manMode1.Bits.Suppply_Automode,Q=> eventList0.Bits.SUPPLYAutoSelect );

SUPPLYManualSelect(CLK :=  manMode1.Bits.Suppply_Automode, Q=> eventList0.Bits.SUPPLYManualSelect );

No1SupplyPumpRemote(CLK :=  SupplyStarter.iNo1SupplyPumpRemote,Q=> eventList1.Bits.No1SupplyPumpRemoteOn );

No1SupplyPumpLocal(CLK :=  SupplyStarter.iNo1SupplyPumpRemote, Q=> eventList1.Bits.No1SupplyPumpRemoteOff );

No2SupplyPumpRemote(CLK :=  SupplyStarter.iNo2SupplyPumpRemote,Q=> eventList1.Bits.No2SupplyPumpRemoteOn );

No2SupplyPumpLocal(CLK :=  SupplyStarter.iNo2SupplyPumpRemote, Q=> eventList1.Bits.No2SupplyPumpRemoteOff );

No1SupplyPumpRun(CLK :=  SupplyStarter.iNo1SupplyPumpRunning,Q=> eventList1.Bits.No1SupplyPumpRun );

No1SupplyPumpStop(CLK :=  SupplyStarter.iNo1SupplyPumpRunning, Q=> eventList1.Bits.No1SupplyPumpStop );

No2SupplyPumpRun(CLK :=  SupplyStarter.iNo2SupplyPumpRunning,Q=> eventList1.Bits.No2SupplyPumpRun );

No2SupplyPumpStop(CLK :=  SupplyStarter.iNo2SupplyPumpRunning, Q=> eventList1.Bits.No2SupplyPumpStop );

DosingSystemReadyOn(CLK :=  DO_0.Bits.Dosing_Ready,Q=> eventList0.Bits.DosingSystemReadyOn );

DosingSystemReadyOff(CLK :=  DO_0.Bits.Dosing_Ready, Q=> eventList0.Bits.DosingSystemReadyOff );

ValveSystemReadyOn(CLK :=  DO_0.Bits.Dosing_Ready,Q=> eventList0.Bits.ValveSystemReadyOn);

ValveSystemReadyOff(CLK :=  DO_0.Bits.Dosing_Ready, Q=> eventList0.Bits.ValveSystemReadyOff );

AllFlowThroughSCROn(CLK :=  DO_0.Bits.AllFlowSCR,Q=> eventList1.Bits.AllFlowThroughSCROn);

AllFlowThroughSCROff(CLK :=  DO_0.Bits.AllFlowSCR, Q=> eventList1.Bits.AllFlowThroughSCROff );

ReducingAgentInjAvailableOn(CLK :=  DO_0.Bits.ReducingAgentInjAvailable,Q=> eventList1.Bits.ReducingAgentInjAvailableOn);

ReducingAgentInjAvailableOff(CLK :=  DO_0.Bits.ReducingAgentInjAvailable, Q=> eventList1.Bits.ReducingAgentInjAvailableOff );


SupplyUreaInletPDSOn(CLK :=  diSupplyUreaInletPDS ,Q=> eventList2.Bits.SupplyUreaInletPDSOn);

SupplyUreaInletPDSOn(CLK :=  diSupplyUreaInletPDS , Q=> eventList2.Bits.SupplyUreaInletPDSOff );

LowSulfurSuppliedOn(CLK :=  DI_0.Bits.LowSulfurSupplied,Q=> eventList1.Bits.LowSulfurSuppliedOn);

LowSulfurSuppliedOff(CLK :=  DI_0.Bits.LowSulfurSupplied, Q=> eventList1.Bits.LowSulfurSuppliedOff );


DosingUreaInletSolOn(CLK :=  DO_1.Bits.DosingUreaInletSolVV ,Q=> eventList4.Bits.DosingUreaInletSolOn);
DosingUreaInletSolOff(CLK :=  DO_1.Bits.DosingUreaInletSolVV, Q=> eventList4.Bits.DosingUreaInletSolOff );
DosingPurgingSolOn(CLK :=  DO_1.Bits.DosingPurgingSolVV,Q=> eventList4.Bits.DosingPurgingSolOn);
DosingPurgingSolOff(CLK :=  DO_1.Bits.DosingPurgingSolVV, Q=> eventList4.Bits.DosingPurgingSolOff );
DosingAirInletSolOn(CLK :=  DO_1.Bits.DosingAirInletSolVV,Q=> eventList4.Bits.DosingAirInletSolOn);
DosingAirInletSolOff(CLK :=  DO_1.Bits.DosingAirInletSolVV, Q=> eventList4.Bits.DosingAirInletSolOff );


FlushingOn(CLK :=  DO_0.Bits.Dosing_FlushSeqRun,Q=> eventList4.Bits.FlushingOn);
FlushingOff(CLK :=  DO_0.Bits.Dosing_FlushSeqRun, Q=> eventList4.Bits.FlushingOff );

CoolingOn(CLK :=  bCoolingEnabled,Q=> eventList4.Bits.CoolingOn);
CoolingOff(CLK :=  bCoolingEnabled, Q=> eventList4.Bits.CoolingOff );

CmnAlarmOff(CLK :=  DO_2.Bits.SCRCommonAlarm,Q=> eventList1.Bits.CmnAlarmOff);
CmnAlarmOn(CLK :=  DO_2.Bits.SCRCommonAlarm, Q=> eventList1.Bits.CmnAlarmOn );

(* // DO_0.Bits.Dosing_FlushSeqRun *)
ASVOpen(CLK :=  DI_0.Bits.ASV_Open,Q=> eventList3.Bits.ASVOpen);
ASVClose(CLK :=  DI_0.Bits.ASV_Close,Q=> eventList3.Bits.ASVClose);

BTVOpen(CLK :=  DI_0.Bits.BTV_Open,Q=> eventList3.Bits.BTVOpen);
BTVClose(CLK :=  DI_0.Bits.BTV_Close,Q=> eventList3.Bits.BTVClose);

RSVOpen(CLK :=  DI_0.Bits.RSV_Open,Q=> eventList3.Bits.RSVOpen);
RSVClose(CLK :=  DI_0.Bits.RSV_Close,Q=> eventList3.Bits.RSVClose);

RBVOpen(CLK :=  DI_0.Bits.RBV_Open,Q=> eventList3.Bits.RBVOpen);
RBVClose(CLK :=  DI_0.Bits.RBV_Close,Q=> eventList3.Bits.RBVClose);

EGB_SVOpen(CLK :=  DI_0.Bits.EGB_SV_Open,Q=> eventList3.Bits.EGB_SVOpen);
EGB_SVClose(CLK :=  DI_0.Bits.EGB_SV_Close,Q=> eventList3.Bits.EGB_SVClose);
(* BurnerAllowFalling(IN:=  DO_1.Bits.BurnerAllowed,PT:=PT3M,Q=>BurnerAllowFallingDelay,ET=>ET); *)
(*  *)
(* FOStopCheck(CLK:=NOT(BurnerAllowFallingDelay),Q=>FOStopFlag); *)
(* IF (FOStopFlag) THEN *)
(*	IF (  DO_1.Bits.BurnerAllowed=0) THEN  *)
(*		 BurnerFORunStop :=0;   *)
(*	END_IF;  *)
(* END_IF *)
END_PROGRAM