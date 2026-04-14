PROGRAM RegenerationRunProcess
VAR
	iTmpCnt2:INT:=0;
 	iLeftTime :UDINT:= 0;
	lRegenerationStableTime:UDINT:=0;
	lRegenerationRunTime:UDINT:=0;
	lRegenerationFailTime:UDINT:=0;
	bRegenerationStable:BOOL:=0;
	uiSystemReadyFailSec:UINT:=60;
END_VAR
VAR_INPUT
	lBurnerRunningTime :UDINT :=0 ;
END_VAR

(*   Regeneration RUN Process     *)
	lRegenerationRunTime :=lRegenerationRunTime+1;

	IF(ioFault2.Bits.NO1_Burner_Fuel_Pump_Abnormal=1 AND ioFault2.Bits.NO2_Burner_Fuel_Pump_Abnormal=1)THEN
 			iRegenerationState := 30;
			 iRegenerationCnt:=0;
			 bRegenerationRun:=0;
	 END_IF

	IF ( iRegenerationState>2 AND iRegenerationState < 30) THEN
			IF (( ams.iMERunning=0) OR ( ams.iLowSulfurSupplied =0)) THEN
				 iRegenerationState := 30;
				 iRegenerationCnt:=0;
				 bRegenerationRun:=0;
			END_IF
	
		(* safety code for Emergency Stop  *)
			IF ( al_LP_SystemAlarm.Bits.Emergency_Stop =1) THEN
				 iRegenerationState := 30;   
				 iRegenerationCnt:=0;
				 bRegenerationRun:=0;
			END_IF
	END_IF

	IF (ioFault2.Bits.UDCInletTempDeviationFaultAlarm)THEN
	  		 iRegenerationState := 30;
			 iRegenerationCnt:=0;
			 bRegenerationRun:=0;
	 END_IF

	IF ( DI_2.Bits.BurnerRunning =1) THEN
		lBurnerRunningTime:=lBurnerRunningTime+1;
	END_IF


	IF (  ROUND(LP.Chamber_Inlet_Temp.PV,1) >=  stRegenerationParam.rChamberInletTempStable) THEN
		bRegenerationStable:=1;
	ELSIF (  ROUND(LP.Chamber_Inlet_Temp.PV,1) <  stRegenerationParam.rChamberInletTempStableLow) THEN
		bRegenerationStable:=0;
		iLeftTime :=  stRegenerationParam.RegenerationRunTime*60* uliTick100ms -lRegenerationStableTime;
	END_IF;

	IF (bRegenerationStable) THEN
		lRegenerationStableTime:=lRegenerationStableTime+1;
		 IF (lRegenerationStableTime>=  stRegenerationParam.RegenerationRunTime*60* uliTick100ms) THEN
			 iRegenerationState :=30;
			 iRegenerationCnt:=0;
			 iRegenerationFailCount:=0;
			
			 timRegenerationLast:= timSCRRunningTotal;
		END_IF
		IF (iLeftTime>1) THEN
			iLeftTime:=iLeftTime-1;
		END_IF
	ELSE
		lRegenerationStableTime:=0;
	END_IF

	(* Hysterisys temp. setting *)
 	IF (   ROUND(LP.Chamber_Inlet_Temp.PV,1) >=  BurnerSetPoint.ChamberInletTempMax4Regeneration) THEN
		 burner.oOutValue := BurnerSetPoint.HighSP4Regeneration;
	END_IF;
			
	IF (   ROUND(LP.Chamber_Inlet_Temp.PV,1) <=  BurnerSetPoint.ChamberInletTempMin4Regeneration) THEN
		 burner.oOutValue := BurnerSetPoint.LowSP4Regeneration; 
	END_IF;
		(* safety code   *) 
	IF (  LP.Chamber_Inlet_Temp.HI ) THEN
(*			//  calculate burner running time; *)
		IF (lBurnerRunningTime>  stRegenerationParam.ChamberInletTempHighHour*60*60* uliTick100ms) THEN
(*					// alarm code generation and time delay 10 sec  *)
			iTmpCnt2:=4;
			(*// alarm code generation Chamber inlet Temp High  *)
			 iRegenerationFailCount:= iRegenerationFailCount+1;
			 iRegenerationState :=30;  
			 iRegenerationCnt:=0;
		END_IF
	END_IF
			

	IF ( LP.Chamber_Outlet_Temp.HI) THEN
		IF (lBurnerRunningTime>  stRegenerationParam.ChamberOutletTempHighHour*60*60* uliTick100ms) THEN
(*					// alarm code generation Chamber Outlet Temp High  *)
			iTmpCnt2:=8;
			 iRegenerationFailCount:= iRegenerationFailCount+1;
			 iRegenerationState :=30;
			 iRegenerationCnt:=0;
		END_IF
	END_IF
		
	 
			(*
//////////////////////////////////////////////////////
//  remark !!! Check for the failure mode 
//
//////////////////////////////////		*)
	IF ( LP_UDC.Temp_For_Udc_Inlet_Mean.HH) THEN
		 iRegenerationFailCount:= iRegenerationFailCount+1;
	
		 iRegenerationState := 30;   
		 iRegenerationCnt:=0;
		iTmpCnt2:=77;
	END_IF
	
	IF (( blower.iReady=0) OR ( blower.iCommonAlarm=1) OR  ( burner.iReady=0) OR (LP.Ext_Valve_Sys_Ready.PV=0) OR (iStatusActive.Bits.ExtVVReady=0)) THEN
(*  Regeneration  stop process  *)
		lRegenerationFailTime:=lRegenerationFailTime+1;
		 
		
		IF (lRegenerationFailTime > uiSystemReadyFailSec* uliTick100ms) THEN
			 iRegenerationFailCount:= iRegenerationFailCount+1;
		
			 iRegenerationState := 30;   
			 iRegenerationCnt:=0;
			iTmpCnt2:=99;
		END_IF
	END_IF
	
 
	IF (iLeftTime <= 0) THEN 
		iLeftTime:=0;
	END_IF

	 sdtRemainTime:=CNT_TO_SDT(iLeftTime);


END_PROGRAM