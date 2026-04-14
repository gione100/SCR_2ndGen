PROGRAM ModbusUpdateGE
VAR
iCnt:UINT:=0;
	(*Convert2Bit:Convert2BitTyp;
	UpdateSetting:BOOL:=FALSE;  *)
	Set_Law_flag_GE:Set_Law_FlagFB;
	UpdateSetting:BOOL:=FALSE;
END_VAR
iCnt:=iCnt+1;
(* Operation Time update *)
(* IN.timSCRRunningNow *)

No1.OP_Hour :=INT_TO_WORD( No1.sdtRemainTime.HOUR);
No1.OP_Min :=INT_TO_WORD(  No1.sdtRemainTime.MINUTE);
No1.OP_Sec :=INT_TO_WORD(  No1.sdtRemainTime.SECOND);
No2.OP_Hour :=INT_TO_WORD( No2.sdtRemainTime.HOUR);
No2.OP_Min :=INT_TO_WORD(  No2.sdtRemainTime.MINUTE);
No2.OP_Sec :=INT_TO_WORD(  No2.sdtRemainTime.SECOND);

No3.OP_Hour :=INT_TO_WORD( No3.sdtRemainTime.HOUR);
No3.OP_Min :=INT_TO_WORD(  No3.sdtRemainTime.MINUTE);
No3.OP_Sec :=INT_TO_WORD(  No3.sdtRemainTime.SECOND);
No4.OP_Hour :=INT_TO_WORD( No4.sdtRemainTime.HOUR);
No4.OP_Min :=INT_TO_WORD(  No4.sdtRemainTime.MINUTE);
No4.OP_Sec :=INT_TO_WORD(  No4.sdtRemainTime.SECOND);

gvlpvMem[1].timSCRRunningTotal :=No1.timSCRRunningTotal ;
gvlpvMem[1].iUreaConsumptionTotal :=No1.iUreaConsumptionTotal;
gvlpvMem[2].timSCRRunningTotal :=No2.timSCRRunningTotal;
gvlpvMem[2].iUreaConsumptionTotal :=No2.iUreaConsumptionTotal;

gvlpvMem[3].timSCRRunningTotal :=No3.timSCRRunningTotal;
gvlpvMem[3].iUreaConsumptionTotal :=No3.iUreaConsumptionTotal;
gvlpvMem[4].timSCRRunningTotal :=No4.timSCRRunningTotal;
gvlpvMem[4].iUreaConsumptionTotal :=No4.iUreaConsumptionTotal;

No1.PROCESS_SCR.bSCR_AutoMan :=No1.SCR_Remote_Mode.VAL;
No2.PROCESS_SCR.bSCR_AutoMan :=No2.SCR_Remote_Mode.VAL;

No3.PROCESS_SCR.bSCR_AutoMan :=No3.SCR_Remote_Mode.VAL;
No4.PROCESS_SCR.bSCR_AutoMan :=No4.SCR_Remote_Mode.VAL;

Set_Law_flag_GE(IN:=No1);
Set_Law_flag_GE(IN:=No2);
Set_Law_flag_GE(IN:=No3);
Set_Law_flag_GE(IN:=No4);

(*  setting parameter update  *)
IF (NO1.GE_SET.UpdateFlag.bFileReload=1
OR	NO2.GE_SET.UpdateFlag.bFileReload=1
OR	NO3.GE_SET.UpdateFlag.bFileReload=1
OR	NO4.GE_SET.UpdateFlag.bFileReload=1
) THEN (*DATA UPdate*)
	UpdateSetting:=TRUE;
	IF (UpdateSetting=TRUE) THEN
		ReloadSettingGE();		(*data save to memory*)
		ModbusUpdateSettingGE();	(*data recall from memory to program value*)
		UpdateSetting:=FALSE;
		NO1.GE_SET.UpdateFlag.bFileReload:=0;
		NO2.GE_SET.UpdateFlag.bFileReload:=0;
		NO3.GE_SET.UpdateFlag.bFileReload:=0;
		NO4.GE_SET.UpdateFlag.bFileReload:=0;
	(*ELSE
		ModbusUpdateSetting();*)
	END_IF;
ELSE
	UpdateSetting:=FALSE;
END_IF;


	modbusmap[1010].0	:=    No1.SCR_Remote_mode_SIL.VAL:=No1.SCR_Remote_Mode.PV;
	modbusmap[1010].1	:=    No2.SCR_Remote_mode_SIL.VAL:=No2.SCR_Remote_Mode.PV;
	modbusmap[1010].2	:=    No3.SCR_Remote_mode_SIL.VAL:=No3.SCR_Remote_Mode.PV;
	modbusmap[1010].3	:=    No4.SCR_Remote_mode_SIL.VAL:=No4.SCR_Remote_Mode.PV;


	modbusmap[2120]:=  REAL_TO_INT(No1.Engine_Load.PV*10.0);
	modbusmap[2121]:=  REAL_TO_INT(No1.Dosing_Urea_Flowmeter.PV*10.0);
	modbusmap[2122]:=  REAL_TO_INT(No1.Dosing_Air_Flowmeter.PV*10.0);
	modbusmap[2123]:=  REAL_TO_INT(No1.Nox_Concentration.PV*10.0);
	modbusmap[2124]:=  REAL_TO_INT(No1.Dosing_Urea_Inlet_PT.PV*10.0);
	modbusmap[2125]:=  REAL_TO_INT(No1.Dosing_Urea_Outlet_PT.PV*10.0);
	modbusmap[2126]:=  REAL_TO_INT(No1.Dosing_Air_Inlet_PT.PV*10.0);
	modbusmap[2127]:=  REAL_TO_INT(No1.Dosing_Air_Outlet_PT.PV*10.0);
	modbusmap[2128]:=  REAL_TO_INT(No1.Chamber_Inlet_Temp.PV*10.0);
	modbusmap[2129]:=  REAL_TO_INT(No1.Chamber_Outlet_Temp.PV*10.0);
	modbusmap[2130]:=  REAL_TO_INT(No1.Blower_Air_Inlet_PT.PV*10.0);
	modbusmap[2131]:=  REAL_TO_INT(No1.Chamber_PDT.PV*10.0);
	modbusmap[2132]:=  REAL_TO_INT(No1.RBV_PDT.PV*10.0);
	modbusmap[2135]:=  REAL_TO_INT(No1.Reducing_Agent_Setpoint.PV*10.0);

	modbusmap[2136]:=  REAL_TO_INT(No2.Engine_Load.PV*10.0);
    modbusmap[2137]:=  REAL_TO_INT(No2.Dosing_Urea_Flowmeter.PV*10.0);
    modbusmap[2138]:=  REAL_TO_INT(No2.Dosing_Air_Flowmeter.PV*10.0);
	modbusmap[2139]:=  REAL_TO_INT(No2.Nox_Concentration.PV*10.0);
	modbusmap[2140]:=  REAL_TO_INT(No2.Dosing_Urea_Inlet_PT.PV*10.0);
    modbusmap[2141]:=  REAL_TO_INT(No2.Dosing_Urea_Outlet_PT.PV*10.0);
    modbusmap[2142]:=  REAL_TO_INT(No2.Dosing_Air_Inlet_PT.PV*10.0);
    modbusmap[2143]:=  REAL_TO_INT(No2.Dosing_Air_Outlet_PT.PV*10.0);
    modbusmap[2144]:=  REAL_TO_INT(No2.Chamber_Inlet_Temp.PV*10.0);
	modbusmap[2145]:=  REAL_TO_INT(No2.Chamber_Outlet_Temp.PV*10.0);
	modbusmap[2146]:=  REAL_TO_INT(No2.Blower_Air_Inlet_PT.PV*10.0);
    modbusmap[2147]:=  REAL_TO_INT(No2.Chamber_PDT.PV*10.0);
	modbusmap[2148]:=  REAL_TO_INT(No2.RBV_PDT.PV*10.0);
	modbusmap[2151]:=  REAL_TO_INT(No2.Reducing_Agent_Setpoint.PV*10.0);

	modbusmap[2152]:=  REAL_TO_INT(No3.Engine_Load.PV*10.0);
    modbusmap[2153]:=  REAL_TO_INT(No3.Dosing_Urea_Flowmeter.PV*10.0);
    modbusmap[2154]:=  REAL_TO_INT(No3.Dosing_Air_Flowmeter.PV*10.0);
	modbusmap[2155]:=  REAL_TO_INT(No3.Nox_Concentration.PV*10.0);
	modbusmap[2156]:=  REAL_TO_INT(No3.Dosing_Urea_Inlet_PT.PV*10.0);
    modbusmap[2157]:=  REAL_TO_INT(No3.Dosing_Urea_Outlet_PT.PV*10.0);
    modbusmap[2158]:=  REAL_TO_INT(No3.Dosing_Air_Inlet_PT.PV*10.0);
    modbusmap[2159]:=  REAL_TO_INT(No3.Dosing_Air_Outlet_PT.PV*10.0);
    modbusmap[2160]:=  REAL_TO_INT(No3.Chamber_Inlet_Temp.PV*10.0);
	modbusmap[2161]:=  REAL_TO_INT(No3.Chamber_Outlet_Temp.PV*10.0);
	modbusmap[2162]:=  REAL_TO_INT(No3.Blower_Air_Inlet_PT.PV*10.0);
    modbusmap[2163]:=  REAL_TO_INT(No3.Chamber_PDT.PV*10.0);
	modbusmap[2164]:=  REAL_TO_INT(No3.RBV_PDT.PV*10.0);
	modbusmap[2167]:=  REAL_TO_INT(No3.Reducing_Agent_Setpoint.PV*10.0);

	modbusmap[2168]:=  REAL_TO_INT(No4.Engine_Load.PV*10.0);
    modbusmap[2169]:=  REAL_TO_INT(No4.Dosing_Urea_Flowmeter.PV*10.0);
    modbusmap[2170]:=  REAL_TO_INT(No4.Dosing_Air_Flowmeter.PV*10.0);
	modbusmap[2171]:=  REAL_TO_INT(No4.Nox_Concentration.PV*10.0);
	modbusmap[2172]:=  REAL_TO_INT(No4.Dosing_Urea_Inlet_PT.PV*10.0);
    modbusmap[2173]:=  REAL_TO_INT(No4.Dosing_Urea_Outlet_PT.PV*10.0);
    modbusmap[2174]:=  REAL_TO_INT(No4.Dosing_Air_Inlet_PT.PV*10.0);
    modbusmap[2175]:=  REAL_TO_INT(No4.Dosing_Air_Outlet_PT.PV*10.0);
    modbusmap[2176]:=  REAL_TO_INT(No4.Chamber_Inlet_Temp.PV*10.0);
	modbusmap[2177]:=  REAL_TO_INT(No4.Chamber_Outlet_Temp.PV*10.0);
	modbusmap[2178]:=  REAL_TO_INT(No4.Blower_Air_Inlet_PT.PV*10.0);
    modbusmap[2179]:=  REAL_TO_INT(No4.Chamber_PDT.PV*10.0);
	modbusmap[2180]:=  REAL_TO_INT(No4.RBV_PDT.PV*10.0);
	modbusmap[2183]:=  REAL_TO_INT(No4.Reducing_Agent_Setpoint.PV*10.0);

	modbusmap[2250]	:=REAL_TO_INT(No1.Dosing_Control_VV.PV*10.0);
	modbusmap[2251]	:=REAL_TO_INT(No1.Nox_Con_Out.PV*10.0);
	modbusmap[2252]	:=REAL_TO_INT(No1.Dosing_Urea_Flowmeter_to_AMS.PV*10.0);
	modbusmap[2253]	:=REAL_TO_INT(No2.Dosing_Control_VV.PV*10.0);
	modbusmap[2254]	:=REAL_TO_INT(No2.Nox_Con_Out.PV*10.0);
	modbusmap[2255]	:=REAL_TO_INT(No2.Dosing_Urea_Flowmeter_to_AMS.PV*10.0);
	modbusmap[2256]	:=REAL_TO_INT(No3.Dosing_Control_VV.PV*10.0);
	modbusmap[2257]	:=REAL_TO_INT(No3.Nox_Con_Out.PV*10.0);
	modbusmap[2258]	:=REAL_TO_INT(No3.Dosing_Urea_Flowmeter_to_AMS.PV*10.0);
	modbusmap[2259]	:=REAL_TO_INT(No4.Dosing_Control_VV.PV*10.0);
	modbusmap[2260]	:=REAL_TO_INT(No4.Nox_Con_Out.PV*10.0);
	modbusmap[2261]	:=REAL_TO_INT(No4.Dosing_Urea_Flowmeter_to_AMS.PV*10.0);

	modbusmap[2300] :=  al_LP_SystemAlarm.Data; (*system alarm display*)
(*no1 ge DI channel*)
	modbusmap[2400]:=  DI_0_GE.Data;
(*	modbusmap[2400].3:=  DI_0_GE.Bits.SCR_Remote_Mode;*)
	modbusmap[2400].3:=  DO_0_GE.Bits.SCR_Ready;
	modbusmap[2400].4:=  NOT(DI_0_GE.Bits.NOx_Common_Alarm);
	modbusmap[2400].12:=  NOT(DI_0_GE.Bits.GE_Emcy_Stop_Cmd_Bridge);
	modbusmap[2400].13:=  NOT(DI_0_GE.Bits.GE_Emcy_Stop_Cmd_ECR);
	modbusmap[2400].14:=  NOT(DI_0_GE.Bits.GE_Emcy_Stop_Cmd_Panel);

	modbusmap[2401]:=  DI_1_GE.Data;
(*	modbusmap[2401].3:=  DI_1_GE.Bits.SCR_Remote_Mode;*)
	modbusmap[2401].3:=  DO_1_GE.Bits.SCR_Ready;
	modbusmap[2401].4:=  NOT(DI_1_GE.Bits.NOx_Common_Alarm);

	modbusmap[2402]:=  DI_2_GE.Data;
(*	modbusmap[2402].3:=  DI_2_GE.Bits.SCR_Remote_Mode;*)
	modbusmap[2402].3:=  DO_2_GE.Bits.SCR_Ready;
	modbusmap[2402].4:=  NOT(DI_2_GE.Bits.NOx_Common_Alarm);

	modbusmap[2403]:=  DI_3_GE.Data;
(*	modbusmap[2403].3:=  DI_3_GE.Bits.SCR_Remote_Mode;*)
	modbusmap[2403].3:=  DO_3_GE.Bits.SCR_Ready;
	modbusmap[2403].4:=  NOT(DI_3_GE.Bits.NOx_Common_Alarm);
(*no1 ge DO channel*)
	modbusmap[2410]:=  DO_0_GE.Data;
(*	modbusmap[2410].0:=  DO_0_GE.Bits.SCR_Ready;*)
	modbusmap[2410].1:=  DO_0_GE.Bits.Tier3_Active;
	modbusmap[2410].2:=  DO_0_GE.Bits.Dosing_Urea_Sol_vv;
	modbusmap[2410].3:=  DO_0_GE.Bits.Dosing_Air_Sol_vv;
	modbusmap[2410].4:=  DO_0_GE.Bits.Dosing_Purging_Sol_vv;
	modbusmap[2410].5:=  DO_0_GE.Bits.Soot_Blowing_vv_1;
	modbusmap[2410].6:=  DO_0_GE.Bits.Soot_Blowing_vv_2;
	modbusmap[2410].7:=  DO_0_GE.Bits.Soot_Blowing_vv_3;
	modbusmap[2410].8:=  DO_0_GE.Bits.Soot_Blowing_vv_4;

	modbusmap[2411]:=  DO_1_GE.Data;
(*	modbusmap[2411].0:=  DO_1_GE.Bits.SCR_Ready;*)
	modbusmap[2411].1:=  DO_1_GE.Bits.Tier3_Active;
	modbusmap[2411].2:=  DO_1_GE.Bits.Dosing_Urea_Sol_vv;
	modbusmap[2411].3:=  DO_1_GE.Bits.Dosing_Air_Sol_vv;
	modbusmap[2411].4:=  DO_1_GE.Bits.Dosing_Purging_Sol_vv;
	modbusmap[2411].5:=  DO_1_GE.Bits.Soot_Blowing_vv_1;
	modbusmap[2411].6:=  DO_1_GE.Bits.Soot_Blowing_vv_2;
	modbusmap[2411].7:=  DO_1_GE.Bits.Soot_Blowing_vv_3;
	modbusmap[2411].8:=  DO_1_GE.Bits.Soot_Blowing_vv_4;

	modbusmap[2411].13:=  NOT(CMN.GE_SCR_Common_Alarm.PV);

	modbusmap[2412]:=  DO_2_GE.Data;
(*	modbusmap[2412].0:=  DO_2_GE.Bits.SCR_Ready;*)
	modbusmap[2412].1:=  DO_2_GE.Bits.Tier3_Active;
	modbusmap[2412].2:=  DO_2_GE.Bits.Dosing_Urea_Sol_vv;
	modbusmap[2412].3:=  DO_2_GE.Bits.Dosing_Air_Sol_vv;
	modbusmap[2412].4:=  DO_2_GE.Bits.Dosing_Purging_Sol_vv;
	modbusmap[2412].5:=  DO_2_GE.Bits.Soot_Blowing_vv_1;
	modbusmap[2412].6:=  DO_2_GE.Bits.Soot_Blowing_vv_2;
	modbusmap[2412].7:=  DO_2_GE.Bits.Soot_Blowing_vv_3;
	modbusmap[2412].8:=  DO_2_GE.Bits.Soot_Blowing_vv_4;

	modbusmap[2413]:=  DO_3_GE.Data;
(*	modbusmap[2413].0:=  DO_3_GE.Bits.SCR_Ready;*)
	modbusmap[2413].1:=  DO_3_GE.Bits.Tier3_Active;
	modbusmap[2413].2:=  DO_3_GE.Bits.Dosing_Urea_Sol_vv;
	modbusmap[2413].3:=  DO_3_GE.Bits.Dosing_Air_Sol_vv;
	modbusmap[2413].4:=  DO_3_GE.Bits.Dosing_Purging_Sol_vv;
	modbusmap[2413].5:=  DO_3_GE.Bits.Soot_Blowing_vv_1;
	modbusmap[2413].6:=  DO_3_GE.Bits.Soot_Blowing_vv_2;
	modbusmap[2413].7:=  DO_3_GE.Bits.Soot_Blowing_vv_3;
	modbusmap[2413].8:=  DO_3_GE.Bits.Soot_Blowing_vv_4;

	modbusmap[2602]:= NO1.ALARM_SF.Data ;
	modbusmap[2603]:= NO2.ALARM_SF.Data;
	modbusmap[2604]:= NO3.ALARM_SF.Data;
	modbusmap[2605]:= NO4.ALARM_SF.Data;

	modbusmap[2610]:= NO1.ALARM_LL.Data ;
	modbusmap[2611]:= NO2.ALARM_LL.Data;
	modbusmap[2612]:= NO3.ALARM_LL.Data;
	modbusmap[2613]:= NO4.ALARM_LL.Data;

	modbusmap[2620]:= NO1.ALARM_LO.Data;
	modbusmap[2621]:= NO2.ALARM_LO.Data;
	modbusmap[2622]:= NO3.ALARM_LO.Data;
	modbusmap[2623]:= NO4.ALARM_LO.Data;

	modbusmap[2630]:= NO1.ALARM_HI.Data;
	modbusmap[2631]:= NO2.ALARM_HI.Data;
	modbusmap[2632]:= NO3.ALARM_HI.Data;
	modbusmap[2633]:= NO4.ALARM_HI.Data;
	
	modbusmap[2640]:= NO1.ALARM_HH.Data;
	modbusmap[2641]:= NO2.ALARM_HH.Data;
	modbusmap[2642]:= NO3.ALARM_HH.Data;
	modbusmap[2643]:= NO4.ALARM_HH.Data;

END_PROGRAM