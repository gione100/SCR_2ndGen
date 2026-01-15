PROGRAM SetDOValue
VAR
	DO_1_5_1  :   HDO         ;
	DO_1_5_2  :   HDO         ;
	DO_1_5_3  :   HDO         ;
	DO_1_5_4  :   HDO         ;
	DO_1_5_5  :   HDO         ;
	DO_1_5_6  :   HDO         ;
	DO_1_5_7  :   HDO         ;
	DO_1_5_8  :   HDO         ;
	DO_1_5_9  :   HDO         ;
	DO_1_5_10  :   HDO         ;
	DO_1_5_11  :   HDO         ;
	DO_1_5_12  :   HDO         ;
	DO_1_5_13  :   HDO         ;
	DO_1_5_14  :   HDO         ;
	DO_1_5_15  :   HDO         ;
	DO_1_5_16  :   HDO         ;

	DO_1_5_17  :   HDO         ;
	DO_1_5_18 :   HDO         ;
	DO_1_5_19  :   HDO         ;
	DO_1_5_20  :   HDO         ;
	DO_1_5_21  :   HDO         ;
	DO_1_5_22  :   HDO         ;
	DO_1_5_23  :   HDO         ;
	DO_1_5_24  :   HDO         ;
	DO_1_5_25  :   HDO         ;
	DO_1_5_26  :   HDO         ;
	DO_1_5_27  :   HDO         ;
	DO_1_5_28  :   HDO         ;
	DO_1_5_29  :   HDO         ;
	DO_1_5_30  :   HDO         ;
	DO_1_5_31  :   HDO         ;
	DO_1_5_32  :   HDO         ;

	DO_2_6_1  :   HDO         ;
	DO_2_6_2  :   HDO         ;
	DO_2_6_3  :   HDO         ;
	DO_2_6_4  :   HDO         ;
	DO_2_6_5  :   HDO         ;
	DO_2_6_6  :   HDO         ;
	DO_2_6_7  :   HDO         ;
	DO_2_6_8  :   HDO         ;
	DO_2_6_9  :   HDO         ;
	DO_2_6_10  :   HDO         ;
	DO_2_6_11  :   HDO         ;
	DO_2_6_12  :   HDO         ;
	DO_2_6_13  :   HDO         ;
	DO_2_6_14  :   HDO         ;
	DO_2_6_15  :   HDO         ;
	DO_2_6_16  :   HDO         ;

	DO_2_6_17  :   HDO         ;
	DO_2_6_18 :   HDO         ;
	DO_2_6_19  :   HDO         ;
	DO_2_6_20  :   HDO         ;
	DO_2_6_21  :   HDO         ;
	DO_2_6_22  :   HDO         ;
	DO_2_6_23  :   HDO         ;
	DO_2_6_24  :   HDO         ;
	DO_2_6_25  :   HDO         ;
	DO_2_6_26  :   HDO         ;
	DO_2_6_27  :   HDO         ;
	DO_2_6_28  :   HDO         ;
	DO_2_6_29  :   HDO         ;
	DO_2_6_30  :   HDO         ;
	DO_2_6_31  :   HDO         ;
	DO_2_6_32  :   HDO         ;

	DO_3_7_1  :   HDO         ;
	DO_3_7_2  :   HDO         ;
	DO_3_7_3  :   HDO         ;
	DO_3_7_4  :   HDO         ;
	DO_3_7_5  :   HDO         ;
	DO_3_7_6  :   HDO         ;
	DO_3_7_7  :   HDO         ;
	DO_3_7_8  :   HDO         ;
	DO_3_7_9  :   HDO         ;
	DO_3_7_10  :   HDO         ;
	DO_3_7_11  :   HDO         ;
	DO_3_7_12  :   HDO         ;
	DO_3_7_13  :   HDO         ;
	DO_3_7_14  :   HDO         ;
	DO_3_7_15  :   HDO         ;
	DO_3_7_16  :   HDO         ;

	DO_3_7_17  :   HDO         ;
	DO_3_7_18 :   HDO         ;
	DO_3_7_19  :   HDO         ;
	DO_3_7_20  :   HDO         ;
	DO_3_7_21  :   HDO         ;
	DO_3_7_22  :   HDO         ;
	DO_3_7_23  :   HDO         ;
	DO_3_7_24  :   HDO         ;
	DO_3_7_25  :   HDO         ;
	DO_3_7_26  :   HDO         ;
	DO_3_7_27  :   HDO         ;
	DO_3_7_28  :   HDO         ;
	DO_3_7_29  :   HDO         ;
	DO_3_7_30  :   HDO         ;
	DO_3_7_31  :   HDO         ;
	DO_3_7_32  :   HDO         ;

	DO123  :   HDO         ;
	SCRAuto_value: BOOL;
	firstmanual: BOOL;
	EXTVVReady_old_value: BOOL;
	firstauto: BOOL;
END_VAR
	modbusmap[1104].0    					  :=   LP_SET.stSystemParam[1].VAL; (* gabi 1017 *)
	modbusmap[1104].1    					  :=   LP_SET.stSystemParam[2].VAL; (* gabi 1017 *)
	modbusmap[1104].2    					  :=   LP_SET.stSystemParam[3].VAL; (* gabi 1017 *)
	modbusmap[1104].3    					  :=   LP_SET.stSystemParam[4].VAL; (* gabi 1017 *)
	modbusmap[1104].4    					  :=   LP_SET.stSystemParam[5].VAL; (* gabi 1017 *)
	modbusmap[1104].5    					  :=   LP_SET.stSystemParam[6].VAL; (* gabi 1017 *)
	modbusmap[1104].6    					  :=   LP_SET.stSystemParam[7].VAL; (* gabi 1017 *)
	modbusmap[1104].7    					  :=   LP_SET.stSystemParam[8].VAL; (* gabi 1017 *)
	modbusmap[1104].8    					  :=   LP_SET.stSystemParam[9].VAL; (* gabi 1017 *)
	modbusmap[1104].9    					  :=   LP_SET.stSystemParam[10].VAL; (* gabi 1017 *)
	modbusmap[1104].10    					  :=   LP_SET.stSystemParam[11].VAL; (* gabi 1017 *)
	modbusmap[1104].11    					  :=   LP_SET.stSystemParam[12].VAL; (* gabi 1017 *)
	modbusmap[1104].12    					  :=   LP_SET.stSystemParam[13].VAL; (* gabi 1017 *)
	modbusmap[1104].13    					  :=   LP_SET.stSystemParam[14].VAL; (* gabi 1017 *)
	modbusmap[1104].14    					  :=   LP_SET.stSystemParam[15].VAL; (* gabi 1017 *)
	modbusmap[1104].15    					  :=   LP_SET.stSystemParam[16].VAL; (* gabi 1017 *)

	modbusmap[1105].0    					  :=   LP_SET.stControlParam[1].VAL; (* gabi 1017 *)
	modbusmap[1105].1    					  :=   LP_SET.stControlParam[2].VAL; (* gabi 1017 *)
	modbusmap[1105].2    					  :=   LP_SET.stControlParam[3].VAL; (* gabi 1017 *)
	modbusmap[1105].3    					  :=   LP_SET.stControlParam[4].VAL; (* gabi 1017 *)
	modbusmap[1105].4    					  :=   LP_SET.stControlParam[5].VAL; (* gabi 1017 *)
	modbusmap[1105].5    					  :=   LP_SET.stControlParam[6].VAL; (* gabi 1017 *)
	modbusmap[1105].6    					  :=   LP_SET.stControlParam[7].VAL; (* gabi 1017 *)
	modbusmap[1105].7    					  :=   LP_SET.stControlParam[8].VAL; (* gabi 1017 *)
	modbusmap[1105].8    					  :=   LP_SET.stControlParam[9].VAL; (* gabi 1017 *)
	modbusmap[1105].9    					  :=   LP_SET.stControlParam[10].VAL; (* gabi 1017 *)
	modbusmap[1105].10    					  :=   LP_SET.stControlParam[11].VAL; (* gabi 1017 *)
	modbusmap[1105].11    					  :=   LP_SET.stControlParam[12].VAL; (* gabi 1017 *)
	modbusmap[1105].12    					  :=   LP_SET.stControlParam[13].VAL; (* gabi 1017 *)
	modbusmap[1105].13    					  :=   LP_SET.stControlParam[14].VAL; (* gabi 1017 *)
	modbusmap[1105].14    					  :=   LP_SET.stControlParam[15].VAL; (* gabi 1017 *)
	modbusmap[1105].15    					  :=   LP_SET.stControlParam[16].VAL; (* gabi 1017 *)

	LP.Blower_No1_Sol_VV.AV :=DO_3.Data.0 ;
	LP.Blower_No2_Sol_VV.AV :=DO_3.Data.1 ;
	LP.Blower_No3_Sol_VV.AV :=DO_3.Data.2 ;
	LP.Blower_No4_Sol_VV.AV :=DO_3.Data.3 ;
	LP.Blower_No5_Sol_VV.AV :=DO_3.Data.4 ;
	LP.Blower_No6_Sol_VV.AV :=DO_3.Data.5 ;
	LP.Blower_No7_Sol_VV.AV :=DO_3.Data.6 ;
	LP.Blower_No8_Sol_VV.AV :=DO_3.Data.7 ;
	LP.Blower_No9_Sol_VV.AV :=DO_3.Data.8 ;
	LP.Blower_No10_Sol_VV.AV :=DO_3.Data.9 ;
	LP.Blower_No11_Sol_VV.AV :=DO_3.Data.10 ;
	LP.Blower_No12_Sol_VV.AV :=DO_3.Data.11 ;
	LP.Blower_No13_Sol_VV.AV :=DO_3.Data.12 ;
	LP.Blower_No14_Sol_VV.AV :=DO_3.Data.13 ;
	LP.Blower_No15_Sol_VV.AV :=DO_3.Data.14 ;
	LP.Blower_No16_Sol_VV.AV :=DO_3.Data.15 ;
	
	LP.Blower_No17_Sol_VV.AV :=DO_4.Data.0 ;
	LP.Blower_No18_Sol_VV.AV :=DO_4.Data.1 ;
	LP.Blower_No19_Sol_VV.AV :=DO_4.Data.2 ;
	LP.Blower_No20_Sol_VV.AV :=DO_4.Data.3 ;
	LP.Blower_No21_Sol_VV.AV :=DO_4.Data.4 ;
	LP.Blower_No22_Sol_VV.AV :=DO_4.Data.5 ;
	LP.Blower_No23_Sol_VV.AV :=DO_4.Data.6 ;
	LP.Blower_No24_Sol_VV.AV :=DO_4.Data.7 ;
	LP.Blower_No25_Sol_VV.AV :=DO_4.Data.8 ;
	LP.Blower_No26_Sol_VV.AV :=DO_4.Data.9 ;
	LP.Blower_No27_Sol_VV.AV :=DO_4.Data.10 ;
	LP.Blower_No28_Sol_VV.AV :=DO_4.Data.11 ;
	LP.Blower_No29_Sol_VV.AV :=DO_4.Data.12 ;
	LP.Blower_No30_Sol_VV.AV :=DO_4.Data.13 ;
	LP.Blower_No31_Sol_VV.AV :=DO_4.Data.14 ;
	LP.Blower_No32_Sol_VV.AV :=DO_4.Data.15 ;

	LP.Blower_No33_Sol_VV.AV :=DO_5.Data.0 ;
	LP.Blower_No34_Sol_VV.AV :=DO_5.Data.1 ;
	LP.Blower_No35_Sol_VV.AV :=DO_5.Data.2 ;
	LP.Blower_No36_Sol_VV.AV :=DO_5.Data.3 ;

(*	SupplyPumpAuto_value:=CMN.Supply_Pump_Auto.AV;
	LP.boSupplyPumpAutoSelect.VAL:=SupplyPumpAuto_value;
	SCRAuto_value:=LP.SCR_Control_Auto.AV  ;
	LP.boSCRControlAutoSelect.VAL:=	SCRAuto_value;
*)

	IF (RBV.iValveClose=TRUE AND RBV.iValveOpen=FALSE)THEN
		IF( LP.RSV_Open_Cmd.AV= 0 AND LP.RSV_Open_Cmd.Man= 0)THEN (* automode 1: open, 0: close*)
			LP.RSV_Open_Cmd.AV:=1;
			Iofault1.Bits.RSV_Fault:=TRUE;
		END_IF

		IF( LP.RSV_Open_Cmd.SV= 1 AND LP.RSV_Open_Cmd.Man= 1)THEN (*manual mode/ reverse mode 0: open, 1: close*)
			LP.RSV_Open_Cmd.SV:=0;
			Iofault1.Bits.RSV_Fault:=TRUE;
		END_IF
	END_IF

	IF (RSV.iValveClose=TRUE OR RTV.iFeedbackPosition<=5 )THEN
		IF( LP.RBV_Open_Cmd.AV= 0 AND LP.RBV_Open_Cmd.Man= 0)THEN (* automode 1: open, 0: close*)
			LP.RBV_Open_Cmd.AV:=1;
			Iofault1.Bits.RBV_Fault:=TRUE;
		END_IF

		IF( LP.RBV_Open_Cmd.SV= 1 AND LP.RBV_Open_Cmd.Man= 1)THEN (*reverse mode 0: open, 1: close*)
			LP.RBV_Open_Cmd.SV:=0;
			Iofault1.Bits.RBV_Fault:=TRUE;
		END_IF
	END_IF

	IF(LP.Reset.PV=1)THEN
		Iofault1.Bits.RBV_Fault:=FALSE;
		Iofault1.Bits.RSV_Fault:=FALSE;
	END_IF

	LP.DO_Test.AV := iStatusActive.Bits.HeartBeatFlag;
	DO123(IN :=LP.DO_Test);

	DO_1_5_1( IN := LP.ASV_Open_Cmd )                        ;
	DO_1_5_2( IN := LP.BTV_Open_Cmd )                        ;
	DO_1_5_3( IN := LP.RSV_Open_Cmd )                        ;
	DO_1_5_4( IN := LP.RBV_Open_Cmd )                        ;
	DO_1_5_5( IN := LP.EGB_SV_Open_Cmd )                     ;
	DO_1_5_6( IN := LP.Dosing_System_Ready )                 ;
	DO_1_5_7( IN := LP.Reducing_Agent_Available )            ;
	DO_1_5_8( IN := LP.Ext_Valve_Sys_Ready )                 ;
	DO_1_5_9( IN := LP.All_Flow_Through )                    ;
	DO_1_5_10( IN := LP.Regeneration_Active )                 ;
	DO_1_5_11( IN := LP.Dosing_Sys_Flush_Seq_Running )        ;
	DO_1_5_12( IN := LP.SCR_Common_Alarm )                    ;
	DO_1_5_13( IN := LP.Catalyst_Diagnosis_Active )           ;
	DO_1_5_14( IN :=LP.SCR_Active )         ;

	DO_1_5_21( IN := LP_BURNER.Blower_Allowed )               ;
	DO_1_5_22( IN := LP_BURNER.Blower_Reset )                 ;
	DO_1_5_23( IN := LP_BURNER.Burner_Allowed )               ;
	DO_1_5_24( IN := LP_BURNER.Burner_FO_Enable )             ;
	DO_1_5_25( IN := LP_BURNER.Emcy_Stop_For_Burner_Fuel_Pump ) ;
	DO_1_5_26( IN := LP.Dosing_Urea_Inlet_Sol_VV )            ;
	DO_1_5_27( IN := LP.Dosing_Air_Inlet_Sol_VV )             ;
	DO_1_5_28( IN := LP.Dosing_Purging_Sol_VV )               ;

	DO_2_6_1( IN := LP.Regeneration_Ready_AMS )              ;
	DO_2_6_2( IN := LP.Regeneration_Running_AMS )            ;
	DO_2_6_3( IN := LP.Standby_Heat_Ready_AMS )              ;
	DO_2_6_4( IN := LP.Standby_Heat_Running_AMS )            ;
	DO_2_6_5( IN := LP.SCR_Auto_Mode_AMS )                   ;

	DO_2_6_8( IN := LP.Dosing_Running_AMS )                  ;
	DO_2_6_9( IN := LP.Local_Stop_AMS )                      ;
	DO_2_6_10( IN := LP.SCR_Common_Alarm_AMS )                ;
	DO_2_6_11( IN := LP.Burner_FO_Run_AMS )                   ;
	DO_2_6_12( IN := LP.Burner_FO_Stop_AMS )                  ;

	DO_2_6_15( IN := LP.Burner_FO_Run_Request )               ;

	DO_2_6_17( IN := LP.Blower_No1_Sol_VV )                   ;
	DO_2_6_18( IN := LP.Blower_No2_Sol_VV )                   ;
	DO_2_6_19( IN := LP.Blower_No3_Sol_VV )                   ;
	DO_2_6_20( IN := LP.Blower_No4_Sol_VV )                   ;
	DO_2_6_21( IN := LP.Blower_No5_Sol_VV )                   ;
	DO_2_6_22( IN := LP.Blower_No6_Sol_VV )                   ;
	DO_2_6_23( IN := LP.Blower_No7_Sol_VV )                   ;
	DO_2_6_24( IN := LP.Blower_No8_Sol_VV )                   ;
	DO_2_6_25( IN := LP.Blower_No9_Sol_VV )                   ;
	DO_2_6_26( IN := LP.Blower_No10_Sol_VV )                  ;
	DO_2_6_27( IN := LP.Blower_No11_Sol_VV )                  ;
	DO_2_6_28( IN := LP.Blower_No12_Sol_VV )                  ;
	DO_2_6_29( IN := LP.Blower_No13_Sol_VV )                  ;
	DO_2_6_30( IN := LP.Blower_No14_Sol_VV )                 ;
	DO_2_6_31( IN := LP.Blower_No15_Sol_VV )                 ;
	DO_2_6_32( IN := LP.Blower_No16_Sol_VV )                 ;

	DO_3_7_1( IN := LP.Blower_No17_Sol_VV )                 ;
	DO_3_7_2( IN := LP.Blower_No18_Sol_VV )                 ;
	DO_3_7_3( IN := LP.Blower_No19_Sol_VV )                 ;
	DO_3_7_4( IN := LP.Blower_No20_Sol_VV )                 ;
	DO_3_7_5( IN := LP.Blower_No21_Sol_VV )                 ;
	DO_3_7_6( IN := LP.Blower_No22_Sol_VV )                 ;
	DO_3_7_7( IN := LP.Blower_No23_Sol_VV )                 ;
	DO_3_7_8( IN := LP.Blower_No24_Sol_VV )                 ;
	DO_3_7_9( IN := LP.Blower_No25_Sol_VV )                 ;
	DO_3_7_10( IN := LP.Blower_No26_Sol_VV )                 ;
	DO_3_7_11( IN := LP.Blower_No27_Sol_VV )                 ;
	DO_3_7_12( IN := LP.Blower_No28_Sol_VV )                 ;
	DO_3_7_13( IN := LP.Blower_No29_Sol_VV )                 ;
	DO_3_7_14( IN := LP.Blower_No30_Sol_VV )                 ;
	DO_3_7_15( IN := LP.Blower_No31_Sol_VV )                 ;
	DO_3_7_16( IN := LP.Blower_No32_Sol_VV )                 ;

	DO_3_7_17( IN := LP.Blower_No33_Sol_VV )                 ;
	DO_3_7_18( IN := LP.Blower_No34_Sol_VV )                 ;
	DO_3_7_19( IN := LP.Blower_No35_Sol_VV )                 ;
	DO_3_7_20( IN := LP.Blower_No36_Sol_VV )                 ;
(*	DO_3_7_21( IN := LP.Blower_No37_Sol_VV )                 ;
	DO_3_7_22( IN := LP.Blower_No38_Sol_VV )                 ;
	DO_3_7_23( IN := LP.Blower_No39_Sol_VV )                 ;
	DO_3_7_24( IN := LP.Blower_No40_Sol_VV )                 ;*)

	DO_0_Law.Data.0 :=DO_0_Law.Bits.ASV_Cmd :=LP.ASV_Open_Cmd.PV;
	DO_0_Law.Data.1 :=DO_0_Law.Bits.BTV_Cmd :=LP.BTV_Open_Cmd.PV;
	DO_0_Law.Data.2 :=DO_0_Law.Bits.RSV_Cmd :=LP.RSV_Open_Cmd.PV;
	DO_0_Law.Data.3 :=DO_0_Law.Bits.RBV_Cmd :=LP.RBV_Open_Cmd.PV;
	DO_0_Law.Data.4 :=DO_0_Law.Bits.EGB_SV_Cmd :=LP.EGB_SV_Open_Cmd.PV;
	DO_0_Law.Data.5 :=DO_0_Law.Bits.Dosing_Ready :=LP.Dosing_System_Ready.PV;
	DO_0_Law.Data.6 :=DO_0_Law.Bits.ReducingAgentInjAvailable :=LP.Reducing_Agent_Available.PV;
	DO_0_Law.Data.7 :=DO_0_Law.Bits.ExtVV_Ready :=LP.Ext_Valve_Sys_Ready.PV;
	DO_0_Law.Data.8 :=DO_0_Law.Bits.AllFlowSCR :=LP.All_Flow_Through.PV;
	DO_0_Law.Data.9 :=DO_0_Law.Bits.RegenerationActive :=LP.Regeneration_Active.PV;
(*	DO_0_Law.Data.10 :=DO_0_Law.Bits.Dosing_FlushSeqRun :=LP.Dosing_Sys_Flush_Seq_Running.VAL;*)
	DO_0_Law.Data.11 :=DO_0_Law.Bits.SCR_CommonAlarm2ECR :=LP.SCR_Common_Alarm.PV;
(*	DO_0_Law.Data.12 :=DO_0_Law.Bits.CatalystDiagnosisActive :=LP.Catalyst_Diagnosis_Active.VAL;*)
	DO_0_Law.Data.13 :=DO_0_Law.Bits.SCRActive :=LP.SCR_Active.PV;

	DO_1_Law.Data.4 :=DO_1_Law.Bits.BlowerAllowed :=LP_BURNER.Blower_Allowed.VAL;
	DO_1_Law.Data.5 :=DO_1_Law.Bits.BlowerReset :=LP_BURNER.Blower_Reset.VAL;
	DO_1_Law.Data.6 :=DO_1_Law.Bits.BurnerAllowed :=LP_BURNER.Burner_Allowed.VAL;
	DO_1_Law.Data.7 :=DO_1_Law.Bits.BurnerFOEnable :=LP_BURNER.Burner_FO_Enable.VAL;
	DO_1_Law.Data.8 :=DO_1_Law.Bits.SCR_Active :=LP.SCR_Active.VAL;
	DO_1_Law.Data.9 :=DO_1_Law.Bits.DosingUreaInletSolVV :=LP.Dosing_Urea_Inlet_Sol_VV.VAL;
	DO_1_Law.Data.10 :=DO_1_Law.Bits.DosingAirInletSolVV :=LP.Dosing_Air_Inlet_Sol_VV.VAL;
	DO_1_Law.Data.11 :=DO_1_Law.Bits.DosingPurgingSolVV :=LP.Dosing_Purging_Sol_VV.VAL;

	DO_2_Law.Data.0 :=DO_2_Law.Bits.RegenerationReady :=LP.Regeneration_Ready_AMS.VAL;
	DO_2_Law.Data.1 :=DO_2_Law.Bits.RegenerationRunning :=LP.Regeneration_Running_AMS.VAL;
	DO_2_Law.Data.2 :=DO_2_Law.Bits.StandbyHeatReady :=LP.Standby_Heat_Ready_AMS.VAL;
	DO_2_Law.Data.3 :=DO_2_Law.Bits.StandbyHeatRunning :=LP.Standby_Heat_Running_AMS.VAL;
	DO_2_Law.Data.4 :=DO_2_Law.Bits.SCR_Mode :=LP.SCR_Auto_Mode_AMS.VAL;

	DO_2_Law.Data.7 :=DO_2_Law.Bits.DosingRunning :=LP.Dosing_Running_AMS.VAL;
	DO_2_Law.Data.8 :=DO_2_Law.Bits.LocalStop :=LP.Local_Stop_AMS.VAL;
	DO_2_Law.Data.9 :=DO_2_Law.Bits.SCRCommonAlarm :=LP.SCR_Common_Alarm_AMS.VAL;
	DO_2_Law.Data.10 :=DO_2_Law.Bits.BurnerFORunStop :=LP.Burner_FO_Run_AMS.VAL;
	DO_2_Law.Data.11 :=DO_2_Law.Bits.BurnerFOStop :=LP.Burner_FO_Stop_AMS.VAL;

	DO_2_Law.Data.14 :=DO_2_Law.Bits.Burner_FO_Run_Request :=LP.Burner_FO_Run_Request.VAL;
(*	DO_2_Law.Data.15 :=DO_2_Law.Bits.XFD_FAN_Run_Request :=LP.XFD_FAN_Run_Request.VAL;*)

	DO_3_Law.Data.0 :=DO_3_Law.Bits.BlowerSolVVNo01 :=LP.Blower_No1_Sol_VV.PV;
	DO_3_Law.Data.1 :=DO_3_Law.Bits.BlowerSolVVNo02 :=LP.Blower_No2_Sol_VV.PV;
	DO_3_Law.Data.2 :=DO_3_Law.Bits.BlowerSolVVNo03 :=LP.Blower_No3_Sol_VV.PV;
	DO_3_Law.Data.3 :=DO_3_Law.Bits.BlowerSolVVNo04 :=LP.Blower_No4_Sol_VV.PV;
	DO_3_Law.Data.4 :=DO_3_Law.Bits.BlowerSolVVNo05 :=LP.Blower_No5_Sol_VV.PV;
	DO_3_Law.Data.5 :=DO_3_Law.Bits.BlowerSolVVNo06 :=LP.Blower_No6_Sol_VV.PV;
	DO_3_Law.Data.6 :=DO_3_Law.Bits.BlowerSolVVNo07 :=LP.Blower_No7_Sol_VV.PV;
	DO_3_Law.Data.7 :=DO_3_Law.Bits.BlowerSolVVNo08 :=LP.Blower_No8_Sol_VV.PV;
	DO_3_Law.Data.8 :=DO_3_Law.Bits.BlowerSolVVNo09 :=LP.Blower_No9_Sol_VV.PV;
	DO_3_Law.Data.9 :=DO_3_Law.Bits.BlowerSolVVNo10:=LP.Blower_No10_Sol_VV.PV;
	DO_3_Law.Data.10 :=DO_3_Law.Bits.BlowerSolVVNo11:=LP.Blower_No11_Sol_VV.PV;
	DO_3_Law.Data.11 :=DO_3_Law.Bits.BlowerSolVVNo12 :=LP.Blower_No12_Sol_VV.PV;
	DO_3_Law.Data.12 :=DO_3_Law.Bits.BlowerSolVVNo13 :=LP.Blower_No13_Sol_VV.PV;
	DO_3_Law.Data.13 :=DO_3_Law.Bits.BlowerSolVVNo14 :=LP.Blower_No14_Sol_VV.PV;
	DO_3_Law.Data.14 :=DO_3_Law.Bits.BlowerSolVVNo15 :=LP.Blower_No15_Sol_VV.PV;
	DO_3_Law.Data.15 :=DO_3_Law.Bits.BlowerSolVVNo16 :=LP.Blower_No16_Sol_VV.PV;

	DO_4_Law.Data.0 :=DO_4_Law.Bits.BlowerSolVVNo17 :=LP.Blower_No17_Sol_VV.PV;
	DO_4_Law.Data.1 :=DO_4_Law.Bits.BlowerSolVVNo18 :=LP.Blower_No18_Sol_VV.PV;
	DO_4_Law.Data.2 :=DO_4_Law.Bits.BlowerSolVVNo19 :=LP.Blower_No19_Sol_VV.PV;
	DO_4_Law.Data.3 :=DO_4_Law.Bits.BlowerSolVVNo20 :=LP.Blower_No20_Sol_VV.PV;
	DO_4_Law.Data.4 :=DO_4_Law.Bits.BlowerSolVVNo21 :=LP.Blower_No21_Sol_VV.PV;
	DO_4_Law.Data.5 :=DO_4_Law.Bits.BlowerSolVVNo22 :=LP.Blower_No22_Sol_VV.PV;
	DO_4_Law.Data.6 :=DO_4_Law.Bits.BlowerSolVVNo23 :=LP.Blower_No23_Sol_VV.PV;
	DO_4_Law.Data.7 :=DO_4_Law.Bits.BlowerSolVVNo24 :=LP.Blower_No24_Sol_VV.PV;
	DO_4_Law.Data.8 :=DO_4_Law.Bits.BlowerSolVVNo25 :=LP.Blower_No25_Sol_VV.PV;
	DO_4_Law.Data.9 :=DO_4_Law.Bits.BlowerSolVVNo26:=LP.Blower_No26_Sol_VV.PV;
	DO_4_Law.Data.10 :=DO_4_Law.Bits.BlowerSolVVNo27:=LP.Blower_No27_Sol_VV.PV;
	DO_4_Law.Data.11 :=DO_4_Law.Bits.BlowerSolVVNo28 :=LP.Blower_No28_Sol_VV.PV;
	DO_4_Law.Data.12 :=DO_4_Law.Bits.BlowerSolVVNo29 :=LP.Blower_No29_Sol_VV.PV;
	DO_4_Law.Data.13 :=DO_4_Law.Bits.BlowerSolVVNo30 :=LP.Blower_No30_Sol_VV.PV;
	DO_4_Law.Data.14 :=DO_4_Law.Bits.BlowerSolVVNo31 :=LP.Blower_No31_Sol_VV.PV;
	DO_4_Law.Data.15 :=DO_4_Law.Bits.BlowerSolVVNo32 :=LP.Blower_No32_Sol_VV.PV;

	DO_5_Law.Data.1 :=DO_5_Law.Bits.BlowerSolVVNo33 :=LP.Blower_No33_Sol_VV.PV;
	DO_5_Law.Data.2 :=DO_5_Law.Bits.BlowerSolVVNo34 :=LP.Blower_No34_Sol_VV.PV;
	DO_5_Law.Data.3 :=DO_5_Law.Bits.BlowerSolVVNo35 :=LP.Blower_No35_Sol_VV.PV;
	DO_5_Law.Data.4 :=DO_5_Law.Bits.BlowerSolVVNo36 :=LP.Blower_No36_Sol_VV.PV;

	manMode1.Bits.ASV_ManMode :=  DO_0_AutoFlag.Data.0 :=DO_0_AutoFlag.Bits.ASV_Cmd :=LP.ASV_Open_Cmd.Man;
	manMode1.Bits.BTV_ManMode :=DO_0_AutoFlag.Data.1 :=DO_0_AutoFlag.Bits.BTV_Cmd :=LP.BTV_Open_Cmd.Man;
	manMode1.Bits.RSV_ManMode :=DO_0_AutoFlag.Data.2 :=DO_0_AutoFlag.Bits.RSV_Cmd :=LP.RSV_Open_Cmd.Man;
	manMode1.Bits.RBV_ManMode :=DO_0_AutoFlag.Data.3 :=DO_0_AutoFlag.Bits.RBV_Cmd :=LP.RBV_Open_Cmd.Man;
	manMode1.Bits.EGB_SV_ManMode :=DO_0_AutoFlag.Data.4 :=DO_0_AutoFlag.Bits.EGB_SV_Cmd :=LP.EGB_SV_Open_Cmd.Man;

								DO_0_AutoFlag.Data.5 :=DO_0_AutoFlag.Bits.Dosing_Ready :=LP.Dosing_System_Ready.Man;
								DO_0_AutoFlag.Data.6 :=DO_0_AutoFlag.Bits.ReducingAgentInjAvailable :=LP.Reducing_Agent_Available.Man;
								DO_0_AutoFlag.Data.7 :=DO_0_AutoFlag.Bits.ExtVV_Ready :=LP.Ext_Valve_Sys_Ready.Man;
								DO_0_AutoFlag.Data.8 :=DO_0_AutoFlag.Bits.AllFlowSCR :=LP.All_Flow_Through.Man;
								DO_0_AutoFlag.Data.9 :=DO_0_AutoFlag.Bits.RegenerationActive :=LP.Regeneration_Active.Man;
								DO_0_AutoFlag.Data.10 :=DO_0_AutoFlag.Bits.Dosing_FlushSeqRun :=LP.Dosing_Sys_Flush_Seq_Running.Man;
								DO_0_AutoFlag.Data.11 :=DO_0_AutoFlag.Bits.SCR_CommonAlarm2ECR :=LP.SCR_Common_Alarm.Man;
								DO_0_AutoFlag.Data.12 :=DO_0_AutoFlag.Bits.CatalystDiagnosisActive :=LP.Catalyst_Diagnosis_Active.Man;
								DO_0_AutoFlag.Data.13 :=DO_0_AutoFlag.Bits.SCRActive :=LP.SCR_Active.Man;


								DO_1_AutoFlag.Data.4 :=DO_1_AutoFlag.Bits.BlowerAllowed :=LP_BURNER.Blower_Allowed.Man;
								DO_1_AutoFlag.Data.5 :=DO_1_AutoFlag.Bits.BlowerReset :=LP_BURNER.Blower_Reset.Man;
								DO_1_AutoFlag.Data.6 :=DO_1_AutoFlag.Bits.BurnerAllowed :=LP_BURNER.Burner_Allowed.Man;
								DO_1_AutoFlag.Data.7 :=DO_1_AutoFlag.Bits.BurnerFOEnable :=LP_BURNER.Burner_FO_Enable.Man;
								DO_1_AutoFlag.Data.8 :=DO_1_AutoFlag.Bits.SCR_Active :=LP.SCR_Active.Man;
								DO_1_AutoFlag.Data.9 :=DO_1_AutoFlag.Bits.DosingUreaInletSolVV :=LP.Dosing_Urea_Inlet_Sol_VV.Man;
								DO_1_AutoFlag.Data.10 :=DO_1_AutoFlag.Bits.DosingAirInletSolVV :=LP.Dosing_Air_Inlet_Sol_VV.Man;
								DO_1_AutoFlag.Data.11 :=DO_1_AutoFlag.Bits.DosingPurgingSolVV :=LP.Dosing_Purging_Sol_VV.Man;

								DO_1_AutoFlag.Data.12 :=DO_1_AutoFlag.Bits.boSupplyPumpAutoSelect :=LP.boSupplyPumpAutoSelect.Man;
								DO_1_AutoFlag.Data.13 :=DO_1_AutoFlag.Bits.boESDReset :=LP.boESDReset.Man;
								DO_1_AutoFlag.Data.14 :=DO_1_AutoFlag.Bits.boEmergencyStop :=LP.boEmergencyStop.Man;
								DO_1_AutoFlag.Data.15 :=DO_1_AutoFlag.Bits.boSCRControlAutoSelect :=LP.boSCRControlAutoSelect.Man;

								DO_2_AutoFlag.Data.0 :=DO_2_AutoFlag.Bits.RegenerationReady :=LP.Regeneration_Ready_AMS.Man;
								DO_2_AutoFlag.Data.1 :=DO_2_AutoFlag.Bits.RegenerationRunning :=LP.Regeneration_Running_AMS.Man;
								DO_2_AutoFlag.Data.2 :=DO_2_AutoFlag.Bits.StandbyHeatReady :=LP.Standby_Heat_Ready_AMS.Man;
								DO_2_AutoFlag.Data.3 :=DO_2_AutoFlag.Bits.StandbyHeatRunning :=LP.Standby_Heat_Running_AMS.Man;
								DO_2_AutoFlag.Data.4 :=DO_2_AutoFlag.Bits.SCR_Mode :=LP.SCR_Auto_Mode_AMS.Man;
								DO_2_AutoFlag.Data.5 :=DO_2_AutoFlag.Bits.No1SupplyPumpRunning :=No1_Supply.Pump_Running_AMS.Man;
								DO_2_AutoFlag.Data.6 :=DO_2_AutoFlag.Bits.No2SupplyPumpRunning :=No2_Supply.Pump_Running_AMS.Man;
								DO_2_AutoFlag.Data.7 :=DO_2_AutoFlag.Bits.DosingRunning :=LP.Dosing_Running_AMS.Man;
								DO_2_AutoFlag.Data.8 :=DO_2_AutoFlag.Bits.LocalStop :=LP.Local_Stop_AMS.Man;
								DO_2_AutoFlag.Data.9 :=DO_2_AutoFlag.Bits.SCRCommonAlarm :=LP.SCR_Common_Alarm_AMS.Man;
								DO_2_AutoFlag.Data.10 :=DO_2_AutoFlag.Bits.BurnerFORunStop :=LP.Burner_FO_Run_AMS.Man;
								DO_2_AutoFlag.Data.11 :=DO_2_AutoFlag.Bits.BurnerFOStop :=LP.Burner_FO_Stop_AMS.Man;
								DO_2_AutoFlag.Data.14 :=DO_2_AutoFlag.Bits.Burner_FO_Run_Request :=LP.Burner_FO_Run_Request.Man;
								DO_2_AutoFlag.Data.15 :=DO_2_AutoFlag.Bits.XFD_FAN_Run_Request :=LP.XFD_FAN_Run_Request.Man;

								DO_3_AutoFlag.Data.0 :=DO_3_AutoFlag.Bits.BlowerSolVVNo01 :=LP.Blower_No1_Sol_VV.Man;
								DO_3_AutoFlag.Data.1 :=DO_3_AutoFlag.Bits.BlowerSolVVNo02 :=LP.Blower_No2_Sol_VV.Man;
								DO_3_AutoFlag.Data.2 :=DO_3_AutoFlag.Bits.BlowerSolVVNo03 :=LP.Blower_No3_Sol_VV.Man;
								DO_3_AutoFlag.Data.3 :=DO_3_AutoFlag.Bits.BlowerSolVVNo04 :=LP.Blower_No4_Sol_VV.Man;
								DO_3_AutoFlag.Data.4 :=DO_3_AutoFlag.Bits.BlowerSolVVNo05 :=LP.Blower_No5_Sol_VV.Man;
								DO_3_AutoFlag.Data.5 :=DO_3_AutoFlag.Bits.BlowerSolVVNo06 :=LP.Blower_No6_Sol_VV.Man;
								DO_3_AutoFlag.Data.6 :=DO_3_AutoFlag.Bits.BlowerSolVVNo07 :=LP.Blower_No7_Sol_VV.Man;
								DO_3_AutoFlag.Data.7 :=DO_3_AutoFlag.Bits.BlowerSolVVNo08 :=LP.Blower_No8_Sol_VV.Man;
								DO_3_AutoFlag.Data.8 :=DO_3_AutoFlag.Bits.BlowerSolVVNo09 :=LP.Blower_No9_Sol_VV.Man;
								DO_3_AutoFlag.Data.9 :=DO_3_AutoFlag.Bits.BlowerSolVVNo10 :=LP.Blower_No10_Sol_VV.Man;
								DO_3_AutoFlag.Data.10 :=DO_3_AutoFlag.Bits.BlowerSolVVNo11 :=LP.Blower_No11_Sol_VV.Man;
								DO_3_AutoFlag.Data.11 :=DO_3_AutoFlag.Bits.BlowerSolVVNo12 :=LP.Blower_No12_Sol_VV.Man;
								DO_3_AutoFlag.Data.12 :=DO_3_AutoFlag.Bits.BlowerSolVVNo13 :=LP.Blower_No13_Sol_VV.Man;
								DO_3_AutoFlag.Data.13 :=DO_3_AutoFlag.Bits.BlowerSolVVNo14 :=LP.Blower_No14_Sol_VV.Man;
								DO_3_AutoFlag.Data.14 :=DO_3_AutoFlag.Bits.BlowerSolVVNo15 :=LP.Blower_No15_Sol_VV.Man;
								DO_3_AutoFlag.Data.15 :=DO_3_AutoFlag.Bits.BlowerSolVVNo16 :=LP.Blower_No16_Sol_VV.Man;
								
								DO_4_AutoFlag.Data.0 :=DO_4_AutoFlag.Bits.BlowerSolVVNo17 :=LP.Blower_No17_Sol_VV.Man;
								DO_4_AutoFlag.Data.1 :=DO_4_AutoFlag.Bits.BlowerSolVVNo18 :=LP.Blower_No18_Sol_VV.Man;
								DO_4_AutoFlag.Data.2 :=DO_4_AutoFlag.Bits.BlowerSolVVNo19 :=LP.Blower_No19_Sol_VV.Man;
								DO_4_AutoFlag.Data.3 :=DO_4_AutoFlag.Bits.BlowerSolVVNo20 :=LP.Blower_No20_Sol_VV.Man;
								DO_4_AutoFlag.Data.4 :=DO_4_AutoFlag.Bits.BlowerSolVVNo21 :=LP.Blower_No21_Sol_VV.Man;
								DO_4_AutoFlag.Data.5 :=DO_4_AutoFlag.Bits.BlowerSolVVNo22 :=LP.Blower_No22_Sol_VV.Man;
								DO_4_AutoFlag.Data.6 :=DO_4_AutoFlag.Bits.BlowerSolVVNo23 :=LP.Blower_No23_Sol_VV.Man;
								DO_4_AutoFlag.Data.7 :=DO_4_AutoFlag.Bits.BlowerSolVVNo24 :=LP.Blower_No24_Sol_VV.Man;
								DO_4_AutoFlag.Data.8 :=DO_4_AutoFlag.Bits.BlowerSolVVNo25 :=LP.Blower_No25_Sol_VV.Man;
								DO_4_AutoFlag.Data.9 :=DO_4_AutoFlag.Bits.BlowerSolVVNo26 :=LP.Blower_No26_Sol_VV.Man;
								DO_4_AutoFlag.Data.10 :=DO_4_AutoFlag.Bits.BlowerSolVVNo27 :=LP.Blower_No27_Sol_VV.Man;
								DO_4_AutoFlag.Data.11 :=DO_4_AutoFlag.Bits.BlowerSolVVNo28 :=LP.Blower_No28_Sol_VV.Man;
								DO_4_AutoFlag.Data.12 :=DO_4_AutoFlag.Bits.BlowerSolVVNo29 :=LP.Blower_No29_Sol_VV.Man;
								DO_4_AutoFlag.Data.13 :=DO_4_AutoFlag.Bits.BlowerSolVVNo30 :=LP.Blower_No30_Sol_VV.Man;
								DO_4_AutoFlag.Data.14 :=DO_4_AutoFlag.Bits.BlowerSolVVNo31 :=LP.Blower_No31_Sol_VV.Man;
								DO_4_AutoFlag.Data.15 :=DO_4_AutoFlag.Bits.BlowerSolVVNo32 :=LP.Blower_No32_Sol_VV.Man;
								
								DO_5_AutoFlag.Data.0 :=DO_5_AutoFlag.Bits.BlowerSolVVNo33 :=LP.Blower_No33_Sol_VV.Man;
								DO_5_AutoFlag.Data.1 :=DO_5_AutoFlag.Bits.BlowerSolVVNo34 :=LP.Blower_No34_Sol_VV.Man;
								DO_5_AutoFlag.Data.2 :=DO_5_AutoFlag.Bits.BlowerSolVVNo35 :=LP.Blower_No35_Sol_VV.Man;
								DO_5_AutoFlag.Data.3 :=DO_5_AutoFlag.Bits.BlowerSolVVNo36 :=LP.Blower_No36_Sol_VV.Man;
(*								DO_5_AutoFlag.Data.4 :=DO_5_AutoFlag.Bits.BlowerSolVVNo37 :=LP.Blower_No37_Sol_VV.Man;
								DO_5_AutoFlag.Data.5 :=DO_5_AutoFlag.Bits.BlowerSolVVNo38 :=LP.Blower_No38_Sol_VV.Man;
								DO_5_AutoFlag.Data.6 :=DO_5_AutoFlag.Bits.BlowerSolVVNo39 :=LP.Blower_No39_Sol_VV.Man;
								DO_5_AutoFlag.Data.7 :=DO_5_AutoFlag.Bits.BlowerSolVVNo40 :=LP.Blower_No40_Sol_VV.Man;*)


		DO_0_ManSet.Data.0 :=DO_0_ManSet.Bits.ASV_Cmd :=LP.ASV_Open_Cmd.SV;
		DO_0_ManSet.Data.1 :=DO_0_ManSet.Bits.BTV_Cmd :=LP.BTV_Open_Cmd.SV;
		DO_0_ManSet.Data.2 :=DO_0_ManSet.Bits.RSV_Cmd :=LP.RSV_Open_Cmd.SV;
		DO_0_ManSet.Data.3 :=DO_0_ManSet.Bits.RBV_Cmd :=LP.RBV_Open_Cmd.SV;
		DO_0_ManSet.Data.4 :=DO_0_ManSet.Bits.EGB_SV_Cmd :=LP.EGB_SV_Open_Cmd.SV;
		DO_0_ManSet.Data.5 :=DO_0_ManSet.Bits.Dosing_Ready :=LP.Dosing_System_Ready.SV;
		DO_0_ManSet.Data.6 :=DO_0_ManSet.Bits.ReducingAgentInjAvailable :=LP.Reducing_Agent_Available.SV;
		DO_0_ManSet.Data.7 :=DO_0_ManSet.Bits.ExtVV_Ready :=LP.Ext_Valve_Sys_Ready.SV;
		DO_0_ManSet.Data.8 :=DO_0_ManSet.Bits.AllFlowSCR :=LP.All_Flow_Through.SV;
		DO_0_ManSet.Data.9 :=DO_0_ManSet.Bits.RegenerationActive :=LP.Regeneration_Active.SV;
		DO_0_ManSet.Data.10 :=DO_0_ManSet.Bits.Dosing_FlushSeqRun :=LP.Dosing_Sys_Flush_Seq_Running.SV;
		DO_0_ManSet.Data.11 :=DO_0_ManSet.Bits.SCR_CommonAlarm2ECR :=LP.SCR_Common_Alarm.SV;
		DO_0_ManSet.Data.12 :=DO_0_ManSet.Bits.CatalystDiagnosisActive :=LP.Catalyst_Diagnosis_Active.SV;
		DO_0_ManSet.Data.13 :=DO_0_ManSet.Bits.SCRActive :=LP.SCR_Active.SV;

		DO_1_ManSet.Data.4 :=DO_1_ManSet.Bits.BlowerAllowed :=LP_BURNER.Blower_Allowed.SV;
		DO_1_ManSet.Data.5 :=DO_1_ManSet.Bits.BlowerReset :=LP_BURNER.Blower_Reset.SV;
		DO_1_ManSet.Data.6 :=DO_1_ManSet.Bits.BurnerAllowed :=LP_BURNER.Burner_Allowed.SV;
		DO_1_ManSet.Data.7 :=DO_1_ManSet.Bits.BurnerFOEnable :=LP_BURNER.Burner_FO_Enable.SV;
		DO_1_ManSet.Data.8 :=DO_1_ManSet.Bits.SCR_Active :=LP.SCR_Active.SV;
		DO_1_ManSet.Data.9 :=DO_1_ManSet.Bits.DosingUreaInletSolVV :=LP.Dosing_Urea_Inlet_Sol_VV.SV;
		DO_1_ManSet.Data.10 :=DO_1_ManSet.Bits.DosingAirInletSolVV :=LP.Dosing_Air_Inlet_Sol_VV.SV;
		DO_1_ManSet.Data.11 :=DO_1_ManSet.Bits.DosingPurgingSolVV :=LP.Dosing_Purging_Sol_VV.SV;

		DO_2_ManSet.Data.0 :=DO_2_ManSet.Bits.RegenerationReady :=LP.Regeneration_Ready_AMS.SV;
		DO_2_ManSet.Data.1 :=DO_2_ManSet.Bits.RegenerationRunning :=LP.Regeneration_Running_AMS.SV;
		DO_2_ManSet.Data.2 :=DO_2_ManSet.Bits.StandbyHeatReady :=LP.Standby_Heat_Ready_AMS.SV;
		DO_2_ManSet.Data.3 :=DO_2_ManSet.Bits.StandbyHeatRunning :=LP.Standby_Heat_Running_AMS.SV;
		DO_2_ManSet.Data.4 :=DO_2_ManSet.Bits.SCR_Mode :=LP.SCR_Auto_Mode_AMS.SV;
		DO_2_ManSet.Data.5 :=DO_2_ManSet.Bits.No1SupplyPumpRunning :=No1_Supply.Pump_Running_AMS.SV;
		DO_2_ManSet.Data.6 :=DO_2_ManSet.Bits.No2SupplyPumpRunning :=No2_Supply.Pump_Running_AMS.SV;
		DO_2_ManSet.Data.7 :=DO_2_ManSet.Bits.DosingRunning :=LP.Dosing_Running_AMS.SV;
		DO_2_ManSet.Data.8 :=DO_2_ManSet.Bits.LocalStop :=LP.Local_Stop_AMS.SV;
		DO_2_ManSet.Data.9 :=DO_2_ManSet.Bits.SCRCommonAlarm :=LP.SCR_Common_Alarm_AMS.SV;
		DO_2_ManSet.Data.10 :=DO_2_ManSet.Bits.BurnerFORunStop :=LP.Burner_FO_Run_AMS.SV;
		DO_2_ManSet.Data.11 :=DO_2_ManSet.Bits.BurnerFOStop :=LP.Burner_FO_Stop_AMS.SV;

		DO_2_ManSet.Data.14 :=DO_2_ManSet.Bits.Burner_FO_Run_Request :=LP.Burner_FO_Run_Request.SV;
		DO_2_ManSet.Data.15 :=DO_2_ManSet.Bits.XFD_FAN_Run_Request :=LP.XFD_FAN_Run_Request.SV;

		DO_3_ManSet.Data.0 :=DO_3_ManSet.Bits.BlowerSolVVNo01 :=LP.Blower_No1_Sol_VV.SV;
		DO_3_ManSet.Data.1 :=DO_3_ManSet.Bits.BlowerSolVVNo02 :=LP.Blower_No2_Sol_VV.SV;
		DO_3_ManSet.Data.2 :=DO_3_ManSet.Bits.BlowerSolVVNo03 :=LP.Blower_No3_Sol_VV.SV;
		DO_3_ManSet.Data.3 :=DO_3_ManSet.Bits.BlowerSolVVNo04 :=LP.Blower_No4_Sol_VV.SV;
		DO_3_ManSet.Data.4 :=DO_3_ManSet.Bits.BlowerSolVVNo05 :=LP.Blower_No5_Sol_VV.SV;
		DO_3_ManSet.Data.5 :=DO_3_ManSet.Bits.BlowerSolVVNo06 :=LP.Blower_No6_Sol_VV.SV;
		DO_3_ManSet.Data.6 :=DO_3_ManSet.Bits.BlowerSolVVNo07 :=LP.Blower_No7_Sol_VV.SV;
		DO_3_ManSet.Data.7 :=DO_3_ManSet.Bits.BlowerSolVVNo08 :=LP.Blower_No8_Sol_VV.SV;
		DO_3_ManSet.Data.8 :=DO_3_ManSet.Bits.BlowerSolVVNo09 :=LP.Blower_No9_Sol_VV.SV;
		DO_3_ManSet.Data.9 :=DO_3_ManSet.Bits.BlowerSolVVNo10 :=LP.Blower_No10_Sol_VV.SV;
		DO_3_ManSet.Data.10 :=DO_3_ManSet.Bits.BlowerSolVVNo11 :=LP.Blower_No11_Sol_VV.SV;
		DO_3_ManSet.Data.11 :=DO_3_ManSet.Bits.BlowerSolVVNo12 :=LP.Blower_No12_Sol_VV.SV;
		DO_3_ManSet.Data.12 :=DO_3_ManSet.Bits.BlowerSolVVNo13 :=LP.Blower_No13_Sol_VV.SV;
		DO_3_ManSet.Data.13 :=DO_3_ManSet.Bits.BlowerSolVVNo14 :=LP.Blower_No14_Sol_VV.SV;
		DO_3_ManSet.Data.14 :=DO_3_ManSet.Bits.BlowerSolVVNo15 :=LP.Blower_No15_Sol_VV.SV;
		DO_3_ManSet.Data.15 :=DO_3_ManSet.Bits.BlowerSolVVNo16 :=LP.Blower_No16_Sol_VV.SV;
		
		DO_4_ManSet.Data.0 :=DO_4_ManSet.Bits.BlowerSolVVNo17 :=LP.Blower_No17_Sol_VV.SV;
		DO_4_ManSet.Data.1 :=DO_4_ManSet.Bits.BlowerSolVVNo18 :=LP.Blower_No18_Sol_VV.SV;
		DO_4_ManSet.Data.2 :=DO_4_ManSet.Bits.BlowerSolVVNo19 :=LP.Blower_No19_Sol_VV.SV;
		DO_4_ManSet.Data.3 :=DO_4_ManSet.Bits.BlowerSolVVNo20 :=LP.Blower_No20_Sol_VV.SV;
		DO_4_ManSet.Data.4 :=DO_4_ManSet.Bits.BlowerSolVVNo21 :=LP.Blower_No21_Sol_VV.SV;
		DO_4_ManSet.Data.5 :=DO_4_ManSet.Bits.BlowerSolVVNo22 :=LP.Blower_No22_Sol_VV.SV;
		DO_4_ManSet.Data.6 :=DO_4_ManSet.Bits.BlowerSolVVNo23 :=LP.Blower_No23_Sol_VV.SV;
		DO_4_ManSet.Data.7 :=DO_4_ManSet.Bits.BlowerSolVVNo24 :=LP.Blower_No24_Sol_VV.SV;
		DO_4_ManSet.Data.8 :=DO_4_ManSet.Bits.BlowerSolVVNo25 :=LP.Blower_No25_Sol_VV.SV;
		DO_4_ManSet.Data.9 :=DO_4_ManSet.Bits.BlowerSolVVNo26 :=LP.Blower_No26_Sol_VV.SV;
		DO_4_ManSet.Data.10 :=DO_4_ManSet.Bits.BlowerSolVVNo27 :=LP.Blower_No27_Sol_VV.SV;
		DO_4_ManSet.Data.11 :=DO_4_ManSet.Bits.BlowerSolVVNo28 :=LP.Blower_No28_Sol_VV.SV;
		DO_4_ManSet.Data.12 :=DO_4_ManSet.Bits.BlowerSolVVNo29 :=LP.Blower_No29_Sol_VV.SV;
		DO_4_ManSet.Data.13 :=DO_4_ManSet.Bits.BlowerSolVVNo30 :=LP.Blower_No30_Sol_VV.SV;
		DO_4_ManSet.Data.14 :=DO_4_ManSet.Bits.BlowerSolVVNo31 :=LP.Blower_No31_Sol_VV.SV;
		DO_4_ManSet.Data.15 :=DO_4_ManSet.Bits.BlowerSolVVNo32 :=LP.Blower_No32_Sol_VV.SV;

		DO_5_ManSet.Data.0 :=DO_5_ManSet.Bits.BlowerSolVVNo33 :=LP.Blower_No33_Sol_VV.SV;
		DO_5_ManSet.Data.1 :=DO_5_ManSet.Bits.BlowerSolVVNo34 :=LP.Blower_No34_Sol_VV.SV;
		DO_5_ManSet.Data.2 :=DO_5_ManSet.Bits.BlowerSolVVNo35 :=LP.Blower_No35_Sol_VV.SV;
		DO_5_ManSet.Data.3 :=DO_5_ManSet.Bits.BlowerSolVVNo36 :=LP.Blower_No36_Sol_VV.SV;
(*		DO_5_ManSet.Data.4 :=DO_5_ManSet.Bits.BlowerSolVVNo37 :=LP.Blower_No37_Sol_VV.SV;
		DO_5_ManSet.Data.5 :=DO_5_ManSet.Bits.BlowerSolVVNo38 :=LP.Blower_No38_Sol_VV.SV;
		DO_5_ManSet.Data.6 :=DO_5_ManSet.Bits.BlowerSolVVNo39 :=LP.Blower_No39_Sol_VV.SV;
		DO_5_ManSet.Data.7 :=DO_5_ManSet.Bits.BlowerSolVVNo40 :=LP.Blower_No40_Sol_VV.SV;*)


		IF (cardId5 >0) THEN

			Mio_SetValue(cardId5,1,BOOL_TO_DINT(LP.ASV_Open_Cmd.PV))                    ;
			Mio_SetValue(cardId5,2,BOOL_TO_DINT(LP.BTV_Open_Cmd.PV))                    ;
			Mio_SetValue(cardId5,3,BOOL_TO_DINT(LP.RSV_Open_Cmd.PV))                    ;
			Mio_SetValue(cardId5,4,BOOL_TO_DINT(LP.RBV_Open_Cmd.PV))                    ;
			Mio_SetValue(cardId5,5,BOOL_TO_DINT(LP.EGB_SV_Open_Cmd.PV))                    ;
			Mio_SetValue(cardId5,6,BOOL_TO_DINT(LP.Dosing_System_Ready.PV))             ;
			Mio_SetValue(cardId5,7,BOOL_TO_DINT(LP.Reducing_Agent_Available.PV))        ;
			Mio_SetValue(cardId5,8,BOOL_TO_DINT(LP.Ext_Valve_Sys_Ready.PV))             ;
			Mio_SetValue(cardId5,9,BOOL_TO_DINT(LP.All_Flow_Through.PV))                ;
			Mio_SetValue(cardId5,10,BOOL_TO_DINT(LP.Regeneration_Active.PV))            ;
			Mio_SetValue(cardId5,11,BOOL_TO_DINT(LP.Dosing_Sys_Flush_Seq_Running.PV))   ;
			Mio_SetValue(cardId5,12,BOOL_TO_DINT(LP.SCR_Common_Alarm.PV))               ;
			Mio_SetValue(cardId5,13,BOOL_TO_DINT(LP.Catalyst_Diagnosis_Active.PV))               ;
			Mio_SetValue(cardId5,14,BOOL_TO_DINT(LP.SCR_Active.PV))               ;

			Mio_SetValue(cardId5,21,BOOL_TO_DINT(LP_BURNER.Blower_Allowed.PV))          ;
			Mio_SetValue(cardId5,22,BOOL_TO_DINT(LP_BURNER.Blower_Reset.PV))            ;
			Mio_SetValue(cardId5,23,BOOL_TO_DINT(LP_BURNER.Burner_Allowed.PV))          ;
			Mio_SetValue(cardId5,24,BOOL_TO_DINT(LP_BURNER.Burner_FO_Enable.PV))        ;
			Mio_SetValue(cardId5,25,BOOL_TO_DINT(LP_BURNER.Emcy_Stop_For_Burner_Fuel_Pump.PV))        ;
			Mio_SetValue(cardId5,26,BOOL_TO_DINT(LP.Dosing_Urea_Inlet_Sol_VV.PV))       ;
			Mio_SetValue(cardId5,27,BOOL_TO_DINT(LP.Dosing_Air_Inlet_Sol_VV.PV))        ;
			Mio_SetValue(cardId5,28,BOOL_TO_DINT(LP.Dosing_Purging_Sol_VV.PV))          ;

		END_IF;

		IF (cardId6 >0) THEN
			Mio_SetValue(cardId6,1,BOOL_TO_DINT(LP.Regeneration_Ready_AMS.PV))          ;
			Mio_SetValue(cardId6,2,BOOL_TO_DINT(LP.Regeneration_Running_AMS.PV))        ;
			Mio_SetValue(cardId6,3,BOOL_TO_DINT(LP.Standby_Heat_Ready_AMS.PV))          ;
			Mio_SetValue(cardId6,4,BOOL_TO_DINT(LP.Standby_Heat_Running_AMS.PV))        ;
			Mio_SetValue(cardId6,5,BOOL_TO_DINT(LP.SCR_Auto_Mode_AMS.PV))               ;
			Mio_SetValue(cardId6,6,BOOL_TO_DINT(NO1_supply.Pump_Running_AMS.PV))               ;
			Mio_SetValue(cardId6,7,BOOL_TO_DINT(NO2_supply.Pump_Running_AMS.PV))               ;
			Mio_SetValue(cardId6,8,BOOL_TO_DINT(LP.Dosing_Running_AMS.PV) )             ;
			Mio_SetValue(cardId6,9,BOOL_TO_DINT(LP.Local_Stop_AMS.PV))                  ;
			Mio_SetValue(cardId6,10,BOOL_TO_DINT(LP.SCR_Common_Alarm_AMS.PV))           ;
			Mio_SetValue(cardId6,11,BOOL_TO_DINT(LP.Burner_FO_Run_AMS.PV))              ;
			Mio_SetValue(cardId6,12,BOOL_TO_DINT(LP.Burner_FO_Stop_AMS.PV))             ;

			Mio_SetValue(cardId6,17,BOOL_TO_DINT(LP.Blower_No1_Sol_VV.PV))              ;
			Mio_SetValue(cardId6,18,BOOL_TO_DINT(LP.Blower_No2_Sol_VV.PV))              ;
			Mio_SetValue(cardId6,19,BOOL_TO_DINT(LP.Blower_No3_Sol_VV.PV))              ;
			Mio_SetValue(cardId6,20,BOOL_TO_DINT(LP.Blower_No4_Sol_VV.PV))              ;
			Mio_SetValue(cardId6,21,BOOL_TO_DINT(LP.Blower_No5_Sol_VV.PV))              ;
			Mio_SetValue(cardId6,22,BOOL_TO_DINT(LP.Blower_No6_Sol_VV.PV))              ;
			Mio_SetValue(cardId6,23,BOOL_TO_DINT(LP.Blower_No7_Sol_VV.PV))              ;
			Mio_SetValue(cardId6,24,BOOL_TO_DINT(LP.Blower_No8_Sol_VV.PV))              ;
			Mio_SetValue(cardId6,25,BOOL_TO_DINT(LP.Blower_No9_Sol_VV.PV))              ;
			Mio_SetValue(cardId6,26,BOOL_TO_DINT(LP.Blower_No10_Sol_VV.PV))             ;
			Mio_SetValue(cardId6,27,BOOL_TO_DINT(LP.Blower_No11_Sol_VV.PV))             ;
			Mio_SetValue(cardId6,28,BOOL_TO_DINT(LP.Blower_No12_Sol_VV.PV))             ;
			Mio_SetValue(cardId6,29,BOOL_TO_DINT(LP.Blower_No13_Sol_VV.PV))             ;
			Mio_SetValue(cardId6,30,BOOL_TO_DINT(LP.Blower_No14_Sol_VV.PV))             ;
			Mio_SetValue(cardId6,31,BOOL_TO_DINT(LP.Blower_No15_Sol_VV.PV))             ;
			Mio_SetValue(cardId6,32,BOOL_TO_DINT(LP.Blower_No16_Sol_VV.PV))             ;
		
		END_IF;

		IF (cardId7 >0) THEN
		Mio_SetValue(cardId7,1,BOOL_TO_DINT(LP.Blower_No17_Sol_VV.PV))              ;
		Mio_SetValue(cardId7,2,BOOL_TO_DINT(LP.Blower_No18_Sol_VV.PV))              ;
		Mio_SetValue(cardId7,3,BOOL_TO_DINT(LP.Blower_No19_Sol_VV.PV))              ;
		Mio_SetValue(cardId7,4,BOOL_TO_DINT(LP.Blower_No20_Sol_VV.PV))              ;
		Mio_SetValue(cardId7,5,BOOL_TO_DINT(LP.Blower_No21_Sol_VV.PV))              ;
		Mio_SetValue(cardId7,6,BOOL_TO_DINT(LP.Blower_No22_Sol_VV.PV))              ;
		Mio_SetValue(cardId7,7,BOOL_TO_DINT(LP.Blower_No23_Sol_VV.PV))              ;
		Mio_SetValue(cardId7,8,BOOL_TO_DINT(LP.Blower_No24_Sol_VV.PV))              ;
		Mio_SetValue(cardId7,9,BOOL_TO_DINT(LP.Blower_No25_Sol_VV.PV))              ;
		Mio_SetValue(cardId7,10,BOOL_TO_DINT(LP.Blower_No26_Sol_VV.PV))             ;
		Mio_SetValue(cardId7,11,BOOL_TO_DINT(LP.Blower_No27_Sol_VV.PV))             ;
		Mio_SetValue(cardId7,12,BOOL_TO_DINT(LP.Blower_No28_Sol_VV.PV))             ;
		Mio_SetValue(cardId7,13,BOOL_TO_DINT(LP.Blower_No29_Sol_VV.PV))             ;
		Mio_SetValue(cardId7,14,BOOL_TO_DINT(LP.Blower_No30_Sol_VV.PV))             ;
		Mio_SetValue(cardId7,15,BOOL_TO_DINT(LP.Blower_No31_Sol_VV.PV))             ;
		Mio_SetValue(cardId7,16,BOOL_TO_DINT(LP.Blower_No32_Sol_VV.PV))             ;
		Mio_SetValue(cardId7,17,BOOL_TO_DINT(LP.Blower_No33_Sol_VV.PV))             ;
		Mio_SetValue(cardId7,18,BOOL_TO_DINT(LP.Blower_No34_Sol_VV.PV))             ;
		Mio_SetValue(cardId7,19,BOOL_TO_DINT(LP.Blower_No35_Sol_VV.PV))             ;
		Mio_SetValue(cardId7,20,BOOL_TO_DINT(LP.Blower_No36_Sol_VV.PV))             ;
		(*Mio_SetValue(cardId7,21,BOOL_TO_DINT(LP.Blower_No37_Sol_VV.PV))             ;
		Mio_SetValue(cardId7,22,BOOL_TO_DINT(LP.Blower_No38_Sol_VV.PV))             ;
		Mio_SetValue(cardId7,23,BOOL_TO_DINT(LP.Blower_No39_Sol_VV.PV))             ;
		Mio_SetValue(cardId7,24,BOOL_TO_DINT(LP.Blower_No40_Sol_VV.PV))             ;*)
		
		END_IF;

END_PROGRAM