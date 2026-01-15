 PROGRAM HMIDownload_GE_NO1
(* $Id: HMIDownload.st 2018-01-09 06:56:52Z hhi\yb.Kim $
Description: HMI setting download and update 
*)
VAR
	UpdateSetup:BOOL:=FALSE;
	sdtDosing:SDT2;
	sdtDosingNow:SDT2;
	Time_TO_SDT:Time_TO_SDT_S;
	ControlCnt: INT;
	SystemCnt: INT;
	uiMassFlowLawLP: BOOL;
	iBuzzerbuttondelay:INT;
	Time_delay:INT:=0;

	DosingSetPoint: REAL;
	rOutputSet_ReducingSP: REAL;
	i: INT;
	LILowsulfurTempSP: StepInterpolation;
	rOutputSet_ChamberLowLowAlarmSP: REAL;
	rOutputSet_ChamberLowAlarmSP: REAL;
	LowsufurTemp_SP: REAL;
	LowsulfurTemp_cmd:REAL;
	EngineNumber: UINT:=1;
	countsupplypump1: UINT;
END_VAR




			LowsulfurTemp_cmd:= No1.Low_Sulfur_Fuel_Supplied_value ;

			IF(  LowsulfurTemp_cmd >=0.0 AND LowsulfurTemp_cmd<= 0.101)THEN
				LowsufurTemp_SP:=290;
				No1.Chamber_Inlet_Temp.VLO:= 290;
				No1.Chamber_Inlet_Temp.VLL:= 290-5;
				No1.Chamber_Outlet_Temp.VLO:= 290;
				No1.Chamber_Outlet_Temp.VLL:= 290-5;

			ELSIF( LowsulfurTemp_cmd> 0.101 AND LowsulfurTemp_cmd<=0.5)THEN (*error???*)
				LowsufurTemp_SP:=314;
				No1.Chamber_Inlet_Temp.VLO:= LowsufurTemp_SP;
				No1.Chamber_Inlet_Temp.VLL:= LowsufurTemp_SP-5;
				No1.Chamber_Outlet_Temp.VLO:= LowsufurTemp_SP;
				No1.Chamber_Outlet_Temp.VLL:= LowsufurTemp_SP-5;

			ELSIF( LowsulfurTemp_cmd>0.5 AND LowsulfurTemp_cmd<=1.0)THEN
				LowsufurTemp_SP:=323;
				No1.Chamber_Inlet_Temp.VLO:= LowsufurTemp_SP;
				No1.Chamber_Inlet_Temp.VLL:= LowsufurTemp_SP-5;
				No1.Chamber_Outlet_Temp.VLO:= LowsufurTemp_SP;
				No1.Chamber_Outlet_Temp.VLL:= LowsufurTemp_SP-5;

			ELSIF(LowsulfurTemp_cmd>1.0 AND LowsulfurTemp_cmd<=1.5)THEN
				LowsufurTemp_SP:=332;
				No1.Chamber_Inlet_Temp.VLO:= LowsufurTemp_SP;
				No1.Chamber_Inlet_Temp.VLL:= LowsufurTemp_SP-5;
				No1.Chamber_Outlet_Temp.VLO:= LowsufurTemp_SP;
				No1.Chamber_Outlet_Temp.VLL:= LowsufurTemp_SP-5;
			ELSIF( LowsulfurTemp_cmd>1.5 AND LowsulfurTemp_cmd<=2.0)THEN
				LowsufurTemp_SP:=335;
				No1.Chamber_Inlet_Temp.VLO:= LowsufurTemp_SP;
				No1.Chamber_Inlet_Temp.VLL:= LowsufurTemp_SP-5;
				No1.Chamber_Outlet_Temp.VLO:= LowsufurTemp_SP;
				No1.Chamber_Outlet_Temp.VLL:= LowsufurTemp_SP-5;
			ELSIF( LowsulfurTemp_cmd>2.0 AND LowsulfurTemp_cmd<=2.5)THEN
				LowsufurTemp_SP:=338;
				No1.Chamber_Inlet_Temp.VLO:= LowsufurTemp_SP;
				No1.Chamber_Inlet_Temp.VLL:= LowsufurTemp_SP-5;
				No1.Chamber_Outlet_Temp.VLO:= LowsufurTemp_SP;
				No1.Chamber_Outlet_Temp.VLL:= LowsufurTemp_SP-5;
			ELSIF(LowsulfurTemp_cmd>2.5 AND LowsulfurTemp_cmd<=3.0)THEN
				LowsufurTemp_SP:=340;
				No1.Chamber_Inlet_Temp.VLO:= LowsufurTemp_SP;
				No1.Chamber_Inlet_Temp.VLL:= LowsufurTemp_SP-5;
				No1.Chamber_Outlet_Temp.VLO:= LowsufurTemp_SP;
				No1.Chamber_Outlet_Temp.VLL:= LowsufurTemp_SP-5;
			ELSIF(LowsulfurTemp_cmd >3.0 )THEN
				LowsufurTemp_SP:=345;
				No1.Chamber_Inlet_Temp.VLO:= LowsufurTemp_SP;
				No1.Chamber_Inlet_Temp.VLL:= LowsufurTemp_SP-5;
				No1.Chamber_Outlet_Temp.VLO:= LowsufurTemp_SP;
				No1.Chamber_Outlet_Temp.VLL:= LowsufurTemp_SP-5;
			END_IF

	Time_TO_SDT(TI:= No1.timSCRRunningTotal, OUT=>sdtDosing);
	Time_TO_SDT(TI:= No1.timSCRRunningNow, OUT=>sdtDosingNow);
	

	No1.PROCESS_SCR.TotalDosingTimeHour:=sdtDosing.HOUR;   (*  Total Dosing time Hour*)
	No1.PROCESS_SCR.TotalDosingTimeMin:=sdtDosing.MINUTE;   (*  Total Dosing time Min*)
	No1.PROCESS_SCR.TotalDosingTimeSec:=sdtDosing.SECOND;	   (*  Total Dosing time sec*)

	
	No1.PROCESS_SCR.CurrentDosingTimeHour:=sdtDosingNow.HOUR;    (*  Current Dosing time Hour*)
	No1.PROCESS_SCR.CurrentDosingTimeMin:=sdtDosingNow.MINUTE;	  (*  Current Dosing time Min*)
	No1.PROCESS_SCR.CurrentDosingTimeSec:=sdtDosingNow.SECOND;	  (*  Current Dosing time Sec*)



IF (No1.GE_SET.UpdateFlag.bControlParam) THEN
		IF ControlCnt < 10 THEN
			ControlCnt := ControlCnt + 1;
		ELSE
			Ge_stSettingParamArr[1,1]:=No1.GE_SET.stControlParam[1].VAL;
			Ge_stSettingParamArr[1,2]:=No1.GE_SET.stControlParam[2].VAL;
			Ge_stSettingParamArr[1,3]:=No1.GE_SET.stControlParam[3].VAL;
			Ge_stSettingParamArr[1,4]:=No1.GE_SET.stControlParam[4].VAL;
			Ge_stSettingParamArr[1,5]:=No1.GE_SET.stControlParam[5].VAL;
			Ge_stSettingParamArr[1,6]:=No1.GE_SET.stControlParam[6].VAL;
			Ge_stSettingParamArr[1,7]:=No1.GE_SET.stControlParam[7].VAL;
			Ge_stSettingParamArr[1,8]:=No1.GE_SET.stControlParam[8].VAL;
			Ge_stSettingParamArr[1,9]:=No1.GE_SET.stControlParam[9].VAL;
			Ge_stSettingParamArr[1,10]:=No1.GE_SET.stControlParam[10].VAL;
			Ge_stSettingParamArr[1,11]:=No1.GE_SET.stControlParam[11].VAL;
			Ge_stSettingParamArr[1,12]:=No1.GE_SET.stControlParam[12].VAL;
			Ge_stSettingParamArr[1,13]:=No1.GE_SET.stControlParam[13].VAL;
			Ge_stSettingParamArr[1,14]:=No1.GE_SET.stControlParam[14].VAL;
			Ge_stSettingParamArr[1,15]:=No1.GE_SET.stControlParam[15].VAL;
			Ge_stSettingParamArr[1,16]:=No1.GE_SET.stControlParam[16].VAL;
			No1.GE_SET.UpdateFlag.bControlParam:=0;
			UpdateSetup:=1;
			ControlCnt := 0;
		END_IF
 END_IF;



IF (Ge_uiDosingLaw[1] <> No1.GE_SET.uiDosingLaw) THEN
	Ge_uiDosingLaw[1] :=No1.GE_SET.uiDosingLaw;
	IF (Ge_uiDosingLaw[1]>16) THEN
		Ge_uiDosingLaw[1] :=No1.GE_SET.uiDosingLaw:=16;
	END_IF;
	IF (uiDosingLaw<1) THEN
		Ge_uiDosingLaw[1] :=No1.GE_SET.uiDosingLaw:=1;
	END_IF;
	Set_Law_Flag();
END_IF;

(*Reducing agent setpoint l/h*)
IF (No1.GE_SET.UpdateFlag.bDosingFlowrate) THEN
		IF ControlCnt < 10 THEN
			ControlCnt := ControlCnt + 1;
		ELSE
			No1.stC4Dosing[1]:=Ge_stC4Dosing[1,1]:=(No1.GE_SET.stC4Dosing[1].VAL);
			No1.stC4Dosing[2]:=Ge_stC4Dosing[1,2]:=(No1.GE_SET.stC4Dosing[2].VAL);
			No1.stC4Dosing[3]:=Ge_stC4Dosing[1,3]:=(No1.GE_SET.stC4Dosing[3].VAL);
			No1.stC4Dosing[4]:=Ge_stC4Dosing[1,4]:=(No1.GE_SET.stC4Dosing[4].VAL);
			No1.stC4Dosing[5]:=Ge_stC4Dosing[1,5]:=(No1.GE_SET.stC4Dosing[5].VAL);
			No1.stC4Dosing[6]:=Ge_stC4Dosing[1,6]:=(No1.GE_SET.stC4Dosing[6].VAL);
			No1.stC4Dosing[7]:=Ge_stC4Dosing[1,7]:=(No1.GE_SET.stC4Dosing[7].VAL);
			No1.stC4Dosing[8]:=Ge_stC4Dosing[1,8]:=(No1.GE_SET.stC4Dosing[8].VAL);
			No1.stC4Dosing[9]:=Ge_stC4Dosing[1,9]:=(No1.GE_SET.stC4Dosing[9].VAL);
			No1.stC4Dosing[10]:=Ge_stC4Dosing[1,10]:=(No1.GE_SET.stC4Dosing[10].VAL);
			No1.stC4Dosing[11]:=Ge_stC4Dosing[1,11]:=(No1.GE_SET.stC4Dosing[11].VAL);
			No1.stC4Dosing[12]:=Ge_stC4Dosing[1,12]:=(No1.GE_SET.stC4Dosing[12].VAL);

			No1.stB4Dosing[1]:=Ge_stB4Dosing[1,1]:=(No1.GE_SET.stB4Dosing[1].VAL);
			No1.stB4Dosing[2]:=Ge_stB4Dosing[1,2]:=(No1.GE_SET.stB4Dosing[2].VAL);
			No1.stB4Dosing[3]:=Ge_stB4Dosing[1,3]:=(No1.GE_SET.stB4Dosing[3].VAL);
			No1.stB4Dosing[4]:=Ge_stB4Dosing[1,4]:=(No1.GE_SET.stB4Dosing[4].VAL);
			No1.stB4Dosing[5]:=Ge_stB4Dosing[1,5]:=(No1.GE_SET.stB4Dosing[5].VAL);
			No1.stB4Dosing[6]:=Ge_stB4Dosing[1,6]:=(No1.GE_SET.stB4Dosing[6].VAL);
			No1.stB4Dosing[7]:=Ge_stB4Dosing[1,7]:=(No1.GE_SET.stB4Dosing[7].VAL);
			No1.stB4Dosing[8]:=Ge_stB4Dosing[1,8]:=(No1.GE_SET.stB4Dosing[8].VAL);
			No1.stB4Dosing[9]:=Ge_stB4Dosing[1,9]:=(No1.GE_SET.stB4Dosing[9].VAL);
			No1.stB4Dosing[10]:=Ge_stB4Dosing[1,10]:=(No1.GE_SET.stB4Dosing[10].VAL);
			No1.stB4Dosing[11]:=Ge_stB4Dosing[1,11]:=(No1.GE_SET.stB4Dosing[11].VAL);
			No1.stB4Dosing[12]:=Ge_stB4Dosing[1,12]:=(No1.GE_SET.stB4Dosing[12].VAL);

			No1.stA4Dosing[1]:=Ge_stA4Dosing[1,1]:=(No1.GE_SET.stA4Dosing[1].VAL);
			No1.stA4Dosing[2]:=Ge_stA4Dosing[1,2]:=(No1.GE_SET.stA4Dosing[2].VAL);
			No1.stA4Dosing[3]:=Ge_stA4Dosing[1,3]:=(No1.GE_SET.stA4Dosing[3].VAL);
			No1.stA4Dosing[4]:=Ge_stA4Dosing[1,4]:=(No1.GE_SET.stA4Dosing[4].VAL);
			No1.stA4Dosing[5]:=Ge_stA4Dosing[1,5]:=(No1.GE_SET.stA4Dosing[5].VAL);
			No1.stA4Dosing[6]:=Ge_stA4Dosing[1,6]:=(No1.GE_SET.stA4Dosing[6].VAL);
			No1.stA4Dosing[7]:=Ge_stA4Dosing[1,7]:=(No1.GE_SET.stA4Dosing[7].VAL);
			No1.stA4Dosing[8]:=Ge_stA4Dosing[1,8]:=(No1.GE_SET.stA4Dosing[8].VAL);
			No1.stA4Dosing[9]:=Ge_stA4Dosing[1,9]:=(No1.GE_SET.stA4Dosing[9].VAL);
			No1.stA4Dosing[10]:=Ge_stA4Dosing[1,10]:=(No1.GE_SET.stA4Dosing[10].VAL);
			No1.stA4Dosing[11]:=Ge_stA4Dosing[1,11]:=(No1.GE_SET.stA4Dosing[11].VAL);
			No1.stA4Dosing[12]:=Ge_stA4Dosing[1,12]:=(No1.GE_SET.stA4Dosing[12].VAL);

			No1.GE_SET.UpdateFlag.bDosingFlowrate:=0;
			UpdateSetup:=1;
			ControlCnt := 0;
		END_IF
 END_IF;

IF (No1.GE_SET.UpdateFlag.bDosing_PID_Gain) THEN
		IF ControlCnt < 10 THEN
			ControlCnt := ControlCnt + 1;
		ELSE
(*dosing pid gain parameter *)
			Ge_Dosing_PID_GainArr[1,1]:=(No1.GE_SET.Dosing_PID_GainArr[1].VAL);
			Ge_Dosing_PID_GainArr[1,2]:=(No1.GE_SET.Dosing_PID_GainArr[2].VAL);
			Ge_Dosing_PID_GainArr[1,3]:=(No1.GE_SET.Dosing_PID_GainArr[3].VAL);
			Ge_Dosing_PID_GainArr[1,4]:=(No1.GE_SET.Dosing_PID_GainArr[4].VAL);
			Ge_Dosing_PID_GainArr[1,5]:=(No1.GE_SET.Dosing_PID_GainArr[5].VAL);
			Ge_Dosing_PID_GainArr[1,6]:=(No1.GE_SET.Dosing_PID_GainArr[6].VAL);
			Ge_Dosing_PID_GainArr[1,7]:=(No1.GE_SET.Dosing_PID_GainArr[7].VAL);
			Ge_Dosing_PID_GainArr[1,8]:=(No1.GE_SET.Dosing_PID_GainArr[8].VAL);
			Ge_Dosing_PID_GainArr[1,9]:=(No1.GE_SET.Dosing_PID_GainArr[9].VAL);
			Ge_Dosing_PID_GainArr[1,10]:=(No1.GE_SET.Dosing_PID_GainArr[10].VAL);
			Ge_Dosing_PID_GainArr[1,11]:=(No1.GE_SET.Dosing_PID_GainArr[11].VAL);
			Ge_Dosing_PID_GainArr[1,12]:=(No1.GE_SET.Dosing_PID_GainArr[12].VAL);
			Ge_Dosing_PID_GainArr[1,13]:=(No1.GE_SET.Dosing_PID_GainArr[13].VAL);
			Ge_Dosing_PID_GainArr[1,14]:=(No1.GE_SET.Dosing_PID_GainArr[14].VAL);
			Ge_Dosing_PID_GainArr[1,15]:=(No1.GE_SET.Dosing_PID_GainArr[15].VAL);
			Ge_Dosing_PID_GainArr[1,16]:=(No1.GE_SET.Dosing_PID_GainArr[16].VAL);
			No1.GE_SET.UpdateFlag.bDosing_PID_Gain:=0;
			UpdateSetup:=1;
			ControlCnt := 0;
		END_IF
 END_IF;
IF (No1.GE_SET.UpdateFlag.bDosingReadyParam) THEN
		IF ControlCnt < 10 THEN
			ControlCnt := ControlCnt + 1;
		ELSE
(*dosing pid gain parameter *)
			Ge_stControlParamArr[1,1]:= 	No1.GE_SET.stDosingReadyParamArr[1].VAL;  (*  Soot blower Sol. VV Number *)
			Ge_stControlParamArr[1,2]:= 	No1.GE_SET.stDosingReadyParamArr[2].VAL; (*  Soot blower normal cycle  *)
			Ge_stControlParamArr[1,3]:= 	No1.GE_SET.stDosingReadyParamArr[3].VAL; (*  Soot blower abnormal cycle *)
			Ge_stControlParamArr[1,4]:= 	No1.GE_SET.stDosingReadyParamArr[4].VAL;  (* Sol. On time  *)
			Ge_stControlParamArr[1,5]:= 	No1.GE_SET.stDosingReadyParamArr[5].Val;  (*  Sol. valve Off. time *)
			Ge_stControlParamArr[1,6]:= 	No1.GE_SET.stDosingReadyParamArr[6].Val; (* 300 Cooling air and urea line for test only  *)
			Ge_stControlParamArr[1,7]:= 	No1.GE_SET.stDosingReadyParamArr[7].Val;
			Ge_stControlParamArr[1,8]:= 	No1.GE_SET.stDosingReadyParamArr[8].Val; (* Flushing air line and purging line pulsing   *)
			Ge_stControlParamArr[1,9]:= 	No1.GE_SET.stDosingReadyParamArr[9].Val; (* Flushing purging line only *)
			Ge_stControlParamArr[1,10]:= 	No1.GE_SET.stDosingReadyParamArr[10].Val;
			Ge_stControlParamArr[1,11]:= 	No1.GE_SET.stDosingReadyParamArr[11].Val;
			Ge_stControlParamArr[1,12]:= 	No1.GE_SET.stDosingReadyParamArr[12].Val;
			Ge_stControlParamArr[1,13]:= 	No1.GE_SET.stDosingReadyParamArr[13].Val;
			Ge_stControlParamArr[1,14]:= 	No1.GE_SET.stDosingReadyParamArr[14].Val;
			Ge_stControlParamArr[1,15]:= 	No1.GE_SET.stDosingReadyParamArr[15].Val;
			Ge_stControlParamArr[1,16]:= 	No1.GE_SET.stDosingReadyParamArr[16].Val;

			No1.GE_SET.UpdateFlag.bDosingReadyParam:=0;
			UpdateSetup:=1;
			ControlCnt := 0;
		END_IF

 END_IF;


	IF (No1.PROCESS_SCR.bUreaConsumptionClear=1)THEN
		No1.PROCESS_SCR.UreaConsumptionTotal:= 0; (*  Urea Consumption total value*)
		No1.PROCESS_SCR.UreaConsumptionNow:= 0;   (*  Urea Consumption Now value*)
		No1.PROCESS_SCR.bUreaConsumptionClear:=0;
	END_IF

	No1.PROCESS_SCR.No1PumpRunningTime:=sdtPump1.HOUR*60 +(INT_TO_REAL(sdtPump1.MINUTE));   (*  No. 1 Supply Pump Running Hour*)
	No1.PROCESS_SCR.No2PumpRunningTime:=sdtPump2.HOUR*60 +(INT_TO_REAL(sdtPump2.MINUTE));   (*  No. 2 Supply Pump Running Hour*)

	IF(No1.PROCESS_SCR.bDosingTimeClear=1)THEN

		No1.timSCRRunningTotal:=T#0ms;
		No1.timSCRRunningNow:=T#0ms;
		No1.PROCESS_SCR.TotalDosingTimeHour:=0;   (*  Total Dosing time Hour*)
		No1.PROCESS_SCR.TotalDosingTimeMin:=0;   (*  Total Dosing time Min*)
		No1.PROCESS_SCR.TotalDosingTimeSec:=0;	   (*  Total Dosing time sec*)
		No1.PROCESS_SCR.CurrentDosingTimeHour:=0;    (*  Current Dosing time Hour*)
		No1.PROCESS_SCR.CurrentDosingTimeMin:=0;	  (*  Current Dosing time Min*)
		No1.PROCESS_SCR.CurrentDosingTimeSec:=0;	  (*  Current Dosing time Sec*)
		No1.PROCESS_SCR.bDosingTimeClear:=0;
	ELSE

		TIME_TO_SDT(TI:= No1.timSCRRunningTotal, OUT=>sdtDosing);
		TIME_TO_SDT(TI:= No1.timSCRRunningNow, OUT=>sdtDosingNow);

		No1.PROCESS_SCR.TotalDosingTimeHour:=sdtDosing.HOUR;   (*  Total Dosing time Hour*)
		No1.PROCESS_SCR.TotalDosingTimeMin:=sdtDosing.MINUTE;   (*  Total Dosing time Min*)
		No1.PROCESS_SCR.TotalDosingTimeSec:=sdtDosing.SECOND;	   (*  Total Dosing time sec*)
		No1.PROCESS_SCR.CurrentDosingTimeHour:=sdtDosingNow.HOUR;    (*  Current Dosing time Hour*)
		No1.PROCESS_SCR.CurrentDosingTimeMin:=sdtDosingNow.MINUTE;	  (*  Current Dosing time Min*)
		No1.PROCESS_SCR.CurrentDosingTimeSec:=sdtDosingNow.SECOND;	  (*  Current Dosing time Sec*)
	END_IF

	(*IF (No1.PROCESS_SCR.bSootBlowingAutomode=1) THEN
		IF(No1.PROCESS_SCR.bSootBlowingManStart=1)THEN
			No1.HMI_CMD.SootBlowingStart :=	TRUE;

		END_IF
		IF(No1.PROCESS_SCR.bSootBlowingManStop=1)THEN
			No1.HMI_CMD.SootBlowingStop :=	TRUE;
		END_IF
	ELSE
			No1.HMI_CMD.SootBlowingStart :=	FALSE;
			No1.HMI_CMD.SootBlowingStop :=	FALSE;
	END_IF*)
	(*sootblower manual control*)
	IF ( No1.PROCESS_SCR.bSootBlowingAutomode=1) THEN
			IF ((No1.PROCESS_SCR.bSootBlowingManStart=1) AND ( No1.bSootBlowing =FALSE) AND (No1.Blower_Air_Inlet_PT.PV >No1.Blower_Air_Inlet_PT.VLL)) THEN

					 No1.bSootBlowing :=TRUE;
					 No1.iSootBlowingState :=0;
					 No1.iSootBlowingCnt :=0;
				(*	 manmode_cmd_Run.Bits.SootblowingLocalStart :=LP.PROCESS_SCR.bSootBlowingManStart:=0;*)
			END_IF

			IF ( No1.PROCESS_SCR.bSootBlowingManStop=1) AND ( No1.bSootBlowing =TRUE ) THEN
				 No1.iSootBlowingVVno:=0;
				 No1.iSootBlowingState :=30;
				 No1.iSootBlowingCnt :=0;
				 (*manmode_cmd_Stop.Bits.SootblowingLocalStop:=LP.PROCESS_SCR.bSootBlowingManStop:=0;*)
			END_IF
	END_IF


	IF (No1.PROCESS_SCR.bDosingAutomode=1) THEN
		IF(No1.PROCESS_SCR.bDosingManStart=1)THEN
			No1.HMI_CMD.DosingStart :=	TRUE;
		END_IF
		IF(No1.PROCESS_SCR.bDosingManStop=1)THEN
			No1.HMI_CMD.DosingStop :=	TRUE;
		END_IF
	ELSE
			No1.HMI_CMD.DosingStart :=	FALSE;
			No1.HMI_CMD.DosingStop :=	FALSE;
	END_IF
	(*urea dosing manual control*)
	IF (No1.PROCESS_SCR.bDosingAutomode=1) THEN
		IF ( No1.HMI_CMD.DosingStart) THEN
			IF (No1.iFlushingEnable=0) THEN
							Supply_Req.Request_GE[EngineNumber] :=1; (* Supply pump start *)
							IF( SupplyStarter.iNo1SupplyPumpRunning=0 AND SupplyStarter.iNo2SupplyPumpRunning=0)THEN
									countsupplypump1:=countsupplypump1+1;
									IF( countsupplypump1< 30)THEN
										SupplyPumpStart:=1;
									END_IF;
							ELSE
								countsupplypump1:=0;
										IF (No1.CoolingRun=1) THEN
												IF (No1.CoolingActive) THEN
														IF (No1.bUreaInjection=0) THEN
																	IF (No1.GE_SET.stControlParam[2].VAL) THEN
																		IF (No1.Bypass_Sys_Active.PV) THEN
																			No1.bUreaInjection:=1;(* wait until bypass sys is active  safety code *)
																			No1.iCoolingState :=30;
																			No1.iCoolingCnt:=0;
																		END_IF;
																	ELSE
																			IF( SupplyStarter.iNo1SupplyPumpRunning=1 OR SupplyStarter.iNo2SupplyPumpRunning=1)THEN
																					No1.bUreaInjection:=1;
																					No1.iCoolingState :=30;
																					No1.iCoolingCnt:=0;
																			END_IF
																	END_IF;
														END_IF;
												ELSE
														IF (No1.bUreaInjection=0) THEN
															IF(No1.iCoolingState =0)THEN
																No1.iCoolingState :=1;
																No1.iCoolingCnt:=0;
															END_IF
														ELSE
																No1.bUreaInjection:=1;(* wait until bypass sys is active  safety code *)
																No1.iCoolingState :=30;
																No1.iCoolingCnt:=0;
														END_IF;
	
												END_IF;
										ELSE
											IF (No1.bUreaInjection=0) THEN
												No1.CoolingRun:=1;
											END_IF;
										END_IF;
							END_IF;

				END_IF;
		END_IF;
		
		IF (No1.HMI_CMD.DosingStop) THEN
			IF ( No1.bUreaInjection) THEN
				IF ( SupplyUnitRunning) AND (Supply_Req.Request_GE[EngineNumber]) THEN
						Supply_Req.Request_GE[EngineNumber]:=0;
				END_IF;

				IF ( No1.iUreaInjectionState<40) THEN
					 No1.iUreaInjectionState :=40;
					 No1.iUreaInjectionCnt:=0;
				END_IF;
			END_IF;

		END_IF;
	END_IF

(*NOX setpoint l/h*)
IF (No1.GE_SET.UpdateFlag.bNOxFBParam) THEN
		IF ControlCnt < 10 THEN
			ControlCnt := ControlCnt + 1;
		ELSE
			No1.stC4NOX[1]:=Ge_stC4NOX[1,1]:=(No1.GE_SET.stC4NOX[1].VAL);
			No1.stC4NOX[2]:=Ge_stC4NOX[1,2]:=(No1.GE_SET.stC4NOX[2].VAL);
			No1.stC4NOX[3]:=Ge_stC4NOX[1,3]:=(No1.GE_SET.stC4NOX[3].VAL);
			No1.stC4NOX[4]:=Ge_stC4NOX[1,4]:=(No1.GE_SET.stC4NOX[4].VAL);
			No1.stC4NOX[5]:=Ge_stC4NOX[1,5]:=(No1.GE_SET.stC4NOX[5].VAL);
			No1.stC4NOX[6]:=Ge_stC4NOX[1,6]:=(No1.GE_SET.stC4NOX[6].VAL);
			No1.stC4NOX[7]:=Ge_stC4NOX[1,7]:=(No1.GE_SET.stC4NOX[7].VAL);
			No1.stC4NOX[8]:=Ge_stC4NOX[1,8]:=(No1.GE_SET.stC4NOX[8].VAL);
			No1.stC4NOX[9]:=Ge_stC4NOX[1,9]:=(No1.GE_SET.stC4NOX[9].VAL);
			No1.stC4NOX[10]:=Ge_stC4NOX[1,10]:=(No1.GE_SET.stC4NOX[10].VAL);
			No1.stC4NOX[11]:=Ge_stC4NOX[1,11]:=(No1.GE_SET.stC4NOX[11].VAL);
			No1.stC4NOX[12]:=Ge_stC4NOX[1,12]:=(No1.GE_SET.stC4NOX[12].VAL);

			No1.stB4NOX[1]:=Ge_stB4NOX[1,1]:=(No1.GE_SET.stB4NOX[1].VAL);
			No1.stB4NOX[2]:=Ge_stB4NOX[1,2]:=(No1.GE_SET.stB4NOX[2].VAL);
			No1.stB4NOX[3]:=Ge_stB4NOX[1,3]:=(No1.GE_SET.stB4NOX[3].VAL);
			No1.stB4NOX[4]:=Ge_stB4NOX[1,4]:=(No1.GE_SET.stB4NOX[4].VAL);
			No1.stB4NOX[5]:=Ge_stB4NOX[1,5]:=(No1.GE_SET.stB4NOX[5].VAL);
			No1.stB4NOX[6]:=Ge_stB4NOX[1,6]:=(No1.GE_SET.stB4NOX[6].VAL);
			No1.stB4NOX[7]:=Ge_stB4NOX[1,7]:=(No1.GE_SET.stB4NOX[7].VAL);
			No1.stB4NOX[8]:=Ge_stB4NOX[1,8]:=(No1.GE_SET.stB4NOX[8].VAL);
			No1.stB4NOX[9]:=Ge_stB4NOX[1,9]:=(No1.GE_SET.stB4NOX[9].VAL);
			No1.stB4NOX[10]:=Ge_stB4NOX[1,10]:=(No1.GE_SET.stB4NOX[10].VAL);
			No1.stB4NOX[11]:=Ge_stB4NOX[1,11]:=(No1.GE_SET.stB4NOX[11].VAL);
			No1.stB4NOX[12]:=Ge_stB4NOX[1,12]:=(No1.GE_SET.stB4NOX[12].VAL);

			No1.stA4NOX[1]:=Ge_stA4NOX[1,1]:=(No1.GE_SET.stA4NOX[1].VAL);
			No1.stA4NOX[2]:=Ge_stA4NOX[1,2]:=(No1.GE_SET.stA4NOX[2].VAL);
			No1.stA4NOX[3]:=Ge_stA4NOX[1,3]:=(No1.GE_SET.stA4NOX[3].VAL);
			No1.stA4NOX[4]:=Ge_stA4NOX[1,4]:=(No1.GE_SET.stA4NOX[4].VAL);
			No1.stA4NOX[5]:=Ge_stA4NOX[1,5]:=(No1.GE_SET.stA4NOX[5].VAL);
			No1.stA4NOX[6]:=Ge_stA4NOX[1,6]:=(No1.GE_SET.stA4NOX[6].VAL);
			No1.stA4NOX[7]:=Ge_stA4NOX[1,7]:=(No1.GE_SET.stA4NOX[7].VAL);
			No1.stA4NOX[8]:=Ge_stA4NOX[1,8]:=(No1.GE_SET.stA4NOX[8].VAL);
			No1.stA4NOX[9]:=Ge_stA4NOX[1,9]:=(No1.GE_SET.stA4NOX[9].VAL);
			No1.stA4NOX[10]:=Ge_stA4NOX[1,10]:=(No1.GE_SET.stA4NOX[10].VAL);
			No1.stA4NOX[11]:=Ge_stA4NOX[1,11]:=(No1.GE_SET.stA4NOX[11].VAL);
			No1.stA4NOX[12]:=Ge_stA4NOX[1,12]:=(No1.GE_SET.stA4NOX[12].VAL);

			No1.GE_SET.UpdateFlag.bNOxFBParam:=0;
			UpdateSetup:=1;
			ControlCnt := 0;
		END_IF
 END_IF;

IF (No1.GE_SET.UpdateFlag.bNOx_PID_Gain) THEN
		IF ControlCnt < 10 THEN
			ControlCnt := ControlCnt + 1;
		ELSE
(*NOX pid gain parameter *)
			Ge_NOX_PID_GainArr[1,1]:=(No1.GE_SET.NOX_PID_GainArr[1].VAL);
			Ge_NOX_PID_GainArr[1,2]:=(No1.GE_SET.NOX_PID_GainArr[2].VAL);
			Ge_NOX_PID_GainArr[1,3]:=(No1.GE_SET.NOX_PID_GainArr[3].VAL);
			Ge_NOX_PID_GainArr[1,4]:=(No1.GE_SET.NOX_PID_GainArr[4].VAL);
			Ge_NOX_PID_GainArr[1,5]:=(No1.GE_SET.NOX_PID_GainArr[5].VAL);
			Ge_NOX_PID_GainArr[1,6]:=(No1.GE_SET.NOX_PID_GainArr[6].VAL);
			Ge_NOX_PID_GainArr[1,7]:=(No1.GE_SET.NOX_PID_GainArr[7].VAL);
			Ge_NOX_PID_GainArr[1,8]:=(No1.GE_SET.NOX_PID_GainArr[8].VAL);
			Ge_NOX_PID_GainArr[1,9]:=(No1.GE_SET.NOX_PID_GainArr[9].VAL);
			Ge_NOX_PID_GainArr[1,10]:=(No1.GE_SET.NOX_PID_GainArr[10].VAL);
			Ge_NOX_PID_GainArr[1,11]:=(No1.GE_SET.NOX_PID_GainArr[11].VAL);
			Ge_NOX_PID_GainArr[1,12]:=(No1.GE_SET.NOX_PID_GainArr[12].VAL);
			Ge_NOX_PID_GainArr[1,13]:=(No1.GE_SET.NOX_PID_GainArr[13].VAL);
			Ge_NOX_PID_GainArr[1,14]:=(No1.GE_SET.NOX_PID_GainArr[14].VAL);
			Ge_NOX_PID_GainArr[1,15]:=(No1.GE_SET.NOX_PID_GainArr[15].VAL);
			Ge_NOX_PID_GainArr[1,16]:=(No1.GE_SET.NOX_PID_GainArr[16].VAL);
			No1.GE_SET.UpdateFlag.bNOx_PID_Gain:=0;
			UpdateSetup:=1;
			ControlCnt := 0;
		END_IF
 END_IF;
END_PROGRAM