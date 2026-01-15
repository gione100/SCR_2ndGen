PROGRAM DosingReadyProcess
VAR
	rRTV_SetPOS:REAL:=100.0;
(*	rFlowRateOffset:REAL:=500.0;  *)
	iBurnerFault:UINT:=0;
	bFirstTry:BOOL:=0;
	cooling_flag: BOOL:=FALSE;
END_VAR
	IF (iDosingReadyState > 3 AND iDosingReadyState < 30) THEN
 	  	IF (
			( DI_0.Bits.RBV_Close=0) OR
			( stInterface.Bits.DosingUnitInterfaceOkay =0) OR
			( burner.iReady=0) OR ( burner.iCommonAlarm=1) OR
			( ams.iLowSulfurSupplied=0)OR
			( ercs.iEngageSCR=0)OR
			(LP.Enable_Reducing_Agent.PV=0) OR
			( ams.iMERunning=0) OR
			(iStatusActive.Bits.DosingSystemReady=0) OR
			((LP.Ext_Valve_Sys_Ready.PV=0) AND (iStatusActive.Bits.ExtVVReady=0)) OR
			( bScrStopFromSupplyUnit) OR ( bQuickDosingStop =1)
			)THEN
				 iDosingReadyState := 30;
				 iDosingReadyCnt:=0;
		END_IF
	END_IF

	 LP.Standby_Heat_Ready_AMS.AV :=0;
	 iDosingReadyCnt:= iDosingReadyCnt+1;

	CASE  iDosingReadyState OF
		0:
			iStatusActive.Bits.DosingRunningActive:=0;
			 iStatus.Data:= stDosingReady;
			 BurnerFORunStop:=1;
 			 iFlushingEnable:=0;
			 bQuickDosingStop:=0;
			 bDosingUnitStop:=0;
			 bDosingSafetyCheck:=0;
			IF ( stControlParam.Bits.WithEGB=0) THEN
				 RTV.CmdPositionAuto :=rRTV_SetPOS;
				 IF ( iDosingReadyCnt>  stOpTime.RTV* uliTick100ms) THEN
						 iDosingReadyState := 30;
						 iDosingReadyCnt:=0;
					END_IF

					IF ( ABS( LP.RTV_Feedback.PV - LP.RTV_Setpoint.PV )<10.0) THEN
						 iDosingReadyState := iDosingReadyState+1;
						 iDosingReadyCnt:=0;
						bFirstTry:=1;
						 RTV.fValveStatus.Bits.OP_flag :=0;
					END_IF
			ELSE
		(*  with EGB *)
				 EGB_SV.oValveCmdAuto :=1;
				 EGB_SV.fValveStatus.Bits.OP_flag :=1;
				 IF ( iDosingReadyCnt>  stOpTime.EGB_SV* uliTick100ms) THEN
						 iDosingReadyState :=30;
						 iDosingReadyCnt:=0;
					END_IF
					IF (  DI_0.Bits.EGB_SV_Open =1) THEN
					 iDosingReadyState := iDosingReadyState+1;
					 iDosingReadyCnt:=0;
					 bFirstTry:=1;
					END_IF
			END_IF;

		1:	  	iStatus.Data:= stDosingReady;
				iStatusActive.Bits.DosingRunningActive:=1;
				iDosingReadyState := iDosingReadyState+1;
				iDosingReadyCnt:=0;
			(*  Blower operating  *)
		2: 	 iStatus.Data:= stDosingReady;
 			IF ( stControlParam.Bits.WithEGB=0) THEN

				IF ( blower.oOutValue < rhmiCalParameter.BlowerReferenc4Dosing) THEN
					 blower.oOutValue:= blower.oOutValue+0.05;
				END_IF
				IF ( blower.oOutValue =  rhmiCalParameter.BlowerReferenc4Dosing) THEN
					 iDosingReadyState := iDosingReadyState+1;
					 iDosingReadyCnt:=0;
				END_IF;
				
				 IF ( iDosingReadyCnt> 60* uliTick100ms) THEN
					 iDosingReadyState := iDosingReadyState+1;
					 iDosingReadyCnt:=0;
				  END_IF
			ELSE
				IF ( iDosingReadyCnt>  3) THEN
			 		 iDosingReadyState := iDosingReadyState+1;
					 iDosingReadyCnt:=0;
				END_IF;
			END_IF;	

		3: 	 iStatus.Data:= stDosingReady;
 			IF ( stControlParam.Bits.WithEGB=0) THEN
				 LP_BURNER.Blower_Allowed.AV :=1;
	 			IF ( iDosingReadyCnt>  uliTick100ms) THEN 
					 iDosingReadyState := iDosingReadyState+1;
					 iDosingReadyCnt:=0;
				END_IF
			ELSE
				IF ( iDosingReadyCnt>   3) THEN
					 iDosingReadyState := iDosingReadyState+1;
					 iDosingReadyCnt:=0;
				END_IF
			END_IF;
		 
		4:
			 iStatus.Data:= stDosingReady;
 			IF ( stControlParam.Bits.WithEGB=0) THEN
				IF ( iDosingReadyCnt>  stOpTime.Blower* uliTick100ms*3) THEN
					 iDosingReadyState := iDosingReadyState+1;
					 iDosingReadyCnt:=0;
				END_IF

				IF ( DI_2.Bits.BlowerRunning =1) AND ( LP_BURNER.Blower_Feedback.PV > 10.0) THEN 
					 iDosingReadyState := iDosingReadyState+1;
					 iDosingReadyCnt:=0; 
					 eventList2.Bits.BlowingRunning :=1;
				END_IF
			ELSE
				IF ( iDosingReadyCnt>  3) THEN
					 iDosingReadyState := iDosingReadyState+1;
					 iDosingReadyCnt:=0;
				END_IF
			END_IF;


		5: 	 iStatus.Data:= stDosingReady;
	(*  // set BSV set pid value  *)
			IF ( stControlParam.Bits.WithEGB=0) THEN
		 		 BTV.oValveCmdAuto:=1; 	
				IF ( iDosingReadyCnt>  uliTick100ms) THEN
					 iDosingReadyState := iDosingReadyState+1;
					 iDosingReadyCnt:=0;
				END_IF
			ELSE
					 EGB_BV.fPIDEnable:=1;
				IF ( iDosingReadyCnt>  3) THEN
					 iDosingReadyState := iDosingReadyState+1;
					 iDosingReadyCnt:=0;
				END_IF
			END_IF;
				

		6: 	 iStatus.Data:= stDosingReady;
			IF ( stControlParam.Bits.WithEGB=0) THEN
		 	  IF ( BTV.fValveStatus.Bits.ManMode =0) THEN
					IF ( iDosingReadyCnt>  stOpTime.BTV* uliTick100ms) THEN
(*						ioFault1.Data.1:= ioFault1.Bits.BTV_Fault:=1; *)
						 iStatusActive.Bits.ExtVVReady :=0;
						 iDosingReadyState :=30;
						 iDosingReadyCnt:=0;
					 END_IF
					IF (  DI_0.Bits.BTV_Open =1) THEN
						 iDosingReadyState := iDosingReadyState+1;
						 iDosingReadyCnt:=0;
						 eventList3.Bits.BTVOpen :=1;
						 BTV.fValveStatus.Bits.OP_flag:=1;
						 BSV.fPIDEnable:=1;
					END_IF
				ELSE
					IF ( iDosingReadyCnt> 3) THEN
						 iDosingReadyState := iDosingReadyState+1;
						 iDosingReadyCnt:=0;
					END_IF

				END_IF;
			ELSE
				IF ( iDosingReadyCnt> 3) THEN
					 iDosingReadyState := iDosingReadyState+1;
					 iDosingReadyCnt:=0;
				END_IF
			END_IF;	
			

		7:	 iStatus.Data:= stDosingReady;
		
			IF ( iDosingReadyCnt>  3) THEN
				 iDosingReadyState := iDosingReadyState+1;
				 iDosingReadyCnt:=0;
			END_IF
		8:		 iStatus.Data:= stDosingReady;
			(*   burner set  *)
			LP_UDC.Temp_For_Udc_Inlet_TP.VAL := REAL_TO_WORD( stDosingReadyParam.UDCinletTempSetValue)   ;  	(* Temp. Condition for Dosing, UDC Inlet Temp is greater than 450,  *)
			
			 burner.oOutValue := BurnerSetPoint.BurnerTemp4Dosing;
			IF ( iDosingReadyCnt>  3) THEN
				 iDosingReadyState := iDosingReadyState+1;
				 iDosingReadyCnt:=0;
			END_IF;	
		9: 	 iStatus.Data:= stDosingReady;
			IF ( DI_2.Bits.BurnerRunning =0) THEN
				IF (ABS( rMassFlowRate- flowrateParam.MinFlowrate4BurnerStart)<1000.0) THEN
					 iDosingReadyState := iDosingReadyState+1;
					 iDosingReadyCnt:=0;
				END_IF
				IF ( iDosingReadyCnt> 30* uliTick100ms) THEN
					 iDosingReadyState := iDosingReadyState+1;
					 iDosingReadyCnt:=0;

				END_IF
			ELSE
				 iDosingReadyState := iDosingReadyState+1;
				 iDosingReadyCnt:=0;
			END_IF;
		10:		 iStatus.Data:= stDosingReady;
				 LP_BURNER.Burner_Allowed.AV:=1;

			IF ( iDosingReadyCnt>  stOpTime.Burner* uliTick100ms) THEN
				ioFault2.Bits.BurnerCommonAlarm:=1;
				 iDosingReadyState :=30;
				 iDosingReadyCnt:=0;
			END_IF

			IF ( DI_2.Bits.BurnerRunning =1) THEN
				 iDosingReadyState := iDosingReadyState+1;
				 iDosingReadyCnt:=0;
			END_IF

		11:		 iStatus.Data:= stDosingReady;
				IF ( iDosingReadyCnt>65000) THEN
					 iDosingReadyCnt:=0;
				END_IF

				IF (
					(LP.Enable_Reducing_Agent.PV=1)
					AND(LP.All_Flow_Through.PV=1)
					AND(  LP.Chamber_Inlet_Temp.PV >  stDosingReadyParam.ChamberTempLowLimit)
					AND( aiUDCinletTempMean >  stDosingReadyParam.UDCinletTempSetValue)
					AND( LP_UDC.Temp_For_Udc_Outlet.PV >  stDosingReadyParam.UDCoutletTempSetValue)

					) THEN
						IF (  CoolingActive ) THEN
							 iDosingReadyState := iDosingReadyState+1;
							 iDosingReadyCnt:=0;
						ELSE
							CoolingProcess();	(*	 20190514*);
						END_IF
				ELSIF(
					(LP.Enable_Reducing_Agent.PV=0)
					OR(LP.All_Flow_Through.PV=0)
					OR(  LP.Chamber_Inlet_Temp.PV <=  stDosingReadyParam.ChamberTempLowLimit-5)
					OR( aiUDCinletTempMean <=  stDosingReadyParam.UDCinletTempSetValue-5)
					OR( LP_UDC.Temp_For_Udc_Outlet.PV <=  stDosingReadyParam.UDCoutletTempSetValue-5)

					) THEN
					 	LP.Dosing_Air_Inlet_Sol_VV.AV :=0;
						LP.Dosing_Purging_Sol_VV.AV :=0;
						 iCoolingState :=0;
						 iCoolingCnt :=0;
						uiCoolingLeftTime:=(stDosingReadyParam.NozzleCoolingTime* uliTick100ms);
(*					IF ( iDosingReadyCnt> 10*60*uliTick100ms) THEN
						 iDosingReadyState := 30;
						 iDosingReadyCnt:=0;
						 iFlushingEnable:=0;

					END_IF*)
				END_IF

		12: 	iStatus.Data:= stDosingReady;
				Supply_Req.Request_LP :=1;

				IF ( SupplyStarter.iNo1SupplyPumpRunning) OR ( SupplyStarter.iNo2SupplyPumpRunning) THEN
					 iDosingReadyState :=  iDosingReadyState+1;
					 iDosingReadyCnt:=0;
				ELSE
					IF ( SupplyPumpStart=0) THEN
						 SupplyPumpStartState :=0;
						 SupplyPumpStartCnt:=0;
						 SupplyPumpStart:=1;
					END_IF;

				END_IF

		13:	 	 iStatus.Data:= stDosingReady;
		  		IF ( iDosingReadyCnt> 3) THEN
					 iDosingReadyState := iDosingReadyState+1;
					 iDosingReadyCnt:=0;
				END_IF

		14: 	 iStatus.Data:= stDosingReady;

(*			LP.Temperature_For_Exhaust_gas.ENA_SP:=0;*)
(*			aiEGGasTEMP.flag.Bits.fSuppress:=0;	 *)
			IF ( iDosingReadyCnt> 3) THEN
				 iDosingReadyState := iDosingReadyState+1;
				 iDosingReadyCnt:=0;
			END_IF
		15: iStatus.Data:= stDosingReady;
			 LP.Reducing_Agent_Available.AV:=1;

			IF (LP.Reducing_Agent_Setpoint.PV >= stDosingReadyParam.rDosingSetpointMinLimit ) THEN(*20190708 test 5->0*)
				 iDosingReadyState :=20;
				 iDosingReadyCnt:=0;
				IF ( bCoolingEnabled) THEN
					 iCoolingState :=30;
					 iCoolingCnt:=0;
				END_IF
			ELSE
				;
			END_IF

		(*15: iStatus.Data:= stCooling;
			(*  // wait until flushing is finished   *)
				IF ( iFlushingEnable=0) THEN
					IF (  CoolingActive) THEN
						 LP.Reducing_Agent_Available.AV:=1;
(*						IF ( aiReducingAgentSetpoint.rAIValue>=5.0) THEN   stDosingReadyParam.rDosingSetpointMinLimit*)
						IF (LP.Reducing_Agent_Setpoint.PV >= stDosingReadyParam.rDosingSetpointMinLimit ) THEN(*20190708 test 5->0*)
							 iDosingReadyState :=20;
							 iDosingReadyCnt:=0;
							IF ( bCoolingEnabled) THEN
								 iCoolingState :=30;
								 iCoolingCnt:=0;
							END_IF
						ELSE
							IF ( bCoolingEnabled) THEN
								 LP.Dosing_Air_Inlet_Sol_VV.AV :=1;
								 LP.Dosing_Purging_Sol_VV.AV :=1;
								IF ( iCoolingState <>2) THEN
									 iCoolingState :=2;
									 iCoolingCnt:=0;
								END_IF;
							ELSE
								 iCoolingState :=0;
								 iCoolingCnt :=0;
								 bCoolingEnabled:=1;
							END_IF
						END_IF;
					ELSE (*cooling no  active *)
						IF ( bCoolingEnabled=0) THEN
							IF (bFirstTry) THEN
								 iCoolingState :=0;
								 iCoolingCnt :=0;
								 bCoolingEnabled:=1;
								 CoolingActive:=0;
								bFirstTry:=0;
							ELSE
  (* // added for Dosing Shop Test at 2017.08.31. from H.S.Park  second trial set point is greater than 5., start cooling  *)
								 iStatus.Data:= stDosingReady;
(*								IF ( aiReducingAgentSetpoint.rAIValue>=5.0) THEN *)
								IF (LP.Reducing_Agent_Setpoint.PV >=5.0) THEN
									 iCoolingState :=0;
									 iCoolingCnt :=0;
									 bCoolingEnabled:=1;
									 CoolingActive:=0;
								END_IF
							END_IF;
						END_IF
					END_IF
				END_IF*)

			20: iStatus.Data:= stUreaInjection;
			EGB_SV.oValveCmdAuto :=1;

			IF ( ams.iMERunning=0) THEN
				 iDosingReadyState :=30;
				 iDosingReadyCnt:=0;
			END_IF


		30:
(*  // DosingReady Stop Process
			// RBV full open
			// RSV Close
 		    // supply unit stop   *) 
			iStatus.Data:= stFlushing;
		 	LP.Reducing_Agent_Available.AV:=0;
			bDosingSafetyCheck:=0;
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
			Supply_Req.Request_LP :=0; (* Supply start *)
			LP.Temperature_For_Exhaust_gas.ENA_SP:= 0;
			IF ( iFlushingEnable=0) THEN
		 		 LP.Dosing_Air_Inlet_Sol_VV.AV :=0;  (*  Dosing air inlet Sol. V/V Close   *)
				 LP.Dosing_Purging_Sol_VV.AV :=0;  (*  Dosing air inlet Sol. V/V Close   *)
				IF ( iDosingReadyCnt>  uliTick100ms) THEN
					 iDosingReadyState := iDosingReadyState+1;
					 iDosingReadyCnt:=0;
				END_IF;
			END_IF;
			IF ( LP.Engine_Running.PV=0 OR al_LP_SystemAlarm.Bits.Emergency_Stop=1 OR ( burner.iReady=0) OR ( burner.iCommonAlarm=1)) THEN
				IF ( iDosingReadyCnt>  uliTick100ms) THEN
					 iDosingReadyState := iDosingReadyState+1;
					 iDosingReadyCnt:=0;
				END_IF
			END_IF;

		31:
(*burner allowed off and burner setpoint =0*)
			 LP_BURNER.Burner_Allowed.AV :=0;
			 burner.oOutValue :=0;
			IF ( stControlParam.Bits.WithEGB=1) THEN
				 LP_BURNER.Blower_Allowed.AV :=0;
				 blower.oOutValue :=0;
			END_IF
			IF ( iDosingReadyCnt> 1* uliTick100ms) THEN
				 iDosingReadyState := iDosingReadyState+1;
				 iDosingReadyCnt:=0;
			END_IF;

		32:
(*check Burner run off *)
			IF ( DI_2.Bits.BurnerRunning =0) THEN
				 iDosingReadyState := iDosingReadyState+1;;
				 iDosingReadyCnt:=0;
			END_IF;
			IF(ioFault2.Bits.BurnerCommonAlarm =1)THEN
				 iDosingReadyState := iDosingReadyState+1;
				 iDosingReadyCnt:=0;
			ELSE
				IF ( iDosingReadyCnt>  stOpTime.Burner* uliTick100ms) THEN
					ioFault2.Bits.BurnerCommonAlarm:=1;
					 iDosingReadyState := iDosingReadyState+1;
					 iDosingReadyCnt:=0;
				END_IF;
			END_IF;
		33:
			IF ( stControlParam.Bits.WithEGB=0) THEN
				 BTV.oValveCmdAuto:=0;
			ELSE
(* set EGB_BV Full open and pid off *)
				 EGB_BV.CmdPositionAuto :=100.0;
				 EGB_BV.fPIDEnable:=0;
				 EGB_SV.oValveCmdAuto := 1; (*error-code? 20200422*)
			END_IF;
(*wait EGB-BV and EGB-SV open*)
		 	IF ( iDosingReadyCnt> 10* uliTick100ms) THEN
				 iDosingReadyState := iDosingReadyState+1;
				 iDosingReadyCnt:=0;
			END_IF;

		34:
			IF ( stControlParam.Bits.WithEGB=0) THEN
				IF ( BTV.fValveStatus.Bits.ManMode=0) THEN
					IF ( iDosingReadyCnt>  stOpTime.BTV* uliTick100ms) THEN
(*						ioFault1.Data.1:= ioFault1.Bits.BTV_Fault:=1; *)
						 iStatusActive.Bits.ExtVVReady :=0;
						 iDosingReadyState := iDosingReadyState+1;
						 iDosingReadyCnt:=0;
					END_IF;

					IF (  DI_0.Bits.BTV_Close =1) THEN
						 BTV.fValveStatus.Bits.OP_flag :=0;  
						 iDosingReadyState := iDosingReadyState+1;
						 iDosingReadyCnt:=0;
						 eventList3.Bits.BTVClose :=1;
					END_IF;
				ELSE
					IF ( iDosingReadyCnt> 10* uliTick100ms) THEN
						 iDosingReadyState := iDosingReadyState+1;
						 iDosingReadyCnt:=0;
					END_IF;
	
				END_IF;
			ELSE
					IF ( iDosingReadyCnt> 1* uliTick100ms) THEN
						 iDosingReadyState := iDosingReadyState+1;
						 iDosingReadyCnt:=0;
					END_IF;
			END_IF;	
			

		35:
(*safety blower off and setpoint 0Hz*)
		 	 LP_BURNER.Blower_Allowed.AV :=0;
			 blower.oOutValue :=0;
			IF ( iDosingReadyCnt> 1* uliTick100ms) THEN
				 iDosingReadyState := iDosingReadyState+1;
				 iDosingReadyCnt:=0;
			END_IF;
		36:
(*check blower run off *)
			IF ( DI_2.Bits.BlowerRunning =0) THEN
				 iDosingReadyState := iDosingReadyState+1;
				 iDosingReadyCnt:=0;
				 eventList2.Bits.BlowingStop :=1;
			END_IF


			IF ( iDosingReadyCnt>  stOpTime.Blower* uliTick100ms) THEN
				 (*ioFault1.Data.15:= ioFault1.Bits.Blower_Fault:=1;*)
				 iStatusActive.Bits.ExtVVReady :=0;
				 iDosingReadyState := iDosingReadyState+1;
				 iDosingReadyCnt:=0;
			END_IF



		37:
			IF ( stControlParam.Bits.WithEGB=0) THEN
				 BSV.fPIDEnable:=0;
				 BSV.CmdPositionAuto :=LP.BSV_Setpoint.AV :=0.0;
				 BSV.fValveStatus.Bits.OP_flag :=1;
			END_IF;
			IF ( iDosingReadyCnt> 1* uliTick100ms) THEN
				 iDosingReadyState := iDosingReadyState+1;
				 iDosingReadyCnt:=0;
			END_IF;
		38:
			 CoolingActive:=0;
			IF ( stControlParam.Bits.WithEGB=0) THEN
				IF ( BSV.fValveStatus.Bits.ManMode=0) THEN
					IF ( ABS( LP.BSV_Feedback.PV - LP.BSV_Setpoint.PV )<5.0) THEN
						 iDosingReadyState := iDosingReadyState+1;
						 iDosingReadyCnt:=0;
					END_IF

					IF ( iDosingReadyCnt>  stOpTime.BSV* uliTick100ms) THEN
						 iDosingReadyState := iDosingReadyState+1;
						 iDosingReadyCnt:=0;
					END_IF
				ELSE
					IF ( iDosingReadyCnt> 10* uliTick100ms) THEN
						 iDosingReadyState := iDosingReadyState+1;
						 iDosingReadyCnt:=0;
					END_IF;
				END_IF;
			ELSE
(*EGB-SV close*)
				EGB_SV.oValveCmdAuto:= CLOSE;
				IF ( iDosingReadyCnt>  1* uliTick100ms) THEN
					 iDosingReadyState := iDosingReadyState+1;
					iDosingReadyCnt:=0;
				END_IF
			END_IF;
		39:
			IF ( stControlParam.Bits.WithEGB=0) THEN
				IF ( iDosingReadyCnt> 10* uliTick100ms) THEN
						 iDosingReadyState := iDosingReadyState+1;
						 iDosingReadyCnt:=0;
				END_IF;
			ELSE
(*check EGB-SV close*)
				IF ( iDosingReadyCnt>  (stOpTime.EGB_SV-1)* uliTick100ms) THEN
					 iDosingReadyState := iDosingReadyState+1;
					iDosingReadyCnt:=0;
				END_IF

				IF (  DI_0.Bits.EGB_SV_Close =1) THEN
 					iDosingReadyState := iDosingReadyState+1;
					iDosingReadyCnt:=0;
				END_IF
			END_IF;

		40:
 (*RBV open*)
			RBV.oValveCmdAuto:= OPEN;
			IF ( iDosingReadyCnt>  1* uliTick100ms) THEN
				 iDosingReadyState := iDosingReadyState+1;
				iDosingReadyCnt:=0;
			END_IF

		41:
 (*check RBV open*)
			IF (  DI_0.Bits.RBV_Open =TRUE) THEN
				 iDosingReadyState := iDosingReadyState+1;
				iDosingReadyCnt:=0;
			END_IF
			IF ( iDosingReadyCnt>  (stOpTime.RBV-1)* uliTick100ms) THEN
				 iDosingReadyState := iDosingReadyState+1;
				iDosingReadyCnt:=0;
			END_IF

		42:
(*time 5sec delay for RBV close and RSV close*)
			IF ( iDosingReadyCnt>  5* uliTick100ms) THEN
				 iDosingReadyState := iDosingReadyState+1;
				 iDosingReadyCnt:=0;
			END_IF
		43:
(*Set RSV close*)
			 RSV.oValveCmdAuto:= CLOSE;
			IF ( iDosingReadyCnt>  1* uliTick100ms) THEN		(*RSV open time check*)
				 iDosingReadyState := iDosingReadyState+1;
				 iDosingReadyCnt:=0;
			END_IF
		44:
(*Check RSV close*)
			IF (  DI_0.Bits.RSV_Close =TRUE) THEN		(*RSV open check*)
				 iDosingReadyState := iDosingReadyState+1;
				iDosingReadyCnt:=0;
			END_IF
			IF ( iDosingReadyCnt>  (stOpTime.RSV-1)* uliTick100ms) THEN		(*RSV open time check*)
				 iDosingReadyState := iDosingReadyState+1;
				 iDosingReadyCnt:=0;
			END_IF

		45:
(*Set RTV 0%*)
			RTV.CmdPositionAuto :=0.0;
			IF ( iDosingReadyCnt> 1* uliTick100ms) THEN
				 iDosingReadyState := iDosingReadyState+1;
				 iDosingReadyCnt:=0;
			END_IF
		46:
(*Check RTV 0%*)
			iStatusActive.Bits.DosingRunningActive:=0;
			IF ( iDosingReadyCnt>  (stOpTime.RTV-1)* uliTick100ms) THEN
				 iDosingReadyState := iDosingReadyState+1;
				 iDosingReadyCnt:=0;
			END_IF
			IF ( ABS( LP.RTV_Feedback.PV - LP.RTV_Setpoint.PV )<10.0) THEN
				 iDosingReadyState := iDosingReadyState+1;
				 iDosingReadyCnt:=0;
			END_IF
		47:	   iStatus.Data:= stVenting;
				iStatusActive.Bits.DosingRunningActive:=0;
			IF ( bQuickDosingStop =1) THEN
				 iDosingReadyState :=0;
				 iDosingReadyCnt:=0;
				 iVentingState :=0;
				 iVentingCnt:=0;
			 	 MainStatus := stVenting;
				 bQuickDosingStop:=0;  (*Modified at 2019.01.29  added for dosing stop  *)
			ELSE
				IF ( iFlushingEnable =0) OR ( ercs.iEngageSCR=0) THEN
					 iDosingReadyState :=0;
					 iDosingReadyCnt:=0;
					 iUreaInjectionState :=0;
					 iUreaInjectionCnt :=0;
					 iVentingState :=0;
					 iVentingCnt:=0;
					 iSealingState:=0;
					 iSealingCnt:=0; 
				 	 MainStatus := stVenting;
				END_IF;
			END_IF;

	END_CASE

IF(iDosingReadyState >47)THEN
	iDosingReadyState:=47;
END_IF




END_PROGRAM