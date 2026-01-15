PROGRAM Count_BitStatus_GE  (* 20msec PLC_PROG task *)
VAR
	Man_Count:INT:=0;
	Interlock_Count:INT:=0;
	Err_Count:INT:=0;
	Error_Count_Old:INT:=0;
	Tmp_Cnt:INT:=0;
 	counter:INT:=0;
	Tmp_Word:WORD:=0;
    ConvertBit:ConvertBit2Word;
	Buzzerclearcounter:INT:=0;
	Time_delay:INT:=0;

	Err_Count2:INT:=0;
	Error_Count_Old2:INT:=0;
	Err_Count3:INT:=0;
	Error_Count_Old3:INT:=0;
	Err_Count4:INT:=0;
	Error_Count_Old4:INT:=0;
	EngineLoadLows: BOOL;
	ack_count_down: UINT;
	ack_count: BOOL;
	ack_on_event: BOOL;
END_VAR

	Err_Count:= alSensorAlarmStatusCnt_GE;
	
	Tmp_Cnt:=BIT_COUNT(IN:=  al_GE_SystemAlarm.Data);
	Err_Count:=Err_Count +Tmp_Cnt;

	Tmp_Cnt:=BIT_COUNT(IN:=  al_CMN_SystemAlarm.Data);
	Err_Count:=Err_Count +Tmp_Cnt;

	Tmp_Cnt:=BIT_COUNT(IN:=  al_CMN_SystemAlarm2.Data);
	Err_Count:=Err_Count +Tmp_Cnt;

	Tmp_Cnt:=BIT_COUNT(IN:=  No1.Alarm_HH.Data);
	Err_Count:=Err_Count +Tmp_Cnt;
	Tmp_Cnt:=BIT_COUNT(IN:=  No1.Alarm_HI.Data);
	Err_Count:=Err_Count +Tmp_Cnt;
	Tmp_Cnt:=BIT_COUNT(IN:=  No1.Alarm_LO.Data);
	Err_Count:=Err_Count +Tmp_Cnt;
	Tmp_Cnt:=BIT_COUNT(IN:=  No1.Alarm_LL.Data);
	Err_Count:=Err_Count +Tmp_Cnt;
	Tmp_Cnt:=BIT_COUNT(IN:=  No1.Alarm_SF.Data);
	Err_Count:=Err_Count +Tmp_Cnt;

	Tmp_Cnt:=BIT_COUNT(IN:=  No1.ioFault.Data);
	Err_Count:=Err_Count +Tmp_Cnt;


	Tmp_Cnt:=BIT_COUNT(IN:=  No2.Alarm_HH.Data);
	Err_Count:=Err_Count +Tmp_Cnt;
	Tmp_Cnt:=BIT_COUNT(IN:=  No2.Alarm_HI.Data);
	Err_Count:=Err_Count +Tmp_Cnt;
	Tmp_Cnt:=BIT_COUNT(IN:=  No2.Alarm_LO.Data);
	Err_Count:=Err_Count +Tmp_Cnt;
	Tmp_Cnt:=BIT_COUNT(IN:=  No2.Alarm_LL.Data);
	Err_Count:=Err_Count +Tmp_Cnt;
	Tmp_Cnt:=BIT_COUNT(IN:=  No2.Alarm_SF.Data);
	Err_Count:=Err_Count +Tmp_Cnt;

	Tmp_Cnt:=BIT_COUNT(IN:=  No2.ioFault.Data);
	Err_Count:=Err_Count +Tmp_Cnt;


	Tmp_Cnt:=BIT_COUNT(IN:=  No3.Alarm_HH.Data);
	Err_Count:=Err_Count +Tmp_Cnt;
	Tmp_Cnt:=BIT_COUNT(IN:=  No3.Alarm_HI.Data);
	Err_Count:=Err_Count +Tmp_Cnt;
	Tmp_Cnt:=BIT_COUNT(IN:=  No3.Alarm_LO.Data);
	Err_Count:=Err_Count +Tmp_Cnt;
	Tmp_Cnt:=BIT_COUNT(IN:=  No3.Alarm_LL.Data);
	Err_Count:=Err_Count +Tmp_Cnt;
	Tmp_Cnt:=BIT_COUNT(IN:=  No3.Alarm_SF.Data);
	Err_Count:=Err_Count +Tmp_Cnt;

	Tmp_Cnt:=BIT_COUNT(IN:=  No3.ioFault.Data);
	Err_Count:=Err_Count +Tmp_Cnt;


	Tmp_Cnt:=BIT_COUNT(IN:=  No4.Alarm_HH.Data);
	Err_Count:=Err_Count +Tmp_Cnt;
	Tmp_Cnt:=BIT_COUNT(IN:=  No4.Alarm_HI.Data);
	Err_Count:=Err_Count +Tmp_Cnt;
	Tmp_Cnt:=BIT_COUNT(IN:=  No4.Alarm_LO.Data);
	Err_Count:=Err_Count +Tmp_Cnt;
	Tmp_Cnt:=BIT_COUNT(IN:=  No4.Alarm_LL.Data);
	Err_Count:=Err_Count +Tmp_Cnt;
	Tmp_Cnt:=BIT_COUNT(IN:=  No4.Alarm_SF.Data);
	Err_Count:=Err_Count +Tmp_Cnt;

	Tmp_Cnt:=BIT_COUNT(IN:=  No4.ioFault.Data);
	Err_Count:=Err_Count +Tmp_Cnt;

	iErrorCount_GE :=Err_Count;

	IF ( iErrorCount_GE > iErrorCountOld_GE) AND ( iErrorCount_GE > 1) THEN
	(*IF(iAck_On_Unaccepted_Count>0)THEN*)
		 bNewErrorPulse_GE:=1;
		iErrorCountOld_GE :=iErrorCount_GE;
	(*	 hmiCmd.Bits.BuzzerOff:=0;*)
	END_IF;

(*	bAll_Ack_On_From_HMI:= CMN.AlarmACK.PV;*)
	IF ( iErrorCount_GE <= iErrorCountOld_GE AND bAll_Ack_On_From_HMI=1) THEN
		iErrorCountOld_GE := iErrorCount_GE;
	END_IF

	IF( iAck_On_Unaccepted_Count>0)THEN
		ack_on_event:=1;
	END_IF

	IF(ack_on_event=1)THEN
	 	IF(iAck_On_Unaccepted_Count=0)THEN
			bAll_Ack_On_From_HMI:=1;
		END_IF
	END_IF

	IF(bAll_Ack_On_From_HMI=1 )THEN
		ack_count:=1;

	END_IF
	
	IF(ack_count=1)THEN
		ack_count_down:=ack_count_down+1;
		IF(ack_count_down>10)THEN
			iErrorCountOld_GE := iErrorCount_GE;
			ack_count_down:=11;
			ack_count:=0;
			ack_on_event:=0;
			bAll_Ack_On_From_HMI:=0;
		END_IF
	ELSE
		ack_count_down:=0;
	END_IF


	(* Safety code for NewError Clear *)
	IF (iErrorCount_GE=0) THEN
		bNewError_GE:=0;
	END_IF

END_PROGRAM