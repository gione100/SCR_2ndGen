PROGRAM LoadIOSettings_LP_3097
(* $Id: FirstLoadIOSettings.pou 2018-02-12 $
$ Only run one time at program start process   $
Description: Initialize IO parameters information; range and description *)
VAR

END_VAR
(*DI////////////////////////////////////////////////////*)
(*slot3 Di////////////////////////////////////////////////////////////////////////////*)

LP.ASV_Open.SlNo	:=    	3	;
LP.ASV_Open.ChNo	:=    	1	;	(* 	ASV Feedback (Open)	    		 *)
LP.ASV_Open.MoNo	:=    	1	;
LP.ASV_Open.Name	:=    	 'M/E ASV Feedback (Open)'	;
LP.ASV_Open.Tag	:=    	 'XC313006-2'	;
LP.ASV_Open.Typ	:=    	 'DI '	;
LP.ASV_Open.Unit	:=    	 ' '	;

LP.ASV_Close.SlNo	:=    	3	;
LP.ASV_Close.ChNo	:=    	2	;	(* 	ASV Feedback (Close)	    		 *)
LP.ASV_Close.MoNo	:=    	1	;
LP.ASV_Close.Name	:=    	 'M/E ASV Feedback (Close)'	;
LP.ASV_Close.Tag	:=    	 'XC313006-03 '	;
LP.ASV_Close.Typ	:=    	 'DI '	;
LP.ASV_Close.Unit	:=    	 ' '	;

LP.BTV_Open.SlNo	:=    	3	;
LP.BTV_Open.ChNo	:=    	3	;	(* 	BTV Feedback (Open)	    		 *)
LP.BTV_Open.MoNo	:=    	1	;
LP.BTV_Open.Name	:=    	 'M/E BTV Feedback (Open)'	;
LP.BTV_Open.Tag	:=    	 'XC313005-02 '	;
LP.BTV_Open.Typ	:=    	 'DI '	;
LP.BTV_Open.Unit	:=    	 ' '	;

LP.BTV_Close.SlNo	:=    	3	;
LP.BTV_Close.ChNo	:=    	4	;	(* 	BTV Feedback (Close)	    		 *)
LP.BTV_Close.MoNo	:=    	1	;
LP.BTV_Close.Name	:=    	 'M/E BTV Feedback (Close)'	;
LP.BTV_Close.Tag	:=    	 'XC313005-03 '	;
LP.BTV_Close.Typ	:=    	 'DI '	;
LP.BTV_Close.Unit	:=    	 ' '	;

LP.RSV_Open.SlNo	:=    	3	;
LP.RSV_Open.ChNo	:=    	5	;	(* 	RSV Feedback (Open)	    		 *)
LP.RSV_Open.MoNo	:=    	1	;
LP.RSV_Open.Name	:=    	 'M/E RSV Feedback (Open)'	;
LP.RSV_Open.Tag	:=    	 'XC313001-02 '	;
LP.RSV_Open.Typ	:=    	 'DI '	;
LP.RSV_Open.Unit	:=    	 ' '	;

LP.RSV_Close.SlNo	:=    	3	;
LP.RSV_Close.ChNo	:=    	6	;	(* 	RSV Feedback (Close)	    		 *)
LP.RSV_Close.MoNo	:=    	1	;
LP.RSV_Close.Name	:=    	 'M/E RSV Feedback (Close)'	;
LP.RSV_Close.Tag	:=    	 'XC313001-03 '	;
LP.RSV_Close.Typ	:=    	 'DI '	;
LP.RSV_Close.Unit	:=    	 ' '	;

LP.RBV_Open.SlNo	:=    	3	;
LP.RBV_Open.ChNo	:=    	7	;	(* 	RBV Feedback (Open)	    		 *)
LP.RBV_Open.MoNo	:=    	1	;
LP.RBV_Open.Name	:=    	 'M/E RBV Feedback (Open)'	;
LP.RBV_Open.Tag	:=    	 'XC313002-02 '	;
LP.RBV_Open.Typ	:=    	 'DI '	;
LP.RBV_Open.Unit	:=    	 ' '	;

LP.RBV_Close.SlNo	:=    	3	;
LP.RBV_Close.ChNo	:=    	8	;	(* 	RBV Feedback (Close)	    		 *)
LP.RBV_Close.MoNo	:=    	1	;
LP.RBV_Close.Name	:=    	 'M/E RBV Feedback (Close)'	;
LP.RBV_Close.Tag	:=    	 'XC313002-03 '	;
LP.RBV_Close.Typ	:=    	 'DI '	;
LP.RBV_Close.Unit	:=    	 ' '	;

LP.EGB_SV_Open.SlNo	:=    	3	;
LP.EGB_SV_Open.ChNo	:=    	9	;	(* 	EGB-SV Feedback (Open)	    		 *)
LP.EGB_SV_Open.MoNo	:=    	1	;
LP.EGB_SV_Open.Name	:=    	 'M/E EGB-SV Feedback (Open)'	;
LP.EGB_SV_Open.Tag	:=    	 'XC313007-02 '	;
LP.EGB_SV_Open.Typ	:=    	 'DI '	;
LP.EGB_SV_Open.Unit	:=    	 ' '	;

LP.EGB_SV_Close.SlNo	:=    	3	;
LP.EGB_SV_Close.ChNo	:=    	10	;	(* 	EGB-SV Feedback (Close)	    		 *)
LP.EGB_SV_Close.MoNo	:=    	1	;
LP.EGB_SV_Close.Name	:=    	 'M/E EGB-SV Feedback (Close)'	;
LP.EGB_SV_Close.Tag	:=    	 'XC313007-03 '	;
LP.EGB_SV_Close.Typ	:=    	 'DI '	;
LP.EGB_SV_Close.Unit	:=    	 ' '	;

(*slot 3 channel 11 empty*)
LP.Enable_Reducing_Agent.SlNo	:=    	3	;
LP.Enable_Reducing_Agent.ChNo	:=    	12	;	(* 	Enable Reducing Agent Inj.	    		 *)
LP.Enable_Reducing_Agent.MoNo	:=    	1	;
LP.Enable_Reducing_Agent.Name	:=    	 'Enable Reducing Agent'	;
LP.Enable_Reducing_Agent.Tag	:=    	 'ID6624 '	;
LP.Enable_Reducing_Agent.Typ	:=    	 'DI '	;
LP.Enable_Reducing_Agent.Unit	:=    	 ' '	;

LP.Engage_SCR.SlNo	:=    	3	;
LP.Engage_SCR.ChNo	:=    	13	;	(* 	Engage SCR	    		 *)
LP.Engage_SCR.MoNo	:=    	1	;
LP.Engage_SCR.Name	:=    	 'Engage SCR '	;
LP.Engage_SCR.Tag	:=    	 'ID6604 '	;
LP.Engage_SCR.Typ	:=    	 'DI '	;
LP.Engage_SCR.Unit	:=    	 ' '	;

CMN.UreaTankDripTrayLevelHIHI.SlNo:=    	3	;
CMN.UreaTankDripTrayLevelHIHI.ChNo	:=    	14	;	(* 	Main Engine Running	    		 *)
CMN.UreaTankDripTrayLevelHIHI.MoNo	:=    	1	;
CMN.UreaTankDripTrayLevelHIHI.Name	:=    	 'Urea tank drip tary Level High-High (ABS class)'	;
CMN.UreaTankDripTrayLevelHIHI.Tag	:=    	 'LS001104'	;
CMN.UreaTankDripTrayLevelHIHI.Typ	:=    	 'DI '	;
CMN.UreaTankDripTrayLevelHIHI.Unit	:=    	 ' '	;
CMN.UreaTankDripTrayLevelHIHI.DLY	:=    	 2	;

LP.Engine_Running.SlNo	:=    	3	;
LP.Engine_Running.ChNo	:=    	15	;	(* 	Main Engine Running	    		 *)
LP.Engine_Running.MoNo	:=    	1	;
LP.Engine_Running.Name	:=    	 'M/E Run signal '	;
LP.Engine_Running.Tag	:=    	 'ENG10-200 '	;
LP.Engine_Running.Typ	:=    	 'DI '	;
LP.Engine_Running.Unit	:=    	 ' '	;

LP.Low_Sulfur_Supplied.SlNo	:=    	3	;
LP.Low_Sulfur_Supplied.ChNo	:=    	16	;	(* 	Low sulfur supplied	    		 *)
LP.Low_Sulfur_Supplied.MoNo	:=    	1	;
LP.Low_Sulfur_Supplied.Name	:=    	 'M/E Low Sulfur fuel supplied (Sulfur on fuel 0.1%)'	;
LP.Low_Sulfur_Supplied.Tag	:=    	 'ENG10-701 '	;
LP.Low_Sulfur_Supplied.Typ	:=    	 'DI '	;
LP.Low_Sulfur_Supplied.Unit	:=    	 ' '	;

LP.Regeneration_Start.SlNo	:=    	3	;
LP.Regeneration_Start.ChNo	:=    	17	;	(* 	Regeneration Start	    		 *)
LP.Regeneration_Start.MoNo	:=    	1	;
LP.Regeneration_Start.Name	:=    	 'M/E SCR Regeneration Start'	;
LP.Regeneration_Start.Tag	:=    	 'REG10-110'	;
LP.Regeneration_Start.Typ	:=    	 'DI '	;
LP.Regeneration_Start.Unit	:=    	 ' '	;

LP.Standby_Heat_Start.SlNo	:=    	3	;
LP.Standby_Heat_Start.ChNo	:=    	18	;	(* 	Standby heat Start_Stop(Pulse)	    		 *)
LP.Standby_Heat_Start.MoNo	:=    	1	;
LP.Standby_Heat_Start.Name	:=    	 'M/E SCR Standby heat Start'	;
LP.Standby_Heat_Start.Tag	:=    	 'SBH10-110'	;
LP.Standby_Heat_Start.Typ	:=    	 'DI '	;
LP.Standby_Heat_Start.Unit	:=    	 ' '	;

CMN.No1_Urea_Tank_LS_LO.SlNo	:=    	3	;
CMN.No1_Urea_Tank_LS_LO.ChNo	:=    	19	;	(* 	Urea tank LS(LowLow)	    		 *)
CMN.No1_Urea_Tank_LS_LO.MoNo	:=    	1	;
CMN.No1_Urea_Tank_LS_LO.Name	:=    	 'Urea tank Level Low'	;
CMN.No1_Urea_Tank_LS_LO.Tag	:=    	 'LS001102'	;
CMN.No1_Urea_Tank_LS_LO.Typ	:=    	 'DI '	;
CMN.No1_Urea_Tank_LS_LO.Unit	:=    	 ' '	;
(*CMN.No1_Urea_Tank_LS_LO.DLY	:=    	 2;*)

CMN.No1_Urea_Tank_LS_LL.SlNo	:=    	3	;
CMN.No1_Urea_Tank_LS_LL.ChNo	:=    	20	;	(* 	Urea tank LS(Low)	    		 *)
CMN.No1_Urea_Tank_LS_LL.MoNo	:=    	1	;
CMN.No1_Urea_Tank_LS_LL.Name	:=    	 'Urea tank Level Low-Low'	;
CMN.No1_Urea_Tank_LS_LL.Tag	:=    	 'LS001101'	;
CMN.No1_Urea_Tank_LS_LL.Typ	:=    	 'DI '	;
CMN.No1_Urea_Tank_LS_LL.Unit	:=    	 ' '	;
(*CMN.No1_Urea_Tank_LS_LL.DLY	:=    	 2;*)

LP.Emcy_Stop_Bridge.SlNo	:=    	3	;
LP.Emcy_Stop_Bridge.ChNo	:=    	21	;	(* 	ESD from Bridge	    		 *)
LP.Emcy_Stop_Bridge.MoNo	:=    	1	;
LP.Emcy_Stop_Bridge.Name	:=    	 'M/E SCR Emcy Stop cmd.(From Bridge)'	;
LP.Emcy_Stop_Bridge.Tag	:=    	 'SCR10-912 '	;
LP.Emcy_Stop_Bridge.Typ	:=    	 'DI '	;
LP.Emcy_Stop_Bridge.Unit	:=    	 ' '	;
LP.Emcy_Stop_Bridge.DLY	:=    	0	;

LP.Emcy_Stop_ECR.SlNo	:=    	3	;
LP.Emcy_Stop_ECR.ChNo	:=    	22	;	(* 	ESD from ECR	    		 *)
LP.Emcy_Stop_ECR.MoNo	:=    	1	;
LP.Emcy_Stop_ECR.Name	:=    	 'M/E SCR Emcy Stop cmd.(From ECR)'	;
LP.Emcy_Stop_ECR.Tag	:=    	 'SCR10-911'	;
LP.Emcy_Stop_ECR.Typ	:=    	 'DI'	;
LP.Emcy_Stop_ECR.Unit	:=    	 ' '	;
LP.Emcy_Stop_ECR.DLY	:=    	0	;

CMN.UreaTankTempHIHI.SlNo	:=    	3	;
CMN.UreaTankTempHIHI.ChNo	:=    	23	;
CMN.UreaTankTempHIHI.MoNo	:=    	1	;
CMN.UreaTankTempHIHI.Name	:=    	 'Urea tank TEMP High-High (ABS class)'	;
CMN.UreaTankTempHIHI.Tag	:=    	 'TS001103'	;
CMN.UreaTankTempHIHI.Typ	:=    	 'DI '	;
CMN.UreaTankTempHIHI.Unit	:=    	 ' '	;
CMN.UreaTankTempHIHI.DLY	:=    	2	;

CMN.Supply_Urea_Inlet_PDS.SlNo	:=    	3	;
CMN.Supply_Urea_Inlet_PDS.ChNo	:=    	24	;	(* 	Supply urea inlet PDS	    		 *)
CMN.Supply_Urea_Inlet_PDS.MoNo	:=    	1	;
CMN.Supply_Urea_Inlet_PDS.Name	:=    	 'Supply, urea inlet PDS'	;
CMN.Supply_Urea_Inlet_PDS.Tag	:=    	 'PDS002050'	;
CMN.Supply_Urea_Inlet_PDS.Typ	:=    	 'DI '	;
CMN.Supply_Urea_Inlet_PDS.Unit	:=    	 'bar '	;
(*CMN.Supply_Urea_Inlet_PDS.DLY	:=    	2	;*)

No1_Supply.Pump_Remote.SlNo	:=    	3	;
No1_Supply.Pump_Remote.ChNo	:=    	25	;	(* 	No.1 Supply pump Remote	    		 *)
No1_Supply.Pump_Remote.MoNo	:=    	1	;
No1_Supply.Pump_Remote.Name	:=    	 'No.1 Supply pump Remote'	;
No1_Supply.Pump_Remote.Tag	:=    	 'USP00-201 '	;
No1_Supply.Pump_Remote.Typ	:=    	 'DI '	;
No1_Supply.Pump_Remote.Unit	:=    	 ' '	;
No1_Supply.Pump_Remote.DLY	:=    	 2;

No1_Supply.Pump_Abnormal.SlNo	:=    	3	;
No1_Supply.Pump_Abnormal.ChNo	:=    	26	;	(* 	No.1 Supply pump Abnormal	    		 *)
No1_Supply.Pump_Abnormal.MoNo	:=    	1	;
No1_Supply.Pump_Abnormal.Name	:=    	 'No.1 Supply pump Abnormal'	;
No1_Supply.Pump_Abnormal.Tag	:=    	 'USP00-301'	;
No1_Supply.Pump_Abnormal.Typ	:=    	 'DI '	;
No1_Supply.Pump_Abnormal.Unit	:=    	 ' '	;

No1_Supply.Pump_Running.SlNo	:=    	3	;
No1_Supply.Pump_Running.ChNo	:=    	27	;	(* 	No.1 Supply pump Running	    		 *)
No1_Supply.Pump_Running.MoNo	:=    	1	;
No1_Supply.Pump_Running.Name	:=    	 'No.1 Supply pump Running'	;
No1_Supply.Pump_Running.Tag	:=    	 'USP00-221 '	;
No1_Supply.Pump_Running.Typ	:=    	 'DI '	;
No1_Supply.Pump_Running.Unit	:=    	 ' '	;

No2_Supply.Pump_Remote.SlNo	:=    	3	;
No2_Supply.Pump_Remote.ChNo	:=    	28	;	(* 	No.2 Supply pump Remote	    		 *)
No2_Supply.Pump_Remote.MoNo	:=    	1	;
No2_Supply.Pump_Remote.Name	:=    	 'No.2 Supply pump Remote'	;
No2_Supply.Pump_Remote.Tag	:=    	 'USP00-202'	;
No2_Supply.Pump_Remote.Typ	:=    	 'DI '	;
No2_Supply.Pump_Remote.Unit	:=    	 ' '	;
No2_Supply.Pump_Remote.DLY	:=    	2;

No2_Supply.Pump_Abnormal.SlNo	:=    	3	;
No2_Supply.Pump_Abnormal.ChNo	:=    	29	;	(* 	No.2 Supply pump Abnormal	    		 *)
No2_Supply.Pump_Abnormal.MoNo	:=    	1	;
No2_Supply.Pump_Abnormal.Name	:=    	 'No.2 Supply pump Abnormal'	;
No2_Supply.Pump_Abnormal.Tag	:=    	 'USP00-302'	;
No2_Supply.Pump_Abnormal.Typ	:=    	 'DI '	;
No2_Supply.Pump_Abnormal.Unit	:=    	 ' '	;

No2_Supply.Pump_Running.SlNo	:=    	3	;
No2_Supply.Pump_Running.ChNo	:=    	30	;	(* 	No.2 Supply pump Running	    		 *)
No2_Supply.Pump_Running.MoNo	:=    	1	;
No2_Supply.Pump_Running.Name	:=    	 'No.2 Supply pump Running'	;
No2_Supply.Pump_Running.Tag	:=    	 'USP00-222 '	;
No2_Supply.Pump_Running.Typ	:=    	 'DI '	;
No2_Supply.Pump_Running.Unit	:=    	 ' '	;

LP.Regeneration_Stop.SlNo	:=    	3	;
LP.Regeneration_Stop.ChNo	:=    	31	;	(* 	Regeneration Start	    		 *)
LP.Regeneration_Stop.MoNo	:=    	1	;
LP.Regeneration_Stop.Name	:=    	 'M/E SCR Regeneration Stop'	;
LP.Regeneration_Stop.Tag	:=    	 'REG10-010'	;
LP.Regeneration_Stop.Typ	:=    	 'DI '	;
LP.Regeneration_Stop.Unit	:=    	 ' '	;

LP.Standby_Heat_Stop.SlNo	:=    	3	;
LP.Standby_Heat_Stop.ChNo	:=    	32	;
LP.Standby_Heat_Stop.MoNo	:=    	1	;
LP.Standby_Heat_Stop.Name	:=    	 'M/E SCR Standby heat Stop'	;
LP.Standby_Heat_Stop.Tag	:=    	 'SBH10-010'	;
LP.Standby_Heat_Stop.Typ	:=    	 'DI '	;
LP.Standby_Heat_Stop.Unit	:=    	 ' '	;

(*(*Requested by 3025 *)
CMN.Emcy_Stop_Cmd_UreaSupplyUnit.SlNo	:=    	3	;
CMN.Emcy_Stop_Cmd_UreaSupplyUnit.ChNo	:=    	31	;	(* 	Emergency stop Urea supply pump 		 *)
CMN.Emcy_Stop_Cmd_UreaSupplyUnit.MoNo	:=    	1	;
CMN.Emcy_Stop_Cmd_UreaSupplyUnit.Name	:=    	 'Urea Supply Pump Emergency Stop'	;
CMN.Emcy_Stop_Cmd_UreaSupplyUnit.Tag	:=    	 'SCR00-810'	;
CMN.Emcy_Stop_Cmd_UreaSupplyUnit.Typ	:=    	 'DI '	;
CMN.Emcy_Stop_Cmd_UreaSupplyUnit.Unit	:=    	 ' '	;
*)
(*slot4 DI ////////////////////////////////////////////////////////////////////////////*)
LP_BURNER.Burner_Ready.SlNo	:=    	4	;
LP_BURNER.Burner_Ready.ChNo	:=    	1	;	(* 	Burner Ready	    		 *)
LP_BURNER.Burner_Ready.MoNo	:=    	2	;
LP_BURNER.Burner_Ready.Name	:=    	 'Burner Ready '	;
LP_BURNER.Burner_Ready.Tag	:=    	 'BNR00-200 '	;
LP_BURNER.Burner_Ready.Typ	:=    	 'DI '	;
LP_BURNER.Burner_Ready.Unit	:=    	 ' '	;

LP_BURNER.Burner_Running.SlNo	:=    	4	;
LP_BURNER.Burner_Running.ChNo	:=    	2	;	(* 	Burner Running	    		 *)
LP_BURNER.Burner_Running.MoNo	:=    	2	;
LP_BURNER.Burner_Running.Name	:=    	 'Burner Running '	;
LP_BURNER.Burner_Running.Tag	:=    	 'BNR00-220 '	;
LP_BURNER.Burner_Running.Typ	:=    	 'DI '	;
LP_BURNER.Burner_Running.Unit	:=    	 ' '	;

LP_BURNER.Burner_Common_Alarm.SlNo	:=    	4	;
LP_BURNER.Burner_Common_Alarm.ChNo	:=    	3	;	(* 	Burner Common Alarm	    		 *)
LP_BURNER.Burner_Common_Alarm.MoNo	:=    	2	;
LP_BURNER.Burner_Common_Alarm.Name	:=    	 'Burner Major Alarm '	;
LP_BURNER.Burner_Common_Alarm.Tag	:=    	 'BNR00-301'	;
LP_BURNER.Burner_Common_Alarm.Typ	:=    	 'DI '	;
LP_BURNER.Burner_Common_Alarm.Unit	:=    	 ' '	;
LP_BURNER.Burner_Common_Alarm.DLY	:=    	 2;

LP_BURNER.Blower_Ready.SlNo	:=    	4	;
LP_BURNER.Blower_Ready.ChNo	:=    	4	;	(* 	Blower Ready	    		 *)
LP_BURNER.Blower_Ready.MoNo	:=    	2	;
LP_BURNER.Blower_Ready.Name	:=    	 'Blower Ready '	;
LP_BURNER.Blower_Ready.Tag	:=    	 'BLO00-200'	;
LP_BURNER.Blower_Ready.Typ	:=    	 'DI '	;
LP_BURNER.Blower_Ready.Unit	:=    	 ' '	;

LP_BURNER.Blower_Running.SlNo	:=    	4	;
LP_BURNER.Blower_Running.ChNo	:=    	5	;	(* 	Blower Running	    		 *)
LP_BURNER.Blower_Running.MoNo	:=    	2	;
LP_BURNER.Blower_Running.Name	:=    	 'Blower Running '	;
LP_BURNER.Blower_Running.Tag	:=    	 'BLO00-220'	;
LP_BURNER.Blower_Running.Typ	:=    	 'DI '	;
LP_BURNER.Blower_Running.Unit	:=    	 ' '	;

LP_BURNER.Blower_Common_Alarm.SlNo	:=    	4	;
LP_BURNER.Blower_Common_Alarm.ChNo	:=    	6	;	(* 	Blower Common Alarm	    		 *)
LP_BURNER.Blower_Common_Alarm.MoNo	:=    	2	;
LP_BURNER.Blower_Common_Alarm.Name	:=    	 'Blower Major Alarm'	;
LP_BURNER.Blower_Common_Alarm.Tag	:=    	 'BLO00-301'	;
LP_BURNER.Blower_Common_Alarm.Typ	:=    	 'DI '	;
LP_BURNER.Blower_Common_Alarm.Unit	:=    	 ' '	;
LP_BURNER.Blower_Common_Alarm.DLY	:=    	 2;

LP_BURNER.Burner_Minor_Alarm.SlNo	:=    	4	;
LP_BURNER.Burner_Minor_Alarm.ChNo	:=    	7	;	(* 	Burner Common Alarm	    		 *)
LP_BURNER.Burner_Minor_Alarm.MoNo	:=    	2	;
LP_BURNER.Burner_Minor_Alarm.Name	:=    	 'Burner Minor Alarm '	;
LP_BURNER.Burner_Minor_Alarm.Tag	:=    	 'BUR00-302 '	;
LP_BURNER.Burner_Minor_Alarm.Typ	:=    	 'DI '	;
LP_BURNER.Burner_Minor_Alarm.Unit	:=    	 ' '	;
LP_BURNER.Burner_Minor_Alarm.DLY	:=    	2	;

LP_BURNER.Blower_Minor_Alarm.SlNo	:=    	4	;
LP_BURNER.Blower_Minor_Alarm.ChNo	:=    	8	;	(* 	Blower Common Alarm	    		 *)
LP_BURNER.Blower_Minor_Alarm.MoNo	:=    	2	;
LP_BURNER.Blower_Minor_Alarm.Name	:=    	 'Blower Minor Alarm'	;
LP_BURNER.Blower_Minor_Alarm.Tag	:=    	 'BLO00-302'	;
LP_BURNER.Blower_Minor_Alarm.Typ	:=    	 'DI '	;
LP_BURNER.Blower_Minor_Alarm.Unit	:=    	 ' '	;
LP_BURNER.Blower_Minor_Alarm.DLY	:=    	2	;

CMN.SCR_Power_Fail.SlNo	:=    	4	;
CMN.SCR_Power_Fail.ChNo	:=    	9	;	(* 	POWER Fail	    		 *)
CMN.SCR_Power_Fail.MoNo	:=    	2	;
CMN.SCR_Power_Fail.Name	:=    	 'SCR power Fail '	;
CMN.SCR_Power_Fail.Tag	:=    	 'SCR00-801 '	;
CMN.SCR_Power_Fail.Typ	:=    	 'DI '	;
CMN.SCR_Power_Fail.Unit	:=    	 ' '	;
CMN.SCR_Power_Fail.DLY	:=    	2	;

CMN.SCR_Emergency_Power_Fail.SlNo	:=    	4	;
CMN.SCR_Emergency_Power_Fail.ChNo	:=    	10	;	(* 	Emergency Power Fail	    		 *)
CMN.SCR_Emergency_Power_Fail.MoNo	:=    	2	;
CMN.SCR_Emergency_Power_Fail.Name	:=    	 'SCR emcy power Fail'	;
CMN.SCR_Emergency_Power_Fail.Tag	:=    	 'SCR00-802 '	;
CMN.SCR_Emergency_Power_Fail.Typ	:=    	 'DI '	;
CMN.SCR_Emergency_Power_Fail.Unit	:=    	 ' '	;
CMN.SCR_Emergency_Power_Fail.DLY	:=    	2	;

CMN.DC_Low_Insulation.SlNo	:=    	4	;
CMN.DC_Low_Insulation.ChNo	:=    	11	;	(* 	DC Low Insulation	    		 *)
CMN.DC_Low_Insulation.MoNo	:=    	2	;
CMN.DC_Low_Insulation.Name	:=    	 'DC Low Insulation'	;
CMN.DC_Low_Insulation.Tag	:=    	 'SCR00-803 '	;
CMN.DC_Low_Insulation.Typ	:=    	 'DI '	;
CMN.DC_Low_Insulation.Unit	:=    	 ' '	;
CMN.DC_Low_Insulation.DLY	:=    	2	;

CMN.UPS_Power_Fail.SlNo	:=    	4	;
CMN.UPS_Power_Fail.ChNo	:=    	12	;	(* 	UPS Power Fail	    		 *)
CMN.UPS_Power_Fail.MoNo	:=    	2	;
CMN.UPS_Power_Fail.Name	:=    	 'UPS Power Fail '	;
CMN.UPS_Power_Fail.Tag	:=    	 'SCR00-804 '	;
CMN.UPS_Power_Fail.Typ	:=    	 'DI '	;
CMN.UPS_Power_Fail.Unit	:=    	 ' '	;
CMN.UPS_Power_Fail.DLY	:=    	2	;

CMN.PSU_SYS_Power_Fail.SlNo	:=    	4	;
CMN.PSU_SYS_Power_Fail.ChNo	:=    	13	;	(* 	PSU for system Power Fail	    		 *)
CMN.PSU_SYS_Power_Fail.MoNo	:=    	2	;
CMN.PSU_SYS_Power_Fail.Name	:=    	 'PSU for system Power Fail '	;
CMN.PSU_SYS_Power_Fail.Tag	:=    	 'SCR00-805 '	;
CMN.PSU_SYS_Power_Fail.Typ	:=    	 'DI '	;
CMN.PSU_SYS_Power_Fail.Unit	:=    	 ' '	;
CMN.PSU_SYS_Power_Fail.DLY	:=    	2	;

CMN.PSU_VAL_Power_Fail.SlNo	:=    	4	;
CMN.PSU_VAL_Power_Fail.ChNo	:=    	14	;	(* 	PSU for valve Power Fail	    		 *)
CMN.PSU_VAL_Power_Fail.MoNo	:=    	2	;
CMN.PSU_VAL_Power_Fail.Name	:=    	 'PSU for valve Power Fail '	;
CMN.PSU_VAL_Power_Fail.Tag	:=    	 'SCR00-806 '	;
CMN.PSU_VAL_Power_Fail.Typ	:=    	 'DI '	;
CMN.PSU_VAL_Power_Fail.Unit	:=    	 ' '	;
CMN.PSU_VAL_Power_Fail.DLY	:=    	2	;

CMN.Fan_Power_Fail.SlNo	:=    	4	;
CMN.Fan_Power_Fail.ChNo	:=    	15	;	(* 	Fan Power Fail	    		 *)
CMN.Fan_Power_Fail.MoNo	:=    	2	;
CMN.Fan_Power_Fail.Name	:=    	 'Fan Power Fail '	;
CMN.Fan_Power_Fail.Tag	:=    	 'SCR00-807 '	;
CMN.Fan_Power_Fail.Typ	:=    	 'DI '	;
CMN.Fan_Power_Fail.Unit	:=    	 ' '	;
CMN.Fan_Power_Fail.DLY	:=    	2	;

CMN.AlarmACK.SlNo	:=    	4	;
CMN.AlarmACK.ChNo	:=    	16	;	(* 	SCR Control Unit Alarm ACK.	    		 *)
CMN.AlarmACK.MoNo	:=    	2	;
CMN.AlarmACK.Name	:=    	 '-'	;
CMN.AlarmACK.Tag	:=    	 '- '	;
CMN.AlarmACK.Typ	:=    	 'DI '	;
CMN.AlarmACK.Unit	:=    	 ' '	;

CMN.Supply_Pump_Auto.SlNo	:=    	4	;
CMN.Supply_Pump_Auto.ChNo	:=    	17	;	(* 	Supply Pump Remote/Manual	    		 *)
CMN.Supply_Pump_Auto.MoNo	:=    	2	;
CMN.Supply_Pump_Auto.Name	:=    	 'Urea supply pump Auto mode'	;
CMN.Supply_Pump_Auto.Tag	:=    	 'USU00-200'	;
CMN.Supply_Pump_Auto.Typ	:=    	 'DI '	;
CMN.Supply_Pump_Auto.Unit	:=    	 ' '	;

LP.Reset.SlNo	:=    	4	;
LP.Reset.ChNo	:=    	18	;	(* 	ESD RESET	    		 *)
LP.Reset.MoNo	:=    	2	;
LP.Reset.Name	:=    	 'Alarm Reset'	;
LP.Reset.Tag	:=    	 'SCR00-809'	;
LP.Reset.Typ	:=    	 'DI '	;
LP.Reset.Unit	:=    	 ' '	;

LP.Emcy_Stop_Panel.SlNo	:=    	4	;
LP.Emcy_Stop_Panel.ChNo	:=    	19	;	(* 	Emergency Stop	    		 *)
LP.Emcy_Stop_Panel.MoNo	:=    	2	;
LP.Emcy_Stop_Panel.Name	:=    	 'M/E SCR Emcy stop cmd.(From Panel)'	;
LP.Emcy_Stop_Panel.Tag	:=    	 'SCR00-911'	;
LP.Emcy_Stop_Panel.Typ	:=    	 'DI '	;
LP.Emcy_Stop_Panel.Unit	:=    	 ' '	;
LP.Emcy_Stop_Panel.DLY	:=    	0	;

LP.SCR_Control_Auto.SlNo	:=    	4	;
LP.SCR_Control_Auto.ChNo	:=    	20	;	(* 	SCR Control Auto Select	    		 *)
LP.SCR_Control_Auto.MoNo	:=    	2	;
LP.SCR_Control_Auto.Name	:=    	 'M/E SCR Remote mode'	;
LP.SCR_Control_Auto.Tag	:=    	 'SCR00-200'	;
LP.SCR_Control_Auto.Typ	:=    	 'DI '	;
LP.SCR_Control_Auto.Unit	:=    	 ' '	;

LP_BURNER.iBlower_Reset.SlNo	:=    	4	;
LP_BURNER.iBlower_Reset.ChNo	:=    	22	;	(* 	SCR Control Auto Select	    		 *)
LP_BURNER.iBlower_Reset.MoNo	:=    	2	;
LP_BURNER.iBlower_Reset.Name	:=    	 'M/E SCR Blower Reset'	;
LP_BURNER.iBlower_Reset.Tag	:=    	 'BLO10-710'	;
LP_BURNER.iBlower_Reset.Typ	:=    	 'DI '	;
LP_BURNER.iBlower_Reset.Unit	:=    	 ' '	;

LP.SCR_Shutdown_from_WinGD.SlNo	:=    	4	;
LP.SCR_Shutdown_from_WinGD.ChNo	:=    	23	;
LP.SCR_Shutdown_from_WinGD.MoNo	:=    	2	;
LP.SCR_Shutdown_from_WinGD.Name	:=    	 'SCR Shutdown (WinGD)'	;
LP.SCR_Shutdown_from_WinGD.Tag	:=    	 'ID7001'	;
LP.SCR_Shutdown_from_WinGD.Typ	:=    	 'DI '	;
LP.SCR_Shutdown_from_WinGD.Unit	:=    	 ' '	;
LP.SCR_Shutdown_from_WinGD.DLY	:=    	2;

LP_BURNER.Burner_FO_Pump_Run.SlNo	:=    	4	;
LP_BURNER.Burner_FO_Pump_Run.ChNo	:=    	24	;
LP_BURNER.Burner_FO_Pump_Run.MoNo	:=    	2	;
LP_BURNER.Burner_FO_Pump_Run.Name	:=    	 'M/E SCR Burner Fuel Pump Running'	;
LP_BURNER.Burner_FO_Pump_Run.Tag	:=    	 'BFP10-220'	;
LP_BURNER.Burner_FO_Pump_Run.Typ	:=    	 'DI '	;
LP_BURNER.Burner_FO_Pump_Run.Unit	:=    	 ' '	;

LP_BURNER.NO1_Burner_FO_Pump_Run.SlNo	:=    	4	;
LP_BURNER.NO1_Burner_FO_Pump_Run.ChNo	:=    	25	;
LP_BURNER.NO1_Burner_FO_Pump_Run.MoNo	:=    	2	;
LP_BURNER.NO1_Burner_FO_Pump_Run.Name	:=    	 'No.1 Burner fuel pump Running'	;
LP_BURNER.NO1_Burner_FO_Pump_Run.Tag	:=    	 'BFP10-221'	;
LP_BURNER.NO1_Burner_FO_Pump_Run.Typ	:=    	 'DI '	;
LP_BURNER.NO1_Burner_FO_Pump_Run.Unit	:=    	 ' '	;

LP_BURNER.NO2_Burner_FO_Pump_Run.SlNo	:=    	4	;
LP_BURNER.NO2_Burner_FO_Pump_Run.ChNo	:=    	26	;
LP_BURNER.NO2_Burner_FO_Pump_Run.MoNo	:=    	2	;
LP_BURNER.NO2_Burner_FO_Pump_Run.Name	:=    	 'No.2 Burner fuel pump Running'	;
LP_BURNER.NO2_Burner_FO_Pump_Run.Tag	:=    	 'BFP10-222'	;
LP_BURNER.NO2_Burner_FO_Pump_Run.Typ	:=    	 'DI '	;
LP_BURNER.NO2_Burner_FO_Pump_Run.Unit	:=    	 ' '	;

LP_BURNER.NO1_Burner_FO_Pump_Abnormal.SlNo	:=    	4	;
LP_BURNER.NO1_Burner_FO_Pump_Abnormal.ChNo	:=    	27	;
LP_BURNER.NO1_Burner_FO_Pump_Abnormal.MoNo	:=    	2	;
LP_BURNER.NO1_Burner_FO_Pump_Abnormal.Name	:=    	 'No.1 Burner fuel pump Abnormal'	;
LP_BURNER.NO1_Burner_FO_Pump_Abnormal.Tag	:=    	 'BFP10-301'	;
LP_BURNER.NO1_Burner_FO_Pump_Abnormal.Typ	:=    	 'DI '	;
LP_BURNER.NO1_Burner_FO_Pump_Abnormal.Unit	:=    	 ' '	;
LP_BURNER.NO1_Burner_FO_Pump_Abnormal.DLY	:=    	 2;

LP_BURNER.NO2_Burner_FO_Pump_Abnormal.SlNo	:=    	4	;
LP_BURNER.NO2_Burner_FO_Pump_Abnormal.ChNo	:=    	28	;
LP_BURNER.NO2_Burner_FO_Pump_Abnormal.MoNo	:=    	2	;
LP_BURNER.NO2_Burner_FO_Pump_Abnormal.Name	:=    	 'No.2 Burner fuel pump Abnormal'	;
LP_BURNER.NO2_Burner_FO_Pump_Abnormal.Tag	:=    	 'BFP10-302'	;
LP_BURNER.NO2_Burner_FO_Pump_Abnormal.Typ	:=    	 'DI '	;
LP_BURNER.NO2_Burner_FO_Pump_Abnormal.Unit	:=    	 ' '	;
LP_BURNER.NO2_Burner_FO_Pump_Abnormal.DLY	:=    	2;

LP_BURNER.NO1_Burner_FO_Pump_Standby.SlNo	:=    	4	;
LP_BURNER.NO1_Burner_FO_Pump_Standby.ChNo	:=    	29	;
LP_BURNER.NO1_Burner_FO_Pump_Standby.MoNo	:=    	2	;
LP_BURNER.NO1_Burner_FO_Pump_Standby.Name	:=    	 'No.1 Burner fuel pump Standby started'	;
LP_BURNER.NO1_Burner_FO_Pump_Standby.Tag	:=    	 'BFP10-201'	;
LP_BURNER.NO1_Burner_FO_Pump_Standby.Typ	:=    	 'DI '	;
LP_BURNER.NO1_Burner_FO_Pump_Standby.Unit	:=    	 ' '	;

LP_BURNER.NO2_Burner_FO_Pump_Standby.SlNo	:=    	4	;
LP_BURNER.NO2_Burner_FO_Pump_Standby.ChNo	:=    	30	;
LP_BURNER.NO2_Burner_FO_Pump_Standby.MoNo	:=    	2	;
LP_BURNER.NO2_Burner_FO_Pump_Standby.Name	:=    	 'No.2 Burner fuel pump Standby started'	;
LP_BURNER.NO2_Burner_FO_Pump_Standby.Tag	:=    	 'BFP10-202'	;
LP_BURNER.NO2_Burner_FO_Pump_Standby.Typ	:=    	 'DI '	;
LP_BURNER.NO2_Burner_FO_Pump_Standby.Unit	:=    	 ' '	;

(*
slot4 channnel 21~32 spare
*)
(*DO///////////////////////////////////////////////////////*)
(*slot5 do channel////////////////////////////////////////////////////////////////////////////*)

LP.ASV_Open_Cmd.SlNo	:=    	5	;
LP.ASV_Open_Cmd.ChNo	:=    	1	;	(* 	ASV Setpoint (Open=1)	    		 *)
LP.ASV_Open_Cmd.MoNo	:=    	1	;
LP.ASV_Open_Cmd.Name	:=    	 'M/E ASV Setpoint(Open=1)'	;
LP.ASV_Open_Cmd.Tag	:=    	 'XC313006-01 '	;
LP.ASV_Open_Cmd.Typ	:=    	 'DO '	;
LP.ASV_Open_Cmd.Unit	:=    	 ' '	;

LP.BTV_Open_Cmd.SlNo	:=    	5	;
LP.BTV_Open_Cmd.ChNo	:=    	2	;	(* 	BTV Setpoint (Open=0)	    		 *)
LP.BTV_Open_Cmd.MoNo	:=    	1	;
LP.BTV_Open_Cmd.Name	:=    	 'M/E BTV SCR Setpoint(Open=0)'	;
LP.BTV_Open_Cmd.Tag	:=    	 'XC313005-01 '	;
LP.BTV_Open_Cmd.Typ	:=    	 'DO '	;
LP.BTV_Open_Cmd.Unit	:=    	 ' '	;

LP.RSV_Open_Cmd.SlNo	:=    	5	;
LP.RSV_Open_Cmd.ChNo	:=    	3	;	(* 	RSV Setpoint (Open=0)	    		 *)
LP.RSV_Open_Cmd.MoNo	:=    	1	;
LP.RSV_Open_Cmd.Name	:=    	 'M/E RSV SCR Setpoint(Open=0)'	;
LP.RSV_Open_Cmd.Tag	:=    	 'XC313001-01 '	;
LP.RSV_Open_Cmd.Typ	:=    	 'DO '	;
LP.RSV_Open_Cmd.Unit	:=    	 ' '	;

LP.RBV_Open_Cmd.SlNo	:=    	5	;
LP.RBV_Open_Cmd.ChNo	:=    	4	;	(* 	RBV Setpoint (Open=0)	    		 *)
LP.RBV_Open_Cmd.MoNo	:=    	1	;
LP.RBV_Open_Cmd.Name	:=   'M/E RBV SCR Setpoint(Open=0)'	;
LP.RBV_Open_Cmd.Tag	:=    	 'XC313002-01 '	;
LP.RBV_Open_Cmd.Typ	:=    	 'DO '	;
LP.RBV_Open_Cmd.Unit	:=    	 ' '	;

LP.EGB_SV_Open_Cmd.SlNo	:=    	5	;
LP.EGB_SV_Open_Cmd.ChNo	:=    	5	;	(* 	EGB-SV Setpoint (Open=0)	    		 *)
LP.EGB_SV_Open_Cmd.MoNo	:=    	1	;
LP.EGB_SV_Open_Cmd.Name	:=    	 'M/E EGB-SV SCR Setpoint(Open=0)'	;
LP.EGB_SV_Open_Cmd.Tag	:=    	 'XC313007-01 '	;
LP.EGB_SV_Open_Cmd.Typ	:=    	 'DO '	;
LP.EGB_SV_Open_Cmd.Unit	:=    	 ' '	;

LP.Dosing_System_Ready.SlNo	:=    	5	;
LP.Dosing_System_Ready.ChNo	:=    	6	;	(* 	Dosing System Ready	    		 *)
LP.Dosing_System_Ready.MoNo	:=    	1	;
LP.Dosing_System_Ready.Name	:=    	 'Dosing System Ready'	;
LP.Dosing_System_Ready.Tag	:=    	 'ID6602'	;
LP.Dosing_System_Ready.Typ	:=    	 'DO '	;
LP.Dosing_System_Ready.Unit	:=    	 ' '	;

LP.Reducing_Agent_Available.SlNo	:=    	5	;
LP.Reducing_Agent_Available.ChNo	:=    	7	;	(* 	Reducing Inj. Available	    		 *)
LP.Reducing_Agent_Available.MoNo	:=    	1	;
LP.Reducing_Agent_Available.Name	:=    	 'Reducing Agent Injection Available '	;
LP.Reducing_Agent_Available.Tag	:=    	 'ID6603 '	;
LP.Reducing_Agent_Available.Typ	:=    	 'DO '	;
LP.Reducing_Agent_Available.Unit	:=    	 ' '	;

LP.Ext_Valve_Sys_Ready.SlNo	:=    	5	;
LP.Ext_Valve_Sys_Ready.ChNo	:=    	8	;	(* 	Ext. Valve Sys. Ready	    		 *)
LP.Ext_Valve_Sys_Ready.MoNo	:=    	1	;
LP.Ext_Valve_Sys_Ready.Name	:=    	 'External Valve System Ready'	;
LP.Ext_Valve_Sys_Ready.Tag	:=    	 'ID6608 '	;
LP.Ext_Valve_Sys_Ready.Typ	:=    	 'DO '	;
LP.Ext_Valve_Sys_Ready.Unit	:=    	 ' '	;

LP.All_Flow_Through.SlNo	:=    	5	;
LP.All_Flow_Through.ChNo	:=    	9	;	(* 	All Flow Through SCR	    		 *)
LP.All_Flow_Through.MoNo	:=    	1	;
LP.All_Flow_Through.Name	:=    	 'All Flow Through SCR '	;
LP.All_Flow_Through.Tag	:=    	 'ID6609 '	;
LP.All_Flow_Through.Typ	:=    	 'DO '	;
LP.All_Flow_Through.Unit	:=    	 ' '	;

LP.Regeneration_Active.SlNo	:=    	5	;
LP.Regeneration_Active.ChNo	:=    	10	;	(* 	Regeneration Active	    		 *)
LP.Regeneration_Active.MoNo	:=    	1	;
LP.Regeneration_Active.Name	:=    	 'Regeneration Active'	;
LP.Regeneration_Active.Tag	:=    	 'ID6655 '	;
LP.Regeneration_Active.Typ	:=    	 'DO '	;
LP.Regeneration_Active.Unit	:=    	 ' '	;

LP.Dosing_Sys_Flush_Seq_Running.SlNo	:=    	5	;
LP.Dosing_Sys_Flush_Seq_Running.ChNo	:=    	11	;	(* 	Dosing System Flush Seq Running	    		 *)
LP.Dosing_Sys_Flush_Seq_Running.MoNo	:=    	1	;
LP.Dosing_Sys_Flush_Seq_Running.Name	:=    	 'Dosing System Flush Sequence Running (WinGD)'	;
LP.Dosing_Sys_Flush_Seq_Running.Tag	:=    	 'ID6634'	;
LP.Dosing_Sys_Flush_Seq_Running.Typ	:=    	 'DO '	;
LP.Dosing_Sys_Flush_Seq_Running.Unit	:=    	 ' '	;

LP.SCR_Common_Alarm.SlNo	:=    	5	;
LP.SCR_Common_Alarm.ChNo	:=    	12	;	(* 	SCR Common Alarm to WINGD	    		 *)
LP.SCR_Common_Alarm.MoNo	:=    	1	;
LP.SCR_Common_Alarm.Name	:=    	 'SCR Common Alarm (WinGD)'	;
LP.SCR_Common_Alarm.Tag	:=    	 'ID7000'	;
LP.SCR_Common_Alarm.Typ	:=    	 'DO '	;
LP.SCR_Common_Alarm.Unit	:=    	 ' '	;

LP.Catalyst_Diagnosis_Active.SlNo	:=    	5	;
LP.Catalyst_Diagnosis_Active.ChNo	:=    	13	;
LP.Catalyst_Diagnosis_Active.MoNo	:=    	1	;
LP.Catalyst_Diagnosis_Active.Name	:=     'Catalyst Diagnosis Active (MAN-ES)'	;
LP.Catalyst_Diagnosis_Active.Tag	:=    	 'ID6654'	;
LP.Catalyst_Diagnosis_Active.Typ	:=    	 'DO '	;
LP.Catalyst_Diagnosis_Active.Unit	:=    	 ' '	;

LP.SCR_Active.SlNo	:=    	5	;
LP.SCR_Active.ChNo	:=    	14	;
LP.SCR_Active.MoNo	:=    	1	;
LP.SCR_Active.Name	:=    	 'M/E SCR Active'	;
LP.SCR_Active.Tag	:=    	 'SCR11-220'	;
LP.SCR_Active.Typ	:=    	 'DO '	;
LP.SCR_Active.Unit	:=    	 ' '	;

CMN.Common_Alarm_Lamp.SlNo	:=    	5	;
CMN.Common_Alarm_Lamp.ChNo	:=    	15	;	(* 	COMMON ALARM LAMP	    		 *)
CMN.Common_Alarm_Lamp.MoNo	:=    	1	;
CMN.Common_Alarm_Lamp.Name	:=    	 'M/E SCR common Alarm LAMP'	;
CMN.Common_Alarm_Lamp.Tag	:=    	 'SCR01-381'	;
CMN.Common_Alarm_Lamp.Typ	:=    	 'DO '	;
CMN.Common_Alarm_Lamp.Unit	:=    	 ' '	;

CMN.Alarm_Buzzer.SlNo	:=    	5	;
CMN.Alarm_Buzzer.ChNo	:=    	16	;	(* 	ALARM BUZZER	    		 *)
CMN.Alarm_Buzzer.MoNo	:=    	1	;
CMN.Alarm_Buzzer.Name	:=    	 'Common Alarm Buzzer'	;
CMN.Alarm_Buzzer.Tag	:=    	 'SCR01-390'	;
CMN.Alarm_Buzzer.Typ	:=    	 'DO '	;
CMN.Alarm_Buzzer.Unit	:=    	 ' '	;

No1_Supply.Pump_Start_Cmd.SlNo	:=    	5	;
No1_Supply.Pump_Start_Cmd.ChNo	:=    	17	;	(* 	No.1 Supply pump Start CMD	    		 *)
No1_Supply.Pump_Start_Cmd.MoNo	:=    	1	;
No1_Supply.Pump_Start_Cmd.Name	:=    	 'No.1 Supply pump Start'	;
No1_Supply.Pump_Start_Cmd.Tag	:=    	 'USP01-111'	;
No1_Supply.Pump_Start_Cmd.Typ	:=    	 'DO '	;
No1_Supply.Pump_Start_Cmd.Unit	:=    	 ' '	;

No1_Supply.Pump_Stop_Cmd.SlNo	:=    	5	;
No1_Supply.Pump_Stop_Cmd.ChNo	:=    	18	;	(* 	No.1 Supply pump Stop CMD	    		 *)
No1_Supply.Pump_Stop_Cmd.MoNo	:=    	1	;
No1_Supply.Pump_Stop_Cmd.Name	:=    	 'No.1 Supply pump Stop'	;
No1_Supply.Pump_Stop_Cmd.Tag	:=    	 'USP01-011'	;
No1_Supply.Pump_Stop_Cmd.Typ	:=    	 'DO '	;
No1_Supply.Pump_Stop_Cmd.Unit	:=    	 ' '	;

No2_Supply.Pump_Start_Cmd.SlNo	:=    	5	;
No2_Supply.Pump_Start_Cmd.ChNo	:=    	19	;	(* 	No.2 Supply pump Start CMD	    		 *)
No2_Supply.Pump_Start_Cmd.MoNo	:=    	1	;
No2_Supply.Pump_Start_Cmd.Name	:=    	 'No.2 Supply pump Start'	;
No2_Supply.Pump_Start_Cmd.Tag	:=    	 'USP01-112'	;
No2_Supply.Pump_Start_Cmd.Typ	:=    	 'DO '	;
No2_Supply.Pump_Start_Cmd.Unit	:=    	 ' '	;

No2_Supply.Pump_Stop_Cmd.SlNo	:=    	5	;
No2_Supply.Pump_Stop_Cmd.ChNo	:=    	20	;	(* 	No.2 Supply pump Stop CMD	    		 *)
No2_Supply.Pump_Stop_Cmd.MoNo	:=    	1	;
No2_Supply.Pump_Stop_Cmd.Name	:=    	 'No.2 Supply pump Stop'	;
No2_Supply.Pump_Stop_Cmd.Tag	:=    	 'USP01-012'	;
No2_Supply.Pump_Stop_Cmd.Typ	:=    	 'DO '	;
No2_Supply.Pump_Stop_Cmd.Unit	:=    	 ' '	;

LP_BURNER.Blower_Allowed.SlNo	:=    	5	;
LP_BURNER.Blower_Allowed.ChNo	:=    	21	;	(* 	Blower Allowed	    		 *)
LP_BURNER.Blower_Allowed.MoNo	:=    	1	;
LP_BURNER.Blower_Allowed.Name	:=    	 'Blower Allowed'	;
LP_BURNER.Blower_Allowed.Tag	:=    	 'BLO01-210'	;
LP_BURNER.Blower_Allowed.Typ	:=    	 'DO '	;
LP_BURNER.Blower_Allowed.Unit	:=    	 ' '	;

LP_BURNER.Blower_Reset.SlNo	:=    	5	;
LP_BURNER.Blower_Reset.ChNo	:=    	22	;	(* 	Blower Reset	    		 *)
LP_BURNER.Blower_Reset.MoNo	:=    	1	;
LP_BURNER.Blower_Reset.Name	:=    	 'Blower Reset'	;
LP_BURNER.Blower_Reset.Tag	:=    	 'BLO01-710'	;
LP_BURNER.Blower_Reset.Typ	:=    	 'DO '	;
LP_BURNER.Blower_Reset.Unit	:=    	 ' '	;

LP_BURNER.Burner_Allowed.SlNo	:=    	5	;
LP_BURNER.Burner_Allowed.ChNo	:=    	23	;	(* 	Burner Allowed	    		 *)
LP_BURNER.Burner_Allowed.MoNo	:=    	1	;
LP_BURNER.Burner_Allowed.Name	:=    	 'Burner Allowed'	;
LP_BURNER.Burner_Allowed.Tag	:=    	 'BNR01-210'	;
LP_BURNER.Burner_Allowed.Typ	:=    	 'DO '	;
LP_BURNER.Burner_Allowed.Unit	:=    	 ' '	;

LP_BURNER.Burner_FO_Enable.SlNo	:=    	5	;
LP_BURNER.Burner_FO_Enable.ChNo	:=    	24	;	(* 	Burner F.O. Enable(Option1)	    		 *)
LP_BURNER.Burner_FO_Enable.MoNo	:=    	1	;
LP_BURNER.Burner_FO_Enable.Name	:=    	 'Burner F.O. Enable'	;
LP_BURNER.Burner_FO_Enable.Tag	:=    	 'BNR01-211'	;
LP_BURNER.Burner_FO_Enable.Typ	:=    	 'DO '	;
LP_BURNER.Burner_FO_Enable.Unit	:=    	 ' '	;

LP_BURNER.Emcy_Stop_For_Burner_Fuel_Pump.SlNo	:=    	5	;
LP_BURNER.Emcy_Stop_For_Burner_Fuel_Pump.ChNo	:=    	25	;
LP_BURNER.Emcy_Stop_For_Burner_Fuel_Pump.MoNo	:=    	1	;
LP_BURNER.Emcy_Stop_For_Burner_Fuel_Pump.Name	:=    	 'Emcy Stop for Burner Fuel Pump'	;
LP_BURNER.Emcy_Stop_For_Burner_Fuel_Pump.Tag	:=    	 'BFP11-011'	;
LP_BURNER.Emcy_Stop_For_Burner_Fuel_Pump.Typ	:=    	 'DO '	;
LP_BURNER.Emcy_Stop_For_Burner_Fuel_Pump.Unit	:=    	 ' '	;

LP.Dosing_Urea_Inlet_Sol_VV.SlNo	:=    	5	;
LP.Dosing_Urea_Inlet_Sol_VV.ChNo	:=    	26	;	(* 	Dosing urea inlet Sol. VV	    		 *)
LP.Dosing_Urea_Inlet_Sol_VV.MoNo	:=    	1	;
LP.Dosing_Urea_Inlet_Sol_VV.Name	:=    	 'M/E Dosing urea Sol. VV'	;
LP.Dosing_Urea_Inlet_Sol_VV.Tag	:=    	 'ZV303002'	;
LP.Dosing_Urea_Inlet_Sol_VV.Typ	:=    	 'DO '	;
LP.Dosing_Urea_Inlet_Sol_VV.Unit	:=    	 ' '	;

LP.Dosing_Air_Inlet_Sol_VV.SlNo	:=    	5	;
LP.Dosing_Air_Inlet_Sol_VV.ChNo	:=    	27	;	(* 	Dosing air inlet Sol. VV	    		 *)
LP.Dosing_Air_Inlet_Sol_VV.MoNo	:=    	1	;
LP.Dosing_Air_Inlet_Sol_VV.Name	:=    	 'M/E Dosing air Sol. VV'	;
LP.Dosing_Air_Inlet_Sol_VV.Tag	:=    	 'ZV303000 '	;
LP.Dosing_Air_Inlet_Sol_VV.Typ	:=    	 'DO '	;
LP.Dosing_Air_Inlet_Sol_VV.Unit	:=    	 ' '	;

LP.Dosing_Purging_Sol_VV.SlNo	:=    	5	;
LP.Dosing_Purging_Sol_VV.ChNo	:=    	28	;	(* 	Dosing purging Sol. VV	    		 *)
LP.Dosing_Purging_Sol_VV.MoNo	:=    	1	;
LP.Dosing_Purging_Sol_VV.Name	:=    	 'M/E Dosing purging Sol. VV'	;
LP.Dosing_Purging_Sol_VV.Tag	:=    	 'ZV303001 '	;
LP.Dosing_Purging_Sol_VV.Typ	:=    	 'DO '	;
LP.Dosing_Purging_Sol_VV.Unit	:=    	 ' '	;



(*
slot5 ch 29~32 spare
*)

(*slot6*)
LP.Regeneration_Ready_AMS.SlNo	:=    	6	;
LP.Regeneration_Ready_AMS.ChNo	:=    	1	;	(* 	Regeneration Ready (AMS)	    		 *)
LP.Regeneration_Ready_AMS.MoNo	:=    	2	;
LP.Regeneration_Ready_AMS.Name	:=    	 'M/E SCR Regeneration Request'	;
LP.Regeneration_Ready_AMS.Tag	:=    	 'REG11-200'	;
LP.Regeneration_Ready_AMS.Typ	:=    	 'DO '	;
LP.Regeneration_Ready_AMS.Unit	:=    	 ' '	;

LP.Regeneration_Running_AMS.SlNo	:=    	6	;
LP.Regeneration_Running_AMS.ChNo	:=    	2	;	(* 	Regeneration Running (AMS)	    		 *)
LP.Regeneration_Running_AMS.MoNo	:=    	2	;
LP.Regeneration_Running_AMS.Name	:=    	 'M/E SCR Regeneration Running'	;
LP.Regeneration_Running_AMS.Tag	:=    	 'REG11-220'	;
LP.Regeneration_Running_AMS.Typ	:=    	 'DO '	;
LP.Regeneration_Running_AMS.Unit	:=    	 ' '	;

LP.Standby_Heat_Ready_AMS.SlNo	:=    	6	;
LP.Standby_Heat_Ready_AMS.ChNo	:=    	3	;	(* 	Standby heat Ready (AMS)	    		 *)
LP.Standby_Heat_Ready_AMS.MoNo	:=    	2	;
LP.Standby_Heat_Ready_AMS.Name	:=    	 'M/E SCR Standby heat Ready'	;
LP.Standby_Heat_Ready_AMS.Tag	:=    	 'SBH11-200'	;
LP.Standby_Heat_Ready_AMS.Typ	:=    	 'DO '	;
LP.Standby_Heat_Ready_AMS.Unit	:=    	 ' '	;

LP.Standby_Heat_Running_AMS.SlNo	:=    	6	;
LP.Standby_Heat_Running_AMS.ChNo	:=    	4	;	(* 	Standby heat Running (AMS)	    		 *)
LP.Standby_Heat_Running_AMS.MoNo	:=    	2	;
LP.Standby_Heat_Running_AMS.Name	:=    	 'M/E SCR Standby heat Running'	;
LP.Standby_Heat_Running_AMS.Tag	:=    	 'SBH11-220'	;
LP.Standby_Heat_Running_AMS.Typ	:=    	 'DO '	;
LP.Standby_Heat_Running_AMS.Unit	:=    	 ' '	;
(********* 20191129 mjkim***)
LP.SCR_Auto_Mode_AMS.SlNo	:=    	6	;
LP.SCR_Auto_Mode_AMS.ChNo	:=    	5	;	(* 	SCR Auto/Manual mode (AMS)	    		 *)
LP.SCR_Auto_Mode_AMS.MoNo	:=    	2	;
LP.SCR_Auto_Mode_AMS.Name	:=    	 'SCR Auto/Manual Mode (AMS)'	;
LP.SCR_Auto_Mode_AMS.Tag	:=    	 'SCR11-703'	;
LP.SCR_Auto_Mode_AMS.Typ	:=    	 'DO '	;
LP.SCR_Auto_Mode_AMS.Unit	:=    	 ' '	;


No1_Supply.Pump_Running_AMS.SlNo	:=    	6	;
No1_Supply.Pump_Running_AMS.ChNo	:=    	6	;	(* 	No.1 Supply pump Running (AMS)	    		 *)
No1_Supply.Pump_Running_AMS.MoNo	:=    	2	;
No1_Supply.Pump_Running_AMS.Name	:=    	 'No.1 Urea supply pump Running'	;
No1_Supply.Pump_Running_AMS.Tag	:=    	 'USP11-201'	;
No1_Supply.Pump_Running_AMS.Typ	:=    	 'DO '	;
No1_Supply.Pump_Running_AMS.Unit	:=    	 ' '	;


No2_Supply.Pump_Running_AMS.SlNo	:=    	6	;
No2_Supply.Pump_Running_AMS.ChNo	:=    	7	;	(* 	No.2 Supply pump Running (AMS)	    		 *)
No2_Supply.Pump_Running_AMS.MoNo	:=    	2	;
No2_Supply.Pump_Running_AMS.Name	:=    	 'No.2 Urea supply pump Running'	;
No2_Supply.Pump_Running_AMS.Tag	:=    	 'USP11-202'	;
No2_Supply.Pump_Running_AMS.Typ	:=    	 'DO '	;
No2_Supply.Pump_Running_AMS.Unit	:=    	 ' '	;

LP.Dosing_Running_AMS.SlNo	:=    	6	;
LP.Dosing_Running_AMS.ChNo	:=    	8	;	(* 	Dosing Running (AMS)	    		 *)
LP.Dosing_Running_AMS.MoNo	:=    	2	;
LP.Dosing_Running_AMS.Name	:=    	 'Dosing Running (AMS)'	;
LP.Dosing_Running_AMS.Tag	:=    	 'UDU11-201'	;
LP.Dosing_Running_AMS.Typ	:=    	 'DO '	;
LP.Dosing_Running_AMS.Unit	:=    	 ' '	;


LP.Local_Stop_AMS.SlNo	:=    	6	;
LP.Local_Stop_AMS.ChNo	:=    	9	;	(* 	Local Stop (AMS)	    		 *)
LP.Local_Stop_AMS.MoNo	:=    	2	;
LP.Local_Stop_AMS.Name	:=    	 'M/E SCR Emcy Stopped'	;
LP.Local_Stop_AMS.Tag	:=    	 'SCR11-901'	;
LP.Local_Stop_AMS.Typ	:=    	 'DO '	;
LP.Local_Stop_AMS.Unit	:=    	 ' '	;

LP.SCR_Common_Alarm_AMS.SlNo	:=    	6	;
LP.SCR_Common_Alarm_AMS.ChNo	:=    	10	;	(* 	SCR Common Alarm (AMS)	    		 *)
LP.SCR_Common_Alarm_AMS.MoNo	:=    	2	;
LP.SCR_Common_Alarm_AMS.Name	:=    	 'M/E SCR common Alarm'	;
LP.SCR_Common_Alarm_AMS.Tag	:=    	 'SCR11-331'	;
LP.SCR_Common_Alarm_AMS.Typ	:=    	 'DO '	;
LP.SCR_Common_Alarm_AMS.Unit	:=    	 ' '	;

LP.Burner_FO_Run_AMS.SlNo	:=    	6	;
LP.Burner_FO_Run_AMS.ChNo	:=    	11	;	(* 	Burner F.O. Run(1=Run)	    		 *)
LP.Burner_FO_Run_AMS.MoNo	:=    	2	;
LP.Burner_FO_Run_AMS.Name	:=    	 'Burner fuel pump start'	;
LP.Burner_FO_Run_AMS.Tag	:=    	 'BFP11-110'	;
LP.Burner_FO_Run_AMS.Typ	:=    	 'DO '	;
LP.Burner_FO_Run_AMS.Unit	:=    	 ' '	;

LP.Burner_FO_Stop_AMS.SlNo	:=    	6	;
LP.Burner_FO_Stop_AMS.ChNo	:=    	12	;	(* 	Burner F.OStop(1=Stop)	    		 *)
LP.Burner_FO_Stop_AMS.MoNo	:=    	2	;
LP.Burner_FO_Stop_AMS.Name	:=    	 'Burner fuel pump stop '	;
LP.Burner_FO_Stop_AMS.Tag	:=    	 'BFP11-010'	;
LP.Burner_FO_Stop_AMS.Typ	:=    	 'DO '	;
LP.Burner_FO_Stop_AMS.Unit	:=    	 ' '	;

LP.Burner_FO_Run_Request.SlNo	:=    	6	;
LP.Burner_FO_Run_Request.ChNo	:=    	13	;	(* 	Burner F.O. #2  Run(1=Run)	    		 *)
LP.Burner_FO_Run_Request.MoNo	:=    	2	;
LP.Burner_FO_Run_Request.Name	:=    	 'M/E SCR Burner Fuel Pump Run Request'	;
LP.Burner_FO_Run_Request.Tag	:=    	 'BFP11-210'	;
LP.Burner_FO_Run_Request.Typ	:=    	 'DO '	;
LP.Burner_FO_Run_Request.Unit	:=    	 ' '	;
(*
LP_Burner.Burner_FO_No2_Stop_AMS.SlNo	:=    	6	;
LP_Burner.Burner_FO_No2_Stop_AMS.ChNo	:=    	14	;	(* 	Burner F.O. #2  Stop(1=Stop)	    		 *)
LP_Burner.Burner_FO_No2_Stop_AMS.MoNo	:=    	2	;
LP_Burner.Burner_FO_No2_Stop_AMS.Name	:=    	 'Burner F.O. #2  Stop(1=Stop) '	;
LP_Burner.Burner_FO_No2_Stop_AMS.Tag	:=    	 'SCR11-206 '	;
LP_Burner.Burner_FO_No2_Stop_AMS.Typ	:=    	 'DO '	;
LP_Burner.Burner_FO_No2_Stop_AMS.Unit	:=    	 ' '	;
*)
(*
LP_Burner.Emcy_Stop_For_Burner.SlNo	:=    	6	;
LP_Burner.Emcy_Stop_For_Burner.ChNo	:=    	15	;
LP_Burner.Emcy_Stop_For_Burner.MoNo	:=    	2	;
LP_Burner.Emcy_Stop_For_Burner.Name	:=    	 'Burner Emcy Stop cmd.'	;
LP_Burner.Emcy_Stop_For_Burner.Tag	:=    	 'BNR01-910'	;
LP_Burner.Emcy_Stop_For_Burner.Typ	:=    	 'DO '	;
LP_Burner.Emcy_Stop_For_Burner.Unit	:=    	 ' '	;

LP_Burner.Emcy_Stop_For_Blower.SlNo	:=    	6	;
LP_Burner.Emcy_Stop_For_Blower.ChNo	:=    	16	;
LP_Burner.Emcy_Stop_For_Blower.MoNo	:=    	2	;
LP_Burner.Emcy_Stop_For_Blower.Name	:=    	 'Blower Emcy Stop cmd.'	;
LP_Burner.Emcy_Stop_For_Blower.Tag	:=    	 'BLO01-910'	;
LP_Burner.Emcy_Stop_For_Blower.Typ	:=    	 'DO '	;
LP_Burner.Emcy_Stop_For_Blower.Unit	:=    	 ' '	;
*)


LP.Blower_No1_Sol_VV.ChNo	:=    	17	;	(* 	Blower  No.1 Sol. VV	    		 *)
LP.Blower_No1_Sol_VV.MoNo	:=    	2	;
LP.Blower_No1_Sol_VV.Name	:=    	 'M/E Soot blower #1 Sol. VV'	;
LP.Blower_No1_Sol_VV.SlNo	:=    	6	;
LP.Blower_No1_Sol_VV.Tag	:=    	 'ZV304001 '	;
LP.Blower_No1_Sol_VV.Typ	:=    	 'DO '	;
LP.Blower_No1_Sol_VV.Unit	:=    	 ' '	;					
LP.Blower_No2_Sol_VV.ChNo	:=    	18	;	(* 	Blower  No.2 Sol. VV	    		 *)
LP.Blower_No2_Sol_VV.MoNo	:=    	2	;
LP.Blower_No2_Sol_VV.Name	:=    	 'M/E Soot Blower  #2 Sol. VV '	;
LP.Blower_No2_Sol_VV.SlNo	:=    	6	;					
LP.Blower_No2_Sol_VV.Tag	:=    	 'ZV304002 '	;
LP.Blower_No2_Sol_VV.Typ	:=    	 'DO '	;					
LP.Blower_No2_Sol_VV.Unit	:=    	 ' '	;					
LP.Blower_No3_Sol_VV.ChNo	:=    	19	;	(* 	Blower  #3 Sol. VV	    		 *)
LP.Blower_No3_Sol_VV.MoNo	:=    	2	;
LP.Blower_No3_Sol_VV.Name	:=    	 'M/E Soot Blower  #3 Sol. VV '	;
LP.Blower_No3_Sol_VV.SlNo	:=    	6	;					
LP.Blower_No3_Sol_VV.Tag	:=    	 'ZV304003 '	;
LP.Blower_No3_Sol_VV.Typ	:=    	 'DO '	;					
LP.Blower_No3_Sol_VV.Unit	:=    	 ' '	;
LP.Blower_No4_Sol_VV.ChNo	:=    	20	;	(* 	Blower  #4 Sol. VV	    		 *)
LP.Blower_No4_Sol_VV.MoNo	:=    	2	;
LP.Blower_No4_Sol_VV.Name	:=    	 'M/E Soot Blower  #4 Sol. VV '	;
LP.Blower_No4_Sol_VV.SlNo	:=    	6	;					
LP.Blower_No4_Sol_VV.Tag	:=    	 'ZV304004 '	;					
LP.Blower_No4_Sol_VV.Typ	:=    	 'DO '	;
LP.Blower_No4_Sol_VV.Unit	:=    	 ' '	;
LP.Blower_No5_Sol_VV.ChNo	:=    	21	;	(* 	Blower  #5 Sol. VV	    		 *)
LP.Blower_No5_Sol_VV.MoNo	:=    	2	;
LP.Blower_No5_Sol_VV.Name	:=    	 'M/E Soot Blower  #5 Sol. VV '	;
LP.Blower_No5_Sol_VV.SlNo	:=    	6	;					
LP.Blower_No5_Sol_VV.Tag	:=    	 'ZV304005 '	;
LP.Blower_No5_Sol_VV.Typ	:=    	 'DO '	;					
LP.Blower_No5_Sol_VV.Unit	:=    	 ' '	;					
LP.Blower_No6_Sol_VV.ChNo	:=    	22	;	(* 	Blower  #6 Sol. VV	    		 *)
LP.Blower_No6_Sol_VV.MoNo	:=    	2	;					
LP.Blower_No6_Sol_VV.Name	:=    	 'M/E Soot Blower  #6 Sol. VV '	;
LP.Blower_No6_Sol_VV.SlNo	:=    	6	;					
LP.Blower_No6_Sol_VV.Tag	:=    	 'ZV304006 '	;					
LP.Blower_No6_Sol_VV.Typ	:=    	 'DO '	;					
LP.Blower_No6_Sol_VV.Unit	:=    	 ' '	;					
LP.Blower_No7_Sol_VV.ChNo	:=    	23	;	(* 	Blower  #7 Sol. VV	    		 *)
LP.Blower_No7_Sol_VV.MoNo	:=    	2	;
LP.Blower_No7_Sol_VV.Name	:=    	 'M/E Soot Blower  #7 Sol. VV '	;
LP.Blower_No7_Sol_VV.SlNo	:=    	6	;
LP.Blower_No7_Sol_VV.Tag	:=    	 'ZV304007 '	;
LP.Blower_No7_Sol_VV.Typ	:=    	 'DO '	;
LP.Blower_No7_Sol_VV.Unit	:=    	 ' '	;
LP.Blower_No8_Sol_VV.ChNo	:=    	24	;	(* 	Blower  #8 Sol. VV	    		 *)
LP.Blower_No8_Sol_VV.MoNo	:=    	2	;
LP.Blower_No8_Sol_VV.Name	:=    	 'M/E Soot Blower  #8 Sol. VV '	;
LP.Blower_No8_Sol_VV.SlNo	:=    	6	;
LP.Blower_No8_Sol_VV.Tag	:=    	 'ZV304008 '	;
LP.Blower_No8_Sol_VV.Typ	:=    	 'DO '	;					
LP.Blower_No8_Sol_VV.Unit	:=    	 ' '	;
LP.Blower_No9_Sol_VV.ChNo	:=    	25	;	(* 	Blower  #9 Sol. VV	    		 *)
LP.Blower_No9_Sol_VV.MoNo	:=    	2	;					
LP.Blower_No9_Sol_VV.Name	:=    	 'M/E Soot Blower  #9 Sol. VV '	;
LP.Blower_No9_Sol_VV.SlNo	:=    	6	;
LP.Blower_No9_Sol_VV.Tag	:=    	 'ZV304009 '	;
LP.Blower_No9_Sol_VV.Typ	:=    	 'DO '	;
LP.Blower_No9_Sol_VV.Unit	:=    	 ' '	;
LP.Blower_No10_Sol_VV.ChNo	:=    	26	;	(* 	Blower  #10 Sol. VV	    		 *)
LP.Blower_No10_Sol_VV.MoNo	:=    	2	;
LP.Blower_No10_Sol_VV.Name	:=    	 'M/E Soot Blower  #10 Sol. VV '	;
LP.Blower_No10_Sol_VV.SlNo	:=    	6	;					
LP.Blower_No10_Sol_VV.Tag	:=    	 'ZV304010 '	;					
LP.Blower_No10_Sol_VV.Typ	:=    	 'DO '	;					
LP.Blower_No10_Sol_VV.Unit	:=    	 ' '	;
LP.Blower_No11_Sol_VV.ChNo	:=    	27	;	(* 	Blower  #11 Sol. VV	    		 *)
LP.Blower_No11_Sol_VV.MoNo	:=    	2	;					
LP.Blower_No11_Sol_VV.Name	:=    	 'M/E Soot Blower  #11 Sol. VV '	;
LP.Blower_No11_Sol_VV.SlNo	:=    	6	;					
LP.Blower_No11_Sol_VV.Tag	:=    	 'ZV304011 '	;					
LP.Blower_No11_Sol_VV.Typ	:=    	 'DO '	;					
LP.Blower_No11_Sol_VV.Unit	:=    	 ' '	;					
LP.Blower_No12_Sol_VV.ChNo	:=    	28	;	(* 	Blower  #12 Sol. VV	    		 *)
LP.Blower_No12_Sol_VV.MoNo	:=    	2	;					
LP.Blower_No12_Sol_VV.Name	:=    	 'M/E Soot Blower  #12 Sol. VV '	;
LP.Blower_No12_Sol_VV.SlNo	:=    	6	;					
LP.Blower_No12_Sol_VV.Tag	:=    	 'ZV304012 '	;					
LP.Blower_No12_Sol_VV.Typ	:=    	 'DO '	;
LP.Blower_No12_Sol_VV.Unit	:=    	 ' '	;
LP.Blower_No13_Sol_VV.ChNo	:=    	29	;	(* 	Blower  #13 Sol. VV	    		 *)
LP.Blower_No13_Sol_VV.MoNo	:=    	2	;					
LP.Blower_No13_Sol_VV.Name	:=    	 'M/E Soot Blower  #13 Sol. VV '	;
LP.Blower_No13_Sol_VV.SlNo	:=    	6	;
LP.Blower_No13_Sol_VV.Tag	:=    	 'ZV304013 '	;
LP.Blower_No13_Sol_VV.Typ	:=    	 'DO '	;
LP.Blower_No13_Sol_VV.Unit	:=    	 ' '	;
LP.Blower_No14_Sol_VV.ChNo	:=    	30	;	(* 	Blower  #14 Sol. VV	    		 *)
LP.Blower_No14_Sol_VV.MoNo	:=    	2	;
LP.Blower_No14_Sol_VV.Name	:=    	 'M/E Soot Blower  #14 Sol. VV '	;
LP.Blower_No14_Sol_VV.SlNo	:=    	6	;					
LP.Blower_No14_Sol_VV.Tag	:=    	 'ZV304014 '	;
LP.Blower_No14_Sol_VV.Typ	:=    	 'DO '	;					
LP.Blower_No14_Sol_VV.Unit	:=    	 ' '	;
LP.Blower_No15_Sol_VV.ChNo	:=    	31	;	(* 	Blower  #15 Sol. VV	    		 *)
LP.Blower_No15_Sol_VV.MoNo	:=    	2	;					
LP.Blower_No15_Sol_VV.Name	:=    	 'M/E Soot Blower  #15 Sol. VV '	;
LP.Blower_No15_Sol_VV.SlNo	:=    	6	;
LP.Blower_No15_Sol_VV.Tag	:=    	 'ZV304015 '	;					
LP.Blower_No15_Sol_VV.Typ	:=    	 'DO '	;					
LP.Blower_No15_Sol_VV.Unit	:=    	 ' '	;					
LP.Blower_No16_Sol_VV.ChNo	:=    	32	;	(* 	Blower  #16 Sol. VV	    		 *)
LP.Blower_No16_Sol_VV.MoNo	:=    	2	;
LP.Blower_No16_Sol_VV.Name	:=    	 'M/E Soot Blower  #16 Sol. VV '	;
LP.Blower_No16_Sol_VV.SlNo	:=    	6	;
LP.Blower_No16_Sol_VV.Tag	:=    	 'ZV304016 '	;					
LP.Blower_No16_Sol_VV.Typ	:=    	 'DO '	;					
LP.Blower_No16_Sol_VV.Unit	:=    	 ' '	;
(*slot7*)
LP.Blower_No17_Sol_VV.ChNo	:=    	1	;	(* 	Blower  #17 Sol. VV	    		 *)
LP.Blower_No17_Sol_VV.MoNo	:=    	3	;					
LP.Blower_No17_Sol_VV.Name	:=    	 'M/E Soot Blower  #17 Sol. VV '	;
LP.Blower_No17_Sol_VV.SlNo	:=    	7	;
LP.Blower_No17_Sol_VV.Tag	:=    	 'ZV304017 '	;					
LP.Blower_No17_Sol_VV.Typ	:=    	 'DO '	;
LP.Blower_No17_Sol_VV.Unit	:=    	 ' '	;
LP.Blower_No18_Sol_VV.ChNo	:=    	2	;	(* 	Blower  #18 Sol. VV	    		 *)
LP.Blower_No18_Sol_VV.MoNo	:=    	3	;
LP.Blower_No18_Sol_VV.Name	:=    	 'M/E Soot Blower  #18 Sol. VV '	;
LP.Blower_No18_Sol_VV.SlNo	:=    	7	;
LP.Blower_No18_Sol_VV.Tag	:=    	 'ZV304018 '	;					
LP.Blower_No18_Sol_VV.Typ	:=    	 'DO '	;					
LP.Blower_No18_Sol_VV.Unit	:=    	 ' '	;
LP.Blower_No19_Sol_VV.ChNo	:=    	3	;	(* 	Blower  #19 Sol. VV	    		 *)
LP.Blower_No19_Sol_VV.MoNo	:=    	3	;
LP.Blower_No19_Sol_VV.Name	:=    	 'M/E Soot Blower  #19 Sol. VV '	;
LP.Blower_No19_Sol_VV.SlNo	:=    	7	;					
LP.Blower_No19_Sol_VV.Tag	:=    	 'ZV304019 '	;
LP.Blower_No19_Sol_VV.Typ	:=    	 'DO '	;					
LP.Blower_No19_Sol_VV.Unit	:=    	 ' '	;
LP.Blower_No20_Sol_VV.ChNo	:=    	4	;	(* 	Blower  #20 Sol. VV	    		 *)
LP.Blower_No20_Sol_VV.MoNo	:=    	3	;
LP.Blower_No20_Sol_VV.Name	:=    	 'M/E Soot Blower  #20 Sol. VV '	;
LP.Blower_No20_Sol_VV.SlNo	:=    	7	;
LP.Blower_No20_Sol_VV.Tag	:=    	 'ZV304020 '	;					
LP.Blower_No20_Sol_VV.Typ	:=    	 'DO '	;
LP.Blower_No20_Sol_VV.Unit	:=    	 ' '	;					
LP.Blower_No21_Sol_VV.ChNo	:=    	5	;	(* 	Blower  #21 Sol. VV	    		 *)
LP.Blower_No21_Sol_VV.MoNo	:=    	3	;
LP.Blower_No21_Sol_VV.Name	:=    	 'M/E Soot Blower  #21 Sol. VV '	;
LP.Blower_No21_Sol_VV.SlNo	:=    	7	;					
LP.Blower_No21_Sol_VV.Tag	:=    	 'ZV304021 '	;
LP.Blower_No21_Sol_VV.Typ	:=    	 'DO '	;
LP.Blower_No21_Sol_VV.Unit	:=    	 ' '	;					
LP.Blower_No22_Sol_VV.ChNo	:=    	6	;	(* 	Blower  #22 Sol. VV	    		 *)
LP.Blower_No22_Sol_VV.MoNo	:=    	3	;
LP.Blower_No22_Sol_VV.Name	:=    	 'M/E Soot Blower  #22 Sol. VV '	;
LP.Blower_No22_Sol_VV.SlNo	:=    	7	;					
LP.Blower_No22_Sol_VV.Tag	:=    	 'ZV304022 '	;					
LP.Blower_No22_Sol_VV.Typ	:=    	 'DO '	;
LP.Blower_No22_Sol_VV.Unit	:=    	 ' '	;					
LP.Blower_No23_Sol_VV.ChNo	:=    	7	;	(* 	Blower  #23 Sol. VV	    		 *)
LP.Blower_No23_Sol_VV.MoNo	:=    	3	;					
LP.Blower_No23_Sol_VV.Name	:=    	 'M/E Soot Blower  #23 Sol. VV '	;
LP.Blower_No23_Sol_VV.SlNo	:=    	7	;
LP.Blower_No23_Sol_VV.Tag	:=    	 'ZV304023 '	;
LP.Blower_No23_Sol_VV.Typ	:=    	 'DO '	;
LP.Blower_No23_Sol_VV.Unit	:=    	 ' '	;					
LP.Blower_No24_Sol_VV.ChNo	:=    	8	;	(* 	Blower  #24 Sol. VV	    		 *)
LP.Blower_No24_Sol_VV.MoNo	:=    	3	;
LP.Blower_No24_Sol_VV.Name	:=    	 'M/E Soot Blower  #24 Sol. VV '	;
LP.Blower_No24_Sol_VV.SlNo	:=    	7	;					
LP.Blower_No24_Sol_VV.Tag	:=    	 'ZV304024 '	;					
LP.Blower_No24_Sol_VV.Typ	:=    	 'DO '	;
LP.Blower_No24_Sol_VV.Unit	:=    	 ' '	;
LP.Blower_No25_Sol_VV.ChNo	:=    	9	;	(* 	Blower  #25 Sol. VV	    		 *)
LP.Blower_No25_Sol_VV.MoNo	:=    	3	;
LP.Blower_No25_Sol_VV.Name	:=    	 'M/E Soot Blower  #25 Sol. VV '	;
LP.Blower_No25_Sol_VV.SlNo	:=    	7	;					
LP.Blower_No25_Sol_VV.Tag	:=    	 'ZV304025 '	;					
LP.Blower_No25_Sol_VV.Typ	:=    	 'DO '	;
LP.Blower_No25_Sol_VV.Unit	:=    	 ' '	;
LP.Blower_No26_Sol_VV.ChNo	:=    	10	;	(* 	Blower  #26 Sol. VV	    		 *)
LP.Blower_No26_Sol_VV.MoNo	:=    	3	;					
LP.Blower_No26_Sol_VV.Name	:=    	 'M/E Soot Blower  #26 Sol. VV '	;
LP.Blower_No26_Sol_VV.SlNo	:=    	7	;
LP.Blower_No26_Sol_VV.Tag	:=    	 'ZV304026 '	;					
LP.Blower_No26_Sol_VV.Typ	:=    	 'DO '	;
LP.Blower_No26_Sol_VV.Unit	:=    	 ' '	;					
LP.Blower_No27_Sol_VV.ChNo	:=    	11	;	(* 	Blower  #27 Sol. VV	    		 *)
LP.Blower_No27_Sol_VV.MoNo	:=    	3	;
LP.Blower_No27_Sol_VV.Name	:=    	 'M/E Soot Blower  #27 Sol. VV '	;
LP.Blower_No27_Sol_VV.SlNo	:=    	7	;					
LP.Blower_No27_Sol_VV.Tag	:=    	 'ZV304027 '	;
LP.Blower_No27_Sol_VV.Typ	:=    	 'DO '	;					
LP.Blower_No27_Sol_VV.Unit	:=    	 ' '	;					
LP.Blower_No28_Sol_VV.ChNo	:=    	12	;	(* 	Blower  #28 Sol. VV	    		 *)
LP.Blower_No28_Sol_VV.MoNo	:=    	3	;					
LP.Blower_No28_Sol_VV.Name	:=    	 'M/E Soot Blower  #28 Sol. VV '	;
LP.Blower_No28_Sol_VV.SlNo	:=    	7	;					
LP.Blower_No28_Sol_VV.Tag	:=    	 'ZV304028 '	;					
LP.Blower_No28_Sol_VV.Typ	:=    	 'DO '	;
LP.Blower_No28_Sol_VV.Unit	:=    	 ' '	;					
LP.Blower_No29_Sol_VV.ChNo	:=    	13	;	(* 	Blower  #29 Sol. VV	    		 *)
LP.Blower_No29_Sol_VV.MoNo	:=    	3	;
LP.Blower_No29_Sol_VV.Name	:=    	 'M/E Soot Blower  #29 Sol. VV '	;
LP.Blower_No29_Sol_VV.SlNo	:=    	7	;
LP.Blower_No29_Sol_VV.Tag	:=    	 'ZV304029 '	;
LP.Blower_No29_Sol_VV.Typ	:=    	 'DO '	;					
LP.Blower_No29_Sol_VV.Unit	:=    	 ' '	;
LP.Blower_No30_Sol_VV.ChNo	:=    	14	;	(* 	Blower  #30 Sol. VV	    		 *)
LP.Blower_No30_Sol_VV.MoNo	:=    	3	;					
LP.Blower_No30_Sol_VV.Name	:=    	 'M/E Soot Blower  #30 Sol. VV '	;
LP.Blower_No30_Sol_VV.SlNo	:=    	7	;					
LP.Blower_No30_Sol_VV.Tag	:=    	 'ZV304030 '	;
LP.Blower_No30_Sol_VV.Typ	:=    	 'DO '	;
LP.Blower_No30_Sol_VV.Unit	:=    	 ' '	;
LP.Blower_No31_Sol_VV.ChNo	:=    	15	;	(* 	Blower  #31 Sol. VV	    		 *)
LP.Blower_No31_Sol_VV.MoNo	:=    	3	;
LP.Blower_No31_Sol_VV.Name	:=    	 'M/E Soot Blower  #31 Sol. VV '	;
LP.Blower_No31_Sol_VV.SlNo	:=    	7	;					
LP.Blower_No31_Sol_VV.Tag	:=    	 'ZV304031 '	;
LP.Blower_No31_Sol_VV.Typ	:=    	 'DO '	;					
LP.Blower_No31_Sol_VV.Unit	:=    	 ' '	;
LP.Blower_No32_Sol_VV.ChNo	:=    	16	;	(* 	Blower  #32 Sol. VV	    		 *)
LP.Blower_No32_Sol_VV.MoNo	:=    	3	;					
LP.Blower_No32_Sol_VV.Name	:=    	 'M/E Soot Blower  #32 Sol. VV '	;
LP.Blower_No32_Sol_VV.SlNo	:=    	7	;
LP.Blower_No32_Sol_VV.Tag	:=    	 'ZV304032 '	;
LP.Blower_No32_Sol_VV.Typ	:=    	 'DO '	;
LP.Blower_No32_Sol_VV.Unit	:=    	 ' '	;
LP.Blower_No33_Sol_VV.ChNo	:=    	17	;	(* 	Blower  #33 Sol. VV	    		 *)
LP.Blower_No33_Sol_VV.MoNo	:=    	3	;					
LP.Blower_No33_Sol_VV.Name	:=    	 'M/E Soot Blower  #33 Sol. VV '	;
LP.Blower_No33_Sol_VV.SlNo	:=    	7	;
LP.Blower_No33_Sol_VV.Tag	:=    	 'ZV304033 '	;					
LP.Blower_No33_Sol_VV.Typ	:=    	 'DO '	;					
LP.Blower_No33_Sol_VV.Unit	:=    	 ' '	;
LP.Blower_No34_Sol_VV.ChNo	:=    	18	;	(* 	Blower  #34 Sol. VV	    		 *)
LP.Blower_No34_Sol_VV.MoNo	:=    	3	;					
LP.Blower_No34_Sol_VV.Name	:=    	 'M/E Soot Blower  #34 Sol. VV '	;
LP.Blower_No34_Sol_VV.SlNo	:=    	7	;
LP.Blower_No34_Sol_VV.Tag	:=    	 'ZV304034 '	;
LP.Blower_No34_Sol_VV.Typ	:=    	 'DO '	;
LP.Blower_No34_Sol_VV.Unit	:=    	 ' '	;

LP.Blower_No35_Sol_VV.ChNo	:=    	19	;	(* 	Blower  #35 Sol. VV	    		 *)
LP.Blower_No35_Sol_VV.MoNo	:=    	3	;
LP.Blower_No35_Sol_VV.Name	:=    	 'M/E Soot Blower  #35 Sol. VV '	;
LP.Blower_No35_Sol_VV.SlNo	:=    	7	;
LP.Blower_No35_Sol_VV.Tag	:=    	 'ZV304035 '	;
LP.Blower_No35_Sol_VV.Typ	:=    	 'DO '	;
LP.Blower_No35_Sol_VV.Unit	:=    	 ' '	;

LP.Blower_No36_Sol_VV.ChNo	:=    	20	;	(* 	Blower  #36 Sol. VV	    		 *)
LP.Blower_No36_Sol_VV.MoNo	:=    	3	;
LP.Blower_No36_Sol_VV.Name	:=    	 'M/E Soot Blower  #36 Sol. VV '	;
LP.Blower_No36_Sol_VV.SlNo	:=    	7	;
LP.Blower_No36_Sol_VV.Tag	:=    	 'ZV304036 '	;
LP.Blower_No36_Sol_VV.Typ	:=    	 'DO '	;
LP.Blower_No36_Sol_VV.Unit	:=    	 ' '	;


LP.Blower_No37_Sol_VV.ChNo	:=    	21	;	(* 	Blower  #37 Sol. VV	    		 *)
LP.Blower_No37_Sol_VV.MoNo	:=    	3	;
LP.Blower_No37_Sol_VV.Name	:=    	 'M/E Soot Blower  #37 Sol. VV '	;
LP.Blower_No37_Sol_VV.SlNo	:=    	7	;
LP.Blower_No37_Sol_VV.Tag	:=    	 'ZV304037 '	;
LP.Blower_No37_Sol_VV.Typ	:=    	 'DO '	;
LP.Blower_No37_Sol_VV.Unit	:=    	 ' '	;


LP.Blower_No38_Sol_VV.ChNo	:=    	22	;	(* 	Blower  #38 Sol. VV	    		 *)
LP.Blower_No38_Sol_VV.MoNo	:=    	3	;
LP.Blower_No38_Sol_VV.Name	:=    	 'M/E Soot Blower  #38 Sol. VV '	;
LP.Blower_No38_Sol_VV.SlNo	:=    	7	;
LP.Blower_No38_Sol_VV.Tag	:=    	 'ZV304038 '	;
LP.Blower_No38_Sol_VV.Typ	:=    	 'DO '	;
LP.Blower_No38_Sol_VV.Unit	:=    	 ' '	;

LP.Blower_No39_Sol_VV.ChNo	:=    	23	;	(* 	Blower  #39 Sol. VV	    		 *)
LP.Blower_No39_Sol_VV.MoNo	:=    	3	;
LP.Blower_No39_Sol_VV.Name	:=    	 'M/E Soot Blower  #39 Sol. VV '	;
LP.Blower_No39_Sol_VV.SlNo	:=    	7	;
LP.Blower_No39_Sol_VV.Tag	:=    	 'ZV304039 '	;
LP.Blower_No39_Sol_VV.Typ	:=    	 'DO '	;
LP.Blower_No39_Sol_VV.Unit	:=    	 ' '	;

LP.Blower_No40_Sol_VV.ChNo	:=    	24	;	(* 	Blower  #40 Sol. VV	    		 *)
LP.Blower_No40_Sol_VV.MoNo	:=    	3	;
LP.Blower_No40_Sol_VV.Name	:=    	 'M/E Soot Blower  #40 Sol. VV '	;
LP.Blower_No40_Sol_VV.SlNo	:=    	7	;
LP.Blower_No40_Sol_VV.Tag	:=    	 'ZV304040 '	;
LP.Blower_No40_Sol_VV.Typ	:=    	 'DO '	;
LP.Blower_No40_Sol_VV.Unit	:=    	 ' '	;

(*
LP.XFD_FAN_Run_Request.SlNo	:=    	7	;
LP.XFD_FAN_Run_Request.ChNo	:=    	25	;	(* 	Burner F.OStop(1=Stop)	    		 *)
LP.XFD_FAN_Run_Request.MoNo	:=    	3	;
LP.XFD_FAN_Run_Request.Name	:=    	 'FD FAN Motor Run Request'	;
LP.XFD_FAN_Run_Request.Tag	:=    	 '-'	;
LP.XFD_FAN_Run_Request.Typ	:=    	 'DO '	;
LP.XFD_FAN_Run_Request.Unit	:=    	 ' '	;
*)
(*AI channel/////////////////////////////////////////////////////////*)
(*slot8 AI 1/2*)
LP.BSV_Feedback.SlNo	:=    	8	;
LP.BSV_Feedback.ChNo	:=    	1	;	(* 	BSV Feedback	    		 *)
LP.BSV_Feedback.ENA_SF	:=    	TRUE	;
LP.BSV_Feedback.HV	:=    	100	;
LP.BSV_Feedback.LV	:=    	0	;
LP.BSV_Feedback.MoNo	:=    	1	;
LP.BSV_Feedback.Name	:=    	 'M/E BSV Feedback'	;
LP.BSV_Feedback.SCD	:=    	1	;
LP.BSV_Feedback.Tag	:=    	 'XC313004-02 '	;
LP.BSV_Feedback.Typ	:=    	 'AI '	;					
LP.BSV_Feedback.Unit	:=    	 '% '	;

LP.RTV_Feedback.SlNo	:=    	8	;
LP.RTV_Feedback.ChNo	:=    	2	;	(* 	RTV Feedback	    		 *)
LP.RTV_Feedback.ENA_SF	:=    	TRUE	;
LP.RTV_Feedback.HV	:=    	100	;
LP.RTV_Feedback.LV	:=    	0	;
LP.RTV_Feedback.MoNo	:=    	1	;
LP.RTV_Feedback.Name	:=    	 'M/E RTV Feedback'	;
LP.RTV_Feedback.SCD	:=    	1	;
LP.RTV_Feedback.Tag	:=    	 'XC313003-02 '	;
LP.RTV_Feedback.Typ	:=    	 'AI '	;
LP.RTV_Feedback.Unit	:=    	 '% '	;

LP.EGB_Feedback.SlNo	:=    	8	;
LP.EGB_Feedback.ChNo	:=    	3	;	(* 	EGB-BV Feedback	    		 *)
LP.EGB_Feedback.ENA_SF	:=    	TRUE	;
LP.EGB_Feedback.HV	:=    	100	;
LP.EGB_Feedback.LV	:=    	0	;
LP.EGB_Feedback.MoNo	:=    	1	;
LP.EGB_Feedback.Name	:=    	 'M/E EGB-BV Feedback'	;
LP.EGB_Feedback.SCD	:=    	1	;
LP.EGB_Feedback.Tag	:=    	 'XC313008-02 '	;
LP.EGB_Feedback.Typ	:=    	 'AI '	;
LP.EGB_Feedback.Unit	:=    	 '% '	;

LP.RTV_PDT.SlNo	:=    	8	;
LP.RTV_PDT.ChNo	:=    	4	;	(* 	PDT for RSV	    		 *)
LP.RTV_PDT.DLY_HH	:=    	60	;
LP.RTV_PDT.DLY_HI	:=    	60	;
LP.RTV_PDT.DLY_LL	:=    	60;
LP.RTV_PDT.DLY_LO	:=    	60	;
LP.RTV_PDT.ENA_HH	:=    	TRUE	;
LP.RTV_PDT.ENA_HI	:=    	TRUE	;
LP.RTV_PDT.ENA_LL	:=    	TRUE	;
LP.RTV_PDT.ENA_LO	:=    	TRUE	;
LP.RTV_PDT.ENA_SF	:=    	TRUE	;
LP.RTV_PDT.HV	:=    	100	;
LP.RTV_PDT.LV	:=    	0	;
LP.RTV_PDT.MoNo	:=    	1	;
LP.RTV_PDT.Name	:=    	 'M/E RSV PDT'	;
LP.RTV_PDT.SCD	:=    	1	;
LP.RTV_PDT.Tag	:=    	 'PDT313053 '	;
LP.RTV_PDT.Typ	:=    	 'AI '	;
LP.RTV_PDT.Unit	:=    	 'mbar '	;
LP.RTV_PDT.VHH	:=    	60	;
LP.RTV_PDT.VHI	:=    	55	;
LP.RTV_PDT.VLO	:=    	3	;
LP.RTV_PDT.VLL	:=    	0	;

(*
LP.RTV_PDT.SlNo	:=    	8	;
LP.RTV_PDT.ChNo	:=    	4	;	(* 	PDT for RSV	    		 *)
LP.RTV_PDT.DLY_HH	:=    	60	;
LP.RTV_PDT.DLY_HI	:=    	60	;
LP.RTV_PDT.DLY_LL	:=    	60;
LP.RTV_PDT.DLY_LO	:=    	60	;
LP.RTV_PDT.ENA_HH	:=    	TRUE	;
LP.RTV_PDT.ENA_HI	:=    	TRUE	;
LP.RTV_PDT.ENA_LL	:=    	TRUE	;
LP.RTV_PDT.ENA_LO	:=    	TRUE	;
LP.RTV_PDT.ENA_SF	:=    	TRUE	;
LP.RTV_PDT.HV	:=    	100	;
LP.RTV_PDT.LV	:=    	0	;
LP.RTV_PDT.MoNo	:=    	1	;
LP.RTV_PDT.Name	:=    	 'M/E RTV PDT'	;
LP.RTV_PDT.SCD	:=    	1	;
LP.RTV_PDT.Tag	:=    	 'PDT313052'	;
LP.RTV_PDT.Typ	:=    	 'AI '	;
LP.RTV_PDT.Unit	:=    	 'mbar '	;
LP.RTV_PDT.VHH	:=    	60	;
LP.RTV_PDT.VHI	:=    	55	;
LP.RTV_PDT.VLO	:=    	3	;
LP.RTV_PDT.VLL	:=    	0	;
*)
LP.RBV_PDT.SlNo	:=    	8	;
LP.RBV_PDT.ChNo	:=    	5	;	(* 	PDT for RBV	    		 *)
LP.RBV_PDT.DLY_HH	:=    	60	;
LP.RBV_PDT.DLY_HI	:=    	60	;
LP.RBV_PDT.ENA_HH	:=    	TRUE	;
LP.RBV_PDT.ENA_HI	:=    	TRUE	;
LP.RBV_PDT.ENA_SF	:=    	TRUE	;
LP.RBV_PDT.HV	:=    	100	;
LP.RBV_PDT.LV	:=    	0	;
LP.RBV_PDT.MoNo	:=    	1	;
LP.RBV_PDT.Name	:=    	 'M/E RBV PDT'	;
LP.RBV_PDT.SCD	:=    	1	;
LP.RBV_PDT.Tag	:=    	 'PDT313051 '	;
LP.RBV_PDT.Typ	:=    	 'AI '	;
LP.RBV_PDT.Unit	:=    	 'mbar '	;
LP.RBV_PDT.VHH	:=    	45	;
LP.RBV_PDT.VHI	:=    	40	;

CMN.Supply_Urea_Inlet_PT.SlNo	:=    	8	;
CMN.Supply_Urea_Inlet_PT.ChNo	:=    	6	;	(* 	Supply urea inlet PT	    		 *)
CMN.Supply_Urea_Inlet_PT.DLY_LO	:=    	2	;
CMN.Supply_Urea_Inlet_PT.ENA_LO	:=    	TRUE	;
CMN.Supply_Urea_Inlet_PT.ENA_SF	:=    	TRUE	;
CMN.Supply_Urea_Inlet_PT.HV	:=    	5	;
CMN.Supply_Urea_Inlet_PT.LV	:=    	-1	;
CMN.Supply_Urea_Inlet_PT.MoNo	:=    	1	;
CMN.Supply_Urea_Inlet_PT.Name	:=    	 'Supply, urea inlet PT'	;
CMN.Supply_Urea_Inlet_PT.SCD	:=    	1	;
CMN.Supply_Urea_Inlet_PT.Tag	:=    	 'PT002051'	;
CMN.Supply_Urea_Inlet_PT.Typ	:=    	 'AI '	;
CMN.Supply_Urea_Inlet_PT.Unit	:=    	 'bar '	;
CMN.Supply_Urea_Inlet_PT.VLO	:=    	-0.2	;

CMN.Supply_Urea_Outlet_PT.SlNo	:=    	8	;
CMN.Supply_Urea_Outlet_PT.ChNo	:=    	7	;	(* 	Supply urea outlet PT	    		 *)
CMN.Supply_Urea_Outlet_PT.DLY_LL	:=    	6	;
CMN.Supply_Urea_Outlet_PT.DLY_LO	:=    	6	;
CMN.Supply_Urea_Outlet_PT.ENA_LL	:=    	TRUE	;
CMN.Supply_Urea_Outlet_PT.ENA_LO	:=    	TRUE	;
CMN.Supply_Urea_Outlet_PT.ENA_SF	:=    	TRUE	;
CMN.Supply_Urea_Outlet_PT.HV	:=    	16	;
CMN.Supply_Urea_Outlet_PT.LV	:=    	0	;
CMN.Supply_Urea_Outlet_PT.MoNo	:=    	1	;
CMN.Supply_Urea_Outlet_PT.Name	:=    	 'Supply, urea outlet PT'	;
CMN.Supply_Urea_Outlet_PT.SCD	:=    	1	;
CMN.Supply_Urea_Outlet_PT.Tag	:=    	 'PT002053'	;
CMN.Supply_Urea_Outlet_PT.Typ	:=    	 'AI '	;
CMN.Supply_Urea_Outlet_PT.Unit	:=    	 'bar '	;
CMN.Supply_Urea_Outlet_PT.VLL	:=    	4	;
CMN.Supply_Urea_Outlet_PT.VLO	:=    	5	;

LP.Blower_Air_Inlet_PT.SlNo	:=    	8	;
LP.Blower_Air_Inlet_PT.ChNo	:=    	8	;	(* 	Soot blower air inlet PT	    		 *)
LP.Blower_Air_Inlet_PT.DLY_LL	:=    	10	;
LP.Blower_Air_Inlet_PT.ENA_LL	:=    	TRUE	;
LP.Blower_Air_Inlet_PT.DLY_LO	:=    	10	;
LP.Blower_Air_Inlet_PT.ENA_LO	:=    	TRUE	;
LP.Blower_Air_Inlet_PT.ENA_SF	:=    	TRUE	;
LP.Blower_Air_Inlet_PT.HV	:=    	16	;
LP.Blower_Air_Inlet_PT.LV	:=    	0	;
LP.Blower_Air_Inlet_PT.MoNo	:=    	1	;
LP.Blower_Air_Inlet_PT.Name	:=    	 'M/E Soot blower air PT '	;
LP.Blower_Air_Inlet_PT.SCD	:=    	1	;
LP.Blower_Air_Inlet_PT.Tag	:=    	 'PT304051 '	;
LP.Blower_Air_Inlet_PT.Typ	:=    	 'AI '	;
LP.Blower_Air_Inlet_PT.Unit	:=    	 'bar '	;
LP.Blower_Air_Inlet_PT.VLO	:=    	2	;
LP.Blower_Air_Inlet_PT.VLL	:=    	1	;

LP.Chamber_PDT.SlNo	:=    	8	;
LP.Chamber_PDT.ChNo	:=    	9	;	(* 	Chamber PDT	    		 *)
LP.Chamber_PDT.DLY_HH	:=    	60	;
LP.Chamber_PDT.DLY_HI	:=    	60	;
LP.Chamber_PDT.DLY_LO	:=    	300	;
LP.Chamber_PDT.ENA_HH	:=    	TRUE	;
LP.Chamber_PDT.ENA_HI	:=    	TRUE	;
LP.Chamber_PDT.ENA_LO	:=    	TRUE	;
LP.Chamber_PDT.ENA_SF	:=    	TRUE	;
LP.Chamber_PDT.HV	:=    	100	;
LP.Chamber_PDT.LV	:=    	0	;
LP.Chamber_PDT.MoNo	:=    	1	;
LP.Chamber_PDT.Name	:=    	 'M/E Chamber PDT '	;
LP.Chamber_PDT.SCD	:=    	1	;
LP.Chamber_PDT.Tag	:=    	 'PDT304050 '	;
LP.Chamber_PDT.Typ	:=    	 'AI '	;
LP.Chamber_PDT.Unit	:=    	 'mbar '	;
LP.Chamber_PDT.VHH	:=    	15	;
LP.Chamber_PDT.VHI	:=    	12	;
LP.Chamber_PDT.VLO	:=    	1	;

LP.Chamber_Inlet_Temp.SlNo	:=    	8	;
LP.Chamber_Inlet_Temp.ChNo	:=    	10	;	(* 	Chamber inlet TEMP	    		 *)
LP.Chamber_Inlet_Temp.DLY_HH	:=    	60	;
LP.Chamber_Inlet_Temp.DLY_HI	:=    	60	;
LP.Chamber_Inlet_Temp.DLY_LL	:=    	60	;
LP.Chamber_Inlet_Temp.DLY_LO	:=    	60	;
LP.Chamber_Inlet_Temp.ENA_HH	:=    	TRUE	;
LP.Chamber_Inlet_Temp.ENA_HI	:=    	TRUE	;
LP.Chamber_Inlet_Temp.ENA_LL	:=    	TRUE	;
LP.Chamber_Inlet_Temp.ENA_LO	:=    	TRUE	;
LP.Chamber_Inlet_Temp.ENA_SF	:=    	TRUE	;
LP.Chamber_Inlet_Temp.HV	:=    	600	;
LP.Chamber_Inlet_Temp.LV	:=    	0	;
LP.Chamber_Inlet_Temp.MoNo	:=    	1	;
LP.Chamber_Inlet_Temp.Name	:=    	 'M/E Chamber inlet TEMP '	;
LP.Chamber_Inlet_Temp.SCD	:=    	1	;
LP.Chamber_Inlet_Temp.Tag	:=    	 'TC305050 '	;
LP.Chamber_Inlet_Temp.Typ	:=    	 'AI '	;					
LP.Chamber_Inlet_Temp.Unit	:=    	 'degC '	;					
LP.Chamber_Inlet_Temp.VHH	:=    	450	;
LP.Chamber_Inlet_Temp.VHI	:=    	420	;
LP.Chamber_Inlet_Temp.VLL	:=    	225	;
LP.Chamber_Inlet_Temp.VLO	:=    	230	;

LP.Chamber_Outlet_Temp.SlNo	:=    	8	;
LP.Chamber_Outlet_Temp.ChNo	:=    	11	;	(* 	Chamber outlet TEMP	    		 *)
LP.Chamber_Outlet_Temp.DLY_HH	:=    	60	;
LP.Chamber_Outlet_Temp.DLY_HI	:=    	60	;
LP.Chamber_Outlet_Temp.ENA_HH	:=    	TRUE	;
LP.Chamber_Outlet_Temp.ENA_HI	:=    	TRUE	;
LP.Chamber_Outlet_Temp.ENA_SF	:=    	TRUE	;
LP.Chamber_Outlet_Temp.HV	:=    	600	;
LP.Chamber_Outlet_Temp.LV	:=    	0	;
LP.Chamber_Outlet_Temp.MoNo	:=    	1	;
LP.Chamber_Outlet_Temp.Name	:=    	 'M/E Chamber outlet TEMP '	;
LP.Chamber_Outlet_Temp.SCD	:=    	1	;
LP.Chamber_Outlet_Temp.Tag	:=    	 'TC305051 '	;
LP.Chamber_Outlet_Temp.Typ	:=    	 'AI '	;
LP.Chamber_Outlet_Temp.Unit	:=    	 'degC '	;
LP.Chamber_Outlet_Temp.VHH	:=    	450	;
LP.Chamber_Outlet_Temp.VHI	:=    	420	;


LP.Dosing_Urea_Inlet_PT.SlNo	:=    	8	;
LP.Dosing_Urea_Inlet_PT.ChNo	:=    	12	;	(* 	Dosing urea inlet PT	    		 *)
LP.Dosing_Urea_Inlet_PT.DLY_LL	:=    	30	;
LP.Dosing_Urea_Inlet_PT.DLY_LO	:=    	30	;
LP.Dosing_Urea_Inlet_PT.ENA_LL	:=    	TRUE	;
LP.Dosing_Urea_Inlet_PT.ENA_LO	:=    	TRUE	;
LP.Dosing_Urea_Inlet_PT.ENA_SF	:=    	TRUE	;
LP.Dosing_Urea_Inlet_PT.ENA_SP	:=    	FALSE	;
LP.Dosing_Urea_Inlet_PT.HV	:=    	16	;
LP.Dosing_Urea_Inlet_PT.LV	:=    	0	;
LP.Dosing_Urea_Inlet_PT.MoNo	:=    	1	;
LP.Dosing_Urea_Inlet_PT.Name	:=    	 'M/E Dosing urea inlet PT '	;
LP.Dosing_Urea_Inlet_PT.SCD	:=    	1	;
LP.Dosing_Urea_Inlet_PT.Tag	:=    	 'PT303054 '	;
LP.Dosing_Urea_Inlet_PT.Typ	:=    	 'AI '	;
LP.Dosing_Urea_Inlet_PT.Unit	:=    	 'bar '	;
LP.Dosing_Urea_Inlet_PT.VLL	:=    	4	;
LP.Dosing_Urea_Inlet_PT.VLO	:=    	5	;

LP.Dosing_Urea_Outlet_PT.SlNo	:=    	8	;
LP.Dosing_Urea_Outlet_PT.ChNo	:=    	13	;	(* 	Dosing urea outlet PT	    		 *)
LP.Dosing_Urea_Outlet_PT.ENA_SF	:=    	TRUE	;
LP.Dosing_Urea_Outlet_PT.HV	:=    	16	;
LP.Dosing_Urea_Outlet_PT.LV	:=    	0	;
LP.Dosing_Urea_Outlet_PT.MoNo	:=    	1	;
LP.Dosing_Urea_Outlet_PT.Name	:=    	 'M/E Dosing urea outlet PT '	;
LP.Dosing_Urea_Outlet_PT.SCD	:=    	1	;
LP.Dosing_Urea_Outlet_PT.Tag	:=    	 'PT303057 '	;
LP.Dosing_Urea_Outlet_PT.Typ	:=    	 'AI '	;
LP.Dosing_Urea_Outlet_PT.Unit	:=    	 'bar '	;

LP.Dosing_Air_Inlet_PT.SlNo	:=    	8	;
LP.Dosing_Air_Inlet_PT.ChNo	:=    	14	;	(* 	Dosing air inlet PT	    		 *)
LP.Dosing_Air_Inlet_PT.DLY_LL	:=    	10	;
LP.Dosing_Air_Inlet_PT.DLY_LO	:=    	10	;
LP.Dosing_Air_Inlet_PT.ENA_LL	:=    	TRUE	;
LP.Dosing_Air_Inlet_PT.ENA_LO	:=    	TRUE	;
LP.Dosing_Air_Inlet_PT.ENA_SF	:=    	TRUE	;
LP.Dosing_Air_Inlet_PT.HV	:=    	16	;
LP.Dosing_Air_Inlet_PT.LV	:=    	0	;
LP.Dosing_Air_Inlet_PT.MoNo	:=    	1	;
LP.Dosing_Air_Inlet_PT.Name	:=    	 'M/E Dosing air inlet PT '	;
LP.Dosing_Air_Inlet_PT.SCD	:=    	1	;
LP.Dosing_Air_Inlet_PT.Tag	:=    	 'PT303050 '	;
LP.Dosing_Air_Inlet_PT.Typ	:=    	 'AI '	;
LP.Dosing_Air_Inlet_PT.Unit	:=    	 'bar '	;
LP.Dosing_Air_Inlet_PT.VLL	:=    	3.5	;
LP.Dosing_Air_Inlet_PT.VLO	:=    	4	;

LP.Dosing_Air_Outlet_PT.SlNo	:=    	8	;
LP.Dosing_Air_Outlet_PT.ChNo	:=    	15	;	(* 	Dosing air outlet PT	    		 *)
LP.Dosing_Air_Outlet_PT.DLY_LO	:=    	10	;
LP.Dosing_Air_Outlet_PT.DLY_LL	:=    	10	;
LP.Dosing_Air_Outlet_PT.ENA_LO	:=    	TRUE	;
LP.Dosing_Air_Outlet_PT.ENA_LL	:=    	TRUE	;
LP.Dosing_Air_Outlet_PT.ENA_SF	:=    	TRUE	;
LP.Dosing_Air_Outlet_PT.HV	:=    	16	;
LP.Dosing_Air_Outlet_PT.LV	:=    	0	;
LP.Dosing_Air_Outlet_PT.MoNo	:=    	1	;
LP.Dosing_Air_Outlet_PT.Name	:=    	 'M/E Dosing air outlet PT '	;
LP.Dosing_Air_Outlet_PT.SCD	:=    	1	;
LP.Dosing_Air_Outlet_PT.Tag	:=    	 'PT303052 '	;
LP.Dosing_Air_Outlet_PT.Typ	:=    	 'AI '	;
LP.Dosing_Air_Outlet_PT.Unit	:=    	 'bar '	;
LP.Dosing_Air_Outlet_PT.VLO	:=    	3	;
LP.Dosing_Air_Outlet_PT.VLL	:=    	2.5	;

LP.Dosing_Urea_Flowmeter.SlNo	:=    	8	;
LP.Dosing_Urea_Flowmeter.ChNo	:=    	16	;	(* 	Dosing flowmeter	    		 *)
LP.Dosing_Urea_Flowmeter.DLY_HH	:=    	100	;
LP.Dosing_Urea_Flowmeter.DLY_HI	:=    	100	;
LP.Dosing_Urea_Flowmeter.DLY_LL	:=    	100	;
LP.Dosing_Urea_Flowmeter.DLY_LO	:=    	100	;
LP.Dosing_Urea_Flowmeter.ENA_HH	:=    	TRUE	;
LP.Dosing_Urea_Flowmeter.ENA_HI	:=    	TRUE	;
LP.Dosing_Urea_Flowmeter.ENA_LL	:=    	TRUE	;
LP.Dosing_Urea_Flowmeter.ENA_LO	:=    	TRUE	;
LP.Dosing_Urea_Flowmeter.ENA_SF	:=    	TRUE	;
LP.Dosing_Urea_Flowmeter.HV	:=    	1200;  (*  1200	;3024s , 330; 131010s		  *)
LP.Dosing_Urea_Flowmeter.LV	:=    	0	;
LP.Dosing_Urea_Flowmeter.MoNo	:=    	1	;
LP.Dosing_Urea_Flowmeter.Name	:=    	 'M/E Dosing urea flowmeter'	;
LP.Dosing_Urea_Flowmeter.SCD	:=    	1	;
LP.Dosing_Urea_Flowmeter.Tag	:=    	 'FT303056 '	;
LP.Dosing_Urea_Flowmeter.Typ	:=    	 'AI '	;
LP.Dosing_Urea_Flowmeter.Unit	:=    	 'l/h '	;
LP.Dosing_Urea_Flowmeter.VHH	:=    	130	;
LP.Dosing_Urea_Flowmeter.VHI	:=    	120;
LP.Dosing_Urea_Flowmeter.VLL	:=    	70;
LP.Dosing_Urea_Flowmeter.VLO	:=    	80	;



(*AO channel/////////////////////////////////////////////////////////*)
(*slot8 2/2*)

LP.BSV_Setpoint.SlNo	:=    	8	;
LP.BSV_Setpoint.ChNo	:=    	17	;	(* 	BSV Setpoint	    		 *)
LP.BSV_Setpoint.HV	:=    	100	;
LP.BSV_Setpoint.LV	:=    	0	;
LP.BSV_Setpoint.MoNo	:=    	1	;
LP.BSV_Setpoint.Name	:=    	 'M/E BSV Setpoint'	;
LP.BSV_Setpoint.SCD	:=    	1	;
LP.BSV_Setpoint.Tag	:=    	 'XC313004-01 '	;
LP.BSV_Setpoint.Typ	:=    	 'AO '	;
LP.BSV_Setpoint.Unit	:=    	 '% '	;


LP.RTV_Setpoint.SlNo	:=    	8	;
LP.RTV_Setpoint.ChNo	:=    	18	;	(* 	RTV Setpoint	    		 *)
LP.RTV_Setpoint.HV	:=    	100	;
LP.RTV_Setpoint.LV	:=    	0	;
LP.RTV_Setpoint.MoNo	:=    	1	;
LP.RTV_Setpoint.Name	:=    	 'M/E RTV Setpoint'	;
LP.RTV_Setpoint.SCD	:=    	1	;
LP.RTV_Setpoint.Tag	:=    	 'XC313003-01 '	;
LP.RTV_Setpoint.Typ	:=    	 'AO '	;
LP.RTV_Setpoint.Unit	:=    	 '% '	;

LP.EGB_Setpoint.SlNo	:=    	8	;
LP.EGB_Setpoint.ChNo	:=    	19	;	(* 	EGB-BV Setpoint	    		 *)
LP.EGB_Setpoint.HV	:=    	100	;
LP.EGB_Setpoint.LV	:=    	0	;
LP.EGB_Setpoint.MoNo	:=    	1	;
LP.EGB_Setpoint.Name	:=    	 'M/E EGB-BV Setpoint'	;
LP.EGB_Setpoint.SCD	:=    	1	;
LP.EGB_Setpoint.Tag	:=    	 'XC313008-01 '	;
LP.EGB_Setpoint.Typ	:=    	 'AO '	;
LP.EGB_Setpoint.Unit	:=    	 '% '	;

LP.Reducing_Agent_Feedback.SlNo	:=    	8	;
LP.Reducing_Agent_Feedback.ChNo	:=    	20	;	(* 	Reducing Agent Feedback	    		 *)
LP.Reducing_Agent_Feedback.HV	:=    	1200	;(*1200	;3024s , 330; 131010s  *)
LP.Reducing_Agent_Feedback.LV	:=    	0	;
LP.Reducing_Agent_Feedback.MoNo	:=    	1	;
LP.Reducing_Agent_Feedback.Name	:=    	 'Reducing Agent Feedback'	;
LP.Reducing_Agent_Feedback.SCD	:=    	1	;
LP.Reducing_Agent_Feedback.Tag	:=    	 'ID6632 '	;
LP.Reducing_Agent_Feedback.Typ	:=    	 'AO '	;
LP.Reducing_Agent_Feedback.Unit	:=    	 'l/h '	;

LP.Dosing_Control_VV.SlNo	:=    	8	;
LP.Dosing_Control_VV.ChNo	:=    	21	;	(* 	Dosing control VV	    		 *)
LP.Dosing_Control_VV.HV	:=    	100	;
LP.Dosing_Control_VV.LV	:=    	0	;
LP.Dosing_Control_VV.MoNo	:=    	1	;
LP.Dosing_Control_VV.Name	:=    	 'M/E Dosing urea control VV'	;
LP.Dosing_Control_VV.SCD	:=    	1	;
LP.Dosing_Control_VV.Tag	:=    	 'XC303003 '	;
LP.Dosing_Control_VV.Typ	:=    	 'AO '	;
LP.Dosing_Control_VV.Unit	:=    	 '% '	;


LP.oChamber_Inlet_Temp.SlNo	:=    	8	;
LP.oChamber_Inlet_Temp.ChNo	:=    	22	;
LP.oChamber_Inlet_Temp.HV	:=    	600	;
LP.oChamber_Inlet_Temp.LV	:=    	0	;
LP.oChamber_Inlet_Temp.MoNo	:=    	1	;
LP.oChamber_Inlet_Temp.Name	:=    	 'M/E Chamber inlet TEMP (WinGD- TE3745C)'	;
LP.oChamber_Inlet_Temp.SCD	:=    	1	;
LP.oChamber_Inlet_Temp.Tag	:=    	 'ID9801'	;
LP.oChamber_Inlet_Temp.Typ	:=    	 'AO '	;
LP.oChamber_Inlet_Temp.Unit	:=    	 'degC '	;


LP.oChamber_Outlet_Temp.SlNo	:=    	8	;
LP.oChamber_Outlet_Temp.ChNo	:=    	23	;
LP.oChamber_Outlet_Temp.HV	:=    	600	;
LP.oChamber_Outlet_Temp.LV	:=    	0	;
LP.oChamber_Outlet_Temp.MoNo	:=    	1	;
LP.oChamber_Outlet_Temp.Name	:=    	 'M/E Chamber outlet TEMP (WinGD- TE3746C)'	;
LP.oChamber_Outlet_Temp.SCD	:=    	1	;
LP.oChamber_Outlet_Temp.Tag	:=    	 'ID9803'	;
LP.oChamber_Outlet_Temp.Typ	:=    	 'AO '	;
LP.oChamber_Outlet_Temp.Unit	:=    	 'degC '	;


(*slot9 AI 1/2*)

LP_UDC.Temp_For_Udc_Inlet_1.SlNo	:=    	9	;
LP_UDC.Temp_For_Udc_Inlet_1.ChNo	:=    	1	;	(* 	TEMP for UDC inlet 1	    		 *)
LP_UDC.Temp_For_Udc_Inlet_1.DLY_HH	:=    	120	;
LP_UDC.Temp_For_Udc_Inlet_1.DLY_HI	:=    	120	;
LP_UDC.Temp_For_Udc_Inlet_1.ENA_HH	:=    	TRUE	;
LP_UDC.Temp_For_Udc_Inlet_1.ENA_HI	:=    	TRUE	;
LP_UDC.Temp_For_Udc_Inlet_1.ENA_SF	:=    	TRUE	;
LP_UDC.Temp_For_Udc_Inlet_1.HV	:=    	600	;
LP_UDC.Temp_For_Udc_Inlet_1.LV	:=    	0	;
LP_UDC.Temp_For_Udc_Inlet_1.MoNo	:=    	2	;
LP_UDC.Temp_For_Udc_Inlet_1.Name	:=    	 'UDC inlet TEMP1'	;
LP_UDC.Temp_For_Udc_Inlet_1.SCD	:=    	1	;
LP_UDC.Temp_For_Udc_Inlet_1.Tag	:=    	 'TC312051 '	;
LP_UDC.Temp_For_Udc_Inlet_1.Typ	:=    	 'AI '	;
LP_UDC.Temp_For_Udc_Inlet_1.Unit	:=    	 'degC '	;
LP_UDC.Temp_For_Udc_Inlet_1.VHH	:=    	580	;
LP_UDC.Temp_For_Udc_Inlet_1.VHI	:=    	550	;

LP_UDC.Temp_For_Udc_Inlet_2.SlNo	:=    	9	;
LP_UDC.Temp_For_Udc_Inlet_2.ChNo	:=    	2	;	(* 	TEMP for UDC inlet 2	    		 *)
LP_UDC.Temp_For_Udc_Inlet_2.DLY_HH	:=    	120	;
LP_UDC.Temp_For_Udc_Inlet_2.DLY_HI	:=    	120	;
LP_UDC.Temp_For_Udc_Inlet_2.ENA_HH	:=    	TRUE	;
LP_UDC.Temp_For_Udc_Inlet_2.ENA_HI	:=    	TRUE	;
LP_UDC.Temp_For_Udc_Inlet_2.ENA_SF	:=    	TRUE	;
LP_UDC.Temp_For_Udc_Inlet_2.HV	:=    	600	;
LP_UDC.Temp_For_Udc_Inlet_2.LV	:=    	0	;
LP_UDC.Temp_For_Udc_Inlet_2.MoNo	:=    	2	;
LP_UDC.Temp_For_Udc_Inlet_2.Name	:=    	 'UDC inlet TEMP2'	;
LP_UDC.Temp_For_Udc_Inlet_2.SCD	:=    	1	;
LP_UDC.Temp_For_Udc_Inlet_2.Tag	:=    	 'TC312052 '	;
LP_UDC.Temp_For_Udc_Inlet_2.Typ	:=    	 'AI '	;
LP_UDC.Temp_For_Udc_Inlet_2.Unit	:=    	 'degC '	;
LP_UDC.Temp_For_Udc_Inlet_2.VHH	:=    	580	;
LP_UDC.Temp_For_Udc_Inlet_2.VHI	:=    	550	;

LP_UDC.Temp_For_Udc_Inlet_3.SlNo	:=    	9	;
LP_UDC.Temp_For_Udc_Inlet_3.ChNo	:=    	3	;	(* 	TEMP for UDC inlet 3	    		 *)
LP_UDC.Temp_For_Udc_Inlet_3.DLY_HH	:=    	120	;
LP_UDC.Temp_For_Udc_Inlet_3.DLY_HI	:=    	120	;
LP_UDC.Temp_For_Udc_Inlet_3.ENA_HH	:=    	TRUE	;
LP_UDC.Temp_For_Udc_Inlet_3.ENA_HI	:=    	TRUE	;
LP_UDC.Temp_For_Udc_Inlet_3.ENA_SF	:=    	TRUE	;
LP_UDC.Temp_For_Udc_Inlet_3.HV	:=    	600	;
LP_UDC.Temp_For_Udc_Inlet_3.LV	:=    	0	;
LP_UDC.Temp_For_Udc_Inlet_3.MoNo	:=    	2	;
LP_UDC.Temp_For_Udc_Inlet_3.Name	:=    	 'UDC inlet TEMP3 '	;
LP_UDC.Temp_For_Udc_Inlet_3.SCD	:=    	1	;
LP_UDC.Temp_For_Udc_Inlet_3.Tag	:=    	 'TC312053 '	;
LP_UDC.Temp_For_Udc_Inlet_3.Typ	:=    	 'AI '	;
LP_UDC.Temp_For_Udc_Inlet_3.Unit	:=    	 'degC '	;					
LP_UDC.Temp_For_Udc_Inlet_3.VHH	:=    	580	;					
LP_UDC.Temp_For_Udc_Inlet_3.VHI	:=    	550	;


LP_UDC.Temp_For_Udc_Outlet.SlNo	:=    	9	;
LP_UDC.Temp_For_Udc_Outlet.ChNo	:=    	4	;	(* 	TEMP for UDC outlet	    		 *)
LP_UDC.Temp_For_Udc_Outlet.ENA_SF	:=    	TRUE	;
LP_UDC.Temp_For_Udc_Outlet.HV	:=    	600	;
LP_UDC.Temp_For_Udc_Outlet.LV	:=    	0	;
LP_UDC.Temp_For_Udc_Outlet.MoNo	:=    	2	;
LP_UDC.Temp_For_Udc_Outlet.Name	:=    	 'UDC outlet TEMP'	;
LP_UDC.Temp_For_Udc_Outlet.SCD	:=    	1	;
LP_UDC.Temp_For_Udc_Outlet.Tag	:=    	 'TC312050 '	;
LP_UDC.Temp_For_Udc_Outlet.Typ	:=    	 'AI '	;
LP_UDC.Temp_For_Udc_Outlet.Unit	:=    	 'degC '	;


LP_UDC.Temp_For_Udc_Inlet_Mean.SlNo	:=    	9	;
LP_UDC.Temp_For_Udc_Inlet_Mean.ChNo	:=    	5	;	(* 	TEMP for UDC inlet Mean	    		 *)
LP_UDC.Temp_For_Udc_Inlet_Mean.DLY_HH	:=    	0	;
LP_UDC.Temp_For_Udc_Inlet_Mean.DLY_HI	:=    	0	;
LP_UDC.Temp_For_Udc_Inlet_Mean.ENA_HH	:=    	FALSE	;
LP_UDC.Temp_For_Udc_Inlet_Mean.ENA_HI	:=    	FALSE	;
LP_UDC.Temp_For_Udc_Inlet_Mean.ENA_SF	:=    	FALSE	;
LP_UDC.Temp_For_Udc_Inlet_Mean.HV	:=    	600	;
LP_UDC.Temp_For_Udc_Inlet_Mean.LV	:=    	0	;
LP_UDC.Temp_For_Udc_Inlet_Mean.MoNo	:=    	2	;
LP_UDC.Temp_For_Udc_Inlet_Mean.Name	:=    	 'UDC inlet Mean TEMP'	;
LP_UDC.Temp_For_Udc_Inlet_Mean.SCD	:=    	1	;
LP_UDC.Temp_For_Udc_Inlet_Mean.Tag	:=    	 'TC312055 '	;
LP_UDC.Temp_For_Udc_Inlet_Mean.Typ	:=    	 'AI '	;
LP_UDC.Temp_For_Udc_Inlet_Mean.Unit	:=    	 'degC '	;
LP_UDC.Temp_For_Udc_Inlet_Mean.VHH	:=    	0	;
LP_UDC.Temp_For_Udc_Inlet_Mean.VHI	:=    	0	;

LP.Flowmeter_For_Exhaust_gas.SlNo	:=    	9	;
LP.Flowmeter_For_Exhaust_gas.ChNo	:=    	6	;	(* 	Flowmeter for Exhaust gas 	    		 *)
LP.Flowmeter_For_Exhaust_gas.ENA_SF	:=    	TRUE	;
LP.Flowmeter_For_Exhaust_gas.HV	:=    	300	;
LP.Flowmeter_For_Exhaust_gas.LV	:=    	0	;
LP.Flowmeter_For_Exhaust_gas.MoNo	:=    	2	;
LP.Flowmeter_For_Exhaust_gas.Name	:=    	 'Burner, PDT (For Burner inlet Exh. gas flow)'	;
LP.Flowmeter_For_Exhaust_gas.SCD	:=    	1	;
LP.Flowmeter_For_Exhaust_gas.Tag	:=    	 'PDT311086'	;
LP.Flowmeter_For_Exhaust_gas.Typ	:=    	 'AI '	;
LP.Flowmeter_For_Exhaust_gas.Unit	:=    	 'mmH2O '	;

LP.Temperature_For_Exhaust_gas.SlNo	:=    	9	;
LP.Temperature_For_Exhaust_gas.ChNo	:=    	7	;	(* 	Temperature for Exhaust gas 	    		 *)
LP.Temperature_For_Exhaust_gas.ENA_SF	:=    	TRUE	;
LP.Temperature_For_Exhaust_gas.HV	:=    	600	;
LP.Temperature_For_Exhaust_gas.LV	:=    	0	;
LP.Temperature_For_Exhaust_gas.MoNo	:=    	2	;
LP.Temperature_For_Exhaust_gas.Name	:=    	 'Burner inlet TEMP'	;
LP.Temperature_For_Exhaust_gas.SCD	:=    	1	;
LP.Temperature_For_Exhaust_gas.Tag	:=    	 'TC311088 '	;
LP.Temperature_For_Exhaust_gas.Typ	:=    	 'AI '	;
LP.Temperature_For_Exhaust_gas.Unit	:=    	 'degC '	;


LP_BURNER.Burner_FO_Rate.SlNo	:=    	9	;
LP_BURNER.Burner_FO_Rate.ChNo	:=    	8	;	(* 	Burner F.O. Consumption	    		 *)
LP_BURNER.Burner_FO_Rate.ENA_SF	:=    	FALSE	;
LP_BURNER.Burner_FO_Rate.HV	:=    	240	;
LP_BURNER.Burner_FO_Rate.LV	:=    	0	;
LP_BURNER.Burner_FO_Rate.MoNo	:=    	2	;
LP_BURNER.Burner_FO_Rate.Name	:=    	 'Burner F.O. consumption'	;
LP_BURNER.Burner_FO_Rate.SCD	:=    	1	;
LP_BURNER.Burner_FO_Rate.Tag	:=    	 'BNR00-422 '	;
LP_BURNER.Burner_FO_Rate.Typ	:=    	 'AI '	;					
LP_BURNER.Burner_FO_Rate.Unit	:=    	 'l/h '	;

LP_BURNER.Burner_Feedback.SlNo	:=    	9	;
LP_BURNER.Burner_Feedback.ChNo	:=    	9	;	(* 	Burner Feedback	    		 *)
LP_BURNER.Burner_Feedback.ENA_SF	:=    	TRUE	;
LP_BURNER.Burner_Feedback.HV	:=    	1200	;
LP_BURNER.Burner_Feedback.LV	:=    	0	;
LP_BURNER.Burner_Feedback.MoNo	:=    	2	;
LP_BURNER.Burner_Feedback.Name	:=    	 'Burner outlet TEMP Feedback'	;
LP_BURNER.Burner_Feedback.SCD	:=    	1	;
LP_BURNER.Burner_Feedback.Tag	:=    	 'BNR00-421'	;
LP_BURNER.Burner_Feedback.Typ	:=    	 'AI '	;
LP_BURNER.Burner_Feedback.Unit	:=    	 'degC '	;

LP_BURNER.Blower_Feedback.SlNo	:=    	9	;
LP_BURNER.Blower_Feedback.ChNo	:=    	10	;	(* 	Blower Feedback	    		 *)
LP_BURNER.Blower_Feedback.ENA_SF	:=    	TRUE	;
LP_BURNER.Blower_Feedback.HV	:=    	60	;
LP_BURNER.Blower_Feedback.LV	:=    	0	;
LP_BURNER.Blower_Feedback.MoNo	:=    	2	;
LP_BURNER.Blower_Feedback.Name	:=    	 'Blower Feedback '	;
LP_BURNER.Blower_Feedback.SCD	:=    	1	;
LP_BURNER.Blower_Feedback.Tag	:=    	 'BLO00-420 '	;
LP_BURNER.Blower_Feedback.Typ	:=    	 'AI '	;
LP_BURNER.Blower_Feedback.Unit	:=    	 'Hz '	;

LP.Engine_Load.SlNo	:=    	9	;
LP.Engine_Load.ChNo	:=    	11	;	(* 	Main Engine Load	    		 *)
LP.Engine_Load.ENA_SF	:=    	TRUE	;
LP.Engine_Load.HV	:=    	120	;
LP.Engine_Load.LV	:=    	0	;
LP.Engine_Load.MoNo	:=    	2	;
LP.Engine_Load.Name	:=    	 'M/E Load signal'	;
LP.Engine_Load.SCD	:=    	1	;
LP.Engine_Load.Tag	:=    	 'ENG10-400 '	;
LP.Engine_Load.Typ	:=    	 'AI '	;
LP.Engine_Load.Unit	:=    	 '% '	;


LP.Reducing_Agent_Setpoint.SlNo	:=    	9	;
LP.Reducing_Agent_Setpoint.ChNo	:=    	12	;	(* 	Reducing Agent Setpoint	    		 *)
LP.Reducing_Agent_Setpoint.ENA_SF	:=    	TRUE	;
LP.Reducing_Agent_Setpoint.HV	:=    	1200	; (*1200	;3024s , 330; 131010s  *)
LP.Reducing_Agent_Setpoint.LV	:=    	0	;
LP.Reducing_Agent_Setpoint.MoNo	:=    	2	;
LP.Reducing_Agent_Setpoint.Name	:=    	 'Reducing Agent Setpoint '	;
LP.Reducing_Agent_Setpoint.SCD	:=    	1	;
LP.Reducing_Agent_Setpoint.Tag	:=    	 'ID6631 '	;
LP.Reducing_Agent_Setpoint.Typ	:=    	 'AI '	;
LP.Reducing_Agent_Setpoint.Unit	:=    	 'l/h '	;

LP.Nox_Concentration.SlNo	:=    	9	;
LP.Nox_Concentration.ChNo	:=    	13	;	(* 	Nox Concentration	    		 *)
LP.Nox_Concentration.ENA_SF	:=    	TRUE	;
LP.Nox_Concentration.HV	:=    	2500	;
LP.Nox_Concentration.LV	:=    	0	;
LP.Nox_Concentration.MoNo	:=    	2	;
LP.Nox_Concentration.Name	:=    	 'NOx Concentration '	;
LP.Nox_Concentration.SCD	:=    	1	;
LP.Nox_Concentration.Tag	:=    	 'ENG10-401 '	;
LP.Nox_Concentration.Typ	:=    	 'AI '	;
LP.Nox_Concentration.Unit	:=    	 'ppm '	;

CMN.Supply_Urea_Temp.SlNo	:=    	9	;
CMN.Supply_Urea_Temp.ChNo	:=    	15	;	(* 	Supply urea TEMP	    		 *)
CMN.Supply_Urea_Temp.DLY_HI	:=    	2	;
CMN.Supply_Urea_Temp.DLY_LO	:=    	2	;
CMN.Supply_Urea_Temp.ENA_HI	:=    	TRUE	;
CMN.Supply_Urea_Temp.ENA_LO	:=    	TRUE	;
CMN.Supply_Urea_Temp.ENA_SF	:=    	TRUE	;
CMN.Supply_Urea_Temp.HV	:=    	200	;
CMN.Supply_Urea_Temp.LV	:=    	-50	;
CMN.Supply_Urea_Temp.MoNo	:=    	2	;
CMN.Supply_Urea_Temp.Name	:=    	 'Supply, urea TEMP'	;
CMN.Supply_Urea_Temp.SCD	:=    	1	;
CMN.Supply_Urea_Temp.Tag	:=    	 'TE002052 '	;
CMN.Supply_Urea_Temp.Typ	:=    	 'RTD '	;
CMN.Supply_Urea_Temp.Unit	:=    	 'degC '	;
CMN.Supply_Urea_Temp.VHI	:=    	45	;
CMN.Supply_Urea_Temp.VLO	:=    	3	;

(*slot9 AO 2/2*)


LP_BURNER.Burner_Setpoint.SlNo	:=    	9	;
LP_BURNER.Burner_Setpoint.ChNo	:=    	17	;	(* 	Burner Setpoint	    		 *)
LP_BURNER.Burner_Setpoint.HV	:=    	1200	;
LP_BURNER.Burner_Setpoint.LV	:=    	0	;
LP_BURNER.Burner_Setpoint.MoNo	:=    	2	;
LP_BURNER.Burner_Setpoint.Name	:=    	 'Burner Setpoint '	;
LP_BURNER.Burner_Setpoint.SCD	:=    	1	;
LP_BURNER.Burner_Setpoint.Tag	:=    	 'BNR01-411'	;
LP_BURNER.Burner_Setpoint.Typ	:=    	 'AO '	;
LP_BURNER.Burner_Setpoint.Unit	:=    	 'degC '	;

LP_BURNER.oUdc_Inlet_Temp_Average.SlNo	:=    	9	;
LP_BURNER.oUdc_Inlet_Temp_Average.ChNo	:=    	18	;	(* 	oUDC Inlet TEMP Average	    		 *)
LP_BURNER.oUdc_Inlet_Temp_Average.HV	:=    	600	;
LP_BURNER.oUdc_Inlet_Temp_Average.LV	:=    	0	;
LP_BURNER.oUdc_Inlet_Temp_Average.MoNo	:=    	2	;
LP_BURNER.oUdc_Inlet_Temp_Average.Name	:=    	 'UDC inlet TEMP (Average)'	;
LP_BURNER.oUdc_Inlet_Temp_Average.SCD	:=    	1	;
LP_BURNER.oUdc_Inlet_Temp_Average.Tag	:=    	 'BNR01-401'	;
LP_BURNER.oUdc_Inlet_Temp_Average.Typ	:=    	 'AO '	;
LP_BURNER.oUdc_Inlet_Temp_Average.Unit	:=    	 'degC '	;

LP_BURNER.oFlowmeter_For_Exhaust_gas.SlNo	:=    	9	;
LP_BURNER.oFlowmeter_For_Exhaust_gas.ChNo	:=    	19	;	(* 	oFlowmeter for Exhaust gas	    		 *)
LP_BURNER.oFlowmeter_For_Exhaust_gas.HV	:=    	20000	;
LP_BURNER.oFlowmeter_For_Exhaust_gas.LV	:=    	0	;
LP_BURNER.oFlowmeter_For_Exhaust_gas.MoNo	:=    	2	;
LP_BURNER.oFlowmeter_For_Exhaust_gas.Name	:=    	 'Exh. gas flow (Burner inlet)'	;
LP_BURNER.oFlowmeter_For_Exhaust_gas.SCD	:=    	1	;
LP_BURNER.oFlowmeter_For_Exhaust_gas.Tag	:=    	 'BNR01-402 '	;
LP_BURNER.oFlowmeter_For_Exhaust_gas.Typ	:=    	 'AO '	;
LP_BURNER.oFlowmeter_For_Exhaust_gas.Unit	:=    	 'kg/h '	;

LP_BURNER.oMain_Engine_Load.SlNo	:=    	9	;
LP_BURNER.oMain_Engine_Load.ChNo	:=    	20	;	(* 	oMain Engine Load	    		 *)
LP_BURNER.oMain_Engine_Load.HV	:=    	120	;
LP_BURNER.oMain_Engine_Load.LV	:=    	0	;
LP_BURNER.oMain_Engine_Load.MoNo	:=    	2	;
LP_BURNER.oMain_Engine_Load.Name	:=    	 'M/E Load signal (To burner)'	;
LP_BURNER.oMain_Engine_Load.SCD	:=    	1	;
LP_BURNER.oMain_Engine_Load.Tag	:=    	 'BNR01-403'	;
LP_BURNER.oMain_Engine_Load.Typ	:=    	 'AO '	;
LP_BURNER.oMain_Engine_Load.Unit	:=    	 '% '	;

LP_BURNER.Blower_Setpoint.SlNo	:=    	9	;
LP_BURNER.Blower_Setpoint.ChNo	:=    	21	;	(* 	Blower Setpoint	    		 *)
LP_BURNER.Blower_Setpoint.HV	:=    	60	;
LP_BURNER.Blower_Setpoint.LV	:=    	0	;
LP_BURNER.Blower_Setpoint.MoNo	:=    	2	;
LP_BURNER.Blower_Setpoint.Name	:=    	 'Blower Setpoint '	;
LP_BURNER.Blower_Setpoint.SCD	:=    	1	;
LP_BURNER.Blower_Setpoint.Tag	:=    	 'BLO01-410 '	;
LP_BURNER.Blower_Setpoint.Typ	:=    	 'AO '	;
LP_BURNER.Blower_Setpoint.Unit	:=    	 'Hz '	;


END_PROGRAM