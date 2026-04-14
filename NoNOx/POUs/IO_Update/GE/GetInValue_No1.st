PROGRAM GetInValue_No1
VAR
(*   diAutoMan:HDIFB; *)
	DI_3_18_1	:    	 HDI		;
	DI_3_18_2	:    	 HDI		;
	DI_3_18_3	:    	 HDI		;
	DI_3_18_4	:    	 HDI		;
	DI_3_18_5	:    	 HDI		;
	DI_3_18_6	:    	 HDI		;
	DI_3_18_7	:    	 HDI		;
	DI_3_18_8	:    	 HDI		;
	DI_3_18_9	:    	 HDI		;
	DI_3_18_10	:    	 HDI		;
	DI_3_18_11	:    	 HDI		;
	DI_3_18_12	:    	 HDI		;
	DI_3_18_13	:    	 HDI		;
	DI_3_18_14	:    	 HDI		;
	DI_3_18_15	:    	 HDI		;
	DI_3_18_16	:    	 HDI		;

	AI_3_22_1:   HAI         ;
	AI_3_22_2 :   HAI         ;
	AI_3_22_3 :   HAI         ;
	AI_3_22_4 :   HAI         ;
	AI_3_22_5 :   HAI         ;
	AI_3_22_6 :   HAI         ;
	AI_3_22_7 :   HAI         ;
	AI_3_22_8 :   HAI         ;
	AI_3_22_9 :   HAI         ;
	AI_3_22_10 :   HAI         ;
	AI_3_22_11 :   HAI         ;
	AI_3_22_12 :   HAI         ;
	AI_3_22_13 :   HAI         ;
	AI_3_22_14 :   HAI         ;
	AI_3_22_15 :   HAI         ;
	AI_3_22_16 :   HAI         ;

	AI_DosingFM_NO1: HAI_Compare;

	pulsecount: INT;
	pulsecount2: INT;
	TierIII_mode_on: BOOL;

	LIDosingSP:LinearInterpolation;
	DosingSetPoint: REAL;
	rOutputSet_ReducingSP: REAL;
	test: REAL;
	nox_control_line: REAL;
	NOxcontroloverflag: BOOL;
	LInoxTarget: LinearInterpolation;
	rOutputSet_NOXTarget: REAL;
	NOx_error: REAL;
	PIDFirstTimeReleaseDelay: UINT:=200;
	Check_NOX_Target_deviation:REAL := 10; (*ppm*)
END_VAR
(*  DI Check *)
IF (LP_SET.stSystemParam[3].VAL=1 AND LP_SET.stSystemParam[6].VAL =1)THEN (*Ge type on and no1 engine on*)
	IF(cardId18 >0 AND uiShipNo=11)THEN (*3097 modbus & wire *)
		No1.Engine_Running.VAL                                                  :=    modbusmap[1200].0    ;
		No1.SCR_Allowed_Start.VAL                                               :=    modbusmap[1200].1    ;
		No1.SCR_Allowed_Stop.VAL                                                :=    modbusmap[1200].2    ;
		No1.SCR_Remote_Mode.VAL                                                 :=    Mio_GetValueDI(cardId18,4)                       ;
		No1.Nox_Common_Alarm.VAL                                                :=    Mio_GetValueDI(cardId18,5)                       ;

	ELSIF (cardId18 >0) THEN
		No1.Engine_Running.VAL                                                  :=    Mio_GetValueDI(cardId18,1)                       ;
		No1.SCR_Allowed_Start.VAL                                               :=    Mio_GetValueDI(cardId18,2)                       ;
		No1.SCR_Allowed_Stop.VAL                                                :=    Mio_GetValueDI(cardId18,3)                       ;
		No1.SCR_Remote_Mode.VAL                                                 :=    Mio_GetValueDI(cardId18,4)                       ;
		No1.Nox_Common_Alarm.VAL                                                :=    Mio_GetValueDI(cardId18,5)                       ;
		No1.Engage_SCR.VAL                                                      :=    Mio_GetValueDI(cardId18,6)                       ;
		No1.Bypass_Remote_Mode.VAL                                              :=    Mio_GetValueDI(cardId18,7)                       ;
		No1.RSV_Open.VAL                                                        :=    Mio_GetValueDI(cardId18,8)                       ;
		No1.RSV_Close.VAL                                                       :=    Mio_GetValueDI(cardId18,9)                       ;
		No1.RBV_Open.VAL                                                        :=    Mio_GetValueDI(cardId18,10)                      ;
		No1.RBV_Close.VAL                                                       :=    Mio_GetValueDI(cardId18,11)                      ;

	END_IF;
ELSE
	No1.Engine_Running.VAL                                                  :=    modbusmap[1200].0    ;
	No1.SCR_Allowed_Start.VAL                                               :=    modbusmap[1200].1    ;
	No1.SCR_Allowed_Stop.VAL                                                :=    modbusmap[1200].2    ;
	No1.SCR_Remote_Mode.VAL                                                 :=    modbusmap[1200].3    ;
	No1.Nox_Common_Alarm.VAL                                                :=    modbusmap[1200].4    ;
	No1.Engage_SCR.VAL                                                      :=    modbusmap[1200].5    ;
	No1.Bypass_Remote_Mode.VAL                                              :=    modbusmap[1200].6    ;
	No1.RSV_Open.VAL                                                        :=    modbusmap[1200].7    ;
	No1.RSV_Close.VAL                                                       :=    modbusmap[1200].8    ;
	No1.RBV_Open.VAL                                                        :=    modbusmap[1200].9    ;
	No1.RBV_Close.VAL                                                       :=    modbusmap[1200].10    ;
END_IF;

	IF (No1.SCR_Allowed_Start.VAL=1)THEN
	 	pulsecount:=pulsecount+1;
		IF(pulsecount>10)THEN
			No1.TierIII_mode_ON:=1;
			pulsecount2:=0;
		END_IF
	END_IF

	IF (No1.SCR_Allowed_Stop.VAL=1)THEN
	 	pulsecount2:=pulsecount2+1;
		IF(pulsecount2>10)THEN
			No1.TierIII_mode_ON:=0;
			pulsecount:=0;
		END_IF
	END_IF

	DI_3_18_1( IN := No1.Engine_Running )	;
	DI_3_18_2( IN := No1.SCR_Allowed_Start )	;
	DI_3_18_3( IN := No1.SCR_Allowed_Stop )	;
	DI_3_18_4( IN := No1.SCR_Remote_Mode )	;
	DI_3_18_5( IN := No1.Nox_Common_Alarm )	;
	DI_3_18_6( IN := No1.Engage_SCR)	;
	DI_3_18_7( IN := No1.Bypass_Remote_Mode )	;
	DI_3_18_8( IN := No1.RSV_Open )	;
	DI_3_18_9( IN := No1.RSV_Close )	;
	DI_3_18_10( IN := No1.RBV_Open )	;
	DI_3_18_11( IN := No1.RBV_Close )	;
	DI_3_18_12( IN := No1.RBV_Close )	;

	DI_0_Law_GE.Data.0 :=DI_0_Law_GE.Bits.Engine_Running :=No1.Engine_Running.VAL ;
	DI_0_Law_GE.Data.1 :=DI_0_Law_GE.Bits.SCR_Allowed_Start :=No1.SCR_Allowed_Start.VAL ;
	DI_0_Law_GE.Data.2 :=DI_0_Law_GE.Bits.SCR_Allowed_Stop :=No1.SCR_Allowed_Stop.VAL ;
	DI_0_Law_GE.Data.3 :=DI_0_Law_GE.Bits.SCR_Remote_Mode :=No1.SCR_Remote_Mode.VAL ;
	DI_0_Law_GE.Data.4 :=DI_0_Law_GE.Bits.NOx_Common_Alarm :=No1.Nox_Common_Alarm.VAL ;

	DI_0_AutoFlag_GE.Data.0 :=DI_0_AutoFlag_GE.Bits.Engine_Running :=No1.Engine_Running.Man;
	DI_0_AutoFlag_GE.Data.1 :=DI_0_AutoFlag_GE.Bits.SCR_Allowed_Start :=No1.SCR_Allowed_Start.Man;
	DI_0_AutoFlag_GE.Data.2 :=DI_0_AutoFlag_GE.Bits.SCR_Allowed_Stop :=No1.SCR_Allowed_Stop.Man;
	DI_0_AutoFlag_GE.Data.3 :=DI_0_AutoFlag_GE.Bits.SCR_Remote_Mode :=No1.SCR_Remote_Mode.Man;
	DI_0_AutoFlag_GE.Data.4 :=DI_0_AutoFlag_GE.Bits.NOx_Common_Alarm :=No1.Nox_Common_Alarm.Man;

	DI_0_ManSet_GE.Data.0 :=DI_0_ManSet_GE.Bits.Engine_Running :=No1.Engine_Running.PV;
	DI_0_ManSet_GE.Data.1 :=DI_0_ManSet_GE.Bits.SCR_Allowed_Start :=No1.SCR_Allowed_Start.PV;
	DI_0_ManSet_GE.Data.2 :=DI_0_ManSet_GE.Bits.SCR_Allowed_Stop :=No1.SCR_Allowed_Stop.PV;
	DI_0_ManSet_GE.Data.3 :=DI_0_ManSet_GE.Bits.SCR_Remote_Mode :=No1.SCR_Remote_Mode.PV;
	DI_0_ManSet_GE.Data.4 :=DI_0_ManSet_GE.Bits.NOx_Common_Alarm :=No1.Nox_Common_Alarm.PV;


	IF (LP_SET.stControlParam[14].VAL=0) THEN
		IF (cardId22 >0) THEN
	
			IF(uiShipNo=11)THEN (*3097 modbus & wire *)

				No1.Engine_Load.VAL             :=   ((modbusmap[1220]*0.0133)+4)*65535/20;
			ELSE
				No1.Engine_Load.VAL            :=    AIO_Limit( Mio_GetValueAI(cardId22,1));
			END_IF

			No1.Dosing_Urea_Flowmeter.VAL                                           :=    AIO_Limit( Mio_GetValueAI(cardId22,2))           ;
			No1.Dosing_Air_Flowmeter.VAL                                            :=    AIO_Limit( Mio_GetValueAI(cardId22,3))           ;
			No1.Nox_Concentration.VAL                                               :=    AIO_Limit( Mio_GetValueAI(cardId22,4))           ;
			No1.Dosing_Urea_Inlet_PT.VAL                                            :=    AIO_Limit( Mio_GetValueAI(cardId22,5))           ;
			No1.Dosing_Urea_Outlet_PT.VAL                                           :=    AIO_Limit( Mio_GetValueAI(cardId22,6))           ;
			No1.Dosing_Air_Inlet_PT.VAL                                             :=    AIO_Limit( Mio_GetValueAI(cardId22,7))           ;
			No1.Dosing_Air_Outlet_PT.VAL                                            :=    AIO_Limit( Mio_GetValueAI(cardId22,8))           ;
			No1.Chamber_Inlet_Temp.VAL                                              :=    AIO_Limit( Mio_GetValueAI(cardId22,9))           ;
			No1.Chamber_Outlet_Temp.VAL                                             :=    AIO_Limit( Mio_GetValueAI(cardId22,10))          ;
			No1.Blower_Air_Inlet_PT.VAL                                             :=    AIO_Limit( Mio_GetValueAI(cardId22,11))          ;
			No1.Chamber_PDT.VAL                                                     :=    AIO_Limit( Mio_GetValueAI(cardId22,12))          ;
			No1.RBV_PDT.VAL                                                         :=    AIO_Limit( Mio_GetValueAI(cardId22,13))          ;
	(*		No1.Reducing_Agent_Setpoint.VAL											:=	AIO_Limit(Mio_GetValueAI(cardId22,16))             ;*)

		END_IF;
	ELSE

		No1.Engine_Load.VAL                                                     :=HAI_SiLS_CONVERT(IN:=No1.Engine_Load           ,  Val:= modbusmap[1220]/10.0);
		No1.Dosing_Urea_Flowmeter.VAL                                           :=HAI_SiLS_CONVERT(IN:=No1.Dosing_Urea_Flowmeter ,  Val:= modbusmap[1221]/10.0);
		No1.Dosing_Air_Flowmeter.VAL                                            :=HAI_SiLS_CONVERT(IN:=No1.Dosing_Air_Flowmeter  ,  Val:= modbusmap[1222]/10.0);
		No1.Nox_Concentration.VAL                                               :=HAI_SiLS_CONVERT(IN:=No1.Nox_Concentration     ,  Val:= modbusmap[1223]/10.0);
		No1.Dosing_Urea_Inlet_PT.VAL                                            :=HAI_SiLS_CONVERT(IN:=No1.Dosing_Urea_Inlet_PT  ,  Val:= modbusmap[1224]/10.0);
		No1.Dosing_Urea_Outlet_PT.VAL                                           :=HAI_SiLS_CONVERT(IN:=No1.Dosing_Urea_Outlet_PT ,  Val:= modbusmap[1225]/10.0);
		No1.Dosing_Air_Inlet_PT.VAL                                             :=HAI_SiLS_CONVERT(IN:=No1.Dosing_Air_Inlet_PT   ,  Val:= modbusmap[1226]/10.0);
		No1.Dosing_Air_Outlet_PT.VAL                                            :=HAI_SiLS_CONVERT(IN:=No1.Dosing_Air_Outlet_PT  ,  Val:= modbusmap[1227]/10.0);
		No1.Chamber_Inlet_Temp.VAL                                              :=HAI_SiLS_CONVERT(IN:=No1.Chamber_Inlet_Temp    ,  Val:= modbusmap[1228]/10.0);
		No1.Chamber_Outlet_Temp.VAL                                             :=HAI_SiLS_CONVERT(IN:=No1.Chamber_Outlet_Temp   ,  Val:= modbusmap[1229]/10.0);
		No1.Blower_Air_Inlet_PT.VAL                                             :=HAI_SiLS_CONVERT(IN:=No1.Blower_Air_Inlet_PT   ,  Val:= modbusmap[1230]/10.0);
		No1.Chamber_PDT.VAL                                                     :=HAI_SiLS_CONVERT(IN:=No1.Chamber_PDT           ,  Val:= modbusmap[1231]/10.0);
		No1.RBV_PDT.VAL                                                         :=HAI_SiLS_CONVERT(IN:=No1.RBV_PDT               ,  Val:= modbusmap[1232]/10.0);
END_IF;

		AI_3_22_1( IN := No1.Engine_Load);
		AI_3_22_2( IN := No1.Dosing_Urea_Flowmeter);
		AI_3_22_3( IN := No1.Dosing_Air_Flowmeter);
		AI_3_22_4( IN := No1.Nox_Concentration);
		AI_3_22_5( IN := No1.Dosing_Urea_Inlet_PT);
		AI_3_22_6( IN := No1.Dosing_Urea_Outlet_PT);
		AI_3_22_7( IN := No1.Dosing_Air_Inlet_PT);
		AI_3_22_8( IN := No1.Dosing_Air_Outlet_PT);
		AI_3_22_9( IN := No1.Chamber_Inlet_Temp);
		AI_3_22_10( IN := No1.Chamber_Outlet_Temp);
		AI_3_22_11( IN := No1.Blower_Air_Inlet_PT);
		AI_3_22_12( IN := No1.Chamber_PDT );
		AI_3_22_13( IN := No1.RBV_PDT);


	LIDosingSP(	(*input value*)			In1:= No1.Engine_Load.PV ,
					(*input DATA table*)	iC:= No1.stA4Dosing,
					(*OUTPUT DATA table*)	iB:= No1.stC4Dosing,
					(*Array number*)		MaxID:= No1.GE_SET.uiDosingLaw,
					(*output value*)		Out1=>rOutputSet_ReducingSP);
	No1.DosingSetPoint_ref:=DosingSetPoint:= rOutputSet_ReducingSP;
	(*nox feedback control *)
	IF( No1.GE_SET.stControlParam[7].VAL=1 AND No1.GE_SET.stControlParam[8].VAL=1)THEN
			IF(No1.DosingPIDbFirstTime=1)THEN
				No1.PIDFirstTimeReleaseCnt:=0;
			END_IF
	
		LInoxTarget((*input value*)			In1:= No1.Engine_Load.PV ,
					(*input DATA table*)	iC:= No1.stA4NOX,
					(*OUTPUT DATA table*)	iB:= No1.stC4NOX,
					(*Array number*)		MaxID:= No1.GE_SET.uiNOXLaw,
					(*output value*)		Out1=>rOutputSet_NOXTarget);
		No1.NOx_Target_ppm:= rOutputSet_NOXTarget;
		NOx_error:= No1.NOx_Target_ppm- No1.Nox_Concentration.PV;
	
			IF ( No1.GE_SET.stControlParam[8].VAL=1) THEN (*ge nox*)
					IF	(No1.PIDFirstTimeReleaseCnt> PIDFirstTimeReleaseDelay* uMainTick AND
						No1.EngineLoad_over_deviation=FALSE AND
						No1.NOX_over_deviation=FALSE AND
						ABS(No1.NOx_Target_ppm - No1.Nox_Concentration.PV) >= Check_NOX_Target_deviation
					)THEN
						IF(No1.Nox_FB_Compenasator_active_flag=0)THEN
							No1.Nox_FB_Compenasator_active_flag:=1;
							No1.Nox_FB_Compenasator:=0;
						END_IF
					ELSE
						IF(No1.Nox_FB_Compenasator_active_flag=1)THEN
							No1.Nox_FB_Compenasator_active_flag:=0;
							No1.PIDFirstTimeReleaseCnt:=0;
							No1.Nox_FB_Compenasator:=0;
						END_IF
					END_IF
			END_IF
	END_IF

	IF (No1.Nox_FB_Compenasator_active_flag=1)THEN
			No1.Reducing_Agent_Setpoint.VAL:=  ((DosingSetPoint - No1.Nox_FB_Compenasator)*((65536*4)/5)/(No1.Reducing_Agent_Setpoint.HV - No1.Reducing_Agent_Setpoint.LV)) + 65536/5;
	ELSE
			No1.Reducing_Agent_Setpoint.VAL:=  ((DosingSetPoint )*((65536*4)/5)/(No1.Reducing_Agent_Setpoint.HV - No1.Reducing_Agent_Setpoint.LV)) + 65536/5;
	END_IF

	AI_3_22_16( IN := No1.Reducing_Agent_Setpoint);
	AI_DosingFM_NO1( IN := No1.Dosing_Urea_Flowmeter, rIn:=No1.Reducing_Agent_Setpoint.PV);
END_PROGRAM