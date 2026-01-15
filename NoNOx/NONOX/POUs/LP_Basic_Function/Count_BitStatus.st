	PROGRAM Count_BitStatus  (* 20msec PLC_PROG task *)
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
	ack_count: BOOL;
	ack_count_down: UINT;
	ack_on_event: BOOL;
END_VAR
Tmp_Cnt:=BIT_COUNT(IN:= DI_0_AutoFlag.Data);
Man_Count:=Tmp_Cnt;
Tmp_Cnt:=BIT_COUNT(IN:=  DI_1_AutoFlag.Data);
Man_Count:=Man_Count+Tmp_Cnt;
Tmp_Cnt:=BIT_COUNT(IN:=  DI_2_AutoFlag.Data);
Man_Count:=Man_Count+Tmp_Cnt;
Tmp_Cnt:=BIT_COUNT(IN:=  DO_0_AutoFlag.Data);
Man_Count:=Man_Count+Tmp_Cnt;
Tmp_Cnt:=BIT_COUNT(IN:=  DO_1_AutoFlag.Data);
Man_Count:=Man_Count+Tmp_Cnt;
Tmp_Cnt:=BIT_COUNT(IN:=  DO_2_AutoFlag.Data);
Man_Count:=Man_Count+Tmp_Cnt;
Tmp_Cnt:=BIT_COUNT(IN:=  DO_3_AutoFlag.Data);
Man_Count:=Man_Count+Tmp_Cnt;
Tmp_Cnt:=BIT_COUNT(IN:=  DO_4_AutoFlag.Data);
Man_Count:=Man_Count+Tmp_Cnt;

Tmp_Cnt:=BIT_COUNT(IN:=  AI_0_AutoFlag.Data);
Man_Count:=Man_Count+Tmp_Cnt;
Tmp_Cnt:=BIT_COUNT(IN:=  AI_1_AutoFlag.Data);
Man_Count:=Man_Count+Tmp_Cnt;

Tmp_Cnt:=BIT_COUNT(IN:=  AO_0_AutoFlag.Data);
Man_Count:=Man_Count+Tmp_Cnt;

Tmp_Word:= manMode1.Data AND 16#00FF;
Tmp_Cnt:=BIT_COUNT(IN:= Tmp_Word);
Man_Count:=Man_Count+Tmp_Cnt;

 iManModeCount:=Man_Count;


(*Interlock_Count:=Tmp_Cnt;*)

(*Interlock_Count:=Interlock_Count+Tmp_Cnt;*)
(*  REMARK *)
(* Tmp_Cnt:=BIT_COUNT(IN:= inhibit_Gr3.Data); *)
(* Interlock_Count:=Interlock_Count+Tmp_Cnt; *)
(* iInterlockCount :=Interlock_Count;*)
(* //// //// *)

Err_Count:= alSensorAlarmStatusCnt;

Tmp_Cnt:=BIT_COUNT(IN:=  al_LP_SystemAlarm.Data);
Err_Count:=Err_Count +Tmp_Cnt;

Tmp_Cnt:=BIT_COUNT(IN:=  al_CMN_SystemAlarm.Data);
Err_Count:=Err_Count +Tmp_Cnt;

Tmp_Cnt:=BIT_COUNT(IN:=  al_CMN_SystemAlarm2.Data);
Err_Count:=Err_Count +Tmp_Cnt;

FOR counter:=1 TO 15 DO
	(*  ConvertBit(in:=alSensorAlarm[counter]);  *)
	Tmp_Cnt:=BIT_COUNT(IN:=  alSensorAlarm3[counter].Data);
	Err_Count:=Err_Count +Tmp_Cnt;
END_FOR


	Tmp_Cnt:=BIT_COUNT(IN:=  ioFault1.Data);
	Err_Count:=Err_Count +Tmp_Cnt;
	Tmp_Cnt:=BIT_COUNT(IN:=  ioFault2.Data);
	Err_Count:=Err_Count +Tmp_Cnt;
	Tmp_Cnt:=BIT_COUNT(IN:=  ioFault3.Data);
	Err_Count:=Err_Count +Tmp_Cnt;
	iErrorCount :=Err_Count;


IF ( iErrorCount > iErrorCountOld) AND ( iErrorCount > 1) THEN
(*IF(iAck_On_Unaccepted_Count>0)THEN*)
	 bNewErrorPulse:=1;
	iErrorCountOld :=iErrorCount;
(*	 hmiCmd.Bits.BuzzerOff:=0;*)
END_IF;


IF ( iErrorCount <= iErrorCountOld AND iAck_Off_Unaccepted_Count=0) THEN
	iErrorCountOld := iErrorCount;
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
	IF(ack_count_down>50)THEN
		iErrorCountOld := iErrorCount;
		ack_count_down:=55;
		ack_count:=0;
		ack_on_event:=0;
		bAll_Ack_On_From_HMI:=0;
	END_IF
ELSE
	ack_count_down:=0;
END_IF


(*warningCode.Data.0 :=warningCode.Bits.EngineLoadLows;*)
(*warningCode.Data.1 :=warningCode.Bits.warning_spare1 ;*)
warningCode.Data.2 :=warningCode.Bits.No1PumpToRemoteChange ;
warningCode.Data.3 :=warningCode.Bits.No2PumpToRemoteChange ;
warningCode.Data.4 :=warningCode.Bits.RegenerationAvailable ;
warningCode.Data.5 :=warningCode.Bits.SetValveManualmode ;
warningCode.Data.6 :=warningCode.Bits.SetSCRControlManualmode ;
(*warningCode.Data.7 :=warningCode.Bits.No1UreaTankLevelLow ;
warningCode.Data.8 :=warningCode.Bits.No2UreaTankLevelLow ;*)
warningCode.Data.9 :=warningCode.Bits.DosingFlowmeterNoReply ;
warningCode.Data.10 :=warningCode.Bits.MEChamberManualCleaning ;
warningCode.Data.11 :=warningCode.Bits.No1ChamberManualCleaning ;
warningCode.Data.12 :=warningCode.Bits.No2ChamberManualCleaning ;
warningCode.Data.13 :=warningCode.Bits.No3ChamberManualCleaning ;
warningCode.Data.14 :=warningCode.Bits.No4ChamberManualCleaning ;
warningCode.Data.15 :=warningCode.Bits.SystemTagCommunicationErrors ;

 iWarningCount :=BIT_COUNT(IN:=  warningCode.Data);

IF ( iWarningCount > iWarningCountOld) THEN
	WarningStatus:=1;
	 bNewError:=1;
(*	 hmiCmd.Bits.BuzzerOff:=0;*)
ELSE
	WarningStatus:=0;
END_IF

IF ( warningCode.Data >0) THEN
	WarningStatus:=1;
ELSE
	WarningStatus:=0;
END_IF

IF ( iWarningCount < iWarningCountOld) THEN
	 iWarningCountOld := iWarningCount;
END_IF
(* Safety code for NewError Clear *)
IF (iWarningCount=0) AND (iErrorCount=0) THEN
	bNewError:=0;
END_IF

END_PROGRAM