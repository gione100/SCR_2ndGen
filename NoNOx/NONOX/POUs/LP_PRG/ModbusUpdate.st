PROGRAM ModbusUpdate
VAR
iCnt:UINT:=0;
	Convert2Bit:Convert2BitTyp;
	UpdateSetting:BOOL:=FALSE;

	Tmp_Cnt: UINT;
	counter: UINT;
	Shutdown_alarm_Count: UINT;
END_VAR
	iCnt:=iCnt+1;
		
			LP.Interlock_NO := iInterlockCount;
			LP.Manual_NO := iManModeCount;

			modbusmap[99]:= iCnt;
			DI_1_Display.Bits.SupplyUreaInletPDS := diSupplyUreaInletPDS ;

			modbusmap[100]:=  DI_0.Data;
			modbusmap[100].0:=	DI_0.Bits.ASV_Open;
			modbusmap[100].1:=	DI_0.Bits.ASV_Close;
			modbusmap[100].2:=	DI_0.Bits.BTV_Open;
			modbusmap[100].3:=	DI_0.Bits.BTV_Close;
			modbusmap[100].4:=	DI_0.Bits.RSV_Open;
			modbusmap[100].5:=	DI_0.Bits.RSV_Close;
			modbusmap[100].6:=	DI_0.Bits.RBV_Open;
			modbusmap[100].7:=	DI_0.Bits.RBV_Close;
			modbusmap[100].8:=	DI_0.Bits.EGB_SV_Open;
			modbusmap[100].9:=	DI_0.Bits.EGB_SV_Close;
(*			modbusmap[100].10:=	DI_0.Bits. ;*)
			modbusmap[100].11:=	DI_0.Bits.ReducingAgentAllowed;
			modbusmap[100].12:=	DI_0.Bits.EngageSCR	 ;
(*			modbusmap[100].13:=	DI_0.Bits. ;*)
			modbusmap[100].14:=	DI_0.Bits.ME_Running;
			modbusmap[100].15:=	DI_0.Bits.LowSulfurSupplied;

			modbusmap[101]:=  DI_1.Data;
			modbusmap[101].0:= DI_1.Bits.RegenerationStart;
			modbusmap[101].1:= DI_1.Bits.StandbyHeatStart;
			modbusmap[101].2:= DI_1.Bits.UreaTankLevelLow;
			modbusmap[101].3:= DI_1.Bits.UreaTankLevelLowLow;
			modbusmap[101].4:= NOT(LP.Emcy_Stop_Bridge.PV);
			modbusmap[101].5:= NOT(LP.Emcy_Stop_ECR.PV);
			modbusmap[101].6:= NOT(LP.Emcy_Stop_Panel.PV);
			modbusmap[101].7:= NOT(DI_1.Bits.SupplyUreaInletPDS);
			modbusmap[101].8:= DI_1.Bits.No1SupplyPumpRemote;
			modbusmap[101].9:= DI_1.Bits.No1SupplyPumpAbnormal;
			modbusmap[101].10:= DI_1.Bits.No1SupplyPumpRunning;
			modbusmap[101].11:= DI_1.Bits.No2SupplyPumpRemote;
			modbusmap[101].12:= DI_1.Bits.No2SupplyPumpAbnormal;
			modbusmap[101].13:= DI_1.Bits.No2SupplyPumpRunning;
			modbusmap[101].14:= DI_1.Bits.RegenerationStop;
			modbusmap[101].15:= DI_1.Bits.StandbyHeatStop;

			modbusmap[102]:=  DI_2.Data;
			modbusmap[102].0:=	DI_2.Bits.BurnerReady;
			modbusmap[102].1:=	DI_2.Bits.BurnerRunning;
			modbusmap[102].2:=	NOT(DI_2.Bits.BurnerCommonAlarm);
			modbusmap[102].3:=	DI_2.Bits.BlowerReady;
			modbusmap[102].4:=	DI_2.Bits.BlowerRunning;
			modbusmap[102].5:=	NOT(DI_2.Bits.BlowerCommonAlarm);
			modbusmap[102].6:=	NOT(DI_2.Bits.BurnerMinorAlarm);
			modbusmap[102].7:=	NOT(DI_2.Bits.BlowerMinorAlarm);
			modbusmap[102].8:=	DI_2.Bits.PowerFail;
(*			modbusmap[102].9:=	DI_2.Bits.EmergencyPowerFail;*)
			modbusmap[102].10:=	DI_2.Bits.DCLowInsulation ;
			modbusmap[102].11:=	DI_2.Bits.UPSPowerFail;
			modbusmap[102].12:=	DI_2.Bits.PSU4SystemPowerFail	 ;
			modbusmap[102].13:=	DI_2.Bits.PSU4valvePowerFail ;
			modbusmap[102].14:=	DI_2.Bits.FanPowerFail;
(*			modbusmap[102].15:=	DI_2.Bits. ;*)

			modbusmap[103]:= 	DI_3.Data;
			modbusmap[103].0:= DI_3.Bits.SupplyPumpAutoManual;
			modbusmap[103].1:= DI_3.Bits.ESDReset;
			modbusmap[103].2:= DI_3.Bits.EmergencyStop;
			modbusmap[103].3:= DI_3.Bits.SCRControlAuto;
(*			modbusmap[103].4:= DI_3.Bits. ;
			modbusmap[103].5:= DI_3.Bits.iBlowerReset ;
			modbusmap[103].6:= DI_3.Bits. ;*)
			modbusmap[103].7:= DI_3.Bits.NO1_Burner_FO_Pump_Run;
			modbusmap[103].8:= DI_3.Bits.NO2_Burner_FO_Pump_Run;
			modbusmap[103].9:= DI_3.Bits.NO1_Burner_FO_Pump_Abnormal;
			modbusmap[103].10:= DI_3.Bits.NO2_Burner_FO_Pump_Abnormal;
			modbusmap[103].11:= DI_3.Bits.NO1_Burner_FO_Pump_Standby;
			modbusmap[103].12:= DI_3.Bits.NO2_Burner_FO_Pump_Standby;
(*			modbusmap[103].13:= DI_3.Bits. ;*)
(*			modbusmap[103].14:= DI_3.Bits. ;*)
(*			modbusmap[103].15:= DI_3.Bits. ;*)

			modbusmap[105].0:= LP_Dosing_Shutdown_Debug_Code[1];
			modbusmap[105].1:= LP_Dosing_Shutdown_Debug_Code[2];
			modbusmap[105].2:= LP_Dosing_Shutdown_Debug_Code[3];
			modbusmap[105].3:= LP_Dosing_Shutdown_Debug_Code[4];
			modbusmap[105].4:= LP_Dosing_Shutdown_Debug_Code[5];
			modbusmap[105].5:= LP_Dosing_Shutdown_Debug_Code[6];
			modbusmap[105].6:= LP_Dosing_Shutdown_Debug_Code[7];
			modbusmap[105].7:= LP_Dosing_Shutdown_Debug_Code[8];
			modbusmap[105].8:= LP_Dosing_Shutdown_Debug_Code[9];
			modbusmap[105].9:= LP_Dosing_Shutdown_Debug_Code[10];
			modbusmap[105].10:= LP_Dosing_Shutdown_Debug_Code[11];
			modbusmap[105].11:= LP_Dosing_Shutdown_Debug_Code[12];
			modbusmap[105].12:= LP_Dosing_Shutdown_Debug_Code[13];
			modbusmap[105].13:= LP_Dosing_Shutdown_Debug_Code[14];
			modbusmap[105].14:= LP_Dosing_Shutdown_Debug_Code[15];
			modbusmap[105].15:= LP_Dosing_Shutdown_Debug_Code[16];

			modbusmap[106].0:= LP_Dosing_Shutdown_Debug_Code[17];
			modbusmap[106].1:= LP_Dosing_Shutdown_Debug_Code[18];
			modbusmap[106].2:= LP_Dosing_Shutdown_Debug_Code[19];
			modbusmap[106].3:= LP_Dosing_Shutdown_Debug_Code[20];
			modbusmap[106].4:= LP_Dosing_Shutdown_Debug_Code[21];
			modbusmap[106].5:= LP_Dosing_Shutdown_Debug_Code[22];
			modbusmap[106].6:= LP_Dosing_Shutdown_Debug_Code[23];
			modbusmap[106].7:= LP_Dosing_Shutdown_Debug_Code[24];
			modbusmap[106].8:= LP_Dosing_Shutdown_Debug_Code[25];
			modbusmap[106].9:= LP_Dosing_Shutdown_Debug_Code[26];
			modbusmap[106].10:= LP_Dosing_Shutdown_Debug_Code[27];
			modbusmap[106].11:= LP_Dosing_Shutdown_Debug_Code[28];
			modbusmap[106].12:= LP_Dosing_Shutdown_Debug_Code[29];
			modbusmap[106].13:= LP_Dosing_Shutdown_Debug_Code[30];
			modbusmap[106].14:= LP_Dosing_Shutdown_Debug_Code[31];
			modbusmap[106].15:= LP_Dosing_Shutdown_Debug_Code[32];

			modbusmap[107].0:= LP_Dosing_Shutdown_Debug_Code[33];
			modbusmap[107].1:= LP_Dosing_Shutdown_Debug_Code[34];
			modbusmap[107].2:= LP_Dosing_Shutdown_Debug_Code[35];
			modbusmap[107].3:= LP_Dosing_Shutdown_Debug_Code[36];
			modbusmap[107].4:= LP_Dosing_Shutdown_Debug_Code[37];
			modbusmap[107].5:= LP_Dosing_Shutdown_Debug_Code[38];
			modbusmap[107].6:= LP_Dosing_Shutdown_Debug_Code[39];
			modbusmap[107].7:= LP_Dosing_Shutdown_Debug_Code[40];
			modbusmap[107].8:= LP_Dosing_Shutdown_Debug_Code[41];
			modbusmap[107].9:= LP_Dosing_Shutdown_Debug_Code[42];
			modbusmap[107].10:= LP_Dosing_Shutdown_Debug_Code[43];
			modbusmap[107].11:= LP_Dosing_Shutdown_Debug_Code[44];
			modbusmap[107].12:= LP_Dosing_Shutdown_Debug_Code[45];
			modbusmap[107].13:= LP_Dosing_Shutdown_Debug_Code[46];
			modbusmap[107].14:= LP_Dosing_Shutdown_Debug_Code[47];
			modbusmap[107].15:= LP_Dosing_Shutdown_Debug_Code[48];

			modbusmap[108].0:= LP_Dosing_Shutdown_Debug_Code[49];
			modbusmap[108].1:= LP_Dosing_Shutdown_Debug_Code[50];
			modbusmap[108].2:= LP_Dosing_Shutdown_Debug_Code[51];
			modbusmap[108].3:= LP_Dosing_Shutdown_Debug_Code[52];
			modbusmap[108].4:= LP_Dosing_Shutdown_Debug_Code[53];
			modbusmap[108].5:= LP_Dosing_Shutdown_Debug_Code[54];
			modbusmap[108].6:= LP_Dosing_Shutdown_Debug_Code[55];
			modbusmap[108].7:= LP_Dosing_Shutdown_Debug_Code[56];
			modbusmap[108].8:= LP_Dosing_Shutdown_Debug_Code[57];
			modbusmap[108].9:= LP_Dosing_Shutdown_Debug_Code[58];
			modbusmap[108].10:= LP_Dosing_Shutdown_Debug_Code[59];
			modbusmap[108].11:= LP_Dosing_Shutdown_Debug_Code[60];
			modbusmap[108].12:= LP_Dosing_Shutdown_Debug_Code[61];
			modbusmap[108].13:= LP_Dosing_Shutdown_Debug_Code[62];
			modbusmap[108].14:= LP_Dosing_Shutdown_Debug_Code[63];
			modbusmap[108].15:= LP_Dosing_Shutdown_Debug_Code[64];

			modbusmap[110]:=  DO_0.Data;
			modbusmap[110].0:= DO_0_Law.Bits.ASV_Cmd;
			modbusmap[110].1:= DO_0_Law.Bits.BTV_Cmd;
			modbusmap[110].2:= DO_0_Law.Bits.RSV_Cmd;
			modbusmap[110].3:= DO_0_Law.Bits.RBV_Cmd;
			modbusmap[110].4:= DO_0_Law.Bits.EGB_SV_Cmd ;
			modbusmap[110].5:= DO_0_Law.Bits.Dosing_Ready ;
			modbusmap[110].6:= DO_0_Law.Bits.ReducingAgentInjAvailable ;
			modbusmap[110].7:= DO_0_Law.Bits.ExtVV_Ready ;
			modbusmap[110].8:= DO_0_Law.Bits.AllFlowSCR ;
			modbusmap[110].9:= DO_0_Law.Bits.RegenerationActive ;
(*			modbusmap[110].10:= DO_0_Law.Bits. ;*)
			modbusmap[110].11:= NOT(LP.SCR_Common_Alarm_AMS.PV);
(*			modbusmap[110].11:= DO_0_Law.Bits. ;*)
			modbusmap[110].13:= LP.Dosing_Running_AMS.PV ;

			modbusmap[111]:=  DO_1_Law.Data;
			modbusmap[111].0:= DO_1_Law.Bits.No1SupplyPumpStart;
			modbusmap[111].1:= DO_1_Law.Bits.No1SupplyPumpStop;
			modbusmap[111].2:= DO_1_Law.Bits.No2SupplyPumpStart;
			modbusmap[111].3:= DO_1_Law.Bits.No2SupplyPumpStop;
			modbusmap[111].4:= DO_1_Law.Bits.BlowerAllowed ;
			modbusmap[111].5:= DO_1_Law.Bits.BlowerReset ;
			modbusmap[111].6:= DO_1_Law.Bits.BurnerAllowed ;
			modbusmap[111].7:= DO_1_Law.Bits.BurnerFOEnable ;
			modbusmap[111].8:= DO_1_Law.Bits.boEmergencyStop ;
			modbusmap[111].9:= DO_1_Law.Bits.DosingUreaInletSolVV ;
			modbusmap[111].10:= DO_1_Law.Bits.DosingAirInletSolVV;
			modbusmap[111].11:= DO_1_Law.Bits.DosingPurgingSolVV ;
(*			modbusmap[111].12:= DO_1_Law.Bits. ;
			modbusmap[111].13:= DO_1_Law.Bits.  ;
			modbusmap[111].14:= DO_1_Law.Bits.;
			modbusmap[111].15:= DO_1_Law.Bits. ;*)

			modbusmap[112]:=  DO_2_Law.Data;
			modbusmap[112].0:= DO_2_Law.Bits.RegenerationReady;
			modbusmap[112].1:= DO_2_Law.Bits.RegenerationRunning;
			modbusmap[112].2:= DO_2_Law.Bits.StandbyHeatReady;
			modbusmap[112].3:= DO_2_Law.Bits.StandbyHeatRunning;
			modbusmap[112].4:= DO_2_Law.Bits.SCR_Mode ;
			modbusmap[112].5:= DO_2_Law.Bits.No1SupplyPumpRunning ;
			modbusmap[112].6:= DO_2_Law.Bits.No2SupplyPumpRunning ;
			modbusmap[112].7:= DO_2_Law.Bits.DosingRunning ;
			modbusmap[112].8:= DO_2_Law.Bits.LocalStop ;
			modbusmap[112].9:= DO_2_Law.Bits.SCRCommonAlarm ;
			modbusmap[112].10:= DO_2_Law.Bits.BurnerFORunStop;
			modbusmap[112].11:= DO_2_Law.Bits.BurnerFOStop ;
(*			modbusmap[112].12:= DO_2_Law.Bits. ;
			modbusmap[112].13:= DO_2_Law.Bits.  ;
			modbusmap[112].14:= DO_2_Law.Bits.;
			modbusmap[112].15:= DO_2_Law.Bits. ;*)

			modbusmap[113]:=  DO_4_Law.Data;
			modbusmap[113].0:= DO_3_Law.Bits.BlowerSolVVNo01;
			modbusmap[113].1:= DO_3_Law.Bits.BlowerSolVVNo02;
			modbusmap[113].2:= DO_3_Law.Bits.BlowerSolVVNo03;
			modbusmap[113].3:= DO_3_Law.Bits.BlowerSolVVNo04;
			modbusmap[113].4:= DO_3_Law.Bits.BlowerSolVVNo05;
			modbusmap[113].5:= DO_3_Law.Bits.BlowerSolVVNo06;
			modbusmap[113].6:= DO_3_Law.Bits.BlowerSolVVNo07;
			modbusmap[113].7:= DO_3_Law.Bits.BlowerSolVVNo08;
			modbusmap[113].8:= DO_3_Law.Bits.BlowerSolVVNo09;
			modbusmap[113].9:= DO_3_Law.Bits.BlowerSolVVNo10;
			modbusmap[113].10:= DO_3_Law.Bits.BlowerSolVVNo11;
			modbusmap[113].11:= DO_3_Law.Bits.BlowerSolVVNo12;
			modbusmap[113].12:= DO_3_Law.Bits.BlowerSolVVNo13;
			modbusmap[113].13:= DO_3_Law.Bits.BlowerSolVVNo14;
			modbusmap[113].14:= DO_3_Law.Bits.BlowerSolVVNo15;
			modbusmap[113].15:= DO_3_Law.Bits.BlowerSolVVNo16;

			modbusmap[114]:=  DO_4_Law.Data;
			modbusmap[114].0:= DO_4_Law.Bits.BlowerSolVVNo17;
			modbusmap[114].1:= DO_4_Law.Bits.BlowerSolVVNo18;
			modbusmap[114].2:= DO_4_Law.Bits.BlowerSolVVNo19;
			modbusmap[114].3:= DO_4_Law.Bits.BlowerSolVVNo20;
			modbusmap[114].4:= DO_4_Law.Bits.BlowerSolVVNo21;
			modbusmap[114].5:= DO_4_Law.Bits.BlowerSolVVNo22;
			modbusmap[114].6:= DO_4_Law.Bits.BlowerSolVVNo23;
			modbusmap[114].7:= DO_4_Law.Bits.BlowerSolVVNo24;
			modbusmap[114].8:= DO_4_Law.Bits.BlowerSolVVNo25;
			modbusmap[114].9:= DO_4_Law.Bits.BlowerSolVVNo26;
			modbusmap[114].10:= DO_4_Law.Bits.BlowerSolVVNo27;
			modbusmap[114].11:= DO_4_Law.Bits.BlowerSolVVNo28;
			modbusmap[114].12:= DO_4_Law.Bits.BlowerSolVVNo29;
			modbusmap[114].13:= DO_4_Law.Bits.BlowerSolVVNo30;
			modbusmap[114].14:= DO_4_Law.Bits.BlowerSolVVNo31;
			modbusmap[114].15:= DO_4_Law.Bits.BlowerSolVVNo32;

			modbusmap[115]:=  DO_5_Law.Data;
			modbusmap[115].0:= DO_5_Law.Bits.BlowerSolVVNo33;
			modbusmap[115].1:= DO_5_Law.Bits.BlowerSolVVNo34;
			modbusmap[115].2:= DO_5_Law.Bits.BlowerSolVVNo35;
			modbusmap[115].3:= DO_5_Law.Bits.BlowerSolVVNo36;

			modbusmap[116]:=  DO_6_Law.Data;
		   (* LP.OP_Status := WORD_TO_INT(iStatus.Data);*)
			iStatusActive.Data.0 :=iStatusActive.Bits.VentingActive;
			 iStatusActive.Data.1 :=iStatusActive.Bits.RegenerationActive;
			 iStatusActive.Data.2 :=iStatusActive.Bits.HeatingEGActive;
			 iStatusActive.Data.3 :=iStatusActive.Bits.StandbyHeatActive;
			 iStatusActive.Data.4 :=iStatusActive.Bits.DosingSystemReady;
			 iStatusActive.Data.5 :=iStatusActive.Bits.UreaInjectionActive;
			 iStatusActive.Data.6 :=iStatusActive.Bits.SootBlowingActive;
			 iStatusActive.Data.7 :=iStatusActive.Bits.SealingActive;
			 iStatusActive.Data.8 :=iStatusActive.Bits.CoolingActive;
			 iStatusActive.Data.9 :=iStatusActive.Bits.DosingSetpointActive;
			 iStatusActive.Data.10 :=iStatusActive.Bits.DosingRunningActive;
			 iStatusActive.Data.11 :=iStatusActive.Bits.AlarmStatus;
			 iStatusActive.Data.12 :=LP.PROCESS_SCR.bFlushingTimeEnable :=iStatusActive.Bits.FlushingActive;
			 iStatusActive.Data.13 :=iStatusActive.Bits.HeartBeatFlag;
			 iStatusActive.Data.14 :=iStatusActive.Bits.ExtVVReady;
			 iStatusActive.Data.15 :=iStatusActive.Bits.EngineStop;

			modbusmap[117] := iStatusActive.Data;
			manMode1.Data.0:= manMode1.Bits.BSV_ManMode;
			manMode1.Data.1:= manMode1.Bits.RTV_ManMode;
			manMode1.Data.2:= manMode1.Bits.EGB_BV_ManMode;
			manMode1.Data.3:= manMode1.Bits.ASV_ManMode;
			manMode1.Data.4:= manMode1.Bits.BTV_ManMode;
			manMode1.Data.5:= manMode1.Bits.RSV_ManMode;
			manMode1.Data.6:= manMode1.Bits.RBV_ManMode;
			manMode1.Data.7:= manMode1.Bits.EGB_SV_ManMode;
			manMode1.Data.8:= manMode1.Bits.Suppply_Automode;
			manMode1.Data.9:= manMode1.Bits.StandbyHeat_Remote;
			manMode1.Data.10:= manMode1.Bits.Regeneration_Remote;
			manMode1.Data.11:= manMode1.Bits.SootBlow_Manmode;
			manMode1.Data.12:= manMode1.Bits.MGOPump_ManMode;
			manMode1.Data.13:= manMode1.Bits.MGOManualStartStop;
			manMode1.Data.14:= manMode1.Bits.MGOManualStop;
			manMode1.Data.15:= manMode1.Bits.spare4;

			modbusmap[118] := manMode1.Data;
		(*	modbusmap[430]:= manMode1.Data ;*)
			(*  // manual mode set *)
			 valve_run.Bits.BSV_Run:= BSV.fValveStatus.Bits.OP_flag;
			 valve_run.Bits.RTV_Run:= RTV.fValveStatus.Bits.OP_flag;
			 valve_run.Bits.EGB_BV_Run:= EGB_BV.fValveStatus.Bits.OP_flag;
			 valve_run.Bits.ASV_Run:= ASV.fValveStatus.Bits.OP_flag;
			 valve_run.Bits.BTV_Run:= BTV.fValveStatus.Bits.OP_flag;
			 valve_run.Bits.RBV_Run:= RBV.fValveStatus.Bits.OP_flag;
			 valve_run.Bits.RSV_Run:= RSV.fValveStatus.Bits.OP_flag;
			 valve_run.Bits.EGB_SV_Run:= EGB_SV.fValveStatus.Bits.OP_flag;
			(* // pos. v/v open/close status update *)
			IF ( LP.BSV_Feedback.PV>5.0) THEN
				 valve_run.Bits.BSV_Open:=1;
			ELSE
				 valve_run.Bits.BSV_Open:=0;
			END_IF
			IF ( LP.RTV_Feedback.PV >5.0) THEN
				 valve_run.Bits.RTV_Open:=1;
			ELSE
				 valve_run.Bits.RTV_Open:=0;
			END_IF
			IF ( LP.EGB_Feedback.PV >5.0) THEN
				 valve_run.Bits.EGB_BV_Open:=1;
			ELSE
				 valve_run.Bits.EGB_BV_Open:=0;
			END_IF
			  LP.PROCESS_SCR.bCoolingTimeEnable:=  valve_run.Bits.CoolingRun := bCoolingEnabled;

			(* IF ( Dosing.oDosingControlVV.rAOValue > 5.0) THEN *)
			IF (LP.Dosing_Control_VV.AV> 5.0) THEN
				 valve_run.Bits.DosingControlVVOpenClose :=1;
			ELSE
				 valve_run.Bits.DosingControlVVOpenClose :=0;
			END_IF
			(* // valve run status *)
		
			valve_run.Data.0 :=valve_run.Bits.BSV_Run;
			valve_run.Data.1 :=valve_run.Bits.RTV_Run ;
			valve_run.Data.2 :=valve_run.Bits.EGB_BV_Run ;
			valve_run.Data.3 :=valve_run.Bits.ASV_Run ;
			valve_run.Data.4 :=valve_run.Bits.BTV_Run ;
			valve_run.Data.5 :=valve_run.Bits.RSV_Run ;
			valve_run.Data.6 :=valve_run.Bits.RBV_Run ;
			valve_run.Data.7 :=valve_run.Bits.EGB_SV_Run ;
			valve_run.Data.8 :=valve_run.Bits.BSV_Open ;
			valve_run.Data.9 :=valve_run.Bits.RTV_Open ;
			valve_run.Data.10 :=valve_run.Bits.EGB_BV_Open ;
			valve_run.Data.11 :=valve_run.Bits.CoolingRun ;
			valve_run.Data.12 :=valve_run.Bits.DosingControlVV_Run ;
			valve_run.Data.13 :=valve_run.Bits.DosingControlVVOpenClose ;
			valve_run.Data.14 :=valve_run.Bits.zSpare7 ;
			valve_run.Data.15 :=valve_run.Bits.zSpare8 ;

			modbusmap[119] := valve_run.Data;
			(* modbusmap[119] :=  WORD_TO_INT(valve_run.Bits); *)

			(* // AI feedback *)
			modbusmap[120]:=  REAL_TO_INT(LP.BSV_Feedback.PV*10.0);
			modbusmap[121]:=  REAL_TO_INT(LP.RTV_Feedback.PV*10.0);
			modbusmap[122]:=  REAL_TO_INT(LP.EGB_Feedback.PV*10.0);
			modbusmap[123]:=  REAL_TO_INT(LP.RTV_PDT.PV*10.0);
			modbusmap[124]:=  REAL_TO_INT(LP.RBV_PDT.PV*10.0);
			modbusmap[125]:=  REAL_TO_INT(CMN.Supply_Urea_Inlet_PT.PV*10.0);
			modbusmap[126]:=  REAL_TO_INT(CMN.Supply_Urea_Outlet_PT.PV*10.0);
			modbusmap[127]:=  REAL_TO_INT(LP.Blower_Air_Inlet_PT.PV*10.0);
			modbusmap[128]:=  REAL_TO_INT(LP.Chamber_PDT.PV*10.0);
			modbusmap[129]:=  REAL_TO_INT(LP.Chamber_Inlet_Temp.PV*10.0);
			modbusmap[130]:=  REAL_TO_INT(LP.Chamber_Outlet_Temp.PV*10.0);
			modbusmap[131]:=  REAL_TO_WORD( LP.Dosing_Urea_Inlet_PT.PV*10.0);
			modbusmap[132]:=  REAL_TO_INT(LP.Dosing_Urea_Outlet_PT.PV*10.0);
			modbusmap[133]:=  REAL_TO_INT(LP.Dosing_Air_Inlet_PT.PV*10.0);
			modbusmap[134]:=  REAL_TO_INT(LP.Dosing_Air_Outlet_PT.PV*10.0);
			modbusmap[135]:=REAL_TO_WORD( LP.Dosing_Urea_Flowmeter.PV*10.0); (*20200616 mjkim*)

			modbusmap[136]:= REAL_TO_INT(LP_UDC.Temp_For_Udc_Inlet_1.PV*10.0);
			modbusmap[137]:= REAL_TO_INT(LP_UDC.Temp_For_Udc_Inlet_2.PV*10.0);
			modbusmap[138]:= REAL_TO_INT(LP_UDC.Temp_For_Udc_Inlet_3.PV*10.0);
			modbusmap[139]:=  REAL_TO_WORD(LP_UDC.Temp_For_Udc_Outlet.PV*10.0);
			modbusmap[140]:= REAL_TO_WORD(LP_UDC.Temp_For_Udc_Inlet_Mean.PV*10.0);
			LP.MassFlowRate.VAL :=( rMassFlowRate);
			modbusmap[141]:= REAL_TO_WORD( LP.Flowmeter_For_Exhaust_gas.PV*10.0);
			modbusmap[142]:= REAL_TO_WORD(  LP.Temperature_For_Exhaust_gas.PV *10.0);
			modbusmap[143]:=REAL_TO_WORD( LP_BURNER.Burner_FO_Rate.PV*10.0);
			modbusmap[144]:= REAL_TO_WORD( LP_BURNER.Burner_Feedback.PV*10.0);
			modbusmap[145]:= REAL_TO_WORD( LP_BURNER.Blower_Feedback.PV*10.0);
			modbusmap[146]:= REAL_TO_WORD(LP.Engine_Load.PV*10.0);
			modbusmap[147]:= REAL_TO_WORD( LP.Reducing_Agent_Setpoint.PV*10.0);
			modbusmap[148]:= REAL_TO_WORD( LP.Nox_Concentration.PV*10.0);
			modbusmap[149]:= 0;
			modbusmap[150]:= REAL_TO_WORD( CMN.Supply_Urea_Temp.PV*10.0);


			 LP_BURNER.bMgoPumpAutomode := manMode1.Bits.MGOPump_ManMode ;
			LP_BURNER.bMgoPumpManStart :=manMode1.Bits.MGOManualStartStop  ;
			LP_BURNER.bMgoPumpManStop :=manMode1.Bits.MGOManualStop  ;
			LP_BURNER.bMgoPumpNo  :=manMode2.Bits.MGOPumpNo  ;
		
			(*IF (stControlParam.Bits.SiLS_Operation)THEN (*Sil operation*)*)
				modbusmap[1000]:= iSootBlowingVVno+1;

				modbusmap[1110]:=  DO_0_Law.Data;
				modbusmap[1111]:=  DO_1_Law.Data;
				modbusmap[1112]:=  DO_2_Law.Data;
				modbusmap[1113]:=  DO_3_Display.Data;
				modbusmap[1114]:=  DO_4_Display.Data;
				modbusmap[1115]:=  DO_5_Display.Data;
				modbusmap[1117]:=  DO_6_Law.Data;
				modbusmap[1170]:=  REAL_TO_WORD(BSV.oSetPosition*10.0);
				modbusmap[1171]:=  REAL_TO_WORD(RTV.oSetPosition*10.0);
				modbusmap[1172]:=  REAL_TO_WORD(EGB_BV.oSetPosition*10.0);
				modbusmap[1173]:=  REAL_TO_INT( LP.Reducing_Agent_Feedback.PV*10.0);
				modbusmap[1174]:=  REAL_TO_INT(LP.Dosing_Control_VV.PV*10.0);
				modbusmap[1175]:=  REAL_TO_INT(burner.oOutValue*10.0);
				modbusmap[1176]:=  REAL_TO_INT(blower.oOutValue*10.0);
				modbusmap[1177]:=  REAL_TO_INT(LP_BURNER.oUdc_Inlet_Temp_Average.PV*10.0);
			 	modbusmap[1178]:=  REAL_TO_INT(LP_BURNER.oFlowmeter_For_Exhaust_gas.PV);
				modbusmap[1179]:=  REAL_TO_INT(LP_BURNER.oMain_Engine_Load.PV*10.0);
			(*END_IF*)
			(* modbusmap[156]:= REAL_TO_WORD( LP_UDC.Temp_For_Udc_Inlet_Mean.VAL*10.0);   *)
			(* modbusmap[157]:=  iSootBlowingVVno+1;*)(*  //soot blower sol. v/v number *)
			(* //////////AO value *)
			modbusmap[170]:=  REAL_TO_WORD(BSV.oSetPosition*10.0);
			modbusmap[171]:=  REAL_TO_WORD(RTV.oSetPosition*10.0);
			modbusmap[172]:=  REAL_TO_WORD(EGB_BV.oSetPosition*10.0);
			modbusmap[173]:=  REAL_TO_INT( LP.Reducing_Agent_Feedback.PV*10.0);
			modbusmap[174]:=  REAL_TO_INT(LP.Dosing_Control_VV.PV*10.0);
			modbusmap[175]:=  REAL_TO_INT(LP_BURNER.Burner_Setpoint.PV *10.0);
			modbusmap[176]:=  REAL_TO_INT(LP_BURNER.oUdc_Inlet_Temp_Average.PV *10.0);
			modbusmap[177]:=  REAL_TO_UINT(LP_BURNER.oFlowmeter_For_Exhaust_gas.PV*10);
			modbusmap[178]:=  REAL_TO_INT(LP_BURNER.oMain_Engine_Load.PV *10.0);
			modbusmap[179]:=  REAL_TO_INT(LP_BURNER.Blower_Setpoint.PV *10.0);

			modbusmap[180]:=  REAL_TO_INT(LP.oChamber_Inlet_Temp.PV *10.0);
			modbusmap[181]:=  REAL_TO_INT(LP.oChamber_Outlet_Temp.PV *10.0);



			(* burner.oEngineLoad.wAODisplay; *)
			modbusmap[215] :=	 iStandbyHeatfault; (*for debug*)

		(*parameter setting*)
		(*venting/sealing time*)
		modbusmap[190] :=	 stVentParam.MinVentTime4Flushing   ;
		modbusmap[191] :=	stVentParam.VentTimeDelay1   ;
		modbusmap[192] :=	 stVentParam.BlowerOnTime;
		modbusmap[193] :=	 stVentParam.SealingPDTLowMinTime;

		(*Regenearation time*)
		modbusmap[200] :=	 stRegenerationParam.RegenerationTimeDelay3;
		modbusmap[201] :=	 stRegenerationParam.RegenerationRunTime  ;
		modbusmap[202] :=	 stRegenerationParam.RegenerationPeriod   ; (* // hr default 300hr *)
		modbusmap[203] :=	  REAL_TO_UINT(stRegenerationParam.rChamberInletTempStable*10.0);
		modbusmap[204] :=	  REAL_TO_UINT(stRegenerationParam.rChamberInletTempStableLow*10.0);
		modbusmap[205] :=	 stRegenerationParam.ChamberInletTempHighHour;
		modbusmap[206] :=	 stRegenerationParam.ChamberOutletTempHighHour;
		modbusmap[207] :=	 REAL_TO_INT(rFlowRateTarget);

		(*==========================================================================================================*)
		(* Dosing Ready param. update 																				*)
		(*==========================================================================================================*)
		(*LP.PROCESS_SCR.BuzzerOff := hmiCmd.Bits.BuzzerOff;*)
		(* LP.PROCESS_SCR.BuzzerClear := hmiCmd.Bits.BuzzerClear;  *)
		LP.PROCESS_SCR.bSCR_AutoMan :=LP.SCR_Control_Auto.PV;
		LP.PROCESS_SCR.bDosingSystemReady :=LP.Dosing_System_Ready.PV;
		LP.PROCESS_SCR.bCooling :=  iStatusActive.Bits.CoolingActive;
		LP.PROCESS_SCR.bCoolingTimeEnable  :=valve_run.Bits.CoolingRun;
		LP.PROCESS_SCR.bDosingRun :=iStatusActive.Bits.DosingRunningActive;
		LP.PROCESS_SCR.bFlushingTimeEnable :=LP.PROCESS_SCR.bFlushingRun :=iStatusActive.Bits.FlushingActive;
		LP.PROCESS_SCR.bSupplyPumpNo := gbSupplyPumpNo;
		
		IF (LP.Engage_SCR.PV) THEN
		LP_UDC.Temp_For_Udc_Inlet_TP.Enable :=LP.Chamber_Inlet_Temp_TP.Enable:=LP_UDC.Temp_For_Udc_Outlet_TP.Enable :=LP.Chamber_Inlet_Temp_TP.Enable :=LP_UDC.Temp_For_Udc_Inlet_SP.Enable :=LP_BURNER.Burner_Allowed.AV;
		LP.Chamber_Inlet_Temp_TP.VAL:=	REAL_TO_WORD( stDosingReadyParam.ChamberTempLowLimit)   ;     (* Temp. Condition for Dosing, Chamber Inlet Temp is greater than 230,  *)
		LP_UDC.Temp_For_Udc_Outlet_TP.VAL :=  	REAL_TO_WORD( stDosingReadyParam.UDCoutletTempSetValue)   ;   (* Temp. Condition for Dosing, UDC Outlet Temp is greater than 410,  *)
		
		ELSE
		LP.Chamber_Inlet_Temp_TP.Enable :=LP_BURNER.Burner_Allowed.AV;
		(*LP_UDC.Temp_For_Udc_Outlet_TP.Enable :=LP.Chamber_Inlet_Temp_TP.Enable :=LP_BURNER.Burner_Allowed.AV;
		 LP_UDC.Temp_For_Udc_Inlet_TP.Enable :=LP_BURNER.Burner_Allowed.AV; *)
		LP_UDC.Temp_For_Udc_Inlet_SP.Enable :=LP_BURNER.Burner_Allowed.AV;
			IF (iStatus.Data= stStandbyHeat) THEN
				LP.Chamber_Inlet_Temp_TP.VAL:=	REAL_TO_WORD( BurnerSetPoint.BurnerTemp4StandbyHeat )   ;     (* Temp. Condition for Dosing, Chamber Inlet Temp is greater than 230,  *)
			ELSIF (iStatus.Data= stRegeneration) THEN
				LP.Chamber_Inlet_Temp_TP.VAL:=	REAL_TO_WORD( BurnerSetPoint.BurnerTemp4Regeneration )   ;     (* Temp. Condition for Dosing, Chamber Inlet Temp is greater than 230,  *)
			END_IF;
		
		END_IF;
		LP_UDC.Temp_For_Udc_Inlet_SP.VAL := REAL_TO_WORD(burner.oOutValue);
		
		modbusmap[217] :=	REAL_TO_WORD( stDosingReadyParam.UDCinletTempSetValue*10.0)   ;  	(* Temp. Condition for Dosing, UDC Inlet Temp is greater than 450,  *)
		modbusmap[218] :=	REAL_TO_WORD( stDosingReadyParam.UDCoutletTempSetValue*10.0)   ;   (* Temp. Condition for Dosing, UDC Outlet Temp is greater than 410,  *)
		modbusmap[219] :=	REAL_TO_WORD( stDosingReadyParam.ChamberTempLowLimit*10.0)   ;     (* Temp. Condition for Dosing, Chamber Inlet Temp is greater than 230,  *)
		modbusmap[222] :=	REAL_TO_WORD( stDosingReadyParam.rDosingReadyPIDsetPOSwEGB*10.0)   ; (* EGB_BV PID stating position,  *)
		modbusmap[223] :=	REAL_TO_WORD( stDosingReadyParam.rDosingReadyPIDsetPOS*10.0)   ; (* BSV PID Starting position *)
		modbusmap[225]  :=	REAL_TO_WORD( stDosingReadyParam.rEngineLoadMinLimit*10.0);
		modbusmap[226]  :=	REAL_TO_WORD( stDosingReadyParam.rDosingSetpointMinLimit*10.0);
		(*modbusmap[227] :=	REAL_TO_WORD( stDosingReadyParam.rUDCinletCoolingStartTemp*10.0)   ;  	(* Dosing Nozzle Cooling start temp, default is 400 degC,  *)*)

		modbusmap[220] :=	( stDosingReadyParam.NozzleCoolingTime)   ;  			(* Dosing Nozzle Cooling time, default is 10 min,  *)
		modbusmap[224] :=	( stDosingReadyParam.NozzlePurgingTime)   ;  			(* Dosing Nozzle Cooling time, default is 10 min,  *)
		modbusmap[228] :=	 stDosingParam.FlushingTimeDelay1   ;
		modbusmap[229] :=	 stDosingParam.FlushingTimeDelay2   ;
		
		modbusmap[234] :=	 stSootBlowParam.SootBlowingSolVVCount   ;
		modbusmap[235] :=	 stSootBlowParam.NormalSootBlowFrequency   ;
		modbusmap[236] :=	 stSootBlowParam.AbnormalSootBlowFrequency   ;
		modbusmap[237] :=	REAL_TO_WORD( stSootBlowParam.rSootBlowingVVOnTime)  ;
		modbusmap[238] :=	REAL_TO_WORD( stSootBlowParam.SootBlowingTimeDelay4)  ;
		modbusmap[239] := 	REAL_TO_WORD( stSootBlowParam.SootBlowingTimeDelay3 );
		modbusmap[240] :=	REAL_TO_WORD(stSootBlowParam.SootBlowingTimeDelay2 ) ;
		
		modbusmap[242] :=	REAL_TO_WORD( BurnerSetPoint.BurnerTemp4Dosing *10.0)  ;
		modbusmap[243] :=	REAL_TO_WORD( BurnerSetPoint.BurnerTemp4Regeneration *10.0)  ;
		modbusmap[244] :=	REAL_TO_WORD( BurnerSetPoint.HighSP4Regeneration *10.0)  ;
		modbusmap[245] :=	REAL_TO_WORD( BurnerSetPoint.LowSP4Regeneration *10.0)  ;
		modbusmap[246] :=	REAL_TO_WORD( BurnerSetPoint.ChamberInletTempMax4Regeneration *10.0)  ;
		modbusmap[247] :=	REAL_TO_WORD( BurnerSetPoint.ChamberInletTempMin4Regeneration *10.0)  ;
		modbusmap[248] :=	REAL_TO_WORD( BurnerSetPoint.BurnerTemp4StandbyHeat *10.0)  ;
		modbusmap[249] :=	REAL_TO_WORD( BurnerSetPoint.HighSP4StandbyHeat *10.0)  ;
		modbusmap[250] :=	REAL_TO_WORD( BurnerSetPoint.LowSP4StandbyHeat *10.0)  ;
		modbusmap[251] :=	REAL_TO_WORD( BurnerSetPoint.ChamberInletTempMax4StandbyHeat *10.0)  ;
		modbusmap[252] :=	REAL_TO_WORD( BurnerSetPoint.ChamberInletTempMin4StandbyHeat *10.0)  ;
		
		modbusmap[208] :=	 REAL_TO_WORD(rhmiCalParameter.BlowerReferenc4Venting *10.0 );
		modbusmap[209] :=	 REAL_TO_WORD(rhmiCalParameter.BlowerReferenc4Regeneration*10.0 ) ;
		modbusmap[210] :=	 REAL_TO_WORD(rhmiCalParameter.BlowerReferenc4Dosing*10.0 ) ;
		modbusmap[211] :=	 REAL_TO_WORD(rhmiCalParameter.BlowerReferenc4StandbyHeat*10.0 ) ;
		modbusmap[212] :=	 REAL_TO_WORD(rhmiCalParameter.BlowerReferenc4Sealing*10.0 ) ;
		
		modbusmap[254] :=	 stStandbyHeatParam.FlowrateStableTimeDelay4Burner  ;
		modbusmap[255] :=	 REAL_TO_WORD(stStandbyHeatParam.FlowrateStableDeviation4Burner*10.0 );
		modbusmap[256] :=	REAL_TO_WORD( stStandbyHeatParam.rUDCinletTempMaxDeviation*10.0);
		modbusmap[257] :=	REAL_TO_WORD( stStandbyHeatParam.BurnerMaxRunTime4Alarm*10.0)  ;
		modbusmap[258] := 	REAL_TO_WORD( stStandbyHeatParam.rDiameter1*10.0);
		modbusmap[259] :=	REAL_TO_WORD( stStandbyHeatParam.rDiameter2*10.0);
		
		(* // enable sol. v/v flag *)
		modbusmap[260] :=    SOL_DO_3.Data;
		modbusmap[261] :=    SOL_DO_4.Data;
		modbusmap[262] :=    SOL_DO_5.Data;
		
		modbusmap[264]:= stControlParam.Data;
		modbusmap[265]:= stSystemParam.Data;

		(* //  Inhibit Group  *)
		
		
		(* modbusmap[272] := inhibit_Gr3.Data; *)
		(* //// //// *)
		(* ///  remark!!! date to day and time, how can i do?? *)
		(* //tmpSec:=TIME2SEC(TI:= timSCRRunningNow); *)
		(* //tmpMin:=TIME2MIN(TI:= timSCRRunningNow); *)
		(* //tmpHr:=TIME2HR(TI:= timSCRRunningNow); *)
		(* //sdtDosing:=Time_TO_SDT(TI:= timSCRRunningNow); *)
		modbusmap[273] := UDINT_TO_WORD( iUreaConsumptionTotal);
		modbusmap[275] := UDINT_TO_WORD( iUreaConsumptionNow);
		
		modbusmap[276]:=INT_TO_WORD( sdtPump2.HOUR);
		modbusmap[277]:=INT_TO_WORD( sdtPump2.MINUTE);
		(* //sdtRemainTime *)
		LP.OP_Hour :=INT_TO_WORD( sdtRemainTime.HOUR);
		LP.OP_Min :=modbusmap[278]:=INT_TO_WORD( sdtRemainTime.MINUTE);
		LP.OP_Sec :=modbusmap[279]:=INT_TO_WORD( sdtRemainTime.SECOND);
		(* sdtDosing:=Time_TO_SDT(TI:= timSCRRunningTotal); *)
		(* modbusmap[280] :=INT_TO_WORD(sdtDosing.HOUR); *)
		(* modbusmap[281] :=INT_TO_WORD(sdtDosing.MINUTE); *)
		(* modbusmap[282] :=INT_TO_WORD(sdtDosing.SECOND); *)
		(* sdtDosing:=Time_TO_SDT(TI:= timSCRRunningNow);  *)
		
		(* modbusmap[284] :=INT_TO_WORD(sdtDosing.HOUR); *)
		(* modbusmap[285] :=INT_TO_WORD(sdtDosing.MINUTE); *)
		(* modbusmap[286] :=INT_TO_WORD(sdtDosing.SECOND); *)
		(*  sdtPump1:=Time_TO_SDT( datPump1RunningTime); *)
		(*  sdtPump2:=Time_TO_SDT( datPump2RunningTime); *)
		

		
		(* modbusmap[287]:=INT_TO_WORD( sdtPump1.HOUR); *)
		(* modbusmap[288]:=INT_TO_WORD( sdtPump1.MINUTE); *)
		 LP.PROCESS_SCR.iCoolingTime:= LP.PROCESS_SCR.iFlushingTime:=   modbusmap[289] := UDINT_TO_INT(uiCoolingLeftTime/10);
		(* //   heart beat count *)
		modbusmap[290] := iHeartBeatCnt;
		(* modbusmap[290] := iHeartBeatCnt; mjkim 20190417*)
		modbusmap[291] :=  MainStatus;
		(*  // main status display *)
		CASE  MainStatus OF
		 stStandbyHeat, stStandbyHeatStop:
			modbusmap[292]:= iStandbyHeatState;
		 stVenting, stVentingstop:
			modbusmap[292]:= iVentingState;
		 stSealing, stSealingstop:
			modbusmap[292]:= iSealingState;
		 stRegeneration, stRegenerationStop:
			modbusmap[292]:=   iRegenerationState;
		 stHeatingEG, stHeatingEgStop:
			modbusmap[292]:= iHeatingEGState;
		 stDosingReady, stDosingReadyStop:
			modbusmap[292]:= iDosingReadyState;
		 stUreaInjection:
			modbusmap[292]:= iUreaInjectionState;
		 stEmergencyStop:
			modbusmap[292]:= iEmergencyStopState;
		 stValveInitial:
			modbusmap[292]:= iValveInitialState;
		ELSE
			modbusmap[292]:=0;
		END_CASE
		modbusmap[293] :=  iSootblowerDelayTime;
		(* // sub state ?? *)
		modbusmap[294] :=  tyVersion;
		(*  // main software version  //  *)
		modbusmap[295] :=  tySubVersion;
		(*  // main software version  //  *)
		(* //modbusmap[296 :=  moduleStatus.Data; *)
		(* // sensor alarm update *)
		(* // real memory --> modbus memory +122 --> 123 *)
		(*  *)
		(* // system alarm and sensor alarm  *)
		
		modbusmap[300] :=  al_LP_SystemAlarm.Data; (*system alarm display*)
		modbusmap[301] :=  al_CMN_SystemAlarm.Data; (*system alarm display*)
		modbusmap[302] :=  alSensorAlarm3[1].Data;(*alarm code for display*)
		modbusmap[303] :=  alSensorAlarm3[2].Data;
		modbusmap[304] :=  alSensorAlarm3[3].Data; (* AND 16#0007;  *)
		
		modbusmap[305] :=  alSensorAlarm3[4].Data; (*alarm LowLow*)
		modbusmap[306] :=  alSensorAlarm3[5].Data;
		modbusmap[307] :=  alSensorAlarm3[6].Data;
		
		modbusmap[308] :=  alSensorAlarm3[7].Data; (*alarm Low*)
		modbusmap[309] :=  alSensorAlarm3[8].Data;
		modbusmap[310] :=  alSensorAlarm3[9].Data;
		
		modbusmap[311] :=  alSensorAlarm3[10].Data; (*alarm High*)
		modbusmap[312] :=  alSensorAlarm3[11].Data;
		modbusmap[313] :=  alSensorAlarm3[12].Data; (* AND 16#0007;  *)
		
		modbusmap[314] :=  alSensorAlarm3[13].Data; (*alarm HighHigh*)
		modbusmap[315] :=  alSensorAlarm3[14].Data;
		modbusmap[316] :=  alSensorAlarm3[15].Data; (* AND 16#0007;  *)

		Convert2Bit(in:=al_LP_SystemAlarm.Data,out=>LP.Alarm[1]);
		Convert2Bit(in:=al_CMN_SystemAlarm.Data,out=>LP.Alarm[2]);
		Convert2Bit(in:=alSensorAlarm3[1].Data,out=>LP.Alarm[3]);
		Convert2Bit(in:=alSensorAlarm3[2].Data,out=>LP.Alarm[4]);
		Convert2Bit(in:=alSensorAlarm3[3].Data,out=>LP.Alarm[5]);
		Convert2Bit(in:=alSensorAlarm3[4].Data,out=>LP.Alarm[6]);
		Convert2Bit(in:=alSensorAlarm3[5].Data,out=>LP.Alarm[7]);
		Convert2Bit(in:=alSensorAlarm3[6].Data,out=>LP.Alarm[8]);
		Convert2Bit(in:=alSensorAlarm3[7].Data,out=>LP.Alarm[9]);
		Convert2Bit(in:=alSensorAlarm3[8].Data,out=>LP.Alarm[10]);
		Convert2Bit(in:=alSensorAlarm3[9].Data,out=>LP.Alarm[11]);
		Convert2Bit(in:=alSensorAlarm3[10].Data,out=>LP.Alarm[12]);
		Convert2Bit(in:=alSensorAlarm3[11].Data,out=>LP.Alarm[13]);
		Convert2Bit(in:=alSensorAlarm3[12].Data,out=>LP.Alarm[14]);
		Convert2Bit(in:=alSensorAlarm3[13].Data,out=>LP.Alarm[15]);
		Convert2Bit(in:=alSensorAlarm3[14].Data,out=>LP.Alarm[16]);
		
		Convert2Bit(in:=warningCode.Data,out=>LP.Warning);
		
		(* Fault alarm  *)
		modbusmap[317] :=  ioFault1.Data;
		modbusmap[318] :=  ioFault2.Data;

		(* Warning alarm *)
		modbusmap[320]:= warningCode.Data;
		(*modbusmap[321]:= warningCode2.Data;*)
		modbusmap[329]:= uiPopupWarningCode;
		
		Convert_EventBit2Word();

		modbusmap[349]:= eventList0.Data;
		modbusmap[350]:= eventList1.Data;
		modbusmap[351]:= eventList2.Data;
		modbusmap[352]:= eventList3.Data;
		modbusmap[353]:= eventList4.Data;
		modbusmap[354]:= eventList5.Data;
		modbusmap[355]:= eventList6.Data;
		
		modbusmap[370] :=REAL_TO_WORD( flowrateParam.Flowrate4Regeneration);
		modbusmap[371] :=REAL_TO_WORD( flowrateParam.Flowrate4StandbyHeat);
		modbusmap[392] :=REAL_TO_WORD( flowrateParam.MinFlowrate4BurnerStart);
		modbusmap[381] :=REAL_TO_WORD( BurnerSetPoint.BurnerTemp4Dosing*10.0);
		modbusmap[382] :=REAL_TO_WORD( BurnerSetPoint.BurnerTemp4Regeneration*10.0);
		modbusmap[383] :=REAL_TO_WORD( BurnerSetPoint.HighSP4Regeneration*10.0);
		modbusmap[384] :=REAL_TO_WORD( BurnerSetPoint.LowSP4Regeneration*10.0);
		modbusmap[385] :=REAL_TO_WORD( BurnerSetPoint.ChamberInletTempMax4Regeneration*10.0);
		modbusmap[386] :=REAL_TO_WORD( BurnerSetPoint.ChamberInletTempMin4Regeneration*10.0);
		modbusmap[387] :=REAL_TO_WORD( BurnerSetPoint.BurnerTemp4StandbyHeat*10.0);
		modbusmap[388] :=REAL_TO_WORD( BurnerSetPoint.HighSP4StandbyHeat*10.0);
		modbusmap[389] :=REAL_TO_WORD( BurnerSetPoint.LowSP4StandbyHeat*10.0);
		modbusmap[390] :=REAL_TO_WORD( BurnerSetPoint.ChamberInletTempMax4StandbyHeat*10.0);
		modbusmap[391] :=REAL_TO_WORD( BurnerSetPoint.ChamberInletTempMin4StandbyHeat*10.0);
		modbusmap[393] :=REAL_TO_WORD( rhmiCalParameter.BlowerReferenc4Venting*10.0);
		modbusmap[394] :=REAL_TO_WORD( rhmiCalParameter.BlowerReferenc4Regeneration*10.0);
		modbusmap[395] :=REAL_TO_WORD( rhmiCalParameter.BlowerReferenc4Dosing*10.0);
		modbusmap[396] :=REAL_TO_WORD( rhmiCalParameter.BlowerReferenc4StandbyHeat*10.0);
		modbusmap[397] :=REAL_TO_WORD( rhmiCalParameter.BlowerReferenc4Sealing*10.0);
		
		(* // update HMI command status  *)
		modbusmap[549]  := hmiSetup.Data;
		(* modbusmap[400] := hmiCmd.Data; *)
		modbusmap[539] :=REAL_TO_WORD(rSulfurInFuelSetValue*1000.0);
		
		(* modbusmap[831] := PCW_DO.Data;  *)
		(* /////////////////////////////////////////////////////////// *)
		(* ///   Alarm set point update for display *)
		(* /////////////////////////////////////////////////////////// *)
		modbusmap[431]:= manMode2.Data;
		(*  // manual mode set  *)
		modbusmap[432]:=0;
		(*  // manmode_cmd_Run.Data;  // run command *)
		modbusmap[433]:=0;(*  // manmode_cmd_Stop.Data;  // run command *)
		(*  setting parameter update  *)

IF (LP_SET.UpdateFlag.bFileReloadRun=1) THEN (*DATA UPdate*)
	UpdateSetting:=TRUE;
	IF (UpdateSetting=TRUE) THEN
		ReloadSetting();		(*data save to memory*)
		ModbusUpdateSetting();	(*data recall from memory to program value*)
		UpdateSetting:=FALSE;
		LP_SET.UpdateFlag.bFileReloadRun:=0;
	(*ELSE
		ModbusUpdateSetting();*)
	END_IF;
ELSE
	UpdateSetting:=FALSE;
END_IF;



END_PROGRAM