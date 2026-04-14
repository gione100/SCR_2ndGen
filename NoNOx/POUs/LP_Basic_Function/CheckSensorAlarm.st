PROGRAM CheckSensorAlarm
VAR
	iTmp:WORD;
 (*ConvertBit:ConvertBit2Word;*)
	Emergencystop_value1:BOOL;
	Emergencystop_value2:BOOL;
	Emergencystop_value3:BOOL;
	DELAY_Unsuppress:UINT;
	burner_run_count: UINT;
	count: UINT;
	diSupplyUreaInletPDS_ENA_SP: BOOL;
	AL_SupplyUreaInletPDS:UINT;
	AL_TDelay_SupplyUreaInletPDS:UINT:=2;
	No1SupplyPumpAbnormal: BOOL;
END_VAR
count:=count+1;

	alSensorAlarmStatusCnt:=0;

	GetAIValue();
	GetAIValue_CMN();

	Check_AI_Sensor();
	Check_UnsuppressCondition();


	FOR iTmp:=1 TO 14 DO
	(*	ConvertBit(in:=alSensorAlarm2[iTmp]); software bug!!!! *)
		IF ( alSensorAlarm3[iTmp].Data <>0) THEN
			 alSensorAlarmStatus :=(PUTBIT( alSensorAlarmStatus,iTmp,TRUE ));
			 alSensorAlarmStatusCnt:= alSensorAlarmStatusCnt+1;
		ELSE
			 alSensorAlarmStatus :=(PUTBIT( alSensorAlarmStatus,iTmp,FALSE ));
		END_IF
	END_FOR

	IF ( ioFault1.Data >0) THEN
		 alSensorAlarmStatusCnt:= alSensorAlarmStatusCnt+1;
	END_IF
	IF ( ioFault2.Data >0) THEN
		 alSensorAlarmStatusCnt:= alSensorAlarmStatusCnt+1;
	END_IF

	IF (stShipNo = 'SN2277') THEN
		Check_AlarmCondition_2277();
	ELSIF (stShipNo = 'SH131010') THEN
		Check_AlarmCondition_131010();
	ELSIF(stShipNo = 'H3097') THEN
		Check_AlarmCondition_3097();
 	ELSIF (stShipNo = 'DW2495') THEN
		Check_AlarmCondition_DW();
	ELSIF (stShipNo = 'NTS0120809') THEN
		Check_AlarmCondition_NTS();
	(*ELSE
		Check_AlarmCondition();*)
	END_IF

	Check_ShutdownCondition();


IF( al_CMN_SystemAlarm.Data>0 OR al_CMN_SystemAlarm2.Data>0)THEN
	CMN.Alarm_ONOFF:=TRUE;
ELSE
	CMN.Alarm_ONOFF:=FALSE;
END_IF
END_PROGRAM