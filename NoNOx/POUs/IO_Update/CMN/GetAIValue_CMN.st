PROGRAM GetAIValue_CMN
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

	AI_UreaTemp :   HAI_Temp         ;
END_VAR
 (* (( iRealTmp/ 65353.0) * 16.0)+4.0;  *)
IF (LP_SET.stControlParam[14].VAL=0) THEN (*HiLS mode*)

	CMN.Supply_Urea_Inlet_PT.VAL  :=    AIO_Limit( Mio_GetValueAI(cardId8,6)) ;
	CMN.Supply_Urea_Outlet_PT.VAL :=    AIO_Limit( Mio_GetValueAI(cardId8,7)) ;
	CMN.Supply_Urea_Temp.VAL      :=    AIO_Limit( Mio_GetValueAI(cardId9,15));

ELSE (*SiLS mode*)
(* *65535/20000 =3.27675 *)
	CMN.Supply_Urea_Inlet_PT.VAL  :=  HAI_SiLS_CONVERT(IN:= CMN.Supply_Urea_Inlet_PT,  Val:= modbusmap[1125]/10.0);
	CMN.Supply_Urea_Outlet_PT.VAL :=  HAI_SiLS_CONVERT(IN:= CMN.Supply_Urea_Outlet_PT,  Val:= modbusmap[1126]/10.0);   
	CMN.Supply_Urea_Temp.VAL      :=  HAI_SiLS_CONVERT(IN:= CMN.Supply_Urea_Temp,  Val:= modbusmap[1150]/10.0);

END_IF;

IF (LP_SET.stSystemParam[12].VAL = 1) THEN									(* gabi 1017 *)
	CMN.Supply_Urea_Temp.VAL      :=  HAI_SiLS_CONVERT(IN:= CMN.Supply_Urea_Temp,  Val:= modbusmap[1150]/10.0);
(*	 modbusmap[1150]*3.27675/10.0;		(* gabi 1017 *) *)
END_IF

	AI_0_AutoFlag.Data.5 :=AI_0_AutoFlag.Bits.SupplyUreaInletPT :=CMN.Supply_Urea_Inlet_PT.Man;
	AI_0_AutoFlag.Data.6 :=AI_0_AutoFlag.Bits.SupplyUreaOutletPT :=CMN.Supply_Urea_Outlet_PT.Man;
	AI_1_AutoFlag.Data.14 :=AI_1_AutoFlag.Bits.SupplyUreaTemp :=CMN.Supply_Urea_Temp.Man;

	(*AI_1_8_1( IN := LP.BSV_Feedback )                       ;
	AI_1_8_2( IN := LP.RTV_Feedback )                       ;
	AI_1_8_3( IN := LP.EGB_Feedback )                       ;
	AI_1_8_4( IN := LP.RTV_PDT )                            ;
	AI_1_8_5( IN := LP.RBV_PDT )                            ;*)
	AI_1_8_6( IN := CMN.Supply_Urea_Inlet_PT );
	AI_1_8_7( IN := CMN.Supply_Urea_Outlet_PT );
(*	AI_1_8_8( IN := LP.Blower_Air_Inlet_PT )                          ;
	AI_1_8_9( IN := LP.Chamber_PDT )                        ;
	AI_1_8_10( IN := LP.Chamber_Inlet_Temp )                 ;
	AI_1_8_11( IN := LP.Chamber_Outlet_Temp )                ;
	AI_1_8_12( IN := LP.Dosing_Urea_Inlet_PT )               ;
	AI_1_8_13( IN := LP.Dosing_Urea_Outlet_PT )              ;
	AI_1_8_14( IN := LP.Dosing_Air_Inlet_PT )                ;
	AI_1_8_15( IN := LP.Dosing_Air_Outlet_PT )               ;
	AI_DosingFM( IN := LP.Dosing_Urea_Flowmeter, rIn:=LP.Reducing_Agent_Setpoint.PV);

	AI_2_9_1( IN := LP.Temp_For_Udc_Inlet_1 )           ;
	AI_2_9_2( IN := LP.Temp_For_Udc_Inlet_2 )           ;
	AI_2_9_3( IN := LP.Temp_For_Udc_Inlet_3 )           ;
	AI_2_9_4( IN := LP.Temp_For_Udc_Outlet )            ;

	AI_2_9_6( IN := LP.Flowmeter_For_Exhaust_gas )          ;
	AI_2_9_7( IN := LP.Temperature_For_Exhaust_gas )        ;
	AI_2_9_8( IN := LP.Burner_FO_Rate )              ;
	AI_2_9_9( IN := LP.Burner_Feedback )             ;
	AI_2_9_10( IN := LP.Blower_Feedback )             ;
	AI_2_9_11( IN := LP.Engine_Load )                        ;
	AI_2_9_12( IN := LP.Reducing_Agent_Setpoint )            ;
	AI_2_9_13( IN := LP.Nox_Concentration );*)
	AI_UreaTemp( IN := CMN.Supply_Urea_Temp );
END_PROGRAM