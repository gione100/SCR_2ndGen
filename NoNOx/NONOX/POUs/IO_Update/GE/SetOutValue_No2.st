PROGRAM SetOutValue_No2
VAR
	DO_4_20_17  :   HDO         ;
	DO_4_20_18  :   HDO         ;
	DO_4_20_19  :   HDO         ;
	DO_4_20_20  :   HDO         ;
	DO_4_20_21  :   HDO         ;
	DO_4_20_22  :   HDO         ;
	DO_4_20_23  :   HDO         ;
	DO_4_20_24  :   HDO         ;
	DO_4_20_25  :   HDO         ;
	DO_4_20_26  :   HDO         ;
	DO_4_20_27  :   HDO         ;
	DO_4_20_28  :   HDO         ;
	DO_4_20_29  :   HDO         ;
	DO_4_20_30  :   HDO         ;
	DO_4_20_31  :   HDO         ;
	DO_4_20_32  :   HDO         ;

	AO_4_23_17  :   HAO         ;
	AO_4_23_18  :   HAO         ;
	AO_4_23_19  :   HAO         ;
	AO_4_23_20	: 	HAO;
	AO_4_23_21  :   HAO         ;
	AO_4_23_32	: 	HAO;
END_VAR
(* DO *)

DO_4_20_17( IN := No2.SCR_Ready )                           ;
DO_4_20_18( IN := No2.SCR_Active )                           ;
DO_4_20_19( IN := No2.Dosing_Urea_Sol_VV )                    ;
DO_4_20_20( IN := No2.Dosing_Air_Sol_VV )                 ;
DO_4_20_21( IN := No2.Dosing_Purging_Sol_VV )        ;
DO_4_20_22( IN := No2.Blower_No1_Sol_VV)                     ;
DO_4_20_23( IN := No2.Blower_No2_Sol_VV )                 ;
DO_4_20_24( IN := No2.Blower_No3_Sol_VV )            ;
DO_4_20_25( IN := No2.Blower_No4_Sol_VV )            ;
DO_4_20_26( IN := No2.Bypass_Sys_Ready )                    ;
DO_4_20_27( IN := No2.Bypass_Sys_Active )                 ;
DO_4_20_28( IN := No2.RSV_Open_Cmd )                   ;
DO_4_20_29( IN := No2.RBV_Open_Cmd )           ;

(* DO output  *)
IF (LP_SET.stSystemParam[3].VAL=1 AND LP_SET.stSystemParam[7].VAL =1)THEN (*Ge type on and no2 engine on*)
	IF(cardId20 >0 AND uiShipNo=11)THEN (*3097 modbus & wire *)
			modbusmap[1211].0:=No2.SCR_Ready.VAL ;
			modbusmap[1211].1:=No2.SCR_Active.VAL;
	ELSE
		Mio_SetValue(cardId20,17,BOOL_TO_DINT(No2.SCR_Ready.VAL))          ;
		Mio_SetValue(cardId20,18,BOOL_TO_DINT(No2.SCR_Active.VAL))        ;
	END_IF
			Mio_SetValue(cardId20,19,BOOL_TO_DINT(No2.Dosing_Urea_Sol_VV.VAL))          ;
			Mio_SetValue(cardId20,20,BOOL_TO_DINT(No2.Dosing_Air_Sol_VV.VAL))        ;
			Mio_SetValue(cardId20,21,BOOL_TO_DINT(No2.Dosing_Purging_Sol_VV.VAL))               ;
			Mio_SetValue(cardId20,22,BOOL_TO_DINT(No2.Blower_No1_Sol_VV.VAL))              ;
			Mio_SetValue(cardId20,23,BOOL_TO_DINT(No2.Blower_No2_Sol_VV.VAL))                  ;
			Mio_SetValue(cardId20,24,BOOL_TO_DINT(No2.Blower_No3_Sol_VV.VAL));
			Mio_SetValue(cardId20,25,BOOL_TO_DINT(No2.Blower_No4_Sol_VV.VAL));
			Mio_SetValue(cardId20,26,BOOL_TO_DINT(No2.Bypass_Sys_Ready.VAL));
			Mio_SetValue(cardId20,27,BOOL_TO_DINT(No2.Bypass_Sys_Active.VAL));
			Mio_SetValue(cardId20,28,BOOL_TO_DINT(No2.RSV_Open_Cmd.VAL));
			Mio_SetValue(cardId20,29,BOOL_TO_DINT(No2.RBV_Open_Cmd.VAL));
END_IF;

DO_1_GE.Data.0  := DO_1_GE.Bits.SCR_Ready	:=    			No2.SCR_Ready.PV	;
DO_1_GE.Data.1	:= DO_1_GE.Bits.Tier3_Active	:=   		No2.SCR_Active.PV	;
DO_1_GE.Data.2	:= DO_1_GE.Bits.Dosing_Urea_Sol_vv	:=  	No2.Dosing_Urea_Sol_VV.PV	;
DO_1_GE.Data.3	:= DO_1_GE.Bits.Dosing_Air_Sol_vv	:=  	No2.Dosing_Air_Sol_VV.PV	;
DO_1_GE.Data.4	:= DO_1_GE.Bits.Dosing_Purging_Sol_vv:=	 	No2.Dosing_Purging_Sol_VV.PV	;
DO_1_GE.Data.5 	:= DO_1_GE.Bits.Soot_Blowing_vv_1	:=   	No2.Blower_No1_Sol_VV.PV	;
DO_1_GE.Data.6	:= DO_1_GE.Bits.Soot_Blowing_vv_2	:=   	No2.Blower_No2_Sol_VV.PV	;
DO_1_GE.Data.7	:= DO_1_GE.Bits.Soot_Blowing_vv_3	:=   	No2.Blower_No3_Sol_VV.PV	;
DO_1_GE.Data.8	:= DO_1_GE.Bits.Soot_Blowing_vv_4	:=   	No2.Blower_No4_Sol_VV.PV	;


AO_4_23_17( IN := No2.Dosing_Control_VV )                       ;
AO_4_23_18( IN := No2.Nox_Con_Out )                       ;
AO_4_23_19( IN := No2.Dosing_Urea_Flowmeter_to_AMS)  ;
AO_4_23_32( IN := No2.Reducing_Agent_Feedback)  ;



NO2.Nox_Con_Out.AV:=NO2.Nox_Concentration.PV;
NO2.Dosing_Urea_Flowmeter_to_AMS.AV:=NO2.Dosing_Urea_Flowmeter.PV;
NO2.Reducing_Agent_Feedback.AV:=NO2.Dosing_Urea_Flowmeter.PV;

IF (cardId23 >0) THEN
	Mio_SetValue(cardId23,17,REAL_TO_DWORD(No2.Dosing_Control_VV.VAL));
	Mio_SetValue(cardId23,18,REAL_TO_DWORD(No2.Nox_Con_Out.VAL));
	Mio_SetValue(cardId23,19,REAL_TO_DWORD(No2.Dosing_Urea_Flowmeter_to_AMS.VAL));

END_IF;


END_PROGRAM