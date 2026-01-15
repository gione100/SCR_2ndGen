PROGRAM DI_Conversion
(*  Program for DI conversion to update modbus *)
VAR
	alarm_pass: BOOL;
END_VAR
	DI_0.Data := (( DI_0_Law.Data AND NOT( DI_0_AutoFlag.Data)) OR ( DI_0_ManSet.Data AND  DI_0_AutoFlag.Data) );
	DI_1.Data := (( DI_1_Law.Data AND NOT( DI_1_AutoFlag.Data)) OR ( DI_1_ManSet.Data AND  DI_1_AutoFlag.Data));
	DI_2.Data := (( DI_2_Law.Data AND NOT( DI_2_AutoFlag.Data)) OR ( DI_2_ManSet.Data AND  DI_2_AutoFlag.Data));
	DI_3.Data := (( DI_3_Law.Data AND NOT( DI_3_AutoFlag.Data)) OR ( DI_3_ManSet.Data AND  DI_3_AutoFlag.Data));
	
	DI_0.Bits.ASV_Open 					:=DI_0.Data.0 ;
	DI_0.Bits.ASV_Close 				:=DI_0.Data.1 ;
	DI_0.Bits.BTV_Open 					:=DI_0.Data.2;
	DI_0.Bits.BTV_Close 				:=DI_0.Data.3;
	DI_0.Bits.RSV_Open 					:=DI_0.Data.4;
	DI_0.Bits.RSV_Close 				:=DI_0.Data.5;
	DI_0.Bits.RBV_Open 					:=DI_0.Data.6;
	DI_0.Bits.RBV_Close 				:=DI_0.Data.7;
	DI_0.Bits.EGB_SV_Open 				:=DI_0.Data.8;
	DI_0.Bits.EGB_SV_Close 				:=DI_0.Data.9;
	(*DI_0.Bits.Spare0 					:=DI_0.Data.10;*)
	DI_0.Bits.ReducingAgentAllowed 		:=DI_0.Data.11;
	DI_0.Bits.EngageSCR 				:=DI_0.Data.12;
	DI_0.Bits.UreaTankDripTrayLevelHIHI :=DI_0.Data.13;
	DI_0.Bits.ME_Running 				:=DI_0.Data.14;
	DI_0.Bits.LowSulfurSupplied 		:=DI_0.Data.15;
	
	DI_1.Bits.RegenerationStart 		:=DI_1.Data.0;
	DI_1.Bits.StandbyHeatStart 			:=DI_1.Data.1;
	DI_1.Bits.UreaTankLevelLow 			:=DI_1.Data.2;
	DI_1.Bits.UreaTankLevelLowLow 		:=DI_1.Data.3;
	DI_1.Bits.ESDBridge 				:=DI_1.Data.4;
	DI_1.Bits.ESDECR 					:=DI_1.Data.5;
	DI_1.Bits.UreaTankTempHIHI 			:=DI_1.Data.6;
	DI_1.Bits.SupplyUreaInletPDS 		:=DI_1.Data.7;
	DI_1.Bits.No1SupplyPumpRemote 		:=DI_1.Data.8;
	DI_1.Bits.No1SupplyPumpAbnormal 	:=DI_1.Data.9;
	DI_1.Bits.No1SupplyPumpRunning		:=DI_1.Data.10;
	DI_1.Bits.No2SupplyPumpRemote 		:=DI_1.Data.11;
	DI_1.Bits.No2SupplyPumpAbnormal 	:=DI_1.Data.12;
	DI_1.Bits.No2SupplyPumpRunning 		:=DI_1.Data.13;
	DI_1.Bits.RegenerationStop 			:=DI_1.Data.14;
	DI_1.Bits.StandbyHeatStop 			:=DI_1.Data.15;

	DI_2.Bits.BurnerReady 				:=DI_2.Data.0;
	DI_2.Bits.BurnerRunning 			:=DI_2.Data.1;
	DI_2.Bits.BurnerCommonAlarm 		:=DI_2.Data.2;
	DI_2.Bits.BlowerReady 				:=DI_2.Data.3;
	DI_2.Bits.BlowerRunning 			:=DI_2.Data.4;
	DI_2.Bits.BlowerCommonAlarm			:=DI_2.Data.5;
	DI_2.Bits.BurnerMinorAlarm 			:=DI_2.Data.6;
	DI_2.Bits.BlowerMinorAlarm 			:=DI_2.Data.7;
	DI_2.Bits.PowerFail 				:=DI_2.Data.8;
	DI_2.Bits.EmergencyPowerFail 		:=DI_2.Data.9;
	DI_2.Bits.DCLowInsulation 			:=DI_2.Data.10;
	DI_2.Bits.UPSPowerFail 				:=DI_2.Data.11;
	DI_2.Bits.PSU4SystemPowerFail 		:=DI_2.Data.12;
	DI_2.Bits.PSU4valvePowerFail 		:=DI_2.Data.13;
	DI_2.Bits.FanPowerFail 				:=DI_2.Data.14;
	(*DI_2.Bits.Spare2 					:=DI_2.Data.15;*)

	DI_3.Bits.SupplyPumpAutoManual 		:=DI_3.Data.0;
	DI_3.Bits.ESDReset 					:=DI_3.Data.1;
	DI_3.Bits.EmergencyStop 			:=DI_3.Data.2;
	DI_3.Bits.SCRControlAuto 			:=DI_3.Data.3;
(*	DI_3.Bits.							:=DI_3.Data.4;*)
	DI_3.Bits.iBlowerReset				:=DI_3.Data.5;
	DI_3.Bits.SCRShutdown 				:=DI_3.Data.6;
(*	DI_3.Bits. 							:=DI_3.Data.7;*)
	DI_3.Bits.NO1_Burner_FO_Pump_Run 	:=DI_3.Data.8;
	DI_3.Bits.NO2_Burner_FO_Pump_Run	:=DI_3.Data.9;
	DI_3.Bits.NO1_Burner_FO_Pump_Abnormal:=DI_3.Data.10;
	DI_3.Bits.NO2_Burner_FO_Pump_Abnormal:=DI_3.Data.11;
	DI_3.Bits.NO1_Burner_FO_Pump_Standby:=DI_3.Data.12;
	DI_3.Bits.NO2_Burner_FO_Pump_Standby:=DI_3.Data.13;
(*	DI_3.Bits. 				:=DI_3.Data.14;*)
(*	DI_3.Bits. 				:=DI_3.Data.15;*)
END_PROGRAM