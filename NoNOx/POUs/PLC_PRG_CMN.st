PROGRAM PLC_PRG_CMN
VAR

 	iCnt: INT:=0;
 
 	index	: UINT;
 	SiLS_Enable_EDGEPOS	: R_TRIG;
	SiLS_Enable_EDGENEG	: F_TRIG;
	
	
	TON_RBV_GE	: ARRAY[0..7] OF TONOF;
	TON_RSV_GE	: ARRAY[0..7] OF TONOF;

	(* TON_RBV_LP : TON;  *)
	TON_RBV_LP	: TONOF;
	TON_RSV_LP	: TONOF;
	TON_BTV_LP	: TONOF;
	TON_ASV_LP	: TONOF;
	TON_EGB_SV_LP	: TONOF;

	TON_X_FD_RUN_LP	: TONOF;

	TON_BLOWER_RUN_LP	: TONOF;
	TON_BURNER_RUN_LP	: TONOF;

	RMP_BSV_LP	: RMP_SOFT;
	RMP_RTV_LP	: RMP_SOFT;

	RMP_XIV_LP	: RMP_SOFT;
	RMP_XOV_LP	: RMP_SOFT;
	RMP_EGB_BV_LP	: RMP_SOFT;

	RMP_BURNER_TEMP_LP	: RMP_SOFT;
	RMP_BLOWER_SPEED_LP	: RMP_SOFT;

	(*  ��뿩��  ������ ��.. *)

	No1_Supply_Pump_Running_EDGEPOS	: R_TRIG;
	No1_Supply_Pump_Running_EDGENEG	: F_TRIG;
	No2_Supply_Pump_Running_EDGEPOS	: R_TRIG;
	No2_Supply_Pump_Running_EDGENEG	: F_TRIG;
(*  CheckIO: CheckIO_GE; *)
(*  flagFirstRun4Pump:BOOL:=1; *)
END_VAR
	iCnt:=iCnt+1;

	cardId3 := Mio_GetIdToCard(3);
	cardId4 := Mio_GetIdToCard(4);
	cardId5 := Mio_GetIdToCard(5);
	cardId6 := Mio_GetIdToCard(6);
	cardId7 := Mio_GetIdToCard(7);
	cardId8 := Mio_GetIdToCard(8);
	cardId9 := Mio_GetIdToCard(9);
	cardId10 := Mio_GetIdToCard(10);
	cardId11 := Mio_GetIdToCard(11);
	cardId12 := Mio_GetIdToCard(12);
	cardId13 := Mio_GetIdToCard(13);
	cardId14 := Mio_GetIdToCard(14);
	cardId15 := Mio_GetIdToCard(15);
	cardId16 := Mio_GetIdToCard(16);
	cardId17 := Mio_GetIdToCard(17);
	cardId18 := Mio_GetIdToCard(18);
	cardId19 := Mio_GetIdToCard(19);
	cardId20 := Mio_GetIdToCard(20);
	cardId21 := Mio_GetIdToCard(21);
	cardId22 := Mio_GetIdToCard(22);
	cardId23 := Mio_GetIdToCard(23);
	cardId24 := Mio_GetIdToCard(24);
	cardId25 := Mio_GetIdToCard(25);
	cardId26 := Mio_GetIdToCard(26);
	cardId27 := Mio_GetIdToCard(27);
	cardId28 := Mio_GetIdToCard(28);
	cardId29 := Mio_GetIdToCard(29);
	cardId30 := Mio_GetIdToCard(30);

	GetDIValue_CMN();
	GetAIValue_CMN();

(*  alarm status calculate  *)
    CheckSensorAlarm();
	CheckSensorAlarm_GE();
	
	(*  YB.KIm, 2026.04.07, Simulation mode check *)
	SiLS_Enable_EDGEPOS(CLK := LP_SET.stControlParam[14].VAL);
	SiLS_Enable_EDGENEG(CLK := LP_SET.stControlParam[14].VAL);

	IF(SiLS_Enable_EDGEPOS.Q) THEN
		AT_OTSParamInit;
	ELSIF(SiLS_Enable_EDGENEG.Q) THEN
		AT_OTSParamReset;
	END_IF;

	IF ( LP_SET.stControlParam[14].VAL) THEN 
		AT_OTSCmnRun;
	END_IF;

(*	SetAOValue_CMN(); *) (*	//Update AO Output value  *)
(*	SetDOValue_CMN(); *)
END_PROGRAM


ACTIONS

ACTION AT_OTSParamInit

 		(*			// Process setup parameter for dosing *)

		No1.GE_SET.stDosingReadyParamArr[6].VAL := 10;  (* 		GEN_SET[index].rCoolingProcessTime := 10; *)
		No1.GE_SET.stDosingReadyParamArr[8].VAL := 10;  (*		GEN_SET[index].rFlushingProcessTime1 := 10; *)
		No1.GE_SET.stDosingReadyParamArr[9].VAL := 10;  (*		GEN_SET[index].rFlushingProcessTime2 := 10;   *)

		No1.GE_SET.stDosingReadyParamArr[2].VAL := 20;  (*		GEN_SET[index].rNormalSootBlowingCycle := 12; *)
		No1.GE_SET.stDosingReadyParamArr[2].VAL := 10;	(*		GEN_SET[index].rAbnormalSootBlowingCycle := 8; *)

		No2.GE_SET.stDosingReadyParamArr[6].VAL := 10;  (* 		GEN_SET[index].rCoolingProcessTime := 10; *)
		No2.GE_SET.stDosingReadyParamArr[8].VAL := 10;  (*		GEN_SET[index].rFlushingProcessTime1 := 10; *)
		No2.GE_SET.stDosingReadyParamArr[9].VAL := 10;  (*		GEN_SET[index].rFlushingProcessTime2 := 10;   *)
		No2.GE_SET.stDosingReadyParamArr[2].VAL := 20;  (*		GEN_SET[index].rNormalSootBlowingCycle := 12; *)
		No2.GE_SET.stDosingReadyParamArr[2].VAL := 10;	(*		GEN_SET[index].rAbnormalSootBlowingCycle := 8; *)


		No3.GE_SET.stDosingReadyParamArr[6].VAL := 10;  (* 		GEN_SET[index].rCoolingProcessTime := 10; *)
		No3.GE_SET.stDosingReadyParamArr[8].VAL := 10;  (*		GEN_SET[index].rFlushingProcessTime1 := 10; *)
		No3.GE_SET.stDosingReadyParamArr[9].VAL := 10;  (*		GEN_SET[index].rFlushingProcessTime2 := 10;   *)
		No3.GE_SET.stDosingReadyParamArr[2].VAL := 20;  (*		GEN_SET[index].rNormalSootBlowingCycle := 12; *)
		No3.GE_SET.stDosingReadyParamArr[2].VAL := 10;	(*		GEN_SET[index].rAbnormalSootBlowingCycle := 8; *)


		No4.GE_SET.stDosingReadyParamArr[6].VAL := 10;  (* 		GEN_SET[index].rCoolingProcessTime := 10; *)
		No4.GE_SET.stDosingReadyParamArr[8].VAL := 10;  (*		GEN_SET[index].rFlushingProcessTime1 := 10; *)
		No4.GE_SET.stDosingReadyParamArr[9].VAL := 10;  (*		GEN_SET[index].rFlushingProcessTime2 := 10;   *)
		No4.GE_SET.stDosingReadyParamArr[2].VAL := 20;  (*		GEN_SET[index].rNormalSootBlowingCycle := 12; *)
		No4.GE_SET.stDosingReadyParamArr[2].VAL := 10;	(*		GEN_SET[index].rAbnormalSootBlowingCycle := 8; *)

	 
	LP_SET.stVentingParamArr[1].VAL:=1; (* 'Venting Min. time(min)'; *)
	LP_SET.stVentingParamArr[2].VAL:=1; (* 'Venting extra time(min)';*)
(*	LP_SET.VentingSealing.rVentingMinTime := 10; *)
(*	LP_SET.VentingSealing.rVentingExtraTime := 10; *)


	LP_SET.stFlushingParamArr[1].VAL:=10;
	LP_SET.stFlushingParamArr[3].VAL:=10;
	LP_SET.stFlushingParamArr[4].VAL:=10;

(*	LP_SET.Dosing.rCoolingProcessTime := 10; *)
(*	LP_SET.Dosing.rFlushingProcessTime1 := 10; *)
(*	LP_SET.Dosing.rFlushingProcessTime2 := 10; *)



	LP_SET.stSootBlowParamArr[2].VAL:=10;(* 'Normal Soot Blowing Cycle(MIN)';   default 60 min *)
	LP_SET.stSootBlowParamArr[3].VAL:=5; (* 'Abnormal Soot Blowing Cycle(MIN)'; default 30 min*)

(*	LP_SET.SootBlowing.rNormalCycle := 120; *)
(*	LP_SET.SootBlowing.rAbnormalCycle := 60; *)

 
END_ACTION

ACTION AT_OTSParamReset

	 	(*		// Process setup parameter for dosing *)
	No1.GE_SET.stDosingReadyParamArr[2].VAL:=60; (*  Soot blower normal cycle  *)
	No1.GE_SET.stDosingReadyParamArr[3].VAL:=30; (*  Soot blower abnormal cycle *)
	No1.GE_SET.stDosingReadyParamArr[6].VAL:=300; (* 300 Cooling air and urea line for test only  *)
	No1.GE_SET.stDosingReadyParamArr[8].VAL:=420; (* Flushing air line and purging line pulsing   *)
	No1.GE_SET.stDosingReadyParamArr[9].VAL:=180; (* Flushing purging line only *)

	No2.GE_SET.stDosingReadyParamArr[2].VAL:=60; (*  Soot blower normal cycle  *)
	No2.GE_SET.stDosingReadyParamArr[3].VAL:=30; (*  Soot blower abnormal cycle *)
	No2.GE_SET.stDosingReadyParamArr[6].VAL:=300; (* 300 Cooling air and urea line for test only  *)
	No2.GE_SET.stDosingReadyParamArr[8].VAL:=420; (* Flushing air line and purging line pulsing   *)
	No2.GE_SET.stDosingReadyParamArr[9].VAL:=180; (* Flushing purging line only *)

	No3.GE_SET.stDosingReadyParamArr[2].VAL:=60; (*  Soot blower normal cycle  *)
	No3.GE_SET.stDosingReadyParamArr[3].VAL:=30; (*  Soot blower abnormal cycle *)
	No3.GE_SET.stDosingReadyParamArr[6].VAL:=300; (* 300 Cooling air and urea line for test only  *)
	No3.GE_SET.stDosingReadyParamArr[8].VAL:=420; (* Flushing air line and purging line pulsing   *)
	No3.GE_SET.stDosingReadyParamArr[9].VAL:=180; (* Flushing purging line only *)

	No4.GE_SET.stDosingReadyParamArr[2].VAL:=60; (*  Soot blower normal cycle  *)
	No4.GE_SET.stDosingReadyParamArr[3].VAL:=30; (*  Soot blower abnormal cycle *)
	No4.GE_SET.stDosingReadyParamArr[6].VAL:=300; (* 300 Cooling air and urea line for test only  *)
	No4.GE_SET.stDosingReadyParamArr[8].VAL:=420; (* Flushing air line and purging line pulsing   *)
	No4.GE_SET.stDosingReadyParamArr[9].VAL:=180; (* Flushing purging line only *)



	 
	LP_SET.stVentingParamArr[1].VAL:=5; (* 'Venting Min. time(min)'; *)
	LP_SET.stVentingParamArr[2].VAL:=5; (* 'Venting extra time(min)';*)
(*	LP_SET.VentingSealing.rVentingMinTime := 300; *)
(*	LP_SET.VentingSealing.rVentingExtraTime := 300; *)

	
	LP_SET.stFlushingParamArr[1].VAL:=600;

	LP_SET.stFlushingParamArr[3].VAL:=240;
	LP_SET.stFlushingParamArr[4].VAL:=360;

(*	LP_SET.Dosing.rCoolingProcessTime := 600; *)
	
(*	LP_SET.Dosing.rFlushingProcessTime1 := 240; *)
(*	LP_SET.Dosing.rFlushingProcessTime2 := 360; *)
	
	LP_SET.stSootBlowParamArr[2].VAL:=60;(* 'Normal Soot Blowing Cycle(MIN)';   default 60 min *)
	LP_SET.stSootBlowParamArr[3].VAL:=30; (* 'Abnormal Soot Blowing Cycle(MIN)'; default 30 min*)

 
END_ACTION

ACTION AT_OTSCmnRun

(*	gRandom_Real := RDM(gRandom_Real_Old); *)
(*	gRandom_Real_Old := gRandom_Real; *)
 

	IF (NOT(No1_Supply.Pump_Running.PV) AND (No1_Supply.Pump_Start_Cmd.PV) AND (No1_Supply.Pump_Abnormal.PV)) THEN
		No1_Supply.Pump_Running.VAL := TRUE;
	END_IF

	IF ((No1_Supply.Pump_Running.PV) AND (No1_Supply.Pump_Stop_Cmd.VAL)) OR NOT(No1_Supply.Pump_Abnormal.PV) THEN
		No1_Supply.Pump_Running.VAL := FALSE;
	END_IF

	IF (NOT(No2_Supply.Pump_Running.PV) AND (No2_Supply.Pump_Start_Cmd.PV) AND (No2_Supply.Pump_Abnormal.PV)) THEN
		No2_Supply.Pump_Running.VAL := TRUE;
	END_IF

	IF ((No2_Supply.Pump_Running.PV) AND (No2_Supply.Pump_Stop_Cmd.VAL)) OR NOT(No2_Supply.Pump_Abnormal.PV) THEN
		No2_Supply.Pump_Running.VAL := FALSE;
	END_IF

 

	IF  ((No1_Supply.Pump_Running.PV) OR  (No2_Supply.Pump_Running.PV)) THEN
		CMN.Supply_Urea_Outlet_PT.VAL :=HAI_SiLS_CONVERT(IN:= CMN.Supply_Urea_Outlet_PT, Val:= 10.0);
	ELSE
		CMN.Supply_Urea_Outlet_PT.VAL		:=	HAI_SiLS_CONVERT(IN:= CMN.Supply_Urea_Outlet_PT, Val:= modbusmap[1126]*3.27675);
	END_IF;
	

(*	IF (CMN_SET.System.LpScrEnable.VAL) THEN *)
 	IF (LP_SET.stSystemParam[1].VAL) THEN
		IF  ((No1_Supply.Pump_Running.PV) OR  (No2_Supply.Pump_Running.PV)) THEN
			LP.Dosing_Urea_Inlet_PT.VAL	:= HAI_SiLS_CONVERT(IN:=  LP.Dosing_Urea_Inlet_PT   , Val:= (CMN.Supply_Urea_Outlet_PT.PV-0.51));  
		ELSE
			LP.Dosing_Urea_Inlet_PT.VAL	:= HAI_SiLS_CONVERT(IN:=LP.Dosing_Urea_Inlet_PT 	,Val:= modbusmap[1125]*3.27675); 
		END_IF;

		LP.Dosing_Urea_Flowmeter.VAL := HAI_SiLS_VALUE(IN := LP.Dosing_Urea_Flowmeter, Val := LP.Dosing_Control_VV.PV);

		TON_RBV_LP.IN := LP.RBV_Open_Cmd.VAL;
		TON_RBV_LP.T_ON := T#10s;
		TON_RBV_LP.T_OFF := T#10s;
		TON_RBV_LP();

		LP.RBV_Close.VAL := TON_RBV_LP.Q ;
		LP.RBV_Open.VAL := NOT(TON_RBV_LP.Q);

		TON_RSV_LP.IN := LP.RSV_Open_Cmd.VAL;
		TON_RSV_LP.T_ON := T#5s;
		TON_RSV_LP.T_OFF := T#4s;
		TON_RSV_LP();

		LP.RSV_Close.VAL := TON_RSV_LP.Q ;
		LP.RSV_Open.VAL := NOT( TON_RSV_LP.Q);

	 
		TON_BTV_LP.IN := LP.BTV_Open_Cmd.VAL;
		TON_BTV_LP.T_ON := T#5s;
		TON_BTV_LP.T_OFF := T#4s;
		TON_BTV_LP();

		LP.BTV_Close.VAL := TON_BTV_LP.Q ;
		LP.BTV_Open.VAL := NOT(TON_BTV_LP.Q);

		TON_ASV_LP.IN := LP.ASV_Open_Cmd.VAL;
		TON_ASV_LP.T_ON := T#4s;
		TON_ASV_LP.T_OFF := T#3s;
		TON_ASV_LP();

		LP.ASV_Close.VAL := TON_ASV_LP.Q ;
		LP.ASV_Open.VAL := NOT(TON_ASV_LP.Q);
 

		TON_EGB_SV_LP.IN := LP.EGB_SV_Open_Cmd.VAL;
		TON_EGB_SV_LP.T_ON := T#4s;
		TON_EGB_SV_LP.T_OFF := T#3s;
		TON_EGB_SV_LP();

		LP.EGB_SV_Close.VAL := TON_EGB_SV_LP.Q ;
		LP.EGB_SV_Open.VAL := NOT(TON_EGB_SV_LP.Q);

	 
		TON_BLOWER_RUN_LP.IN :=LP_BURNER.Blower_Allowed.VAL;
		TON_BLOWER_RUN_LP.T_ON := T#4s;
		TON_BLOWER_RUN_LP.T_OFF := T#3s;
		TON_BLOWER_RUN_LP();

		LP_BURNER.Blower_Running.VAL := TON_BLOWER_RUN_LP.Q ;

		TON_BURNER_RUN_LP.IN := LP_BURNER.Burner_Allowed.VAL;
		TON_BURNER_RUN_LP.T_ON := T#20s;
		TON_BURNER_RUN_LP.T_OFF := T#3s;
		TON_BURNER_RUN_LP();

		LP_BURNER.Burner_Running.VAL := TON_BURNER_RUN_LP.Q ;

		IF (LP.BSV_Setpoint.PV >0) THEN
			RMP_BSV_LP.IN := TRUE;
			(*			RMP_BSV_LP.PT_ON := T#4s; *)
			(*			RMP_BSV_LP.PT_OFF := T#4s; *)
			RMP_BSV_LP.VAL := REAL_TO_BYTE(LP.BSV_Setpoint.PV);
			RMP_BSV_LP(PT_ON := T#4s, PT_OFF := T#4s);
		ELSE
			RMP_BSV_LP.IN := FALSE;
			RMP_BSV_LP();

		END_IF;

		LP.BSV_Feedback.VAL := HAI_SiLS_CONVERT(IN := LP.BSV_Feedback, Val := BYTE_TO_REAL(RMP_BSV_LP.OUT));

		IF (LP.RTV_Setpoint.PV >0) THEN
			RMP_RTV_LP.IN := TRUE;
			(*			RMP_RTV_LP.PT_ON := T#4s; *)
			(*			RMP_RTV_LP.PT_OFF := T#4s; *)
			RMP_RTV_LP.VAL := REAL_TO_BYTE(LP.RTV_Setpoint.PV);
			RMP_RTV_LP(PT_ON := T#4s, PT_OFF := T#4s);
		ELSE
			RMP_RTV_LP.IN := FALSE;
			RMP_RTV_LP();

		END_IF;

		LP.RTV_Feedback.VAL := HAI_SiLS_CONVERT(IN := LP.RTV_Feedback, Val := BYTE_TO_REAL(RMP_RTV_LP.OUT));

	 
	 
		IF (LP.EGB_Setpoint.PV >0) THEN
			RMP_EGB_BV_LP.IN := TRUE;
			(*			RMP_EGB_BV_LP.PT_ON  := T#4s; *)
			(*			RMP_EGB_BV_LP.PT_OFF := T#4s; *)
			RMP_EGB_BV_LP.VAL := REAL_TO_BYTE(LP.EGB_Setpoint.PV);
			RMP_EGB_BV_LP(PT_ON := T#4s, PT_OFF := T#4s);
		ELSE
			RMP_EGB_BV_LP.IN := FALSE;
			RMP_EGB_BV_LP();

		END_IF;

		LP.EGB_Feedback.VAL := HAI_SiLS_CONVERT(IN := LP.EGB_Feedback, Val := BYTE_TO_REAL(RMP_EGB_BV_LP.OUT));

		IF (LP_BURNER.Burner_Allowed.VAL) THEN
			RMP_BURNER_TEMP_LP.IN := TRUE;
			(*			RMP_BURNER_TEMP_LP.PT_ON := T#120s; *)
			(*			RMP_BURNER_TEMP_LP.PT_OFF := T#120s; *)
			RMP_BURNER_TEMP_LP.VAL := REAL_TO_BYTE((LP_BURNER.Burner_Setpoint.PV+40)*255/LP_BURNER.Burner_Setpoint.HV);
			RMP_BURNER_TEMP_LP(PT_ON := T#120s, PT_OFF := T#120s);

			LP_BURNER.Burner_Feedback.VAL := HAI_SiLS_CONVERT(IN := LP_BURNER.Burner_Feedback, Val := (BYTE_TO_REAL(RMP_BURNER_TEMP_LP.OUT)/255.0)*LP_BURNER.Burner_Setpoint.HV);

			LP_UDC.Temp_For_Udc_Inlet_1.VAL := HAI_SiLS_CONVERT(IN := LP_UDC.Temp_For_Udc_Inlet_1, Val := LP_BURNER.Burner_Feedback.PV*0.91 +(30.0-15.0));
			LP_UDC.Temp_For_Udc_Inlet_2.VAL := HAI_SiLS_CONVERT(IN := LP_UDC.Temp_For_Udc_Inlet_2, Val := LP_BURNER.Burner_Feedback.PV*0.9 );
			LP_UDC.Temp_For_Udc_Inlet_3.VAL := HAI_SiLS_CONVERT(IN := LP_UDC.Temp_For_Udc_Inlet_3, Val := LP_BURNER.Burner_Feedback.PV*0.89 +(30.0-15.0));

			LP_UDC.Temp_For_Udc_Outlet.VAL := HAI_SiLS_CONVERT(IN := LP_UDC.Temp_For_Udc_Inlet_3, Val := LP_BURNER.Burner_Feedback.PV*0.85 +(10.0-5.0));
		ELSE
			RMP_BURNER_TEMP_LP.IN := FALSE;
			RMP_BURNER_TEMP_LP();

			LP_BURNER.Burner_Feedback.VAL := HAI_SiLS_CONVERT(IN := LP_BURNER.Burner_Feedback, Val := (BYTE_TO_REAL(RMP_BURNER_TEMP_LP.OUT)/255.0)*LP_BURNER.Burner_Setpoint.HV);

			LP_UDC.Temp_For_Udc_Inlet_1.VAL := HAI_SiLS_CONVERT(IN := LP_UDC.Temp_For_Udc_Inlet_1, Val := LP_BURNER.Burner_Feedback.PV);
			LP_UDC.Temp_For_Udc_Inlet_2.VAL := HAI_SiLS_CONVERT(IN := LP_UDC.Temp_For_Udc_Inlet_2, Val := LP_BURNER.Burner_Feedback.PV );
			LP_UDC.Temp_For_Udc_Inlet_3.VAL := HAI_SiLS_CONVERT(IN := LP_UDC.Temp_For_Udc_Inlet_3, Val := LP_BURNER.Burner_Feedback.PV);

			LP_UDC.Temp_For_Udc_Outlet.VAL := HAI_SiLS_CONVERT(IN := LP_UDC.Temp_For_Udc_Outlet, Val := LP_BURNER.Burner_Feedback.PV);

		END_IF;

		(*		//		LP.Chamber_Inlet_Temp.VAL				    := LP.Burner_Feedback.VAL*235.0/600.0+RDM(30.0);//HAI_SiLS_CONVERT(IN:=LP.Temp_For_Udc_Inlet_3 , 	Val:= OpcUA_set_3[ 17]/10); *)
		(*		//		LP.Chamber_Outlet_Temp.VAL				    := LP.Burner_Feedback.VAL*235.0/600.0+RDM(30.0);//HAI_SiLS_CONVERT(IN:=LP.Temp_For_Udc_Inlet_3 , 	Val:= OpcUA_set_3[ 17]/10);				 *)
		IF (LP.Enable_Reducing_Agent.PV) THEN
			LP.Reducing_Agent_Setpoint.VAL := HAI_SiLS_CONVERT(IN := LP.Reducing_Agent_Setpoint, Val := (LP.Engine_Load.PV/LP.Engine_Load.HV)*LP.Reducing_Agent_Setpoint.HV);
		ELSE
			LP.Reducing_Agent_Setpoint.VAL := HAI_SiLS_CONVERT(IN := LP.Reducing_Agent_Setpoint, Val := 0);
		END_IF;

		IF ((LP.Dosing_Urea_Inlet_Sol_VV.PV) AND (LP.Dosing_Control_VV.PV >0)) THEN
			LP.Dosing_Urea_Outlet_PT.VAL := HAI_SiLS_CONVERT(IN := LP.Dosing_Urea_Outlet_PT, Val := (LP.Dosing_Urea_Inlet_PT.PV-0.55));
		ELSIF (LP.Dosing_Purging_Sol_VV.PV) THEN
			LP.Dosing_Urea_Outlet_PT.VAL := HAI_SiLS_CONVERT(IN := LP.Dosing_Urea_Outlet_PT, Val := (LP.Dosing_Air_Inlet_PT.PV -0.55));
		ELSE
			LP.Dosing_Urea_Outlet_PT.VAL := HAI_SiLS_CONVERT(IN := LP.Dosing_Urea_Outlet_PT, Val := 0.0);
		END_IF;
		LP.Dosing_Air_Inlet_PT.VAL := LP.Blower_Air_Inlet_PT.VAL;
		IF (LP.Dosing_Air_Inlet_Sol_VV.PV) THEN
			LP.Dosing_Air_Outlet_PT.VAL := HAI_SiLS_CONVERT(IN := LP.Dosing_Air_Outlet_PT, Val := (	LP.Dosing_Air_Inlet_PT.PV -0.55));
		ELSE
			LP.Dosing_Air_Outlet_PT.VAL := HAI_SiLS_CONVERT(IN := LP.Dosing_Air_Outlet_PT, Val := (	2.55));
		END_IF;

		(*	LP.X_FD_Fan_Running.VAL	
		 * 	LP.Blower_Running.VAL
		 * 	LP.Burner_Running.VAL	 
		 * 	RMP_BURNER_TEMP_LP : RMP_SOFT;
		 RMP_BLOWER_SPEED_LP : RMP_SOFT; *)

	END_IF;

(*	IF (CMN_SET.System.HpScrEnable.VAL) THEN *)
(*		IF  ((No1_Supply.Pump_Running.PV) OR  (No2_Supply.Pump_Running.PV)) THEN *)
(*  *)
(*			HP.Dosing_Urea_Inlet_PT.VAL := HAI_SiLS_CONVERT(IN := HP.Dosing_Urea_Inlet_PT, Val := (CMN.Supply_Urea_Outlet_PT.PV-0.52)); *)
(*  *)
(*		ELSE *)
(*  *)
(* (*			HP.Dosing_Urea_Inlet_PT.VAL := HAI_SiLS_CONVERT(IN := HP.Dosing_Urea_Inlet_PT, Val := OpcUA_mon[382]/10); *) *)
(*			HP.Dosing_Urea_Inlet_PT.VAL				:=	HAI_SiLS_CONVERT(IN:=  HP.Dosing_Urea_Inlet_PT   	,Val:= OpcUA_set_4[11]/10.0);  *)
(*	 *)
(*		END_IF; *)
(*  *)
(*		HP.Dosing_Urea_Flowmeter.VAL := HAI_SiLS_VALUE2oo3(IN := HP.Dosing_Urea_Flowmeter, Val := HP.Dosing_Control_VV.PV); *)
(*  *)
(*		IF ((HP.Dosing_Urea_Sol_VV.PV) AND (HP.Dosing_Control_VV.PV >0)) THEN *)
(*			HP.Dosing_Urea_Outlet_PT.VAL := HAI_SiLS_CONVERT(IN := HP.Dosing_Urea_Outlet_PT, Val := (HP.Dosing_Urea_Inlet_PT.PV-0.55)); *)
(*		ELSIF (HP.Dosing_Purging_Sol_VV.PV) THEN *)
(*			HP.Dosing_Urea_Outlet_PT.VAL := HAI_SiLS_CONVERT(IN := HP.Dosing_Urea_Outlet_PT, Val := (HP.Dosing_Air_Inlet_PT.PV -0.55)); *)
(*		ELSE *)
(*			HP.Dosing_Urea_Outlet_PT.VAL := HAI_SiLS_CONVERT(IN := HP.Dosing_Urea_Outlet_PT, Val := 0.0); *)
(*		END_IF; *)
(*		HP.Dosing_Air_Inlet_PT.VAL := HP.SootBlower_Air_Inlet_PT1.VAL; *)
(*		IF (HP.Dosing_Air_Sol_VV.PV) THEN *)
(*			HP.Dosing_Air_Outlet_PT.VAL := HAI_SiLS_CONVERT(IN := HP.Dosing_Air_Outlet_PT, Val := (	HP.Dosing_Air_Inlet_PT.PV -0.55)); *)
(*		ELSE *)
(*			HP.Dosing_Air_Outlet_PT.VAL := HAI_SiLS_CONVERT(IN := HP.Dosing_Air_Outlet_PT, Val := (	2.55)); *)
(*		END_IF; *)
(*  *)
(*	END_IF; *)

	
 

		(*			// GE No1 Enable *)
		IF (LP_SET.stSystemParam[6].VAL=1) THEN
			TON_RBV_GE[0].IN := NOT ( No1.RBV_Open_Cmd.VAL);
			TON_RBV_GE[0].T_ON := T#4s;
			TON_RBV_GE[0].T_OFF := T#3s;
			TON_RBV_GE[0]();

			No1.RBV_Open.VAL := TON_RBV_GE[0].Q ;
			No1.RBV_Close.VAL := NOT(TON_RBV_GE[0].Q);

			TON_RSV_GE[0].IN := NOT (No1.RSV_Open_Cmd.VAL);
			TON_RSV_GE[0].T_ON := T#4s;
			TON_RSV_GE[0].T_OFF := T#3s;
			TON_RSV_GE[0]();

			No1.RSV_Open.VAL := TON_RSV_GE[0].Q ;
			No1.RSV_Close.VAL := NOT(TON_RSV_GE[0].Q);

			No1.Dosing_Urea_Flowmeter.VAL := HAI_SiLS_VALUE(IN := No1.Dosing_Urea_Flowmeter, Val := No1.Dosing_Control_VV.PV);

			IF  ((No1_Supply.Pump_Running.PV) OR  (No2_Supply.Pump_Running.PV)) THEN
				No1.Dosing_Urea_Inlet_PT.VAL := HAI_SiLS_CONVERT(IN := No1.Dosing_Urea_Inlet_PT, Val := (CMN.Supply_Urea_Outlet_PT.PV-0.52));
			ELSE
				No1.Dosing_Urea_Inlet_PT.VAL := HAI_SiLS_CONVERT(IN := No1.Dosing_Urea_Inlet_PT, Val := 0.0);
			END_IF;

			IF ((No1.Dosing_Urea_Sol_VV.PV) AND (No1.Dosing_Control_VV.PV >0)) THEN
				No1.Dosing_Urea_Outlet_PT.VAL := HAI_SiLS_CONVERT(IN := No1.Dosing_Urea_Outlet_PT, Val := (No1.Dosing_Urea_Inlet_PT.PV-0.55));
			ELSIF (No1.Dosing_Purging_Sol_VV.PV) THEN
				No1.Dosing_Urea_Outlet_PT.VAL := HAI_SiLS_CONVERT(IN := No1.Dosing_Urea_Outlet_PT, Val := (No1.Dosing_Air_Inlet_PT.PV -0.55));
			ELSE
				No1.Dosing_Urea_Outlet_PT.VAL := HAI_SiLS_CONVERT(IN := No1.Dosing_Urea_Outlet_PT, Val := 0.0);
			END_IF;
			No1.Dosing_Air_Inlet_PT.VAL := No1.Blower_Air_Inlet_PT.VAL;
			IF (No1.Dosing_Air_Sol_VV.PV) THEN
				No1.Dosing_Air_Outlet_PT.VAL := HAI_SiLS_CONVERT(IN := No1.Dosing_Air_Outlet_PT, Val := (	No1.Dosing_Air_Inlet_PT.PV -0.55));
			ELSE
				No1.Dosing_Air_Outlet_PT.VAL := HAI_SiLS_CONVERT(IN := No1.Dosing_Air_Outlet_PT, Val := (	2.55));
			END_IF;

		END_IF;

 		(*			// GE No2 Enable *)
 		IF (LP_SET.stSystemParam[7].VAL=1) THEN
			TON_RBV_GE[1].IN := NOT ( No2.RBV_Open_Cmd.VAL);
			TON_RBV_GE[1].T_ON := T#4s;
			TON_RBV_GE[1].T_OFF := T#3s;
			TON_RBV_GE[1]();

			No2.RBV_Open.VAL := TON_RBV_GE[1].Q ;
			No2.RBV_Close.VAL := NOT(TON_RBV_GE[1].Q);

			TON_RSV_GE[1].IN := NOT (No2.RSV_Open_Cmd.VAL);
			TON_RSV_GE[1].T_ON := T#4s;
			TON_RSV_GE[1].T_OFF := T#3s;
			TON_RSV_GE[1]();

			No2.RSV_Open.VAL := TON_RSV_GE[1].Q ;
			No2.RSV_Close.VAL := NOT(TON_RSV_GE[1].Q);

			No2.Dosing_Urea_Flowmeter.VAL := HAI_SiLS_VALUE(IN := No2.Dosing_Urea_Flowmeter, Val := No2.Dosing_Control_VV.PV);

			IF  ((No1_Supply.Pump_Running.PV) OR  (No2_Supply.Pump_Running.PV)) THEN
				No2.Dosing_Urea_Inlet_PT.VAL := HAI_SiLS_CONVERT(IN := No2.Dosing_Urea_Inlet_PT, Val := (CMN.Supply_Urea_Outlet_PT.PV-0.52));
			ELSE
				No2.Dosing_Urea_Inlet_PT.VAL := HAI_SiLS_CONVERT(IN := No2.Dosing_Urea_Inlet_PT, Val := 0.0);
			END_IF;

			IF ((No2.Dosing_Urea_Sol_VV.PV) AND (No2.Dosing_Control_VV.PV >0)) THEN
				No2.Dosing_Urea_Outlet_PT.VAL := HAI_SiLS_CONVERT(IN := No2.Dosing_Urea_Outlet_PT, Val := (No2.Dosing_Urea_Inlet_PT.PV-0.55));
			ELSIF (No2.Dosing_Purging_Sol_VV.PV) THEN
				No2.Dosing_Urea_Outlet_PT.VAL := HAI_SiLS_CONVERT(IN := No2.Dosing_Urea_Outlet_PT, Val := (No2.Dosing_Air_Inlet_PT.PV -0.55));
			ELSE
				No2.Dosing_Urea_Outlet_PT.VAL := HAI_SiLS_CONVERT(IN := No2.Dosing_Urea_Outlet_PT, Val := 0.0);
			END_IF;
			No2.Dosing_Air_Inlet_PT.VAL := No2.Blower_Air_Inlet_PT.VAL;
			IF (No2.Dosing_Air_Sol_VV.PV) THEN
				No2.Dosing_Air_Outlet_PT.VAL := HAI_SiLS_CONVERT(IN := No2.Dosing_Air_Outlet_PT, Val := (	No2.Dosing_Air_Inlet_PT.PV -0.55));
			ELSE
				No2.Dosing_Air_Outlet_PT.VAL := HAI_SiLS_CONVERT(IN := No2.Dosing_Air_Outlet_PT, Val := (	2.55));
			END_IF;

		END_IF;
 
 		(*			// GE No3 Enable *)
 		IF (LP_SET.stSystemParam[8].VAL=1) THEN
			TON_RBV_GE[2].IN := NOT ( No3.RBV_Open_Cmd.VAL);
			TON_RBV_GE[2].T_ON := T#4s;
			TON_RBV_GE[2].T_OFF := T#3s;
			TON_RBV_GE[2]();

			No3.RBV_Open.VAL := TON_RBV_GE[2].Q ;
			No3.RBV_Close.VAL := NOT(TON_RBV_GE[2].Q);

			TON_RSV_GE[2].IN := NOT (No3.RSV_Open_Cmd.VAL);
			TON_RSV_GE[2].T_ON := T#4s;
			TON_RSV_GE[2].T_OFF := T#3s;
			TON_RSV_GE[2]();

			No3.RSV_Open.VAL := TON_RSV_GE[2].Q ;
			No3.RSV_Close.VAL := NOT(TON_RSV_GE[2].Q);

			No3.Dosing_Urea_Flowmeter.VAL := HAI_SiLS_VALUE(IN := No3.Dosing_Urea_Flowmeter, Val := No3.Dosing_Control_VV.PV);

			IF  ((No1_Supply.Pump_Running.PV) OR  (No2_Supply.Pump_Running.PV)) THEN
				No3.Dosing_Urea_Inlet_PT.VAL := HAI_SiLS_CONVERT(IN := No3.Dosing_Urea_Inlet_PT, Val := (CMN.Supply_Urea_Outlet_PT.PV-0.52));
			ELSE
				No3.Dosing_Urea_Inlet_PT.VAL := HAI_SiLS_CONVERT(IN := No3.Dosing_Urea_Inlet_PT, Val := 0.0);
			END_IF;

			IF ((No3.Dosing_Urea_Sol_VV.PV) AND (No3.Dosing_Control_VV.PV >0)) THEN
				No3.Dosing_Urea_Outlet_PT.VAL := HAI_SiLS_CONVERT(IN := No3.Dosing_Urea_Outlet_PT, Val := (No3.Dosing_Urea_Inlet_PT.PV-0.55));
			ELSIF (No3.Dosing_Purging_Sol_VV.PV) THEN
				No3.Dosing_Urea_Outlet_PT.VAL := HAI_SiLS_CONVERT(IN := No3.Dosing_Urea_Outlet_PT, Val := (No3.Dosing_Air_Inlet_PT.PV -0.55));
			ELSE
				No3.Dosing_Urea_Outlet_PT.VAL := HAI_SiLS_CONVERT(IN := No3.Dosing_Urea_Outlet_PT, Val := 0.0);
			END_IF;
			No3.Dosing_Air_Inlet_PT.VAL := No3.Blower_Air_Inlet_PT.VAL;
			IF (No3.Dosing_Air_Sol_VV.PV) THEN
				No3.Dosing_Air_Outlet_PT.VAL := HAI_SiLS_CONVERT(IN := No3.Dosing_Air_Outlet_PT, Val := (	No3.Dosing_Air_Inlet_PT.PV -0.55));
			ELSE
				No3.Dosing_Air_Outlet_PT.VAL := HAI_SiLS_CONVERT(IN := No3.Dosing_Air_Outlet_PT, Val := (	2.55));
			END_IF;
		END_IF;


		(*			// GE No4 Enable *)
 		IF (LP_SET.stSystemParam[9].VAL=1) THEN
			TON_RBV_GE[3].IN := NOT ( No4.RBV_Open_Cmd.VAL);
			TON_RBV_GE[3].T_ON := T#4s;
			TON_RBV_GE[3].T_OFF := T#3s;
			TON_RBV_GE[3]();

			No4.RBV_Open.VAL := TON_RBV_GE[3].Q ;
			No4.RBV_Close.VAL := NOT(TON_RBV_GE[3].Q);

			TON_RSV_GE[3].IN := NOT (No4.RSV_Open_Cmd.VAL);
			TON_RSV_GE[3].T_ON := T#4s;
			TON_RSV_GE[3].T_OFF := T#3s;
			TON_RSV_GE[3]();

			No4.RSV_Open.VAL := TON_RSV_GE[3].Q ;
			No4.RSV_Close.VAL := NOT(TON_RSV_GE[3].Q);

			No4.Dosing_Urea_Flowmeter.VAL := HAI_SiLS_VALUE(IN := No4.Dosing_Urea_Flowmeter, Val := No4.Dosing_Control_VV.PV);

			IF ((No1_Supply.Pump_Running.PV) OR  (No2_Supply.Pump_Running.PV)) THEN
				No4.Dosing_Urea_Inlet_PT.VAL := HAI_SiLS_CONVERT(IN := No4.Dosing_Urea_Inlet_PT, Val := (CMN.Supply_Urea_Outlet_PT.PV-0.52));
			ELSE
				No4.Dosing_Urea_Inlet_PT.VAL := HAI_SiLS_CONVERT(IN := No4.Dosing_Urea_Inlet_PT, Val := 0.0);
			END_IF;

			IF ((No4.Dosing_Urea_Sol_VV.PV) AND (No4.Dosing_Control_VV.PV >0)) THEN
				No4.Dosing_Urea_Outlet_PT.VAL := HAI_SiLS_CONVERT(IN := No4.Dosing_Urea_Outlet_PT, Val := (No4.Dosing_Urea_Inlet_PT.PV-0.55));
			ELSIF (No4.Dosing_Purging_Sol_VV.PV) THEN
				No4.Dosing_Urea_Outlet_PT.VAL := HAI_SiLS_CONVERT(IN := No4.Dosing_Urea_Outlet_PT, Val := (No4.Dosing_Air_Inlet_PT.PV -0.55));
			ELSE
				No4.Dosing_Urea_Outlet_PT.VAL := HAI_SiLS_CONVERT(IN := No4.Dosing_Urea_Outlet_PT, Val := 0.0);
			END_IF;
			
			No4.Dosing_Air_Inlet_PT.VAL := No4.Blower_Air_Inlet_PT.VAL;
			
			IF (No4.Dosing_Air_Sol_VV.PV) THEN
				No4.Dosing_Air_Outlet_PT.VAL := HAI_SiLS_CONVERT(IN := No4.Dosing_Air_Outlet_PT, Val := (	No4.Dosing_Air_Inlet_PT.PV -0.55));
			ELSE
				No4.Dosing_Air_Outlet_PT.VAL := HAI_SiLS_CONVERT(IN := No4.Dosing_Air_Outlet_PT, Val := (	2.55));
			END_IF;
		END_IF; 

END_ACTION



END_ACTIONS