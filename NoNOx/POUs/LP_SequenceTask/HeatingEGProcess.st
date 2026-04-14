PROGRAM HeatingEGProcess
VAR
	rEGB_BV_SetPOS:REAL:=35.0;
	HeatingEGStopCount: UINT:=180;(*100 min*)
	BurnerFOpumprunCount: UINT:=300; (*300 sec *)
	BurnerForuncount: UINT;
END_VAR
	iHeatingEGCnt:=iHeatingEGCnt+1;
	 IF ( iHeatingEGState <30 AND iHeatingEGState >2) THEN
		IF (( ercs.iEngageSCR=0) OR
			 ( ams.iMERunning=0) OR
			 ( iStatusActive.Bits.DosingSystemReady=0) OR
			 ( ams.iLowSulfurSupplied=0)OR
			 (LP.Ext_Valve_Sys_Ready.PV=0) OR (iStatusActive.Bits.ExtVVReady=0)
			) THEN
				 iHeatingEGState := 30;
				 iHeatingEGCnt:=0;
		END_IF
	END_IF

 	IF (ioFault2.Bits.UDCInletTempDeviationFaultAlarm)THEN
	  		 iHeatingEGState := 30;
			 iHeatingEGCnt:=0;
	 END_IF

	IF(ioFault2.Bits.NO1_Burner_Fuel_Pump_Abnormal=1 AND ioFault2.Bits.NO2_Burner_Fuel_Pump_Abnormal=1)THEN
 			iHeatingEGState := 30;
			iHeatingEGCnt:=0;
	 END_IF

	CASE  iHeatingEGState OF
		0: iStatus.Data:= stHeatingEG;
(*Inital*)
			EGB_BV.fPIDEnable:=0;
			BSV.fPIDEnable:=0;
			bDosingSafetyCheck:=0;
			iStatusActive.Bits.HeatingEGActive:=0;

			IF ( iHeatingEGCnt>  1* uliTick100ms) THEN
				 iHeatingEGState := iHeatingEGState+1;
				 iHeatingEGCnt:=0;
			END_IF

		1: iStatus.Data:= stHeatingEG;
(*Set ASV close*)
			ASV.oValveCmdAuto:=0;
		 	LP_UDC.Temp_For_Udc_Inlet_TP.VAL := REAL_TO_WORD( stDosingReadyParam.UDCinletTempSetValue)   ;  	(* Temp. Condition for Dosing, UDC Inlet Temp is greater than 450,  *)
			IF ( iHeatingEGCnt> 1* uliTick100ms) THEN
				 iHeatingEGState := iHeatingEGState+1;
				 iHeatingEGCnt:=0;
			END_IF
		2: iStatus.Data:= stHeatingEG;
(*check ASV close*)
			IF ( ASV.iValveClose=1) THEN
				 iHeatingEGState := iHeatingEGState+1;
				 iHeatingEGCnt:=0;
			END_IF
			IF ( iHeatingEGCnt> (stOpTime.ASV-1)* uliTick100ms) THEN
				 iHeatingEGState := 30;
				 iHeatingEGCnt:=0;
			END_IF

		3: iStatus.Data:= stHeatingEG;
(*Set Set RTV Full open  *)
			 RTV.CmdPositionAuto :=100.0;
			IF ( iHeatingEGCnt> 1* uliTick100ms) THEN
				 iHeatingEGState := iHeatingEGState+1;
				 iHeatingEGCnt:=0;
			END_IF
		4: iStatus.Data:= stHeatingEG;
(*Check RTV Full open  *)
			IF ( ABS( LP.RTV_Feedback.PV - LP.RTV_Setpoint.PV )<=10.0) THEN
				 iHeatingEGState := iHeatingEGState+1;
				 iHeatingEGCnt:=0;
				 RTV.fValveStatus.Bits.OP_flag :=0;
			END_IF
			IF ( iHeatingEGCnt>  (stOpTime.RTV-1)* uliTick100ms) THEN
				 iHeatingEGState := 30;
				 iHeatingEGCnt:=0;
			END_IF
		5: iStatus.Data:= stHeatingEG;
(*Set RSV open  *)
		 	RSV.oValveCmdAuto:= OPEN;

			IF ( iHeatingEGCnt>  1* uliTick100ms) THEN
				 iHeatingEGState := iHeatingEGState+1;
				 iHeatingEGCnt:=0;
			END_IF

		6: iStatus.Data:= stHeatingEG;
(*Check RSV open *)
			IF (  DI_0.Bits.RSV_Open =1) THEN
				 iHeatingEGState := iHeatingEGState+1;
				 iHeatingEGCnt:=0;
			END_IF
			IF ( iHeatingEGCnt>  (stOpTime.RSV-1)* uliTick100ms) THEN
				 iHeatingEGState := 30;
				 iHeatingEGCnt:=0;
			END_IF

		7:  iStatus.Data:= stHeatingEG;
(*time delay for RTV open and RBV close*)
			IF ( iHeatingEGCnt>  10* uliTick100ms) THEN
				 iHeatingEGState := iHeatingEGState+1;
				 iHeatingEGCnt:=0;
			END_IF

		8:  iStatus.Data:= stHeatingEG;
(*Set RBV close  *)
			 RBV.oValveCmdAuto:= CLOSE;
			IF ( iHeatingEGCnt>  1* uliTick100ms) THEN
				 iHeatingEGState := iHeatingEGState+1;
				 iHeatingEGCnt:=0;
			END_IF
		9:  iStatus.Data:= stHeatingEG;
(*Check RBV close *)
 			IF (  DI_0.Bits.RBV_Close =1) THEN
				 iHeatingEGState := iHeatingEGState+1;
				 iHeatingEGCnt:=0;
				 eventList3.Bits.RBVClose :=1;
				 RBV.fValveStatus.Bits.OP_flag:=0;
			END_IF
			IF ( iHeatingEGCnt>  (stOpTime.RBV-1)* uliTick100ms) THEN
				 iHeatingEGState := 30;
				 iHeatingEGCnt:=0;
			END_IF

		10:  iStatus.Data:= stHeatingEG;
(*All flowthrough SCR signal on and burner FO start on *)
			bSootBlowing :=TRUE;
			BurnerFORunStop:=1;
			ercs.oAllFlowThroughSCR:= LP.All_Flow_Through.AV :=1;

	 		IF ( stControlParam.Bits.WithEGB=0) THEN
(*no EGB: Set blower setpoint *)
				 blower.oOutValue := rhmiCalParameter.BlowerReferenc4StandbyHeat;
			ELSE
(*with EGB: EGB_SV open*)
				 EGB_SV.oValveCmdAuto :=1;
			END_IF;

			IF ( iHeatingEGCnt> 1* uliTick100ms) THEN
				 iHeatingEGState := iHeatingEGState+1;
				 iHeatingEGCnt:=0;
			END_IF

		11:  iStatus.Data:= stHeatingEG;
(*no EGB: Set blower allowed on*)
	 		IF ( stControlParam.Bits.WithEGB=0) THEN
 				 LP_BURNER.Blower_Allowed.AV :=1;
				IF ( iHeatingEGCnt> 3) THEN
				 	 iHeatingEGState := iHeatingEGState+1;
					 iHeatingEGCnt:=0;
				END_IF
			ELSE
(*with EGB: Check EGB-SV open *)
				IF ( iHeatingEGCnt>  (stOpTime.EGB_SV-1)* uliTick100ms) THEN
					 iHeatingEGState :=30;
					 iHeatingEGCnt:=0;
				END_IF
				IF (  DI_0.Bits.EGB_SV_Open =1) THEN
					 iHeatingEGState := iHeatingEGState+1;
					 iHeatingEGCnt:=0;
				END_IF
			END_IF;

		12: iStatus.Data:= stHeatingEG;
(*no EGB: Set blower allowed on*)
			IF ( stControlParam.Bits.WithEGB=0) THEN
				IF ( iHeatingEGCnt>  stOpTime.Blower* uliTick100ms) THEN
					 iHeatingEGState := 30;
					 iHeatingEGCnt:=0;
				END_IF
				IF ( DI_2.Bits.BlowerRunning =1) AND ( LP_BURNER.Blower_Feedback.PV >= 10.0) THEN
					 iHeatingEGState := iHeatingEGState+1;
					 iHeatingEGCnt:=0;
					 eventList2.Bits.BlowingRunning :=1;
				END_IF
			ELSE
(*with EGB: Set  EGB_BV 35% open  *)
					rEGB_BV_SetPOS := stDosingReadyParam.rDosingReadyPIDsetPOSwEGB;
					EGB_BV.CmdPositionAuto :=rEGB_BV_SetPOS;
		 		IF ( iHeatingEGCnt> 1* uliTick100ms) THEN
					 iHeatingEGState := iHeatingEGState+1;
					 iHeatingEGCnt:=0;
				END_IF
			END_IF;
		13:
			 iStatus.Data:= stHeatingEG;
 			IF ( stControlParam.Bits.WithEGB=0) THEN
(*no EGB: Set BTV open*)
				 BTV.oValveCmdAuto:=1;
				IF ( iHeatingEGCnt>1* uliTick100ms) THEN
					 iHeatingEGState := iHeatingEGState+1;
					 iHeatingEGCnt:=0;
				END_IF
			ELSE
(*with EGB: wait for EGB_BV open   *)
				IF ( iHeatingEGCnt>  (stOpTime.EGB_BV-1)* uliTick100ms) THEN
					 iHeatingEGState :=30;
					 iHeatingEGCnt:=0;
				END_IF
				IF ( ABS( LP.EGB_Feedback.PV - LP.EGB_Setpoint.PV)<=10.0) THEN
					 iHeatingEGState := iHeatingEGState+1;
					 iHeatingEGCnt:=0;
					 EGB_BV.fValveStatus.Bits.OP_flag :=0;
					 EGB_BV.fPIDEnable:=1;
				END_IF
			END_IF;

		14: iStatus.Data:= stHeatingEG;
 			IF ( stControlParam.Bits.WithEGB=0) THEN
(*no EGB: wait BTV open*)
				IF ( iHeatingEGCnt>  stOpTime.BTV* uliTick100ms) THEN
					 iHeatingEGState := 30;
					 iHeatingEGCnt:=0;
				END_IF

				IF (  DI_0.Bits.BTV_Open =1) THEN
					 iHeatingEGState := iHeatingEGState+1;
					 iHeatingEGCnt:=0;
				END_IF
			ELSE
(*with EGB: pass*)
					 iHeatingEGState := iHeatingEGState+1;
					 iHeatingEGCnt:=0;
			END_IF;

		15:	 iStatus.Data:= stHeatingEG;
 			IF ( stControlParam.Bits.WithEGB=0) THEN
(*no EGB: BSV 75% open*)
				BSV.CmdPositionAuto :=LP.BSV_Setpoint.AV := 75.0;
				IF ( iHeatingEGCnt> 1* uliTick100ms) THEN
					 iHeatingEGState := iHeatingEGState+1;
					 iHeatingEGCnt:=0;
				END_IF
			ELSE
(*with EGB: pass*)
				 	 iHeatingEGState := iHeatingEGState+1;
					 iHeatingEGCnt:=0;
			END_IF;

		16:	 iStatus.Data:= stHeatingEG;
 			IF ( stControlParam.Bits.WithEGB=0) THEN
(*no EGB: wait BSV open*)
				IF ( iHeatingEGCnt>  stOpTime.BSV* uliTick100ms) THEN
					 iHeatingEGState :=30;
					 iHeatingEGCnt:=0;
				END_IF
				IF ( ABS( LP.BSV_Feedback.PV - LP.BSV_Setpoint.PV )<10.0) THEN
					 iHeatingEGState := iHeatingEGState+1;
					 iHeatingEGCnt:=0;
					 BSV.fPIDEnable:=1;
				END_IF
			ELSE
(*with EGB: pass*)
				 iHeatingEGState := iHeatingEGState+1;
				 iHeatingEGCnt:=0;
			END_IF;
		17: iStatus.Data:= stHeatingEG;
(* Set burner set point  *)

			burner.oOutValue := BurnerSetPoint.BurnerTemp4Dosing;
		 	LP_UDC.Temp_For_Udc_Inlet_TP.VAL := REAL_TO_WORD( stDosingReadyParam.UDCinletTempSetValue)   ;  	(* Temp. Condition for Dosing, UDC Inlet Temp is greater than 450,  *)
			IF ( iHeatingEGCnt> 1* uSeqTick) THEN
				 iHeatingEGState := iHeatingEGState+1;
				 iHeatingEGCnt:=0;
			END_IF
		18:
(*check EG min flow*)
 			IF (ABS( rMassFlowRate- flowrateParam.MinFlowrate4BurnerStart)<=1000.0) THEN
				 iHeatingEGState := iHeatingEGState+1;
				 iHeatingEGCnt:=0;
			END_IF
			IF ( iHeatingEGCnt>  stStandbyHeatParam.FlowrateStableTimeDelay4Burner* uliTick100ms) THEN
				 iHeatingEGState := iHeatingEGState+1;
				 iHeatingEGCnt:=0;
			END_IF

	19: iStatus.Data:= stHeatingEG;
		IF( stControlParam.Bits.BurnerFOEnable=1)THEN
(*	check option burner FO enable =1, it can use about FO pump feedback *)
			IF(LP_BURNER.NO1_Burner_FO_Pump_Run.PV=1 OR LP_BURNER.NO2_Burner_FO_Pump_Run.PV=1)THEN
(*check burner fo pump run on -> burner allowed on*)
				 LP_BURNER.Burner_Allowed.AV:=1;
				 BurnerForuncount:=0;
				 iHeatingEGState := iHeatingEGState+1;
				 iHeatingEGCnt:=0;
			ELSE
(*wait burner fo pump run*)
(*				BurnerFORunStop:=1;*)
				BurnerForuncount:=BurnerForuncount+1;
				IF(BurnerForuncount>BurnerFOpumprunCount *uliTick100ms)THEN
					ioFault2.Bits.Burner_fuel_pump_Fail_alarm:=1;
					iHeatingEGState := 30;
					iHeatingEGCnt:=0;
				END_IF

			END_IF
		ELSE
(*	check option burner FO enable =0, no FO feedback *)
			LP_BURNER.Burner_Allowed.AV:=1; (*	// burner run enable  *)
			ioFault2.Bits.Burner_fuel_pump_Fail_alarm:=0;
			BurnerForuncount:=0;
			iHeatingEGState := iHeatingEGState+1;
			iHeatingEGCnt:=0;
			IF ( iHeatingEGCnt> 1* uSeqTick) THEN
				 iHeatingEGState := iHeatingEGState+1;
				 iHeatingEGCnt:=0;
			END_IF
		END_IF

		 20:
(*check burner run*)
			IF ( DI_2.Bits.BurnerRunning =1) THEN
				 iHeatingEGState := iHeatingEGState+1;
				 iHeatingEGCnt:=0;
			END_IF
			IF( iHeatingEGCnt>  stOpTime.Burner* uSeqTick) THEN (*300 sec *)
				 iStatusActive.Bits.ExtVVReady :=0;
				 iHeatingEGState :=30;
				 iHeatingEGCnt:=0;
			END_IF

(* Heating EG RUN Process  ///////////////////////////////////////////////////*)
		21:	 iStatus.Data:= stHeatingEG;
			IF ( stControlParam.Bits.WithEGB=0) THEN
(*no EGB: Change blower setpoint *)
				 blower.oOutValue := rhmiCalParameter.BlowerReferenc4Dosing;
			ELSE
(*with EGB: pass*)
				 iHeatingEGState := iHeatingEGState+1;
				 iHeatingEGCnt:=0;
			END_IF

		22: iStatus.Data:= stHeatingEG;
(*Heating run *)
			iStatusActive.Bits.HeatingEGActive:=1;
(*  Heating EG Stop Process ///////////////////////////////////////////////////////// *)
		30:	 iStatus.Data:= stHeatingEG;
(*burner off*)
			 BurnerForuncount:=0;
			 LP_BURNER.Burner_Allowed.AV :=0;
			burner.oOutValue :=0;
(*blower off*)
 			LP_BURNER.Blower_Allowed.AV :=0;
			 blower.oOutValue :=0;
(*burner fo pump off*)
	 		BurnerFORunStop:=0;
(*PID off*)
			 EGB_BV.fPIDEnable:=0;
			 BSV.fPIDEnable:=0;
(*set valve position *)
			 RBV.oValveCmdAuto:= OPEN;
			 EGB_BV.CmdPositionAuto :=100.0;
			 BSV.CmdPositionAuto := 0.0;

			IF ( bCoolingEnabled) THEN
				IF ( iFlushingEnable=0) THEN
					 iCoolingState :=30;
					 iCoolingCnt:=0;
				ELSE
					 bCoolingEnabled:=0;
					 iCoolingState :=0;
					 iCoolingCnt:=0;
				END_IF;
			END_IF

			IF ( iHeatingEGCnt> 1* uliTick100ms) THEN
				 iHeatingEGState := iHeatingEGState+1;
				 iHeatingEGCnt:=0;
			END_IF

		31:  iStatus.Data:= stHeatingEG;
			ioFault2.Bits.Burner_fuel_pump_Fail_alarm:=0;
			IF ( stControlParam.Bits.WithEGB=0) THEN
(*no EGB: check BSV close *)
				IF ( iHeatingEGCnt>  stOpTime.BSV* uliTick100ms) THEN
					 iHeatingEGState :=iHeatingEGState+1;
					 iHeatingEGCnt:=0;
				END_IF
				IF ( ABS( LP.BSV_Feedback.PV - LP.BSV_Setpoint.PV )<10.0) THEN
					 iHeatingEGState := iHeatingEGState+1;
					 iHeatingEGCnt:=0;
					 BSV.fPIDEnable:=1;
				END_IF
			ELSE
(*with EGB: check RBV open*)
				IF ( iHeatingEGCnt>  stOpTime.RBV* uliTick100ms) THEN
					 iStatusActive.Bits.ExtVVReady :=0;
					 iHeatingEGState := iHeatingEGState+1;
					 iHeatingEGCnt:=0;
				END_IF

				IF (  DI_0.Bits.RBV_Open =1) THEN
					 iHeatingEGState := iHeatingEGState+1;
					 iHeatingEGCnt:=0;
					 eventList3.Bits.RBVOpen :=1;
				END_IF
			END_IF
		32:  iStatus.Data:= stHeatingEG;
			IF ( stControlParam.Bits.WithEGB=0) THEN
(*no EGB: Set BTV close *)
				BTV.oValveCmdAuto:= CLOSE;
				 iHeatingEGState :=iHeatingEGState+1;
				 iHeatingEGCnt:=0;
			ELSE
(*with EGB: check EGB_BV 100 open*)
				IF ( iHeatingEGCnt>  (stOpTime.EGB_BV-1)* uliTick100ms) THEN
					 iHeatingEGState :=iHeatingEGState+1;
					 iHeatingEGCnt:=0;
				END_IF
				IF ( ABS( LP.EGB_Feedback.PV - LP.EGB_Setpoint.PV)<=10.0) THEN
					 iHeatingEGState := iHeatingEGState+1;
					 iHeatingEGCnt:=0;
				END_IF
			END_IF
		33:	 iStatus.Data:= stHeatingEG;
(*with EGB: set EGB_SV close*)
			IF ( stControlParam.Bits.WithEGB=1) THEN
				 EGB_SV.oValveCmdAuto :=0;
				IF ( iHeatingEGCnt> 1* uliTick100ms) THEN
					 iHeatingEGState := iHeatingEGState+1;
					 iHeatingEGCnt:=0;
				END_IF
			ELSE
(*no EGB: check BTV close*)
				IF ( iHeatingEGCnt>  stOpTime.BTV* uliTick100ms) THEN
					 iStatusActive.Bits.ExtVVReady :=0;
					 iHeatingEGState := iHeatingEGState+1;
					 iHeatingEGCnt:=0;
				END_IF

				IF (  DI_0.Bits.BTV_Close =1) THEN
					 iHeatingEGState := iHeatingEGState+1;
					 iHeatingEGCnt:=0;
					 eventList3.Bits.RBVOpen :=1;
				END_IF
			END_IF

		34:	 iStatus.Data:= stHeatingEG;
(*Set RSV close*)
 			 RSV.oValveCmdAuto:= CLOSE;
			IF ( iHeatingEGCnt> 1* uliTick100ms) THEN
				 iHeatingEGState := iHeatingEGState+1;
				 iHeatingEGCnt:=0;
			END_IF
(*for safety check EGBBV 100 open*)
			IF ( stControlParam.Bits.WithEGB=1) THEN
				IF (LP.EGB_Feedback.PV <90.0) THEN
					 EGB_BV.CmdPositionAuto :=100.0;
				END_IF;
			END_IF;
		35:  iStatus.Data:= stHeatingEG;
(* wait for RSV close  *)
			IF ( iHeatingEGCnt>  stOpTime.RSV* uliTick100ms) THEN
				 iHeatingEGState := iHeatingEGState+1;
				 iHeatingEGCnt:=0;
			END_IF
			IF (  DI_0.Bits.RSV_Close =1) THEN
				 iHeatingEGState := iHeatingEGState+1;
				 iHeatingEGCnt:=0;
				 RSV.fValveStatus.Bits.OP_flag :=0;
				 eventList3.Bits.RSVClose:=1;
			END_IF

		36:   iStatus.Data:= stHeatingEG;
(*set RTV 0% full close*)
			 RTV.CmdPositionAuto :=0.0;
			IF ( iHeatingEGCnt> 1* uliTick100ms) THEN
				 iHeatingEGState := iHeatingEGState+1;
				 iHeatingEGCnt:=0;
			END_IF
		37:  iStatus.Data:= stHeatingEG;
(*wait RTV FUll Close  *)
			IF ( iHeatingEGCnt>  stOpTime.RTV* uliTick100ms) THEN
				 iHeatingEGState := iHeatingEGState+1;
				 iHeatingEGCnt:=0;
			END_IF
			IF ( ABS( LP.RTV_Feedback.PV - LP.RTV_Setpoint.PV )<=10.0) THEN
				 iHeatingEGState := iHeatingEGState+1;
				 iHeatingEGCnt:=0;
				 ercs.oAllFlowThroughSCR:= LP.All_Flow_Through.AV :=0;
			END_IF
		38:  iStatus.Data:= stHeatingEG;
(*all flow through scr off  and soot blowing off*)
			bSootBlowing :=FALSE;
			ercs.oAllFlowThroughSCR:= LP.All_Flow_Through.AV :=0;
			IF ( iHeatingEGCnt> 1* uliTick100ms) THEN
				 iHeatingEGState := iHeatingEGState+1;
				 iHeatingEGCnt:=0;
			END_IF

		39:
(*Set next step venting*)
			iStatusActive.Bits.HeatingEGActive:=0;
			 iStatus.Data:= stHeatingEG;
			 iHeatingEGState :=0;
			 iHeatingEGCnt:=0;
			Heatingflag:=0;
			 MainStatus := stVenting;
			 iStatus.Bits.HeatingByEG:=0;
	END_CASE


END_PROGRAM