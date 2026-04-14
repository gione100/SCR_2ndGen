PROGRAM GetInValue_No4
VAR
(*   diAutoMan:HDIFB; *)
	DI_4_19_17	:    	 HDI		;
	DI_4_19_18	:    	 HDI		;
	DI_4_19_19	:    	 HDI		;
	DI_4_19_20	:    	 HDI		;
	DI_4_19_21	:    	 HDI		;
	DI_4_19_22	:    	 HDI		;
	DI_4_19_23	:    	 HDI		;
	DI_4_19_24	:    	 HDI		;
	DI_4_19_25	:    	 HDI		;
	DI_4_19_26	:    	 HDI		;
	DI_4_19_27	:    	 HDI		;
	DI_4_19_28	:    	 HDI		;
	DI_4_19_29	:    	 HDI		;
	DI_4_19_30	:    	 HDI		;
	DI_4_19_31	:    	 HDI		;
	DI_4_19_32	:    	 HDI		;

	AI_6_25_1:   HAI         ;
	AI_6_25_2 :   HAI         ;
	AI_6_25_3 :   HAI         ;
	AI_6_25_4 :   HAI         ;
	AI_6_25_5 :   HAI         ;
	AI_6_25_6 :   HAI         ;
	AI_6_25_7 :   HAI         ;
	AI_6_25_8 :   HAI         ;
	AI_6_25_9 :   HAI         ;
	AI_6_25_10 :   HAI         ;
	AI_6_25_11 :   HAI         ;
	AI_6_25_12 :   HAI         ;
	AI_6_25_13 :   HAI         ;
	AI_6_25_14 :   HAI         ;
	AI_6_25_15 :   HAI         ;
	AI_6_25_16 :   HAI         ;
	AI_DosingFM_NO4: HAI_Compare;
	pulsecount: INT;
	pulsecount2: INT;

	LIDosingSP:LinearInterpolation;
	DosingSetPoint: REAL;
	rOutputSet_ReducingSP: REAL;

END_VAR
(*  DI Check *)

IF (LP_SET.stSystemParam[3].VAL=1 AND LP_SET.stSystemParam[9].VAL =1)THEN (*Ge type on and no4 engine on*)
	IF(cardId19 >0 AND uiShipNo=11)THEN (*3097 modbus & wire *)
		No4.Engine_Running.VAL                                                  :=    modbusmap[1203].0;
		No4.SCR_Allowed_Start.VAL                                               :=    modbusmap[1203].1;
		No4.SCR_Allowed_Stop.VAL                                                :=    modbusmap[1203].2;
		No4.SCR_Remote_Mode.VAL                                                 :=    Mio_GetValueDI(cardId19,20);
		No4.Nox_Common_Alarm.VAL                                                :=    Mio_GetValueDI(cardId19,21);

	ELSIF (cardId19 >0) THEN
		No4.Engine_Running.VAL                                                  :=    Mio_GetValueDI(cardId19,17)                       ;
		No4.SCR_Allowed_Start.VAL                                               :=    Mio_GetValueDI(cardId19,18)                       ;
		No4.SCR_Allowed_Stop.VAL                                                :=    Mio_GetValueDI(cardId19,19)                       ;
		No4.SCR_Remote_Mode.VAL                                                 :=    Mio_GetValueDI(cardId19,20)                       ;
		No4.Nox_Common_Alarm.VAL                                                :=    Mio_GetValueDI(cardId19,21)                       ;
		No4.Engage_SCR.VAL                                                      :=    Mio_GetValueDI(cardId19,22)                       ;
		No4.Bypass_Remote_Mode.VAL                                              :=    Mio_GetValueDI(cardId19,23)                       ;
		No4.RSV_Open.VAL                                                        :=    Mio_GetValueDI(cardId19,24)                       ;
		No4.RSV_Close.VAL                                                       :=    Mio_GetValueDI(cardId19,25)                       ;
		No4.RBV_Open.VAL                                                        :=    Mio_GetValueDI(cardId19,26)                      ;
		No4.RBV_Close.VAL                                                       :=    Mio_GetValueDI(cardId19,27)                      ;

	END_IF;
ELSE
	No4.Engine_Running.VAL                                                  :=    modbusmap[1203].0    ;
	No4.SCR_Allowed_Start.VAL                                               :=    modbusmap[1203].1    ;
	No4.SCR_Allowed_Stop.VAL                                                :=    modbusmap[1203].2    ;
	No4.SCR_Remote_Mode.VAL                                                 :=    modbusmap[1203].3    ;
	No4.Nox_Common_Alarm.VAL                                                :=    modbusmap[1203].4    ;


END_IF;


IF (No4.SCR_Allowed_Start.VAL=1)THEN
 	pulsecount:=pulsecount+1;

	IF(pulsecount>10)THEN
		No4.TierIII_mode_ON:=1;
		pulsecount2:=0;
	END_IF
END_IF
IF (No4.SCR_Allowed_Stop.VAL=1)THEN

 	pulsecount2:=pulsecount2+1;
	IF(pulsecount2>10)THEN
		No4.TierIII_mode_ON:=0;
		pulsecount:=0;
	END_IF
END_IF


	DI_4_19_17( IN := No4.Engine_Running )	;
	DI_4_19_18( IN := No4.SCR_Allowed_Start )	;
	DI_4_19_19( IN := No4.SCR_Allowed_Stop )	;
	DI_4_19_20( IN := No4.SCR_Remote_Mode )	;
	DI_4_19_21( IN := No4.Nox_Common_Alarm )	;


	DI_3_Law_GE.Data.0 :=DI_3_Law_GE.Bits.Engine_Running :=No4.Engine_Running.VAL ;
	DI_3_Law_GE.Data.1 :=DI_3_Law_GE.Bits.SCR_Allowed_Start :=No4.SCR_Allowed_Start.VAL ;
	DI_3_Law_GE.Data.2 :=DI_3_Law_GE.Bits.SCR_Allowed_Stop :=No4.SCR_Allowed_Stop.VAL ;
	DI_3_Law_GE.Data.3 :=DI_3_Law_GE.Bits.SCR_Remote_Mode :=No4.SCR_Remote_Mode.VAL ;
	DI_3_Law_GE.Data.4 :=DI_3_Law_GE.Bits.NOx_Common_Alarm :=No4.Nox_Common_Alarm.VAL ;

	DI_3_AutoFlag_GE.Data.0 :=DI_3_AutoFlag_GE.Bits.Engine_Running :=No4.Engine_Running.Man;
	DI_3_AutoFlag_GE.Data.1 :=DI_3_AutoFlag_GE.Bits.SCR_Allowed_Start :=No4.SCR_Allowed_Start.Man;
	DI_3_AutoFlag_GE.Data.2 :=DI_3_AutoFlag_GE.Bits.SCR_Allowed_Stop :=No4.SCR_Allowed_Stop.Man;
	DI_3_AutoFlag_GE.Data.3 :=DI_3_AutoFlag_GE.Bits.SCR_Remote_Mode :=No4.SCR_Remote_Mode.Man;
	DI_3_AutoFlag_GE.Data.4 :=DI_3_AutoFlag_GE.Bits.NOx_Common_Alarm :=No4.Nox_Common_Alarm.Man;

	DI_3_ManSet_GE.Data.0 :=DI_3_ManSet_GE.Bits.Engine_Running :=No4.Engine_Running.PV;
	DI_3_ManSet_GE.Data.1 :=DI_3_ManSet_GE.Bits.SCR_Allowed_Start :=No4.SCR_Allowed_Start.PV;
	DI_3_ManSet_GE.Data.2 :=DI_3_ManSet_GE.Bits.SCR_Allowed_Stop :=No4.SCR_Allowed_Stop.PV;
	DI_3_ManSet_GE.Data.3 :=DI_3_ManSet_GE.Bits.SCR_Remote_Mode :=No4.SCR_Remote_Mode.PV;
	DI_3_ManSet_GE.Data.4 :=DI_3_ManSet_GE.Bits.NOx_Common_Alarm :=No4.Nox_Common_Alarm.PV;



IF (LP_SET.stControlParam[14].VAL=0) THEN
	IF (cardId25 >0) THEN
		IF(uiShipNo=11)THEN (*3097 modbus & wire *)
			No4.Engine_Load.VAL                                                     :=   ((modbusmap[1268]*0.0133)+4)*65535/20;
		ELSE
			No4.Engine_Load.VAL                                                     :=    AIO_Limit( Mio_GetValueAI(cardId25,1))           ;
		END_IF

		No4.Dosing_Urea_Flowmeter.VAL                                           :=    AIO_Limit( Mio_GetValueAI(cardId25,2))           ;
		No4.Dosing_Air_Flowmeter.VAL                                            :=    AIO_Limit( Mio_GetValueAI(cardId25,3))           ;
		No4.Nox_Concentration.VAL                                               :=    AIO_Limit( Mio_GetValueAI(cardId25,4))           ;
		No4.Dosing_Urea_Inlet_PT.VAL                                            :=    AIO_Limit( Mio_GetValueAI(cardId25,5))           ;
		No4.Dosing_Urea_Outlet_PT.VAL                                           :=    AIO_Limit( Mio_GetValueAI(cardId25,6))           ;
		No4.Dosing_Air_Inlet_PT.VAL                                             :=    AIO_Limit( Mio_GetValueAI(cardId25,7))           ;
		No4.Dosing_Air_Outlet_PT.VAL                                            :=    AIO_Limit( Mio_GetValueAI(cardId25,8))           ;
		No4.Chamber_Inlet_Temp.VAL                                              :=    AIO_Limit( Mio_GetValueAI(cardId25,9))           ;
		No4.Chamber_Outlet_Temp.VAL                                             :=    AIO_Limit( Mio_GetValueAI(cardId25,10))          ;
		No4.Blower_Air_Inlet_PT.VAL                                             :=    AIO_Limit( Mio_GetValueAI(cardId25,11))          ;
		No4.Chamber_PDT.VAL                                                     :=    AIO_Limit( Mio_GetValueAI(cardId25,12))          ;
		No4.RBV_PDT.VAL                                                         :=    AIO_Limit( Mio_GetValueAI(cardId25,13))          ;

		(*No4.Reducing_Agent_Setpoint.VAL:=    									AIO_Limit(Mio_GetValueAI(cardId25,16))             ;*)
		(*No4.Reducing_Agent_Setpoint.VAL  :=NO4.Dosing_Urea_Flowmeter.VAL;*)
	END_IF;
ELSE

	No4.Engine_Load.VAL                                                     :=   HAI_SiLS_CONVERT(IN:=No4.Engine_Load           ,  Val:= modbusmap[1268]/10.0);
	No4.Dosing_Urea_Flowmeter.VAL                                           :=   HAI_SiLS_CONVERT(IN:=No4.Dosing_Urea_Flowmeter ,  Val:= modbusmap[1269]/10.0);
	No4.Dosing_Air_Flowmeter.VAL                                            :=   HAI_SiLS_CONVERT(IN:=No4.Dosing_Air_Flowmeter  ,  Val:= modbusmap[1270]/10.0);
	No4.Nox_Concentration.VAL                                               :=   HAI_SiLS_CONVERT(IN:=No4.Nox_Concentration     ,  Val:= modbusmap[1271]/10.0);
	No4.Dosing_Urea_Inlet_PT.VAL                                            :=   HAI_SiLS_CONVERT(IN:=No4.Dosing_Urea_Inlet_PT  ,  Val:= modbusmap[1272]/10.0);
	No4.Dosing_Urea_Outlet_PT.VAL                                           :=   HAI_SiLS_CONVERT(IN:=No4.Dosing_Urea_Outlet_PT ,  Val:= modbusmap[1273]/10.0);
	No4.Dosing_Air_Inlet_PT.VAL                                             :=   HAI_SiLS_CONVERT(IN:=No4.Dosing_Air_Inlet_PT   ,  Val:= modbusmap[1274]/10.0);
	No4.Dosing_Air_Outlet_PT.VAL                                            :=   HAI_SiLS_CONVERT(IN:=No4.Dosing_Air_Outlet_PT  ,  Val:= modbusmap[1275]/10.0);
	No4.Chamber_Inlet_Temp.VAL                                              :=   HAI_SiLS_CONVERT(IN:=No4.Chamber_Inlet_Temp    ,  Val:= modbusmap[1276]/10.0);
	No4.Chamber_Outlet_Temp.VAL                                             :=   HAI_SiLS_CONVERT(IN:=No4.Chamber_Outlet_Temp   ,  Val:= modbusmap[1277]/10.0);
	No4.Blower_Air_Inlet_PT.VAL                                             :=   HAI_SiLS_CONVERT(IN:=No4.Blower_Air_Inlet_PT   ,  Val:= modbusmap[1278]/10.0);
	No4.Chamber_PDT.VAL                                                     :=   HAI_SiLS_CONVERT(IN:=No4.Chamber_PDT           ,  Val:= modbusmap[1279]/10.0);
	No4.RBV_PDT.VAL                                                         :=   HAI_SiLS_CONVERT(IN:=No4.RBV_PDT               ,  Val:= modbusmap[1280]/10.0);

END_IF;

	AI_6_25_1( IN := No4.Engine_Load);
	AI_6_25_2( IN := No4.Dosing_Urea_Flowmeter);
	AI_6_25_3( IN := No4.Dosing_Air_Flowmeter);
	AI_6_25_4( IN := No4.Nox_Concentration);
	AI_6_25_5( IN := No4.Dosing_Urea_Inlet_PT);
	AI_6_25_6( IN := No4.Dosing_Urea_Outlet_PT);
	AI_6_25_7( IN := No4.Dosing_Air_Inlet_PT);
	AI_6_25_8( IN := No4.Dosing_Air_Outlet_PT);
	AI_6_25_9( IN := No4.Chamber_Inlet_Temp);
	AI_6_25_10( IN := No4.Chamber_Outlet_Temp);
	AI_6_25_11( IN := No4.Blower_Air_Inlet_PT);
	AI_6_25_12( IN := No4.Chamber_PDT );
	AI_6_25_13( IN := No4.RBV_PDT);

	LIDosingSP(	(*input value*)			In1:= No4.Engine_Load.PV ,
				(*input DATA table*)	iC:= No4.stA4Dosing,
				(*OUTPUT DATA table*)	iB:= No4.stC4Dosing,
				(*Array number*)		MaxID:= No4.GE_SET.uiDosingLaw,
				(*output value*)		Out1=>rOutputSet_ReducingSP);

	DosingSetPoint:= rOutputSet_ReducingSP;
	No4.Reducing_Agent_Setpoint.VAL:= (DosingSetPoint*((65536*4)/5)/(No4.Reducing_Agent_Setpoint.HV - No4.Reducing_Agent_Setpoint.LV)) + 65536/5;

	AI_6_25_16( IN := No4.Reducing_Agent_Setpoint);
	AI_DosingFM_NO4( IN := No4.Dosing_Urea_Flowmeter, rIn:=No4.Reducing_Agent_Setpoint.PV);


END_PROGRAM