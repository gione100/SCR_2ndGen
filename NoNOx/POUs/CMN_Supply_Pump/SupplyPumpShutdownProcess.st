PROGRAM SupplyPumpShutdownProcess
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
	SupplyPumpShutdownCnt: UINT;
END_VAR
	SupplyPumpShutdownCnt:= SupplyPumpShutdownCnt+1;

	 IF ( stInterface.Bits.UreaTankInterlockOkay=0) THEN
		  bScrStopFromSupplyUnit :=1;
	 END_IF

	 IF ( stInterface.Bits.SupplyUnitInterfaceOkay=0) THEN
		  bScrStopFromSupplyUnit :=1;
	 END_IF

	IF ( CMN.No1_Urea_Tank_LS_LL.PV=0) THEN
			bScrStopFromSupplyUnit:=1;
			LP_Dosing_Shutdown_Debug_Code[3]:=TRUE;
	END_IF

	(*IF(uiShipNo=11 OR uiShipNo=12)THEN*)
	IF( uiShipNo=12)THEN
		IF ( CMN.UreaTankTempHIHI.PV=0 ) THEN
				bScrStopFromSupplyUnit:=1;
				LP_Dosing_Shutdown_Debug_Code[4]:=TRUE;
		END_IF
	
		(*IF ( CMN.UreaTankDripTrayLevelHIHI.PV=0 ) THEN
				bScrStopFromSupplyUnit:=1;
				LP_Dosing_Shutdown_Debug_Code[5]:=TRUE;
		END_IF*)
	END_IF

	 IF( CMN.Supply_Urea_Inlet_PT.LO )THEN (* //Supply ure inlet PT < -0.2 bar for 2 sec  *)
		bScrStopFromSupplyUnit :=1;
		LP_Dosing_Shutdown_Debug_Code[19]:=TRUE;
	 END_IF

(*	IF( CMN.Supply_Pump_Auto.PV=0)THEN (* manual mode*)
			IF(	SupplyStarter.iNo1SupplyPumpRunning=1)THEN
					IF(	al_CMN_SystemAlarm.Bits.No1SupplyPumpFail=1 (* no1 	supply pump fail *)
					) THEN
							(*bScrStopFromSupplyUnit :=1;*)
							Supply_Req.Request_Manual_1:=0;
					END_IF

					IF( SupplyStarter.iNo1SupplyPumpAbnormal=1 (* supply pump1 abnormal alarm on *)
					 )THEN
						(*bScrStopFromSupplyUnit :=1;*)
							Supply_Req.Request_Manual_1:=0;
					END_IF

					IF( SupplyStarter.iNo1SupplyPumpRemote=0 (* supply pump1 remote alarm on *)
					 )THEN
(*						bScrStopFromSupplyUnit :=1;*)
							Supply_Req.Request_Manual_1:=0;
					END_IF
					IF (CMN.Supply_Urea_Outlet_PT.LL=1)THEN
(*						bScrStopFromSupplyUnit :=1;*)
							Supply_Req.Request_Manual_1:=0;
					END_IF

			END_IF

			IF(	SupplyStarter.iNo2SupplyPumpRunning=1)THEN
					IF(	al_CMN_SystemAlarm.Bits.No2SupplyPumpFail=1 (* no1 	supply pump fail *)
					) THEN
	(*						bScrStopFromSupplyUnit :=1;*)
							Supply_Req.Request_Manual_2:=0;
					END_IF

					IF( SupplyStarter.iNo2SupplyPumpAbnormal=1 (* supply pump1 abnormal alarm on *)
					 )THEN
	(*						bScrStopFromSupplyUnit :=1;*)
							Supply_Req.Request_Manual_2:=0;
					END_IF

					IF( SupplyStarter.iNo2SupplyPumpRemote=0 (* supply pump1 remote alarm on *)
					 )THEN
	(*						bScrStopFromSupplyUnit :=1;*)
							Supply_Req.Request_Manual_2:=0;
					END_IF
					IF (CMN.Supply_Urea_Outlet_PT.LL=1)THEN
	(*						bScrStopFromSupplyUnit :=1;*)
							Supply_Req.Request_Manual_2:=0;
					END_IF
			END_IF

			IF(	al_CMN_SystemAlarm.Bits.No1SupplyPumpFail=1 (* no1 	supply pump fail *)
			) THEN
					(*bScrStopFromSupplyUnit :=1;*)
					Supply_Req.Request_Manual_1:=0;
			END_IF
			IF(	al_CMN_SystemAlarm.Bits.No2SupplyPumpFail=1 (* no2 	supply pump fail *)
			) THEN
					(*bScrStopFromSupplyUnit :=1;*)
					Supply_Req.Request_Manual_2:=0;
			END_IF
		END_IF
*)
(* pump shutdown logic condition  /////////////////////////////////////////////////////////////////////////*)
(*pump fail 1 and 2 *)
	IF (
		(al_CMN_SystemAlarm.Bits.No1SupplyPumpFail=TRUE AND SupplyStarter.iNo2SupplyPumpAbnormal=TRUE) OR
		(al_CMN_SystemAlarm.Bits.No1SupplyPumpFail=TRUE AND SupplyStarter.iNo2SupplyPumpRemote=FALSE) OR
		(al_CMN_SystemAlarm.Bits.No1SupplyPumpFail=TRUE AND al_CMN_SystemAlarm.Bits.No2SupplyPumpFail=TRUE) OR

		(SupplyStarter.iNo1SupplyPumpAbnormal=TRUE 		AND SupplyStarter.iNo2SupplyPumpAbnormal=TRUE) OR
		(SupplyStarter.iNo1SupplyPumpAbnormal=TRUE 		AND SupplyStarter.iNo2SupplyPumpRemote=FALSE) OR
		(SupplyStarter.iNo1SupplyPumpAbnormal=TRUE 		AND al_CMN_SystemAlarm.Bits.No2SupplyPumpFail=TRUE) OR

		(SupplyStarter.iNo1SupplyPumpRemote=FALSE		AND SupplyStarter.iNo2SupplyPumpAbnormal=TRUE) OR
		(SupplyStarter.iNo1SupplyPumpRemote=FALSE		AND SupplyStarter.iNo2SupplyPumpRemote=FALSE) OR
		(SupplyStarter.iNo1SupplyPumpRemote=FALSE		AND al_CMN_SystemAlarm.Bits.No2SupplyPumpFail=TRUE)

		)THEN
		LP_Dosing_Shutdown_Debug_Code[10]:=TRUE;
		bScrStopFromSupplyUnit :=1;
	END_IF

	IF (
		(al_CMN_SystemAlarm.Bits.No1SupplyPumpFail=TRUE AND SupplyUnitChangeOver_Pump2FromPT=TRUE) OR

		(SupplyStarter.iNo1SupplyPumpAbnormal=TRUE 		AND SupplyUnitChangeOver_Pump2FromPT=TRUE) OR

		(SupplyStarter.iNo1SupplyPumpRemote=FALSE		AND SupplyUnitChangeOver_Pump2FromPT=TRUE) OR

		(SupplyUnitChangeOver_Pump1FromPT=TRUE			AND SupplyStarter.iNo2SupplyPumpAbnormal=TRUE)OR
		(SupplyUnitChangeOver_Pump1FromPT=TRUE			AND SupplyStarter.iNo2SupplyPumpRemote=FALSE)OR
		(SupplyUnitChangeOver_Pump1FromPT=TRUE			AND al_CMN_SystemAlarm.Bits.No2SupplyPumpFail=TRUE)OR
		(SupplyUnitChangeOver_Pump1FromPT=TRUE			AND SupplyUnitChangeOver_Pump2FromPT=TRUE)
		)THEN
		LP_Dosing_Shutdown_Debug_Code[21]:=TRUE;
		bScrStopFromSupplyUnit :=1;
	END_IF

(*pump changeover count over*)
	IF ( SupplyUnitChangeOverTrial >=SupplyUnitChangeOverTrial_number)THEN
		bScrStopFromSupplyUnit:=1;
	END_IF

(*pump shutdown flag on*)
	IF(bScrStopFromSupplyUnit=1 )THEN
			uiRunningSupplyPumpNo:=0;
			Supply_Req.Request_LP:=0;
			Supply_Req.Request_HP:=0;
			Supply_Req.Request_GE[1]:=0;
			Supply_Req.Request_GE[2]:=0;
			Supply_Req.Request_GE[3]:=0;
			Supply_Req.Request_GE[4]:=0;
			Supply_Req.Request_GE[5]:=0;
			Supply_Req.Request_GE[6]:=0;
			Supply_Req.Request_Manual_1:=0;
			Supply_Req.Request_Manual_2:=0;
			SupplyUnitChangeOver_Pump1FromPT:=0;
			SupplyUnitChangeOver_Pump2FromPT:=0;
			SupplyUnitChangeOver:=0;

			IF ( SupplyStarter.iNo1SupplyPumpRunning=1 ) THEN
				iNo1PumpStop:=1;
			END_IF

			IF ( SupplyStarter.iNo2SupplyPumpRunning=1 ) THEN
				iNo2PumpStop:=1;
			END_IF
	END_IF
END_PROGRAM