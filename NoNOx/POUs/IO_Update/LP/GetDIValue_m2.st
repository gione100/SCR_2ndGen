PROGRAM GetDIValue_m2
VAR
(*   diAutoMan:HDIFB; *)
 	DI_2_4_1	:    	 HDI		;
	DI_2_4_2	:    	 HDI		;
	DI_2_4_3	:    	 HDI		;
	DI_2_4_4	:    	 HDI		;
	DI_2_4_5	:    	 HDI		;
	DI_2_4_6	:    	 HDI		;
	DI_2_4_7	:    	 HDI		;
	DI_2_4_8	:    	 HDI		;
	DI_2_4_9	:    	 HDI		;
	DI_2_4_10	:    	 HDI		;
	DI_2_4_11	:    	 HDI		;
	DI_2_4_12	:    	 HDI		;
	DI_2_4_13	:    	 HDI		;
	DI_2_4_14	:    	 HDI		;
	DI_2_4_15	:    	 HDI		;
	DI_2_4_16	:    	 HDI		;

	DI_2_4_17	:    	 HDI		;
	DI_2_4_18	:    	 HDI		;
	DI_2_4_19	:    	 HDI		;
	DI_2_4_20	:    	 HDI		;
	DI_2_4_21	:    	 HDI		;
	DI_2_4_22	:    	 HDI		;
	DI_2_4_23	:    	 HDI		;
	DI_2_4_24	:    	 HDI		;
	DI_2_4_25	:    	 HDI		;
	DI_2_4_26	:    	 HDI		;
	DI_2_4_27	:    	 HDI		;
	DI_2_4_28	:    	 HDI		;
	DI_2_4_29	:    	 HDI		;
	DI_2_4_30	:    	 HDI		;
	DI_2_4_31	:    	 HDI		;
	DI_2_4_32	:    	 HDI		;
END_VAR
(*  DI Check *)
IF (LP_SET.stControlParam[14].VAL=0) THEN(*HiLS mode*)
	IF(cardId4 >0 AND uiShipNo=11)THEN (*3097 modbus & wire *)
		LP_BURNER.Burner_Ready.VAL:=    		Mio_GetValueDI(cardId4,1);
		LP_BURNER.Burner_Running.VAL:=    		Mio_GetValueDI(cardId4,2);
		LP_BURNER.Burner_Common_Alarm.VAL:= 	Mio_GetValueDI(cardId4,3);
		LP_BURNER.Blower_Ready.VAL  :=    		Mio_GetValueDI(cardId4,4);
		LP_BURNER.Blower_Running.VAL:=    		Mio_GetValueDI(cardId4,5);
		LP_BURNER.Blower_Common_Alarm.VAL:=	 	Mio_GetValueDI(cardId4,6);
		LP_BURNER.Burner_Minor_Alarm.VAL:=  	Mio_GetValueDI(cardId4,7);
		LP_BURNER.Blower_Minor_Alarm.VAL:=  	Mio_GetValueDI(cardId4,8);
		IF (stControlParam.Bits.HiLS_Operation= 0) THEN	(*Hils mode*)
			LP.Reset.VAL:=Mio_GetValueDI(cardId4,18);
		ELSE
			LP.Reset.VAL:=  modbusmap[1108].1;
		END_IF
		LP.Emcy_Stop_Panel.VAL:=    			Mio_GetValueDI(cardId4,19);
		LP.SCR_Control_Auto.VAL:=    			Mio_GetValueDI(cardId4,20);

		LP_BURNER.iBlower_Reset.VAL:=    		modbusmap[1111].5 ;

		LP_BURNER.Burner_FO_Pump_Run.VAL:= 		Mio_GetValueDI(cardId4,24);
		LP_BURNER.NO1_Burner_FO_Pump_Run.VAL:=  Mio_GetValueDI(cardId4,25);
		LP_BURNER.NO2_Burner_FO_Pump_Run.VAL:=  Mio_GetValueDI(cardId4,26);
		LP_BURNER.NO1_Burner_FO_Pump_Abnormal.VAL:=   Mio_GetValueDI(cardId4,27);
		LP_BURNER.NO2_Burner_FO_Pump_Abnormal.VAL:=   Mio_GetValueDI(cardId4,28);
		LP_BURNER.NO1_Burner_FO_Pump_Standby.VAL:=    Mio_GetValueDI(cardId4,29);
		LP_BURNER.NO2_Burner_FO_Pump_Standby.VAL:=    Mio_GetValueDI(cardId4,30);

	ELSIF (cardId4 >0) THEN
		LP_BURNER.Burner_Ready.VAL:=    	Mio_GetValueDI(cardId4,1);
		LP_BURNER.Burner_Running.VAL:=    	Mio_GetValueDI(cardId4,2);
		LP_BURNER.Burner_Common_Alarm.VAL:= Mio_GetValueDI(cardId4,3);
		LP_BURNER.Blower_Ready.VAL  :=    	Mio_GetValueDI(cardId4,4);
		LP_BURNER.Blower_Running.VAL:=    	Mio_GetValueDI(cardId4,5);
		LP_BURNER.Blower_Common_Alarm.VAL:= Mio_GetValueDI(cardId4,6);
		LP_BURNER.Burner_Minor_Alarm.VAL:=  Mio_GetValueDI(cardId4,7);
		LP_BURNER.Blower_Minor_Alarm.VAL:=  Mio_GetValueDI(cardId4,8);
		IF (stControlParam.Bits.HiLS_Operation= 0) THEN	(*Hils mode*)
			LP.Reset.VAL                  :=    Mio_GetValueDI(cardId4,18);
		ELSE
			LP.Reset.VAL:= 				 modbusmap[1108].1;
		END_IF
		LP.Emcy_Stop_Panel.VAL:=    		Mio_GetValueDI(cardId4,19);
		LP.SCR_Control_Auto.VAL:=    		Mio_GetValueDI(cardId4,20);
		LP_BURNER.iBlower_Reset.VAL:=    	Mio_GetValueDI(cardId4,22);
		LP.SCR_Shutdown_from_WinGD.VAL:=    Mio_GetValueDI(cardId4,23);
		LP_BURNER.Burner_FO_Pump_Run.VAL:= 	Mio_GetValueDI(cardId4,24);
		LP_BURNER.NO1_Burner_FO_Pump_Run.VAL:=    Mio_GetValueDI(cardId4,25);
		LP_BURNER.NO2_Burner_FO_Pump_Run.VAL:=    Mio_GetValueDI(cardId4,26);
		LP_BURNER.NO1_Burner_FO_Pump_Abnormal.VAL:=    Mio_GetValueDI(cardId4,27);
		LP_BURNER.NO2_Burner_FO_Pump_Abnormal.VAL:=    Mio_GetValueDI(cardId4,28);
		LP_BURNER.NO1_Burner_FO_Pump_Standby.VAL:=    Mio_GetValueDI(cardId4,29);
		LP_BURNER.NO2_Burner_FO_Pump_Standby.VAL:=    Mio_GetValueDI(cardId4,30);
	END_IF
ELSE(*SiLS mode*)
	LP_BURNER.Burner_Ready.VAL            :=    modbusmap[1102].0;
	LP_BURNER.Burner_Running.VAL          :=    modbusmap[1102].1;
	LP_BURNER.Burner_Common_Alarm.VAL     :=    modbusmap[1102].2; (*burner_major_alarm*)
	LP_BURNER.Blower_Ready.VAL            :=    modbusmap[1102].3;
	LP_BURNER.Blower_Running.VAL          :=    modbusmap[1102].4;
	LP_BURNER.Blower_Common_Alarm.VAL     :=    modbusmap[1102].5;(*blower_major_alarm*)
	LP_BURNER.Burner_Minor_Alarm.VAL     :=    modbusmap[1102].6;
	LP_BURNER.Blower_Minor_Alarm.VAL     :=    modbusmap[1102].7;

	LP.Reset.VAL                		:=    modbusmap[1103].1 ;
	LP.Emcy_Stop_Panel.VAL                :=    modbusmap[1103].2 ;
	LP.SCR_Control_Auto.VAL                :=    modbusmap[1103].3 ;

	LP.SCR_Shutdown_from_WinGD.VAL               :=    modbusmap[1103].6 ;
	LP_BURNER.Burner_FO_Pump_Run.VAL                :=    modbusmap[1103].7 ;
	LP_BURNER.NO1_Burner_FO_Pump_Run.VAL                :=    modbusmap[1103].8 ;
	LP_BURNER.NO2_Burner_FO_Pump_Run.VAL                :=    modbusmap[1103].9 ;
	LP_BURNER.NO1_Burner_FO_Pump_Abnormal.VAL           :=    modbusmap[1103].10 ;
	LP_BURNER.NO2_Burner_FO_Pump_Abnormal.VAL           :=    modbusmap[1103].11 ;
	LP_BURNER.NO1_Burner_FO_Pump_Standby.VAL            :=    modbusmap[1103].12 ;
	LP_BURNER.NO2_Burner_FO_Pump_Standby.VAL            :=    modbusmap[1103].13 ;

END_IF;


IF (LP_SET.stSystemParam[12].VAL = 1) THEN		(*Factory mode for auto test*)
	LP.Reset.VAL      :=   modbusmap[1103].1;		(* gabi 1017 *)

	No1_Supply.Man_Start		:= 	modbusmap[1108].1;	(* gabi 1112 *)
	No1_Supply.Man_Stop			:= 	modbusmap[1108].2;	(* gabi 1112 *)
	No2_Supply.Man_Start		:= 	modbusmap[1108].3;	(* gabi 1112 *)
	No2_Supply.Man_Stop			:= 	modbusmap[1108].4;	(* gabi 1112 *)
END_IF

	DI_2_4_1( IN := LP_BURNER.Burner_Ready )	;
	DI_2_4_2( IN := LP_BURNER.Burner_Running )	;
	DI_2_4_3( IN := LP_BURNER.Burner_Common_Alarm )	;
	DI_2_4_4( IN := LP_BURNER.Blower_Ready )	;
	DI_2_4_5( IN := LP_BURNER.Blower_Running )	;
	DI_2_4_6( IN := LP_BURNER.Blower_Common_Alarm )	;
	DI_2_4_7( IN := LP_BURNER.Burner_Minor_Alarm )	;
	DI_2_4_8( IN := LP_BURNER.Blower_Minor_Alarm )	;

	DI_2_4_18( IN := LP.Reset )	;
	DI_2_4_19( IN := LP.Emcy_Stop_Panel )	;
	DI_2_4_20( IN := LP.SCR_Control_Auto )	;
(*	DI_2_4_21*)
	DI_2_4_22( IN := LP_BURNER.iBlower_Reset);
	DI_2_4_23( IN := LP.SCR_Shutdown_from_WinGD )	;
	DI_2_4_24( IN := LP_BURNER.Burner_FO_Pump_Run )	;
	DI_2_4_25( IN := LP_BURNER.NO1_Burner_FO_Pump_Run )	;
	DI_2_4_26( IN := LP_BURNER.NO2_Burner_FO_Pump_Run )	;
	DI_2_4_27( IN := LP_BURNER.NO1_Burner_FO_Pump_Abnormal )	;
	DI_2_4_28( IN := LP_BURNER.NO2_Burner_FO_Pump_Abnormal )	;
	DI_2_4_29( IN := LP_BURNER.NO1_Burner_FO_Pump_Standby )	;
	DI_2_4_30( IN := LP_BURNER.NO2_Burner_FO_Pump_Standby )	;

 	DI_2_Law.Data.0 :=DI_2_Law.Bits.BurnerReady :=LP_BURNER.Burner_Ready.VAL;
	DI_2_Law.Data.1 :=DI_2_Law.Bits.BurnerRunning :=LP_BURNER.Burner_Running.VAL;
	DI_2_Law.Data.2 :=DI_2_Law.Bits.BurnerCommonAlarm :=LP_BURNER.Burner_Common_Alarm.VAL;
	DI_2_Law.Data.3 :=DI_2_Law.Bits.BlowerReady := LP_BURNER.Blower_Ready.VAL;
	DI_2_Law.Data.4 :=DI_2_Law.Bits.BlowerRunning :=LP_BURNER.Blower_Running.VAL;
	DI_2_Law.Data.5 :=DI_2_Law.Bits.BlowerCommonAlarm :=LP_BURNER.Blower_Common_Alarm.VAL;
	DI_2_Law.Data.6 :=DI_2_Law.Bits.BurnerMinorAlarm :=LP_BURNER.Burner_Minor_Alarm.VAL;
	DI_2_Law.Data.7 :=DI_2_Law.Bits.BlowerMinorAlarm :=LP_BURNER.Blower_Minor_Alarm.VAL;

	DI_3_Law.Data.1 :=DI_3_Law.Bits.ESDReset :=LP.Reset.VAL;
	DI_3_Law.Data.2 :=DI_3_Law.Bits.EmergencyStop :=LP.Emcy_Stop_Panel.VAL;
	DI_3_Law.Data.3 :=DI_3_Law.Bits.SCRControlAuto :=LP.SCR_Control_Auto.VAL;
	DI_3_Law.Data.5 :=DI_3_Law.Bits.iBlowerReset :=LP_BURNER.iBlower_Reset.VAL;
	DI_3_Law.Data.6 :=DI_3_Law.Bits.SCRShutdown :=LP.SCR_Shutdown_from_WinGD.VAL;
	DI_3_Law.Data.7 :=DI_3_Law.Bits.Burner_FO_Pump_Run :=LP_BURNER.Burner_FO_Pump_Run.VAL;
	DI_3_Law.Data.8 :=DI_3_Law.Bits.NO1_Burner_FO_Pump_Run :=LP_BURNER.NO1_Burner_FO_Pump_Run.VAL;
	DI_3_Law.Data.9 :=DI_3_Law.Bits.NO2_Burner_FO_Pump_Run :=LP_BURNER.NO2_Burner_FO_Pump_Run.VAL;
	DI_3_Law.Data.10 :=DI_3_Law.Bits.NO1_Burner_FO_Pump_Abnormal :=LP_BURNER.NO1_Burner_FO_Pump_Abnormal.VAL;
	DI_3_Law.Data.11 :=DI_3_Law.Bits.NO2_Burner_FO_Pump_Abnormal :=LP_BURNER.NO2_Burner_FO_Pump_Abnormal.VAL;
	DI_3_Law.Data.12 :=DI_3_Law.Bits.NO1_Burner_FO_Pump_Standby :=LP_BURNER.NO1_Burner_FO_Pump_Standby.VAL;
	DI_3_Law.Data.13 :=DI_3_Law.Bits.NO2_Burner_FO_Pump_Standby :=LP_BURNER.NO2_Burner_FO_Pump_Standby.VAL;

 	DI_2_AutoFlag.Data.0 :=DI_2_AutoFlag.Bits.BurnerReady :=LP_BURNER.Burner_Ready.Man;
	DI_2_AutoFlag.Data.1 :=DI_2_AutoFlag.Bits.BurnerRunning :=LP_BURNER.Burner_Running.Man;
	DI_2_AutoFlag.Data.2 :=DI_2_AutoFlag.Bits.BurnerCommonAlarm :=LP_BURNER.Burner_Common_Alarm.Man;
	DI_2_AutoFlag.Data.3 :=DI_2_AutoFlag.Bits.BlowerReady := LP_BURNER.Blower_Ready.Man;
	DI_2_AutoFlag.Data.4 :=DI_2_AutoFlag.Bits.BlowerRunning :=LP_BURNER.Blower_Running.Man;
	DI_2_AutoFlag.Data.5 :=DI_2_AutoFlag.Bits.BlowerCommonAlarm :=LP_BURNER.Blower_Common_Alarm.Man;
	DI_2_AutoFlag.Data.6 :=DI_2_AutoFlag.Bits.BurnerMinorAlarm :=LP_BURNER.Burner_Minor_Alarm.Man;
	DI_2_AutoFlag.Data.7 :=DI_2_AutoFlag.Bits.BlowerMinorAlarm :=LP_BURNER.Blower_Minor_Alarm.Man;

	DI_3_AutoFlag.Data.1 :=DI_3_AutoFlag.Bits.ESDReset :=LP.Reset.Man;
	DI_3_AutoFlag.Data.2 :=DI_3_AutoFlag.Bits.EmergencyStop :=LP.Emcy_Stop_Panel.Man;
	DI_3_AutoFlag.Data.3 :=DI_3_AutoFlag.Bits.SCRControlAuto :=LP.SCR_Control_Auto.Man;
	DI_3_AutoFlag.Data.5 :=DI_3_AutoFlag.Bits.iBlowerReset :=LP_BURNER.iBlower_Reset.Man;
	DI_3_AutoFlag.Data.6 :=DI_3_AutoFlag.Bits.SCRShutdown :=LP.SCR_Shutdown_from_WinGD.Man;
	DI_3_AutoFlag.Data.7 :=DI_3_AutoFlag.Bits.Burner_FO_Pump_Run :=LP_BURNER.Burner_FO_Pump_Run.Man;
	DI_3_AutoFlag.Data.8 :=DI_3_AutoFlag.Bits.NO1_Burner_FO_Pump_Run :=LP_BURNER.NO1_Burner_FO_Pump_Run.Man;
	DI_3_AutoFlag.Data.9 :=DI_3_AutoFlag.Bits.NO2_Burner_FO_Pump_Run :=LP_BURNER.NO2_Burner_FO_Pump_Run.Man;
	DI_3_AutoFlag.Data.10 :=DI_3_AutoFlag.Bits.NO1_Burner_FO_Pump_Abnormal :=LP_BURNER.NO1_Burner_FO_Pump_Abnormal.Man;
	DI_3_AutoFlag.Data.11 :=DI_3_AutoFlag.Bits.NO2_Burner_FO_Pump_Abnormal :=LP_BURNER.NO2_Burner_FO_Pump_Abnormal.Man;
	DI_3_AutoFlag.Data.12 :=DI_3_AutoFlag.Bits.NO1_Burner_FO_Pump_Standby :=LP_BURNER.NO1_Burner_FO_Pump_Standby.Man;
	DI_3_AutoFlag.Data.13 :=DI_3_AutoFlag.Bits.NO2_Burner_FO_Pump_Standby :=LP_BURNER.NO2_Burner_FO_Pump_Standby.Man;


	DI_2_ManSet.Data.0 :=DI_2_ManSet.Bits.BurnerReady :=LP_BURNER.Burner_Ready.PV;
	DI_2_ManSet.Data.1 :=DI_2_ManSet.Bits.BurnerRunning :=LP_BURNER.Burner_Running.PV;
	DI_2_ManSet.Data.2 :=DI_2_ManSet.Bits.BurnerCommonAlarm :=LP_BURNER.Burner_Common_Alarm.PV;
	DI_2_ManSet.Data.3 :=DI_2_ManSet.Bits.BlowerReady := LP_BURNER.Blower_Ready.PV;
	DI_2_ManSet.Data.4 :=DI_2_ManSet.Bits.BlowerRunning :=LP_BURNER.Blower_Running.PV;
	DI_2_ManSet.Data.5 :=DI_2_ManSet.Bits.BlowerCommonAlarm :=LP_BURNER.Blower_Common_Alarm.PV;
	DI_2_ManSet.Data.6 :=DI_2_ManSet.Bits.BurnerMinorAlarm :=LP_BURNER.Burner_Minor_Alarm.PV;
	DI_2_ManSet.Data.7 :=DI_2_ManSet.Bits.BlowerMinorAlarm :=LP_BURNER.Blower_Minor_Alarm.PV;

	DI_3_ManSet.Data.1 :=DI_3_ManSet.Bits.ESDReset :=LP.Reset.PV;
	DI_3_ManSet.Data.2 :=DI_3_ManSet.Bits.EmergencyStop :=LP.Emcy_Stop_Panel.PV;
	DI_3_ManSet.Data.3 :=DI_3_ManSet.Bits.SCRControlAuto :=LP.SCR_Control_Auto.PV;
	DI_3_ManSet.Data.5 :=DI_3_ManSet.Bits.iBlowerReset :=LP_BURNER.iBlower_Reset.PV;
	DI_3_ManSet.Data.6 :=DI_3_ManSet.Bits.SCRShutdown :=LP.SCR_Shutdown_from_WinGD.PV;
	DI_3_ManSet.Data.7 :=DI_3_ManSet.Bits.Burner_FO_Pump_Run :=LP_BURNER.Burner_FO_Pump_Run.PV;
	DI_3_ManSet.Data.8 :=DI_3_ManSet.Bits.NO1_Burner_FO_Pump_Run :=LP_BURNER.NO1_Burner_FO_Pump_Run.PV;
	DI_3_ManSet.Data.9 :=DI_3_ManSet.Bits.NO2_Burner_FO_Pump_Run :=LP_BURNER.NO2_Burner_FO_Pump_Run.PV;
	DI_3_ManSet.Data.10 :=DI_3_ManSet.Bits.NO1_Burner_FO_Pump_Abnormal :=LP_BURNER.NO1_Burner_FO_Pump_Abnormal.PV;
	DI_3_ManSet.Data.11 :=DI_3_ManSet.Bits.NO2_Burner_FO_Pump_Abnormal :=LP_BURNER.NO2_Burner_FO_Pump_Abnormal.PV;
	DI_3_ManSet.Data.12 :=DI_3_ManSet.Bits.NO1_Burner_FO_Pump_Standby :=LP_BURNER.NO1_Burner_FO_Pump_Standby.PV;
	DI_3_ManSet.Data.13 :=DI_3_ManSet.Bits.NO2_Burner_FO_Pump_Standby :=LP_BURNER.NO2_Burner_FO_Pump_Standby.PV;

END_PROGRAM