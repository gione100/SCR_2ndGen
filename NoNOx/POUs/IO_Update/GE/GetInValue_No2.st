PROGRAM GetInValue_No2
VAR
(*   diAutoMan:HDIFB; *)


	DI_3_18_17	:    	 HDI		;
	DI_3_18_18	:    	 HDI		;
	DI_3_18_19	:    	 HDI		;
	DI_3_18_20	:    	 HDI		;
	DI_3_18_21	:    	 HDI		;
	DI_3_18_22	:    	 HDI		;
	DI_3_18_23	:    	 HDI		;
	DI_3_18_24	:    	 HDI		;
	DI_3_18_25	:    	 HDI		;
	DI_3_18_26	:    	 HDI		;
	DI_3_18_27	:    	 HDI		;
	DI_3_18_28	:    	 HDI		;
	DI_3_18_29	:    	 HDI		;
	DI_3_18_30	:    	 HDI		;
	DI_3_18_31	:    	 HDI		;
	DI_3_18_32	:    	 HDI		;

	AI_4_23_1:   HAI         ;
	AI_4_23_2 :   HAI         ;
	AI_4_23_3 :   HAI         ;
	AI_4_23_4 :   HAI         ;
	AI_4_23_5 :   HAI         ;
	AI_4_23_6 :   HAI         ;
	AI_4_23_7 :   HAI         ;
	AI_4_23_8 :   HAI         ;
	AI_4_23_9 :   HAI         ;
	AI_4_23_10 :   HAI         ;
	AI_4_23_11 :   HAI         ;
	AI_4_23_12 :   HAI         ;
	AI_4_23_13 :   HAI         ;
	AI_4_23_14 :   HAI         ;
	AI_4_23_15 :   HAI         ;
	AI_4_23_16 :   HAI         ;
	AI_DosingFM_NO2: HAI_Compare;
	pulsecount: INT;
	pulsecount2: INT;

	LIDosingSP:LinearInterpolation;
	DosingSetPoint: REAL;
	rOutputSet_ReducingSP: REAL;
END_VAR
(*  DI Check *)

IF (LP_SET.stSystemParam[3].VAL=1 AND LP_SET.stSystemParam[7].VAL =1)THEN (*Ge type on and no2 engine on*)
	IF(cardId18 >0 AND uiShipNo=11)THEN (*3097 modbus & wire *)
		No2.Engine_Running.VAL                                                  :=    modbusmap[1201].0;
		No2.SCR_Allowed_Start.VAL                                               :=    modbusmap[1201].1;
		No2.SCR_Allowed_Stop.VAL                                                :=    modbusmap[1201].2;
		No2.SCR_Remote_Mode.VAL                                                 :=    Mio_GetValueDI(cardId18,20);
		No2.Nox_Common_Alarm.VAL                                                :=    Mio_GetValueDI(cardId18,21);
		(*No2.Low_Sulfur_Fuel_Supplied_value                                  	:=    modbusmap[1201].14;  -> move GetDIValue_CMN *)

	ELSIF (cardId18 >0) THEN
		No2.Engine_Running.VAL                                                  :=    Mio_GetValueDI(cardId18,17)                       ;
		No2.SCR_Allowed_Start.VAL                                               :=    Mio_GetValueDI(cardId18,18)                       ;
		No2.SCR_Allowed_Stop.VAL                                                :=    Mio_GetValueDI(cardId18,19)                       ;
		No2.SCR_Remote_Mode.VAL                                                 :=    Mio_GetValueDI(cardId18,20)                       ;
		No2.Nox_Common_Alarm.VAL                                                :=    Mio_GetValueDI(cardId18,21)                       ;
		No2.Engage_SCR.VAL                                                      :=    Mio_GetValueDI(cardId18,22)                       ;
		No2.Bypass_Remote_Mode.VAL                                              :=    Mio_GetValueDI(cardId18,23)                       ;
		No2.RSV_Open.VAL                                                        :=    Mio_GetValueDI(cardId18,24)                       ;
		No2.RSV_Close.VAL                                                       :=    Mio_GetValueDI(cardId18,25)                       ;
		No2.RBV_Open.VAL                                                        :=    Mio_GetValueDI(cardId18,26)                      ;
		No2.RBV_Close.VAL                                                       :=    Mio_GetValueDI(cardId18,27)                      ;


	END_IF;
ELSE
	No2.Engine_Running.VAL                                                  :=    modbusmap[1201].0    ;
	No2.SCR_Allowed_Start.VAL                                               :=    modbusmap[1201].1    ;
	No2.SCR_Allowed_Stop.VAL                                                :=    modbusmap[1201].2    ;
	No2.SCR_Remote_Mode.VAL                                                 :=    modbusmap[1201].3    ;
	No2.Nox_Common_Alarm.VAL                                                :=    modbusmap[1201].4    ;

END_IF;


IF (No2.SCR_Allowed_Start.VAL=1)THEN
 	pulsecount:=pulsecount+1;
	IF(pulsecount>10)THEN
		No2.TierIII_mode_ON:=1;
		pulsecount2:=0;
	END_IF
END_IF
IF (No2.SCR_Allowed_Stop.VAL=1)THEN

 	pulsecount2:=pulsecount2+1;
	IF(pulsecount2>10)THEN
		No2.TierIII_mode_ON:=0;
		pulsecount:=0;
	END_IF
END_IF

	DI_3_18_17( IN := No2.Engine_Running )	;
	DI_3_18_18( IN := No2.SCR_Allowed_Start )	;
	DI_3_18_19( IN := No2.SCR_Allowed_Stop )	;
	DI_3_18_20( IN := No2.SCR_Remote_Mode )	;
	DI_3_18_21( IN := No2.Nox_Common_Alarm )	;
	DI_3_18_22( IN := No2.Engage_SCR)	;
	DI_3_18_23( IN := No2.Bypass_Remote_Mode )	;
	DI_3_18_24( IN := No2.RSV_Open )	;
	DI_3_18_25( IN := No2.RSV_Close )	;
	DI_3_18_26( IN := No2.RBV_Open )	;
	DI_3_18_27( IN := No2.RBV_Close )	;
	DI_3_18_28( IN := No2.RBV_Close )	;

	DI_1_Law_GE.Data.0 :=DI_1_Law_GE.Bits.Engine_Running :=No1.Engine_Running.VAL ;
	DI_1_Law_GE.Data.1 :=DI_1_Law_GE.Bits.SCR_Allowed_Start :=No2.SCR_Allowed_Start.VAL ;
	DI_1_Law_GE.Data.2 :=DI_1_Law_GE.Bits.SCR_Allowed_Stop :=No2.SCR_Allowed_Stop.VAL ;
	DI_1_Law_GE.Data.3 :=DI_1_Law_GE.Bits.SCR_Remote_Mode :=No2.SCR_Remote_Mode.VAL ;
	DI_1_Law_GE.Data.4 :=DI_1_Law_GE.Bits.NOx_Common_Alarm :=No2.Nox_Common_Alarm.VAL ;

	DI_1_AutoFlag_GE.Data.0 :=DI_1_AutoFlag_GE.Bits.Engine_Running :=No2.Engine_Running.Man;
	DI_1_AutoFlag_GE.Data.1 :=DI_1_AutoFlag_GE.Bits.SCR_Allowed_Start :=No2.SCR_Allowed_Start.Man;
	DI_1_AutoFlag_GE.Data.2 :=DI_1_AutoFlag_GE.Bits.SCR_Allowed_Stop :=No2.SCR_Allowed_Stop.Man;
	DI_1_AutoFlag_GE.Data.3 :=DI_1_AutoFlag_GE.Bits.SCR_Remote_Mode :=No2.SCR_Remote_Mode.Man;
	DI_1_AutoFlag_GE.Data.4 :=DI_1_AutoFlag_GE.Bits.NOx_Common_Alarm :=No2.Nox_Common_Alarm.Man;

	DI_1_ManSet_GE.Data.0 :=DI_1_ManSet_GE.Bits.Engine_Running :=No2.Engine_Running.PV;
	DI_1_ManSet_GE.Data.1 :=DI_1_ManSet_GE.Bits.SCR_Allowed_Start :=No2.SCR_Allowed_Start.PV;
	DI_1_ManSet_GE.Data.2 :=DI_1_ManSet_GE.Bits.SCR_Allowed_Stop :=No2.SCR_Allowed_Stop.PV;
	DI_1_ManSet_GE.Data.3 :=DI_1_ManSet_GE.Bits.SCR_Remote_Mode :=No2.SCR_Remote_Mode.PV;
	DI_1_ManSet_GE.Data.4 :=DI_1_ManSet_GE.Bits.NOx_Common_Alarm :=No2.Nox_Common_Alarm.PV;


IF (LP_SET.stControlParam[14].VAL=0) THEN
	IF (cardId23 >0) THEN
		IF(uiShipNo=11)THEN (*3097 modbus & wire *)
			No2.Engine_Load.VAL  :=  ((modbusmap[1236]*0.0133)+4)*65535/20;
		ELSE
			No2.Engine_Load.VAL :=    AIO_Limit( Mio_GetValueAI(cardId23,1))           ;
		END_IF


		No2.Dosing_Urea_Flowmeter.VAL                                           :=    AIO_Limit( Mio_GetValueAI(cardId23,2))           ;
		No2.Dosing_Air_Flowmeter.VAL                                            :=    AIO_Limit( Mio_GetValueAI(cardId23,3))           ;
		No2.Nox_Concentration.VAL                                               :=    AIO_Limit( Mio_GetValueAI(cardId23,4))           ;
		No2.Dosing_Urea_Inlet_PT.VAL                                            :=    AIO_Limit( Mio_GetValueAI(cardId23,5))           ;
		No2.Dosing_Urea_Outlet_PT.VAL                                           :=    AIO_Limit( Mio_GetValueAI(cardId23,6))           ;
		No2.Dosing_Air_Inlet_PT.VAL                                             :=    AIO_Limit( Mio_GetValueAI(cardId23,7))           ;
		No2.Dosing_Air_Outlet_PT.VAL                                            :=    AIO_Limit( Mio_GetValueAI(cardId23,8))           ;
		No2.Chamber_Inlet_Temp.VAL                                              :=    AIO_Limit( Mio_GetValueAI(cardId23,9))           ;
		No2.Chamber_Outlet_Temp.VAL                                             :=    AIO_Limit( Mio_GetValueAI(cardId23,10))          ;
		No2.Blower_Air_Inlet_PT.VAL                                             :=    AIO_Limit( Mio_GetValueAI(cardId23,11))          ;
		No2.Chamber_PDT.VAL                                                     :=    AIO_Limit( Mio_GetValueAI(cardId23,12))          ;
		No2.RBV_PDT.VAL                                                         :=    AIO_Limit( Mio_GetValueAI(cardId23,13))          ;

(*		No2.Reducing_Agent_Setpoint.VAL    									:=AIO_Limit(Mio_GetValueAI(cardId23,16))             ;*)

	(*	No2.Reducing_Agent_Setpoint.VAL    										:=NO2.Dosing_Urea_Flowmeter.VAL;*)
	END_IF;
ELSE
 	No2.Engine_Load.VAL                                                     :=  HAI_SiLS_CONVERT(IN:=No2.Engine_Load           ,  Val:= modbusmap[1236]/10.0 );
	No2.Dosing_Urea_Flowmeter.VAL                                           :=  HAI_SiLS_CONVERT(IN:=No2.Dosing_Urea_Flowmeter ,  Val:= modbusmap[1237]/10.0 );
	No2.Dosing_Air_Flowmeter.VAL                                            :=  HAI_SiLS_CONVERT(IN:=No2.Dosing_Air_Flowmeter  ,  Val:= modbusmap[1238]/10.0 );
	No2.Nox_Concentration.VAL                                               :=  HAI_SiLS_CONVERT(IN:=No2.Nox_Concentration     ,  Val:= modbusmap[1239]/10.0 );
	No2.Dosing_Urea_Inlet_PT.VAL                                            :=  HAI_SiLS_CONVERT(IN:=No2.Dosing_Urea_Inlet_PT  ,  Val:= modbusmap[1240]/10.0 );
	No2.Dosing_Urea_Outlet_PT.VAL                                           :=  HAI_SiLS_CONVERT(IN:=No2.Dosing_Urea_Outlet_PT ,  Val:= modbusmap[1241]/10.0 );
	No2.Dosing_Air_Inlet_PT.VAL                                             :=  HAI_SiLS_CONVERT(IN:=No2.Dosing_Air_Inlet_PT   ,  Val:= modbusmap[1242]/10.0 );
	No2.Dosing_Air_Outlet_PT.VAL                                            :=  HAI_SiLS_CONVERT(IN:=No2.Dosing_Air_Outlet_PT  ,  Val:= modbusmap[1243]/10.0 );
	No2.Chamber_Inlet_Temp.VAL                                              :=  HAI_SiLS_CONVERT(IN:=No2.Chamber_Inlet_Temp    ,  Val:= modbusmap[1244]/10.0 );
	No2.Chamber_Outlet_Temp.VAL                                             :=  HAI_SiLS_CONVERT(IN:=No2.Chamber_Outlet_Temp   ,  Val:= modbusmap[1245]/10.0 );
	No2.Blower_Air_Inlet_PT.VAL                                             :=  HAI_SiLS_CONVERT(IN:=No2.Blower_Air_Inlet_PT   ,  Val:= modbusmap[1246]/10.0 );
	No2.Chamber_PDT.VAL                                                     :=  HAI_SiLS_CONVERT(IN:=No2.Chamber_PDT           ,  Val:= modbusmap[1247]/10.0 );
	No2.RBV_PDT.VAL                                                         :=  HAI_SiLS_CONVERT(IN:=No2.RBV_PDT               ,  Val:= modbusmap[1248]/10.0 );

END_IF;

	AI_4_23_1( IN := No2.Engine_Load);
	AI_4_23_2( IN := No2.Dosing_Urea_Flowmeter);
	AI_4_23_3( IN := No2.Dosing_Air_Flowmeter);
	AI_4_23_4( IN := No2.Nox_Concentration);
	AI_4_23_5( IN := No2.Dosing_Urea_Inlet_PT);
	AI_4_23_6( IN := No2.Dosing_Urea_Outlet_PT);
	AI_4_23_7( IN := No2.Dosing_Air_Inlet_PT);
	AI_4_23_8( IN := No2.Dosing_Air_Outlet_PT);
	AI_4_23_9( IN := No2.Chamber_Inlet_Temp);
	AI_4_23_10( IN := No2.Chamber_Outlet_Temp);
	AI_4_23_11( IN := No2.Blower_Air_Inlet_PT);
	AI_4_23_12( IN := No2.Chamber_PDT );
	AI_4_23_13( IN := No2.RBV_PDT);

	LIDosingSP(	(*input value*)			In1:= No2.Engine_Load.PV ,
				(*input DATA table*)	iC:= No2.stA4Dosing,
				(*OUTPUT DATA table*)	iB:= No2.stC4Dosing,
				(*Array number*)		MaxID:= No2.GE_SET.uiDosingLaw,
				(*output value*)		Out1=>rOutputSet_ReducingSP);

	DosingSetPoint:= rOutputSet_ReducingSP;
	No2.Reducing_Agent_Setpoint.VAL:= (DosingSetPoint*((65536*4)/5)/(No2.Reducing_Agent_Setpoint.HV - No2.Reducing_Agent_Setpoint.LV)) + 65536/5;

	AI_4_23_16( IN := No2.Reducing_Agent_Setpoint);
	AI_DosingFM_NO2( IN := No2.Dosing_Urea_Flowmeter, rIn:=No2.Reducing_Agent_Setpoint.PV);

END_PROGRAM