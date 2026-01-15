PROGRAM HeartBeatPro
VAR
 	blinkHeartbeat: BLINK;  (*  Heartbeat toggle blink *)
	blinkAlarmBuzzer: BLINK; (*  Alarm buzzer on/off blink  *)
	blinkAlarmLamp: BLINK;   (*  Alarm lamp on/off blink  *)
(*	SCR_alarm_AMS:BOOL;*)
	SCR_alarm_WINGD:BOOL;
	SCR_alarm_GE:BOOL;
	NewErrorDelayCnt:UINT:=0;
	AllAckDelayCnt:UINT:=0;
	ONTIME:TIME:=T#1S;     	(*  Alarm buzzer on time  *)
	OffTIME:TIME:=T#1S;		(*  Alarm buzzer off time  *)
	OffTIME4Sec:TIME:=T#4S;		(*  Alarm buzzer off time  *)
	Reload_IO_Param:BOOL:=FALSE;
	Buzzerclearst1:BOOL:=0;
	Buzzerclearst2:BOOL:=0;
	Error_state:INT;
	Error_state_old:INT;
	iAck_On_Unaccepted_Count_old: INT;
	newalarmcount:INT;

	PT3S:TIME:=T#3S;
	second_Alarm: TON;
	testrest: INT;
	iCntReset_delay:UINT;
	NewErrorDelayCnt2: UINT:=0;
	GE_alarm_ext: BOOL;
	LP_alarm_ext: BOOL;
	SCR_alarm_WINGD_GE: BOOL;
END_VAR
iHeartBeatCnt:=iHeartBeatCnt+1;

(* //Heartbeat for HMI Display *)
	blinkHeartbeat(ENABLE:=TRUE , TIMELOW:=T#500MS , TIMEHIGH:=T#500MS , OUT=> iStatusActive.Bits.HeartBeatFlag );
	SCR_alarm_WINGD:= NOT( bDosingUnitStop OR bQuickDosingStop OR al_LP_SystemAlarm.Bits.Emergency_Stop); (*bScrStopFromSupplyUnit OR *)

	IF( SCR_alarm_WINGD=0)THEN (*0=alarm on*)
		LP.SCR_Common_Alarm.AV:=0;(* 0= shutdown alarm on*)
	ELSIF (
		 bDosingUnitStop =0 AND
		 bQuickDosingStop=0 AND
		 bScrStopFromSupplyUnit=0 AND
		 al_LP_SystemAlarm.Bits.Emergency_Stop=0
	)THEN
		LP.SCR_Common_Alarm.AV:=1; (*1:=no  shutdown  alarm*)
	END_IF


	(*LP second alarm*)
	IF ( iStatusActive.Bits.AlarmStatus=1 OR WarningStatus=1 OR CMN.Alarm_ONOFF)  THEN
		IF ( iAck_On_Unaccepted_Count>0 OR iAck_Off_Unaccepted_Count >0 OR iAck_On_accepted_Count>0) THEN
			LP.SCR_Common_Alarm_AMS.AV:= 0;
			IF ( bNewErrorPulse) THEN
				NewErrorDelayCnt:=NewErrorDelayCnt+1;
				LP.SCR_Common_Alarm_AMS.AV:= 1;
				IF (NewErrorDelayCnt> 3*uHeartTick) THEN (*20190620 mjkim holding time 1 -> 3sec (cause ams indicated signal of over 2sec) *)
					 bNewErrorPulse:=0;
					LP.SCR_Common_Alarm_AMS.AV:= 0;
				END_IF
			ELSE
					NewErrorDelayCnt:=0;
			END_IF
		ELSIF(  iStatusActive.Bits.AlarmStatus=0 AND iAck_On_accepted_Count=0 AND iAck_Off_Unaccepted_Count=0)THEN
			 LP.SCR_Common_Alarm_AMS.AV:=1; (*no alarm*)
			 NewErrorDelayCnt:=0;
		END_IF
	END_IF

	(*GE second alarm*)
	IF ( iStatusActive.Bits.GE_AlarmStatus=1 OR  CMN.Alarm_ONOFF)  THEN
		IF ( iAck_On_Unaccepted_Count>0 OR iAck_Off_Unaccepted_Count >0 OR iAck_On_accepted_Count>0) THEN
			CMN.GE_SCR_Common_Alarm.AV:= 0;
			IF ( bNewErrorPulse_GE) THEN
				NewErrorDelayCnt2:=NewErrorDelayCnt2+1;
				CMN.GE_SCR_Common_Alarm.AV:=1;
				IF (NewErrorDelayCnt2> 3*uHeartTick) THEN (*20190620 mjkim holding time 1 -> 3sec (cause ams indicated signal of over 2sec) *)
					 bNewErrorPulse_GE:=0;
					CMN.GE_SCR_Common_Alarm.AV:=0;
				END_IF
			ELSE
					NewErrorDelayCnt2:=0;
			END_IF
		ELSIF(  iStatusActive.Bits.GE_AlarmStatus=0 AND iAck_On_accepted_Count=0 AND iAck_Off_Unaccepted_Count=0)THEN
			 CMN.GE_SCR_Common_Alarm.AV:=1;		(*no alarm*)
			 NewErrorDelayCnt2:=0;
		END_IF
	ELSE
		CMN.GE_SCR_Common_Alarm.AV:=1;
	END_IF

	(* LP Alarm Lamp  *)
	IF ( iStatusActive.Bits.AlarmStatus=1 OR WarningStatus=1 OR CMN.Alarm_ONOFF  )THEN
		IF (iAck_On_Unaccepted_Count>0 OR iAck_Off_Unaccepted_Count >0) THEN
			blinkAlarmLamp(ENABLE:=TRUE , TIMELOW:=T#500MS , TIMEHIGH:=T#500MS , OUT=> CMN.Common_Alarm_Lamp.AV );
			LP_alarm_ext:=1;
		ELSIF ((iAck_On_Unaccepted_Count=0 AND iAck_On_accepted_Count>0) OR iAck_Off_Unaccepted_Count>0) THEN
			CMN.Common_Alarm_Lamp.AV:=1;
			LP.SCR_Common_Alarm_AMS.AV:= 0;

		ELSIF ( iAck_On_Unaccepted_Count=0AND
				iAck_On_accepted_Count=0  AND
				iAck_Off_Unaccepted_Count=0
		)THEN
			 CMN.Common_Alarm_Lamp.AV:=0;

		ELSE
			;
		END_IF
	ELSE
		IF(LP_alarm_ext=1)THEN
			IF(iAck_On_Unaccepted_Count>0 OR iAck_Off_Unaccepted_Count>0)THEN
					blinkAlarmLamp(ENABLE:=TRUE , TIMELOW:=T#500MS , TIMEHIGH:=T#500MS , OUT=> CMN.Common_Alarm_Lamp.AV );
			ELSIF(iAck_On_Unaccepted_Count>0 AND (iErrorCountOld>0 OR iErrorCount>0))THEN
					CMN.Common_Alarm_Lamp.AV:=1;
			ELSIF (iAck_Off_Unaccepted_Count=0 AND	iErrorCountOld=0 AND iErrorCount=0) THEN
					 CMN.Common_Alarm_Lamp.AV:=0;
					iErrorCountOld:=0;
					LP_alarm_ext:=0;
			END_IF
		ELSE
			 CMN.Common_Alarm_Lamp.AV:=0;
			iErrorCountOld:=0;
		END_IF
	END_IF

	(* GE Alarm Lamp  *)
	IF ( iStatusActive.Bits.GE_AlarmStatus=1  OR CMN.Alarm_ONOFF ) THEN
		IF (iAck_On_Unaccepted_Count>0 OR iAck_Off_Unaccepted_Count >0) THEN
			blinkAlarmLamp(ENABLE:=TRUE , TIMELOW:=T#500MS , TIMEHIGH:=T#500MS , OUT=> CMN.GE_SCR_Common_Alarm_Lamp.AV );
			GE_alarm_ext:=1;
		ELSIF ((iAck_On_Unaccepted_Count=0 AND iAck_On_accepted_Count>0)	OR iAck_Off_Unaccepted_Count>0) THEN
			CMN.GE_SCR_Common_Alarm_Lamp.AV:=1;
		ELSIF (
				iAck_On_Unaccepted_Count=0 AND
				iAck_On_accepted_Count=0  AND
				iAck_Off_Unaccepted_Count=0
		) THEN
			 CMN.GE_SCR_Common_Alarm_Lamp.AV:=0;
		ELSE
			;
		END_IF
	ELSE
		IF(GE_alarm_ext=1)THEN
			IF(iAck_On_Unaccepted_Count>0 OR iAck_Off_Unaccepted_Count>0)THEN
					blinkAlarmLamp(ENABLE:=TRUE , TIMELOW:=T#500MS , TIMEHIGH:=T#500MS , OUT=> CMN.GE_SCR_Common_Alarm_Lamp.AV );
			ELSIF(iAck_On_Unaccepted_Count>0 AND (iErrorCountOld>0 OR iErrorCount>0))THEN
					CMN.GE_SCR_Common_Alarm_Lamp.AV:=1;
			ELSIF (iAck_Off_Unaccepted_Count=0 AND	iErrorCountOld=0 AND iErrorCount=0) THEN
					 CMN.GE_SCR_Common_Alarm_Lamp.AV:=0;
					iErrorCountOld:=0;
					GE_alarm_ext:=0;
			END_IF
		ELSE
			 CMN.GE_SCR_Common_Alarm_Lamp.AV:=0;
			iErrorCountOld:=0;
		END_IF
	END_IF

(* ////////////////////////////////////////////////////////// *)
(* // BUZZER On/Off algorithm is added for safety  *)
(* ////////////////////////////////////////////////////////// *)

	IF (iAck_On_Unaccepted_Count>0 OR iAck_Off_Unaccepted_Count >0) THEN
		IF(LP.PROCESS_SCR.BuzzerOff = FALSE ) THEN
			blinkAlarmBuzzer(ENABLE:=TRUE , TIMELOW:=OnTIME , TIMEHIGH:=OffTIME , OUT=>CMN.Alarm_Buzzer.AV );
			CMN.GE_Common_Alarm_Buzzer.AV :=CMN.Alarm_Buzzer.PV;
		ELSE
			CMN.Alarm_Buzzer.AV := CMN.GE_Common_Alarm_Buzzer.AV:=FALSE;
		END_IF
	ELSIF(iAck_On_Unaccepted_Count=0 )THEN
			CMN.Alarm_Buzzer.AV := CMN.GE_Common_Alarm_Buzzer.AV:=FALSE;
			LP.PROCESS_SCR.BuzzerOff := FALSE;
	END_IF
	(*   0530 gabi  *)
	
	(*IF (LP.PROCESS_SCR.BuzzerTest =1) THEN
		 CMN.Alarm_Buzzer.AV:=1;
		 CMN.GE_Common_Alarm_Buzzer.AV:= 1;
		 CMN.Common_Alarm_Lamp.AV:=1;
		CMN.GE_SCR_Common_Alarm_Lamp.AV:=1;
	ELSE
		;
	END_IF
*)
END_PROGRAM