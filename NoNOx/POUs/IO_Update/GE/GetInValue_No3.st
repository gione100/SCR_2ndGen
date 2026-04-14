PROGRAM GetInValue_No3
VAR
(*   diAutoMan:HDIFB; *)

	DI_4_19_1	:    	 HDI		;
	DI_4_19_2	:    	 HDI		;
	DI_4_19_3	:    	 HDI		;
	DI_4_19_4	:    	 HDI		;
	DI_4_19_5	:    	 HDI		;
	DI_4_19_6	:    	 HDI		;
	DI_4_19_7	:    	 HDI		;
	DI_4_19_8	:    	 HDI		;
	DI_4_19_9	:    	 HDI		;
	DI_4_19_10	:    	 HDI		;
	DI_4_19_11	:    	 HDI		;
	DI_4_19_12	:    	 HDI		;
	DI_4_19_13	:    	 HDI		;
	DI_4_19_14	:    	 HDI		;
	DI_4_19_15	:    	 HDI		;
	DI_4_19_16	:    	 HDI		;

	AI_5_24_1:   HAI         ;
	AI_5_24_2 :   HAI         ;
	AI_5_24_3 :   HAI         ;
	AI_5_24_4 :   HAI         ;
	AI_5_24_5 :   HAI         ;
	AI_5_24_6 :   HAI         ;
	AI_5_24_7 :   HAI         ;
	AI_5_24_8 :   HAI         ;
	AI_5_24_9 :   HAI         ;
	AI_5_24_10 :   HAI         ;
	AI_5_24_11 :   HAI         ;
	AI_5_24_12 :   HAI         ;
	AI_5_24_13 :   HAI         ;
	AI_5_24_14 :   HAI         ;
	AI_5_24_15 :   HAI         ;
	AI_5_24_16 :   HAI         ;
	AI_DosingFM_NO3: HAI_Compare;
	pulsecount: INT;
	pulsecount2: INT;

	LIDosingSP:LinearInterpolation;
	DosingSetPoint: REAL;
	rOutputSet_ReducingSP: REAL;

	inputvalue: DINT;
	inputvaluef: MIO_RETVALUE_LREAL;
END_VAR
(*  DI Check *)

IF (LP_SET.stSystemParam[3].VAL=1 AND LP_SET.stSystemParam[8].VAL =1)THEN (*Ge type on and no3 engine on*)
	IF(cardId19 >0 AND uiShipNo=11)THEN (*3097 modbus & wire *)
		No3.Engine_Running.VAL                                                  :=    modbusmap[1202].0;
		No3.SCR_Allowed_Start.VAL                                               :=    modbusmap[1202].1;
		No3.SCR_Allowed_Stop.VAL                                                :=    modbusmap[1202].2;
		No3.SCR_Remote_Mode.VAL                                                 :=    Mio_GetValueDI(cardId19,4);
		No3.Nox_Common_Alarm.VAL                                                :=    Mio_GetValueDI(cardId19,5);

	ELSIF (cardId19 >0) THEN
		No3.Engine_Running.VAL                                                  :=    Mio_GetValueDI(cardId19,1)                       ;
		No3.SCR_Allowed_Start.VAL                                               :=    Mio_GetValueDI(cardId19,2)                       ;
		No3.SCR_Allowed_Stop.VAL                                                :=    Mio_GetValueDI(cardId19,3)                       ;
		No3.SCR_Remote_Mode.VAL                                                 :=    Mio_GetValueDI(cardId19,4)                       ;
		No3.Nox_Common_Alarm.VAL                                                :=    Mio_GetValueDI(cardId19,5)                       ;
		No3.Engage_SCR.VAL                                                      :=    Mio_GetValueDI(cardId19,6)                       ;
		No3.Bypass_Remote_Mode.VAL                                              :=    Mio_GetValueDI(cardId19,7)                       ;
		No3.RSV_Open.VAL                                                        :=    Mio_GetValueDI(cardId19,8)                       ;
		No3.RSV_Close.VAL                                                       :=    Mio_GetValueDI(cardId19,9)                       ;
		No3.RBV_Open.VAL                                                        :=    Mio_GetValueDI(cardId19,10)                      ;
		No3.RBV_Close.VAL                                                       :=    Mio_GetValueDI(cardId19,11)                      ;

	END_IF;
ELSE
	No3.Engine_Running.VAL                                                  :=    modbusmap[1202].0    ;
	No3.SCR_Allowed_Start.VAL                                               :=    modbusmap[1202].1    ;
	No3.SCR_Allowed_Stop.VAL                                                :=    modbusmap[1202].2    ;
	No3.SCR_Remote_Mode.VAL                                                 :=    modbusmap[1202].3    ;
	No3.Nox_Common_Alarm.VAL                                                :=    modbusmap[1202].4    ;


END_IF;


IF (No3.SCR_Allowed_Start.VAL=1)THEN
 	pulsecount:=pulsecount+1;

	IF(pulsecount>10)THEN
		No3.TierIII_mode_ON:=1;
		pulsecount2:=0;
	END_IF
END_IF
IF (No3.SCR_Allowed_Stop.VAL=1)THEN

 	pulsecount2:=pulsecount2+1;
	IF(pulsecount2>10)THEN
		No3.TierIII_mode_ON:=0;
		pulsecount:=0;
	END_IF
END_IF

	DI_4_19_1( IN := No3.Engine_Running )	;
	DI_4_19_2( IN := No3.SCR_Allowed_Start )	;
	DI_4_19_3( IN := No3.SCR_Allowed_Stop )	;
	DI_4_19_4( IN := No3.SCR_Remote_Mode )	;
	DI_4_19_5( IN := No3.Nox_Common_Alarm )	;
	DI_4_19_6( IN := No3.Engage_SCR)	;
	DI_4_19_7( IN := No3.Bypass_Remote_Mode )	;
	DI_4_19_8( IN := No3.RSV_Open )	;
	DI_4_19_9( IN := No3.RSV_Close )	;
	DI_4_19_10( IN := No3.RBV_Open )	;
	DI_4_19_11( IN := No3.RBV_Close )	;
	DI_4_19_12( IN := No3.RBV_Close )	;


	DI_2_Law_GE.Data.0 :=DI_2_Law_GE.Bits.Engine_Running :=No3.Engine_Running.VAL ;
	DI_2_Law_GE.Data.1 :=DI_2_Law_GE.Bits.SCR_Allowed_Start :=No3.SCR_Allowed_Start.VAL ;
	DI_2_Law_GE.Data.2 :=DI_2_Law_GE.Bits.SCR_Allowed_Stop :=No3.SCR_Allowed_Stop.VAL ;
	DI_2_Law_GE.Data.3 :=DI_2_Law_GE.Bits.SCR_Remote_Mode :=No3.SCR_Remote_Mode.VAL ;
	DI_2_Law_GE.Data.4 :=DI_2_Law_GE.Bits.NOx_Common_Alarm :=No3.Nox_Common_Alarm.VAL ;

	DI_2_AutoFlag_GE.Data.0 :=DI_2_AutoFlag_GE.Bits.Engine_Running :=No3.Engine_Running.Man;
	DI_2_AutoFlag_GE.Data.1 :=DI_2_AutoFlag_GE.Bits.SCR_Allowed_Start :=No3.SCR_Allowed_Start.Man;
	DI_2_AutoFlag_GE.Data.2 :=DI_2_AutoFlag_GE.Bits.SCR_Allowed_Stop :=No3.SCR_Allowed_Stop.Man;
	DI_2_AutoFlag_GE.Data.3 :=DI_2_AutoFlag_GE.Bits.SCR_Remote_Mode :=No3.SCR_Remote_Mode.Man;
	DI_2_AutoFlag_GE.Data.4 :=DI_2_AutoFlag_GE.Bits.NOx_Common_Alarm :=No3.Nox_Common_Alarm.Man;

	DI_2_ManSet_GE.Data.0 :=DI_2_ManSet_GE.Bits.Engine_Running :=No3.Engine_Running.PV;
	DI_2_ManSet_GE.Data.1 :=DI_2_ManSet_GE.Bits.SCR_Allowed_Start :=No3.SCR_Allowed_Start.PV;
	DI_2_ManSet_GE.Data.2 :=DI_2_ManSet_GE.Bits.SCR_Allowed_Stop :=No3.SCR_Allowed_Stop.PV;
	DI_2_ManSet_GE.Data.3 :=DI_2_ManSet_GE.Bits.SCR_Remote_Mode :=No3.SCR_Remote_Mode.PV;
	DI_2_ManSet_GE.Data.4 :=DI_2_ManSet_GE.Bits.NOx_Common_Alarm :=No3.Nox_Common_Alarm.PV;


IF (LP_SET.stControlParam[14].VAL=0) THEN
	IF (cardId24 >0) THEN
		IF(uiShipNo=11)THEN (*3097 modbus & wire *)
			No3.Engine_Load.VAL                                                     :=   ((modbusmap[1252]*0.0133)+4)*65535/20;
		ELSE
			No3.Engine_Load.VAL                                                     :=    AIO_Limit( Mio_GetValueAI(cardId24,1))           ;
		END_IF

		No3.Dosing_Urea_Flowmeter.VAL                                           :=    AIO_Limit( Mio_GetValueAI(cardId24,2))           ;
		No3.Dosing_Air_Flowmeter.VAL                                            :=    AIO_Limit( Mio_GetValueAI(cardId24,3))           ;
		No3.Nox_Concentration.VAL                                               :=    AIO_Limit( Mio_GetValueAI(cardId24,4))           ;

		No3.Dosing_Urea_Inlet_PT.VAL                                            :=    AIO_Limit( Mio_GetValueAI(cardId24,5))           ;
		No3.Dosing_Urea_Outlet_PT.VAL                                           :=    AIO_Limit( Mio_GetValueAI(cardId24,6))           ;
		No3.Dosing_Air_Inlet_PT.VAL                                             :=    AIO_Limit( Mio_GetValueAI(cardId24,7))           ;
		No3.Dosing_Air_Outlet_PT.VAL                                            :=    AIO_Limit( Mio_GetValueAI(cardId24,8))           ;
		No3.Chamber_Inlet_Temp.VAL                                              :=    AIO_Limit( Mio_GetValueAI(cardId24,9))           ;
		No3.Chamber_Outlet_Temp.VAL                                             :=    AIO_Limit( Mio_GetValueAI(cardId24,10))          ;
		No3.Blower_Air_Inlet_PT.VAL                                             :=    AIO_Limit( Mio_GetValueAI(cardId24,11))          ;
		No3.Chamber_PDT.VAL                                                     :=    AIO_Limit( Mio_GetValueAI(cardId24,12))          ;
		No3.RBV_PDT.VAL                                                         :=    AIO_Limit( Mio_GetValueAI(cardId24,13))          ;

		(*No3.Reducing_Agent_Setpoint.VAL    									:=AIO_Limit(Mio_GetValueAI(cardId24,16))             ;*)
	(*No3.Reducing_Agent_Setpoint.VAL  :=NO3.Dosing_Urea_Flowmeter.VAL;*)
	END_IF;
ELSE

	No3.Engine_Load.VAL                                                     :=   HAI_SiLS_CONVERT(IN:=No3.Engine_Load           ,  Val:= modbusmap[1252]/10.0);
	No3.Dosing_Urea_Flowmeter.VAL                                           :=   HAI_SiLS_CONVERT(IN:=No3.Dosing_Urea_Flowmeter ,  Val:= modbusmap[1253]/10.0);
	No3.Dosing_Air_Flowmeter.VAL                                            :=   HAI_SiLS_CONVERT(IN:=No3.Dosing_Air_Flowmeter  ,  Val:= modbusmap[1254]/10.0);
	No3.Nox_Concentration.VAL                                               :=   HAI_SiLS_CONVERT(IN:=No3.Nox_Concentration     ,  Val:= modbusmap[1255]/10.0);
	No3.Dosing_Urea_Inlet_PT.VAL                                            :=   HAI_SiLS_CONVERT(IN:=No3.Dosing_Urea_Inlet_PT  ,  Val:= modbusmap[1256]/10.0);
	No3.Dosing_Urea_Outlet_PT.VAL                                           :=   HAI_SiLS_CONVERT(IN:=No3.Dosing_Urea_Outlet_PT ,  Val:= modbusmap[1257]/10.0);
	No3.Dosing_Air_Inlet_PT.VAL                                             :=   HAI_SiLS_CONVERT(IN:=No3.Dosing_Air_Inlet_PT   ,  Val:= modbusmap[1258]/10.0);
	No3.Dosing_Air_Outlet_PT.VAL                                            :=   HAI_SiLS_CONVERT(IN:=No3.Dosing_Air_Outlet_PT  ,  Val:= modbusmap[1259]/10.0);
	No3.Chamber_Inlet_Temp.VAL                                              :=   HAI_SiLS_CONVERT(IN:=No3.Chamber_Inlet_Temp    ,  Val:= modbusmap[1260]/10.0);
	No3.Chamber_Outlet_Temp.VAL                                             :=   HAI_SiLS_CONVERT(IN:=No3.Chamber_Outlet_Temp   ,  Val:= modbusmap[1261]/10.0);
	No3.Blower_Air_Inlet_PT.VAL                                             :=   HAI_SiLS_CONVERT(IN:=No3.Blower_Air_Inlet_PT   ,  Val:= modbusmap[1262]/10.0);
	No3.Chamber_PDT.VAL                                                     :=   HAI_SiLS_CONVERT(IN:=No3.Chamber_PDT           ,  Val:= modbusmap[1263]/10.0);
	No3.RBV_PDT.VAL                                                         :=   HAI_SiLS_CONVERT(IN:=No3.RBV_PDT               ,  Val:= modbusmap[1264]/10.0);

END_IF;

	AI_5_24_1( IN := No3.Engine_Load);
	AI_5_24_2( IN := No3.Dosing_Urea_Flowmeter);
	AI_5_24_3( IN := No3.Dosing_Air_Flowmeter);
	AI_5_24_4( IN := No3.Nox_Concentration);
	AI_5_24_5( IN := No3.Dosing_Urea_Inlet_PT);
	AI_5_24_6( IN := No3.Dosing_Urea_Outlet_PT);
	AI_5_24_7( IN := No3.Dosing_Air_Inlet_PT);
	AI_5_24_8( IN := No3.Dosing_Air_Outlet_PT);
	AI_5_24_9( IN := No3.Chamber_Inlet_Temp);
	AI_5_24_10( IN := No3.Chamber_Outlet_Temp);
	AI_5_24_11( IN := No3.Blower_Air_Inlet_PT);
	AI_5_24_12( IN := No3.Chamber_PDT );
	AI_5_24_13( IN := No3.RBV_PDT);



	LIDosingSP(	(*input value*)			In1:= No3.Engine_Load.PV ,
				(*input DATA table*)	iC:= No3.stA4Dosing,
				(*OUTPUT DATA table*)	iB:= No3.stC4Dosing,
				(*Array number*)		MaxID:= No3.GE_SET.uiDosingLaw,
				(*output value*)		Out1=>rOutputSet_ReducingSP);

	DosingSetPoint:= rOutputSet_ReducingSP;
	No3.Reducing_Agent_Setpoint.VAL:= (DosingSetPoint*((65536*4)/5)/(No3.Reducing_Agent_Setpoint.HV - No3.Reducing_Agent_Setpoint.LV)) + 65536/5;

	AI_5_24_16( IN := No3.Reducing_Agent_Setpoint);
	AI_DosingFM_NO3( IN := No3.Dosing_Urea_Flowmeter, rIn:=No3.Reducing_Agent_Setpoint.PV);


END_PROGRAM