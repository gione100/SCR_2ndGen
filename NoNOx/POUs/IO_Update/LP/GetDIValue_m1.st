PROGRAM GetDIValue_m1
VAR
(*   diAutoMan:HDIFB; *)

	DI_1_3_1	:    	 HDI		;
	DI_1_3_2	:    	 HDI		;
	DI_1_3_3	:    	 HDI		;
	DI_1_3_4	:    	 HDI		;
	DI_1_3_5	:    	 HDI		;
	DI_1_3_6	:    	 HDI		;
	DI_1_3_7	:    	 HDI		;
	DI_1_3_8	:    	 HDI		;
	DI_1_3_9	:    	 HDI		;
	DI_1_3_10	:    	 HDI		;
	DI_1_3_11	:    	 HDI		;
	DI_1_3_12	:    	 HDI		;
	DI_1_3_13	:    	 HDI		;
	DI_1_3_14	:    	 HDI		;
	DI_1_3_15	:    	 HDI		;
	DI_1_3_16	:    	 HDI		;

	DI_1_3_17	:    	 HDI		;
	DI_1_3_18	:    	 HDI		;
	DI_1_3_19	:    	 HDI		;
	DI_1_3_20	:    	 HDI		;
	DI_1_3_21	:    	 HDI		;
	DI_1_3_22	:    	 HDI		;
	DI_1_3_23	:    	 HDI		;
	DI_1_3_24	:    	 HDI		;
	DI_1_3_25	:    	 HDI		;
	DI_1_3_26	:    	 HDI		;
	DI_1_3_27	:    	 HDI		;
	DI_1_3_28	:    	 HDI		;
	DI_1_3_29	:    	 HDI		;
	DI_1_3_30	:    	 HDI		;
	DI_1_3_31	:    	 HDI		;
	DI_1_3_32	:    	 HDI		;

END_VAR
(*  DI Check *)
IF (LP_SET.stControlParam[14].VAL=0) THEN(*HiLS mode*)
	IF (cardId3 >0 AND uiShipNo=11)THEN (*3097 modbus & wire *)
		LP.ASV_Open.VAL:=    			Mio_GetValueDI(cardId3,1);
		LP.ASV_Close.VAL:=    			Mio_GetValueDI(cardId3,2);
		LP.BTV_Open.VAL:=    			Mio_GetValueDI(cardId3,3);
		LP.BTV_Close.VAL:=    			Mio_GetValueDI(cardId3,4);
		LP.RSV_Open.VAL :=    			Mio_GetValueDI(cardId3,5);
		LP.RSV_Close.VAL:=    			Mio_GetValueDI(cardId3,6);
		LP.RBV_Open.VAL:=    			Mio_GetValueDI(cardId3,7);
		LP.RBV_Close.VAL:=    			Mio_GetValueDI(cardId3,8);
		LP.EGB_SV_Open.VAL:=    		Mio_GetValueDI(cardId3,9);
		LP.EGB_SV_Close.VAL:=    		Mio_GetValueDI(cardId3,10);
	(*	spare_cardId3_10:=    			Mio_GetValueDI(cardId3,11);*)
		LP.Enable_Reducing_Agent.VAL := Mio_GetValueDI(cardId3,12);
		LP.Engage_SCR.VAL:=    			Mio_GetValueDI(cardId3,13);
		LP.Engine_Running.VAL:=         modbusmap[1100].14 ;
		LP.Low_Sulfur_Supplied.VAL:=    modbusmap[1100].15;
		LP.Regeneration_Start.VAL:= 	modbusmap[1101].0;
		LP.Standby_Heat_Start.VAL:=	    modbusmap[1101].1;
		LP.Emcy_Stop_Bridge.VAL:=		Mio_GetValueDI(cardId3,21) ;
		LP.Emcy_Stop_ECR.VAL:=			Mio_GetValueDI(cardId3,22) ;
		LP.Regeneration_Stop.VAL:=	    modbusmap[1101].14;
		LP.Standby_Heat_Stop.VAL:=	    modbusmap[1101].15 ;
	ELSIF (cardId3 >0) THEN
		LP.ASV_Open.VAL:=    			Mio_GetValueDI(cardId3,1);
		LP.ASV_Close.VAL:=    			Mio_GetValueDI(cardId3,2);
		LP.BTV_Open.VAL:=    			Mio_GetValueDI(cardId3,3);
		LP.BTV_Close.VAL:=    			Mio_GetValueDI(cardId3,4);
		LP.RSV_Open.VAL :=    			Mio_GetValueDI(cardId3,5);
		LP.RSV_Close.VAL:=    			Mio_GetValueDI(cardId3,6);
		LP.RBV_Open.VAL:=    			Mio_GetValueDI(cardId3,7);
		LP.RBV_Close.VAL:=    			Mio_GetValueDI(cardId3,8);
		LP.EGB_SV_Open.VAL:=    		Mio_GetValueDI(cardId3,9);
		LP.EGB_SV_Close.VAL:=    		Mio_GetValueDI(cardId3,10);
	(*	spare_cardId3_10:=    			Mio_GetValueDI(cardId3,11);*)
		LP.Enable_Reducing_Agent.VAL := Mio_GetValueDI(cardId3,12);
		LP.Engage_SCR.VAL:=    			Mio_GetValueDI(cardId3,13);
	
		LP.Engine_Running.VAL :=    	Mio_GetValueDI(cardId3,15);
		LP.Low_Sulfur_Supplied.VAL:=    Mio_GetValueDI(cardId3,16);
		LP.Regeneration_Start.VAL:=    	Mio_GetValueDI(cardId3,17);
		LP.Standby_Heat_Start.VAL:=    	Mio_GetValueDI(cardId3,18);
	
		LP.Emcy_Stop_Bridge.VAL  	:=	Mio_GetValueDI(cardId3,21) ;
		LP.Emcy_Stop_ECR.VAL 		:=  Mio_GetValueDI(cardId3,22) ;

		LP.Regeneration_Stop.VAL  :=    Mio_GetValueDI(cardId3,31) ;
		LP.Standby_Heat_Stop.VAL  :=    Mio_GetValueDI(cardId3,32) ;
	END_IF
ELSE(*SiLS mode*)
	LP.ASV_Open.VAL                       :=    modbusmap[1100].0 ;
	LP.ASV_Close.VAL                      :=    modbusmap[1100].1;
	LP.BTV_Open.VAL                       :=    modbusmap[1100].2;
	LP.BTV_Close.VAL                      :=    modbusmap[1100].3;
	LP.RSV_Open.VAL                       :=    modbusmap[1100].4 ;
	LP.RSV_Close.VAL                      :=    modbusmap[1100].5 ;
	LP.RBV_Open.VAL                       :=    modbusmap[1100].6;
	LP.RBV_Close.VAL                      :=    modbusmap[1100].7 ;
	LP.EGB_SV_Open.VAL                    :=    modbusmap[1100].8;
	LP.EGB_SV_Close.VAL                   :=    modbusmap[1100].9;
	LP.Enable_Reducing_Agent.VAL          :=    modbusmap[1100].11 ;
	LP.Engage_SCR.VAL                     :=    modbusmap[1100].12 ;

	LP.Engine_Running.VAL               :=    modbusmap[1100].14 ;
	LP.Low_Sulfur_Supplied.VAL          :=    modbusmap[1100].15;

	LP.Regeneration_Start.VAL           :=    modbusmap[1101].0;
	LP.Standby_Heat_Start.VAL           :=    modbusmap[1101].1;
	LP.Emcy_Stop_Bridge.VAL 	        :=    modbusmap[1101].4 ;
	LP.Emcy_Stop_ECR.VAL 	          	:=    modbusmap[1101].5 ;
	LP.Regeneration_Stop.VAL  			:=    modbusmap[1101].14;
	LP.Standby_Heat_Stop.VAL			:=    modbusmap[1101].15 ;
END_IF;



IF (LP_SET.stSystemParam[12].VAL = 1) THEN									(* gabi 1017 *)
	LP.Reset.VAL      :=   modbusmap[1103].1;		(* gabi 1017 *)

	NO1_Supply.Man_Start		:= 	modbusmap[1108].1;	(* gabi 1112 *)
	NO1_Supply.Man_Stop			:= 	modbusmap[1108].2;	(* gabi 1112 *)
	NO2_Supply.Man_Start		:= 	modbusmap[1108].3;	(* gabi 1112 *)
	NO2_Supply.Man_Stop			:= 	modbusmap[1108].4;	(* gabi 1112 *)

END_IF

	DI_1_3_1( IN := LP.ASV_Open )	;
	DI_1_3_2( IN := LP.ASV_Close )	;
	DI_1_3_3( IN := LP.BTV_Open )	;
	DI_1_3_4( IN := LP.BTV_Close )	;
	DI_1_3_5( IN := LP.RSV_Open )	;
	DI_1_3_6( IN := LP.RSV_Close )	;
	DI_1_3_7( IN := LP.RBV_Open )	;
	DI_1_3_8( IN := LP.RBV_Close )	;
	DI_1_3_9( IN := LP.EGB_SV_Open )	;
	DI_1_3_10( IN := LP.EGB_SV_Close )	;
	DI_1_3_12( IN := LP.Enable_Reducing_Agent )	;
	DI_1_3_13( IN := LP.Engage_SCR )	;
(*	DI_1_3_14( IN := LP.UreatankDripTrayLevelHighHigh )	;*)
	DI_1_3_15( IN := LP.Engine_Running )	;
	DI_1_3_16( IN := LP.Low_Sulfur_Supplied )	;

	DI_1_3_17( IN := LP.Regeneration_Start )	;
	DI_1_3_18( IN := LP.Standby_Heat_Start )	;
(*	DI_1_3_19( IN := CMN.No1_Urea_Tank_LS_LO )	;*)
(*	DI_1_3_20( IN := CMN.No1_Urea_Tank_LS_LL )	;*)
	DI_1_3_21( IN := LP.Emcy_Stop_Bridge )	;
	DI_1_3_22( IN := LP.Emcy_Stop_ECR )	;
(*	DI_1_3_23( IN := CMN.UreatankTempHighHigh )	;
	DI_1_3_24( IN := CMN.Supply_Urea_Inlet_PDS );*)
(*	DI_1_3_25( IN := No1_Supply.Pump_Remote )	;
	DI_1_3_26( IN := No1_Supply.Pump_Abnormal )	;
	DI_1_3_27( IN := No1_Supply.Pump_Running )	;
	DI_1_3_28( IN := No2_Supply.Pump_Remote )	;
	DI_1_3_29( IN := No2_Supply.Pump_Abnormal )	;
	DI_1_3_30( IN := No2_Supply.Pump_Running )	;*)
	DI_1_3_31( IN := LP.Regeneration_Stop )	;
	DI_1_3_32( IN := LP.Standby_Heat_Stop )	;


	DI_0_Law.Data.0 :=DI_0_Law.Bits.ASV_Open :=LP.ASV_Open.VAL;
	DI_0_Law.Data.1 :=DI_0_Law.Bits.ASV_Close :=LP.ASV_Close.VAL;
	DI_0_Law.Data.2 :=DI_0_Law.Bits.BTV_Open :=LP.BTV_Open.VAL;
	DI_0_Law.Data.3 :=DI_0_Law.Bits.BTV_Close :=LP.BTV_Close.VAL;
	DI_0_Law.Data.4 :=DI_0_Law.Bits.RSV_Open :=LP.RSV_Open.VAL;
	DI_0_Law.Data.5 :=DI_0_Law.Bits.RSV_Close :=LP.RSV_Close.VAL;
	DI_0_Law.Data.6 :=DI_0_Law.Bits.RBV_Open :=LP.RBV_Open.VAL;
	DI_0_Law.Data.7 :=DI_0_Law.Bits.RBV_Close :=LP.RBV_Close.VAL;
	DI_0_Law.Data.8 :=DI_0_Law.Bits.EGB_SV_Open :=LP.EGB_SV_Open.VAL;
	DI_0_Law.Data.9 :=DI_0_Law.Bits.EGB_SV_Close :=LP.EGB_SV_Close.VAL;

	IF (stControlParam.Bits.SiLS_Operation=1)THEN
		ercs.iReducingAgentAllowed :=DI_0_Law.Data.11 :=DI_0_Law.Bits.ReducingAgentAllowed :=LP.Enable_Reducing_Agent.PV;
		ercs.iEngageSCR  :=DI_0_Law.Data.12 :=DI_0_Law.Bits.EngageSCR :=LP.Engage_SCR.PV;
		DI_0_Law.Data.14 :=DI_0_Law.Bits.ME_Running :=LP.Engine_Running.PV;
	ELSE
		ercs.iReducingAgentAllowed :=DI_0_Law.Data.11 :=DI_0_Law.Bits.ReducingAgentAllowed :=LP.Enable_Reducing_Agent.SV;
		ercs.iEngageSCR  :=DI_0_Law.Data.12 :=DI_0_Law.Bits.EngageSCR :=LP.Engage_SCR.SV;
		DI_0_Law.Data.14 :=DI_0_Law.Bits.ME_Running :=LP.Engine_Running.SV;
	END_IF
	DI_0_Law.Data.15 :=DI_0_Law.Bits.LowSulfurSupplied :=LP.Low_Sulfur_Supplied.VAL;

	DI_1_Law.Data.0 :=DI_1_Law.Bits.RegenerationStart :=LP.Regeneration_Start.VAL;
	DI_1_Law.Data.1 :=DI_1_Law.Bits.StandbyHeatStart :=LP.Standby_Heat_Start.VAL;
	DI_1_Law.Data.4 :=DI_1_Law.Bits.ESDBridge :=LP.Emcy_Stop_Bridge.VAL;
	DI_1_Law.Data.5 :=DI_1_Law.Bits.ESDECR :=LP.Emcy_Stop_ECR.VAL;
	DI_1_Law.Data.14 :=DI_1_Law.Bits.RegenerationStop :=LP.Regeneration_Stop.VAL;
	DI_1_Law.Data.15 :=DI_1_Law.Bits.StandbyHeatStop :=LP.Standby_Heat_Stop.VAL;

	DI_0_AutoFlag.Data.0 :=DI_0_AutoFlag.Bits.ASV_Open :=LP.ASV_Open.Man;
	DI_0_AutoFlag.Data.1 :=DI_0_AutoFlag.Bits.ASV_Close :=LP.ASV_Close.Man;
	DI_0_AutoFlag.Data.2 :=DI_0_AutoFlag.Bits.BTV_Open :=LP.BTV_Open.Man;
	DI_0_AutoFlag.Data.3 :=DI_0_AutoFlag.Bits.BTV_Close :=LP.BTV_Close.Man;
	DI_0_AutoFlag.Data.4 :=DI_0_AutoFlag.Bits.RSV_Open :=LP.RSV_Open.Man;
	DI_0_AutoFlag.Data.5 :=DI_0_AutoFlag.Bits.RSV_Close :=LP.RSV_Close.Man;
	DI_0_AutoFlag.Data.6 :=DI_0_AutoFlag.Bits.RBV_Open :=LP.RBV_Open.Man;
	DI_0_AutoFlag.Data.7 :=DI_0_AutoFlag.Bits.RBV_Close :=LP.RBV_Close.Man;
	DI_0_AutoFlag.Data.8 :=DI_0_AutoFlag.Bits.EGB_SV_Open :=LP.EGB_SV_Open.Man;
	DI_0_AutoFlag.Data.9 :=DI_0_AutoFlag.Bits.EGB_SV_Close :=LP.EGB_SV_Close.Man;
	DI_0_AutoFlag.Data.11 :=DI_0_AutoFlag.Bits.ReducingAgentAllowed :=LP.Enable_Reducing_Agent.Man;
	DI_0_AutoFlag.Data.12 :=DI_0_AutoFlag.Bits.EngageSCR :=LP.Engage_SCR.Man;
	DI_0_AutoFlag.Data.14 :=DI_0_AutoFlag.Bits.ME_Running :=LP.Engine_Running.Man;
	DI_0_AutoFlag.Data.15 :=DI_0_AutoFlag.Bits.LowSulfurSupplied :=LP.Low_Sulfur_Supplied.Man;

	DI_1_AutoFlag.Data.0 :=DI_1_AutoFlag.Bits.RegenerationStart :=LP.Regeneration_Start.Man;
	DI_1_AutoFlag.Data.1 :=DI_1_AutoFlag.Bits.StandbyHeatStart :=LP.Standby_Heat_Start.Man;
	DI_1_AutoFlag.Data.4 :=DI_1_AutoFlag.Bits.ESDBridge :=LP.Emcy_Stop_Bridge.Man;
	DI_1_AutoFlag.Data.5 :=DI_1_AutoFlag.Bits.ESDECR :=LP.Emcy_Stop_ECR.Man;
	DI_1_AutoFlag.Data.14 :=DI_1_AutoFlag.Bits.StandbyHeatStop :=LP.Regeneration_Stop.Man;
	DI_1_AutoFlag.Data.15 :=DI_1_AutoFlag.Bits.StandbyHeatStop :=LP.Standby_Heat_Stop.Man;


	
	DI_0_ManSet.Data.0 :=DI_0_ManSet.Bits.ASV_Open :=LP.ASV_Open.PV;
	DI_0_ManSet.Data.1 :=DI_0_ManSet.Bits.ASV_Close :=LP.ASV_Close.PV;
	DI_0_ManSet.Data.2 :=DI_0_ManSet.Bits.BTV_Open :=LP.BTV_Open.PV;
	DI_0_ManSet.Data.3 :=DI_0_ManSet.Bits.BTV_Close :=LP.BTV_Close.PV;
	DI_0_ManSet.Data.4 :=DI_0_ManSet.Bits.RSV_Open :=LP.RSV_Open.PV;
	DI_0_ManSet.Data.5 :=DI_0_ManSet.Bits.RSV_Close :=LP.RSV_Close.PV;
	DI_0_ManSet.Data.6 :=DI_0_ManSet.Bits.RBV_Open :=LP.RBV_Open.PV;
	DI_0_ManSet.Data.7 :=DI_0_ManSet.Bits.RBV_Close :=LP.RBV_Close.PV;
	DI_0_ManSet.Data.8 :=DI_0_ManSet.Bits.EGB_SV_Open :=LP.EGB_SV_Open.PV;
	DI_0_ManSet.Data.9 :=DI_0_ManSet.Bits.EGB_SV_Close :=LP.EGB_SV_Close.PV;
	DI_0_ManSet.Data.11 :=DI_0_ManSet.Bits.ReducingAgentAllowed :=LP.Enable_Reducing_Agent.PV;
	DI_0_ManSet.Data.12 :=DI_0_ManSet.Bits.EngageSCR :=LP.Engage_SCR.PV;
	DI_0_ManSet.Data.14 :=DI_0_ManSet.Bits.ME_Running :=LP.Engine_Running.PV;
	DI_0_ManSet.Data.15 :=DI_0_ManSet.Bits.LowSulfurSupplied :=LP.Low_Sulfur_Supplied.PV;

	DI_1_ManSet.Data.0 :=DI_1_ManSet.Bits.RegenerationStart :=LP.Regeneration_Start.PV;
	DI_1_ManSet.Data.1 :=DI_1_ManSet.Bits.StandbyHeatStart :=LP.Standby_Heat_Start.PV;
	DI_1_ManSet.Data.4 :=DI_1_ManSet.Bits.ESDBridge :=LP.Emcy_Stop_Bridge.PV;
	DI_1_ManSet.Data.5 :=DI_1_ManSet.Bits.ESDBridge :=LP.Emcy_Stop_Bridge.PV;
	DI_1_ManSet.Data.14 :=DI_1_ManSet.Bits.RegenerationStop :=LP.Regeneration_Stop.PV;
	DI_1_ManSet.Data.15 :=DI_1_ManSet.Bits.StandbyHeatStop :=LP.Standby_Heat_Stop.PV;




END_PROGRAM