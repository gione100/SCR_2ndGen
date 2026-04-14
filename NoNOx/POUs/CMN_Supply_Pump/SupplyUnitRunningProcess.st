PROGRAM SupplyUnitRunningProcess
VAR
	SupplyUreaPTLow_TON: TON;
	SupplyUreaOutletLL_TON: TON;
	Dosing_Air_Inlet_PT_TON: TON;
	Dosing_Air_Outlet_PT_TON: TON;
	Chamber_PDT_HH_TON: TON;
	Chamber_Inlet_TEMP_HH_TON: TON;
	Chamber_Inlet_TEMP_LL_TON: TON;
	Chamber_Outlet_TEMP_HH_TON: TON;
	UDC_Inlet_Mean_TEMP_HH_TON: TON;
	UDC_Inlet_TEMP_1_HH_TON: TON;
	UDC_Inlet_TEMP_2_HH_TON: TON;
	UDC_Inlet_TEMP_3_HH_TON: TON;

	PT0S:TIME:=T#0S;
	PT2S:TIME:=T#2S;
	PT3S:TIME:=T#3S;
	PT6S:TIME:=T#6S;
	PT10S:TIME:=T#10S;
	PT60S:TIME:=T#60S;
	PT120S:TIME:=T#120S;
	cntChangeOver:UINT:=0;
	iSequenceCnt:UINT:=0;(* running cnt *)
	cntDosingAirInletPt:UINT:=0;
	cntDosingAirOutletPt:UINT:=0;
	cntChamberinletTempLL:UINT:=0;
	cntChamberinletTempLow:UINT:=0;
	cntChamberinletTempHigh:UINT:=0;
	cntChamberinletTempHH:UINT:=0;
	cntChamberOutletTempLL:UINT:=0;
	cntChamberOutletTempHH:UINT:=0;
	cntUDCInletTempHH:UINT:=0;
	cntDosingFMLL:UINT:=0;
	cntDosingFMHH:UINT:=0;
	cntChamberPDT:UINT:=0;
	cntAmmoniaSlip:UINT:=0;
	cntDosingFMError:UINT:=0;
	cntEmcystop:UINT:=0;
	cntSupplytrial_reset1:UINT;

	Temp_For_Udc_Inlet_1_HH_TON: TON;
	Temp_For_Udc_Inlet_2_HH_TON: TON;
	Temp_For_Udc_Inlet_3_HH_TON: TON;
	cntReset_Alarm_Delay: BOOL;
	pass_alarm: BOOL;

	changecount1: UINT;
	changecount2: UINT;
	changeover_debugpoint: INT;
	countpumpfail1: UINT;
	countpumpfail2: UINT;
	countpumprunmonitoring1: UINT;
	countpumprunmonitoring2: UINT;
	debugpoint : ARRAY[1..20] OF BOOL:=FALSE;
	number: INT;
	i: INT;
	count12: UINT;
	count13: UINT;
END_VAR
	iSequenceCnt :=iSequenceCnt+1;
	changeover_debugpoint:=0;

	IF(bScrStopFromSupplyUnit)THEN
		FOR i:=1 TO 20 DO
			debugpoint[i]:=FALSE;
		END_FOR
	END_IF
	IF (Supply_Req.Request_Main=1 AND
			SupplyUnitChangeOverTrial < SupplyUnitChangeOverTrial_number)THEN
			IF(uiRunningSupplyPumpNo=1)THEN
					countpumprunmonitoring2:=0;
					IF(	SupplyStarter.iNo1SupplyPumpRunning=0)THEN
						countpumprunmonitoring1:=countpumprunmonitoring1+1;
						IF(countpumprunmonitoring1>10* uSeqTick)THEN
							al_CMN_SystemAlarm.Bits.No1SupplyPumpFail:=1;
							debugpoint[1]:=TRUE;
							(*IF (SupplyUnitChangeOver=0)THEN
								SupplyUnitChangeOver:=1;
							END_IF*)
						END_IF
					ELSE
						countpumprunmonitoring1:=0;
					END_IF
			END_IF

			IF(uiRunningSupplyPumpNo=2)THEN
					countpumprunmonitoring1:=0;
					IF(	SupplyStarter.iNo2SupplyPumpRunning=0)THEN
						countpumprunmonitoring2:=countpumprunmonitoring2+1;
						IF(countpumprunmonitoring2>10* uSeqTick)THEN
							al_CMN_SystemAlarm.Bits.No2SupplyPumpFail:=1;
							debugpoint[2]:=TRUE;
							(*IF (SupplyUnitChangeOver=0)THEN
								SupplyUnitChangeOver:=1;
							END_IF*)
						END_IF
					ELSE
						countpumprunmonitoring2:=0;
					END_IF
			END_IF
	ELSE
		countpumprunmonitoring1:=0;
		countpumprunmonitoring2:=0;
	END_IF;



(* pump change over check with condition/////////////////////////////////////////////////////////////////////////*)
IF ( bScrStopFromSupplyUnit=0) THEN
		(*IF( CMN.Supply_Pump_Auto.PV=1)THEN (* auto mode*)*)
(*changeover *)
					IF( SupplyStarter.iNo1SupplyPumpRunning=0 AND SupplyStarter.iNo2SupplyPumpRunning=0)THEN
							IF(
								al_CMN_SystemAlarm.Bits.No1SupplyPumpFail=1 AND
								Supply_Req.Request_Main=1 AND
								SupplyUnitChangeOverTrial<SupplyUnitChangeOverTrial_number
								) THEN
									IF (SupplyUnitChangeOver=0)THEN
										(*SupplyUnitChangeOverState:=6;*)
										SupplyUnitChangeOver:=1;
										debugpoint[3]:=TRUE;
										(*IF(iNo2PumpStart=0)THEN
											No2_Supply.Pump_Start_Cmd.AV :=1;
											iNo2PumpStart:=1;
										END_IF*)
										changeover_debugpoint :=11; (*changeover : no1 -> no2	supply pump fail *)
									END_IF
							ELSIF(
								al_CMN_SystemAlarm.Bits.No2SupplyPumpFail=1 AND
								Supply_Req.Request_Main=1 AND
								SupplyUnitChangeOverTrial<SupplyUnitChangeOverTrial_number
								) THEN
									IF (SupplyUnitChangeOver=0)THEN
										SupplyUnitChangeOver:=1;
										debugpoint[4]:=TRUE;
										(*IF(iNo1PumpStart=0)THEN
											No1_Supply.Pump_Start_Cmd.AV :=1;
											iNo1PumpStart:=1;
										END_IF*)
										changeover_debugpoint :=12; (*changeover : no2 -> no1	supply pump fail *)
									END_IF
							END_IF
					ELSE
						IF(  No1_Supply.Pump_Running.PV=1)THEN
							IF(al_CMN_SystemAlarm.Bits.No1SupplyPumpFail=1 )THEN
								SupplyUnitChangeOver:=0;
								iNo1PumpStop :=TRUE;

							END_IF
						ELSIF(  No2_Supply.Pump_Running.PV=1)THEN
							IF(al_CMN_SystemAlarm.Bits.No2SupplyPumpFail=1 )THEN
								SupplyUnitChangeOver:=0;
								iNo2PumpStop :=TRUE;
							END_IF
						END_IF
					END_IF

					IF(	uiRunningSupplyPumpNo =1)THEN
							IF(
								SupplyStarter.iNo1SupplyPumpAbnormal=1 AND
								 Supply_Req.Request_Main=1 AND
								 SupplyUnitChangeOverTrial<SupplyUnitChangeOverTrial_number)
							 THEN
									IF (SupplyStarter.iNo2SupplyPumpRunning=0)THEN
										SupplyUnitChangeOver:=1;
										changeover_debugpoint :=5; (*changeover : no1 -> no2	supply pump abnormal alarm on *)
										debugpoint[6]:=TRUE;
									END_IF
							END_IF
					ELSIF(	uiRunningSupplyPumpNo =2)THEN
							IF(
								SupplyStarter.iNo2SupplyPumpAbnormal=1 AND
								 Supply_Req.Request_Main=1 AND
								 SupplyUnitChangeOverTrial<SupplyUnitChangeOverTrial_number)
							 THEN
									IF (SupplyStarter.iNo1SupplyPumpRunning=0)THEN
										SupplyUnitChangeOver:=1;
										debugpoint[8]:=TRUE;
										changeover_debugpoint :=6; (*changeover : no2 -> no1	supply pump abnormal alarm on*)
									END_IF
							END_IF
					END_IF

					IF( SupplyStarter.iNo1SupplyPumpRunning=1 )THEN
							IF(
								SupplyStarter.iNo1SupplyPumpRemote=0 AND
								 SupplyUnitChangeOverTrial<SupplyUnitChangeOverTrial_number)
							 THEN
									IF (SupplyUnitChangeOver=0)THEN
										SupplyUnitChangeOver:=1;
										debugpoint[5]:=TRUE;
										(*al_CMN_SystemAlarm.Bits.No1SupplyPumpRemoteOffChange:=1;*)
										changeover_debugpoint :=3; (*changeover : no1 -> no2	supply pump remote off *)
									END_IF
							END_IF

					ELSIF( SupplyStarter.iNo2SupplyPumpRunning=1)THEN
							IF(
								SupplyStarter.iNo2SupplyPumpRemote=0 AND
								 SupplyUnitChangeOverTrial<SupplyUnitChangeOverTrial_number)
							 THEN
									IF (SupplyUnitChangeOver=0)THEN
										SupplyUnitChangeOver:=1;
										debugpoint[7]:=TRUE;
										(*al_CMN_SystemAlarm.Bits.No2SupplyPumpRemoteOffChange:=1;*)
										changeover_debugpoint :=4; (*changeover : no2 -> no1	supply pump remote off*)
									END_IF
							END_IF
					END_IF

					IF( SupplyStarter.iNo1SupplyPumpRunning=1 )THEN
 							IF(CMN.Supply_Urea_Outlet_PT.LL)THEN
								IF (SupplyUnitChangeOver=0 AND SupplyUnitChangeOver_Pump1FromPT=0)THEN
										SupplyUnitChangeOver:=1;
										SupplyUnitChangeOver_Pump1FromPT :=1;
										debugpoint[9]:=TRUE;
								END_IF
							END_IF;
					END_IF
					IF( SupplyStarter.iNo2SupplyPumpRunning=1) THEN
							IF(CMN.Supply_Urea_Outlet_PT.LL=1 )THEN

								IF (SupplyUnitChangeOver=0 AND SupplyUnitChangeOver_Pump2FromPT=0)THEN
										SupplyUnitChangeOver:=1;
										SupplyUnitChangeOver_Pump2FromPT :=1;
										debugpoint[14]:=TRUE;
								END_IF

							END_IF;
					END_IF
		(*ELSIF( CMN.Supply_Pump_Auto.PV=0)THEN (* manual mode*)

				IF(	SupplyStarter.iNo1SupplyPumpRunning=1 AND
					Supply_Req.Request_Manual_1=0
					) THEN
					countpumpfail1:=countpumpfail1+1;
					IF(countpumpfail1>10)THEN
						iNo1PumpStop:=1;
						debugpoint[10]:=TRUE;
					END_IF
				ELSE
					countpumpfail1:=0;
				END_IF

				IF( SupplyStarter.iNo2SupplyPumpRunning=1 AND
					Supply_Req.Request_Manual_2=0
					) THEN
					countpumpfail2:=countpumpfail2+1;
					IF(countpumpfail2>10)THEN
						iNo2PumpStop:=1;
						debugpoint[11]:=TRUE;
					END_IF
				ELSE
					countpumpfail2:=0;
				END_IF

		END_IF*)
END_IF;


(* pump change over check with running time /////////////////////////////////////////////////////////////////////////*)
IF ( SupplyStarter.iNo1SupplyPumpRunning=1)THEN
	   IF ( SupplyStarter.iNo1SupplyPumpRemote=1) THEN
			 datPump1Now:= datDateNow;
			 datPump1RunningTime := datPump1Now- datPump1Start;

		(*	// safety code for check manual operation of supply pump   *)
			count12:=count12+1;
			IF(count12>10)THEN
				count12:=11;
				IF ( manMode1.Bits.Suppply_Automode) AND ( datPump1RunningTime > timPumpMaxRunTime) THEN
					IF(SupplyStarter.iNo2SupplyPumpRemote=1 AND SupplyStarter.iNo2SupplyPumpAbnormal=0 AND al_CMN_SystemAlarm.Bits.No2SupplyPumpFail=0)THEN
						IF ( SupplyUnitChangeOver=0) THEN
							 SupplyUnitChangeOver:=1;
						debugpoint[12]:=TRUE;
							changeover_debugpoint :=8; (*changeover no1 -> no2 supply pump run time*)
						END_IF
					END_IF
				END_IF

			END_IF
		END_IF
ELSE
	count12:=0;
END_IF


IF ( SupplyStarter.iNo2SupplyPumpRunning=1)THEN
		IF ( SupplyStarter.iNo2SupplyPumpRemote=1) THEN
		 datPump2Now:= datDateNow;
		 datPump2RunningTime := datPump2Now- datPump2Start;

			count13:=count13+1;
			IF(count13>10)THEN
				count13:=11;
			 	IF ( manMode1.Bits.Suppply_Automode) AND ( datPump2RunningTime > timPumpMaxRunTime) THEN
						IF(SupplyStarter.iNo1SupplyPumpRemote=1 AND SupplyStarter.iNo1SupplyPumpAbnormal=0 AND al_CMN_SystemAlarm.Bits.No1SupplyPumpFail=0)THEN
							IF ( SupplyUnitChangeOver=0) THEN
								 SupplyUnitChangeOver:=1;
						debugpoint[13]:=TRUE;
								changeover_debugpoint :=9; (*changeover no2 -> no1 supply pump run time*)
							END_IF
						END_IF
				END_IF
			END_IF
		END_IF
ELSE
	count13:=0;
END_IF

END_PROGRAM