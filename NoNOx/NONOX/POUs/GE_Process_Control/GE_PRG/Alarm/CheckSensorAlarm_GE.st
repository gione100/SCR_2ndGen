PROGRAM CheckSensorAlarm_GE
VAR
	iTmp:WORD;
 (*ConvertBit:ConvertBit2Word;*)

END_VAR

	alSensorAlarmStatusCnt_GE:=0;

	GetInValue_No1();
	GetInValue_No2();
	GetInValue_No3();
	GetInValue_No4();
	GetAIValue_CMN();
	Check_AI_Sensor_GE1();
	Check_AI_Sensor_GE2();
	Check_AI_Sensor_GE3();
	Check_AI_Sensor_GE4();

	IF ( No1.ioFault.Data >0  OR No1.Alarm_ON_OFF ) THEN
		 alSensorAlarmStatusCnt_GE:= alSensorAlarmStatusCnt_GE+1;
	END_IF
	IF ( No2.ioFault.Data >0 OR No2.Alarm_ON_OFF) THEN
		 alSensorAlarmStatusCnt_GE:= alSensorAlarmStatusCnt_GE+1;
	END_IF
	IF ( No3.ioFault.Data >0 OR No3.Alarm_ON_OFF ) THEN
		 alSensorAlarmStatusCnt_GE:= alSensorAlarmStatusCnt_GE+1;
	END_IF

	IF ( No4.ioFault.Data >0 OR No4.Alarm_ON_OFF) THEN
		 alSensorAlarmStatusCnt_GE:= alSensorAlarmStatusCnt_GE+1;
	END_IF

	IF ( alSensorAlarmStatusCnt_GE>0) OR ( al_GE_SystemAlarm.Data >0) THEN
	 	 iStatusActive.Bits.GE_AlarmStatus:=1;
	ELSE
		 iStatusActive.Bits.GE_AlarmStatus:=0;
	END_IF

	Check_AlarmCondition_GE1();
	Check_AlarmCondition_GE2();
	Check_AlarmCondition_GE3();
	Check_AlarmCondition_GE4();
	Check_ShutdownCondition_GE1();
	Check_ShutdownCondition_GE2();
	Check_ShutdownCondition_GE3();
	Check_ShutdownCondition_GE4();

	Check_UnsuppressCondition_GE1();
	Check_UnsuppressCondition_GE2();
	Check_UnsuppressCondition_GE3();
	Check_UnsuppressCondition_GE4();
END_PROGRAM