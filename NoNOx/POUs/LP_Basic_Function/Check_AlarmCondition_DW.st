PROGRAM Check_AlarmCondition_DW
VAR
	iTmp:WORD;
 (*ConvertBit:ConvertBit2Word;*)
	Emergencystop_value1:BOOL;
	Emergencystop_value2:BOOL;
	Emergencystop_value3:BOOL;
	AL_SupplyUreaInletPDS:UINT;
	AL_TDelay_SupplyUreaInletPDS:UINT:=2;
	diSupplyUreaInletPDS_ENA_SP: BOOL;
	Emergencystop_value4: BOOL;
	count: UINT;
END_VAR
count:=count+1;
	alSensorAlarmStatusCnt:=0;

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

	IF ( ioFault3.Data >0) THEN
		 alSensorAlarmStatusCnt:= alSensorAlarmStatusCnt+1;
	END_IF

	IF ( alSensorAlarmStatusCnt>0) OR ( al_LP_SystemAlarm.Data >0) THEN
	 	 iStatusActive.Bits.AlarmStatus:=1;
	ELSE
		 iStatusActive.Bits.AlarmStatus:=0;
	END_IF

		Emergencystop_value1:=NOT(DI_3.Bits.EmergencyStop); (*from panel*)
		Emergencystop_value2:=NOT(DI_1.Bits.ESDBridge);
		Emergencystop_value3:=NOT(DI_1.Bits.ESDECR);

	al_LP_SystemAlarm.Data.0:=	al_LP_SystemAlarm.Bits.Emergency_Stop			:= (Emergencystop_value1 OR Emergencystop_value2 OR Emergencystop_value3);
	al_LP_SystemAlarm.Data.1:=	al_LP_SystemAlarm.Bits.POWER_Fail				:= NOT( DI_2.Bits.PowerFail OR  DI_2.Bits.EmergencyPowerFail);
	IF (al_LP_SystemAlarm.Bits.POWER_Fail=1)THEN
			bDosingUnitStop :=1;
			LP_Dosing_Shutdown_Debug_Code[2]:=TRUE;
	ELSE
			bDosingUnitStop :=0;
	END_IF

	al_LP_SystemAlarm.Data.3:=	al_LP_SystemAlarm.Bits.DC_Low_Insulation		:= NOT( DI_2.Bits.DCLowInsulation) ;
	al_LP_SystemAlarm.Data.4:=	al_LP_SystemAlarm.Bits.UPS_Power_Fail			:= NOT( DI_2.Bits.UPSPowerFail);
	al_LP_SystemAlarm.Data.5:=	al_LP_SystemAlarm.Bits.PSU4SystemPowerFail		:= NOT( DI_2.Bits.PSU4SystemPowerFail);
	al_LP_SystemAlarm.Data.6:=	al_LP_SystemAlarm.Bits.PSU4ValvePowerFail		:= NOT( DI_2.Bits.PSU4valvePowerFail);
	al_LP_SystemAlarm.Data.7:=	al_LP_SystemAlarm.Bits.FanPowerFail				:= NOT( DI_2.Bits.FanPowerFail) ;
(* 	 al_LP_SystemAlarm.Data.8 := al_LP_SystemAlarm.Bits.DCBatteryPowerTrip:=	 NOT( DI_2.Bits.DCBatteryPowerFail) ;*)
(*	al_LP_SystemAlarm.Data.9:= 	al_LP_SystemAlarm.Bits.Blower_seq_fail;
	al_LP_SystemAlarm.Data.10:=  al_LP_SystemAlarm.Bits.Burner_seq_fail;*)
(*	al_LP_SystemAlarm.Data.11:= *)
(*	al_LP_SystemAlarm.Data.12:= *)
(*	al_LP_SystemAlarm.Data.13:= *)
(*	al_LP_SystemAlarm.Data.14:= *)
(*	al_LP_SystemAlarm.Data.15:= *)

	IF ( stControlParam.Bits.WithNOxSensor=1) THEN
		LP.Nox_Concentration.ENA_SF:=1;
	ELSE
		LP.Nox_Concentration.ENA_SF:=0;
	END_IF;

	IF(LP.Reset.PV=1 OR CMN.Reset_Alarm.PV=1)THEN
			al_CMN_SystemAlarm.Bits.No1SupplyPumpFail:=0;
			al_CMN_SystemAlarm.Bits.No2SupplyPumpFail:=0;
	 		warningcode.Bits.MEChamberManualCleaning:=0;
	 		warningcode.Bits.No1ChamberManualCleaning:=0;
	 		warningcode.Bits.No2ChamberManualCleaning:=0;
	 		warningcode.Bits.No3ChamberManualCleaning:=0;
	 		warningcode.Bits.No4ChamberManualCleaning:=0;
			al_CMN_SystemAlarm.Bits.No1SupplyPumpRemoteOffChange:=0;
			al_CMN_SystemAlarm.Bits.No2SupplyPumpRemoteOffChange:=0;
			SupplyUnitChangeOverTrial:=0;
			iofault2.Bits.Burner_fuel_pump_Fail_alarm:=0;
			bScrStopFromSupplyUnit:=0;
	END_IF


		 ioFault1.Data.0:=  	ioFault1.Bits.ASV_Fault 		:= ASV.fValveStatus.Bits.Fault_flag;
		 ioFault1.Data.1:= 		ioFault1.Bits.BTV_Fault 		:= BTV.fValveStatus.Bits.Fault_flag;
		 ioFault1.Data.2:= 		ioFault1.Bits.RSV_Fault 		:= RSV.fValveStatus.Bits.Fault_flag;
		 ioFault1.Data.3:= 		ioFault1.Bits.RBV_Fault 		:= RBV.fValveStatus.Bits.Fault_flag;
		 ioFault1.Data.4:= 		ioFault1.Bits.EGB_SV_Fault 		:= EGB_SV.fValveStatus.Bits.Fault_flag;
		 ioFault1.Data.5:= 		ioFault1.Bits.RTV_Fault 		:= RTV.fValveStatus.Bits.Fault_flag;
		 ioFault1.Data.6:= 		ioFault1.Bits.BSV_Fault 		:= BSV.fValveStatus.Bits.Fault_flag;
		 ioFault1.Data.7:= 		ioFault1.Bits.EGB_BV_Fault 		:= EGB_BV.fValveStatus.Bits.Fault_flag;
(*		 ioFault1.Data.8:=	*)
	(*	 ioFault1.Data.9:= 		*)
	(*	 ioFault1.Data.10:= 		*)
		 ioFault1.Data.11:=  	ioFault1.Bits.ExtVVReadyFail:=  NOT(iStatusActive.Bits.ExtVVReady);
(*		 ioFault1.Data.12:= 	ioFault1.Bits.ChamberInletTempLow;
		 ioFault1.Data.13:=	 	ioFault1.Bits.ChamberTempDiffBig;*)
(*		 ioFault1.Data.14:= 	*)
(*		 ioFault1.Data.15:= 	*)


 		ioFault2.Data.0:=	 	ioFault2.Bits.BurnerCommonAlarm := NOT( DI_2.Bits.BurnerCommonAlarm) ;
		ioFault2.Data.1:= 		ioFault2.Bits.BLowerCommonAlarm := NOT( DI_2.Bits.BlowerCommonAlarm) ;
		(*ioFault2.Data.2:=*)
		ioFault2.Data.3:= 		ioFault2.Bits.DosingFlowMeterFail;
	(*	ioFault2.Data.4:=*)
		ioFault2.Data.5:= 		ioFault2.Bits.Blower_Minor_Alarm 		:=NOT( DI_2.Bits.BlowerMinorAlarm) ;
		ioFault2.Data.6:= 		ioFault2.Bits.UDCInletTemp1DeviationAlarm := aUDC_Temp.fFault[1];
		ioFault2.Data.7:= 		ioFault2.Bits.UDCInletTemp2DeviationAlarm := aUDC_Temp.fFault[2];
		ioFault2.Data.8:= 		ioFault2.Bits.UDCInletTemp3DeviationAlarm := aUDC_Temp.fFault[3];
		ioFault2.Data.9:=		iofault2.Bits.Burner_fuel_pump_Fail_alarm;

		ioFault2.Data.12:= 		ioFault2.Bits.Burner_Minor_Alarm 		:=NOT( DI_2.Bits.BurnerMinorAlarm) ;
		ioFault2.Data.13:= 		ioFault2.Bits.UDCInletTempDeviationFaultAlarm := aUDC_Temp.fFault[4];
		ioFault2.Data.14:= 		ioFault2.Bits.bsootfire := aUDC_Temp.fFault[5];
(*		ioFault2.Data.15:=		;*)


	al_CMN_SystemAlarm.Data.0:=	al_CMN_SystemAlarm.Bits.No1SupplyPumpAbnormal := NOT( DI_1.Bits.No1SupplyPumpAbnormal) ;
	al_CMN_SystemAlarm.Data.1:=	al_CMN_SystemAlarm.Bits.No2SupplyPumpAbnormal := NOT( DI_1.Bits.No2SupplyPumpAbnormal) ;
	(*UreaTankMonitoringProcess
	al_CMN_SystemAlarm.Data.4:=  al_CMN_SystemAlarm.Bits.No1UreaTankLevelLoLo:=1;
	al_CMN_SystemAlarm.Data.6:=  al_CMN_SystemAlarm.Bits.No1UreaTankLevelLow:=1;
	*)

	IF(diSupplyUreaInletPDS_ENA_SP=0)THEN
	 	IF ( diSupplyUreaInletPDS) THEN
				AL_SupplyUreaInletPDS:=AL_SupplyUreaInletPDS+1;
			IF(AL_SupplyUreaInletPDS>AL_TDelay_SupplyUreaInletPDS*uMainTick) THEN
				al_CMN_SystemAlarm.Data.8:= al_CMN_SystemAlarm.Bits.SupplyUreaInletPDSAlarmHigh:=1;
			END_IF
		ELSE
			AL_SupplyUreaInletPDS:=0;
			al_CMN_SystemAlarm.Data.8:= al_CMN_SystemAlarm.Bits.SupplyUreaInletPDSAlarmHigh:=0;
		END_IF
	END_IF

	al_CMN_SystemAlarm.Data.9:=		al_CMN_SystemAlarm.Bits.No1SupplyPumpFail;
	al_CMN_SystemAlarm.Data.10:=	al_CMN_SystemAlarm.Bits.No2SupplyPumpFail;
	al_CMN_SystemAlarm.Data.11:=	al_CMN_SystemAlarm.Bits.No1SupplyPumpRemoteOffChange:=NOT( DI_1.Bits.No1SupplyPumpRemote) ;
	al_CMN_SystemAlarm.Data.12:=	al_CMN_SystemAlarm.Bits.No2SupplyPumpRemoteOffChange:=NOT( DI_1.Bits.No2SupplyPumpRemote) ;
	al_CMN_SystemAlarm.Data.13:= 	al_CMN_SystemAlarm.Bits.Supply_Urea_Temp_HI := CMN.Supply_Urea_Temp.HI;
	al_CMN_SystemAlarm.Data.14:=	al_CMN_SystemAlarm.Bits.Supply_Urea_Temp_LO := CMN.Supply_Urea_Temp.LO;
	al_CMN_SystemAlarm.Data.15:=	al_CMN_SystemAlarm.Bits.Supply_Urea_Temp_SF := CMN.Supply_Urea_Temp.SF;

	al_CMN_SystemAlarm2.Data.2:=	al_CMN_SystemAlarm2.Bits.Supply_Urea_Temp_HIHI := NOT( DI_1.Bits.UreaTankTempHIHI) ;
	al_CMN_SystemAlarm2.Data.5:=	al_CMN_SystemAlarm2.Bits.Supply_Urea_Level_HIHI := NOT( DI_0.Bits.UreaTankDripTrayLevelHIHI) ;
END_PROGRAM