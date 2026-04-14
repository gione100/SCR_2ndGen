PROGRAM GetDIValue_CMN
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

	DI_2_4_1	:    	 HDI		;
	DI_2_4_2	:    	 HDI		;
	DI_2_4_3	:    	 HDI		;
	DI_2_4_4	:    	 HDI		;
	DI_2_4_5	:    	 HDI		;
	DI_2_4_6	:    	 HDI		;
	DI_2_4_7	:    	 HDI		;
	DI_2_4_8	:    	 HDI		;
	DI_2_4_9	:    	 HDI		;
	DI_2_4_10	:    	 HDI		;
	DI_2_4_11	:    	 HDI		;
	DI_2_4_12	:    	 HDI		;
	DI_2_4_13	:    	 HDI		;
	DI_2_4_14	:    	 HDI		;
	DI_2_4_15	:    	 HDI		;
	DI_2_4_16	:    	 HDI		;

	DI_2_4_17	:    	 HDI		;
	DI_2_4_18	:    	 HDI		;
	DI_2_4_19	:    	 HDI		;
	DI_2_4_20	:    	 HDI		;
	DI_2_4_21	:    	 HDI		;
	DI_2_4_22	:    	 HDI		;
	DI_2_4_23	:    	 HDI		;
	DI_2_4_24	:    	 HDI		;
	DI_2_4_25	:    	 HDI		;
	DI_2_4_26	:    	 HDI		;
	DI_2_4_27	:    	 HDI		;
	DI_2_4_28	:    	 HDI		;
	DI_2_4_29	:    	 HDI		;
	DI_2_4_30	:    	 HDI		;
	DI_2_4_31	:    	 HDI		;
	DI_2_4_32	:    	 HDI		;

	DI_3_18_12	:    	 HDI		;
	DI_3_18_13	:    	 HDI		;
	DI_3_18_14	:    	 HDI		;
	DI_3_18_15	:    	 HDI		;
	DI_3_18_16	:    	 HDI		;
	DI_3_18_30: HDI;
	DI_3_18_31	:    	 HDI		;

	alarm_pass: BOOL;
	countsupplyno1run: UINT;
	countsupplyno2run: UINT;

END_VAR
(*  DI Check *)
CMN.GE_Emcy_Stop_Cmd_Local.VAL:=1;
IF (LP_SET.stControlParam[14].VAL=0) THEN (*sils mode (1), HIls mode (0) *)
	IF(cardId3 >0 AND uiShipNo=11 OR uiShipNo=12 OR uiShipNo=13)THEN (*3097 modbus & wire *)

			CMN.UreaTankDripTrayLevelHIHI.VAL:=	    Mio_GetValueDI(cardId3,14) ;
			IF( uiShipNo=11)THEN
				CMN.No1_Urea_Tank_LS_LO.VAL:=   	modbusmap[1101].2 ;
			ELSE
				CMN.No1_Urea_Tank_LS_LO.VAL:=   	Mio_GetValueDI(cardId3,19) ;
			END_IF
			CMN.No1_Urea_Tank_LS_LL.VAL:=   		Mio_GetValueDI(cardId3,20) ;
			CMN.UreaTankTempHIHI.VAL:=			    Mio_GetValueDI(cardId3,23) ;
			CMN.Supply_Urea_Inlet_PDS.VAL:=			Mio_GetValueDI(cardId3,24) ;
			No1_Supply.Pump_Remote.VAL:=		    Mio_GetValueDI(cardId3,25) ;
			No1_Supply.Pump_Abnormal.VAL:=  	  Mio_GetValueDI(cardId3,26) ;
			No1_Supply.Pump_Running.VAL:=  		  Mio_GetValueDI(cardId3,27) ;
			No2_Supply.Pump_Remote.VAL:=  		  Mio_GetValueDI(cardId3,28) ;
			No2_Supply.Pump_Abnormal.VAL:=  	  Mio_GetValueDI(cardId3,29) ;
			No2_Supply.Pump_Running.VAL:=  		  Mio_GetValueDI(cardId3,30) ;

	ELSIF (cardId3 >0) THEN

		CMN.No1_Urea_Tank_LS_LO.VAL        :=    Mio_GetValueDI(cardId3,19) ;
		CMN.No1_Urea_Tank_LS_LL.VAL        :=    Mio_GetValueDI(cardId3,20) ;
		CMN.UreaTankTempHIHI.VAL           :=    Mio_GetValueDI(cardId3,23) ;
		CMN.Supply_Urea_Inlet_PDS.VAL      :=    Mio_GetValueDI(cardId3,24) ;
		No1_Supply.Pump_Remote.VAL         :=    Mio_GetValueDI(cardId3,25) ;
		No1_Supply.Pump_Abnormal.VAL       :=    Mio_GetValueDI(cardId3,26) ;
		No1_Supply.Pump_Running.VAL        :=    Mio_GetValueDI(cardId3,27) ;
		No2_Supply.Pump_Remote.VAL         :=    Mio_GetValueDI(cardId3,28) ;
		No2_Supply.Pump_Abnormal.VAL       :=    Mio_GetValueDI(cardId3,29) ;
		No2_Supply.Pump_Running.VAL        :=    Mio_GetValueDI(cardId3,30) ;

 	END_IF;

	IF (cardId4 >0) THEN
		CMN.SCR_Power_Fail.VAL              :=    Mio_GetValueDI(cardId4,9)             ;
		CMN.SCR_Emergency_Power_Fail.VAL    :=    Mio_GetValueDI(cardId4,10)             ;
		CMN.DC_Low_Insulation.VAL           :=    Mio_GetValueDI(cardId4,11)            ;
		CMN.UPS_Power_Fail.VAL              :=    Mio_GetValueDI(cardId4,12)            ;
		CMN.PSU_SYS_Power_Fail.VAL          :=    Mio_GetValueDI(cardId4,13)            ;
		CMN.PSU_VAL_Power_Fail.VAL          :=    Mio_GetValueDI(cardId4,14)            ;
		CMN.Fan_Power_Fail.VAL              :=    Mio_GetValueDI(cardId4,15)            ;
(*		CMN.AlarmACK.VAL					:=    Mio_GetValueDI(cardId4,16)      OR modbusmap[1108].0;*)
		CMN.Supply_Pump_Auto.VAL            :=    Mio_GetValueDI(cardId4,17)            ;
	END_IF;

	IF (cardId18 >0) THEN
		CMN.GE_Emcy_Stop_Cmd_Panel.VAL       :=    Mio_GetValueDI(cardId18,12);
		CMN.GE_Emcy_Stop_Cmd_Bridge.VAL      :=    Mio_GetValueDI(cardId18,13);
		CMN.GE_Emcy_Stop_Cmd_ECR.VAL         :=    Mio_GetValueDI(cardId18,14);
		CMN.GE_Emcy_Stop_Cmd_Local.VAL       :=    Mio_GetValueDI(cardId18,15);
		CMN.SCR_Shunt_Trip.VAL               :=    Mio_GetValueDI(cardId18,16);
		CMN.Reset_Alarm.VAL   				 :=Mio_GetValueDI(cardId18,30) OR modbusmap[1108].1; ; (*ge alarm reset button value*)
		IF(uiShipNo=11 OR uiShipNo=13)THEN (*3097 modbus & wire *)
			CMN.GE_Low_Sulfur_Fuel_Supplied.VAL  :=   modbusmap[1201].14;
		ELSE
			CMN.GE_Low_Sulfur_Fuel_Supplied.VAL  :=   Mio_GetValueDI(cardId18,31) ;
		END_IF
	END_IF;

ELSE

	 
	CMN.UreaTankDripTrayLevelHIHI.VAL    :=    modbusmap[1100].13 ;
	CMN.No1_Urea_Tank_LS_LO.VAL           :=    modbusmap[1101].2 ;
	CMN.No1_Urea_Tank_LS_LL.VAL           :=    modbusmap[1101].3 ;
	CMN.UreaTankTempHIHI.VAL 	          :=    modbusmap[1101].6 ;
	CMN.Supply_Urea_Inlet_PDS.VAL         :=    modbusmap[1101].7 ;
	No1_Supply.Pump_Remote.VAL            :=    modbusmap[1101].8 ;
	No1_Supply.Pump_Abnormal.VAL          :=    modbusmap[1101].9 ;
	No1_Supply.Pump_Running.VAL           :=    modbusmap[1101].10;
	No2_Supply.Pump_Remote.VAL            :=    modbusmap[1101].11;
	No2_Supply.Pump_Abnormal.VAL          :=    modbusmap[1101].12;
	No2_Supply.Pump_Running.VAL           :=    modbusmap[1101].13;

	CMN.SCR_Power_Fail.VAL                :=    modbusmap[1102].8;
	CMN.SCR_Emergency_Power_Fail.VAL      :=    modbusmap[1102].9;
	CMN.DC_Low_Insulation.VAL             :=    modbusmap[1102].10;
	CMN.UPS_Power_Fail.VAL                :=    modbusmap[1102].11;
	CMN.PSU_SYS_Power_Fail.VAL            :=    modbusmap[1102].12;
	CMN.PSU_VAL_Power_Fail.VAL            :=    modbusmap[1102].13;
	CMN.Fan_Power_Fail.VAL                :=    modbusmap[1102].14;


	CMN.Supply_Pump_Auto.VAL              :=    modbusmap[1103].0;
END_IF;

IF (LP_SET.stSystemParam[12].VAL = 1) THEN	(*factory mode*)(* gabi 1017 *)
	CMN.Reset_Alarm.VAL      :=   Mio_GetValueDI(cardId18,30) OR modbusmap[1103].1;		(* gabi 1017 *)
END_IF

	DI_1_3_14( IN := CMN.UreaTankDripTrayLevelHIHI )	;

	DI_1_3_19( IN := CMN.No1_Urea_Tank_LS_LO )	;
	DI_1_3_20( IN := CMN.No1_Urea_Tank_LS_LL )	;

	DI_1_3_23( IN := CMN.UreaTankTempHIHI )	;
	DI_1_3_24( IN := CMN.Supply_Urea_Inlet_PDS );
	DI_1_3_25( IN := No1_Supply.Pump_Remote )	;
	DI_1_3_26( IN := No1_Supply.Pump_Abnormal )	;
	DI_1_3_27( IN := No1_Supply.Pump_Running )	;
	DI_1_3_28( IN := No2_Supply.Pump_Remote )	;
	DI_1_3_29( IN := No2_Supply.Pump_Abnormal )	;
	DI_1_3_30( IN := No2_Supply.Pump_Running )	;

	DI_2_4_9( IN := CMN.SCR_Power_Fail )	;
	DI_2_4_10( IN := CMN.SCR_Emergency_Power_Fail )	;
	DI_2_4_11( IN := CMN.DC_Low_Insulation )	;
	DI_2_4_12( IN := CMN.UPS_Power_Fail )	;
	DI_2_4_13( IN := CMN.PSU_SYS_Power_Fail )	;
	DI_2_4_14( IN := CMN.PSU_VAL_Power_Fail )	;
	DI_2_4_15( IN := CMN.Fan_Power_Fail )	;
	DI_2_4_16( IN := CMN.AlarmACK )	;

	DI_2_4_17( IN := CMN.Supply_Pump_Auto )	;

	DI_3_18_12( IN := CMN.GE_Emcy_Stop_Cmd_Local )	;
	DI_3_18_13( IN := CMN.GE_Emcy_Stop_Cmd_Bridge )	;
	DI_3_18_14( IN := CMN.GE_Emcy_Stop_Cmd_ECR )	;
	DI_3_18_15( IN := CMN.GE_Emcy_Stop_Cmd_Panel )	;
	(*DI_3_18_16( IN := CMN.SCR_Shunt_Trip )	;*)
	DI_3_18_30( IN := CMN.Reset_Alarm )	;
	DI_3_18_31( IN := CMN.GE_Low_Sulfur_Fuel_Supplied )	;

	No1_Supply.Supply_Automode:=No2_Supply.Supply_Automode:=CMN.Supply_Pump_Auto.PV;
	(**************)
	DI_0_Law.Data.13 :=DI_0_Law.Bits.UreaTankDripTrayLevelHIHI :=CMN.UreaTankDripTrayLevelHIHI.VAL;

	DI_1_Law.Data.2 :=DI_1_Law.Bits.UreaTankLevelLow :=CMN.No1_Urea_Tank_LS_LO.VAL;
	DI_1_Law.Data.3 :=DI_1_Law.Bits.UreaTankLevelLowLow :=CMN.No1_Urea_Tank_LS_LL.VAL;

	DI_1_Law.Data.6 :=DI_1_Law.Bits.UreaTankTempHIHI :=CMN.UreaTankTempHIHI.VAL;
	DI_1_Law.Data.7 :=DI_1_Law.Bits.SupplyUreaInletPDS :=CMN.Supply_Urea_Inlet_PDS.VAL;
	DI_1_Law.Data.8 :=DI_1_Law.Bits.No1SupplyPumpRemote :=No1_Supply.Pump_Remote.VAL ;
	DI_1_Law.Data.9 :=DI_1_Law.Bits.No1SupplyPumpAbnormal :=No1_Supply.Pump_Abnormal.VAL;
	IF (No1_Supply.Pump_Running.PV=1)THEN
		DI_1_Law.Data.10 :=SupplyStarter.iNo1SupplyPumpRunning :=DI_1_Law.Bits.No1SupplyPumpRunning :=No1_Supply.Pump_Running.PV;
		countsupplyno1run:=0;
	ELSE
		countsupplyno1run:=countsupplyno1run+1;
		IF(countsupplyno1run> 5* uMainTick)THEN
				DI_1_Law.Data.10 :=SupplyStarter.iNo1SupplyPumpRunning :=0;
		END_IF
	END_IF
	
	DI_1_Law.Data.11 := DI_1_Law.Bits.No2SupplyPumpRemote :=No2_Supply.Pump_Remote.VAL ;
	DI_1_Law.Data.12 :=DI_1_Law.Bits.No2SupplyPumpAbnormal := No2_Supply.Pump_Abnormal.VAL;
	IF (No2_Supply.Pump_Running.PV=1)THEN
		DI_1_Law.Data.13 :=SupplyStarter.iNo2SupplyPumpRunning :=DI_1_Law.Bits.No2SupplyPumpRunning :=No2_Supply.Pump_Running.PV;
		countsupplyno2run:=0;
	ELSE
		countsupplyno2run:=countsupplyno2run+1;
		IF(countsupplyno2run> 5* uMainTick)THEN
			DI_1_Law.Data.13 :=SupplyStarter.iNo2SupplyPumpRunning :=0;
		END_IF
	END_IF
	SupplyStarter.iNo1SupplyPumpRemote:= (No1_Supply.Pump_Remote.PV);
	SupplyStarter.iNo2SupplyPumpRemote:= (No2_Supply.Pump_Remote.PV);
	SupplyStarter.iNo1SupplyPumpAbnormal := NOT(No1_Supply.Pump_Abnormal.PV);
	SupplyStarter.iNo2SupplyPumpAbnormal := NOT(No2_Supply.Pump_Abnormal.PV);

	DI_2_Law.Data.8 :=DI_2_Law.Bits.PowerFail :=CMN.SCR_Power_Fail.VAL;
	DI_2_Law.Data.9 :=DI_2_Law.Bits.EmergencyPowerFail :=CMN.SCR_Emergency_Power_Fail.VAL;
	DI_2_Law.Data.10 :=DI_2_Law.Bits.DCLowInsulation :=CMN.DC_Low_Insulation.VAL ;
	DI_2_Law.Data.11 :=DI_2_Law.Bits.UPSPowerFail :=CMN.UPS_Power_Fail.VAL;
	DI_2_Law.Data.12 :=DI_2_Law.Bits.PSU4SystemPowerFail :=CMN.PSU_SYS_Power_Fail.VAL;
	DI_2_Law.Data.13 :=DI_2_Law.Bits.PSU4valvePowerFail :=CMN.PSU_VAL_Power_Fail.VAL;
	DI_2_Law.Data.14 :=DI_2_Law.Bits.FanPowerFail :=CMN.Fan_Power_Fail.VAL;
(*	DI_2_Law.Data.15 :=DI_2_Law.Bits.AlarmACK :=CMN.AlarmACK.VAL;*)
	
	DI_3_Law.Data.0 :=DI_3_Law.Bits.SupplyPumpAutoManual :=CMN.Supply_Pump_Auto.VAL;




(* ge common parameter *)
	DI_0_Law_GE.Data.11 :=DI_0_Law_GE.Bits.GE_Emcy_Stop_Cmd_Local :=CMN.GE_Emcy_Stop_Cmd_Local.VAL;
	DI_0_Law_GE.Data.12 :=DI_0_Law_GE.Bits.GE_Emcy_Stop_Cmd_Bridge :=CMN.GE_Emcy_Stop_Cmd_Bridge.VAL;
	DI_0_Law_GE.Data.13 :=DI_0_Law_GE.Bits.GE_Emcy_Stop_Cmd_ECR :=CMN.GE_Emcy_Stop_Cmd_ECR.VAL;
	DI_0_Law_GE.Data.14 :=DI_0_Law_GE.Bits.GE_Emcy_Stop_Cmd_Panel :=CMN.GE_Emcy_Stop_Cmd_Panel.VAL;

	DI_1_Law_GE.Data.13 :=DI_1_Law_GE.Bits.Reset_GE_Alarm :=CMN.Reset_Alarm.VAL ;
	DI_1_Law_GE.Data.14 :=DI_1_Law_GE.Bits.GE_Low_Sulfur_Fuel_Supplied :=CMN.GE_Low_Sulfur_Fuel_Supplied.VAL;

	(**************)
	DI_0_AutoFlag.Data.13:=DI_0_AutoFlag.Bits.UreaTankDripTrayLevelHIHI:=CMN.UreaTankDripTrayLevelHIHI.Man;
	DI_1_AutoFlag.Data.2 :=DI_1_AutoFlag.Bits.UreaTankLevelLow :=CMN.No1_Urea_Tank_LS_LO.Man;
	DI_1_AutoFlag.Data.3 :=DI_1_AutoFlag.Bits.UreaTankLevelLowLow :=CMN.No1_Urea_Tank_LS_LL.Man;
	DI_1_AutoFlag.Data.6 :=DI_1_AutoFlag.Bits.UreaTankTempHIHI :=CMN.UreaTankTempHIHI.Man;
	DI_1_AutoFlag.Data.7 :=DI_1_AutoFlag.Bits.SupplyUreaInletPDS :=CMN.Supply_Urea_Inlet_PDS.Man;
	DI_1_AutoFlag.Data.8 :=DI_1_AutoFlag.Bits.No1SupplyPumpRemote :=No1_Supply.Pump_Remote.Man ;
	DI_1_AutoFlag.Data.9 :=DI_1_AutoFlag.Bits.No1SupplyPumpAbnormal :=No1_Supply.Pump_Abnormal.Man;
	DI_1_AutoFlag.Data.10 :=DI_1_AutoFlag.Bits.No1SupplyPumpRunning :=No1_Supply.Pump_Running.Man;
	DI_1_AutoFlag.Data.11 :=DI_1_AutoFlag.Bits.No2SupplyPumpRemote :=No2_Supply.Pump_Remote.Man ;
	DI_1_AutoFlag.Data.12 :=DI_1_AutoFlag.Bits.No2SupplyPumpAbnormal := No2_Supply.Pump_Abnormal.Man;
	DI_1_AutoFlag.Data.13 :=DI_1_AutoFlag.Bits.No2SupplyPumpRunning :=No2_Supply.Pump_Running.Man;
	DI_2_AutoFlag.Data.8 :=DI_2_AutoFlag.Bits.PowerFail :=CMN.SCR_Power_Fail.Man;
	DI_2_AutoFlag.Data.9 :=DI_2_AutoFlag.Bits.EmergencyPowerFail :=CMN.SCR_Emergency_Power_Fail.Man;
	DI_2_AutoFlag.Data.10 :=DI_2_AutoFlag.Bits.DCLowInsulation :=CMN.DC_Low_Insulation.Man ;
	DI_2_AutoFlag.Data.11 :=DI_2_AutoFlag.Bits.UPSPowerFail :=CMN.UPS_Power_Fail.Man;
	DI_2_AutoFlag.Data.12 :=DI_2_AutoFlag.Bits.PSU4SystemPowerFail :=CMN.PSU_SYS_Power_Fail.Man;
	DI_2_AutoFlag.Data.13 :=DI_2_AutoFlag.Bits.PSU4valvePowerFail :=CMN.PSU_VAL_Power_Fail.Man;
	DI_2_AutoFlag.Data.14 :=DI_2_AutoFlag.Bits.FanPowerFail :=CMN.Fan_Power_Fail.Man;
	DI_2_AutoFlag.Data.15 :=DI_2_AutoFlag.Bits.AlarmACK :=CMN.AlarmACK.Man;
	DI_3_AutoFlag.Data.0 :=DI_3_AutoFlag.Bits.SupplyPumpAutoManual :=CMN.Supply_Pump_Auto.Man;
(* ge common parameter *)
	DI_0_AutoFlag_GE.Data.11 :=DI_0_AutoFlag_GE.Bits.GE_Emcy_Stop_Cmd_Local :=CMN.GE_Emcy_Stop_Cmd_Local.Man;
	DI_0_AutoFlag_GE.Data.12 :=DI_0_AutoFlag_GE.Bits.GE_Emcy_Stop_Cmd_Bridge :=CMN.GE_Emcy_Stop_Cmd_Bridge.Man;
	DI_0_AutoFlag_GE.Data.13 :=DI_0_AutoFlag_GE.Bits.GE_Emcy_Stop_Cmd_ECR :=CMN.GE_Emcy_Stop_Cmd_ECR.Man;
	DI_0_AutoFlag_GE.Data.14 :=DI_0_AutoFlag_GE.Bits.GE_Emcy_Stop_Cmd_Panel :=CMN.GE_Emcy_Stop_Cmd_Panel.Man;
	DI_1_AutoFlag_GE.Data.13 :=DI_1_AutoFlag_GE.Bits.Reset_GE_Alarm :=CMN.Reset_Alarm.Man ;
	DI_1_AutoFlag_GE.Data.14 :=DI_1_AutoFlag_GE.Bits.GE_Low_Sulfur_Fuel_Supplied :=CMN.GE_Low_Sulfur_Fuel_Supplied.Man;

	(**************)
	DI_0_ManSet.Data.13:=DI_0_ManSet.Bits.UreaTankDripTrayLevelHIHI:=CMN.UreaTankDripTrayLevelHIHI.PV;
	DI_1_ManSet.Data.2 :=DI_1_ManSet.Bits.UreaTankLevelLow :=CMN.No1_Urea_Tank_LS_LO.PV;
	DI_1_ManSet.Data.3 :=DI_1_ManSet.Bits.UreaTankLevelLowLow :=CMN.No1_Urea_Tank_LS_LL.PV;
	DI_1_ManSet.Data.6 :=DI_1_ManSet.Bits.UreaTankTempHIHI :=CMN.UreaTankTempHIHI.PV;
	DI_1_ManSet.Data.7 :=DI_1_ManSet.Bits.SupplyUreaInletPDS :=CMN.Supply_Urea_Inlet_PDS.PV;
	DI_1_ManSet.Data.8 :=DI_1_ManSet.Bits.No1SupplyPumpRemote :=No1_Supply.Pump_Remote.PV ;
	DI_1_ManSet.Data.9 :=DI_1_ManSet.Bits.No1SupplyPumpAbnormal :=No1_Supply.Pump_Abnormal.PV;
	DI_1_ManSet.Data.10 :=DI_1_ManSet.Bits.No1SupplyPumpRunning :=No1_Supply.Pump_Running.PV;
	DI_1_ManSet.Data.11 :=DI_1_ManSet.Bits.No2SupplyPumpRemote :=No2_Supply.Pump_Remote.PV ;
	DI_1_ManSet.Data.12 :=DI_1_ManSet.Bits.No2SupplyPumpAbnormal := No2_Supply.Pump_Abnormal.PV;
	DI_1_ManSet.Data.13 :=DI_1_ManSet.Bits.No2SupplyPumpRunning :=No2_Supply.Pump_Running.PV;
	DI_2_ManSet.Data.8 :=DI_2_ManSet.Bits.PowerFail :=CMN.SCR_Power_Fail.PV;
	DI_2_ManSet.Data.9 :=DI_2_ManSet.Bits.EmergencyPowerFail :=CMN.SCR_Emergency_Power_Fail.PV;
	DI_2_ManSet.Data.10 :=DI_2_ManSet.Bits.DCLowInsulation :=CMN.DC_Low_Insulation.PV ;
	DI_2_ManSet.Data.11 :=DI_2_ManSet.Bits.UPSPowerFail :=CMN.UPS_Power_Fail.PV;
	DI_2_ManSet.Data.12 :=DI_2_ManSet.Bits.PSU4SystemPowerFail :=CMN.PSU_SYS_Power_Fail.PV;
	DI_2_ManSet.Data.13 :=DI_2_ManSet.Bits.PSU4valvePowerFail :=CMN.PSU_VAL_Power_Fail.PV;
	DI_2_ManSet.Data.14 :=DI_2_ManSet.Bits.FanPowerFail :=CMN.Fan_Power_Fail.PV;
	DI_2_ManSet.Data.15 :=DI_2_ManSet.Bits.AlarmACK :=CMN.AlarmACK.PV;
	DI_3_ManSet.Data.0 :=DI_3_ManSet.Bits.SupplyPumpAutoManual :=CMN.Supply_Pump_Auto.PV;
(* ge common parameter *)
	DI_0_ManSet_GE.Data.11 :=DI_0_ManSet_GE.Bits.GE_Emcy_Stop_Cmd_Local :=CMN.GE_Emcy_Stop_Cmd_Local.PV;
	DI_0_ManSet_GE.Data.12 :=DI_0_ManSet_GE.Bits.GE_Emcy_Stop_Cmd_Bridge :=CMN.GE_Emcy_Stop_Cmd_Bridge.PV;
	DI_0_ManSet_GE.Data.13 :=DI_0_ManSet_GE.Bits.GE_Emcy_Stop_Cmd_ECR :=CMN.GE_Emcy_Stop_Cmd_ECR.PV;
	DI_0_ManSet_GE.Data.14 :=DI_0_ManSet_GE.Bits.GE_Emcy_Stop_Cmd_Panel :=CMN.GE_Emcy_Stop_Cmd_Panel.PV;
	DI_1_ManSet_GE.Data.13 :=DI_1_ManSet_GE.Bits.Reset_GE_Alarm :=CMN.Reset_Alarm.PV ;
	DI_1_ManSet_GE.Data.14 :=DI_1_ManSet_GE.Bits.GE_Low_Sulfur_Fuel_Supplied :=CMN.GE_Low_Sulfur_Fuel_Supplied.PV;

	(*Check	Supply pump no1 remote *)
		IF ( SupplyStarter.iNo1SupplyPumpRemote=TRUE) THEN
			 stSupplyManCond.Bits.No1_Supply_Pump_Remote:=1;
		ELSE
			 stSupplyManCond.Bits.No1_Supply_Pump_Remote:=0;
		END_IF
	(*Check	Supply pump no2 remote *)
		IF ( SupplyStarter.iNo2SupplyPumpRemote=TRUE) THEN
			 stSupplyManCond.Bits.No2_Supply_Pump_Remote:=1;
		ELSE
			 stSupplyManCond.Bits.No2_Supply_Pump_Remote:=0;
		END_IF
	(*Check	Supply pump no1 abnormal *)
		IF ( SupplyStarter.iNo1SupplyPumpAbnormal=TRUE ) THEN
			 stSupplyManCond.Bits.No1_Supply_Pump_Normal:=1;
		ELSE
			 stSupplyManCond.Bits.No1_Supply_Pump_Normal:=0;
		END_IF
	(*Check	Supply pump no2 abnormal *)
		IF ( SupplyStarter.iNo2SupplyPumpAbnormal=TRUE) THEN
			 stSupplyManCond.Bits.No2_Supply_Pump_Normal:=1;
		ELSE
			 stSupplyManCond.Bits.No2_Supply_Pump_Normal:=0;
		END_IF

END_PROGRAM