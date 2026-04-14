PROGRAM Check_AlarmCondition_GE4

VAR
	 iTmp:WORD;
 (*ConvertBit:ConvertBit2Word;*)
	cnt_nox_con_max: UINT;
	Emergencystop_value1: BOOL;
	Emergencystop_value2: BOOL;
	Emergencystop_value3: BOOL;
	Emergencystop_value4: BOOL;
	count: INT;
END_VAR
	count:=count+1;

	IF (No4.Alarm_SF.Data >0 OR
		No4.Alarm_LL.Data >0 OR
		No4.Alarm_LO.Data >0 OR
		No4.Alarm_HH.Data >0 OR
		No4.Alarm_HI.Data >0
	) THEN
		 alSensorAlarmStatusCnt_GE:= alSensorAlarmStatusCnt_GE+1;
	END_IF


IF(No4.Nox_Concentration.PV>= No4.Nox_Concentration.HV)THEN
	cnt_nox_con_max:=cnt_nox_con_max +1;
	IF(cnt_nox_con_max>600 * uMainTick)THEN
		No4.ioFault.Bits.NOx_compensation_timeout:=1;
	END_IF
ELSE
	No4.ioFault.Bits.NOx_compensation_timeout:=0;
	cnt_nox_con_max:=0;
END_IF

	al_GE_SystemAlarm.Data.10:=	al_GE_SystemAlarm.Bits.No4_NOx_sensor_alarm		:= (No4.Nox_Common_Alarm.PV) ;
END_PROGRAM