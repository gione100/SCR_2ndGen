PROGRAM SupplyPumpMonitoringProcess
VAR
	SUPPLY_RUNOFF:TON;
	PT15S:TIME:=T#15S;
	PT60S:TIME:=T#60S;
	PT10S:TIME:=T#10S;
	PT12S:TIME:=T#12S;
	PT2S:TIME:=T#2S;
	SUPPLY_ACTIVE:TON;
	cntSupplyUnitStop:DINT:=0;
	cntSupplyUnitStart:DINT:=0;
	cntSupplytrial_reset1: UINT;
	cntSupplytrial_reset2: UINT;
	countpumprunoff: UINT;
	countpumpstop: UINT;
	countpumprunmonitoring: UINT;
	changeover_debugpoint: INT;
	supply_pump_auto_count: UINT;
END_VAR
	SupplyPumpMonitoringCnt:= SupplyPumpMonitoringCnt+1;

(*	Supply pump unit interface  *)
(*Check	Supply pump PT sensor fault *)
	IF (( CMN.Supply_Urea_Inlet_PT.SF =0)
	AND ( CMN.Supply_Urea_Outlet_PT.SF =0)
(*	AND ( CMN.Supply_Urea_Temp.SF =0)*)
) THEN
		 stInterface.Bits.SupplyUnitInterfaceOkay :=1;
	ELSE
		 stInterface.Bits.SupplyUnitInterfaceOkay :=0;
	END_IF;

(*Check	Supply pump no1 pumpfail *)
	IF ( al_CMN_SystemAlarm.Bits.No1SupplyPumpFail=1) THEN
			IF ( SupplyStarter.iNo1SupplyPumpRunning=1)THEN
				 iNo1PumpStop:=1;
			END_IF
	END_IF
(*Check	Supply pump no2 pumpfail *)
	IF ( al_CMN_SystemAlarm.Bits.No2SupplyPumpFail=1) THEN
			IF ( SupplyStarter.iNo2SupplyPumpRunning=1)THEN
				 iNo2PumpStop:=1;
			END_IF
	END_IF

(*	IF( CMN.Supply_Pump_Auto.PV=0)THEN*)
	IF (LP_SET.stSystemParam[3].VAL=1 )THEN (*ge engine option on*)
		IF( 	LP.SCR_Control_Auto.PV=0 AND
				NO1.SCR_Remote_Mode.PV=0 AND
				NO2.SCR_Remote_Mode.PV=0 AND
				NO3.SCR_Remote_Mode.PV=0 AND
				NO4.SCR_Remote_Mode.PV=0
		)THEN
			gbAll_SCR_Manual_mode:=TRUE;
		ELSE
			gbAll_SCR_Manual_mode:=FALSE;
		END_IF
	ELSE (*no ge engine option*)
		IF( LP.SCR_Control_Auto.PV=0 )THEN
			gbAll_SCR_Manual_mode:=TRUE;
		ELSE
			gbAll_SCR_Manual_mode:=FALSE;
		END_IF
	END_IF

	IF( CMN.Supply_Pump_Auto.PV=FALSE)THEN
			IF ( No1_Supply.Man_Start=1)THEN
				Supply_Pump1_Manual_Start_flag:=1; (*manual start flag on*)
				Supply_Req.Request_Manual_1:=1;
				SupplyPumpStart:=1;
				SupplyPumpStop:=0;
			END_IF

			IF ( No2_Supply.Man_Start=1)THEN
				Supply_Pump2_Manual_Start_flag:=1; (*manual start flag on*)
				Supply_Req.Request_Manual_2:=1;
				SupplyPumpStart:=1;
				SupplyPumpStop:=0;
			END_IF

			IF ( No1_Supply.Man_Stop=1)THEN
				Supply_Pump1_Manual_Stop_flag:=1; (*manual start flag on*)
				Supply_Req.Request_Manual_1:=0;
				SupplyPumpStart:=0;
				SupplyPumpStop:=1;
			END_IF

			IF ( No2_Supply.Man_Stop=1)THEN
				Supply_Pump2_Manual_Stop_flag:=1; (*manual start flag on*)
				Supply_Req.Request_Manual_2:=0;
				SupplyPumpStart:=0;
				SupplyPumpStop:=1;
			END_IF
		supply_pump_auto_count:=0;
	ELSE
		IF( CMN.Supply_Pump_Auto.PV=1)THEN
			supply_pump_auto_count:=supply_pump_auto_count+1;
			IF(supply_pump_auto_count>10)THEN
				Supply_Req.Request_Manual_1:=0;
				Supply_Req.Request_Manual_2:=0;
			END_IF
		END_IF
	END_IF

(*	Supply_Req.Request_GE_ALL:= Supply_Req.Request_GE[1] OR Supply_Req.Request_GE[2] OR Supply_Req.Request_GE[3] OR Supply_Req.Request_GE[4];*)
	Supply_Req.Request_Main :=  Supply_Req.Request_LP OR Supply_Req.Request_GE[1] OR Supply_Req.Request_GE[2] OR Supply_Req.Request_GE[3] OR Supply_Req.Request_GE[4] OR 	Supply_Req.Request_Manual_1 OR Supply_Req.Request_Manual_2 ;

	 stDosingManCond.Bits.Supply_Pump_Running:= SupplyUnitRunning;

	IF (Supply_Req.Request_Main=1 OR
		SupplyStarter.iNo1SupplyPumpRunning=1 OR
		SupplyStarter.iNo2SupplyPumpRunning=1
		)THEN
			IF(SupplyUnitRunning=0)THEN
				SupplyUnitRunning:=1;
			END_IF
	END_IF;

	IF (Supply_Req.Request_Main=0 AND
		(SupplyStarter.iNo1SupplyPumpRunning=1 OR
		SupplyStarter.iNo2SupplyPumpRunning=1)
		)THEN
			IF(SupplyPumpStop=0)THEN
				SupplyPumpStop:=1;
			END_IF
	END_IF;

(* pump change over COUNT RESET check  /////////////////////////////////////////////////////////////////////////*)
	IF (
			( SupplyStarter.iNo1SupplyPumpRemote=1 AND  SupplyStarter.iNo1SupplyPumpAbnormal=0)(*20190709*)
		AND	( SupplyStarter.iNo2SupplyPumpRemote=1 AND  SupplyStarter.iNo2SupplyPumpAbnormal=0)
		AND	( al_CMN_SystemAlarm.Bits.No1SupplyPumpFail=0 AND  al_CMN_SystemAlarm.Bits.No2SupplyPumpFail=0)
		AND ( CMN.Supply_Urea_Outlet_PT.PV > CMN.Supply_Urea_Outlet_PT.VLL)
(*		AND( ( SupplyStarter.iNo1SupplyPumpRunning=1)OR ( SupplyStarter.iNo2SupplyPumpRunning=1))*)
		)THEN
		 		cntSupplytrial_reset1:=cntSupplytrial_reset1+1;
					IF(cntSupplytrial_reset1>1*uSeqTick)THEN
						SupplyUnitChangeOverTrial:=0;
					END_IF

					IF(cntSupplytrial_reset1>11*uSeqTick)THEN
						SupplyUnitChangeOver_Pump1FromPT:=0;
						SupplyUnitChangeOver_Pump2FromPT:=0;
					END_IF

		ELSE
		cntSupplytrial_reset1:=0;
	END_IF

	IF (Supply_Req.Request_Main=0 AND
		SupplyStarter.iNo1SupplyPumpRunning=0 AND SupplyStarter.iNo2SupplyPumpRunning=0
		)THEN
			cntSupplytrial_reset2:=cntSupplytrial_reset2+1;
			IF(cntSupplytrial_reset2>10*uSeqTick)THEN
				SupplyUnitChangeOverTrial:=0;
				bScrStopFromSupplyUnit:=0;
				SupplyUnitChangeOver_Pump1FromPT:=0;
				SupplyUnitChangeOver_Pump2FromPT:=0;
			END_IF
	ELSE
		cntSupplytrial_reset2:=0;
	END_IF

END_PROGRAM