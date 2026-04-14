PROGRAM SetAOValue
VAR
	AO_1_8_17 :   HAO         ;
	AO_1_8_18 :   HAO         ;
	AO_1_8_19 :   HAO         ;
	AO_1_8_20 :   HAO         ;
	AO_1_8_21 :   HAO         ;
	AO_1_8_22:   HAO         ;
	AO_1_8_23:   HAO         ;

	AO_2_9_17 :   HAO         ;
	AO_2_9_18 :   HAO         ;
	AO_2_9_19 :   HAO         ;
	AO_2_9_20 :   HAO         ;
	AO_2_9_21 :   HAO         ;
END_VAR


LP.oChamber_Inlet_Temp.AV := LP.Chamber_Inlet_Temp.PV;
LP.oChamber_Outlet_Temp.AV := LP.Chamber_Outlet_Temp.PV;


IF(LP.BSV_Setpoint.Man=0)THEN
	LP.BSV_Setpoint.AV:=   BSV.CmdPositionAuto;
ELSE
	LP.BSV_Setpoint.AV:= LP.BSV_Setpoint.PV;
END_IF

IF(LP.RTV_Setpoint.Man=0)THEN
	LP.RTV_Setpoint.AV:=   RTV.CmdPositionAuto;
ELSE
	LP.RTV_Setpoint.AV:= LP.RTV_Setpoint.PV;
END_IF

IF(LP.EGB_Setpoint.Man=0)THEN
	LP.EGB_Setpoint.AV:=   EGB_BV.CmdPositionAuto;
ELSE
	LP.EGB_Setpoint.AV:= LP.EGB_Setpoint.PV;
END_IF

IF(LP.Reducing_Agent_Feedback.Man=0)THEN
	LP.Reducing_Agent_Feedback.AV:= LP.Dosing_Urea_Flowmeter.PV;
ELSE
	LP.Reducing_Agent_Feedback.AV:= LP.Reducing_Agent_Feedback.PV;
END_IF



IF(LP_BURNER.Burner_Setpoint.Man=0)THEN
	LP_BURNER.Burner_Setpoint.AV:=    (burner.oOutValue);
ELSE
	LP_BURNER.Burner_Setpoint.AV:= LP_BURNER.Burner_Setpoint.PV;
END_IF


IF(LP_BURNER.oUdc_Inlet_Temp_Average.Man=0)THEN
	LP_BURNER.oUdc_Inlet_Temp_Average.AV:=   LP_UDC.Temp_For_Udc_Inlet_Mean.PV;
ELSE
	LP_BURNER.oUdc_Inlet_Temp_Average.AV:= LP_BURNER.oUdc_Inlet_Temp_Average.PV;
END_IF

IF(LP_BURNER.oFlowmeter_For_Exhaust_gas.Man=0)THEN
	LP_BURNER.oFlowmeter_For_Exhaust_gas.AV:=   rMassFlowRate;
ELSE
	LP_BURNER.oFlowmeter_For_Exhaust_gas.AV:= LP_BURNER.oFlowmeter_For_Exhaust_gas.SV;

END_IF

IF(LP_BURNER.oMain_Engine_Load.Man=0)THEN
	LP_BURNER.oMain_Engine_Load.AV:=   LP.Engine_Load.PV;
ELSE
	LP_BURNER.oMain_Engine_Load.AV:= LP_BURNER.oMain_Engine_Load.SV;
END_IF


IF(LP_BURNER.Blower_Setpoint.Man=0)THEN
	LP_BURNER.Blower_Setpoint.AV:=   blower.oOutValue;
ELSE
	LP_BURNER.Blower_Setpoint.AV:= LP_BURNER.Blower_Setpoint.PV;
END_IF

	manMode1.Bits.BSV_ManMode := 	AO_0_AutoFlag.Data.0 :=AO_0_AutoFlag.Bits.BSV_SP :=LP.BSV_Setpoint.Man;
	manMode1.Bits.RTV_ManMode :=	AO_0_AutoFlag.Data.1 :=AO_0_AutoFlag.Bits.RTV_SP :=LP.RTV_Setpoint.Man;
	manMode1.Bits.EGB_BV_ManMode:=	AO_0_AutoFlag.Data.2 :=AO_0_AutoFlag.Bits.EGB_BV_SP :=LP.EGB_Setpoint.Man;
									AO_0_AutoFlag.Data.3 :=AO_0_AutoFlag.Bits.ReducingAgent_FB :=LP.Reducing_Agent_Feedback.Man;
									AO_0_AutoFlag.Data.4 :=AO_0_AutoFlag.Bits.DosingControlVV :=LP.Dosing_Control_VV.Man;
									AO_0_AutoFlag.Data.5 :=AO_0_AutoFlag.Bits.oChamberInletTemp :=LP.oChamber_Inlet_Temp.Man;
									AO_0_AutoFlag.Data.6 :=AO_0_AutoFlag.Bits.oChamberOutletTemp :=LP.oChamber_Outlet_Temp.Man;
									AO_0_AutoFlag.Data.7 :=AO_0_AutoFlag.Bits.Buner_SP :=LP_BURNER.Burner_Setpoint.Man;
									AO_0_AutoFlag.Data.8 :=AO_0_AutoFlag.Bits.Blower_SP :=LP_BURNER.Blower_Setpoint.Man;
									AO_0_AutoFlag.Data.9 :=AO_0_AutoFlag.Bits.BurnerUDCInletTemp :=LP_BURNER.oUdc_Inlet_Temp_Average.Man;
									AO_0_AutoFlag.Data.10 :=AO_0_AutoFlag.Bits.BurnerFM4EGGas :=LP_BURNER.oFlowmeter_For_Exhaust_gas.Man;
									AO_0_AutoFlag.Data.11 :=AO_0_AutoFlag.Bits.BurnerMELoad :=LP_BURNER.oMain_Engine_Load.Man;



	IF (RBV.iValveClose=TRUE  )THEN

		IF( LP.RTV_Setpoint.AV<5 AND LP.RTV_Setpoint.Man= 0)THEN (*0: close, 1: open*)
			LP.RTV_Setpoint.AV:=10;
			ioFault1.Bits.RTV_Fault:=TRUE;
		END_IF

		IF( LP.RTV_Setpoint.SV< 5 AND LP.RTV_Setpoint.Man= 1)THEN (*0: close, 1: open*)
			LP.RTV_Setpoint.SV:=10;
			ioFault1.Bits.RTV_Fault:=TRUE;
		END_IF

	END_IF




IF (LP_SET.stControlParam[14].VAL=0) THEN(*HiLS mode*)
	IF (cardId8 >0) THEN
		Mio_SetValue(cardId8,17,REAL_TO_DWORD(LP.BSV_Setpoint.VAL));
		Mio_SetValue(cardId8,18,REAL_TO_DWORD(LP.RTV_Setpoint.VAL));
		Mio_SetValue(cardId8,19,REAL_TO_DWORD(LP.EGB_Setpoint.VAL));
		Mio_SetValue(cardId8,20,REAL_TO_DWORD(LP.Reducing_Agent_Feedback.VAL));
		Mio_SetValue(cardId8,21,REAL_TO_DWORD(LP.Dosing_Control_VV.VAL));
		Mio_SetValue(cardId8,22,REAL_TO_DWORD(LP.oChamber_Inlet_Temp.VAL));
		Mio_SetValue(cardId8,23,REAL_TO_DWORD(LP.oChamber_Outlet_Temp.VAL));
	END_IF;

	IF (cardId9 >0) THEN
		Mio_SetValue(cardId9,17,REAL_TO_DWORD(LP_BURNER.Burner_Setpoint.VAL));
		Mio_SetValue(cardId9,18,REAL_TO_DWORD(LP_BURNER.oUdc_Inlet_Temp_Average.VAL));
		Mio_SetValue(cardId9,19,REAL_TO_DWORD(LP_BURNER.oFlowmeter_For_Exhaust_gas.VAL));
		Mio_SetValue(cardId9,20,REAL_TO_DWORD(LP_BURNER.oMain_Engine_Load.VAL));
		Mio_SetValue(cardId9,21,REAL_TO_DWORD(LP_BURNER.Blower_Setpoint.VAL));
	END_IF;
ELSE
	 	modbusmap[1185]    	 :=   REAL_TO_WORD(LP_UDC.Temp_For_Udc_Inlet_Mean.PV*10); (* gabi 1017 *)
	 	modbusmap[1186]    	 :=   REAL_TO_WORD(LP_UDC.Temp_For_Udc_Inlet_TP.VAL*10); (* gabi 1017 *)
	 	modbusmap[1187]    	 :=   REAL_TO_WORD(LP_UDC.Temp_For_Udc_Outlet_TP.VAL*10); (* gabi 1017 *)
	 	modbusmap[1188]      :=   REAL_TO_WORD(LP.Chamber_Inlet_Temp_TP.VAL*10); (* gabi 1017 *)
END_IF


	AO_1_8_17( IN := LP.BSV_Setpoint )                       ;
	AO_1_8_18( IN := LP.RTV_Setpoint )                       ;
	AO_1_8_19( IN := LP.EGB_Setpoint )                       ;
	AO_1_8_20( IN := LP.Reducing_Agent_Feedback )            ;
	AO_1_8_21( IN := LP.Dosing_Control_VV )                  ;
	AO_1_8_22( IN := LP.oChamber_Inlet_Temp )                ;
	AO_1_8_23( IN := LP.oChamber_Outlet_Temp )               ;

	AO_2_9_17( IN := LP_BURNER.Burner_Setpoint )             ;
	AO_2_9_18( IN := LP_BURNER.oUdc_Inlet_Temp_Average )     ;
	AO_2_9_19( IN := LP_BURNER.oFlowmeter_For_Exhaust_gas )  ;
	AO_2_9_20( IN := LP_BURNER.oMain_Engine_Load )           ;
	AO_2_9_21( IN := LP_BURNER.Blower_Setpoint )             ;


END_PROGRAM