PROGRAM Check_AlarmCondition_GE1
VAR
	 iTmp:WORD;
	GE_Emergencystop_value1: BOOL;
	GE_Emergencystop_value2: BOOL;
	GE_Emergencystop_value3: BOOL;
	GE_Emergencystop_value4: BOOL;
	count: INT;


END_VAR
	count:=count+1;
	alSensorAlarmStatusCnt_GE:=0;

	IF (No1.Alarm_SF.Data >0 OR
		No1.Alarm_LL.Data >0 OR
		No1.Alarm_LO.Data >0 OR
		No1.Alarm_HH.Data >0 OR
		No1.Alarm_HI.Data >0
	) THEN
		 alSensorAlarmStatusCnt_GE:= alSensorAlarmStatusCnt_GE+1;
	END_IF

	GE_Emergencystop_value1:=NOT(CMN.GE_Emcy_Stop_Cmd_Bridge.PV);
	GE_Emergencystop_value2:=NOT(CMN.GE_Emcy_Stop_Cmd_ECR.PV);
	GE_Emergencystop_value4:=NOT(CMN.GE_Emcy_Stop_Cmd_Panel.PV);

	al_GE_SystemAlarm.Data.0:=	al_GE_SystemAlarm.Bits.Emergency_Stop  		:= (GE_Emergencystop_value1 OR GE_Emergencystop_value2  OR GE_Emergencystop_value4) ;
	al_GE_SystemAlarm.Data.1:=	al_GE_SystemAlarm.Bits.POWER_Fail 			:= NOT( DI_2.Bits.PowerFail);
(*	al_GE_SystemAlarm.Data.2:= 	al_GE_SystemAlarm.Bits.Emergency_Power_Fail := NOT( DI_2.Bits.EmergencyPowerFail) ; *)
(*	al_GE_SystemAlarm.Data.2:= 	al_GE_SystemAlarm.Bits.Emergency_Power_Fail:=0; (*3097 is not exist*)*)
	al_GE_SystemAlarm.Data.3:=	al_GE_SystemAlarm.Bits.DC_Low_Insulation 	:= NOT( DI_2.Bits.DCLowInsulation) ;
	al_GE_SystemAlarm.Data.4:=	al_GE_SystemAlarm.Bits.UPS_Power_Fail 		:= NOT( DI_2.Bits.UPSPowerFail);
	al_GE_SystemAlarm.Data.5:=	al_GE_SystemAlarm.Bits.PSU4SystemPowerFail 	:= NOT( DI_2.Bits.PSU4SystemPowerFail);
	al_GE_SystemAlarm.Data.6:=	al_GE_SystemAlarm.Bits.PSU4ValvePowerFail 	:= NOT( DI_2.Bits.PSU4valvePowerFail);
	(*al_GE_SystemAlarm.Data.7:=	al_GE_SystemAlarm.Bits.FanPowerFail 		:= NOT( DI_2.Bits.FanPowerFail) ;*)

	al_GE_SystemAlarm.Data.7:=	al_GE_SystemAlarm.Bits.No1_NOx_sensor_alarm:= (No1.Nox_Common_Alarm.PV) ;

	IF (al_GE_SystemAlarm.Bits.POWER_Fail =1)THEN
		No1.bDosingUnitStop :=1;
		No2.bDosingUnitStop :=1;
		No3.bDosingUnitStop :=1;
		No4.bDosingUnitStop :=1;
	END_IF


END_PROGRAM