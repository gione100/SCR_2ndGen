PROGRAM SetDOValue_CMN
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
	DO_4_5_14	: HDO;
	DO_4_5_15	: HDO;
	DO_4_5_30	: HDO;
	DO_4_5_31	: HDO;

	NewErrorDelayCnt2: UINT:=0;

END_VAR

	IF(	al_GE_SystemAlarm.Bits.Emergency_Stop=0 )THEN
		CMN.GE_SCR_Emcy_Stopped.AV:=1;
	ELSE
		CMN.GE_SCR_Emcy_Stopped.AV:=0;
	END_IF



(********************)
	DO_1_5_15( IN :=CMN.Common_Alarm_Lamp );
	DO_1_5_16( IN := CMN.Alarm_Buzzer );

	DO_1_5_17( IN := No1_Supply.Pump_Start_Cmd );
	DO_1_5_18( IN := No1_Supply.Pump_Stop_Cmd );
	DO_1_5_19( IN := No2_Supply.Pump_Start_Cmd );
	DO_1_5_20( IN := No2_Supply.Pump_Stop_Cmd );

	DO_2_6_6( IN := No1_Supply.Pump_Running_AMS );
	DO_2_6_7( IN := No2_Supply.Pump_Running_AMS );

	DO_4_5_14( IN :=	CMN.GE_SCR_Common_Alarm_Lamp );
	DO_4_5_15( IN := 	CMN.GE_Common_Alarm_Buzzer );
	DO_4_5_30( IN :=	CMN.GE_SCR_Common_Alarm );
	DO_4_5_31( IN := 	CMN.GE_SCR_Emcy_Stopped );
(********************)
	DO_0_Law.Data.14 :=DO_0_Law.Bits.CommonAlarmLamp :=CMN.Common_Alarm_Lamp.PV;
	DO_0_Law.Data.15 :=DO_0_Law.Bits.AlarmBuzzer :=CMN.Alarm_Buzzer.PV;

	DO_1_Law.Data.0 :=DO_1_Law.Bits.No1SupplyPumpStart :=No1_Supply.Pump_Start_Cmd.PV;
	DO_1_Law.Data.1 :=DO_1_Law.Bits.No1SupplyPumpStop :=No1_Supply.Pump_Stop_Cmd.PV;
	DO_1_Law.Data.2 :=DO_1_Law.Bits.No2SupplyPumpStart :=No2_Supply.Pump_Start_Cmd.PV;
	DO_1_Law.Data.3 :=DO_1_Law.Bits.No2SupplyPumpStop :=No2_Supply.Pump_Stop_Cmd.PV;

	DO_2_Law.Data.5 :=DO_2_Law.Bits.No1SupplyPumpRunning :=No1_Supply.Pump_Running_AMS.PV;
	DO_2_Law.Data.6 :=DO_2_Law.Bits.No2SupplyPumpRunning :=No2_Supply.Pump_Running_AMS.PV;

	DO_0_Law_GE.Data.13 :=DO_0_Law_GE.Bits.GE_SCR_Common_Alarm_Lamp :=CMN.GE_SCR_Common_Alarm_Lamp.PV;
	DO_0_Law_GE.Data.14 :=DO_0_Law_GE.Bits.GE_Common_Alarm_Buzzer :=CMN.GE_Common_Alarm_Buzzer.PV;
	DO_1_Law_GE.Data.13 :=DO_1_Law_GE.Bits.GE_SCR_Common_Alarm :=CMN.GE_SCR_Common_Alarm.PV;
	DO_1_Law_GE.Data.14 :=DO_1_Law_GE.Bits.GE_SCR_Emcy_Stopped :=CMN.GE_SCR_Emcy_Stopped.PV;

(********************)
	DO_0_AutoFlag.Data.14 :=DO_0_AutoFlag.Bits.CommonAlarmLamp :=CMN.Common_Alarm_Lamp.Man;
	DO_0_AutoFlag.Data.15 :=DO_0_AutoFlag.Bits.AlarmBuzzer :=CMN.Alarm_Buzzer.Man;

	DO_1_AutoFlag.Data.0 :=DO_1_AutoFlag.Bits.No1SupplyPumpStart :=No1_Supply.Pump_Start_Cmd.Man;
	DO_1_AutoFlag.Data.1 :=DO_1_AutoFlag.Bits.No1SupplyPumpStop :=No1_Supply.Pump_Stop_Cmd.Man;
	DO_1_AutoFlag.Data.2 :=DO_1_AutoFlag.Bits.No2SupplyPumpStart :=No2_Supply.Pump_Start_Cmd.Man;
	DO_1_AutoFlag.Data.3 :=DO_1_AutoFlag.Bits.No2SupplyPumpStop :=No2_Supply.Pump_Stop_Cmd.Man;

	DO_2_AutoFlag.Data.5 :=DO_2_AutoFlag.Bits.No1SupplyPumpRunning :=No1_Supply.Pump_Running_AMS.Man;
	DO_2_AutoFlag.Data.6 :=DO_2_AutoFlag.Bits.No2SupplyPumpRunning :=No2_Supply.Pump_Running_AMS.Man;

	DO_0_AutoFlag_GE.Data.13 :=DO_0_AutoFlag_GE.Bits.GE_SCR_Common_Alarm_Lamp :=CMN.GE_SCR_Common_Alarm_Lamp.Man;
	DO_0_AutoFlag_GE.Data.14 :=DO_0_AutoFlag_GE.Bits.GE_Common_Alarm_Buzzer :=CMN.GE_Common_Alarm_Buzzer.Man;
	DO_1_AutoFlag_GE.Data.13 :=DO_1_AutoFlag_GE.Bits.GE_SCR_Common_Alarm :=CMN.GE_SCR_Common_Alarm.Man;
	DO_1_AutoFlag_GE.Data.14 :=DO_1_AutoFlag_GE.Bits.GE_SCR_Emcy_Stopped :=CMN.GE_SCR_Emcy_Stopped.Man;
(********************)
	DO_0_ManSet.Data.14 :=DO_0_ManSet.Bits.CommonAlarmLamp := CMN.Common_Alarm_Lamp.SV;
	DO_0_ManSet.Data.15 :=DO_0_ManSet.Bits.AlarmBuzzer := CMN.Alarm_Buzzer.SV;

	DO_1_ManSet.Data.0 :=DO_1_ManSet.Bits.No1SupplyPumpStart :=No1_Supply.Pump_Start_Cmd.SV;
	DO_1_ManSet.Data.1 :=DO_1_ManSet.Bits.No1SupplyPumpStop :=No1_Supply.Pump_Stop_Cmd.SV;
	DO_1_ManSet.Data.2 :=DO_1_ManSet.Bits.No2SupplyPumpStart :=No2_Supply.Pump_Start_Cmd.SV;
	DO_1_ManSet.Data.3 :=DO_1_ManSet.Bits.No2SupplyPumpStop :=No2_Supply.Pump_Stop_Cmd.SV;

	DO_2_ManSet.Data.5 :=DO_2_ManSet.Bits.No1SupplyPumpRunning :=No1_Supply.Pump_Running_AMS.SV;
	DO_2_ManSet.Data.6 :=DO_2_ManSet.Bits.No2SupplyPumpRunning :=No2_Supply.Pump_Running_AMS.SV;

	DO_0_ManSet_GE.Data.13 :=DO_0_ManSet_GE.Bits.GE_SCR_Common_Alarm_Lamp :=CMN.GE_SCR_Common_Alarm_Lamp.SV;
	DO_0_ManSet_GE.Data.14 :=DO_0_ManSet_GE.Bits.GE_Common_Alarm_Buzzer :=CMN.GE_Common_Alarm_Buzzer.SV;
	DO_1_ManSet_GE.Data.13 :=DO_1_ManSet_GE.Bits.GE_SCR_Common_Alarm :=CMN.GE_SCR_Common_Alarm.SV;
	DO_1_ManSet_GE.Data.14 :=DO_1_ManSet_GE.Bits.GE_SCR_Emcy_Stopped :=CMN.GE_SCR_Emcy_Stopped.SV;

(********************)
	Mio_SetValue(cardId5,15,BOOL_TO_DINT(CMN.Common_Alarm_Lamp.VAL))               ;
	Mio_SetValue(cardId5,16,BOOL_TO_DINT(CMN.Alarm_Buzzer.VAL))                     ;

	Mio_SetValue(cardId5,17,BOOL_TO_DINT(No1_Supply.Pump_Start_Cmd.VAL))                ;
	Mio_SetValue(cardId5,18,BOOL_TO_DINT(No1_Supply.Pump_Stop_Cmd.VAL))                     ;
	Mio_SetValue(cardId5,19,BOOL_TO_DINT(No2_Supply.Pump_Start_Cmd.VAL))                ;
	Mio_SetValue(cardId5,20,BOOL_TO_DINT(No2_Supply.Pump_Stop_Cmd.VAL))                   ;

	Mio_SetValue(cardId12,10,BOOL_TO_DINT(No1_Supply.Pump_Running_AMS.VAL))                ;
	Mio_SetValue(cardId12,11,BOOL_TO_DINT(No2_Supply.Pump_Running_AMS.VAL))                     ;


	Mio_SetValue(cardId20,14,BOOL_TO_DINT(CMN.GE_SCR_Common_Alarm_Lamp.VAL))                ;
	Mio_SetValue(cardId20,15,BOOL_TO_DINT(CMN.GE_Common_Alarm_Buzzer.VAL))                     ;
	Mio_SetValue(cardId20,30,BOOL_TO_DINT(CMN.GE_SCR_Common_Alarm.VAL))                ;
	Mio_SetValue(cardId20,31,BOOL_TO_DINT(CMN.GE_SCR_Emcy_Stopped.VAL))                     ;
END_PROGRAM