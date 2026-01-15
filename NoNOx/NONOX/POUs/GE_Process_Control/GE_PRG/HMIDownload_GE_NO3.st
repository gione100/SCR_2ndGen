 PROGRAM HMIDownload_GE_NO3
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
	EngineNumber: UINT:=3;
	countsupplypump1: UINT;
END_VAR




			LowsulfurTemp_cmd:= No1.Low_Sulfur_Fuel_Supplied_value ;

			IF(  LowsulfurTemp_cmd >=0.0 AND LowsulfurTemp_cmd<= 0.101)THEN
				LowsufurTemp_SP:=290;
				No3.Chamber_Inlet_Temp.VLO:= 290;
				No3.Chamber_Inlet_Temp.VLL:= 290-5;
				No3.Chamber_Outlet_Temp.VLO:= 290;
				No3.Chamber_Outlet_Temp.VLL:= 290-5;

			ELSIF( LowsulfurTemp_cmd> 0.101 AND LowsulfurTemp_cmd<=0.5)THEN (*error???*)
				LowsufurTemp_SP:=314;
				No3.Chamber_Inlet_Temp.VLO:= LowsufurTemp_SP;
				No3.Chamber_Inlet_Temp.VLL:= LowsufurTemp_SP-5;
				No3.Chamber_Outlet_Temp.VLO:= LowsufurTemp_SP;
				No3.Chamber_Outlet_Temp.VLL:= LowsufurTemp_SP-5;

			ELSIF( LowsulfurTemp_cmd>0.5 AND LowsulfurTemp_cmd<=1.0)THEN
				LowsufurTemp_SP:=323;
				No3.Chamber_Inlet_Temp.VLO:= LowsufurTemp_SP;
				No3.Chamber_Inlet_Temp.VLL:= LowsufurTemp_SP-5;
				No3.Chamber_Outlet_Temp.VLO:= LowsufurTemp_SP;
				No3.Chamber_Outlet_Temp.VLL:= LowsufurTemp_SP-5;

			ELSIF(LowsulfurTemp_cmd>1.0 AND LowsulfurTemp_cmd<=1.5)THEN
				LowsufurTemp_SP:=332;
				No3.Chamber_Inlet_Temp.VLO:= LowsufurTemp_SP;
				No3.Chamber_Inlet_Temp.VLL:= LowsufurTemp_SP-5;
				No3.Chamber_Outlet_Temp.VLO:= LowsufurTemp_SP;
				No3.Chamber_Outlet_Temp.VLL:= LowsufurTemp_SP-5;
			ELSIF( LowsulfurTemp_cmd>1.5 AND LowsulfurTemp_cmd<=2.0)THEN
				LowsufurTemp_SP:=335;
				No3.Chamber_Inlet_Temp.VLO:= LowsufurTemp_SP;
				No3.Chamber_Inlet_Temp.VLL:= LowsufurTemp_SP-5;
				No3.Chamber_Outlet_Temp.VLO:= LowsufurTemp_SP;
				No3.Chamber_Outlet_Temp.VLL:= LowsufurTemp_SP-5;
			ELSIF( LowsulfurTemp_cmd>2.0 AND LowsulfurTemp_cmd<=2.5)THEN
				LowsufurTemp_SP:=338;
				No3.Chamber_Inlet_Temp.VLO:= LowsufurTemp_SP;
				No3.Chamber_Inlet_Temp.VLL:= LowsufurTemp_SP-5;
				No3.Chamber_Outlet_Temp.VLO:= LowsufurTemp_SP;
				No3.Chamber_Outlet_Temp.VLL:= LowsufurTemp_SP-5;
			ELSIF(LowsulfurTemp_cmd>2.5 AND LowsulfurTemp_cmd<=3.0)THEN
				LowsufurTemp_SP:=340;
				No3.Chamber_Inlet_Temp.VLO:= LowsufurTemp_SP;
				No3.Chamber_Inlet_Temp.VLL:= LowsufurTemp_SP-5;
				No3.Chamber_Outlet_Temp.VLO:= LowsufurTemp_SP;
				No3.Chamber_Outlet_Temp.VLL:= LowsufurTemp_SP-5;
			ELSIF(LowsulfurTemp_cmd >3.0 )THEN
				LowsufurTemp_SP:=345;
				No3.Chamber_Inlet_Temp.VLO:= LowsufurTemp_SP;
				No3.Chamber_Inlet_Temp.VLL:= LowsufurTemp_SP-5;
				No3.Chamber_Outlet_Temp.VLO:= LowsufurTemp_SP;
				No3.Chamber_Outlet_Temp.VLL:= LowsufurTemp_SP-5;
			END_IF

	Time_TO_SDT(TI:= No3.timSCRRunningTotal, OUT=>sdtDosing);
	Time_TO_SDT(TI:= No3.timSCRRunningNow, OUT=>sdtDosingNow);
	

	No3.PROCESS_SCR.TotalDosingTimeHour:=sdtDosing.HOUR;   (*  Total Dosing time Hour*)
	No3.PROCESS_SCR.TotalDosingTimeMin:=sdtDosing.MINUTE;   (*  Total Dosing time Min*)
	No3.PROCESS_SCR.TotalDosingTimeSec:=sdtDosing.SECOND;	   (*  Total Dosing time sec*)

	
	No3.PROCESS_SCR.CurrentDosingTimeHour:=sdtDosingNow.HOUR;    (*  Current Dosing time Hour*)
	No3.PROCESS_SCR.CurrentDosingTimeMin:=sdtDosingNow.MINUTE;	  (*  Current Dosing time Min*)
	No3.PROCESS_SCR.CurrentDosingTimeSec:=sdtDosingNow.SECOND;	  (*  Current Dosing time Sec*)



IF (No3.GE_SET.UpdateFlag.bControlParam) THEN
		IF ControlCnt < 10 THEN
			ControlCnt := ControlCnt + 1;
		ELSE
			Ge_stSettingParamArr[3,1]:=No3.GE_SET.stControlParam[1].VAL;
			Ge_stSettingParamArr[3,2]:=No3.GE_SET.stControlParam[2].VAL;
			Ge_stSettingParamArr[3,3]:=No3.GE_SET.stControlParam[3].VAL;
			Ge_stSettingParamArr[3,4]:=No3.GE_SET.stControlParam[4].VAL;
			Ge_stSettingParamArr[3,5]:=No3.GE_SET.stControlParam[5].VAL;
			Ge_stSettingParamArr[3,6]:=No3.GE_SET.stControlParam[6].VAL;
			Ge_stSettingParamArr[3,7]:=No3.GE_SET.stControlParam[7].VAL;
			Ge_stSettingParamArr[3,8]:=No3.GE_SET.stControlParam[8].VAL;
			Ge_stSettingParamArr[3,9]:=No3.GE_SET.stControlParam[9].VAL;
			Ge_stSettingParamArr[3,10]:=No3.GE_SET.stControlParam[10].VAL;
			Ge_stSettingParamArr[3,11]:=No3.GE_SET.stControlParam[11].VAL;
			Ge_stSettingParamArr[3,12]:=No3.GE_SET.stControlParam[12].VAL;
			Ge_stSettingParamArr[3,13]:=No3.GE_SET.stControlParam[13].VAL;
			Ge_stSettingParamArr[3,14]:=No3.GE_SET.stControlParam[14].VAL;
			Ge_stSettingParamArr[3,15]:=No3.GE_SET.stControlParam[15].VAL;
			Ge_stSettingParamArr[3,16]:=No3.GE_SET.stControlParam[16].VAL;
			No3.GE_SET.UpdateFlag.bControlParam:=0;
			UpdateSetup:=1;
			ControlCnt := 0;
		END_IF
 END_IF;



IF (Ge_uiDosingLaw[3] <> No3.GE_SET.uiDosingLaw) THEN
	Ge_uiDosingLaw[3] :=No3.GE_SET.uiDosingLaw;
	IF (Ge_uiDosingLaw[3]>16) THEN
		Ge_uiDosingLaw[3] :=No3.GE_SET.uiDosingLaw:=16;
	END_IF;
	IF (uiDosingLaw<1) THEN
		Ge_uiDosingLaw[3] :=No3.GE_SET.uiDosingLaw:=1;
	END_IF;
	Set_Law_Flag();
END_IF;

(*Reducing agent setpoint l/h*)
IF (No3.GE_SET.UpdateFlag.bDosingFlowrate) THEN
		IF ControlCnt < 10 THEN
			ControlCnt := ControlCnt + 1;
		ELSE
			No3.stC4Dosing[1]:=Ge_stC4Dosing[3,1]:=(No3.GE_SET.stC4Dosing[1].VAL);
			No3.stC4Dosing[2]:=Ge_stC4Dosing[3,2]:=(No3.GE_SET.stC4Dosing[2].VAL);
			No3.stC4Dosing[3]:=Ge_stC4Dosing[3,3]:=(No3.GE_SET.stC4Dosing[3].VAL);
			No3.stC4Dosing[4]:=Ge_stC4Dosing[3,4]:=(No3.GE_SET.stC4Dosing[4].VAL);
			No3.stC4Dosing[5]:=Ge_stC4Dosing[3,5]:=(No3.GE_SET.stC4Dosing[5].VAL);
			No3.stC4Dosing[6]:=Ge_stC4Dosing[3,6]:=(No3.GE_SET.stC4Dosing[6].VAL);
			No3.stC4Dosing[7]:=Ge_stC4Dosing[3,7]:=(No3.GE_SET.stC4Dosing[7].VAL);
			No3.stC4Dosing[8]:=Ge_stC4Dosing[3,8]:=(No3.GE_SET.stC4Dosing[8].VAL);
			No3.stC4Dosing[9]:=Ge_stC4Dosing[3,9]:=(No3.GE_SET.stC4Dosing[9].VAL);
			No3.stC4Dosing[10]:=Ge_stC4Dosing[3,10]:=(No3.GE_SET.stC4Dosing[10].VAL);
			No3.stC4Dosing[11]:=Ge_stC4Dosing[3,11]:=(No3.GE_SET.stC4Dosing[11].VAL);
			No3.stC4Dosing[12]:=Ge_stC4Dosing[3,12]:=(No3.GE_SET.stC4Dosing[12].VAL);

			No3.stB4Dosing[1]:=Ge_stB4Dosing[3,1]:=(No3.GE_SET.stB4Dosing[1].VAL);
			No3.stB4Dosing[2]:=Ge_stB4Dosing[3,2]:=(No3.GE_SET.stB4Dosing[2].VAL);
			No3.stB4Dosing[3]:=Ge_stB4Dosing[3,3]:=(No3.GE_SET.stB4Dosing[3].VAL);
			No3.stB4Dosing[4]:=Ge_stB4Dosing[3,4]:=(No3.GE_SET.stB4Dosing[4].VAL);
			No3.stB4Dosing[5]:=Ge_stB4Dosing[3,5]:=(No3.GE_SET.stB4Dosing[5].VAL);
			No3.stB4Dosing[6]:=Ge_stB4Dosing[3,6]:=(No3.GE_SET.stB4Dosing[6].VAL);
			No3.stB4Dosing[7]:=Ge_stB4Dosing[3,7]:=(No3.GE_SET.stB4Dosing[7].VAL);
			No3.stB4Dosing[8]:=Ge_stB4Dosing[3,8]:=(No3.GE_SET.stB4Dosing[8].VAL);
			No3.stB4Dosing[9]:=Ge_stB4Dosing[3,9]:=(No3.GE_SET.stB4Dosing[9].VAL);
			No3.stB4Dosing[10]:=Ge_stB4Dosing[3,10]:=(No3.GE_SET.stB4Dosing[10].VAL);
			No3.stB4Dosing[11]:=Ge_stB4Dosing[3,11]:=(No3.GE_SET.stB4Dosing[11].VAL);
			No3.stB4Dosing[12]:=Ge_stB4Dosing[3,12]:=(No3.GE_SET.stB4Dosing[12].VAL);

			No3.stA4Dosing[1]:=Ge_stA4Dosing[3,1]:=(No3.GE_SET.stA4Dosing[1].VAL);
			No3.stA4Dosing[2]:=Ge_stA4Dosing[3,2]:=(No3.GE_SET.stA4Dosing[2].VAL);
			No3.stA4Dosing[3]:=Ge_stA4Dosing[3,3]:=(No3.GE_SET.stA4Dosing[3].VAL);
			No3.stA4Dosing[4]:=Ge_stA4Dosing[3,4]:=(No3.GE_SET.stA4Dosing[4].VAL);
			No3.stA4Dosing[5]:=Ge_stA4Dosing[3,5]:=(No3.GE_SET.stA4Dosing[5].VAL);
			No3.stA4Dosing[6]:=Ge_stA4Dosing[3,6]:=(No3.GE_SET.stA4Dosing[6].VAL);
			No3.stA4Dosing[7]:=Ge_stA4Dosing[3,7]:=(No3.GE_SET.stA4Dosing[7].VAL);
			No3.stA4Dosing[8]:=Ge_stA4Dosing[3,8]:=(No3.GE_SET.stA4Dosing[8].VAL);
			No3.stA4Dosing[9]:=Ge_stA4Dosing[3,9]:=(No3.GE_SET.stA4Dosing[9].VAL);
			No3.stA4Dosing[10]:=Ge_stA4Dosing[3,10]:=(No3.GE_SET.stA4Dosing[10].VAL);
			No3.stA4Dosing[11]:=Ge_stA4Dosing[3,11]:=(No3.GE_SET.stA4Dosing[11].VAL);
			No3.stA4Dosing[12]:=Ge_stA4Dosing[3,12]:=(No3.GE_SET.stA4Dosing[12].VAL);

			No3.GE_SET.UpdateFlag.bDosingFlowrate:=0;
			UpdateSetup:=1;
			ControlCnt := 0;
		END_IF
 END_IF;

IF (No3.GE_SET.UpdateFlag.bDosing_PID_Gain) THEN
		IF ControlCnt < 10 THEN
			ControlCnt := ControlCnt + 1;
		ELSE
(*dosing pid gain parameter *)
			Ge_Dosing_PID_GainArr[3,1]:=(No3.GE_SET.Dosing_PID_GainArr[1].VAL);
			Ge_Dosing_PID_GainArr[3,2]:=(No3.GE_SET.Dosing_PID_GainArr[2].VAL);
			Ge_Dosing_PID_GainArr[3,3]:=(No3.GE_SET.Dosing_PID_GainArr[3].VAL);
			Ge_Dosing_PID_GainArr[3,4]:=(No3.GE_SET.Dosing_PID_GainArr[4].VAL);
			Ge_Dosing_PID_GainArr[3,5]:=(No3.GE_SET.Dosing_PID_GainArr[5].VAL);
			Ge_Dosing_PID_GainArr[3,6]:=(No3.GE_SET.Dosing_PID_GainArr[6].VAL);
			Ge_Dosing_PID_GainArr[3,7]:=(No3.GE_SET.Dosing_PID_GainArr[7].VAL);
			Ge_Dosing_PID_GainArr[3,8]:=(No3.GE_SET.Dosing_PID_GainArr[8].VAL);
			Ge_Dosing_PID_GainArr[3,9]:=(No3.GE_SET.Dosing_PID_GainArr[9].VAL);
			Ge_Dosing_PID_GainArr[3,10]:=(No3.GE_SET.Dosing_PID_GainArr[10].VAL);
			Ge_Dosing_PID_GainArr[3,11]:=(No3.GE_SET.Dosing_PID_GainArr[11].VAL);
			Ge_Dosing_PID_GainArr[3,12]:=(No3.GE_SET.Dosing_PID_GainArr[12].VAL);
			Ge_Dosing_PID_GainArr[3,13]:=(No3.GE_SET.Dosing_PID_GainArr[13].VAL);
			Ge_Dosing_PID_GainArr[3,14]:=(No3.GE_SET.Dosing_PID_GainArr[14].VAL);
			Ge_Dosing_PID_GainArr[3,15]:=(No3.GE_SET.Dosing_PID_GainArr[15].VAL);
			Ge_Dosing_PID_GainArr[3,16]:=(No3.GE_SET.Dosing_PID_GainArr[16].VAL);
			No3.GE_SET.UpdateFlag.bDosing_PID_Gain:=0;
			UpdateSetup:=1;
			ControlCnt := 0;
		END_IF
 END_IF;
IF (No3.GE_SET.UpdateFlag.bDosingReadyParam) THEN
		IF ControlCnt < 10 THEN
			ControlCnt := ControlCnt + 1;
		ELSE
(*dosing pid gain parameter *)
			Ge_stControlParamArr[3,1]:= 	No3.GE_SET.stDosingReadyParamArr[1].VAL;  (*  Soot blower Sol. VV Number *)
			Ge_stControlParamArr[3,2]:= 	No3.GE_SET.stDosingReadyParamArr[2].VAL; (*  Soot blower normal cycle  *)
			Ge_stControlParamArr[3,3]:= 	No3.GE_SET.stDosingReadyParamArr[3].VAL; (*  Soot blower abnormal cycle *)
			Ge_stControlParamArr[3,4]:= 	No3.GE_SET.stDosingReadyParamArr[4].VAL;  (* Sol. On time  *)
			Ge_stControlParamArr[3,5]:= 	No3.GE_SET.stDosingReadyParamArr[5].Val;  (*  Sol. valve Off. time *)
			Ge_stControlParamArr[3,6]:= 	No3.GE_SET.stDosingReadyParamArr[6].Val; (* 300 Cooling air and urea line for test only  *)
			Ge_stControlParamArr[3,7]:= 	No3.GE_SET.stDosingReadyParamArr[7].Val;
			Ge_stControlParamArr[3,8]:= 	No3.GE_SET.stDosingReadyParamArr[8].Val; (* Flushing air line and purging line pulsing   *)
			Ge_stControlParamArr[3,9]:= 	No3.GE_SET.stDosingReadyParamArr[9].Val; (* Flushing purging line only *)
			Ge_stControlParamArr[3,10]:= 	No3.GE_SET.stDosingReadyParamArr[10].Val;
			Ge_stControlParamArr[3,11]:= 	No3.GE_SET.stDosingReadyParamArr[11].Val;
			Ge_stControlParamArr[3,12]:= 	No3.GE_SET.stDosingReadyParamArr[12].Val;
			Ge_stControlParamArr[3,13]:= 	No3.GE_SET.stDosingReadyParamArr[13].Val;
			Ge_stControlParamArr[3,14]:= 	No3.GE_SET.stDosingReadyParamArr[14].Val;
			Ge_stControlParamArr[3,15]:= 	No3.GE_SET.stDosingReadyParamArr[15].Val;
			Ge_stControlParamArr[3,16]:= 	No3.GE_SET.stDosingReadyParamArr[16].Val;

			No3.GE_SET.UpdateFlag.bDosingReadyParam:=0;
			UpdateSetup:=1;
			ControlCnt := 0;
		END_IF

 END_IF;


	IF (No3.PROCESS_SCR.bUreaConsumptionClear=1)THEN
		No3.PROCESS_SCR.UreaConsumptionTotal:= 0; (*  Urea Consumption total value*)
		No3.PROCESS_SCR.UreaConsumptionNow:= 0;   (*  Urea Consumption Now value*)
		No3.PROCESS_SCR.bUreaConsumptionClear:=0;
	END_IF

	No3.PROCESS_SCR.No1PumpRunningTime:=sdtPump1.HOUR*60 +(INT_TO_REAL(sdtPump1.MINUTE));   (*  No. 1 Supply Pump Running Hour*)
	No3.PROCESS_SCR.No2PumpRunningTime:=sdtPump2.HOUR*60 +(INT_TO_REAL(sdtPump2.MINUTE));   (*  No. 2 Supply Pump Running Hour*)

	IF(No3.PROCESS_SCR.bDosingTimeClear=1)THEN

		No3.timSCRRunningTotal:=T#0ms;
		No3.timSCRRunningNow:=T#0ms;
		No3.PROCESS_SCR.TotalDosingTimeHour:=0;   (*  Total Dosing time Hour*)
		No3.PROCESS_SCR.TotalDosingTimeMin:=0;   (*  Total Dosing time Min*)
		No3.PROCESS_SCR.TotalDosingTimeSec:=0;	   (*  Total Dosing time sec*)
		No3.PROCESS_SCR.CurrentDosingTimeHour:=0;    (*  Current Dosing time Hour*)
		No3.PROCESS_SCR.CurrentDosingTimeMin:=0;	  (*  Current Dosing time Min*)
		No3.PROCESS_SCR.CurrentDosingTimeSec:=0;	  (*  Current Dosing time Sec*)
		No3.PROCESS_SCR.bDosingTimeClear:=0;
	ELSE

		TIME_TO_SDT(TI:= No3.timSCRRunningTotal, OUT=>sdtDosing);
		TIME_TO_SDT(TI:= No3.timSCRRunningNow, OUT=>sdtDosingNow);

		No3.PROCESS_SCR.TotalDosingTimeHour:=sdtDosing.HOUR;   (*  Total Dosing time Hour*)
		No3.PROCESS_SCR.TotalDosingTimeMin:=sdtDosing.MINUTE;   (*  Total Dosing time Min*)
		No3.PROCESS_SCR.TotalDosingTimeSec:=sdtDosing.SECOND;	   (*  Total Dosing time sec*)
		No3.PROCESS_SCR.CurrentDosingTimeHour:=sdtDosingNow.HOUR;    (*  Current Dosing time Hour*)
		No3.PROCESS_SCR.CurrentDosingTimeMin:=sdtDosingNow.MINUTE;	  (*  Current Dosing time Min*)
		No3.PROCESS_SCR.CurrentDosingTimeSec:=sdtDosingNow.SECOND;	  (*  Current Dosing time Sec*)
	END_IF

	(*IF (No3.PROCESS_SCR.bSootBlowingAutomode=1) THEN
		IF(No3.PROCESS_SCR.bSootBlowingManStart=1)THEN
			No3.HMI_CMD.SootBlowingStart :=	TRUE;

		END_IF
		IF(No3.PROCESS_SCR.bSootBlowingManStop=1)THEN
			No3.HMI_CMD.SootBlowingStop :=	TRUE;
		END_IF
	ELSE
			No3.HMI_CMD.SootBlowingStart :=	FALSE;
			No3.HMI_CMD.SootBlowingStop :=	FALSE;
	END_IF*)
	(*sootblower manual control*)
	IF ( No3.PROCESS_SCR.bSootBlowingAutomode=1) THEN
			IF ((No3.PROCESS_SCR.bSootBlowingManStart=1) AND ( No3.bSootBlowing =FALSE) AND (No3.Blower_Air_Inlet_PT.PV >No3.Blower_Air_Inlet_PT.VLL)) THEN

					 No3.bSootBlowing :=TRUE;
					 No3.iSootBlowingState :=0;
					 No3.iSootBlowingCnt :=0;
				(*	 manmode_cmd_Run.Bits.SootblowingLocalStart :=LP.PROCESS_SCR.bSootBlowingManStart:=0;*)
			END_IF

			IF ( No3.PROCESS_SCR.bSootBlowingManStop=1) AND ( No3.bSootBlowing =TRUE ) THEN
				 No3.iSootBlowingVVno:=0;
				 No3.iSootBlowingState :=30;
				 No3.iSootBlowingCnt :=0;
				 (*manmode_cmd_Stop.Bits.SootblowingLocalStop:=LP.PROCESS_SCR.bSootBlowingManStop:=0;*)
			END_IF
	END_IF


	IF (No3.PROCESS_SCR.bDosingAutomode=1) THEN
		IF(No3.PROCESS_SCR.bDosingManStart=1)THEN
			No3.HMI_CMD.DosingStart :=	TRUE;
		END_IF
		IF(No3.PROCESS_SCR.bDosingManStop=1)THEN
			No3.HMI_CMD.DosingStop :=	TRUE;
		END_IF
	ELSE
			No3.HMI_CMD.DosingStart :=	FALSE;
			No3.HMI_CMD.DosingStop :=	FALSE;
	END_IF
	(*urea dosing manual control*)
	IF (No3.PROCESS_SCR.bDosingAutomode=1) THEN
		IF ( No3.HMI_CMD.DosingStart) THEN
			IF (No3.iFlushingEnable=0) THEN
							Supply_Req.Request_GE[EngineNumber] :=1; (* Supply pump start *)
							IF( SupplyStarter.iNo1SupplyPumpRunning=0 AND SupplyStarter.iNo2SupplyPumpRunning=0)THEN
									countsupplypump1:=countsupplypump1+1;
									IF( countsupplypump1< 30)THEN
										SupplyPumpStart:=1;
									END_IF;
							ELSE
								countsupplypump1:=0;
										IF (No3.CoolingRun=1) THEN
												IF (No3.CoolingActive) THEN
														IF (No3.bUreaInjection=0) THEN
																	IF (No3.GE_SET.stControlParam[2].VAL) THEN
																		IF (No3.Bypass_Sys_Active.PV) THEN
																			No3.bUreaInjection:=1;(* wait until bypass sys is active  safety code *)
																			No3.iCoolingState :=30;
																			No3.iCoolingCnt:=0;
																		END_IF;
																	ELSE
																			IF( SupplyStarter.iNo1SupplyPumpRunning=1 OR SupplyStarter.iNo2SupplyPumpRunning=1)THEN
																					No3.bUreaInjection:=1;
																					No3.iCoolingState :=30;
																					No3.iCoolingCnt:=0;
																			END_IF
																	END_IF;
														END_IF;
												ELSE
														IF (No3.bUreaInjection=0) THEN
															IF(No3.iCoolingState =0)THEN
																No3.iCoolingState :=1;
																No3.iCoolingCnt:=0;
															END_IF
														ELSE
																No3.bUreaInjection:=1;(* wait until bypass sys is active  safety code *)
																No3.iCoolingState :=30;
																No3.iCoolingCnt:=0;
														END_IF;
	
												END_IF;
										ELSE
											IF (No3.bUreaInjection=0) THEN
												No3.CoolingRun:=1;
											END_IF;
										END_IF;
							END_IF;

				END_IF;
		END_IF;
		
		IF (No3.HMI_CMD.DosingStop) THEN
			IF ( No3.bUreaInjection) THEN
				IF ( SupplyUnitRunning) AND (Supply_Req.Request_GE[EngineNumber]) THEN
						Supply_Req.Request_GE[EngineNumber]:=0;
				END_IF;

				IF ( No3.iUreaInjectionState<40) THEN
					 No3.iUreaInjectionState :=40;
					 No3.iUreaInjectionCnt:=0;
				END_IF;
			END_IF;

		END_IF;
	END_IF

END_PROGRAM