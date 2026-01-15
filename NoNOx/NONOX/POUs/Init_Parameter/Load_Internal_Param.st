PROGRAM Load_Internal_Param
(* $Id: Init_Param.pou 2018-02-12 $
$ Only run one time at initial process   $
Description: Initialize program parameters *)
VAR
	counter: UINT;
	Real2TimeConv:HOURMIN2TIME;
	Time_TO_SDT:Time_TO_SDT_S;
	parameters : TCS_ARGINFO;  (* get software version inform.  *)
	PipeInsideDia: REAL;
	OrificHoleDia: REAL;
	valve_deviation_time:UINT:=60;
END_VAR
(*HMI show Software version*)
	parameters := Tcs_ARG_GetConfig(0);

	LP_Version := parameters.VersCode;
	Version_Type := parameters.VersType;


	manMode1.Bits.MGOPump_ManMode := LP_BURNER.bMgoPumpAutomode:=1;
	manMode1.Bits.StandbyHeat_Remote :=(LP.PROCESS_SCR.bStandbyHeatAutomode):=1;
	manMode1.Bits.Regeneration_Remote :=(LP.PROCESS_SCR.bRegenAutomode) :=1;
	manMode1.Bits.Suppply_Automode:=1;
	manMode1.Bits.Suppply_Automode:=1;

	uiDosingLaw :=LP_SET.uiDosingLaw;
	uiDosingLawOld:= uiDosingLaw;
	uiMassFlowLaw :=LP_SET.uiMassFlowLaw;
	uiMassFlowLawOld:= uiMassFlowLaw;
	Set_Law_Flag();


 	Real2TimeConv(uiHour:=  stSootBlowParam.SupplypumpNormalChangeoverHour,uiMIN:=  stSootBlowParam.SupplypumpNormalChangeoverMin,outTime=> timPumpMaxRunTime);
	Time_TO_SDT(TI:= timPumpMaxRunTime, OUT=>sdtMaxPumpRun);

   stSootBlowParam.SootBlowingTimeDelay2 :=REAL_TO_WORD(( stSootBlowParam.NormalSootBlowFrequency*60.0- stSootBlowParam.rSootBlowingVVOnTime* stSootBlowParam.SootBlowingSolVVCount)/ stSootBlowParam.SootBlowingSolVVCount); (* sec, (7200 - VVVount*3)/VVVount  SCALE 10  *)
     stSootBlowParam.SootBlowingTimeDelay3 :=REAL_TO_WORD(( stSootBlowParam.AbnormalSootBlowFrequency*60.0- stSootBlowParam.rSootBlowingVVOnTime* stSootBlowParam.SootBlowingSolVVCount)/ stSootBlowParam.SootBlowingSolVVCount); (* sec, (7200 - VVVount*3)/VVVount  SCALE 10  *)

(*
     stSootBlowParam.PurgingFreqDosingUreainletSolVVClosed := 3600  ; (* sec 1*60*60 = 1 hours, 60 sec, scale =1 *)
	 stSootBlowParam.SupplypumpNormalChangeoverFrequency :=0.4 ;
	 stSootBlowParam.DosingBlowTime :=5  ;
	 stSootBlowParam.ValveExerciseTime :=24  ;
	 stSootBlowParam.SupplypumpNormalChangeoverHour:=10;
	 stSootBlowParam.SupplypumpNormalChangeoverMin:=0;
*)

  IF ( sdtMaxPumpRun.HOUR=0) AND ( sdtMaxPumpRun.MINUTE=0) THEN
	   sdtMaxPumpRun.HOUR:= 10;
  END_IF

(*  LP.SCR_Common_Alarm.AV:= LP.SCR_Common_Alarm_AMS.AV :=1;*)

(* ////////////////////////////////////// *)
(* // REMARK!!!!! *)
(* // sensor interlock for  *)
(* ////////////////////////////////////// *)
 	stOpTime.Blower :=300;
	 stOpTime.Burner :=600;

	EGB_SV.fOpTime := stOpTime.EGB_SV:=valve_deviation_time;
	BTV.fOpTime := stOpTime.BTV:=valve_deviation_time;
	RBV.fOpTime := stOpTime.RBV:=valve_deviation_time;
	RSV.fOpTime := stOpTime.RSV:=valve_deviation_time;
	ASV.fOpTime := stOpTime.ASV :=valve_deviation_time;

	 BSV.fOpTime :=stOpTime.BSV :=valve_deviation_time;
	 RTV.fOpTime :=stOpTime.RTV :=valve_deviation_time;
     EGB_BV.fOpTime := stOpTime.EGB_BV :=valve_deviation_time;

	 stOpTime.SupplyPump :=15;
	 stOpTime.BSV_PID := 120;
	 stOpTime.EGB_BV_PID := 120;

	iStatusActive.Bits.ExtVVReady :=1;
	LP.ASV_Open_Cmd.REV :=0;
	LP.BTV_Open_Cmd.REV:=1;
	LP.RSV_Open_Cmd.REV:=1;
	LP.RBV_Open_Cmd.REV:=1;
	LP.EGB_SV_Open_Cmd.REV:=1;

	EGB_SV.fReverse:=1;
	BTV.fReverse:=1;
	RBV.fReverse:=1;
	RSV.fReverse:=1;
	ASV.fReverse:=0;

(*GE inital parameter*)
No1.timSCRRunningTotal := gvlpvMem[1].timSCRRunningTotal ;
No1.iUreaConsumptionTotal :=gvlpvMem[1].iUreaConsumptionTotal;

No2.timSCRRunningTotal := gvlpvMem[2].timSCRRunningTotal ;
No2.iUreaConsumptionTotal :=gvlpvMem[2].iUreaConsumptionTotal;

No3.timSCRRunningTotal := gvlpvMem[3].timSCRRunningTotal ;
No3.iUreaConsumptionTotal :=gvlpvMem[3].iUreaConsumptionTotal;

No4.timSCRRunningTotal := gvlpvMem[4].timSCRRunningTotal ;
No4.iUreaConsumptionTotal :=gvlpvMem[4].iUreaConsumptionTotal;

No1.RBV.fOpTime := valve_deviation_time;  (* 40 sec operation time delay *)
No1.RSV.fOpTime := valve_deviation_time;

No2.RBV.fOpTime := valve_deviation_time;  (* 40 sec operation time delay *)
No2.RSV.fOpTime := valve_deviation_time;

No3.RBV.fOpTime := valve_deviation_time;  (* 40 sec operation time delay *)
No3.RSV.fOpTime := valve_deviation_time;

No4.RBV.fOpTime := valve_deviation_time;  (* 40 sec operation time delay *)
No4.RSV.fOpTime := valve_deviation_time;
(* default setting tier II mode*)

No1.RBV_Open_Cmd.REV :=1;
No1.RSV_Open_Cmd.REV :=1;
No2.RBV_Open_Cmd.REV :=1;
No2.RSV_Open_Cmd.REV :=1;
No3.RBV_Open_Cmd.REV :=1;
No3.RSV_Open_Cmd.REV :=1;
No4.RBV_Open_Cmd.REV :=1;
No4.RSV_Open_Cmd.REV :=1;


No1.Dosing_PID_Gain.Ki:= Dosing_PID_Gain.Ki;
No1.Dosing_PID_Gain.Kp:= Dosing_PID_Gain.Kp;
No1.Dosing_PID_Gain.Kd:= Dosing_PID_Gain.Kd;
No1.Dosing_PID_Gain.Settling_Error:= Dosing_PID_Gain.Settling_Error;
No1.Dosing_PID_Gain.MaxOutput := Dosing_PID_Gain.MaxOutput;
No1.Dosing_PID_Gain.MinOutput := Dosing_PID_Gain.MinOutput;
No1.Dosing_PID_Gain.MaxUpdate :=  Dosing_PID_Gain.MaxUpdate;
No1.Dosing_PID_Gain.MinUpdate :=  Dosing_PID_Gain.MinUpdate;
No1.Dosing_PID_Gain.Error_Window_Max :=  Dosing_PID_Gain.Error_Window_Max;
No1.Dosing_PID_Gain.Error_Window_Min :=  Dosing_PID_Gain.Error_Window_Min;


No2.Dosing_PID_Gain.Ki:= Dosing_PID_Gain.Ki;
No2.Dosing_PID_Gain.Kp:= Dosing_PID_Gain.Kp;
No2.Dosing_PID_Gain.Kd:= Dosing_PID_Gain.Kd;
No2.Dosing_PID_Gain.Settling_Error:= Dosing_PID_Gain.Settling_Error;
No2.Dosing_PID_Gain.MaxOutput := Dosing_PID_Gain.MaxOutput;
No2.Dosing_PID_Gain.MinOutput := Dosing_PID_Gain.MinOutput;
No2.Dosing_PID_Gain.MaxUpdate :=  Dosing_PID_Gain.MaxUpdate;
No2.Dosing_PID_Gain.MinUpdate :=  Dosing_PID_Gain.MinUpdate;
No2.Dosing_PID_Gain.Error_Window_Max :=  Dosing_PID_Gain.Error_Window_Max;
No2.Dosing_PID_Gain.Error_Window_Min :=  Dosing_PID_Gain.Error_Window_Min;

No3.Dosing_PID_Gain.Ki:= Dosing_PID_Gain.Ki;
No3.Dosing_PID_Gain.Kp:= Dosing_PID_Gain.Kp;
No3.Dosing_PID_Gain.Kd:= Dosing_PID_Gain.Kd;
No3.Dosing_PID_Gain.Settling_Error:= Dosing_PID_Gain.Settling_Error;
No3.Dosing_PID_Gain.MaxOutput := Dosing_PID_Gain.MaxOutput;
No3.Dosing_PID_Gain.MinOutput := Dosing_PID_Gain.MinOutput;
No3.Dosing_PID_Gain.MaxUpdate :=  Dosing_PID_Gain.MaxUpdate;
No3.Dosing_PID_Gain.MinUpdate :=  Dosing_PID_Gain.MinUpdate;
No3.Dosing_PID_Gain.Error_Window_Max :=  Dosing_PID_Gain.Error_Window_Max;
No3.Dosing_PID_Gain.Error_Window_Min :=  Dosing_PID_Gain.Error_Window_Min;

No4.Dosing_PID_Gain.Ki:= Dosing_PID_Gain.Ki;
No4.Dosing_PID_Gain.Kp:= Dosing_PID_Gain.Kp;
No4.Dosing_PID_Gain.Kd:= Dosing_PID_Gain.Kd;
No4.Dosing_PID_Gain.Settling_Error:= Dosing_PID_Gain.Settling_Error;
No4.Dosing_PID_Gain.MaxOutput := Dosing_PID_Gain.MaxOutput;
No4.Dosing_PID_Gain.MinOutput := Dosing_PID_Gain.MinOutput;
No4.Dosing_PID_Gain.MaxUpdate :=  Dosing_PID_Gain.MaxUpdate;
No4.Dosing_PID_Gain.MinUpdate :=  Dosing_PID_Gain.MinUpdate;
No4.Dosing_PID_Gain.Error_Window_Max :=  Dosing_PID_Gain.Error_Window_Max;
No4.Dosing_PID_Gain.Error_Window_Min :=  Dosing_PID_Gain.Error_Window_Min;

(* Alarm clear *)
FOR counter:=1 TO 15 DO
	alSensorAlarm3[counter].Data:=0;
END_FOR

(* Setting Initial *)
manMode2.Bits.MGOPumpNo:=0;

LP_BURNER.Burner_FO_Rate.ENA_SF :=0;  (*  for test, FO is not connected*)
LP.Temperature_For_Exhaust_gas.ENA_SP:=1;
CMN.Supply_Urea_Outlet_PT.ENA_SP:=1;
(*LP.Dosing_Urea_Flowmeter.ENA_SP:= 1;*)

LP.Dosing_Urea_Outlet_PT.ENA_SP:= 1;
LP.Blower_Air_Inlet_PT.ENA_SP:= 1;

(* Suppress condition  *)
LP.Chamber_Inlet_Temp.ENA_SP:=1;
LP.Temperature_For_Exhaust_gas.ENA_SP:= 1;
LP.RTV_PDT.ENA_SP:= 1;

(* Temp. unit define *)
LP_UDC.Temp_For_Udc_Inlet_TP.Unit             :=    '°C'                             ;  	(* Temp. Condition for Dosing, UDC Inlet Temp is greater than 450,  *)
LP_UDC.Temp_For_Udc_Outlet_TP.Unit             :=    '°C'                             ;   (* Temp. Condition for Dosing, UDC Outlet Temp is greater than 410,  *)
LP.Chamber_Inlet_Temp_TP.Unit             :=    '°C'                             ;     (* Temp. Condition for Dosing, Chamber Inlet Temp is greater than 230,  *)
LP_UDC.Temp_For_Udc_Inlet_SP.Unit             :=    '°C'                             ;
LP_SET.UpdateFlag.bFileReload :=0;

(* ENA_RA  Enable Range Saturation if ENA_RA=0 then Low, High saturation is enabled   *)
LP.BSV_Feedback.ENA_RA                   :=   0                                                  ;
LP.RTV_Feedback.ENA_RA                   :=    0                                                 ;
LP.EGB_Feedback.ENA_RA                   :=    0                                                   ;
LP.RTV_PDT.ENA_RA                        :=   0                                                    ;
LP.RBV_PDT.ENA_RA                        :=    0  ;
CMN.Supply_Urea_Inlet_PT.ENA_RA          :=   1                                                   ;
CMN.Supply_Urea_Outlet_PT.ENA_RA         :=   0                                                    ;
LP.Blower_Air_Inlet_PT.ENA_RA         	 :=    0                                                    ;
LP.Chamber_PDT.ENA_RA                    :=    0                                                   ;
LP.Chamber_Inlet_Temp.ENA_RA             :=    0                                                   ;
LP.Chamber_Outlet_Temp.ENA_RA            :=    0                                                   ;
LP.Dosing_Urea_Inlet_PT.ENA_RA           :=    0                                                   ;
LP.Dosing_Urea_Outlet_PT.ENA_RA          :=    0                                                    ;
LP.Dosing_Air_Inlet_PT.ENA_RA            :=    0                                                    ;
LP.Dosing_Air_Outlet_PT.ENA_RA           :=    0                                                   ;
LP.Dosing_Urea_Flowmeter.ENA_RA          :=    0                                                   ;  (* why???    ***)
LP_UDC.Temp_For_Udc_Inlet_1.ENA_RA       :=    0                                                    ;
LP_UDC.Temp_For_Udc_Inlet_2.ENA_RA       :=    0                                                    ;
LP_UDC.Temp_For_Udc_Inlet_3.ENA_RA       :=    0                                                    ;
LP_UDC.Temp_For_Udc_Outlet.ENA_RA        :=    0                                                   ;
(* LP_UDC.UDC_PDT.ENA_RA                    :=    %ID9.5                                                    ; *)
LP.Flowmeter_For_Exhaust_gas.ENA_RA      :=    0                                                    ;
LP.Temperature_For_Exhaust_gas.ENA_RA    :=    0                                                    ;
LP_BURNER.Burner_FO_Rate.ENA_RA       	  :=    0                                                   ;
LP_BURNER.Burner_Feedback.ENA_RA         :=    0                                                   ;
LP_BURNER.Blower_Feedback.ENA_RA         :=    0                                                    ;
(* LP.Engine_Load.ENA_RA                    :=    %ID9.11                                                   ; *)
LP.Engine_Load.ENA_RA                    :=    0                                                  ;
LP.Reducing_Agent_Setpoint.ENA_RA        :=   0                                                  ;
LP.Nox_Concentration.ENA_RA              :=    0                                                ;
CMN.Supply_Urea_Temp.ENA_RA                  :=    0;

(* Setting parameter initial *)
LP.PROCESS_SCR.bSootBlowingAutomode:=0;  (* 0= auto, 1= Manual  *)
No1.PROCESS_SCR.bSootBlowingAutomode :=0;
No2.PROCESS_SCR.bSootBlowingAutomode :=0;
No3.PROCESS_SCR.bSootBlowingAutomode :=0;
No4.PROCESS_SCR.bSootBlowingAutomode :=0;

(*No1_supply.Supply_Automode :=1; (* 1= auto, 0= Manual  *)
No2_supply.Supply_Automode :=1;*)

(*	ModbusUpdateSetting();*)
(*  // common alarm is low enable, so first set to high *)
	modbusmap[116]:=  stControlParam.Data;
	(* //control parameter display  *)
	modbusmap[539] :=REAL_TO_WORD( rSulfurInFuelSetValue*1000.0);
	modbusmap[407]:=0;
	modbusmap[408]:=0;

	modbusmap[430]:= manMode1.Data ;
END_PROGRAM