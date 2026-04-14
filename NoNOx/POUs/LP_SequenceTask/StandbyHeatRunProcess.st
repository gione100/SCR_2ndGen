PROGRAM StandbyHeatRunProcess
VAR
	iTmpCnt2:INT:=0;
	uiSystemReadyFailSec:UINT:=60;
END_VAR
VAR_INPUT
	lBurnerRunningTime :UDINT :=0 ;
END_VAR
(*	iLeftTime:=iLeftTime+1; *)
 	IF ( iStandbyHeatState = 20) THEN
	(* // standby heat stop check  *) 
		IF (( ercs.iEngageSCR=1) OR ( ams.iMERunning=1) OR
			(LP.Ext_Valve_Sys_Ready.PV=0) OR (iStatusActive.Bits.ExtVVReady=0)OR
			( blower.iCommonAlarm=1) OR ( burner.iCommonAlarm=1) OR
			(al_LP_SystemAlarm.Bits.Burner_seq_fail=1 )OR (al_LP_SystemAlarm.Bits.Blower_seq_fail=1)
			) THEN
(*		// standby heat stop process  *)
			iStandbyHeatState := 30;
			iStandbyHeatfault:=1;
			iStandbyHeatCnt:=0;
			iTmpCnt2:=1223;
		END_IF
		IF ( al_LP_SystemAlarm.Bits.Emergency_Stop =1) THEN
			iStandbyHeatState := 30;
			iStandbyHeatfault:=2;
			iStandbyHeatCnt:=0;
		END_IF
	END_IF

	IF(ioFault2.Bits.NO1_Burner_Fuel_Pump_Abnormal=1 AND ioFault2.Bits.NO2_Burner_Fuel_Pump_Abnormal=1)THEN
 			iStandbyHeatState := 30;
			iStandbyHeatCnt:=0;
	 END_IF

	IF (ioFault2.Bits.UDCInletTempDeviationFaultAlarm)THEN
	  		iStandbyHeatState := 30;
			iStandbyHeatfault:=3;
			iStandbyHeatCnt:=0;
	 END_IF

	IF ( DI_2.Bits.BurnerRunning =1) THEN
		lBurnerRunningTime:=lBurnerRunningTime+1;
	END_IF

	 LP.Standby_Heat_Running_AMS.AV :=1;

	IF ( LP_UDC.Temp_For_Udc_Inlet_Mean.HH) THEN
		iStandbyHeatState :=30;
		iStandbyHeatfault:=4;
		iStandbyHeatCnt:=0;
		iTmpCnt2:=77;
	END_IF

	IF (  LP.Chamber_Inlet_Temp.PV <   LP.Chamber_Inlet_Temp.VLL) THEN
		IF (lBurnerRunningTime >  stStandbyHeatParam.BurnerMaxRunTime4Alarm*60*60* uliTick100ms) THEN
			ioFault1.Data.12:= ioFault1.Bits.ChamberInletTempLow:=1;
			iStandbyHeatState :=30;
			iStandbyHeatfault:=5;
			iStandbyHeatCnt:=0;
			iTmpCnt2:=77;
		END_IF
	ELSE
		ioFault1.Data.12:= ioFault1.Bits.ChamberInletTempLow:=0;
	END_IF;
		 

	(* Window temp control *)
    (*  Temp > 250 then burner set point = 300 *)	
	IF ( ROUND(LP.Chamber_Outlet_Temp.PV,1) >=  BurnerSetPoint.ChamberInletTempMax4StandbyHeat) THEN
		 burner.oOutValue := BurnerSetPoint.HighSP4StandbyHeat;  
	END_IF;
	(*  Temp < 230 then burner set point = 320 *)
	IF (  ROUND(LP.Chamber_Outlet_Temp.PV,1) <=  BurnerSetPoint.ChamberInletTempMin4StandbyHeat) THEN
		 burner.oOutValue :=  BurnerSetPoint.LowSP4StandbyHeat;
	END_IF;

	IF (( blower.iReady=0) OR  ( burner.iReady=0)) THEN
		 lStandbyHeatFailTime := lStandbyHeatFailTime+1;
			IF ( lStandbyHeatFailTime > uiSystemReadyFailSec* uliTick100ms) THEN
				iStandbyHeatState := 30;
				iStandbyHeatfault:=6;
				iStandbyHeatCnt:=0;
				iTmpCnt2:=1223;
			END_IF;
	END_IF 

(*	 *)
(*	IF (iLeftTime < 0) THEN  *)
(*		iLeftTime:=0; *)
(*	END_IF *)
(*	 *)
(*	 sdtRemainTime:=CNT_TO_SDT(iLeftTime); *)

END_PROGRAM