FUNCTION_BLOCK old_old_Check_AlarmCondition_GE
VAR_IN_OUT
	IN:GE_Typ;
END_VAR
VAR
	 iTmp:WORD;
 (*ConvertBit:ConvertBit2Word;*)

	Emergencystop_value1: BOOL;
	Emergencystop_value2: BOOL;
	Emergencystop_value3: BOOL;
	Emergencystop_value4: BOOL;
END_VAR
	alSensorAlarmStatusCnt:=0;

	IF (No1.ALARM_SF.Data >0 OR
		No1.ALARM_LL.Data >0 OR
		No1.ALARM_LO.Data >0 OR
		No1.ALARM_HH.Data >0 OR
		No1.ALARM_HI.Data >0
	) THEN
		 alSensorAlarmStatusCnt:= alSensorAlarmStatusCnt+1;
	END_IF


	al_GE_SystemAlarm.Data.0:=	al_GE_SystemAlarm.Bits.Emergency_Stop  		:= (Emergencystop_value1 OR Emergencystop_value2 OR Emergencystop_value3 OR Emergencystop_value4) ;
	al_GE_SystemAlarm.Data.1:=	al_GE_SystemAlarm.Bits.POWER_Fail 			:= NOT( DI_2.Bits.PowerFail);
	al_GE_SystemAlarm.Data.2:= 	al_GE_SystemAlarm.Bits.Emergency_Power_Fail := NOT( DI_2.Bits.EmergencyPowerFail) ;
	al_GE_SystemAlarm.Data.3:=	al_GE_SystemAlarm.Bits.DC_Low_Insulation 	:= NOT( DI_2.Bits.DCLowInsulation) ;
	al_GE_SystemAlarm.Data.4:=	al_GE_SystemAlarm.Bits.UPS_Power_Fail 		:= NOT( DI_2.Bits.UPSPowerFail);
	al_GE_SystemAlarm.Data.5:=	al_GE_SystemAlarm.Bits.PSU4SystemPowerFail 	:= NOT( DI_2.Bits.PSU4SystemPowerFail);
	al_GE_SystemAlarm.Data.6:=	al_GE_SystemAlarm.Bits.PSU4ValvePowerFail 	:= NOT( DI_2.Bits.PSU4valvePowerFail);
	al_GE_SystemAlarm.Data.7:=	al_GE_SystemAlarm.Bits.FanPowerFail 		:= NOT( DI_2.Bits.FanPowerFail) ;


	No1.ioFault.Data.0:=  No1.ioFault.Bits.RBV_Fault := No1.RBV.fValveStatus.Bits.Fault_flag;
	No1.ioFault.Data.1:=  No1.ioFault.Bits.RSV_Fault := No1.RSV.fValveStatus.Bits.Fault_flag;


(* With Nox sensor *)
IF ( No1.GE_SET.stControlParam[8].VAL=1) THEN
	No1.Nox_Concentration.ENA_SF:=1;
ELSE
	No1.Nox_Concentration.ENA_SF:=0;
END_IF;


END_FUNCTION_BLOCK