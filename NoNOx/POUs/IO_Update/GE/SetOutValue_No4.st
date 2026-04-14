PROGRAM SetOutValue_No4
VAR

	DO_5_21_17  :   HDO         ;
	DO_5_21_18  :   HDO         ;
	DO_5_21_19  :   HDO         ;
	DO_5_21_20  :   HDO         ;
	DO_5_21_21  :   HDO         ;
	DO_5_21_22  :   HDO         ;
	DO_5_21_23  :   HDO         ;
	DO_5_21_24  :   HDO         ;
	DO_5_21_25  :   HDO         ;
	DO_5_21_26  :   HDO         ;
	DO_5_21_27  :   HDO         ;
	DO_5_21_28  :   HDO         ;
	DO_5_21_29  :   HDO         ;
	DO_5_21_30  :   HDO         ;
	DO_5_21_31  :   HDO         ;
	DO_5_21_32  :   HDO         ;

	AO_6_25_17  :   HAO         ;
	AO_6_25_18  :   HAO         ;
	AO_6_25_19  :   HAO         ;
	AO_6_25_20	: 	HAO;
	AO_6_25_21  :   HAO         ;
	AO_6_25_32	: 	HAO;
END_VAR
(* DO *)

DO_5_21_17( IN := No4.SCR_Ready )                           ;
DO_5_21_18( IN := No4.SCR_Active )                           ;
DO_5_21_19( IN := No4.Dosing_Urea_Sol_VV )                    ;
DO_5_21_20( IN := No4.Dosing_Air_Sol_VV )                 ;
DO_5_21_21( IN := No4.Dosing_Purging_Sol_VV )        ;
DO_5_21_22( IN := No4.Blower_No1_Sol_VV)                     ;
DO_5_21_23( IN := No4.Blower_No2_Sol_VV )                 ;
DO_5_21_24( IN := No4.Blower_No3_Sol_VV )            ;
DO_5_21_25( IN := No4.Blower_No4_Sol_VV )            ;
DO_5_21_26( IN := No4.Bypass_Sys_Ready )                    ;
DO_5_21_27( IN := No4.Bypass_Sys_Active )                 ;
DO_5_21_28( IN := No4.RSV_Open_Cmd )                   ;
DO_5_21_29( IN := No4.RBV_Open_Cmd )           ;
(* DO output  *)
IF (LP_SET.stSystemParam[3].VAL=1 AND LP_SET.stSystemParam[9].VAL =1)THEN (*Ge type on and no4 engine on*)
	IF(cardId21 >0 AND uiShipNo=11)THEN (*3097 modbus & wire *)
		modbusmap[1213].0:=No4.SCR_Ready.VAL ;
		modbusmap[1213].1:=No4.SCR_Active.VAL;
	ELSE

		Mio_SetValue(cardId21,17,BOOL_TO_DINT(No4.SCR_Ready.VAL))          ;
		Mio_SetValue(cardId21,18,BOOL_TO_DINT(No4.SCR_Active.VAL))        ;
	END_IF

		Mio_SetValue(cardId21,19,BOOL_TO_DINT(No4.Dosing_Urea_Sol_VV.VAL))          ;
		Mio_SetValue(cardId21,20,BOOL_TO_DINT(No4.Dosing_Air_Sol_VV.VAL))        ;
		Mio_SetValue(cardId21,21,BOOL_TO_DINT(No4.Dosing_Purging_Sol_VV.VAL))               ;
		Mio_SetValue(cardId21,22,BOOL_TO_DINT(No4.Blower_No1_Sol_VV.VAL))              ;
		Mio_SetValue(cardId21,23,BOOL_TO_DINT(No4.Blower_No2_Sol_VV.VAL))                  ;
		Mio_SetValue(cardId21,24,BOOL_TO_DINT(No4.Blower_No3_Sol_VV.VAL));
		Mio_SetValue(cardId21,25,BOOL_TO_DINT(No4.Blower_No4_Sol_VV.VAL));
		Mio_SetValue(cardId21,26,BOOL_TO_DINT(No4.Bypass_Sys_Ready.VAL));
		Mio_SetValue(cardId21,27,BOOL_TO_DINT(No4.Bypass_Sys_Active.VAL));
		Mio_SetValue(cardId21,28,BOOL_TO_DINT(No4.RSV_Open_Cmd.VAL));
		Mio_SetValue(cardId21,29,BOOL_TO_DINT(No4.RBV_Open_Cmd.VAL));
END_IF;

DO_3_GE.Data.0  := DO_3_GE.Bits.SCR_Ready	:=    			No4.SCR_Ready.PV	;
DO_3_GE.Data.1	:= DO_3_GE.Bits.Tier3_Active	:=   		No4.SCR_Active.PV	;
DO_3_GE.Data.2	:= DO_3_GE.Bits.Dosing_Urea_Sol_vv	:=  	No4.Dosing_Urea_Sol_VV.PV	;
DO_3_GE.Data.3	:= DO_3_GE.Bits.Dosing_Air_Sol_vv	:=  	No4.Dosing_Air_Sol_VV.PV	;
DO_3_GE.Data.4	:= DO_3_GE.Bits.Dosing_Purging_Sol_vv:=	 	No4.Dosing_Purging_Sol_VV.PV	;
DO_3_GE.Data.5 	:= DO_3_GE.Bits.Soot_Blowing_vv_1	:=   	No4.Blower_No1_Sol_VV.PV	;
DO_3_GE.Data.6	:= DO_3_GE.Bits.Soot_Blowing_vv_2	:=   	No4.Blower_No2_Sol_VV.PV	;
DO_3_GE.Data.7	:= DO_3_GE.Bits.Soot_Blowing_vv_3	:=   	No4.Blower_No3_Sol_VV.PV	;
DO_3_GE.Data.8	:= DO_3_GE.Bits.Soot_Blowing_vv_4	:=   	No4.Blower_No4_Sol_VV.PV	;


No4.Nox_Con_Out.AV:=NO4.Nox_Concentration.PV;
NO4.Dosing_Urea_Flowmeter_to_AMS.AV:=NO4.Dosing_Urea_Flowmeter.pv;
NO4.Reducing_Agent_Feedback.AV:=NO4.Dosing_Urea_Flowmeter.pv;

AO_6_25_17( IN := No4.Dosing_Control_VV )                       ;
AO_6_25_18( IN := No4.Nox_Con_Out )                       ;
AO_6_25_19( IN := No4.Dosing_Urea_Flowmeter_to_AMS)  ;
AO_6_25_32( IN := No4.Reducing_Agent_Feedback)  ;

IF (cardId25 >0) THEN
	Mio_SetValue(cardId25,17,REAL_TO_DWORD(No4.Dosing_Control_VV.VAL));
	Mio_SetValue(cardId25,18,REAL_TO_DWORD(No4.Nox_Con_Out.VAL));
	Mio_SetValue(cardId25,19,REAL_TO_DWORD(No4.Dosing_Urea_Flowmeter_to_AMS.VAL));

END_IF;

END_PROGRAM