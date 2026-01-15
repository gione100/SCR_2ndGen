PROGRAM Convert_EventBit2Word
VAR

END_VAR
(*	eventList0 AT %MW349:EVENTLIST_UC0; *)
(*	eventList1 AT %MW350:EVENTLIST_UC1; *)
(*	eventList2 AT %MW351:EVENTLIST_UC2; *)
(*	eventList3 AT %MW352:EVENTLIST_UC3; *)
(*	eventList4 AT %MW353:EVENTLIST_UC4; *)
(*	eventList5 AT %MW354:EVENTLIST_UC5; *)
(*	eventList6 AT %MW355:EVENTLIST_UC6; *)

eventList0.Data.0 := eventList0.Bits.ReducingAgentOn ;  (* ReducingAgentOn :=1, Manual :=0*)
eventList0.Data.1 := eventList0.Bits.ReducingAgentOff ;
eventList0.Data.2 := eventList0.Bits.EngageSCROn ;
eventList0.Data.3 := eventList0.Bits.EngageSCROff ;
eventList0.Data.4 := eventList0.Bits.RegenerationStart ;
eventList0.Data.5 := eventList0.Bits.RegenerationStop ;
eventList0.Data.6 := eventList0.Bits.StandbyHeatStart ;
eventList0.Data.7 := eventList0.Bits.StandbyHeatStop ;
eventList0.Data.8 := eventList0.Bits.DosingSystemReadyOn ;
eventList0.Data.9:= eventList0.Bits.DosingSystemReadyOff ;
eventList0.Data.10 := eventList0.Bits.ValveSystemReadyOn ;
eventList0.Data.11 := eventList0.Bits.ValveSystemReadyOff ;
eventList0.Data.12 := eventList0.Bits.SCRControlAutoSelect ;
eventList0.Data.13 := eventList0.Bits.SCRControlManualSelect ;
eventList0.Data.14 := eventList0.Bits.SUPPLYAutoSelect ;
eventList0.Data.15 := eventList0.Bits.SUPPLYManualSelect ; 


eventList1.Data.0 := eventList1.Bits.AllFlowThroughSCROn ;  (* ReducingAgentOn :=1, Manual :=0*)
eventList1.Data.1 := eventList1.Bits.AllFlowThroughSCROff ;
eventList1.Data.2 := eventList1.Bits.No1SupplyPumpRemoteOn ;
eventList1.Data.3 := eventList1.Bits.No1SupplyPumpRemoteOff ;
eventList1.Data.4 := eventList1.Bits.No2SupplyPumpRemoteOn ;
eventList1.Data.5 := eventList1.Bits.No2SupplyPumpRemoteOff ;
eventList1.Data.6 := eventList1.Bits.No1SupplyPumpRun ;
eventList1.Data.7 := eventList1.Bits.No1SupplyPumpStop ;
eventList1.Data.8 := eventList1.Bits.No2SupplyPumpRun ;
eventList1.Data.9 := eventList1.Bits.No2SupplyPumpStop ;
eventList1.Data.10 := eventList1.Bits.ReducingAgentInjAvailableOn ;
eventList1.Data.11 := eventList1.Bits.ReducingAgentInjAvailableOff ;
eventList1.Data.12 := eventList1.Bits.LowSulfurSuppliedOn ;
eventList1.Data.13 := eventList1.Bits.LowSulfurSuppliedOff ;
eventList1.Data.14 := eventList1.Bits.CmnAlarmOn  ;
eventList1.Data.15 := eventList1.Bits.CmnAlarmOff;


eventList2.Data.0 := eventList2.Bits.MainEngineRunning ;  (* ReducingAgentOn :=1, Manual :=0*)
eventList2.Data.1 := eventList2.Bits.MainEngineStop ;
eventList2.Data.2 := eventList2.Bits.BurnerRunning ;
eventList2.Data.3 := eventList2.Bits.BurnerStop ;
eventList2.Data.4 := eventList2.Bits.BlowingRunning ;
eventList2.Data.5 := eventList2.Bits.BlowingStop ;
eventList2.Data.6 := eventList2.Bits.BurnerReadyOn ;
eventList2.Data.7 := eventList2.Bits.BurnerReadyOff ;
eventList2.Data.8 := eventList2.Bits.BlowerReadyOn ;
eventList2.Data.9 := eventList2.Bits.BlowerReadyOff ;
eventList2.Data.10 := eventList2.Bits.BurnerMajorAlarmOn ;
eventList2.Data.11 := eventList2.Bits.BurnerMajorAlarmOff ;
eventList2.Data.12 := eventList2.Bits.BlowerAlarmOn ;
eventList2.Data.13 := eventList2.Bits.BlowerAlarmOff ;
eventList2.Data.14 := eventList2.Bits.SupplyUreaInletPDSOn ;
eventList2.Data.15 := eventList2.Bits.SupplyUreaInletPDSOff ;

eventList3.Data.0 := eventList3.Bits.ASVOpen ;  (* ReducingAgentOn :=1, Manual :=0*)
eventList3.Data.1 := eventList3.Bits.ASVClose ;
eventList3.Data.2 := eventList3.Bits.BTVOpen ;  (* ReducingAgentOn :=1, Manual :=0*)
eventList3.Data.3 := eventList3.Bits.BTVClose ;
eventList3.Data.4 := eventList3.Bits.RSVOpen ;  (* ReducingAgentOn :=1, Manual :=0*)
eventList3.Data.5 := eventList3.Bits.RSVClose ;
eventList3.Data.6 := eventList3.Bits.RBVOpen ;  (* ReducingAgentOn :=1, Manual :=0*)
eventList3.Data.7 := eventList3.Bits.RBVClose ;
eventList3.Data.8 := eventList3.Bits.EGB_SVOpen ;  (* ReducingAgentOn :=1, Manual :=0*)
eventList3.Data.9 := eventList3.Bits.EGB_SVClose ;
eventList3.Data.10 := eventList3.Bits.RTVFullOpen ;  (* ReducingAgentOn :=1, Manual :=0*)
eventList3.Data.11 := eventList3.Bits.RTVFullClose ;
eventList3.Data.12 := eventList3.Bits.BSVFullOpen ;  (* ReducingAgentOn :=1, Manual :=0*)
eventList3.Data.13 := eventList3.Bits.BSVFullClose ;
eventList3.Data.14 := eventList3.Bits.EGB_BVFullOpen ;  (* ReducingAgentOn :=1, Manual :=0*)
eventList3.Data.15 := eventList3.Bits.EGB_BVFullClose ;


eventList4.Data.0 := eventList4.Bits.DosingUreaInletSolOn ;  (* ReducingAgentOn :=1, Manual :=0*)
eventList4.Data.1 := eventList4.Bits.DosingUreaInletSolOff ;
eventList4.Data.2 := eventList4.Bits.DosingPurgingSolOn ;  (* ReducingAgentOn :=1, Manual :=0*)
eventList4.Data.3 := eventList4.Bits.DosingPurgingSolOff ;
eventList4.Data.4 := eventList4.Bits.DosingAirInletSolOn ;  (* ReducingAgentOn :=1, Manual :=0*)
eventList4.Data.5 := eventList4.Bits.DosingAirInletSolOff ;
eventList4.Data.6 := eventList4.Bits.CoolingOn ;  (* ReducingAgentOn :=1, Manual :=0*)
eventList4.Data.7 := eventList4.Bits.CoolingOff ;
eventList4.Data.8 := eventList4.Bits.FlushingOn ;  (* ReducingAgentOn :=1, Manual :=0*)
eventList4.Data.9 := eventList4.Bits.FlushingOff ;
eventList4.Data.10 := eventList4.Bits.BlowerAllowedOn ;  (* ReducingAgentOn :=1, Manual :=0*)
eventList4.Data.11 := eventList4.Bits.BlowerAllowedOff ;
eventList4.Data.12 := eventList4.Bits.BurnerAllowedOn ;  (* ReducingAgentOn :=1, Manual :=0*)
eventList4.Data.13 := eventList4.Bits.BurnerAllowedOff ;
eventList4.Data.14 := eventList4.Bits.StandbyHeatReady ;  (* ReducingAgentOn :=1, Manual :=0*)
eventList4.Data.15 := eventList4.Bits.StandbyHeatRunning ;


eventList5.Data.0 := eventList5.Bits.BlowerNo1SolVV :=LP.Blower_No1_Sol_VV.AV;
eventList5.Data.1 := eventList5.Bits.BlowerNo2SolVV :=LP.Blower_No2_Sol_VV.AV;
eventList5.Data.2 := eventList5.Bits.BlowerNo3SolVV :=LP.Blower_No3_Sol_VV.AV;
eventList5.Data.3 := eventList5.Bits.BlowerNo4SolVV :=LP.Blower_No4_Sol_VV.AV;
eventList5.Data.4 := eventList5.Bits.BlowerNo5SolVV :=LP.Blower_No5_Sol_VV.AV;
eventList5.Data.5 := eventList5.Bits.BlowerNo6SolVV :=LP.Blower_No6_Sol_VV.AV;
eventList5.Data.6 := eventList5.Bits.BlowerNo7SolVV :=LP.Blower_No7_Sol_VV.AV;
eventList5.Data.7 := eventList5.Bits.BlowerNo8SolVV :=LP.Blower_No8_Sol_VV.AV;
eventList5.Data.8 := eventList5.Bits.BlowerNo9SolVV :=LP.Blower_No9_Sol_VV.AV;
eventList5.Data.9 := eventList5.Bits.BlowerNo10SolVV :=LP.Blower_No10_Sol_VV.AV;
eventList5.Data.10 := eventList5.Bits.BlowerNo11SolVV :=LP.Blower_No11_Sol_VV.AV;
eventList5.Data.11 := eventList5.Bits.BlowerNo12SolVV :=LP.Blower_No12_Sol_VV.AV;
eventList5.Data.12 := eventList5.Bits.BlowerNo13SolVV :=LP.Blower_No13_Sol_VV.AV;
eventList5.Data.13 := eventList5.Bits.BlowerNo14SolVV :=LP.Blower_No14_Sol_VV.AV;
eventList5.Data.14 := eventList5.Bits.BlowerNo15SolVV :=LP.Blower_No15_Sol_VV.AV;
eventList5.Data.15 := eventList5.Bits.BlowerNo16SolVV :=LP.Blower_No16_Sol_VV.AV;

eventList6.Data.0 := eventList6.Bits.BlowerNo17SolVV :=LP.Blower_No17_Sol_VV.AV;
eventList6.Data.1 := eventList6.Bits.BlowerNo18SolVV :=LP.Blower_No18_Sol_VV.AV;
eventList6.Data.2 := eventList6.Bits.BlowerNo19SolVV :=LP.Blower_No19_Sol_VV.AV;
eventList6.Data.3 := eventList6.Bits.BlowerNo20SolVV :=LP.Blower_No20_Sol_VV.AV;
eventList6.Data.4 := eventList6.Bits.BlowerNo21SolVV :=LP.Blower_No21_Sol_VV.AV;
eventList6.Data.5 := eventList6.Bits.BlowerNo22SolVV :=LP.Blower_No22_Sol_VV.AV;
eventList6.Data.6 := eventList6.Bits.BlowerNo23SolVV :=LP.Blower_No23_Sol_VV.AV;
eventList6.Data.7 := eventList6.Bits.BlowerNo24SolVV :=LP.Blower_No24_Sol_VV.AV;
eventList6.Data.8 := eventList6.Bits.BlowerNo25SolVV :=LP.Blower_No25_Sol_VV.AV;
eventList6.Data.9 := eventList6.Bits.BlowerNo26SolVV :=LP.Blower_No26_Sol_VV.AV;
eventList6.Data.10 := eventList6.Bits.BlowerNo27SolVV :=LP.Blower_No27_Sol_VV.AV;
eventList6.Data.11 := eventList6.Bits.BlowerNo28SolVV :=LP.Blower_No28_Sol_VV.AV;
eventList6.Data.12 := eventList6.Bits.BlowerNo29SolVV :=LP.Blower_No29_Sol_VV.AV;
eventList6.Data.13 := eventList6.Bits.BlowerNo30SolVV :=LP.Blower_No30_Sol_VV.AV;
eventList6.Data.14 := eventList6.Bits.BlowerNo31SolVV :=LP.Blower_No31_Sol_VV.AV;
eventList6.Data.15 := eventList6.Bits.BlowerNo32SolVV :=LP.Blower_No32_Sol_VV.AV;

eventList7.Data.0 := eventList7.Bits.BurnerMinorAlarmOn ;
eventList7.Data.1 := eventList7.Bits.BurnerMinorAlarmOff ;
END_PROGRAM