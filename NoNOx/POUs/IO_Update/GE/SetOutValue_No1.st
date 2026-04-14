PROGRAM SetOutValue_No1
VAR
	DO_4_20_1  :   HDO         ;
	DO_4_20_2  :   HDO         ;
	DO_4_20_3  :   HDO         ;
	DO_4_20_4  :   HDO         ;
	DO_4_20_5  :   HDO         ;
	DO_4_20_6  :   HDO         ;
	DO_4_20_7  :   HDO         ;
	DO_4_20_8  :   HDO         ;
	DO_4_20_9  :   HDO         ;
	DO_4_20_10  :   HDO         ;
	DO_4_20_11  :   HDO         ;
	DO_4_20_12  :   HDO         ;
	DO_4_20_13  :   HDO         ;
	DO_4_20_14  :   HDO         ;
	DO_4_20_15  :   HDO         ;
	DO_4_20_16  :   HDO         ;

	AO_3_22_17  :   HAO         ;
	AO_3_22_18  :   HAO         ;
	AO_3_22_19  :   HAO         ;
	AO_3_22_20	: 	HAO;
	AO_3_22_21  :   HAO         ;
	AO_3_22_32	: 	HAO;
	SCR_Ready: BOOL;
END_VAR
(* DO *)

DO_4_20_1( IN := No1.SCR_Ready )                           ;
DO_4_20_2( IN := No1.SCR_Active )                           ;
DO_4_20_3( IN := No1.Dosing_Urea_Sol_VV )                    ;
DO_4_20_4( IN := No1.Dosing_Air_Sol_VV )                 ;
DO_4_20_5( IN := No1.Dosing_Purging_Sol_VV )        ;
DO_4_20_6( IN := No1.Blower_No1_Sol_VV)                     ;
DO_4_20_7( IN := No1.Blower_No2_Sol_VV )                 ;
DO_4_20_8( IN := No1.Blower_No3_Sol_VV )            ;
DO_4_20_9( IN := No1.Blower_No4_Sol_VV )            ;
DO_4_20_10( IN := No1.Bypass_Sys_Ready )                    ;
DO_4_20_11( IN := No1.Bypass_Sys_Active )                 ;
DO_4_20_12( IN := No1.RSV_Open_Cmd )                   ;
DO_4_20_13( IN := No1.RBV_Open_Cmd )           ;

(* DO output  *)
IF (LP_SET.stSystemParam[3].VAL=1 AND LP_SET.stSystemParam[6].VAL =1)THEN (*Ge type on and no1 engine on*)
	IF(cardId20 >0 AND uiShipNo=11)THEN (*3097 modbus & wire *)
			modbusmap[1210].0:=No1.SCR_Ready.VAL ;
			modbusmap[1210].1:=No1.SCR_Active.VAL;
	ELSE
		Mio_SetValue(cardId20,1,BOOL_TO_DINT(No1.SCR_Ready.VAL))          ;
		Mio_SetValue(cardId20,2,BOOL_TO_DINT(No1.SCR_Active.VAL))        ;
	END_IF
		Mio_SetValue(cardId20,3,BOOL_TO_DINT(No1.Dosing_Urea_Sol_VV.VAL))          ;
		Mio_SetValue(cardId20,4,BOOL_TO_DINT(No1.Dosing_Air_Sol_VV.VAL))        ;
		Mio_SetValue(cardId20,5,BOOL_TO_DINT(No1.Dosing_Purging_Sol_VV.VAL))               ;
		Mio_SetValue(cardId20,6,BOOL_TO_DINT(No1.Blower_No1_Sol_VV.VAL))              ;
		Mio_SetValue(cardId20,7,BOOL_TO_DINT(No1.Blower_No2_Sol_VV.VAL))                  ;
		Mio_SetValue(cardId20,8,BOOL_TO_DINT(No1.Blower_No3_Sol_VV.VAL));
		Mio_SetValue(cardId20,9,BOOL_TO_DINT(No1.Blower_No4_Sol_VV.VAL));
		Mio_SetValue(cardId20,10,BOOL_TO_DINT(No1.Bypass_Sys_Ready.VAL));
		Mio_SetValue(cardId20,11,BOOL_TO_DINT(No1.Bypass_Sys_Active.VAL));
		Mio_SetValue(cardId20,12,BOOL_TO_DINT(No1.RSV_Open_Cmd.VAL));
		Mio_SetValue(cardId20,13,BOOL_TO_DINT(No1.RBV_Open_Cmd.VAL));

END_IF;

DO_0_GE.Data.0  := DO_0_GE.Bits.SCR_Ready	:=    			No1.SCR_Ready.PV	;
DO_0_GE.Data.1	:= DO_0_GE.Bits.Tier3_Active	:=   		No1.SCR_Active.PV	;
DO_0_GE.Data.2	:= DO_0_GE.Bits.Dosing_Urea_Sol_vv	:=  	No1.Dosing_Urea_Sol_VV.PV	;
DO_0_GE.Data.3	:= DO_0_GE.Bits.Dosing_Air_Sol_vv	:=  	No1.Dosing_Air_Sol_VV.PV	;
DO_0_GE.Data.4	:= DO_0_GE.Bits.Dosing_Purging_Sol_vv	:= No1.Dosing_Purging_Sol_VV.PV	;
DO_0_GE.Data.5 	:= DO_0_GE.Bits.Soot_Blowing_vv_1	:=   	No1.Blower_No1_Sol_VV.PV	;
DO_0_GE.Data.6	:= DO_0_GE.Bits.Soot_Blowing_vv_2	:=   	No1.Blower_No2_Sol_VV.PV	;
DO_0_GE.Data.7	:= DO_0_GE.Bits.Soot_Blowing_vv_3	:=   	No1.Blower_No3_Sol_VV.PV	;
DO_0_GE.Data.8	:= DO_0_GE.Bits.Soot_Blowing_vv_4	:=   	No1.Blower_No4_Sol_VV.PV	;
DO_0_GE.Data.15	:= 	No1.Nox_FB_Compenasator_active_flag;

AO_3_22_17( IN := No1.Dosing_Control_VV )                       ;
AO_3_22_18( IN := No1.Nox_Con_Out )                       ;
AO_3_22_19( IN := No1.Dosing_Urea_Flowmeter_to_AMS)  ;
AO_3_22_32( IN := No1.Reducing_Agent_Feedback)  ;

No1.Nox_Con_Out.AV:=No1.Nox_Concentration.PV;
No1.Dosing_Urea_Flowmeter_to_AMS.AV:=No1.Dosing_Urea_Flowmeter.PV;
No1.Reducing_Agent_Feedback.AV:=No1.Dosing_Urea_Flowmeter.PV;

IF (cardId22 >0) THEN
	Mio_SetValue(cardId22,17,REAL_TO_DWORD(No1.Dosing_Control_VV.VAL));
	Mio_SetValue(cardId22,18,REAL_TO_DWORD(No1.Nox_Con_Out.VAL));
	Mio_SetValue(cardId22,19,REAL_TO_DWORD(No1.Dosing_Urea_Flowmeter_to_AMS.VAL));
END_IF;



END_PROGRAM