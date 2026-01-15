PROGRAM SetOutValue_No3
VAR
	DO_5_21_1  :   HDO         ;
	DO_5_21_2  :   HDO         ;
	DO_5_21_3  :   HDO         ;
	DO_5_21_4  :   HDO         ;
	DO_5_21_5  :   HDO         ;
	DO_5_21_6  :   HDO         ;
	DO_5_21_7  :   HDO         ;
	DO_5_21_8  :   HDO         ;
	DO_5_21_9  :   HDO         ;
	DO_5_21_10  :   HDO         ;
	DO_5_21_11  :   HDO         ;
	DO_5_21_12  :   HDO         ;
	DO_5_21_13  :   HDO         ;
	DO_5_21_14  :   HDO         ;
	DO_5_21_15  :   HDO         ;
	DO_5_21_16  :   HDO         ;

	AO_5_24_17  :   HAO         ;
	AO_5_24_18  :   HAO         ;
	AO_5_24_19  :   HAO         ;
	AO_5_24_20	: 	HAO;
	AO_5_24_21  :   HAO         ;
	AO_5_24_32	: 	HAO;

END_VAR
(* DO *)

DO_5_21_1( IN := No3.SCR_Ready )                           ;
DO_5_21_2( IN := No3.SCR_Active )                           ;
DO_5_21_3( IN := No3.Dosing_Urea_Sol_VV )                    ;
DO_5_21_4( IN := No3.Dosing_Air_Sol_VV )                 ;
DO_5_21_5( IN := No3.Dosing_Purging_Sol_VV )        ;
DO_5_21_6( IN := No3.Blower_No1_Sol_VV)                     ;
DO_5_21_7( IN := No3.Blower_No2_Sol_VV )                 ;
DO_5_21_8( IN := No3.Blower_No3_Sol_VV )            ;
DO_5_21_9( IN := No3.Blower_No4_Sol_VV )            ;
DO_5_21_10( IN := No3.Bypass_Sys_Ready )                    ;
DO_5_21_11( IN := No3.Bypass_Sys_Active )                 ;
DO_5_21_12( IN := No3.RSV_Open_Cmd )                   ;
DO_5_21_13( IN := No3.RBV_Open_Cmd )           ;
(* DO output  *)
IF (LP_SET.stSystemParam[3].VAL=1 AND LP_SET.stSystemParam[8].VAL =1)THEN (*Ge type on and no3 engine on*)
	IF(cardId21 >0 AND uiShipNo=11)THEN (*3097 modbus & wire *)
			modbusmap[1212].0:=No3.SCR_Ready.VAL ;
			modbusmap[1212].1:=No3.SCR_Active.VAL;
	ELSE

		Mio_SetValue(cardId21,1,BOOL_TO_DINT(No3.SCR_Ready.VAL))          ;
		Mio_SetValue(cardId21,2,BOOL_TO_DINT(No3.SCR_Active.VAL))        ;
	END_IF

		Mio_SetValue(cardId21,3,BOOL_TO_DINT(No3.Dosing_Urea_Sol_VV.VAL))          ;
		Mio_SetValue(cardId21,4,BOOL_TO_DINT(No3.Dosing_Air_Sol_VV.VAL))        ;
		Mio_SetValue(cardId21,5,BOOL_TO_DINT(No3.Dosing_Purging_Sol_VV.VAL))               ;
		Mio_SetValue(cardId21,6,BOOL_TO_DINT(No3.Blower_No1_Sol_VV.VAL))              ;
		Mio_SetValue(cardId21,7,BOOL_TO_DINT(No3.Blower_No2_Sol_VV.VAL))                  ;
		Mio_SetValue(cardId21,8,BOOL_TO_DINT(No3.Blower_No3_Sol_VV.VAL));
		Mio_SetValue(cardId21,9,BOOL_TO_DINT(No3.Blower_No4_Sol_VV.VAL));
		Mio_SetValue(cardId21,10,BOOL_TO_DINT(No3.Bypass_Sys_Ready.VAL));
		Mio_SetValue(cardId21,11,BOOL_TO_DINT(No3.Bypass_Sys_Active.VAL));
	 	Mio_SetValue(cardId21,12,BOOL_TO_DINT(No3.RSV_Open_Cmd.VAL));  (* No3.RSV_Open_Cmd.VAL *)
		Mio_SetValue(cardId21,13,BOOL_TO_DINT(No3.RBV_Open_Cmd.VAL));
END_IF;

DO_2_GE.Data.0  := DO_2_GE.Bits.SCR_Ready	:=    			No3.SCR_Ready.PV	;
DO_2_GE.Data.1	:= DO_2_GE.Bits.Tier3_Active	:=   		No3.SCR_Active.PV	;
DO_2_GE.Data.2	:= DO_2_GE.Bits.Dosing_Urea_Sol_vv	:=  	No3.Dosing_Urea_Sol_VV.PV	;
DO_2_GE.Data.3	:= DO_2_GE.Bits.Dosing_Air_Sol_vv	:=  	No3.Dosing_Air_Sol_VV.PV	;
DO_2_GE.Data.4	:= DO_2_GE.Bits.Dosing_Purging_Sol_vv:=	 	No3.Dosing_Purging_Sol_VV.PV	;
DO_2_GE.Data.5 	:= DO_2_GE.Bits.Soot_Blowing_vv_1	:=   	No3.Blower_No1_Sol_VV.PV	;
DO_2_GE.Data.6	:= DO_2_GE.Bits.Soot_Blowing_vv_2	:=   	No3.Blower_No2_Sol_VV.PV	;
DO_2_GE.Data.7	:= DO_2_GE.Bits.Soot_Blowing_vv_3	:=   	No3.Blower_No3_Sol_VV.PV	;
DO_2_GE.Data.8	:= DO_2_GE.Bits.Soot_Blowing_vv_4	:=   	No3.Blower_No4_Sol_VV.PV	;


AO_5_24_17( IN := No3.Dosing_Control_VV )                       ;
AO_5_24_18( IN := No3.Nox_Con_Out )                       ;
AO_5_24_19( IN := No3.Dosing_Urea_Flowmeter_to_AMS)  ;
AO_5_24_32( IN := No3.Reducing_Agent_Feedback)  ;

NO3.Nox_Con_Out.AV:=NO3.Nox_Concentration.PV;
NO3.Dosing_Urea_Flowmeter_to_AMS.AV:=NO3.Dosing_Urea_Flowmeter.PV;
NO3.Reducing_Agent_Feedback.AV:=NO3.Dosing_Urea_Flowmeter.PV;

IF (cardId24 >0) THEN
	Mio_SetValue(cardId24,17,REAL_TO_DWORD(No3.Dosing_Control_VV.VAL));
	Mio_SetValue(cardId24,18,REAL_TO_DWORD(No3.Nox_Con_Out.VAL));
	Mio_SetValue(cardId24,19,REAL_TO_DWORD(No3.Dosing_Urea_Flowmeter_to_AMS.VAL));

END_IF;

END_PROGRAM