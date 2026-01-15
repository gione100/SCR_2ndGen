PROGRAM Check_AI_Sensor
VAR
	iCnt:UINT :=0;
 	(*test: BOOL;*)
	AL_TDelay_Dosingfowmeter: UINT:=60;
	AL_TCount_Dosingfowmeter: UINT;
	bFirstRun: BOOL;
END_VAR
iCnt:=iCnt+1;
(*  Seneor fault Alarm*)
alSensorAlarm3[1].Data.0 := alSensorAlarm3[1].Bits.bits[1]:= LP.BSV_Feedback.SF ;
alSensorAlarm3[1].Data.1 := alSensorAlarm3[1].Bits.bits[2]:=LP.RTV_Feedback.SF ;
alSensorAlarm3[1].Data.2 := alSensorAlarm3[1].Bits.bits[3]:=LP.EGB_Feedback.SF ;
alSensorAlarm3[1].Data.3 := LP.RTV_PDT.SF ;
(*alSensorAlarm3[1].Data.4 := CMN.Supply_Urea_Inlet_PT.SF ;
alSensorAlarm3[1].Data.5 := CMN.Supply_Urea_Outlet_PT.SF ;*)
alSensorAlarm3[1].Data.6 := LP.Blower_Air_Inlet_PT.SF ;
alSensorAlarm3[1].Data.7 := LP.Dosing_Urea_Outlet_PT.SF ;
alSensorAlarm3[1].Data.8 := LP.Dosing_Air_Inlet_PT.SF ;
alSensorAlarm3[1].Data.9 := LP.Dosing_Air_Outlet_PT.SF ;
alSensorAlarm3[1].Data.10 := LP.Chamber_Inlet_Temp.SF ;
alSensorAlarm3[1].Data.11 := LP.Chamber_Outlet_Temp.SF ;
alSensorAlarm3[1].Data.12 := LP.Chamber_PDT.SF ;
alSensorAlarm3[1].Data.13 := LP.RBV_PDT.SF ;
alSensorAlarm3[1].Data.14 := LP_UDC.Temp_For_Udc_Inlet_1.SF ;
alSensorAlarm3[1].Data.15 := LP_UDC.Temp_For_Udc_Inlet_2.SF ;

alSensorAlarm3[2].Data.0 := LP_UDC.Temp_For_Udc_Inlet_3.SF ;
alSensorAlarm3[2].Data.1 := LP_UDC.Temp_For_Udc_Outlet.SF ;
(*alSensorAlarm3[2].Data.2 :=   ; PDT for UDC S/F*)
alSensorAlarm3[2].Data.3 := LP.Flowmeter_For_Exhaust_gas.SF ;
alSensorAlarm3[2].Data.4 := LP.Temperature_For_Exhaust_gas.SF ;
alSensorAlarm3[2].Data.5 := LP_BURNER.Burner_Feedback.SF ;
alSensorAlarm3[2].Data.6 := LP_BURNER.Blower_Feedback.SF ;
alSensorAlarm3[2].Data.7 := LP.Engine_Load.SF ;
alSensorAlarm3[2].Data.8 := LP.Reducing_Agent_Setpoint.SF ;
alSensorAlarm3[2].Data.9 := LP.Dosing_Urea_Flowmeter.SF ;
(*alSensorAlarm3[2].Data.10 := CMN.Supply_Urea_Temp.SF ;*)
alSensorAlarm3[2].Data.11 := LP_UDC.Temp_For_Udc_Inlet_Mean.SF ;
alSensorAlarm3[2].Data.12 := LP.Dosing_Urea_Inlet_PT.SF ;
alSensorAlarm3[2].Data.13 := LP.Nox_Concentration.SF ;
alSensorAlarm3[2].Data.14 := LP_BURNER.Burner_FO_Rate.SF ;
(*alSensorAlarm3[2].Data.14 :=   ;*)

(*  LowLow Alarm*)
(*alsensorAlarm3[4] -> modbus305*)
(*
alSensorAlarm3[4].Data.0 := LP.BSV_Feedback.LL ;
alSensorAlarm3[4].Data.1 := LP.RTV_Feedback.LL ;
alSensorAlarm3[4].Data.2 := LP.EGB_Feedback.LL ;
*)
alSensorAlarm3[4].Data.3 := LP.RTV_PDT.LL ;
(*alSensorAlarm3[4].Data.4 := CMN.Supply_Urea_Inlet_PT.LL ;
alSensorAlarm3[4].Data.5 := CMN.Supply_Urea_Outlet_PT.LL ;*)
alSensorAlarm3[4].Data.6 := LP.Blower_Air_Inlet_PT.LL ;
alSensorAlarm3[4].Data.7 := LP.Dosing_Urea_Outlet_PT.LL ;
alSensorAlarm3[4].Data.8 := LP.Dosing_Air_Inlet_PT.LL ;
alSensorAlarm3[4].Data.9 := LP.Dosing_Air_Outlet_PT.LL ;
alSensorAlarm3[4].Data.10 := LP.Chamber_Inlet_Temp.LL ;
alSensorAlarm3[4].Data.11 := LP.Chamber_Outlet_Temp.LL ;
alSensorAlarm3[4].Data.12 := LP.Chamber_PDT.LL ;
alSensorAlarm3[4].Data.13 := LP.RBV_PDT.LL ;
alSensorAlarm3[4].Data.14 := LP_UDC.Temp_For_Udc_Inlet_1.LL ;
alSensorAlarm3[4].Data.15 := LP_UDC.Temp_For_Udc_Inlet_2.LL ;

(*alsensorAlarm3[5] -> modbus306*)
alSensorAlarm3[5].Data.0 := LP_UDC.Temp_For_Udc_Inlet_3.LL ;
alSensorAlarm3[5].Data.1 := LP_UDC.Temp_For_Udc_Outlet.LL ;
(*PDT for UDC LL*)
alSensorAlarm3[5].Data.3 := LP.Flowmeter_For_Exhaust_gas.LL ;
alSensorAlarm3[5].Data.4 := LP.Temperature_For_Exhaust_gas.LL ;
alSensorAlarm3[5].Data.5 := LP_BURNER.Burner_Feedback.LL ;
alSensorAlarm3[5].Data.6 := LP_BURNER.Blower_Feedback.LL ;
alSensorAlarm3[5].Data.7 := LP.Engine_Load.LL ;
alSensorAlarm3[5].Data.8 := LP.Reducing_Agent_Setpoint.LL ;
alSensorAlarm3[5].Data.9 := LP.Dosing_Urea_Flowmeter.LL ;
(*alSensorAlarm3[5].Data.10 := CMN.Supply_Urea_Temp.LL ;*)
alSensorAlarm3[5].Data.11 := LP_UDC.Temp_For_Udc_Inlet_Mean.LL ;
alSensorAlarm3[5].Data.12 := LP.Dosing_Urea_Inlet_PT.LL ;
alSensorAlarm3[5].Data.13 := LP.Nox_Concentration.LL ;
alSensorAlarm3[5].Data.14 := LP_BURNER.Burner_FO_Rate.LL ;
(*alSensorAlarm3[5].Data.15 := CMN.Supply_Urea_Temp.LL ;*)

(*  low alarm *)
(*alsensorAlarm3[7] -> modbus308*)
(*
alSensorAlarm3[7].Data.0 := LP.BSV_Feedback.LO ;
alSensorAlarm3[7].Data.1 := LP.RTV_Feedback.LO ;
alSensorAlarm3[7].Data.2 := LP.EGB_Feedback.LO ;
*)
alSensorAlarm3[7].Data.3 := LP.RTV_PDT.LO ;
(*alSensorAlarm3[7].Data.4 := CMN.Supply_Urea_Inlet_PT.LO ;
alSensorAlarm3[7].Data.5 := CMN.Supply_Urea_Outlet_PT.LO ;*)
alSensorAlarm3[7].Data.6 := LP.Blower_Air_Inlet_PT.LO ;
alSensorAlarm3[7].Data.7 := LP.Dosing_Urea_Outlet_PT.LO ;
alSensorAlarm3[7].Data.8 := LP.Dosing_Air_Inlet_PT.LO ;
alSensorAlarm3[7].Data.9 := LP.Dosing_Air_Outlet_PT.LO ;
alSensorAlarm3[7].Data.10 := LP.Chamber_Inlet_Temp.LO ;
alSensorAlarm3[7].Data.11 := LP.Chamber_Outlet_Temp.LO ;
alSensorAlarm3[7].Data.12 := LP.Chamber_PDT.LO ;
alSensorAlarm3[7].Data.13 := LP.RBV_PDT.LO ;
alSensorAlarm3[7].Data.14 := LP_UDC.Temp_For_Udc_Inlet_1.LO ;
alSensorAlarm3[7].Data.15 := LP_UDC.Temp_For_Udc_Inlet_2.LO ;
(*alsensorAlarm3[8] -> modbus309*)
alSensorAlarm3[8].Data.0 := LP_UDC.Temp_For_Udc_Inlet_3.LO ;
alSensorAlarm3[8].Data.1 := LP_UDC.Temp_For_Udc_Outlet.LO ;
(*PDT for UDC Low*)
alSensorAlarm3[8].Data.3 := LP.Flowmeter_For_Exhaust_gas.LO ;
alSensorAlarm3[8].Data.4 := LP.Temperature_For_Exhaust_gas.LO ;
alSensorAlarm3[8].Data.5 := LP_BURNER.Burner_Feedback.LO ;
alSensorAlarm3[8].Data.6 := LP_BURNER.Blower_Feedback.LO ;
alSensorAlarm3[8].Data.7 := LP.Engine_Load.LO ;
alSensorAlarm3[8].Data.8 := LP.Reducing_Agent_Setpoint.LO ;
alSensorAlarm3[8].Data.9 := LP.Dosing_Urea_Flowmeter.LO ;
(*alSensorAlarm3[8].Data.10 := CMN.Supply_Urea_Temp.LO ;*)
alSensorAlarm3[8].Data.11 := LP_UDC.Temp_For_Udc_Inlet_Mean.LO ;
alSensorAlarm3[8].Data.12 := LP.Dosing_Urea_Inlet_PT.LO ;
alSensorAlarm3[8].Data.13 := LP.Nox_Concentration.LO ;
alSensorAlarm3[8].Data.14 := LP_BURNER.Burner_FO_Rate.LO ;
(*alSensorAlarm3[8].Data.15 := CMN.Supply_Urea_Temp.LO ;*)

(*  High alarm *)
(*alsensorAlarm3[10] -> modbus311*)
(*
alSensorAlarm3[10].Data.0 := LP.BSV_Feedback.HI ;
alSensorAlarm3[10].Data.1 := LP.RTV_Feedback.HI ;
alSensorAlarm3[10].Data.2 := LP.EGB_Feedback.HI ;
*)
alSensorAlarm3[10].Data.3 := LP.RTV_PDT.HI ;
(*SensorAlarm3[10].Data.4 := CMN.Supply_Urea_Inlet_PT.HI ;
alSensorAlarm3[10].Data.5 := CMN.Supply_Urea_Outlet_PT.HI ;*)
alSensorAlarm3[10].Data.6 := LP.Blower_Air_Inlet_PT.HI ;
alSensorAlarm3[10].Data.7 := LP.Dosing_Urea_Outlet_PT.HI ;
alSensorAlarm3[10].Data.8 := LP.Dosing_Air_Inlet_PT.HI ;
alSensorAlarm3[10].Data.9 := LP.Dosing_Air_Outlet_PT.HI ;
alSensorAlarm3[10].Data.10 := LP.Chamber_Inlet_Temp.HI ;
alSensorAlarm3[10].Data.11 := LP.Chamber_Outlet_Temp.HI ;
alSensorAlarm3[10].Data.12 := LP.Chamber_PDT.HI ;
alSensorAlarm3[10].Data.13 := LP.RBV_PDT.HI ;
alSensorAlarm3[10].Data.14 := LP_UDC.Temp_For_Udc_Inlet_1.HI ;
alSensorAlarm3[10].Data.15 := LP_UDC.Temp_For_Udc_Inlet_2.HI ;
(*alsensorAlarm3[11] -> modbus312*)
alSensorAlarm3[11].Data.0 := LP_UDC.Temp_For_Udc_Inlet_3.HI ;
alSensorAlarm3[11].Data.1 := LP_UDC.Temp_For_Udc_Outlet.HI ;
(*PDT for UDC HI*)
alSensorAlarm3[11].Data.3 := LP.Flowmeter_For_Exhaust_gas.HI ;
alSensorAlarm3[11].Data.4 := LP.Temperature_For_Exhaust_gas.HI ;
alSensorAlarm3[11].Data.5 := LP_BURNER.Burner_Feedback.HI ;
alSensorAlarm3[11].Data.6 := LP_BURNER.Blower_Feedback.HI ;
alSensorAlarm3[11].Data.7 := LP.Engine_Load.HI ;
alSensorAlarm3[11].Data.8 := LP.Reducing_Agent_Setpoint.HI ;
alSensorAlarm3[11].Data.9 := LP.Dosing_Urea_Flowmeter.HI ;
(*alSensorAlarm3[11].Data.10 := CMN.Supply_Urea_Temp.HI ;*)
alSensorAlarm3[11].Data.11 := LP_UDC.Temp_For_Udc_Inlet_Mean.HI ;
alSensorAlarm3[11].Data.12 := LP.Dosing_Urea_Inlet_PT.HI ;
(*
alSensorAlarm3[11].Data.13 := LP.Nox_Concentration.HI ;
alSensorAlarm3[11].Data.14 := LP_BURNER.Burner_FO_Rate.HI ;
alSensorAlarm3[11].Data.15 := CMN.Supply_Urea_Temp.HI ;
*)
(*  HighHigh alarm *)
(*alsensorAlarm3[13] -> modbus314*)
(*
alSensorAlarm3[13].Data.0 := LP.BSV_Feedback.HH ;
alSensorAlarm3[13].Data.1 := LP.RTV_Feedback.HH ;
alSensorAlarm3[13].Data.2 := LP.EGB_Feedback.HH ;
*)
alSensorAlarm3[13].Data.3 := LP.RTV_PDT.HH ;
(*SensorAlarm3[13].Data.4 := CMN.Supply_Urea_Inlet_PT.HH ;
alSensorAlarm3[13].Data.5 := CMN.Supply_Urea_Outlet_PT.HH ;*)
alSensorAlarm3[13].Data.6 := LP.Blower_Air_Inlet_PT.HH ;
alSensorAlarm3[13].Data.7 := LP.Dosing_Urea_Outlet_PT.HH ;
alSensorAlarm3[13].Data.8 := LP.Dosing_Air_Inlet_PT.HH ;
alSensorAlarm3[13].Data.9 := LP.Dosing_Air_Outlet_PT.HH ;
alSensorAlarm3[13].Data.10 := LP.Chamber_Inlet_Temp.HH ;
alSensorAlarm3[13].Data.11 := LP.Chamber_Outlet_Temp.HH ;
alSensorAlarm3[13].Data.12 := LP.Chamber_PDT.HH ;
alSensorAlarm3[13].Data.13 := LP.RBV_PDT.HH ;
alSensorAlarm3[13].Data.14 := LP_UDC.Temp_For_Udc_Inlet_1.HH ;
alSensorAlarm3[13].Data.15 := LP_UDC.Temp_For_Udc_Inlet_2.HH ;
(*alsensorAlarm3[14] -> modbus315*)
alSensorAlarm3[14].Data.0 := LP_UDC.Temp_For_Udc_Inlet_3.HH ;
alSensorAlarm3[14].Data.1 := LP_UDC.Temp_For_Udc_Outlet.HH ;
(*PDT for UDC HH*)
alSensorAlarm3[14].Data.3 := LP.Flowmeter_For_Exhaust_gas.HH ;
alSensorAlarm3[14].Data.4 := LP.Temperature_For_Exhaust_gas.HH ;
alSensorAlarm3[14].Data.5 := LP_BURNER.Burner_Feedback.HH ;
alSensorAlarm3[14].Data.6 := LP_BURNER.Blower_Feedback.HH ;
alSensorAlarm3[14].Data.7 := LP.Engine_Load.HH ;
alSensorAlarm3[14].Data.8 := LP.Reducing_Agent_Setpoint.HH ;
alSensorAlarm3[14].Data.9 := LP.Dosing_Urea_Flowmeter.HH ;
(*alSensorAlarm3[14].Data.10 := CMN.Supply_Urea_Temp.HH ;*)
alSensorAlarm3[14].Data.11 := LP_UDC.Temp_For_Udc_Inlet_Mean.HH ;
alSensorAlarm3[14].Data.12 := LP.Dosing_Urea_Inlet_PT.HH ;
(*
alSensorAlarm3[14].Data.13 := LP.Nox_Concentration.HH ;
alSensorAlarm3[14].Data.14 := LP_BURNER.Burner_FO_Rate.HH ;
alSensorAlarm3[14].Data.15 := CMN.Supply_Urea_Temp.HH ;
*)


IF(flagInit_FirstTime_LP=TRUE AND LP_SET.stSystemParam[1].VAL=0)THEN
		LP.BSV_Feedback.ENA_SF:=0;
		LP.RTV_Feedback.ENA_SF:=0;
		LP.EGB_Feedback.ENA_SF:=0;
		LP.RTV_PDT.ENA_SF:=0;
	(*	CMN.Supply_Urea_Inlet_PT.ENA_SF:=0;
		CMN.Supply_Urea_Outlet_PT.ENA_SF:=0;*)
		LP.Blower_Air_Inlet_PT.ENA_SF:=0;
		LP.Dosing_Urea_Outlet_PT.ENA_SF:=0;
		LP.Dosing_Air_Inlet_PT.ENA_SF:=0;
		LP.Dosing_Air_Outlet_PT.ENA_SF:=0;
		LP.Chamber_Inlet_Temp.ENA_SF:=0;
		LP.Chamber_Outlet_Temp.ENA_SF:=0;
		LP.Chamber_PDT.ENA_SF:=0;
		LP.RBV_PDT.ENA_SF:=0;
		LP_UDC.Temp_For_Udc_Inlet_1.ENA_SF:=0;
		LP_UDC.Temp_For_Udc_Inlet_2.ENA_SF:=0;
		LP_UDC.Temp_For_Udc_Inlet_3.ENA_SF:=0;
		LP_UDC.Temp_For_Udc_Outlet.ENA_SF:=0;
		LP.Flowmeter_For_Exhaust_gas.ENA_SF:=0;
		LP.Temperature_For_Exhaust_gas.ENA_SF:=0;
		LP_BURNER.Burner_Feedback.ENA_SF:=0;
		LP_BURNER.Blower_Feedback.ENA_SF:=0;
		LP.Engine_Load.ENA_SF:=0;
		LP.Reducing_Agent_Setpoint.ENA_SF:=0;
		LP.Dosing_Urea_Flowmeter.ENA_SF:=0;
	(*	CMN.Supply_Urea_Temp.ENA_SF:=0;*)
		LP_UDC.Temp_For_Udc_Inlet_Mean.ENA_SF:=0;
		LP.Dosing_Urea_Inlet_PT.ENA_SF:=0;
		LP.Nox_Concentration.ENA_SF:=0;
		LP_BURNER.Burner_FO_Rate.ENA_SF:=0 ;
 		RSV.fValveStatus.Bits.Fault_flag:=0;
		ASV.fValveStatus.Bits.Fault_flag:=0;
		BTV.fValveStatus.Bits.Fault_flag:=0;
		RBV.fValveStatus.Bits.Fault_flag:=0;
		BSV.fValveStatus.Bits.Fault_flag:=0;
		RTV.fValveStatus.Bits.Fault_flag:=0;
		EGB_BV.fValveStatus.Bits.Fault_flag:=0;
		EGB_SV.fValveStatus.Bits.Fault_flag:=0;

	ELSIF(flagInit_FirstTime_LP=TRUE AND LP_SET.stSystemParam[1].VAL=1)THEN
		LP.BSV_Feedback.ENA_SF:=1;
		LP.RTV_Feedback.ENA_SF:=1;
		LP.EGB_Feedback.ENA_SF:=1;
		LP.RTV_PDT.ENA_SF:=1;
	(*	CMN.Supply_Urea_Inlet_PT.ENA_SF:=1;
		CMN.Supply_Urea_Outlet_PT.ENA_SF:=1;*)
		LP.Blower_Air_Inlet_PT.ENA_SF:=1;
		LP.Dosing_Urea_Outlet_PT.ENA_SF:=1;
		LP.Dosing_Air_Inlet_PT.ENA_SF:=1;
		LP.Dosing_Air_Outlet_PT.ENA_SF:=1;
		LP.Chamber_Inlet_Temp.ENA_SF:=1;
		LP.Chamber_Outlet_Temp.ENA_SF:=1;
		LP.Chamber_PDT.ENA_SF:=1;
		LP.RBV_PDT.ENA_SF:=1;
		LP_UDC.Temp_For_Udc_Inlet_1.ENA_SF:=1;
		LP_UDC.Temp_For_Udc_Inlet_2.ENA_SF:=1;
		LP_UDC.Temp_For_Udc_Inlet_3.ENA_SF:=1;
		LP_UDC.Temp_For_Udc_Outlet.ENA_SF:=1;
		LP.Flowmeter_For_Exhaust_gas.ENA_SF:=1;
		LP.Temperature_For_Exhaust_gas.ENA_SF:=1;
		LP_BURNER.Burner_Feedback.ENA_SF:=1;
		LP_BURNER.Blower_Feedback.ENA_SF:=1;
		LP.Engine_Load.ENA_SF:=1;
		IF(uiShipNo=11)THEN
			LP.Engine_Load.ENA_SF:=0;
		ELSE
			LP.Engine_Load.ENA_SF:=1;
		END_IF
		LP.Reducing_Agent_Setpoint.ENA_SF:=1;
		LP.Dosing_Urea_Flowmeter.ENA_SF:=1;
	(*	CMN.Supply_Urea_Temp.ENA_SF:=1;*)
		LP_UDC.Temp_For_Udc_Inlet_Mean.ENA_SF:=0;
		LP.Dosing_Urea_Inlet_PT.ENA_SF:=1;
		LP.Nox_Concentration.ENA_SF:=1;
		(*LP_BURNER.Burner_FO_Rate.ENA_SF:=1;*)

flagInit_FirstTime_LP:=FALSE;
END_IF
END_PROGRAM