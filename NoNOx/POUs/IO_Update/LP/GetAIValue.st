PROGRAM GetAIValue
VAR
(* cofactor :REAL:= 0.30518;  *) (*16000.0/65535.0=0.24414435;  20000.0/65535.0= 0.30518043793392843518730449378195 (65535.0/16000.0)  *)
(*coAdder :REAL:=0.0;*)(*  4000.0;  *)
	AI_1_8_1 :   HAI         ;
	AI_1_8_2 :   HAI         ;
	AI_1_8_3 :   HAI         ;
	AI_1_8_4 :   HAI         ;
	AI_1_8_5 :   HAI         ;
	AI_1_8_6 :   HAI         ;
	AI_1_8_7 :   HAI         ;
	AI_1_8_8 :   HAI         ;
	AI_1_8_9 :   HAI         ;
	AI_1_8_10 :   HAI         ;
	AI_1_8_11 :   HAI         ;
	AI_1_8_12 :   HAI         ;
	AI_1_8_13 :   HAI         ;
	AI_1_8_14 :   HAI         ;
	AI_1_8_15 :   HAI         ;
	AI_1_8_16 :   HAI         ;

	AI_2_9_1 :   HAI         ;
	AI_2_9_2 :   HAI         ;
	AI_2_9_3 :   HAI         ;
	AI_2_9_4 :   HAI         ;
	AI_2_9_5 :   HAI         ;
	AI_2_9_6 :   HAI         ;
	AI_2_9_7 :   HAI         ;
	AI_2_9_8 :   HAI         ;
	AI_2_9_9 :   HAI         ;
	AI_2_9_10 :   HAI         ;
	AI_2_9_11 :   HAI         ;
	AI_2_9_12 :   HAI         ;
	AI_2_9_13 :   HAI         ;
	AI_2_9_14 :   HAI         ;
	AI_2_9_15 :   HAI         ;
	AI_2_9_16 :   HAI         ;

	AI_DosingFM: HAI_Compare;
(*   RTD9_15 : HRTD ;                                           *)                 (* CMN *)
END_VAR
 (* (( iRealTmp/ 65353.0) * 16.0)+4.0;  *)
IF (LP_SET.stControlParam[14].VAL=0) THEN(*HiLS mode*)
	IF (cardId8 >0) THEN
		LP.BSV_Feedback.VAL                                                          :=    AIO_Limit( Mio_GetValueAI(cardId8,1))                        ;
		LP.RTV_Feedback.VAL                                                          :=    AIO_Limit( Mio_GetValueAI(cardId8,2))                        ;
		LP.EGB_Feedback.VAL                                                          :=    AIO_Limit( Mio_GetValueAI(cardId8,3))                        ;
		LP.RTV_PDT.VAL                                                               :=    AIO_Limit( Mio_GetValueAI(cardId8,4))                        ;
		LP.RBV_PDT.VAL                                                               :=    AIO_Limit( Mio_GetValueAI(cardId8,5))                        ;
		LP.Blower_Air_Inlet_PT.VAL                                                   :=    AIO_Limit( Mio_GetValueAI(cardId8,8))                        ;
		LP.Chamber_PDT.VAL                                                           :=    AIO_Limit( Mio_GetValueAI(cardId8,9))                        ;
		LP.Chamber_Inlet_Temp.VAL                                                    :=    AIO_Limit( Mio_GetValueAI(cardId8,10))                       ;
		LP.Chamber_Outlet_Temp.VAL                                                   :=    AIO_Limit( Mio_GetValueAI(cardId8,11))                       ;
		LP.Dosing_Urea_Inlet_PT.VAL                                                  :=    AIO_Limit( Mio_GetValueAI(cardId8,12))                       ;
		LP.Dosing_Urea_Outlet_PT.VAL                                                 :=    AIO_Limit( Mio_GetValueAI(cardId8,13))                       ;
		LP.Dosing_Air_Inlet_PT.VAL                                                   :=    AIO_Limit( Mio_GetValueAI(cardId8,14))                       ;
		LP.Dosing_Air_Outlet_PT.VAL                                                  :=    AIO_Limit( Mio_GetValueAI(cardId8,15))                       ;
		LP.Dosing_Urea_Flowmeter.VAL                                                 :=    AIO_Limit( Mio_GetValueAI(cardId8,16))                       ;
	END_IF;

	IF(cardId9 >0 AND uiShipNo=11)THEN (*3097 modbus & wire *)
			LP_UDC.Temp_For_Udc_Inlet_1.VAL                                              :=    AIO_Limit( Mio_GetValueAI(cardId9,1))                        ;
			LP_UDC.Temp_For_Udc_Inlet_2.VAL                                              :=    AIO_Limit( Mio_GetValueAI(cardId9,2))                        ;
			LP_UDC.Temp_For_Udc_Inlet_3.VAL                                              :=    AIO_Limit( Mio_GetValueAI(cardId9,3))                        ;
			LP_UDC.Temp_For_Udc_Outlet.VAL                                               :=    AIO_Limit( Mio_GetValueAI(cardId9,4))                        ;
		(*	LP.Temp_For_Udc_Inlet_Mean.VAL                                           :=    AIO_Limit( Mio_GetValueAI(cardId9,5))                        ;  *)
			LP.Flowmeter_For_Exhaust_gas.VAL                                             :=    AIO_Limit( Mio_GetValueAI(cardId9,6))                        ;(*burner pdt*)
			LP.Temperature_For_Exhaust_gas.VAL                                           :=    AIO_Limit( Mio_GetValueAI(cardId9,7))                        ;(*burner inlet temp*)
			LP_BURNER.Burner_FO_Rate.VAL                                                 :=    AIO_Limit( Mio_GetValueAI(cardId9,8))                        ;(*burner fo consumption*)
			LP_BURNER.Burner_Feedback.VAL                                                :=    AIO_Limit( Mio_GetValueAI(cardId9,9))                        ;
			LP_BURNER.Blower_Feedback.VAL                                                :=    AIO_Limit( Mio_GetValueAI(cardId9,10))                       ;
			LP.Engine_Load.VAL                    :=    ((modbusmap[1146]*0.0133)+4)*65535/20;
			(*LP.Engine_Load.VAL                    										:=    AIO_Limit( Mio_GetValueAI(cardId9,11))                       ;*)
			LP.Reducing_Agent_Setpoint.VAL                                               :=    AIO_Limit( Mio_GetValueAI(cardId9,12))                       ;
			LP.Nox_Concentration.VAL                                             :=    AIO_Limit( Mio_GetValueAI(cardId9,13))                       ;
	ELSIF (cardId9 >0) THEN
		LP_UDC.Temp_For_Udc_Inlet_1.VAL                                              :=    AIO_Limit( Mio_GetValueAI(cardId9,1))                        ;
		LP_UDC.Temp_For_Udc_Inlet_2.VAL                                              :=    AIO_Limit( Mio_GetValueAI(cardId9,2))                        ;
		LP_UDC.Temp_For_Udc_Inlet_3.VAL                                              :=    AIO_Limit( Mio_GetValueAI(cardId9,3))                        ;
		LP_UDC.Temp_For_Udc_Outlet.VAL                                               :=    AIO_Limit( Mio_GetValueAI(cardId9,4))                        ;
	(*	LP.Temp_For_Udc_Inlet_Mean.VAL                                           :=    AIO_Limit( Mio_GetValueAI(cardId9,5))                        ;  *)
		LP.Flowmeter_For_Exhaust_gas.VAL                                             :=    AIO_Limit( Mio_GetValueAI(cardId9,6))                        ;(*burner pdt*)
		LP.Temperature_For_Exhaust_gas.VAL                                           :=    AIO_Limit( Mio_GetValueAI(cardId9,7))                        ;(*burner inlet temp*)
		LP_BURNER.Burner_FO_Rate.VAL                                                 :=    AIO_Limit( Mio_GetValueAI(cardId9,8))                        ;(*burner fo consumption*)
		LP_BURNER.Burner_Feedback.VAL                                                :=    AIO_Limit( Mio_GetValueAI(cardId9,9))                        ;
		LP_BURNER.Blower_Feedback.VAL                                                :=    AIO_Limit( Mio_GetValueAI(cardId9,10))                       ;
		LP.Engine_Load.VAL                    										:=    AIO_Limit( Mio_GetValueAI(cardId9,11))                       ;
		LP.Reducing_Agent_Setpoint.VAL                                               :=    AIO_Limit( Mio_GetValueAI(cardId9,12))                       ;
		LP.Nox_Concentration.VAL                                                     :=    AIO_Limit( Mio_GetValueAI(cardId9,13))                       ;

	END_IF;

ELSE(*SiLS mode*)
	(* *65535/20000 =3.27675 *)
(*	LP.BSV_Feedback.VAL                   :=    HAI_SiLS_CONVERT(IN:=LP.BSV_Feedback                ,  Val:= modbusmap[1120]/10.0); *)
(*	LP.RTV_Feedback.VAL                   :=    HAI_SiLS_CONVERT(IN:=LP.RTV_Feedback                ,  Val:= modbusmap[1121]/10.0); *)
(*	LP.EGB_Feedback.VAL                   :=    HAI_SiLS_CONVERT(IN:=LP.EGB_Feedback                ,  Val:= modbusmap[1122]/10.0); *)
	LP.RTV_PDT.VAL                        :=    HAI_SiLS_CONVERT(IN:=LP.RTV_PDT                     ,  Val:= modbusmap[1123]/10.0);
	LP.RBV_PDT.VAL                        :=    HAI_SiLS_CONVERT(IN:=LP.RBV_PDT                     ,  Val:= modbusmap[1124]/10.0);
	LP.Blower_Air_Inlet_PT.VAL         	  :=    HAI_SiLS_CONVERT(IN:=LP.Blower_Air_Inlet_PT         ,  Val:= modbusmap[1127]/10.0);
	LP.Chamber_PDT.VAL                    :=    HAI_SiLS_CONVERT(IN:=LP.Chamber_PDT                 ,  Val:= modbusmap[1128]/10.0);
	LP.Chamber_Inlet_Temp.VAL             :=    HAI_SiLS_CONVERT(IN:=LP.Chamber_Inlet_Temp          ,  Val:= modbusmap[1129]/10.0);
	LP.Chamber_Outlet_Temp.VAL            :=    HAI_SiLS_CONVERT(IN:=LP.Chamber_Outlet_Temp         ,  Val:= modbusmap[1130]/10.0);
(*	LP.Dosing_Urea_Inlet_PT.VAL           :=    HAI_SiLS_CONVERT(IN:=LP.Dosing_Urea_Inlet_PT        ,  Val:= modbusmap[1131]/10.0); *)
(*	LP.Dosing_Urea_Outlet_PT.VAL          :=    HAI_SiLS_CONVERT(IN:=LP.Dosing_Urea_Outlet_PT       ,  Val:= modbusmap[1132]/10.0); *)
(*	LP.Dosing_Air_Inlet_PT.VAL            :=    HAI_SiLS_CONVERT(IN:=LP.Dosing_Air_Inlet_PT         ,  Val:= modbusmap[1133]/10.0); *)
(*	LP.Dosing_Air_Outlet_PT.VAL           :=    HAI_SiLS_CONVERT(IN:=LP.Dosing_Air_Outlet_PT        ,  Val:= modbusmap[1134]/10.0); *)
(*	LP.Dosing_Urea_Flowmeter.VAL          :=    HAI_SiLS_CONVERT(IN:=LP.Dosing_Urea_Flowmeter       ,  Val:= modbusmap[1135]/10.0); *)
(*	LP_UDC.Temp_For_Udc_Inlet_1.VAL       :=    HAI_SiLS_CONVERT(IN:=LP_UDC.Temp_For_Udc_Inlet_1    ,  Val:= modbusmap[1136]/10.0); *)
(*	LP_UDC.Temp_For_Udc_Inlet_2.VAL       :=    HAI_SiLS_CONVERT(IN:=LP_UDC.Temp_For_Udc_Inlet_2    ,  Val:= modbusmap[1137]/10.0); *)
(*	LP_UDC.Temp_For_Udc_Inlet_3.VAL       :=    HAI_SiLS_CONVERT(IN:=LP_UDC.Temp_For_Udc_Inlet_3    ,  Val:= modbusmap[1138]/10.0); *)
(*	LP_UDC.Temp_For_Udc_Outlet.VAL        :=    HAI_SiLS_CONVERT(IN:=LP_UDC.Temp_For_Udc_Outlet     ,  Val:= modbusmap[1139]/10.0); *)
	LP.Flowmeter_For_Exhaust_gas.VAL      :=    HAI_SiLS_CONVERT(IN:=LP.Flowmeter_For_Exhaust_gas   ,  Val:= modbusmap[1141]/10.0);
	LP.Temperature_For_Exhaust_gas.VAL    :=    HAI_SiLS_CONVERT(IN:=LP.Temperature_For_Exhaust_gas ,  Val:= modbusmap[1142]/10.0);
	LP_BURNER.Burner_FO_Rate.VAL       	  :=    HAI_SiLS_CONVERT(IN:=LP_BURNER.Burner_FO_Rate       ,  Val:= modbusmap[1143]/10.0);
(*	LP_BURNER.Burner_Feedback.VAL         :=    HAI_SiLS_CONVERT(IN:=LP_BURNER.Burner_Feedback      ,  Val:= modbusmap[1144]/10.0); *)
(*	LP_BURNER.Blower_Feedback.VAL         :=    HAI_SiLS_CONVERT(IN:=LP_BURNER.Blower_Feedback      ,  Val:= modbusmap[1145]/10.0); *)
	LP.Engine_Load.VAL                    :=    HAI_SiLS_CONVERT(IN:=LP.Engine_Load                 ,  Val:= modbusmap[1146]/10.0);
(*	LP.Reducing_Agent_Setpoint.VAL        :=    HAI_SiLS_CONVERT(IN:=LP.Reducing_Agent_Setpoint     ,  Val:= modbusmap[1147]/10.0); *)
	LP.Nox_Concentration.VAL              :=    HAI_SiLS_CONVERT(IN:=LP.Nox_Concentration           ,  Val:= modbusmap[1148]/10.0);

END_IF;

	AI_0_AutoFlag.Data.0 :=AI_0_AutoFlag.Bits.BSV_FB :=LP.BSV_Feedback.Man;
	AI_0_AutoFlag.Data.1 :=AI_0_AutoFlag.Bits.RTV_FB :=LP.RTV_Feedback.Man;
	AI_0_AutoFlag.Data.2 :=AI_0_AutoFlag.Bits.EGB_BV_FB :=LP.EGB_Feedback.Man;
	AI_0_AutoFlag.Data.3 :=AI_0_AutoFlag.Bits.PDT4RTV :=LP.RTV_PDT.Man;
	AI_0_AutoFlag.Data.4 :=AI_0_AutoFlag.Bits.PDT4RBV :=LP.RBV_PDT.Man;

	AI_0_AutoFlag.Data.7 :=AI_0_AutoFlag.Bits.BlowerPT :=LP.Blower_Air_Inlet_PT.Man;
	AI_0_AutoFlag.Data.8 :=AI_0_AutoFlag.Bits.ChamberPDT :=LP.Chamber_PDT.Man;
	AI_0_AutoFlag.Data.9 :=AI_0_AutoFlag.Bits.ChamberInletTemp :=LP.Chamber_Inlet_Temp.Man;
	AI_0_AutoFlag.Data.10 :=AI_0_AutoFlag.Bits.ChamberOutletTemp :=LP.Chamber_Outlet_Temp.Man;
	AI_0_AutoFlag.Data.11 :=AI_0_AutoFlag.Bits.DosingUreaInletPT :=LP.Dosing_Urea_Inlet_PT.Man;
	AI_0_AutoFlag.Data.12 :=AI_0_AutoFlag.Bits.DosingUreaOutletPT :=LP.Dosing_Urea_Outlet_PT.Man;
	AI_0_AutoFlag.Data.13 :=AI_0_AutoFlag.Bits.DosingAirInletPT :=LP.Dosing_Air_Inlet_PT.Man;
	AI_0_AutoFlag.Data.14 :=AI_0_AutoFlag.Bits.DosingAirOuletPT :=LP.Dosing_Air_Outlet_PT.Man;
	AI_0_AutoFlag.Data.15 :=AI_0_AutoFlag.Bits.DosingFM :=LP.Dosing_Urea_Flowmeter.Man;

	AI_1_AutoFlag.Data.0 :=AI_1_AutoFlag.Bits.UDCInletTemp1 :=LP_UDC.Temp_For_Udc_Inlet_1.Man;
	AI_1_AutoFlag.Data.1 :=AI_1_AutoFlag.Bits.UDCInletTemp2 :=LP_UDC.Temp_For_Udc_Inlet_2.Man;
	AI_1_AutoFlag.Data.2 :=AI_1_AutoFlag.Bits.UDCInletTemp3 :=LP_UDC.Temp_For_Udc_Inlet_3.Man;
	AI_1_AutoFlag.Data.3 :=AI_1_AutoFlag.Bits.UDCOutletTemp :=LP_UDC.Temp_For_Udc_Outlet.Man;
	AI_1_AutoFlag.Data.4 :=AI_1_AutoFlag.Bits.UDCInletTempMean :=LP_UDC.Temp_For_Udc_Inlet_Mean.Man;
	AI_1_AutoFlag.Data.5 :=AI_1_AutoFlag.Bits.FM4EGGas :=LP.Flowmeter_For_Exhaust_gas.Man;
	AI_1_AutoFlag.Data.6 :=AI_1_AutoFlag.Bits.EGGasTemp :=LP.Temperature_For_Exhaust_gas.Man;
	AI_1_AutoFlag.Data.7 :=AI_1_AutoFlag.Bits.BurnerFOComsumption :=LP_BURNER.Burner_FO_Rate.Man;
	AI_1_AutoFlag.Data.8 :=AI_1_AutoFlag.Bits.BurnerFB :=LP_BURNER.Burner_Feedback.Man;
	AI_1_AutoFlag.Data.9 :=AI_1_AutoFlag.Bits.BlowerFB :=LP_BURNER.Blower_Feedback.Man;
	AI_1_AutoFlag.Data.10 :=AI_1_AutoFlag.Bits.MainEngineLoad :=LP.Engine_Load.Man;
	AI_1_AutoFlag.Data.11 :=AI_1_AutoFlag.Bits.ReducingAgentSP :=LP.Reducing_Agent_Setpoint.Man;
	AI_1_AutoFlag.Data.12 :=AI_1_AutoFlag.Bits.NOxConcentration :=LP.Nox_Concentration.Man;

	AI_1_8_1( IN := LP.BSV_Feedback )                       ;
	AI_1_8_2( IN := LP.RTV_Feedback )                       ;
	AI_1_8_3( IN := LP.EGB_Feedback )                       ;
	AI_1_8_4( IN := LP.RTV_PDT )                            ;
	AI_1_8_5( IN := LP.RBV_PDT )                            ;
	AI_1_8_6( IN := CMN.Supply_Urea_Inlet_PT );
	AI_1_8_7( IN := CMN.Supply_Urea_Outlet_PT );
	AI_1_8_8( IN := LP.Blower_Air_Inlet_PT )   ;
	AI_1_8_9( IN := LP.Chamber_PDT )                        ;
	AI_1_8_10( IN := LP.Chamber_Inlet_Temp )                 ;
	AI_1_8_11( IN := LP.Chamber_Outlet_Temp )                ;
	AI_1_8_12( IN := LP.Dosing_Urea_Inlet_PT )               ;
	AI_1_8_13( IN := LP.Dosing_Urea_Outlet_PT )              ;
	AI_1_8_14( IN := LP.Dosing_Air_Inlet_PT )                ;
	AI_1_8_15( IN := LP.Dosing_Air_Outlet_PT )               ;
	AI_DosingFM( IN := LP.Dosing_Urea_Flowmeter, rIn:=LP.Reducing_Agent_Setpoint.PV);

	AI_2_9_1( IN := LP_UDC.Temp_For_Udc_Inlet_1 )           ;
	AI_2_9_2( IN := LP_UDC.Temp_For_Udc_Inlet_2 )           ;
	AI_2_9_3( IN := LP_UDC.Temp_For_Udc_Inlet_3 )           ;
	AI_2_9_4( IN := LP_UDC.Temp_For_Udc_Outlet )            ;

	AI_2_9_6( IN := LP.Flowmeter_For_Exhaust_gas )          ;
	AI_2_9_7( IN := LP.Temperature_For_Exhaust_gas )        ;
	AI_2_9_8( IN := LP_BURNER.Burner_FO_Rate )              ;
	AI_2_9_9( IN := LP_BURNER.Burner_Feedback )             ;
	AI_2_9_10( IN := LP_BURNER.Blower_Feedback )             ;
	AI_2_9_11( IN := LP.Engine_Load )                        ;
	AI_2_9_12( IN := LP.Reducing_Agent_Setpoint )            ;
	AI_2_9_13( IN := LP.Nox_Concentration );
(*	AI_UreaTemp( IN := CMN.Supply_Urea_Temp );*)
END_PROGRAM