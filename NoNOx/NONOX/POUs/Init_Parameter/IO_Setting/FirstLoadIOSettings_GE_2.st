PROGRAM FirstLoadIOSettings_GE_2
(* $Id: FirstLoadIOSettings.pou 2018-02-12 $
$ Only run one time at program start process   $
Description: Initialize IO parameters information; range and description *)
VAR

END_VAR

No2.Engine_Running.Tag                       :=    'ENG10-202 '                                ;
No2.Engine_Running.Name                      :=    'No.2 G/E Run signal '                      ;
No2.Engine_Running.Unit                      :=    ' '                                         ;
No2.Engine_Running.Typ                       :=    'DI '                                       ;
No2.Engine_Running.MoNo                      :=                                               3;
No2.Engine_Running.ChNo                      :=                                              17;(*No.2 G/E Run signal                           Yard to Control unit                                     *)
No2.Engine_Running.SlNo                      :=                                              18;

No2.SCR_Allowed_Start.Tag                    :=    'SCR10-212 '                                ;
No2.SCR_Allowed_Start.Name                   :=    'No.2 G/E SCR Allowed(Start) '              ;
No2.SCR_Allowed_Start.Unit                   :=    ' '                                         ;
No2.SCR_Allowed_Start.Typ                    :=    'DI '                                       ;
No2.SCR_Allowed_Start.MoNo                   :=                                               3;
No2.SCR_Allowed_Start.ChNo                   :=                                              18;(*No.2 G/E SCR Allowed(Start)                   Yard to Control unit                                     *)
No2.SCR_Allowed_Start.SlNo                   :=                                              18;

No2.SCR_Allowed_Stop.Tag                     :=    'SCR10-222 '                                ;
No2.SCR_Allowed_Stop.Name                    :=    'No.2 G/E SCR Allowed(Stop) '               ;
No2.SCR_Allowed_Stop.Unit                    :=    ' '                                         ;
No2.SCR_Allowed_Stop.Typ                     :=    'DI '                                       ;
No2.SCR_Allowed_Stop.MoNo                    :=                                               3;
No2.SCR_Allowed_Stop.ChNo                    :=                                              19;(*No.2 G/E SCR Allowed(Stop)                    Yard to Control unit                                     *)
No2.SCR_Allowed_Stop.SlNo                    :=                                              18;

No2.SCR_Remote_Mode.Tag                      :=    'SCR00-202 '                                ;
No2.SCR_Remote_Mode.Name                     :=    'No.2 G/E SCR Remote mode '                 ;
No2.SCR_Remote_Mode.Unit                     :=    ' '                                         ;
No2.SCR_Remote_Mode.Typ                      :=    'DI '                                       ;
No2.SCR_Remote_Mode.MoNo                     :=                                               3;
No2.SCR_Remote_Mode.ChNo                     :=                                              20;(*No.2 G/E SCR Remote mode                      Front door to IO module                                  *)
No2.SCR_Remote_Mode.SlNo                     :=                                              18;

No2.Nox_Common_Alarm.Tag                     :=    'NT#09250-2 '                               ;
No2.Nox_Common_Alarm.Name                    :=    'No.2 NOx common Alarm '                    ;
No2.Nox_Common_Alarm.Unit                    :=    ' '                                         ;
No2.Nox_Common_Alarm.Typ                     :=    'DI '                                       ;
No2.Nox_Common_Alarm.MoNo                    :=                                               3;
No2.Nox_Common_Alarm.ChNo                    :=                                              21;(*No.2 NOx common Alarm                         No.2 NOx analyzer to No.2 G/E Soot blower to Control uni *)
No2.Nox_Common_Alarm.SlNo                    :=                                              18;

No2.Engage_SCR.Tag                           :=    'BV10-212 '                                 ;
No2.Engage_SCR.Name                          :=    'No.2 All flow through SCR(Engage SCR) '    ;
No2.Engage_SCR.Unit                          :=    ' '                                         ;
No2.Engage_SCR.Typ                           :=    'DI '                                       ;
No2.Engage_SCR.MoNo                          :=                                               3;
No2.Engage_SCR.ChNo                          :=                                              22;(*No.2 All flow through SCR(Engage SCR)         Yard to Control unit                                     *)
No2.Engage_SCR.SlNo                          :=                                              18;

No2.Bypass_Remote_Mode.Tag                   :=    'BV00-202 '                                 ;
No2.Bypass_Remote_Mode.Name                  :=    'No.2 Bypass Remote mode '        ;
No2.Bypass_Remote_Mode.Unit                  :=    ' '                                         ;
No2.Bypass_Remote_Mode.Typ                   :=    'DI '                                       ;
No2.Bypass_Remote_Mode.MoNo                  :=                                               3;
No2.Bypass_Remote_Mode.ChNo                  :=                                              23;(*No.2 Bypass Remote mode()             Front door to IO module                                  *)
No2.Bypass_Remote_Mode.SlNo                  :=                                              18;

No2.RSV_Open.Tag                             :=    'XC113201-02 '                              ;
No2.RSV_Open.Name                            :=    'No.2 RSV Feedback (Open) '                 ;
No2.RSV_Open.Unit                            :=    ' '                                         ;
No2.RSV_Open.Typ                             :=    'DI '                                       ;
No2.RSV_Open.MoNo                            :=                                               3;
No2.RSV_Open.ChNo                            :=                                              24;(*No.2 RSV Feedback (Open)                      No.2 RSV to Control unit                                 *)
No2.RSV_Open.SlNo                            :=                                              18;

No2.RSV_Close.Tag                            :=    'XC113201-03 '                              ;
No2.RSV_Close.Name                           :=    'No.2 RSV Feedback (Close) '                ;
No2.RSV_Close.Unit                           :=    ' '                                         ;
No2.RSV_Close.Typ                            :=    'DI '                                       ;
No2.RSV_Close.MoNo                           :=                                               3;
No2.RSV_Close.ChNo                           :=                                              25;(*No.2 RSV Feedback (Close)                     No.2 RSV to Control unit                                 *)
No2.RSV_Close.SlNo                           :=                                              18;

No2.RBV_Open.Tag                             :=    'XC113202-02 '                              ;
No2.RBV_Open.Name                            :=    'No.2 RBV Feedback (Open) '                 ;
No2.RBV_Open.Unit                            :=    ' '                                         ;
No2.RBV_Open.Typ                             :=    'DI '                                       ;
No2.RBV_Open.MoNo                            :=                                               3;
No2.RBV_Open.ChNo                            :=                                              26;(*No.2 RBV Feedback (Open)                      No.2 RBV to Control unit                                 *)
No2.RBV_Open.SlNo                            :=                                              18;

No2.RBV_Close.Tag                            :=    'XC113202-03 '                              ;
No2.RBV_Close.Name                           :=    'No.2 RBV Feedback (Close) '                ;
No2.RBV_Close.Unit                           :=    ' '                                         ;
No2.RBV_Close.Typ                            :=    'DI '                                       ;
No2.RBV_Close.MoNo                           :=                                               3;
No2.RBV_Close.ChNo                           :=                                              27;(*No.2 RBV Feedback (Close)                     No.2 RBV to Control unit                                 *)
No2.RBV_Close.SlNo                           :=                                              18;



No2.SCR_Ready.Tag                            :=    'SCR11-202 '                                ;
No2.SCR_Ready.Name                           :=    'No.2 G/E SCR Ready '                       ;
No2.SCR_Ready.Unit                           :=    ' '                                         ;
No2.SCR_Ready.Typ                            :=    'DO '                                       ;
No2.SCR_Ready.MoNo                           :=                                               4;
No2.SCR_Ready.ChNo                           :=                                              17;(*No.2 G/E SCR Ready                            Control unit to Yard                                     *)
No2.SCR_Ready.SlNo                           :=                                              20;

No2.SCR_Active.Tag                           :=    'SCR11-222 '                                ;
No2.SCR_Active.Name                          :=    'No.2 G/E SCR Active '                      ;
No2.SCR_Active.Unit                          :=    ' '                                         ;
No2.SCR_Active.Typ                           :=    'DO '                                       ;
No2.SCR_Active.MoNo                          :=                                               4;
No2.SCR_Active.ChNo                          :=                                              18;(*No.2 G/E SCR Active                           Control unit to Yard                                     *)
No2.SCR_Active.SlNo                          :=                                              20;

No2.Dosing_Urea_Sol_VV.Tag                   :=    'ZV#03202 '                                 ;
No2.Dosing_Urea_Sol_VV.Name                  :=    'No.2 G/E Dosing urea Sol. VV '             ;
No2.Dosing_Urea_Sol_VV.Unit                  :=    ' '                                         ;
No2.Dosing_Urea_Sol_VV.Typ                   :=    'DO '                                       ;
No2.Dosing_Urea_Sol_VV.MoNo                  :=                                               4;
No2.Dosing_Urea_Sol_VV.ChNo                  :=                                              19;(*No.2 G/E Dosing urea Sol. VV                  Control unit to No.2 G/E Dosing unit                     *)
No2.Dosing_Urea_Sol_VV.SlNo                  :=                                              20;

No2.Dosing_Air_Sol_VV.Tag                    :=    'ZV#03200 '                                 ;
No2.Dosing_Air_Sol_VV.Name                   :=    'No.2 G/E Dosing air Sol. VV '              ;
No2.Dosing_Air_Sol_VV.Unit                   :=    ' '                                         ;
No2.Dosing_Air_Sol_VV.Typ                    :=    'DO '                                       ;
No2.Dosing_Air_Sol_VV.MoNo                   :=                                               4;
No2.Dosing_Air_Sol_VV.ChNo                   :=                                              20;(*No.2 G/E Dosing air Sol. VV                   Control unit to No.2 G/E Dosing unit                     *)
No2.Dosing_Air_Sol_VV.SlNo                   :=                                              20;

No2.Dosing_Purging_Sol_VV.Tag                :=    'ZV#03201 '                                 ;
No2.Dosing_Purging_Sol_VV.Name               :=    'No.2 G/E Dosing purging Sol. VV '          ;
No2.Dosing_Purging_Sol_VV.Unit               :=    ' '                                         ;
No2.Dosing_Purging_Sol_VV.Typ                :=    'DO '                                       ;
No2.Dosing_Purging_Sol_VV.MoNo               :=                                               4;
No2.Dosing_Purging_Sol_VV.ChNo               :=                                              21;(*No.2 G/E Dosing purging Sol. VV               Control unit to No.2 G/E Dosing unit                     *)
No2.Dosing_Purging_Sol_VV.SlNo               :=                                              20;

No2.Blower_No1_Sol_VV.Tag                    :=    'ZV#04201 '                                 ;
No2.Blower_No1_Sol_VV.Name                   :=    'No.2 G/E Soot blower #1 Sol. VV '          ;
No2.Blower_No1_Sol_VV.Unit                   :=    ' '                                         ;
No2.Blower_No1_Sol_VV.Typ                    :=    'DO '                                       ;
No2.Blower_No1_Sol_VV.MoNo                   :=                                               4;
No2.Blower_No1_Sol_VV.ChNo                   :=                                              22;(*No.2 G/E Soot blower #1 Sol. VV               Control unit to No.2 G/E Soot blower                     *)
No2.Blower_No1_Sol_VV.SlNo                   :=                                              20;

No2.Blower_No2_Sol_VV.Tag                    :=    'ZV#04202 '                                 ;
No2.Blower_No2_Sol_VV.Name                   :=    'No.2 G/E Soot blower #2 Sol. VV '          ;
No2.Blower_No2_Sol_VV.Unit                   :=    ' '                                         ;
No2.Blower_No2_Sol_VV.Typ                    :=    'DO '                                       ;
No2.Blower_No2_Sol_VV.MoNo                   :=                                               4;
No2.Blower_No2_Sol_VV.ChNo                   :=                                              23;(*No.2 G/E Soot blower #2 Sol. VV               Control unit to No.2 G/E Soot blower                     *)
No2.Blower_No2_Sol_VV.SlNo                   :=                                              20;

No2.Blower_No3_Sol_VV.Tag                    :=    'ZV#04203 '                                 ;
No2.Blower_No3_Sol_VV.Name                   :=    'No.2 G/E Soot blower #3 Sol. VV '          ;
No2.Blower_No3_Sol_VV.Unit                   :=    ' '                                         ;
No2.Blower_No3_Sol_VV.Typ                    :=    'DO '                                       ;
No2.Blower_No3_Sol_VV.MoNo                   :=                                               4;
No2.Blower_No3_Sol_VV.ChNo                   :=                                              24;(*No.2 G/E Soot blower #3 Sol. VV               Control unit to No.2 G/E Soot blower                     *)
No2.Blower_No3_Sol_VV.SlNo                   :=                                              20;

No2.Blower_No4_Sol_VV.Tag                    :=    'ZV#04204 '                                 ;
No2.Blower_No4_Sol_VV.Name                   :=    'No.2 G/E Soot blower #4 Sol. VV '          ;
No2.Blower_No4_Sol_VV.Unit                   :=    ' '                                         ;
No2.Blower_No4_Sol_VV.Typ                    :=    'DO '                                       ;
No2.Blower_No4_Sol_VV.MoNo                   :=                                               4;
No2.Blower_No4_Sol_VV.ChNo                   :=                                              25;(*No.2 G/E Soot blower #4 Sol. VV               Control unit to No.2 G/E Soot blower                     *)
No2.Blower_No4_Sol_VV.SlNo                   :=                                              20;

No2.Bypass_Sys_Ready.Tag                     :=    'BV11-202 '                                 ;
No2.Bypass_Sys_Ready.Name                    :=    'No.2 Bypass Sys. Ready '                   ;
No2.Bypass_Sys_Ready.Unit                    :=    ' '                                         ;
No2.Bypass_Sys_Ready.Typ                     :=    'DO '                                       ;
No2.Bypass_Sys_Ready.MoNo                    :=                                               4;
No2.Bypass_Sys_Ready.ChNo                    :=                                              26;(*No.2 Bypass Sys. Ready                        Control unit to Yard                                     *)
No2.Bypass_Sys_Ready.SlNo                    :=                                              20;

No2.Bypass_Sys_Active.Tag                    :=    'BV11-222 '                                 ;
No2.Bypass_Sys_Active.Name                   :=    'No.2 Bypass Sys. Active';
No2.Bypass_Sys_Active.Unit                   :=    ' '                                         ;
No2.Bypass_Sys_Active.Typ                    :=    'DO '                                       ;
No2.Bypass_Sys_Active.MoNo                   :=                                               4;
No2.Bypass_Sys_Active.ChNo                   :=                                              27;(*No.2 Bypass Sys. Active(All flow through SC   Control unit to Yard                                     *)
No2.Bypass_Sys_Active.SlNo                   :=                                              20;

No2.RSV_Open_Cmd.Tag                         :=    'XC113201-01 '                              ;
No2.RSV_Open_Cmd.Name                        :=    'No.2 RSV Setpoint '                        ;
No2.RSV_Open_Cmd.Unit                        :=    ' '                                         ;
No2.RSV_Open_Cmd.Typ                         :=    'DO '                                       ;
No2.RSV_Open_Cmd.MoNo                        :=                                               4;
No2.RSV_Open_Cmd.ChNo                        :=                                              28;(*No.2 RSV Setpoint                             Control unit to No.2 RSV                                 *)
No2.RSV_Open_Cmd.SlNo                        :=                                              20;

No2.RBV_Open_Cmd.Tag                         :=    'XC113202-01 '                              ;
No2.RBV_Open_Cmd.Name                        :=    'No.2 RBV Setpoint '                        ;
No2.RBV_Open_Cmd.Unit                        :=    ' '                                         ;
No2.RBV_Open_Cmd.Typ                         :=    'DO '                                       ;
No2.RBV_Open_Cmd.MoNo                        :=                                               4;
No2.RBV_Open_Cmd.ChNo                        :=                                              29;(*No.2 RBV Setpoint                             Control unit to No.2 RBV                                 *)
No2.RBV_Open_Cmd.SlNo                        :=                                              20;



No2.Engine_Load.Tag                          :=    'ENG10-402 '                                ;
No2.Engine_Load.Name                         :=    'No.2 G/E Load signal '                     ;
No2.Engine_Load.Unit                         :=    '% '                                        ;
No2.Engine_Load.Typ                          :=    'AI '                                       ;
No2.Engine_Load.MoNo                         :=                                               4;
No2.Engine_Load.ChNo                         :=                                               1;(*No.2 G/E Load signal                          Yard to Control unit                                     *)
No2.Engine_Load.SlNo                         :=                                              23;
No2.Engine_Load.LV                           :=                                               0;
No2.Engine_Load.HV                           :=                                             100;
No2.Engine_Load.ENA_SF                       :=                       TRUE                     ;
No2.Engine_Load.SCD                          :=                                               1;

No2.Dosing_Urea_Flowmeter.Tag                :=    'FT#03256 '                                 ;
No2.Dosing_Urea_Flowmeter.Name               :=    'No.2 G/E Dosing urea flowmeter '           ;
No2.Dosing_Urea_Flowmeter.Unit               :=    'l/h '                                      ;
No2.Dosing_Urea_Flowmeter.Typ                :=    'AI '                                       ;
No2.Dosing_Urea_Flowmeter.MoNo               :=                                               4;
No2.Dosing_Urea_Flowmeter.ChNo               :=                                               2;(*No.2 G/E Dosing urea flowmeter                No.2 G/E Dosing unit to Control unit                     *)
No2.Dosing_Urea_Flowmeter.SlNo               :=                                              23;
No2.Dosing_Urea_Flowmeter.LV                 :=                                               0;
No2.Dosing_Urea_Flowmeter.HV                 :=                                             120;
No2.Dosing_Urea_Flowmeter.VHH                :=                                             130;
No2.Dosing_Urea_Flowmeter.DLY_HH             :=                                              60;
No2.Dosing_Urea_Flowmeter.ENA_HH             :=                       TRUE                     ;
No2.Dosing_Urea_Flowmeter.VHI                :=                                             120;
No2.Dosing_Urea_Flowmeter.DLY_HI             :=                                              60;
No2.Dosing_Urea_Flowmeter.ENA_HI             :=                       TRUE                     ;
No2.Dosing_Urea_Flowmeter.VLO                :=                                              80;
No2.Dosing_Urea_Flowmeter.DLY_LO             :=                                              60;
No2.Dosing_Urea_Flowmeter.ENA_LO             :=                       TRUE                     ;
No2.Dosing_Urea_Flowmeter.VLL                :=                                              70;
No2.Dosing_Urea_Flowmeter.DLY_LL             :=                                              60;
No2.Dosing_Urea_Flowmeter.ENA_LL             :=                       TRUE                     ;
No2.Dosing_Urea_Flowmeter.ENA_SF             :=                       TRUE                     ;
No2.Dosing_Urea_Flowmeter.SCD                :=                                               1;

No2.Dosing_Air_Flowmeter.Tag                 :=    'FT#03251 '                                 ;
No2.Dosing_Air_Flowmeter.Name                :=    'No.2 G/E Dosing air flowmeter(Option) '    ;
No2.Dosing_Air_Flowmeter.Unit                :=    'l/h '                                      ;
No2.Dosing_Air_Flowmeter.Typ                 :=    'AI '                                       ;
No2.Dosing_Air_Flowmeter.MoNo                :=                                               4;
No2.Dosing_Air_Flowmeter.ChNo                :=                                               3;(*No.2 G/E Dosing air flowmeter(Option)         No.2 G/E Dosing unit to Control unit                     *)
No2.Dosing_Air_Flowmeter.SlNo                :=                                              23;
No2.Dosing_Air_Flowmeter.LV                  :=                                               0;
No2.Dosing_Air_Flowmeter.HV                  :=                                             100;
No2.Dosing_Air_Flowmeter.ENA_SF              :=                       TRUE                     ;
No2.Dosing_Air_Flowmeter.SCD                 :=                                               1;

No2.Nox_Concentration.Tag                    :=    'NT#09250-1 '                               ;
No2.Nox_Concentration.Name                   :=    'No.2 NOx concentration '                   ;
No2.Nox_Concentration.Unit                   :=    'ppm '                                      ;
No2.Nox_Concentration.Typ                    :=    'AI '                                       ;
No2.Nox_Concentration.MoNo                   :=                                               4;
No2.Nox_Concentration.ChNo                   :=                                               4;(*No.2 NOx concentration                        No.2 NOx analyzer to No.2 G/E Soot blower to Control uni *)
No2.Nox_Concentration.SlNo                   :=                                              23;
No2.Nox_Concentration.LV                     :=                                               0;
No2.Nox_Concentration.HV                     :=                                            2000;
No2.Nox_Concentration.VHH                :=                                             300;
No2.Nox_Concentration.VHI                :=                                             250;
No2.Nox_Concentration.VLO                :=                                             250;
No2.Nox_Concentration.VLL                :=                                             300;
No2.Nox_Concentration.DLY_HH             :=                                              300;
No2.Nox_Concentration.ENA_HH             :=                       TRUE                     ;
No2.Nox_Concentration.DLY_HI             :=                                              300;
No2.Nox_Concentration.ENA_HI             :=                       TRUE                     ;
No2.Nox_Concentration.DLY_LO             :=                                              300;
No2.Nox_Concentration.ENA_LO             :=                       TRUE                     ;
No2.Nox_Concentration.DLY_LL             :=                                              300;
No2.Nox_Concentration.ENA_LL             :=                       TRUE                     ;
No2.Nox_Concentration.ENA_SF             :=                       TRUE                     ;
No2.Nox_Concentration.SCD                :=                                               1;

No2.Dosing_Urea_Inlet_PT.Tag                 :=    'PT#03254 '                                 ;
No2.Dosing_Urea_Inlet_PT.Name                :=    'No.2 G/E Dosing  urea inlet PT '           ;
No2.Dosing_Urea_Inlet_PT.Unit                :=    'bar '                                      ;
No2.Dosing_Urea_Inlet_PT.Typ                 :=    'AI '                                       ;
No2.Dosing_Urea_Inlet_PT.MoNo                :=                                               4;
No2.Dosing_Urea_Inlet_PT.ChNo                :=                                               5;(*No.2 G/E Dosing  urea inlet PT                No.2 G/E Dosing unit to Control unit                     *)
No2.Dosing_Urea_Inlet_PT.SlNo                :=                                              23;
No2.Dosing_Urea_Inlet_PT.LV                  :=                                               0;
No2.Dosing_Urea_Inlet_PT.HV                  :=                                              16;
No2.Dosing_Urea_Inlet_PT.VLO                 :=                                               5;
No2.Dosing_Urea_Inlet_PT.DLY_LO              :=                                               5;
No2.Dosing_Urea_Inlet_PT.ENA_LO              :=                       TRUE                     ;
No2.Dosing_Urea_Inlet_PT.VLL                 :=                                               4;
No2.Dosing_Urea_Inlet_PT.DLY_LL              :=                                               5;
No2.Dosing_Urea_Inlet_PT.ENA_LL              :=                       TRUE                     ;
No2.Dosing_Urea_Inlet_PT.ENA_SF              :=                       TRUE                     ;
No2.Dosing_Urea_Inlet_PT.SCD                 :=                                               1;

No2.Dosing_Urea_Outlet_PT.Tag                :=    'PT#03257 '                                 ;
No2.Dosing_Urea_Outlet_PT.Name               :=    'No.2 G/E Dosing urea outlet PT '           ;
No2.Dosing_Urea_Outlet_PT.Unit               :=    'bar '                                      ;
No2.Dosing_Urea_Outlet_PT.Typ                :=    'AI '                                       ;
No2.Dosing_Urea_Outlet_PT.MoNo               :=                                               4;
No2.Dosing_Urea_Outlet_PT.ChNo               :=                                               6;(*No.2 G/E Dosing urea outlet PT                No.2 G/E Dosing unit to Control unit                     *)
No2.Dosing_Urea_Outlet_PT.SlNo               :=                                              23;
No2.Dosing_Urea_Outlet_PT.LV                 :=                                               0;
No2.Dosing_Urea_Outlet_PT.HV                 :=                                              16;
No2.Dosing_Urea_Outlet_PT.ENA_SF             :=                       TRUE                     ;
No2.Dosing_Urea_Outlet_PT.SCD                :=                                               1;

No2.Dosing_Air_Inlet_PT.Tag                  :=    'PT#03250 '                                 ;
No2.Dosing_Air_Inlet_PT.Name                 :=    'No.2 G/E Dosing air inlet PT '             ;
No2.Dosing_Air_Inlet_PT.Unit                 :=    'bar '                                      ;
No2.Dosing_Air_Inlet_PT.Typ                  :=    'AI '                                       ;
No2.Dosing_Air_Inlet_PT.MoNo                 :=                                               4;
No2.Dosing_Air_Inlet_PT.ChNo                 :=                                               7;(*No.2 G/E Dosing air inlet PT                  No.2 G/E Dosing unit to Control unit                     *)
No2.Dosing_Air_Inlet_PT.SlNo                 :=                                              23;
No2.Dosing_Air_Inlet_PT.LV                   :=                                               0;
No2.Dosing_Air_Inlet_PT.HV                   :=                                              16;
No2.Dosing_Air_Inlet_PT.VLO                  :=                                               4;
No2.Dosing_Air_Inlet_PT.DLY_LO               :=                                               5;
No2.Dosing_Air_Inlet_PT.ENA_LO               :=                       TRUE                     ;
No2.Dosing_Air_Inlet_PT.VLL                  :=                                             3.5;
No2.Dosing_Air_Inlet_PT.DLY_LL               :=                                               5;
No2.Dosing_Air_Inlet_PT.ENA_LL               :=                       TRUE                     ;
No2.Dosing_Air_Inlet_PT.ENA_SF               :=                       TRUE                     ;
No2.Dosing_Air_Inlet_PT.SCD                  :=                                               1;

No2.Dosing_Air_Outlet_PT.Tag                 :=    'PT#03252 '                                 ;
No2.Dosing_Air_Outlet_PT.Name                :=    'No.2 G/E Dosing air outlet PT '            ;
No2.Dosing_Air_Outlet_PT.Unit                :=    'bar '                                      ;
No2.Dosing_Air_Outlet_PT.Typ                 :=    'AI '                                       ;
No2.Dosing_Air_Outlet_PT.MoNo                :=                                               4;
No2.Dosing_Air_Outlet_PT.ChNo                :=                                               8;(*No.2 G/E Dosing air outlet PT                 No.2 G/E Dosing unit to Control unit                     *)
No2.Dosing_Air_Outlet_PT.SlNo                :=                                              23;
No2.Dosing_Air_Outlet_PT.LV                  :=                                               0;
No2.Dosing_Air_Outlet_PT.HV                  :=                                              16;
No2.Dosing_Air_Outlet_PT.VLO                 :=                                               3;
No2.Dosing_Air_Outlet_PT.DLY_LO              :=                                               2;
No2.Dosing_Air_Outlet_PT.ENA_LO              :=                       TRUE                     ;
No2.Dosing_Air_Outlet_PT.VLL                 :=                                             2.5;
No2.Dosing_Air_Outlet_PT.DLY_LL              :=                                               2;
No2.Dosing_Air_Outlet_PT.ENA_LL              :=                       TRUE                     ;
No2.Dosing_Air_Outlet_PT.ENA_SF              :=                       TRUE                     ;
No2.Dosing_Air_Outlet_PT.SCD                 :=                                               1;

No2.Chamber_Inlet_Temp.Tag                   :=    'TC#05250 '                                 ;
No2.Chamber_Inlet_Temp.Name                  :=    'No.2 G/E Chamber inlet TEMP '              ;
No2.Chamber_Inlet_Temp.Unit                  :=    'degC '                                      ;
No2.Chamber_Inlet_Temp.Typ                   :=    'AI '                                       ;
No2.Chamber_Inlet_Temp.MoNo                  :=                                               4;
No2.Chamber_Inlet_Temp.ChNo                  :=                                               9;(*No.2 G/E Chamber inlet TEMP                   No.2 G/E Chamber to No.2 G/E Soot blower to Control unit *)
No2.Chamber_Inlet_Temp.SlNo                  :=                                              23;
No2.Chamber_Inlet_Temp.LV                    :=                                               0;
No2.Chamber_Inlet_Temp.HV                    :=                                             600;
No2.Chamber_Inlet_Temp.VHH                   :=                                             420;
No2.Chamber_Inlet_Temp.DLY_HH                :=                                              30;
No2.Chamber_Inlet_Temp.ENA_HH                :=                       TRUE                     ;
No2.Chamber_Inlet_Temp.VHI                   :=                                             400;
No2.Chamber_Inlet_Temp.DLY_HI                :=                                              30;
No2.Chamber_Inlet_Temp.ENA_HI                :=                       TRUE                     ;
No2.Chamber_Inlet_Temp.VLO                   :=                                             290;
No2.Chamber_Inlet_Temp.DLY_LO                :=                                              30;
No2.Chamber_Inlet_Temp.ENA_LO                :=                       TRUE                     ;
No2.Chamber_Inlet_Temp.VLL                   :=                                             285;
No2.Chamber_Inlet_Temp.DLY_LL                :=                                              30;
No2.Chamber_Inlet_Temp.ENA_LL                :=                       TRUE                     ;
No2.Chamber_Inlet_Temp.ENA_SF                :=                       TRUE                     ;
No2.Chamber_Inlet_Temp.SCD                   :=                                               1;

No2.Chamber_Outlet_Temp.Tag                  :=    'TC#05251 '                                 ;
No2.Chamber_Outlet_Temp.Name                 :=    'No.2 G/E Chamber outlet TEMP '             ;
No2.Chamber_Outlet_Temp.Unit                 :=    'degC '                                      ;
No2.Chamber_Outlet_Temp.Typ                  :=    'AI '                                       ;
No2.Chamber_Outlet_Temp.MoNo                 :=                                               4;
No2.Chamber_Outlet_Temp.ChNo                 :=                                              10;(*No.2 G/E Chamber outlet TEMP                  No.2 G/E Chamber to No.2 G/E Soot blower to Control unit *)
No2.Chamber_Outlet_Temp.SlNo                 :=                                              23;
No2.Chamber_Outlet_Temp.LV                   :=                                               0;
No2.Chamber_Outlet_Temp.HV                   :=                                             600;
No2.Chamber_Outlet_Temp.VHH                  :=                                             420;
No2.Chamber_Outlet_Temp.DLY_HH               :=                                              30;
No2.Chamber_Outlet_Temp.ENA_HH               :=                       TRUE                     ;
No2.Chamber_Outlet_Temp.VHI                  :=                                             400;
No2.Chamber_Outlet_Temp.DLY_HI               :=                                              30;
No2.Chamber_Outlet_Temp.ENA_HI               :=                       TRUE                     ;
No2.Chamber_Outlet_Temp.VLO                  :=                                             290;
No2.Chamber_Outlet_Temp.DLY_LO               :=                                              30;
No2.Chamber_Outlet_Temp.ENA_LO               :=                       TRUE                     ;
No2.Chamber_Outlet_Temp.VLL                  :=                                             285;
No2.Chamber_Outlet_Temp.DLY_LL               :=                                              30;
No2.Chamber_Outlet_Temp.ENA_LL               :=                       TRUE                     ;
No2.Chamber_Outlet_Temp.ENA_SF               :=                       TRUE                     ;
No2.Chamber_Outlet_Temp.SCD                  :=                                               1;

No2.Blower_Air_Inlet_PT.Tag                  :=    'PT#04251 '                                 ;
No2.Blower_Air_Inlet_PT.Name                 :=    'No.2 G/E Soot blower air inlet PT '        ;
No2.Blower_Air_Inlet_PT.Unit                 :=    'bar '                                      ;
No2.Blower_Air_Inlet_PT.Typ                  :=    'AI '                                       ;
No2.Blower_Air_Inlet_PT.MoNo                 :=                                               4;
No2.Blower_Air_Inlet_PT.ChNo                 :=                                              11;(*No.2 G/E Soot blower air inlet PT             No.2 G/E Soot blower to Control unit                     *)
No2.Blower_Air_Inlet_PT.SlNo                 :=                                              23;
No2.Blower_Air_Inlet_PT.LV                   :=                                               0;
No2.Blower_Air_Inlet_PT.HV                   :=                                              16;
No2.Blower_Air_Inlet_PT.VLO                  :=                                               2;
No2.Blower_Air_Inlet_PT.DLY_LO               :=                                               2;
No2.Blower_Air_Inlet_PT.ENA_LO               :=                       TRUE                     ;
No2.Blower_Air_Inlet_PT.VLL                  :=                                               1;
No2.Blower_Air_Inlet_PT.DLY_LL               :=                                               2;
No2.Blower_Air_Inlet_PT.ENA_LL               :=                       TRUE                     ;
No2.Blower_Air_Inlet_PT.ENA_SF               :=                       TRUE                     ;
No2.Blower_Air_Inlet_PT.SCD                  :=                                               1;

No2.Chamber_PDT.Tag                          :=    'PDT#04250 '                                ;
No2.Chamber_PDT.Name                         :=    'No.2 G/E Chamber PDT '                     ;
No2.Chamber_PDT.Unit                         :=    'mbar '                                     ;
No2.Chamber_PDT.Typ                          :=    'AI '                                       ;
No2.Chamber_PDT.MoNo                         :=                                               4;
No2.Chamber_PDT.ChNo                         :=                                              12;(*No.2 G/E Chamber PDT                          No.2 G/E Soot blower to Control unit                     *)
No2.Chamber_PDT.SlNo                         :=                                              23;
No2.Chamber_PDT.LV                           :=                                               0;
No2.Chamber_PDT.HV                           :=                                             100;
No2.Chamber_PDT.VHH                          :=                                              15;
No2.Chamber_PDT.DLY_HH                       :=                                               2;
No2.Chamber_PDT.ENA_HH                       :=                       TRUE                     ;
No2.Chamber_PDT.VHI                          :=                                              10;
No2.Chamber_PDT.DLY_HI                       :=                                               2;
No2.Chamber_PDT.ENA_HI                       :=                       TRUE                     ;
No2.Chamber_PDT.VLO                          :=                                             0.5;
No2.Chamber_PDT.DLY_LO                       :=                                               300;
No2.Chamber_PDT.ENA_LO                       :=                       TRUE                     ;
No2.Chamber_PDT.ENA_SF                       :=                       TRUE                     ;
No2.Chamber_PDT.SCD                          :=                                               1;

No2.RBV_PDT.Tag                              :=    'PDT113250 '                                ;
No2.RBV_PDT.Name                             :=    'No.2 RBV PDT '                             ;
No2.RBV_PDT.Unit                             :=    'mbar '                                     ;
No2.RBV_PDT.Typ                              :=    'AI '                                       ;
No2.RBV_PDT.MoNo                             :=                                               4;
No2.RBV_PDT.ChNo                             :=                                              13;(*No.2 RBV PDT                                  No.2 RBV to Control unit                                 *)
No2.RBV_PDT.SlNo                             :=                                              23;
No2.RBV_PDT.LV                               :=                                               0;
No2.RBV_PDT.HV                               :=                                             100;
No2.RBV_PDT.VHH                              :=                                              20;
No2.RBV_PDT.DLY_HH                           :=                                              30;
No2.RBV_PDT.ENA_HH                           :=                       TRUE                     ;
No2.RBV_PDT.VHI                              :=                                              17;
No2.RBV_PDT.DLY_HI                           :=                                              30;
No2.RBV_PDT.ENA_HI                           :=                       TRUE                     ;
No2.RBV_PDT.ENA_SF                           :=                       TRUE                     ;
No2.RBV_PDT.SCD                              :=                                               1;

No2.Reducing_Agent_Setpoint.MoNo                 :=    4;
No2.Reducing_Agent_Setpoint.SlNo                 :=    23;
No2.Reducing_Agent_Setpoint.ChNo                 :=    16;
No2.Reducing_Agent_Setpoint.Tag                  :=    '-'                                 ;
No2.Reducing_Agent_Setpoint.Name                 :=    'No.2 G/E Reducing Agent Setpoint '             ;
No2.Reducing_Agent_Setpoint.Unit                 :=    'l/h  '                                      ;
No2.Reducing_Agent_Setpoint.Typ                  :=    'AI '                                       ;
No2.Reducing_Agent_Setpoint.LV                   :=    0;
No2.Reducing_Agent_Setpoint.HV                   :=    120;
No2.Reducing_Agent_Setpoint.ENA_SF               :=    FALSE                     ;
No2.Reducing_Agent_Setpoint.SCD                  :=    1;

No2.Dosing_Control_VV.MoNo                   :=                                               4;
No2.Dosing_Control_VV.SlNo                   :=                                              23;
No2.Dosing_Control_VV.ChNo                   :=                                              17;(*No.2 G/E Dosing urea control VV               Control unit to No.2 G/E Dosing unit                     *)
No2.Dosing_Control_VV.Tag                    :=    'XC#03203 '                                 ;
No2.Dosing_Control_VV.Name                   :=    'No.2 G/E Dosing urea control VV '          ;
No2.Dosing_Control_VV.Unit                   :=    '% '                                        ;
No2.Dosing_Control_VV.Typ                    :=    'AO '                                       ;
No2.Dosing_Control_VV.LV                     :=                                               0;
No2.Dosing_Control_VV.HV                     :=                                             100;
No2.Dosing_Control_VV.SCD                    :=                                               1;

No2.Nox_Con_Out.MoNo                         :=                                               4;
No2.Nox_Con_Out.SlNo                         :=                                              23;
No2.Nox_Con_Out.ChNo                         :=                                              18;(*No.2 NOx con.                                 Control unit to Yard                                     *)
No2.Nox_Con_Out.Tag                          :=    'NOx11-402 '                                ;
No2.Nox_Con_Out.Name                         :=    'No.2 NOx con. '                            ;
No2.Nox_Con_Out.Unit                         :=    'ppm '                                      ;
No2.Nox_Con_Out.Typ                          :=    'AO '                                       ;
No2.Nox_Con_Out.LV                           :=                                               0;
No2.Nox_Con_Out.HV                           :=                                            2000;
No2.Nox_Con_Out.SCD                          :=                                               1;

No2.Dosing_Urea_Flowmeter_to_AMS.MoNo               :=                                               4;
No2.Dosing_Urea_Flowmeter_to_AMS.SlNo               :=                                              23;
No2.Dosing_Urea_Flowmeter_to_AMS.ChNo               :=                                              19;(*No.1 G/E Dosing urea flowmeter                Control unit to Yard                                     *)
No2.Dosing_Urea_Flowmeter_to_AMS.Tag                :=    'FM12-402'                                         ;
No2.Dosing_Urea_Flowmeter_to_AMS.Name               :=    'No.2 G/E Dosing urea flowmeter '           ;
No2.Dosing_Urea_Flowmeter_to_AMS.Unit               :=    'l/h '                                      ;
No2.Dosing_Urea_Flowmeter_to_AMS.Typ                :=    'AO '                                       ;
No2.Dosing_Urea_Flowmeter_to_AMS.LV                 :=                                               0;
No2.Dosing_Urea_Flowmeter_to_AMS.HV                 :=                                             120;
No2.Dosing_Urea_Flowmeter_to_AMS.SCD                :=                                               1;

No2.Reducing_Agent_Feedback.MoNo:=    	4	;
No2.Reducing_Agent_Feedback.SlNo:=    	23	;
No2.Reducing_Agent_Feedback.ChNo:=    	32	;	(* 	Reducing Agent Setpoint	    		 *)
No2.Reducing_Agent_Feedback.ENA_SF:=    FALSE	;
No2.Reducing_Agent_Feedback.HV	:=    	120	; (*1200	;3024s , 330; 131010s  *)
No2.Reducing_Agent_Feedback.LV	:=    	0	;
No2.Reducing_Agent_Feedback.Name:=    	 'Reducing Agent Feedback '	;
No2.Reducing_Agent_Feedback.SCD	:=    	1	;
No2.Reducing_Agent_Feedback.Tag	:=    	 '- '	;
No2.Reducing_Agent_Feedback.Typ	:=    	 'AO '	;
No2.Reducing_Agent_Feedback.Unit:=    	 'l/h '	;
END_PROGRAM