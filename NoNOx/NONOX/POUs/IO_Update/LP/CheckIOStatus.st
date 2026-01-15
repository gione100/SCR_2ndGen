PROGRAM CheckIOStatus
(* $Id: CheckIOStatus.pou 2018-01-09 06:56:52Z hhi\yb.Kim $

Description: Check Input value and conversion to real scale *)
VAR

	udc_TempMean:HAI_Alarm;  (*  UDC inlet Temp alarm check *)
	AL_SupplyUreaInletPDS:UINT;
	AL_TDelay_SupplyUreaInletPDS:UINT:=2;
	UDCtemp_mean_hi_timedelay:UINT:=0;
	UnsuppressedSupplyUreaInletPDS:UINT:=0;
	Unsuppressed_TDelay_SupplyUreaInletPDS: UINT:=60;
	PosValve_Check_RTV:POSVALVE_CHECK_FB_Goback0;(*  Position valve status check *)
	PosValve_Check_EGB_BV:POSVALVE_CHECK_FB_Goback100;(*  Position valve status check *)
	PosValve_Check_BSV:POSVALVE_CHECK_FB_Goback0;(*  Position valve status check *)
	iBlowCommonAlarmCnt:UINT:=0; (* Blower alarm count  *)
	iCnt:UINT:=0;  (* cnt for loop *)
 	rTestLoad:REAL:=0.0;  (* tmp variable for calculation to Flowrate with engine load  *)
	rRowDensity:REAL:=0.0; (* tmp param for calculation to massflowrate  *)
	MassFlowRateTmp2:REAL;  (* tmp param to calculate the mass flowrate *)
	MeanMassFlowRate2:REAL; (* tmp param to calculate the mass flowrate *)
	rFMRangeMean:MEAN_REAL;
	rMassFlowRateMean:MEAN_REAL;
	rMassFlowRateMean2:MEAN_REAL;  (* tmp param to calculate the mass flowrate *)
	rUDCTempMean:MEAN_REAL;
	(*	// ai mean process  *)
(*	aiReducingAgentSetpointMean:MEAN_AI; *)
	aiReducingAgentSetpointMean:MEAN_REAL;
	aiChamberInletTempMean:MEAN_REAL;
	aiChamberOutletTempMean:MEAN_REAL;
	aiUDCInletTemp1Mean:MEAN_REAL;
	aiUDCInletTemp2Mean:MEAN_REAL;
	aiUDCInletTemp3Mean:MEAN_REAL;
	aiUDCOutletTempMean:MEAN_REAL;
	aiMainEngineLoadMean:MEAN_REAL;
	aiBurnerTEMPMean:MEAN_REAL; 
	aiBurnerFOMean:MEAN_REAL;
	aiBlowSpeedMean:MEAN_REAL;
 	aiEGGasTEMPMean:MEAN_REAL;
	aiFM4EGGasMean:MEAN_REAL;
	aiDosingFloMeterMean:MEAN_REAL;
 	aiNoxValue2Mean:MEAN_REAL;
	aiPDT4RBVMean:MEAN_REAL;
	LIMassFlowRateTarget:LinearInterpolation; (* Linear Interpolation FB *)
	rUDCTempTmp:REAL;
	rUDCTempOut:REAL;
	rQmassflow:REAL:=0.0;  (* Mass Flowrate calculation parameter  *)
	rArea4Pipe:REAL:=0.0;(* Mass Flowrate calculation parameter  *)
	rArea4Orifis:REAL:=0.0;(* Mass Flowrate calculation parameter  *)
	rRootsquare1:REAL:=0.0;(* Mass Flowrate calculation parameter  *)
	rRootsquare2:REAL:=0.0;(* Mass Flowrate calculation parameter  *)
	rRootsquare3:REAL:=0.0;(* Mass Flowrate calculation parameter  *)
(*	rDifference:REAL:=0.0; *)(* Mass Flowrate calculation parameter  *)
 	sel2of3: SEL2_OF_3;
	iCntReset_delay:UINT:=0;
	First_UDCInlet_deviation: UINT;
	First_UDCInlet_SF:UINT;
	Second_UDCInlet_deviation: UINT;
	Second_UDCInlet_SF:UINT;
	cntDeviationAlarm: UINT;
	SF_flag1 : BOOL;
	SF_flag2 : BOOL;
	SF_flag3 : BOOL;
	test1:INT:=0;
	flow_avg : FT_AVG;
	flow_avg_num:INT:=256;
	rRootsquare4 : REAL;
	value1: REAL;
	value2: REAL;
	deviation_number: INT;
	UDCinlet1_HI_TOF: UINT;
	UDCinlet1_HH_TOF: UINT;
	UDCinlet2_HI_TOF: UINT;
	UDCinlet2_HH_TOF: UINT;
	UDCinlet3_HI_TOF: UINT;
	UDCinlet3_HH_TOF: UINT;
	test2:INT:=0;
	firsttest2: INT:=0;
	secondtest2: INT:=0;
	thirdtest2: INT:=0;
	UDCinlet1_suppress_status:BOOL;
	testrest: INT;
	flowrate_multiplex:INT:=1;
	Value_D: REAL;
	Value_beta: REAL;
	Value_A_2: REAL;
	Value_alpha: REAL;
	Value_beta2: REAL;
	Value_d2: REAL;
	Value_A_1: REAL;
	Value_A_3: REAL;
	Value_A_4: REAL;
	Value_E: REAL;
	Value_Q_1: REAL;
	Value_Q_m: REAL;
	test: REAL;
	debug_number_count: UINT;

END_VAR
iCnt:=iCnt+1;

(* ------------------------------------------------------------------------------------------------------------------------------------ *)
(* // first boot on, initiate inhibit param for sensor alarm  																			*)
IF ( fFirstRun) THEN
	IF ( LP.Dosing_Urea_Inlet_Sol_VV.VAL =0) THEN
		LP.Dosing_Air_Outlet_PT.ENA_SP:= 1;
(*		aiDosingAirOutletPT.flag.Bits.fSuppress:=1; *)
	END_IF;

	 LP.Chamber_Inlet_Temp.ENA_SP := 1;
	 LP.Chamber_Outlet_Temp.ENA_SP := 0;
 	 CMN.Supply_Urea_Inlet_PT.ENA_SP:=  1;
	 CMN.Supply_Urea_Outlet_PT.ENA_SP:= 1;
	 CMN.Supply_Urea_Temp.ENA_SP:= 0;

 	 LP.Chamber_PDT.ENA_SP:= 1;
	 LP.Blower_Air_Inlet_PT.ENA_SP:= 1;

	 fFirstRun:=0;
	rFMRangeMean(bRst:=1);
	rMassFlowRateMean(bRst:=1);
	rMassFlowRateMean2(bRst:=1);
  
	rUDCTempMean(bRst:=1);

	aiReducingAgentSetpointMean(bRst:=1);
	aiChamberInletTempMean(bRst:=1);
	aiChamberOutletTempMean(bRst:=1);
	aiUDCInletTemp1Mean(bRst:=1);
	aiUDCInletTemp2Mean(bRst:=1);
	aiUDCInletTemp3Mean(bRst:=1);
	aiUDCOutletTempMean(bRst:=1);
	aiMainEngineLoadMean(bRst:=1);
	aiBurnerTEMPMean(bRst:=1);
	aiBurnerFOMean(bRst:=1);
	aiBlowSpeedMean(bRst:=1);
 	aiEGGasTEMPMean(bRst:=1);
	aiFM4EGGasMean(bRst:=1);
	aiPDT4RBVMean(bRst :=1);
	aiNoxValue2Mean(bRst :=1);
	aiDosingFloMeterMean(bRst :=1);

END_IF


	 manMode1.Bits.Suppply_Automode:= DI_3.Bits.SupplyPumpAutoManual;
(*
////////////////////////////////////////////////////////
//  DI value update for Burner, Blower interface check
*)
    blower.iRunning := DI_2.Bits.BlowerRunning;
    blower.iReady := DI_2.Bits.BlowerReady;

   (*
///////////////////////////////////////////////////////////////////////
// blower common alarm reset is added at 2017.07.10.  time delay 2 sec 
///////////////////////////////////////////////////////////////////////   *)
   IF ( DI_2.Bits.BlowerCommonAlarm=0) THEN (* // modified at 2018.01.12. for safety rule , N.O --> N.C   *)(*0= alarm*)
(*	    LP_BURNER.Blower_Reset.AV :=1; *)
	   iBlowCommonAlarmCnt :=iBlowCommonAlarmCnt+1;
	   IF (iBlowCommonAlarmCnt > 2*50) THEN (*20ms x*)
			 blower.iCommonAlarm :=NOT( DI_2.Bits.BlowerCommonAlarm);(* // modified at 2018.01.12. for safety rule , N.O --> N.C     *)
	   END_IF;
   ELSE
	    (* LP_BURNER.Blower_Reset.AV :=0;*)
	   	iBlowCommonAlarmCnt:=0;
   		 blower.iCommonAlarm :=0;
   END_IF;
 
    burner.iReady 		:= DI_2.Bits.BurnerReady;
    burner.iCommonAlarm :=NOT( DI_2.Bits.BurnerCommonAlarm);(* // modified at 2018.01.12. for safety rule , N.O --> N.C   *)
    burner.iRunning 	:= DI_2.Bits.BurnerRunning;
    burner.iMinorAlarm 	:= NOT(DI_2.Bits.BurnerMinorAlarm);
    blower.iMinorAlarm 	:= NOT(DI_2.Bits.BlowerMinorAlarm);


	 ams.iMERunning :=    DI_0.Bits.ME_Running;
	 ams.iLowSulfurSupplied := DI_0.Bits.LowSulfurSupplied;
	 ams.iRegenerationStart :=  DI_1.Bits.RegenerationStart;
	 ams.iStandbyHeatStart :=  DI_1.Bits.StandbyHeatStart;
	 ams.iRegenerationStop :=  DI_1.Bits.RegenerationStop;
	 ams.iStandbyHeatStop :=  DI_1.Bits.StandbyHeatStop;
	(* Urea Tank Level Low LowLow N.C. Normal Close *)
	
	 ams.iNO1UreaTankLevelLow :=NOT( DI_1.Bits.UreaTankLevelLow);
	 ams.iNO1UreaTankLevelLowLow :=NOT( DI_1.Bits.UreaTankLevelLowLow);
(*	 ams.iNO2UreaTankLevelLow :=NOT( DI_2.Bits.No2UreaTankLevelLow); *)
(*	 ams.iNO2UreaTankLevelLowLow :=NOT( DI_2.Bits.No2UreaTankLevelLowLow); *)


(* ///////////////////////////////////////////////////////////////////////////////
// AI input check , line faultsqu
// AI module #1    *)

(*  CheckSF(rInput:= BSV.iFeedbackPosition,rOutput=> BSV.iFeedbackPosition);   *)
(*  CheckSF(rInput:= RTV.iFeedbackPosition,rOutput=> RTV.iFeedbackPosition);  *)


(* IF ( stControlParam.Bits.WithEGB=1) THEN *)
(*	CheckSF(rInput:= EGB_BV.iFeedbackPosition,rOutput=> EGB_BV.iFeedbackPosition);   *)
(* END_IF; *)

(*  CheckSF(rInput:= aiPDT4RTV,rOutput=> aiPDT4RTV);  						  *)
(*  CheckSF(rInput:= aiSupplyUreaInletPT,rOutput=> aiSupplyUreaInletPT);  	  *)
 
(*  CheckSF(rInput:= aiSupplyUreaOutletPT,rOutput=> aiSupplyUreaOutletPT);  	  *)
(*  CheckSF(rInput:= aiBlowerPT,rOutput=> aiBlowerPT); 						  *)
(*  CheckSF(rInput:= aiDosingUreaOutletPT,rOutput=> aiDosingUreaOutletPT);  	  *)

(* IF ( uiShipNo>2) THEN *)
(*	CheckSF(rInput:= aiDosingUreaInletPT,rOutput=> aiDosingUreaInletPT);  	  *)
(* END_IF;  *)

(*  CheckSF(rInput:= aiDosingAirInletPT,rOutput=> aiDosingAirInletPT);		  *)
(*  CheckSF(rInput:= aiDosingAirOutletPT,rOutput=> aiDosingAirOutletPT);		  *)
 
(*  CheckSF(rInput:= aiChamberInletTemp,rOutput=> aiChamberInletTemp);		  *)
  aiChamberInletTempMean(rInput:= LP.Chamber_Inlet_Temp.PV,bRst:=0,rOutput=>  LP.Chamber_Inlet_Temp.PV);
LP.Chamber_Inlet_Temp.PV := ROUND(LP.Chamber_Inlet_Temp.PV,0);
(*  CheckSF(rInput:= aiChamberOutletTemp,rOutput=> aiChamberOutletTemp);		  *)
 aiChamberOutletTempMean(rInput:= LP.Chamber_Outlet_Temp.PV,bRst:=0,rOutput=> LP.Chamber_Outlet_Temp.PV);
 LP.Chamber_Outlet_Temp.PV := ROUND(LP.Chamber_Outlet_Temp.PV,0);
(*  CheckSF(rInput:= aiChamberPDT,rOutput=> aiChamberPDT);					  *)
(*  CheckSF_RTD(rInput:= aiSupplyUreaTEMP,rOutput=> aiSupplyUreaTEMP);					 	 *)

(* // AI module #2  *)

(*   CheckSF(rInput:= aiUDCInletTemp1,rOutput=> aiUDCInletTemp1); 			  *)
  aiUDCInletTemp1Mean(rInput:= LP_UDC.Temp_For_Udc_Inlet_1.PV,bRst:=0,rOutput=> LP_UDC.Temp_For_Udc_Inlet_1.PV);
 LP_UDC.Temp_For_Udc_Inlet_1.PV := ROUND(LP_UDC.Temp_For_Udc_Inlet_1.PV,0);
(*   CheckSF(rInput:= aiUDCInletTemp2,rOutput=> aiUDCInletTemp2);			  *)
  aiUDCInletTemp2Mean(rInput:= LP_UDC.Temp_For_Udc_Inlet_2.PV,bRst:=0,rOutput=> LP_UDC.Temp_For_Udc_Inlet_2.PV);
 LP_UDC.Temp_For_Udc_Inlet_2.PV := ROUND(LP_UDC.Temp_For_Udc_Inlet_2.PV,0);
(*   CheckSF(rInput:= aiUDCInletTemp3,rOutput=> aiUDCInletTemp3);			  *)
  aiUDCInletTemp3Mean(rInput:= LP_UDC.Temp_For_Udc_Inlet_3.PV,bRst:=0,rOutput=> LP_UDC.Temp_For_Udc_Inlet_3.PV);
 LP_UDC.Temp_For_Udc_Inlet_3.PV := ROUND(LP_UDC.Temp_For_Udc_Inlet_3.PV,0);
(*   CheckSF(rInput:= aiUDCOutletTemp,rOutput=> aiUDCOutletTemp);			  *)
  aiUDCOutletTempMean(rInput:= LP_UDC.Temp_For_Udc_Outlet.PV,bRst:=0,rOutput=> LP_UDC.Temp_For_Udc_Outlet.PV);
 LP_UDC.Temp_For_Udc_Outlet.PV := ROUND(LP_UDC.Temp_For_Udc_Outlet.PV,0);
  
(*  // Kalman(rIn:= aiUDCInletTemp1,rOut=> aiUDCInletTemp1); *)
(*   CheckSF(rInput:= aiUDCPDT,rOutput=> aiUDCPDT);							  *)

(*
////////////////////////////////////////////////////////////////////
  // caution !!!!!   the order is important !!!!!
  //  EG Gas Temp. calculation 
  ////////////////////////////////////////////////////////////////////
 *) 
(*   CheckSF(rInput:= aiEGGasTEMP ,rOutput=> aiEGGasTEMP );					  *)
  aiEGGasTEMPMean(rInput:= LP.Temperature_For_Exhaust_gas.PV,bRst:=0,rOutput=> LP.Temperature_For_Exhaust_gas.PV );
 LP.Temperature_For_Exhaust_gas.PV := ROUND(LP.Temperature_For_Exhaust_gas.PV,0);
(*  // rEGTEMPmean:= aiEGGasTEMP.rAIValue; *)

(* // EG Gas flowrate low value for sensor   *)
(*   CheckSF(rInput:= aiFM4EGGas,rOutput=> aiFM4EGGas);						  *)
  aiFM4EGGasMean(rInput:= LP.Flowmeter_For_Exhaust_gas.PV,bRst:=0,rOutput=> LP.Flowmeter_For_Exhaust_gas.PV);
 LP.Flowmeter_For_Exhaust_gas.PV := ROUND(LP.Flowmeter_For_Exhaust_gas.PV,1);
  (*
  /////////////////////////////////////////////////////////////////////
// Burner temp   *)
(*   CheckSF(rInput:= aiBurnerTEMP,rOutput=> aiBurnerTEMP);					  *)
  aiBurnerTEMPMean(rInput:= LP_BURNER.Burner_Feedback.PV,bRst:=0,rOutput=> LP_BURNER.Burner_Feedback.PV);
 LP_BURNER.Burner_Feedback.PV := ROUND(LP_BURNER.Burner_Feedback.PV,0);
 (*  //aiBurnerFORate  *) 
 (* IF ( stControlParam.Bits.BurnerFOEnable) THEN
(*   	  CheckSF(rInput:= aiBurnerFORate,rOutput=> aiBurnerFORate);					  *)
	  aiBurnerFOMean(rInput:= LP_BURNER.Burner_FO_Rate.PV,bRst:=0,rOutput=> LP_BURNER.Burner_FO_Rate.PV);
  END_IF;
*)
(* // Blower speed Hz  *)
(*   CheckSF(rInput:= aiBlowSpeed,rOutput=> aiBlowSpeed);					  *)
  aiBlowSpeedMean(rInput:= LP_BURNER.Blower_Feedback.PV,bRst:=0,rOutput=> LP_BURNER.Blower_Feedback.PV);
  LP_BURNER.Blower_Feedback.PV := ROUND(LP_BURNER.Blower_Feedback.PV,1);
(*   CheckSF(rInput:= aiMainEngineLoad,rOutput=> aiMainEngineLoad); 			  *)
  aiMainEngineLoadMean(rInput:= LP.Engine_Load.PV,bRst:=0,rOutput=>LP.Engine_Load.PV);
 LP.Engine_Load.PV := ROUND(LP.Engine_Load.PV,1);
(*   CheckSF(rInput:= aiPDT4RBV,rOutput=> aiPDT4RBV); 			  *)
  aiPDT4RBVMean(rInput:= LP.RBV_PDT.PV,bRst:=0,rOutput=> LP.RBV_PDT.PV);
LP.RBV_PDT.PV := ROUND(LP.RBV_PDT.PV,1);
(*   CheckSF(rInput:= aiReducingAgentSetpoint,rOutput=> aiReducingAgentSetpoint);  *)

(*   	IF (LP.Reducing_Agent_Setpoint.PV >=5.0) THEN *)
(*   IF ( aiReducingAgentSetpoint.rAIValue < stDosingReadyParam.rDosingSetpointMinLimit) THEN *)
IF ( LP.Reducing_Agent_Setpoint.PV < stDosingReadyParam.rDosingSetpointMinLimit) THEN
	   iStatusActive.Bits.DosingSetpointActive:=0;
  ELSE
		 iStatusActive.Bits.DosingSetpointActive:=1;
  END_IF

	aiReducingAgentSetpointMean(rInput:=  LP.Reducing_Agent_Setpoint.PV, bRst:=0,rOutput=> LP.Reducing_Agent_Setpoint.PV);
 LP.Reducing_Agent_Setpoint.PV := ROUND(LP.Reducing_Agent_Setpoint.PV,1);
(*    LP.Reducing_Agent_Setpoint.PV *)
(*  //bug fixed  *)
 
(*  	AinDosingFMCompare(rInput:= aiDosingFlowMeter,rIn:=  aiReducingAgentSetpoint.rAIValue); *)
(*  	 AinDosingFMCompare(rInput:= aiDosingFlowMeter,rIn:=  LP.Reducing_Agent_Setpoint.PV); *)


 	aiDosingFloMeterMean(rInput:=  LP.Dosing_Urea_Flowmeter.PV, bRst:=0,rOutput=> LP.Dosing_Urea_Flowmeter.PV);
  LP.Dosing_Urea_Flowmeter.PV := ROUND(LP.Dosing_Urea_Flowmeter.PV,1);


(* /////////////////////////////////////////////////////////////////////////
//  Only for Scheme A Test
  //aiNoxValue for Scheme A test    LP.Nox_Concentration *) 

(*   CheckSF(rInput:= aiNoxValue2,rOutput=> aiNoxValue2);					  *)
(*   aiNoxValue2Mean(rInput:= aiNoxValue2,bRst:=0,rOutput=> aiNoxValue2); *)
	IF (stControlparam.Bits.WithNOxSensor) THEN
  		aiNoxValue2Mean(rInput:= LP.Nox_Concentration.PV,bRst:=0,rOutput=> LP.Nox_Concentration.PV);
  	END_IF;
LP.Nox_Concentration.PV := ROUND(LP.Nox_Concentration.PV,1);
(*  udc inlet temp mean alarm check *)
sel2of3(
	IN1:= LP_UDC.Temp_For_Udc_Inlet_1.PV,
	IN2:= LP_UDC.Temp_For_Udc_Inlet_2.PV,
	IN3:= LP_UDC.Temp_For_Udc_Inlet_3.PV,
	D:= stStandbyHeatParam.rUDCinletTempMaxDeviation,
	Y=> ,
	W=> deviation_number,
	E=> );

udc_TempMean(IN:=LP_UDC.Temp_For_Udc_Inlet_Mean);

IF(LP.Reset.PV=1)THEN
		FOR debug_number_count:=1 TO 64 BY 1 DO
			LP_Dosing_Shutdown_Debug_Code[debug_number_count]:=FALSE;
		END_FOR
		LP.Reset.AV:=0;
		ioFault2.Bits.UDCInletTemp1DeviationAlarm := aUDC_Temp.fFault[1]:=0;
		ioFault2.Bits.UDCInletTemp2DeviationAlarm := aUDC_Temp.fFault[2]:=0;
		ioFault2.Bits.UDCInletTemp3DeviationAlarm := aUDC_Temp.fFault[3]:=0;
		ioFault2.Bits.UDCInletTempDeviationFaultAlarm := aUDC_Temp.fFault[4]:=0;
		First_UDCInlet_deviation:=0;
		First_UDCInlet_SF:=0;
		Second_UDCInlet_deviation:=0;
		Second_UDCInlet_SF:=0;
		(*ioFault2.Bits.bsootfire:= aUDC_Temp.fFault[5]:=0;*)

END_IF


(*Case No Deviation Alarm*)
IF((ioFault2.Bits.UDCInletTemp1DeviationAlarm=0
	AND ioFault2.Bits.UDCInletTemp2DeviationAlarm=0
	AND ioFault2.Bits.UDCInletTemp3DeviationAlarm=0)
	AND(LP_UDC.Temp_For_Udc_Inlet_1.SF=0
	AND LP_UDC.Temp_For_Udc_Inlet_2.SF=0
	AND LP_UDC.Temp_For_Udc_Inlet_3.SF=0))THEN
		IF(lp_burner.Burner_Running.PV=1)THEN
			LP_UDC.Temp_For_Udc_Inlet_1.ENA_SP:=0;
			LP_UDC.Temp_For_Udc_Inlet_2.ENA_SP:=0;
			LP_UDC.Temp_For_Udc_Inlet_3.ENA_SP:=0;
		END_IF
		First_UDCInlet_deviation:=0;
		First_UDCInlet_SF:=0;
		Second_UDCInlet_deviation:=0;
		Second_UDCInlet_SF:=0;
		LP_UDC.Temp_For_Udc_Inlet_Mean.VAL :=aiUDCinletTempMean:=(LP_UDC.Temp_For_Udc_Inlet_1.PV+LP_UDC.Temp_For_Udc_Inlet_2.PV+LP_UDC.Temp_For_Udc_Inlet_3.PV)/3;

END_IF

IF(First_UDCInlet_deviation=0 AND First_UDCInlet_SF=0)THEN
		IF(LP_UDC.Temp_For_Udc_Inlet_1.SF=1 AND sel2of3.W=0)THEN
test1 := 1; (*kim*)
			First_UDCInlet_SF:=1;
			ioFault2.Bits.UDCInletTemp1DeviationAlarm := aUDC_Temp.fFault[1]:= 0;
		ELSIF(LP_UDC.Temp_For_Udc_Inlet_2.SF=1AND sel2of3.W=0)THEN
test1 := 2; (*kim*)
			First_UDCInlet_SF:=2;
				ioFault2.Data.7:= ioFault2.Bits.UDCInletTemp2DeviationAlarm := aUDC_Temp.fFault[2]:= 0;
		ELSIF(LP_UDC.Temp_For_Udc_Inlet_3.SF=1AND sel2of3.W=0)THEN
test1 := 3; (*kim*)
			First_UDCInlet_SF:=3;
				ioFault2.Data.8:= ioFault2.Bits.UDCInletTemp3DeviationAlarm := aUDC_Temp.fFault[3]:= 0;

		ELSIF ( sel2of3.W =1 AND LP_UDC.Temp_For_Udc_Inlet_1.SF=0 AND
				LP_UDC.Temp_For_Udc_Inlet_2.SF=0 AND LP_UDC.Temp_For_Udc_Inlet_3.SF=0
		) THEN
		   	IF ( LP_UDC.Temp_For_Udc_Inlet_1.ENA_SF = 1) THEN
test1 := 4; (*kim*)
				First_UDCInlet_deviation:=1;
				ioFault2.Bits.UDCInletTemp1DeviationAlarm := aUDC_Temp.fFault[1]:= 1;
			END_IF
		ELSIF( sel2of3.W =2 AND LP_UDC.Temp_For_Udc_Inlet_1.SF=0 AND
				LP_UDC.Temp_For_Udc_Inlet_2.SF=0 AND LP_UDC.Temp_For_Udc_Inlet_3.SF=0
			) THEN
		    IF (LP_UDC.Temp_For_Udc_Inlet_2.ENA_SF = 1) THEN
test1 := 5; (*kim*)
				First_UDCInlet_deviation:=2;
				ioFault2.Data.7:= ioFault2.Bits.UDCInletTemp2DeviationAlarm := aUDC_Temp.fFault[2]:= 1;
			END_IF
		ELSIF( sel2of3.W =3 AND LP_UDC.Temp_For_Udc_Inlet_1.SF=0 AND
				LP_UDC.Temp_For_Udc_Inlet_2.SF=0 AND LP_UDC.Temp_For_Udc_Inlet_3.SF=0
			) THEN
		    IF ( LP_UDC.Temp_For_Udc_Inlet_3.ENA_SF = 1) THEN
test1 := 6; (*kim*)
				First_UDCInlet_deviation:=3;
				ioFault2.Data.8:= ioFault2.Bits.UDCInletTemp3DeviationAlarm := aUDC_Temp.fFault[3]:= 1;
			END_IF

		END_IF
END_IF

	gbtestmode;

CASE  First_UDCInlet_deviation OF

1: (*first UDC inlet 1 deviation alarm*)
		(*	UDCinlet1_suppress_status:=1;
			LP_UDC.Temp_For_Udc_Inlet_1.ENA_SP:=UDCinlet1_suppress_status;
			LP_UDC.Temp_For_Udc_Inlet_2.ENA_SP:=0;
			LP_UDC.Temp_For_Udc_Inlet_3.ENA_SP:=0;*)
			LP_UDC.Temp_For_Udc_Inlet_Mean.VAL :=aiUDCinletTempMean:=(LP_UDC.Temp_For_Udc_Inlet_2.PV+LP_UDC.Temp_For_Udc_Inlet_3.PV)/2;
firsttest2 := 1; (*kim*)
		(*Second alarm*)
		IF(LP_UDC.Temp_For_Udc_Inlet_2.SF=1 AND LP_UDC.Temp_For_Udc_Inlet_3.SF=0)THEN
secondtest2 := 1; (*kim*)
			Second_UDCInlet_SF:=2;
		(*	LP_UDC.Temp_For_Udc_Inlet_2.ENA_SP:=1;
			LP_UDC.Temp_For_Udc_Inlet_3.ENA_SP:=0;*)
			LP_UDC.Temp_For_Udc_Inlet_Mean.VAL :=aiUDCinletTempMean:=LP_UDC.Temp_For_Udc_Inlet_3.PV;
			ioFault2.Data.12:= ioFault2.Bits.UDCInletTempDeviationFaultAlarm := aUDC_Temp.fFault[4]:=1;
		ELSIF( LP_UDC.Temp_For_Udc_Inlet_3.SF=1 AND LP_UDC.Temp_For_Udc_Inlet_2.SF=0)THEN
secondtest2 := 2; (*kim*)
			Second_UDCInlet_SF:=3;
			(*LP_UDC.Temp_For_Udc_Inlet_3.ENA_SP:=1;
			LP_UDC.Temp_For_Udc_Inlet_2.ENA_SP:=0;*)
			LP_UDC.Temp_For_Udc_Inlet_Mean.VAL :=aiUDCinletTempMean:=LP_UDC.Temp_For_Udc_Inlet_2.PV;
			ioFault2.Data.12:= ioFault2.Bits.UDCInletTempDeviationFaultAlarm := aUDC_Temp.fFault[4]:=1;
		ELSIF(LP_UDC.Temp_For_Udc_Inlet_2.SF=0 AND  LP_UDC.Temp_For_Udc_Inlet_3.SF=0 AND
			 (LP_UDC.Temp_For_Udc_Inlet_2.PV-LP_UDC.Temp_For_Udc_Inlet_3.PV >stStandbyHeatParam.rUDCinletTempMaxDeviation
			OR LP_UDC.Temp_For_Udc_Inlet_3.PV-LP_UDC.Temp_For_Udc_Inlet_2.PV >stStandbyHeatParam.rUDCinletTempMaxDeviation))THEN
			Second_UDCInlet_deviation:=23;
			LP_UDC.Temp_For_Udc_Inlet_3.ENA_SP:=0;
			LP_UDC.Temp_For_Udc_Inlet_2.ENA_SP:=0;
secondtest2 := 3; (*kim*)
(*			ioFault2.Bits.UDCInletTemp1DeviationAlarm := aUDC_Temp.fFault[1]:=1;*)
			ioFault2.Bits.UDCInletTemp2DeviationAlarm := aUDC_Temp.fFault[2]:=1;
			ioFault2.Bits.UDCInletTemp3DeviationAlarm := aUDC_Temp.fFault[3]:=1;
			LP_UDC.Temp_For_Udc_Inlet_Mean.VAL :=aiUDCinletTempMean:=(LP_UDC.Temp_For_Udc_Inlet_2.PV+LP_UDC.Temp_For_Udc_Inlet_3.PV)/2;
			ioFault2.Data.12:= ioFault2.Bits.UDCInletTempDeviationFaultAlarm := aUDC_Temp.fFault[4]:=1;
		END_IF

		(*Third alarm*)(*2,3 temp sensor*)
		(*IF(Second_UDCInlet_SF=2 AND LP_UDC.Temp_For_Udc_Inlet_3.PV>LP_UDC.Temp_For_Udc_Inlet_3.VHI)THEN
			 (*UDCinlet1_HI_TOF(IN:= LP.Dosing_Urea_Inlet_Sol_VV.PV  ,PT:=T#60S);
			IF(UDCinlet1_HI_TOF.Q)THEN*)
				LP_UDC.Temp_For_Udc_Inlet_3.HI:=1;
					IF(LP_UDC.Temp_For_Udc_Inlet_3.PV>LP_UDC.Temp_For_Udc_Inlet_3.VHH)THEN
						LP_UDC.Temp_For_Udc_Inlet_3.HH:=1;
					END_IF
		ELSIF(Second_UDCInlet_SF=3 AND LP_UDC.Temp_For_Udc_Inlet_2.PV>LP_UDC.Temp_For_Udc_Inlet_2.VHI)THEN
			LP_UDC.Temp_For_Udc_Inlet_2.HI:=1;
			IF(LP_UDC.Temp_For_Udc_Inlet_2.PV>LP_UDC.Temp_For_Udc_Inlet_2.VHH)THEN
				LP_UDC.Temp_For_Udc_Inlet_2.HH:=1;
			END_IF
		ELSIF( *)
		IF(
			(Second_UDCInlet_SF=2 AND LP_UDC.Temp_For_Udc_Inlet_3.SF=1)OR
			(Second_UDCInlet_SF=3 AND LP_UDC.Temp_For_Udc_Inlet_2.SF=1 )OR
			(Second_UDCInlet_deviation=23 AND LP_UDC.Temp_For_Udc_Inlet_3.SF=1 )OR
			(Second_UDCInlet_deviation=23 AND LP_UDC.Temp_For_Udc_Inlet_2.SF=1 )
		)THEN
thirdtest2 := 1; (*kim*)

			ioFault2.Data.12:= ioFault2.Bits.UDCInletTempDeviationFaultAlarm := aUDC_Temp.fFault[4]:=1;
		END_IF

2:	(*Case popup First Temp 2 Deviation Alarm*)
			(*LP_UDC.Temp_For_Udc_Inlet_1.ENA_SP:=0;
			LP_UDC.Temp_For_Udc_Inlet_2.ENA_SP:=1;
			LP_UDC.Temp_For_Udc_Inlet_3.ENA_SP:=0;*)
			LP_UDC.Temp_For_Udc_Inlet_Mean.VAL :=aiUDCinletTempMean:=(LP_UDC.Temp_For_Udc_Inlet_1.PV+LP_UDC.Temp_For_Udc_Inlet_3.PV)/2;
firsttest2 := 2; (*kim*)
	(*Second alarm*)
		IF(LP_UDC.Temp_For_Udc_Inlet_1.SF=1 AND  LP_UDC.Temp_For_Udc_Inlet_3.SF=0)THEN
secondtest2 := 1; (*kim*)
			Second_UDCInlet_SF:=1;
			(*LP_UDC.Temp_For_Udc_Inlet_3.ENA_SP:=0;
			LP_UDC.Temp_For_Udc_Inlet_1.ENA_SP:=1;*)
(*			rUDCTempMean(rInput:=(LP_UDC.Temp_For_Udc_Inlet_3.PV),bRst:=0,rOutput=>rUDCTempOut);*)
			LP_UDC.Temp_For_Udc_Inlet_Mean.VAL :=aiUDCinletTempMean:=LP_UDC.Temp_For_Udc_Inlet_3.PV;
			ioFault2.Data.12:= ioFault2.Bits.UDCInletTempDeviationFaultAlarm := aUDC_Temp.fFault[4]:=1;
			LP_Dosing_Shutdown_Debug_Code[48]:=TRUE;
		ELSIF( LP_UDC.Temp_For_Udc_Inlet_3.SF=1 AND LP_UDC.Temp_For_Udc_Inlet_1.SF=0)THEN
secondtest2 := 2; (*kim*)
			Second_UDCInlet_SF:=3;
			(*LP_UDC.Temp_For_Udc_Inlet_3.ENA_SP:=1;
			LP_UDC.Temp_For_Udc_Inlet_1.ENA_SP:=0;*)
	(*		rUDCTempMean(rInput:=(LP_UDC.Temp_For_Udc_Inlet_2.PV),bRst:=0,rOutput=>rUDCTempOut);*)
			LP_UDC.Temp_For_Udc_Inlet_Mean.VAL :=aiUDCinletTempMean:=LP_UDC.Temp_For_Udc_Inlet_1.PV;
			ioFault2.Data.12:= ioFault2.Bits.UDCInletTempDeviationFaultAlarm := aUDC_Temp.fFault[4]:=1;
			LP_Dosing_Shutdown_Debug_Code[49]:=TRUE;
		ELSIF(LP_UDC.Temp_For_Udc_Inlet_1.SF=0 AND  LP_UDC.Temp_For_Udc_Inlet_3.SF=0 AND
			 LP_UDC.Temp_For_Udc_Inlet_3.PV-LP_UDC.Temp_For_Udc_Inlet_1.PV >stStandbyHeatParam.rUDCinletTempMaxDeviation
			OR LP_UDC.Temp_For_Udc_Inlet_1.PV-LP_UDC.Temp_For_Udc_Inlet_3.PV >stStandbyHeatParam.rUDCinletTempMaxDeviation)THEN
			Second_UDCInlet_deviation:=13;
secondtest2 := 3; (*kim*)
			ioFault2.Bits.UDCInletTemp1DeviationAlarm := aUDC_Temp.fFault[1]:=1;
(*			ioFault2.Bits.UDCInletTemp2DeviationAlarm := aUDC_Temp.fFault[2]:=1;*)
			ioFault2.Bits.UDCInletTemp3DeviationAlarm := aUDC_Temp.fFault[3]:=1;
			LP_UDC.Temp_For_Udc_Inlet_3.ENA_SP:=0;
			LP_UDC.Temp_For_Udc_Inlet_3.ENA_SP:=0;
			LP_Dosing_Shutdown_Debug_Code[50]:=TRUE;
			LP_UDC.Temp_For_Udc_Inlet_Mean.VAL :=aiUDCinletTempMean:=(LP_UDC.Temp_For_Udc_Inlet_1.PV+LP_UDC.Temp_For_Udc_Inlet_3.PV)/2;
			ioFault2.Data.12:= ioFault2.Bits.UDCInletTempDeviationFaultAlarm := aUDC_Temp.fFault[4]:=1;
		END_IF

			(*Third alarm*)(*1,3 temp sensor*)

		(*IF(Second_UDCInlet_SF=1 AND LP_UDC.Temp_For_Udc_Inlet_3.PV>LP_UDC.Temp_For_Udc_Inlet_3.VHI)THEN
			LP_UDC.Temp_For_Udc_Inlet_3.HI:=1;
			IF(LP_UDC.Temp_For_Udc_Inlet_3.PV>LP_UDC.Temp_For_Udc_Inlet_3.VHH)THEN
				LP_UDC.Temp_For_Udc_Inlet_3.HH:=1;

			END_IF
		ELSIF(Second_UDCInlet_SF=3 AND LP_UDC.Temp_For_Udc_Inlet_1.PV>LP_UDC.Temp_For_Udc_Inlet_1.VHI)THEN
			LP_UDC.Temp_For_Udc_Inlet_1.HI:=1;
			IF(LP_UDC.Temp_For_Udc_Inlet_1.PV>LP_UDC.Temp_For_Udc_Inlet_1.VHH)THEN
				LP_UDC.Temp_For_Udc_Inlet_1.HH:=1;

			END_IF
		ELSIF( *)
		IF(
			(Second_UDCInlet_SF=1 AND LP_UDC.Temp_For_Udc_Inlet_3.SF=1)OR
			(Second_UDCInlet_SF=3 AND LP_UDC.Temp_For_Udc_Inlet_1.SF=1 )OR
			(Second_UDCInlet_deviation=13 AND LP_UDC.Temp_For_Udc_Inlet_1.SF=1 )OR
			(Second_UDCInlet_deviation=13 AND LP_UDC.Temp_For_Udc_Inlet_3.SF=1 )
		)THEN

			ioFault2.Data.12:= ioFault2.Bits.UDCInletTempDeviationFaultAlarm := aUDC_Temp.fFault[4]:=1;
thirdtest2 := 2; (*kim*)
		END_IF
3:	(*Case popup First Temp 3 Deviation Alarm*)
			(*LP_UDC.Temp_For_Udc_Inlet_1.ENA_SP:=0;
			LP_UDC.Temp_For_Udc_Inlet_2.ENA_SP:=0;
			LP_UDC.Temp_For_Udc_Inlet_3.ENA_SP:=1;*)
			LP_UDC.Temp_For_Udc_Inlet_Mean.VAL :=aiUDCinletTempMean:=(LP_UDC.Temp_For_Udc_Inlet_1.PV+LP_UDC.Temp_For_Udc_Inlet_2.PV)/2;
firsttest2 := 3; (*kim*)
		(*Second alarm*)
		IF(LP_UDC.Temp_For_Udc_Inlet_1.SF=1 AND LP_UDC.Temp_For_Udc_Inlet_2.SF=0)THEN
			Second_UDCInlet_SF:=1;
secondtest2 := 1; (*kim*)
			(*LP_UDC.Temp_For_Udc_Inlet_1.ENA_SP:=1;
			LP_UDC.Temp_For_Udc_Inlet_2.ENA_SP:=0;*)
(*			rUDCTempMean(rInput:=(LP_UDC.Temp_For_Udc_Inlet_3.PV),bRst:=0,rOutput=>rUDCTempOut);*)
			LP_UDC.Temp_For_Udc_Inlet_Mean.VAL :=aiUDCinletTempMean:=LP_UDC.Temp_For_Udc_Inlet_2.PV;
			ioFault2.Data.12:= ioFault2.Bits.UDCInletTempDeviationFaultAlarm := aUDC_Temp.fFault[4]:=1;
		ELSIF( LP_UDC.Temp_For_Udc_Inlet_2.SF=1 AND LP_UDC.Temp_For_Udc_Inlet_1.SF=0 )THEN
		(*	LP_UDC.Temp_For_Udc_Inlet_2.ENA_SP:=1;
			LP_UDC.Temp_For_Udc_Inlet_1.ENA_SP:=0;*)
secondtest2 := 2; (*kim*)
			Second_UDCInlet_SF:=2;
	(*		rUDCTempMean(rInput:=(LP_UDC.Temp_For_Udc_Inlet_2.PV),bRst:=0,rOutput=>rUDCTempOut);*)
			LP_UDC.Temp_For_Udc_Inlet_Mean.VAL :=aiUDCinletTempMean:=LP_UDC.Temp_For_Udc_Inlet_1.PV;
			ioFault2.Data.12:= ioFault2.Bits.UDCInletTempDeviationFaultAlarm := aUDC_Temp.fFault[4]:=1;
		ELSIF(LP_UDC.Temp_For_Udc_Inlet_2.SF=0 AND  LP_UDC.Temp_For_Udc_Inlet_1.SF=0 AND
			 LP_UDC.Temp_For_Udc_Inlet_1.PV-LP_UDC.Temp_For_Udc_Inlet_2.PV >stStandbyHeatParam.rUDCinletTempMaxDeviation
			OR LP_UDC.Temp_For_Udc_Inlet_2.PV-LP_UDC.Temp_For_Udc_Inlet_1.PV >stStandbyHeatParam.rUDCinletTempMaxDeviation)THEN
			Second_UDCInlet_deviation:=12;
			LP_UDC.Temp_For_Udc_Inlet_1.ENA_SP:=0;
			LP_UDC.Temp_For_Udc_Inlet_2.ENA_SP:=0;
secondtest2 := 3; (*kim*)
			ioFault2.Bits.UDCInletTemp1DeviationAlarm := aUDC_Temp.fFault[1]:=1;
			ioFault2.Bits.UDCInletTemp2DeviationAlarm := aUDC_Temp.fFault[2]:=1;
(*			ioFault2.Bits.UDCInletTemp3DeviationAlarm := aUDC_Temp.fFault[3]:=1;*)
			LP_UDC.Temp_For_Udc_Inlet_Mean.VAL :=aiUDCinletTempMean:=(LP_UDC.Temp_For_Udc_Inlet_1.PV+LP_UDC.Temp_For_Udc_Inlet_2.PV)/2;
			ioFault2.Data.12:= ioFault2.Bits.UDCInletTempDeviationFaultAlarm := aUDC_Temp.fFault[4]:=1;
		END_IF

			(*Third alarm*)(*1,2 temp sensor*)
		(*IF(Second_UDCInlet_SF=1 AND LP_UDC.Temp_For_Udc_Inlet_2.PV>LP_UDC.Temp_For_Udc_Inlet_2.VHI)THEN
			LP_UDC.Temp_For_Udc_Inlet_2.HI:=1;
			IF(LP_UDC.Temp_For_Udc_Inlet_2.PV>LP_UDC.Temp_For_Udc_Inlet_2.VHH)THEN
				LP_UDC.Temp_For_Udc_Inlet_2.HH:=1;

			END_IF
		ELSIF(Second_UDCInlet_SF=2 AND LP_UDC.Temp_For_Udc_Inlet_1.PV>LP_UDC.Temp_For_Udc_Inlet_1.VHI)THEN
			LP_UDC.Temp_For_Udc_Inlet_1.HI:=1;
			IF(LP_UDC.Temp_For_Udc_Inlet_1.PV>LP_UDC.Temp_For_Udc_Inlet_1.VHH)THEN
				LP_UDC.Temp_For_Udc_Inlet_1.HH:=1;

			END_IF
		ELSIF( *)
		IF(
			(Second_UDCInlet_SF=1 AND LP_UDC.Temp_For_Udc_Inlet_2.SF=1)OR
			(Second_UDCInlet_SF=2 AND LP_UDC.Temp_For_Udc_Inlet_1.SF=1 )OR
			(Second_UDCInlet_deviation=12 AND LP_UDC.Temp_For_Udc_Inlet_1.SF=1 )OR
			(Second_UDCInlet_deviation=12 AND LP_UDC.Temp_For_Udc_Inlet_2.SF=1 )
		)THEN
thirdtest2 := 3; (*kim*)

			ioFault2.Data.12:= ioFault2.Bits.UDCInletTempDeviationFaultAlarm := aUDC_Temp.fFault[4]:=1;
		END_IF
END_CASE

CASE  First_UDCInlet_SF OF

1: (*first UDC inlet 1 SF alarm*)
			LP_UDC.Temp_For_Udc_Inlet_1.ENA_SP:=1;
			LP_UDC.Temp_For_Udc_Inlet_2.ENA_SP:=0;
			LP_UDC.Temp_For_Udc_Inlet_3.ENA_SP:=0;
			LP_UDC.Temp_For_Udc_Inlet_Mean.VAL :=aiUDCinletTempMean:=(LP_UDC.Temp_For_Udc_Inlet_2.PV+LP_UDC.Temp_For_Udc_Inlet_3.PV)/2;

		(*Second alarm*)
		IF(LP_UDC.Temp_For_Udc_Inlet_2.SF=1 AND  LP_UDC.Temp_For_Udc_Inlet_3.SF=0 )THEN
			Second_UDCInlet_SF:=2;

(*			rUDCTempMean(rInput:=(LP_UDC.Temp_For_Udc_Inlet_3.PV),bRst:=0,rOutput=>rUDCTempOut);*)
			LP_UDC.Temp_For_Udc_Inlet_Mean.VAL :=aiUDCinletTempMean:=LP_UDC.Temp_For_Udc_Inlet_3.PV;
			ioFault2.Data.12:= ioFault2.Bits.UDCInletTempDeviationFaultAlarm := aUDC_Temp.fFault[4]:=1;
		ELSIF( LP_UDC.Temp_For_Udc_Inlet_3.SF=1 AND  LP_UDC.Temp_For_Udc_Inlet_2.SF=0 )THEN
			Second_UDCInlet_SF:=3;

	(*		rUDCTempMean(rInput:=(LP_UDC.Temp_For_Udc_Inlet_2.PV),bRst:=0,rOutput=>rUDCTempOut);*)
			LP_UDC.Temp_For_Udc_Inlet_Mean.VAL :=aiUDCinletTempMean:=LP_UDC.Temp_For_Udc_Inlet_2.PV;
			ioFault2.Data.12:= ioFault2.Bits.UDCInletTempDeviationFaultAlarm := aUDC_Temp.fFault[4]:=1;
		ELSIF(LP_UDC.Temp_For_Udc_Inlet_2.SF=0 AND  LP_UDC.Temp_For_Udc_Inlet_3.SF=0 AND
			 LP_UDC.Temp_For_Udc_Inlet_2.PV-LP_UDC.Temp_For_Udc_Inlet_3.PV >stStandbyHeatParam.rUDCinletTempMaxDeviation
			OR LP_UDC.Temp_For_Udc_Inlet_3.PV-LP_UDC.Temp_For_Udc_Inlet_2.PV >stStandbyHeatParam.rUDCinletTempMaxDeviation)THEN
			Second_UDCInlet_deviation:=23;

(*			ioFault2.Bits.UDCInletTemp1DeviationAlarm := aUDC_Temp.fFault[1]:=1;*)
			ioFault2.Bits.UDCInletTemp2DeviationAlarm := aUDC_Temp.fFault[2]:=1;
			ioFault2.Bits.UDCInletTemp3DeviationAlarm := aUDC_Temp.fFault[3]:=1;
			LP_UDC.Temp_For_Udc_Inlet_Mean.VAL :=aiUDCinletTempMean:=(LP_UDC.Temp_For_Udc_Inlet_2.PV+LP_UDC.Temp_For_Udc_Inlet_3.PV)/2;
			ioFault2.Data.12:= ioFault2.Bits.UDCInletTempDeviationFaultAlarm := aUDC_Temp.fFault[4]:=1;
		END_IF


		(*Third alarm*)(*2,3 temp sensor*)
	(*	IF(Second_UDCInlet_SF=2 AND LP_UDC.Temp_For_Udc_Inlet_3.PV>LP_UDC.Temp_For_Udc_Inlet_3.VHI)THEN
			LP_UDC.Temp_For_Udc_Inlet_3.HI:=1;
			IF(LP_UDC.Temp_For_Udc_Inlet_3.PV>LP_UDC.Temp_For_Udc_Inlet_3.VHH)THEN
				LP_UDC.Temp_For_Udc_Inlet_3.HH:=1;

			END_IF
		ELSIF(Second_UDCInlet_SF=3 AND LP_UDC.Temp_For_Udc_Inlet_2.PV>LP_UDC.Temp_For_Udc_Inlet_2.VHI)THEN
			LP_UDC.Temp_For_Udc_Inlet_2.HI:=1;
			IF(LP_UDC.Temp_For_Udc_Inlet_2.PV>LP_UDC.Temp_For_Udc_Inlet_2.VHH)THEN
				LP_UDC.Temp_For_Udc_Inlet_2.HH:=1;

			END_IF
		ELSIF( *)
		IF(
			(Second_UDCInlet_SF=2 AND LP_UDC.Temp_For_Udc_Inlet_3.SF=1)OR
			(Second_UDCInlet_SF=3 AND LP_UDC.Temp_For_Udc_Inlet_2.SF=1 )OR
			(Second_UDCInlet_deviation=23 AND LP_UDC.Temp_For_Udc_Inlet_3.SF=1 )OR
			(Second_UDCInlet_deviation=23 AND LP_UDC.Temp_For_Udc_Inlet_2.SF=1 )
		)THEN
			ioFault2.Data.12:= ioFault2.Bits.UDCInletTempDeviationFaultAlarm := aUDC_Temp.fFault[4]:=1;
		END_IF
2:	(*Case popup First Temp 2 SF Alarm*)
			LP_UDC.Temp_For_Udc_Inlet_1.ENA_SP:=0;
			LP_UDC.Temp_For_Udc_Inlet_2.ENA_SP:=1;
			LP_UDC.Temp_For_Udc_Inlet_3.ENA_SP:=0;
			LP_UDC.Temp_For_Udc_Inlet_Mean.VAL :=aiUDCinletTempMean:=(LP_UDC.Temp_For_Udc_Inlet_1.PV+LP_UDC.Temp_For_Udc_Inlet_3.PV)/2;
	(*Second alarm*)
		IF(LP_UDC.Temp_For_Udc_Inlet_1.SF=1 AND  LP_UDC.Temp_For_Udc_Inlet_3.SF=0 )THEN
			Second_UDCInlet_SF:=1;

(*			rUDCTempMean(rInput:=(LP_UDC.Temp_For_Udc_Inlet_3.PV),bRst:=0,rOutput=>rUDCTempOut);*)
			LP_UDC.Temp_For_Udc_Inlet_Mean.VAL :=aiUDCinletTempMean:=LP_UDC.Temp_For_Udc_Inlet_3.PV;
			ioFault2.Data.12:= ioFault2.Bits.UDCInletTempDeviationFaultAlarm := aUDC_Temp.fFault[4]:=1;
		ELSIF( LP_UDC.Temp_For_Udc_Inlet_3.SF=1 AND  LP_UDC.Temp_For_Udc_Inlet_1.SF=0  )THEN
			Second_UDCInlet_SF:=3;

	(*		rUDCTempMean(rInput:=(LP_UDC.Temp_For_Udc_Inlet_2.PV),bRst:=0,rOutput=>rUDCTempOut);*)
			LP_UDC.Temp_For_Udc_Inlet_Mean.VAL :=aiUDCinletTempMean:=LP_UDC.Temp_For_Udc_Inlet_1.PV;
			ioFault2.Data.12:= ioFault2.Bits.UDCInletTempDeviationFaultAlarm := aUDC_Temp.fFault[4]:=1;
		ELSIF(LP_UDC.Temp_For_Udc_Inlet_1.SF=0 AND  LP_UDC.Temp_For_Udc_Inlet_3.SF=0 AND
			 LP_UDC.Temp_For_Udc_Inlet_3.PV-LP_UDC.Temp_For_Udc_Inlet_1.PV >stStandbyHeatParam.rUDCinletTempMaxDeviation
			OR LP_UDC.Temp_For_Udc_Inlet_1.PV-LP_UDC.Temp_For_Udc_Inlet_3.PV >stStandbyHeatParam.rUDCinletTempMaxDeviation)THEN
			Second_UDCInlet_deviation:=13;

			ioFault2.Bits.UDCInletTemp1DeviationAlarm := aUDC_Temp.fFault[1]:=1;
(*			ioFault2.Bits.UDCInletTemp2DeviationAlarm := aUDC_Temp.fFault[2]:=1;*)
			ioFault2.Bits.UDCInletTemp3DeviationAlarm := aUDC_Temp.fFault[3]:=1;
			LP_UDC.Temp_For_Udc_Inlet_Mean.VAL :=aiUDCinletTempMean:=(LP_UDC.Temp_For_Udc_Inlet_1.PV+LP_UDC.Temp_For_Udc_Inlet_3.PV)/2;
			ioFault2.Data.12:= ioFault2.Bits.UDCInletTempDeviationFaultAlarm := aUDC_Temp.fFault[4]:=1;
		END_IF
		(*Third alarm*)(*1,3 temp sensor*)
		(*IF(Second_UDCInlet_SF=1 AND LP_UDC.Temp_For_Udc_Inlet_3.PV>LP_UDC.Temp_For_Udc_Inlet_3.VHI)THEN
			LP_UDC.Temp_For_Udc_Inlet_3.HI:=1;
			IF(LP_UDC.Temp_For_Udc_Inlet_3.PV>LP_UDC.Temp_For_Udc_Inlet_3.VHH)THEN
				LP_UDC.Temp_For_Udc_Inlet_3.HH:=1;

			END_IF
		ELSIF(Second_UDCInlet_SF=3 AND LP_UDC.Temp_For_Udc_Inlet_1.PV>LP_UDC.Temp_For_Udc_Inlet_1.VHI)THEN
			LP_UDC.Temp_For_Udc_Inlet_1.HI:=1;
			IF(LP_UDC.Temp_For_Udc_Inlet_1.PV>LP_UDC.Temp_For_Udc_Inlet_1.VHH)THEN
				LP_UDC.Temp_For_Udc_Inlet_1.HH:=1;

			END_IF
		ELSIF( *)
		IF(
			(Second_UDCInlet_SF=1 AND LP_UDC.Temp_For_Udc_Inlet_3.SF=1)OR
			(Second_UDCInlet_SF=3 AND LP_UDC.Temp_For_Udc_Inlet_1.SF=1 )OR
			(Second_UDCInlet_deviation=13 AND LP_UDC.Temp_For_Udc_Inlet_1.SF=1 )OR
			(Second_UDCInlet_deviation=13 AND LP_UDC.Temp_For_Udc_Inlet_3.SF=1 )
		)THEN

			ioFault2.Data.12:= ioFault2.Bits.UDCInletTempDeviationFaultAlarm := aUDC_Temp.fFault[4]:=1;
		END_IF
3:	(*Case popup First Temp 3 SF Alarm*)
			LP_UDC.Temp_For_Udc_Inlet_1.ENA_SP:=0;
			LP_UDC.Temp_For_Udc_Inlet_2.ENA_SP:=0;
			LP_UDC.Temp_For_Udc_Inlet_3.ENA_SP:=1;
			LP_UDC.Temp_For_Udc_Inlet_Mean.VAL :=aiUDCinletTempMean:=(LP_UDC.Temp_For_Udc_Inlet_1.PV+LP_UDC.Temp_For_Udc_Inlet_2.PV)/2;

		(*Second alarm*)
		IF(LP_UDC.Temp_For_Udc_Inlet_1.SF=1 AND LP_UDC.Temp_For_Udc_Inlet_2.SF=0)THEN
			Second_UDCInlet_SF:=1;

(*			rUDCTempMean(rInput:=(LP_UDC.Temp_For_Udc_Inlet_3.PV),bRst:=0,rOutput=>rUDCTempOut);*)
			LP_UDC.Temp_For_Udc_Inlet_Mean.VAL :=aiUDCinletTempMean:=LP_UDC.Temp_For_Udc_Inlet_2.PV;
			ioFault2.Data.12:= ioFault2.Bits.UDCInletTempDeviationFaultAlarm := aUDC_Temp.fFault[4]:=1;
		ELSIF( LP_UDC.Temp_For_Udc_Inlet_2.SF=1 AND LP_UDC.Temp_For_Udc_Inlet_1.SF=0)THEN
			Second_UDCInlet_SF:=2;

	(*		rUDCTempMean(rInput:=(LP_UDC.Temp_For_Udc_Inlet_2.PV),bRst:=0,rOutput=>rUDCTempOut);*)
			LP_UDC.Temp_For_Udc_Inlet_Mean.VAL :=aiUDCinletTempMean:=LP_UDC.Temp_For_Udc_Inlet_1.PV;
			ioFault2.Data.12:= ioFault2.Bits.UDCInletTempDeviationFaultAlarm := aUDC_Temp.fFault[4]:=1;
		ELSIF(LP_UDC.Temp_For_Udc_Inlet_2.SF=0 AND  LP_UDC.Temp_For_Udc_Inlet_1.SF=0 AND
			 LP_UDC.Temp_For_Udc_Inlet_1.PV-LP_UDC.Temp_For_Udc_Inlet_2.PV >stStandbyHeatParam.rUDCinletTempMaxDeviation
			OR LP_UDC.Temp_For_Udc_Inlet_2.PV-LP_UDC.Temp_For_Udc_Inlet_1.PV >stStandbyHeatParam.rUDCinletTempMaxDeviation)THEN
			Second_UDCInlet_deviation:=12;

			ioFault2.Bits.UDCInletTemp1DeviationAlarm := aUDC_Temp.fFault[1]:=1;
			ioFault2.Bits.UDCInletTemp2DeviationAlarm := aUDC_Temp.fFault[2]:=1;
(*			ioFault2.Bits.UDCInletTemp3DeviationAlarm := aUDC_Temp.fFault[3]:=1;*)
			LP_UDC.Temp_For_Udc_Inlet_Mean.VAL :=aiUDCinletTempMean:=(LP_UDC.Temp_For_Udc_Inlet_1.PV+LP_UDC.Temp_For_Udc_Inlet_2.PV)/2;
			ioFault2.Data.12:= ioFault2.Bits.UDCInletTempDeviationFaultAlarm := aUDC_Temp.fFault[4]:=1;
		END_IF

		(*Third alarm*)(*1,2 temp sensor*)
	(*	IF(Second_UDCInlet_SF=1 AND LP_UDC.Temp_For_Udc_Inlet_2.PV>LP_UDC.Temp_For_Udc_Inlet_2.VHI)THEN
			LP_UDC.Temp_For_Udc_Inlet_2.HI:=1;
			IF(LP_UDC.Temp_For_Udc_Inlet_2.PV>LP_UDC.Temp_For_Udc_Inlet_2.VHH)THEN
				LP_UDC.Temp_For_Udc_Inlet_2.HH:=1;
				ioFault2.Data.12:= ioFault2.Bits.UDCInletTempDeviationFaultAlarm := aUDC_Temp.fFault[4]:=1;
			END_IF
		ELSIF(Second_UDCInlet_SF=2 AND LP_UDC.Temp_For_Udc_Inlet_1.PV>LP_UDC.Temp_For_Udc_Inlet_1.VHI)THEN
			LP_UDC.Temp_For_Udc_Inlet_1.HI:=1;
			IF(LP_UDC.Temp_For_Udc_Inlet_1.PV>LP_UDC.Temp_For_Udc_Inlet_1.VHH)THEN
				LP_UDC.Temp_For_Udc_Inlet_1.HH:=1;
				ioFault2.Data.12:= ioFault2.Bits.UDCInletTempDeviationFaultAlarm := aUDC_Temp.fFault[4]:=1;
			END_IF
		ELSIF( *)
		IF(
			(Second_UDCInlet_SF=1 AND LP_UDC.Temp_For_Udc_Inlet_2.SF=1)OR
			(Second_UDCInlet_SF=2 AND LP_UDC.Temp_For_Udc_Inlet_1.SF=1 )OR
			(Second_UDCInlet_deviation=12 AND LP_UDC.Temp_For_Udc_Inlet_1.SF=1 )OR
			(Second_UDCInlet_deviation=12 AND LP_UDC.Temp_For_Udc_Inlet_2.SF=1 )
		)THEN

			ioFault2.Data.12:= ioFault2.Bits.UDCInletTempDeviationFaultAlarm := aUDC_Temp.fFault[4]:=1;
		END_IF
END_CASE



 (*  DICheck4SupplyPump();  *)
(*
IF ( SupplyStarter.iNo2SupplyPumpRemote  ) THEN
	 warningCode.Bits.No2PumpToRemoteChange:=0;
END_IF

IF ( SupplyStarter.iNo1SupplyPumpRemote  ) THEN
	 warningCode.Bits.No1PumpToRemoteChange:=0;
END_IF
*)
IF( LP.Chamber_Outlet_Temp.HH=0)THEN
	IOFAULT2.Bits.bsootfire :=0;
END_IF

    No1_Supply.Pump_Running_AMS.AV:= SupplyStarter.iNo1SupplyPumpRunning;
    No2_Supply.Pump_Running_AMS.AV:= SupplyStarter.iNo2SupplyPumpRunning;
(*    SAValve_Check(inVV:= RBV); *)
   RTV.iFeedbackPosition := LP.RTV_Feedback.PV;
   RTV.oSetPosition := LP.RTV_Setpoint.PV;
   RTV.fValveStatus.Bits.SensorFail_flag:=LP.RTV_Feedback.SF;
(*    RTV.oSetPosition.rAOValue := *)
   BSV.iFeedbackPosition := LP.BSV_Feedback.PV;
   BSV.oSetPosition := LP.BSV_Setpoint.PV;

   BSV.fValveStatus.Bits.SensorFail_flag:=LP.BSV_Feedback.SF;

   PosValve_Check_BSV(inVV:= BSV );
   PosValve_Check_RTV(inVV:= RTV );

    (*  // with EGB  *)

	IF ( stControlParam.Bits.WithEGB=1) THEN


	   	EGB_BV.iFeedbackPosition := LP.EGB_Feedback.PV;
   		EGB_BV.oSetPosition := LP.EGB_Setpoint.PV;

   		EGB_BV.fValveStatus.Bits.SensorFail_flag:=LP.EGB_Feedback.SF;
	   	PosValve_Check_EGB_BV(inVV:= EGB_BV);
	END_IF;
	(*
	///////////////////////////////////////////////
	// REMARK!!!  Not used flow switch after EGB
   //////////////  safety code for EGB GS flow is detected then check follower routine
   //  safety code for without EGB mode  *) 
	IF ( stControlParam.Bits.WithEGB=0)THEN
		 LP.EGB_Setpoint.AV:= 100.0;
	END_IF
(*
 ////////////////////////////////////////////////////////////////////////////////
 //  FlowrateTarget value calculation
 ////////////////////////////////////////////////////////////////////////////////  *)
   rTestLoad:= LP.Engine_Load.PV ;
(*    aiMainEngineLoad.rAIValue; *)

   IF ( MainStatus >=  stHeatingEG) AND ( MainStatus <=  stUreaInjection) THEN
		IF (LP.Engine_Load.PV <= MinLoad) THEN
			 rFlowRateTarget :=   flowrateParam.MinFlowrate4BurnerStart;
		ELSE
			LIMassFlowRateTarget(In1:=rTestLoad,iB:= stB4MassFlowrate,iC:= stC4MassFlowrate,MaxID:= uiMassFlowLaw,Out1=> rFlowRateTarget);
		END_IF;
	ELSE
		IF ( MainStatus =  stRegeneration) THEN
			 rFlowRateTarget := flowrateParam.Flowrate4Regeneration;
		ELSIF ( MainStatus =  stStandbyHeat) THEN
			 rFlowRateTarget := flowrateParam.Flowrate4StandbyHeat;
		END_IF
   END_IF

   IF ( burner.iRunning =0) THEN   (*  before burner running, flowrate's max value is the half of the max. flowrate   *)
		 rFlowRateTarget:=  flowrateParam.MinFlowrate4BurnerStart;
	END_IF;

 (*  lCnt:=lCnt+1;  *)
(* === SAMPLE TO COPY FILE =============================================================================== *)
   (*   mass flow rate calculation at 2017.07.21. from KGH Bj		*)
   (* === SAMPLE TO COPY FILE =============================================================================== *)
 (*  rRowDensity:= 1.293*273.15/(273.15+ LP.Temperature_For_Exhaust_gas.PV);
	Value_D:=stStandbyHeatParam.rDiameter1/1000; (*scale m*)
	Value_d2:=stStandbyHeatParam.rDiameter2/1000;(*scale m*)

   rArea4Pipe :=  m_PI*(( Value_D)*( Value_D))/4.0;
   rArea4Orifis :=  m_PI*(( Value_d2)*( Value_d2))/4.0;

   rRootsquare1 :=SQRT(1-(rArea4Orifis/rArea4Pipe)*(rArea4Orifis/rArea4Pipe));
   rRootsquare2 :=SQRT(2.0* rCoeffieient_G/rRowDensity);
  IF ( LP.Flowmeter_For_Exhaust_gas.PV < 3.0) THEN
	   rRootsquare3 :=0.0;
  ELSE
   		rRootsquare3 :=SQRT(LP.Flowmeter_For_Exhaust_gas.PV);
  END_IF

   rQmassflow :=  rCoefficient_D*rArea4Orifis*rRootsquare2*rRootsquare3/rRootsquare1;
    MassFlowRateTmp2:=rQmassflow*rRowDensity*3600.0;
    rMassFlowRateMean2(rInput:=MassFlowRateTmp2,bRst:=0,rOutput=>MeanMassFlowRate2);

	 rMassFlowRate :=MeanMassFlowRate2;    ///////////////////////////////////////////////////////*)
(*2278 flowmate calibration equation update from KIM Hong WON 20190903*)
	rRowDensity:= 1.293*273.15/(273.15+ LP.Temperature_For_Exhaust_gas.PV);
	Value_D:=stStandbyHeatParam.rDiameter1/1000; (*scale m*)
	Value_d2:=stStandbyHeatParam.rDiameter2/1000;(*scale m*)
	Value_beta:= Value_d2/Value_D;

	Value_A_1:= Value_d2;
	Value_A_2:= (m_PI)*(Value_A_1)*(Value_A_1);
	Value_A_3:= (Value_A_2)/4;

	Value_beta:=SQRT(1-(Value_beta*Value_beta*Value_beta*Value_beta)); (*root(1-Value_beta^4 *)
	Value_beta2:=1/Value_beta;
	Value_alpha:=(0.61)*Value_beta2;

	Value_E:=1;

	Value_Q_1:=SQRT(2*9.8*rRowDensity*LP.Flowmeter_For_Exhaust_gas.PV);

	Value_Q_m:=Value_alpha*Value_E*Value_Q_1*3600*Value_A_3;
	rMassFlowRate :=Value_Q_m;

	(* ///////////////////////////////////
	//  Urea Tank level 
	// tank is 2  
	*)
	IF ( stControlParam.Bits.UreaTankNo2=1) THEN
		 stSupplyManCond.Bits.No1_Tank_Level_Not_LowLow := NOT( ams.iNO1UreaTankLevelLowLow);
		 stSupplyManCond.Bits.No2_Tank_Level_Not_LowLow := NOT( ams.iNO2UreaTankLevelLowLow);
	ELSE(*  tank is one  *)
		 stSupplyManCond.Bits.No2_Tank_Level_Not_LowLow :=  stSupplyManCond.Bits.No1_Tank_Level_Not_LowLow := NOT( ams.iNO1UreaTankLevelLowLow);
	 	 stSupplyManCond.Bits.No2_Tank_Level_Not_Low :=  stSupplyManCond.Bits.No1_Tank_Level_Not_Low := NOT( ams.iNO1UreaTankLevelLow);
	END_IF
(*  AO m2C1   *)
(*		 burner.oUDCInletTemp.rAOValue := aiUDCinletTempMean; *)
 
		 diSupplyUreaInletPDS :=NOT( DI_1.Bits.SupplyUreaInletPDS);
(*
Heartbeat 50msec
Main task 20msec
Seq task 100msec

	uliTick:UDINT:=50; (*ulitick == 1sec in the main task*)
	uliTick100ms:UDINT:=10; (*ulitick100ms == 1sec  in the seq task*)
	liTick100ms:DINT:=10;
*)

IF(SupplyUnitRunning=1)THEN
	UnsuppressedSupplyUreaInletPDS:=UnsuppressedSupplyUreaInletPDS+1;
(*	IF(UnsuppressedSupplyUreaInletPDS>Unsuppressed_TDelay_SupplyUreaInletPDS*uliTick)THEN*)
	 IF ( diSupplyUreaInletPDS) THEN
		IF(UnsuppressedSupplyUreaInletPDS>Unsuppressed_TDelay_SupplyUreaInletPDS*uliTick)THEN
				AL_SupplyUreaInletPDS:=AL_SupplyUreaInletPDS+1;
			IF(AL_SupplyUreaInletPDS>AL_TDelay_SupplyUreaInletPDS*uliTick) THEN
				al_CMN_SystemAlarm.Data.8:= al_CMN_SystemAlarm.Bits.SupplyUreaInletPDSAlarmHigh:=1;
(*				 bScrStopFromSupplyUnit :=1;*)
			END_IF

		END_IF
	ELSE
		AL_SupplyUreaInletPDS:=0;
		al_CMN_SystemAlarm.Data.8:= al_CMN_SystemAlarm.Bits.SupplyUreaInletPDSAlarmHigh:=0;
	END_IF
ELSE
		UnsuppressedSupplyUreaInletPDS:=0;
END_IF


  (* Urea consumtion is modified at 2018.01.25. to remove noise signal at DosingFlowmeter  LP.Dosing_Urea_Flowmeter.PV *)
(*   IF ( aiDosingFlowMeter.rAIValue> stDosingReadyParam.rDosingSetpointMinLimit) AND ( DO_1.Bits.DosingUreaInletSolVV=1) THEN *)
IF ( LP.Dosing_Urea_Flowmeter.PV> stDosingReadyParam.rDosingSetpointMinLimit) AND ( LP.Dosing_Urea_Inlet_Sol_VV.VAL=1) THEN
(*	 rUreaConsumptionNow:= rUreaConsumptionNow + aiDosingFlowMeter.rAIValue/(3600.0*50.0);     *)(* // l/h --> 60 min x 60 sec x 50(sampling time) / 10 ( multiplier)  *)
	     rUreaConsumptionNow:= rUreaConsumptionNow + LP.Dosing_Urea_Flowmeter.PV/(3600.0*50.0); (* // l/h --> 60 min x 60 sec x 50(sampling time) / 10 ( multiplier)  *)
	  	 iUreaConsumptionNow := REAL_TO_UDINT( rUreaConsumptionNow);
END_IF

 ioFault3.Data.0:= ioFault3.Bits.BSV_deviation_alarm := 	BSV.fValveStatus.Bits.Alarm_flag;
 ioFault3.Data.1:= ioFault3.Bits.EGB_BV_deviation_alarm := 	EGB_BV.fValveStatus.Bits.Alarm_flag;
 ioFault3.Data.2:= ioFault3.Bits.RTV_deviation_alarm := 	RTV.fValveStatus.Bits.Alarm_flag;
END_PROGRAM