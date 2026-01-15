PROGRAM FirstLoadIOSettings_GE_4
(* $Id: FirstLoadIOSettings.pou 2018-02-12 $
$ Only run one time at program start process   $
Description: Initialize IO parameters information; range and description *)
VAR

END_VAR

No4.Engine_Running.Tag                       :=    'ENG10-204 '                                ;
No4.Engine_Running.Name                      :=    'No.4 G/E Run signal '                      ;
No4.Engine_Running.Unit                      :=    ' '                                         ;
No4.Engine_Running.Typ                       :=    'DI '                                       ;
No4.Engine_Running.MoNo                      :=                                               2;
No4.Engine_Running.ChNo                      :=                                              17;(*No.4 G/E Run signal                           Yard to Control unit                                     *)
No4.Engine_Running.SlNo                      :=                                              19;

No4.SCR_Allowed_Start.Tag                    :=    'SCR10-214 '                                ;
No4.SCR_Allowed_Start.Name                   :=    'No.4 G/E SCR Allowed(Start) '              ;
No4.SCR_Allowed_Start.Unit                   :=    ' '                                         ;
No4.SCR_Allowed_Start.Typ                    :=    'DI '                                       ;
No4.SCR_Allowed_Start.MoNo                   :=                                               2;
No4.SCR_Allowed_Start.ChNo                   :=                                              18;(*No.4 G/E SCR Allowed(Start)                   Yard to Control unit                                     *)
No4.SCR_Allowed_Start.SlNo                   :=                                              19;

No4.SCR_Allowed_Stop.Tag                     :=    'SCR10-224 '                                ;
No4.SCR_Allowed_Stop.Name                    :=    'No.4 G/E SCR Allowed(Stop) '               ;
No4.SCR_Allowed_Stop.Unit                    :=    ' '                                         ;
No4.SCR_Allowed_Stop.Typ                     :=    'DI '                                       ;
No4.SCR_Allowed_Stop.MoNo                    :=                                               2;
No4.SCR_Allowed_Stop.ChNo                    :=                                              19;(*No.4 G/E SCR Allowed(Stop)                    Yard to Control unit                                     *)
No4.SCR_Allowed_Stop.SlNo                    :=                                              19;

No4.SCR_Remote_Mode.Tag                      :=    'SCR00-204 '                                ;
No4.SCR_Remote_Mode.Name                     :=    'No.4 G/E SCR Remote mode '                 ;
No4.SCR_Remote_Mode.Unit                     :=    ' '                                         ;
No4.SCR_Remote_Mode.Typ                      :=    'DI '                                       ;
No4.SCR_Remote_Mode.MoNo                     :=                                               2;
No4.SCR_Remote_Mode.ChNo                     :=                                              20;(*No.4 G/E SCR Remote mode                      Front door to IO module                                  *)
No4.SCR_Remote_Mode.SlNo                     :=                                              19;

No4.Nox_Common_Alarm.Tag                     :=    'NT#09450-2 '                               ;
No4.Nox_Common_Alarm.Name                    :=    'No.4 NOx common Alarm '                    ;
No4.Nox_Common_Alarm.Unit                    :=    ' '                                         ;
No4.Nox_Common_Alarm.Typ                     :=    'DI '                                       ;
No4.Nox_Common_Alarm.MoNo                    :=                                               2;
No4.Nox_Common_Alarm.ChNo                    :=                                              21;(*No.4 NOx common Alarm                         No.4 NOx analyzer to No.4 G/E Soot blower to Control uni *)
No4.Nox_Common_Alarm.SlNo                    :=                                              19;

No4.Engage_SCR.Tag                           :=    'BV10-214 '                                 ;
No4.Engage_SCR.Name                          :=    'No.4 All flow through SCR(Engage SCR) '    ;
No4.Engage_SCR.Unit                          :=    ' '                                         ;
No4.Engage_SCR.Typ                           :=    'DI '                                       ;
No4.Engage_SCR.MoNo                          :=                                               2;
No4.Engage_SCR.ChNo                          :=                                              22;(*No.4 All flow through SCR(Engage SCR)         Yard to Control unit                                     *)
No4.Engage_SCR.SlNo                          :=                                              19;

No4.Bypass_Remote_Mode.Tag                   :=    'BV00-204 '                                 ;
No4.Bypass_Remote_Mode.Name                  :=    'No.4 Bypass Remote mode '        ;
No4.Bypass_Remote_Mode.Unit                  :=    ' '                                         ;
No4.Bypass_Remote_Mode.Typ                   :=    'DI '                                       ;
No4.Bypass_Remote_Mode.MoNo                  :=                                               2;
No4.Bypass_Remote_Mode.ChNo                  :=                                              23;(*No.4 Bypass Remote mode()             Front door to IO module                                  *)
No4.Bypass_Remote_Mode.SlNo                  :=                                              19;

No4.RSV_Open.Tag                             :=    'XC113401-02 '                              ;
No4.RSV_Open.Name                            :=    'No.4 RSV Feedback (Open) '                 ;
No4.RSV_Open.Unit                            :=    ' '                                         ;
No4.RSV_Open.Typ                             :=    'DI '                                       ;
No4.RSV_Open.MoNo                            :=                                               2;
No4.RSV_Open.ChNo                            :=                                              24;(*No.4 RSV Feedback (Open)                      No.4 RSV to Control unit                                 *)
No4.RSV_Open.SlNo                            :=                                              19;

No4.RSV_Close.Tag                            :=    'XC113401-03 '                              ;
No4.RSV_Close.Name                           :=    'No.4 RSV Feedback (Close) '                ;
No4.RSV_Close.Unit                           :=    ' '                                         ;
No4.RSV_Close.Typ                            :=    'DI '                                       ;
No4.RSV_Close.MoNo                           :=                                               2;
No4.RSV_Close.ChNo                           :=                                              25;(*No.4 RSV Feedback (Close)                     No.4 RSV to Control unit                                 *)
No4.RSV_Close.SlNo                           :=                                              19;

No4.RBV_Open.Tag                             :=    'XC113402-02 '                              ;
No4.RBV_Open.Name                            :=    'No.4 RBV Feedback (Open) '                 ;
No4.RBV_Open.Unit                            :=    ' '                                         ;
No4.RBV_Open.Typ                             :=    'DI '                                       ;
No4.RBV_Open.MoNo                            :=                                               2;
No4.RBV_Open.ChNo                            :=                                              26;(*No.4 RBV Feedback (Open)                      No.4 RBV to Control unit                                 *)
No4.RBV_Open.SlNo                            :=                                              19;

No4.RBV_Close.Tag                            :=    'XC113402-03 '                              ;
No4.RBV_Close.Name                           :=    'No.4 RBV Feedback (Close) '                ;
No4.RBV_Close.Unit                           :=    ' '                                         ;
No4.RBV_Close.Typ                            :=    'DI '                                       ;
No4.RBV_Close.MoNo                           :=                                               2;
No4.RBV_Close.ChNo                           :=                                              27;(*No.4 RBV Feedback (Close)                     No.4 RBV to Control unit                                 *)
No4.RBV_Close.SlNo                           :=                                              19;



(*module 2 slot 21 15,16 ch spare*)
No4.SCR_Ready.Tag                            :=    'SCR11-204 '                                ;
No4.SCR_Ready.Name                           :=    'No.4 G/E SCR Ready '                       ;
No4.SCR_Ready.Unit                           :=    ' '                                         ;
No4.SCR_Ready.Typ                            :=    'DO '                                       ;
No4.SCR_Ready.MoNo                           :=                                               2;
No4.SCR_Ready.ChNo                           :=                                              17;(*No.4 G/E SCR Ready                            Control unit to Yard                                     *)
No4.SCR_Ready.SlNo                           :=                                              21;

No4.SCR_Active.Tag                           :=    'SCR11-224 '                                ;
No4.SCR_Active.Name                          :=    'No.4 G/E SCR Active '                      ;
No4.SCR_Active.Unit                          :=    ' '                                         ;
No4.SCR_Active.Typ                           :=    'DO '                                       ;
No4.SCR_Active.MoNo                          :=                                               2;
No4.SCR_Active.ChNo                          :=                                              18;(*No.4 G/E SCR Active                           Control unit to Yard                                     *)
No4.SCR_Active.SlNo                          :=                                              21;

No4.Dosing_Urea_Sol_VV.Tag                   :=    'ZV#03402 '                                 ;
No4.Dosing_Urea_Sol_VV.Name                  :=    'No.4 G/E Dosing urea Sol. VV '             ;
No4.Dosing_Urea_Sol_VV.Unit                  :=    ' '                                         ;
No4.Dosing_Urea_Sol_VV.Typ                   :=    'DO '                                       ;
No4.Dosing_Urea_Sol_VV.MoNo                  :=                                               2;
No4.Dosing_Urea_Sol_VV.ChNo                  :=                                              19;(*No.4 G/E Dosing urea Sol. VV                  Control unit to No.4 G/E Dosing unit                     *)
No4.Dosing_Urea_Sol_VV.SlNo                  :=                                              21;

No4.Dosing_Air_Sol_VV.Tag                    :=    'ZV#03400 '                                 ;
No4.Dosing_Air_Sol_VV.Name                   :=    'No.4 G/E Dosing air Sol. VV '              ;
No4.Dosing_Air_Sol_VV.Unit                   :=    ' '                                         ;
No4.Dosing_Air_Sol_VV.Typ                    :=    'DO '                                       ;
No4.Dosing_Air_Sol_VV.MoNo                   :=                                               2;
No4.Dosing_Air_Sol_VV.ChNo                   :=                                              20;(*No.4 G/E Dosing air Sol. VV                   Control unit to No.4 G/E Dosing unit                     *)
No4.Dosing_Air_Sol_VV.SlNo                   :=                                              21;

No4.Dosing_Purging_Sol_VV.Tag                :=    'ZV#03401 '                                 ;
No4.Dosing_Purging_Sol_VV.Name               :=    'No.4 G/E Dosing purging Sol. VV '          ;
No4.Dosing_Purging_Sol_VV.Unit               :=    ' '                                         ;
No4.Dosing_Purging_Sol_VV.Typ                :=    'DO '                                       ;
No4.Dosing_Purging_Sol_VV.MoNo               :=                                               2;
No4.Dosing_Purging_Sol_VV.ChNo               :=                                              21;(*No.4 G/E Dosing purging Sol. VV               Control unit to No.4 G/E Dosing unit                     *)
No4.Dosing_Purging_Sol_VV.SlNo               :=                                              21;

No4.Blower_No1_Sol_VV.Tag                    :=    'ZV#04401 '                                 ;
No4.Blower_No1_Sol_VV.Name                   :=    'No.4 G/E Soot blower #1 Sol. VV '          ;
No4.Blower_No1_Sol_VV.Unit                   :=    ' '                                         ;
No4.Blower_No1_Sol_VV.Typ                    :=    'DO '                                       ;
No4.Blower_No1_Sol_VV.MoNo                   :=                                               2;
No4.Blower_No1_Sol_VV.ChNo                   :=                                              22;(*No.4 G/E Soot blower #1 Sol. VV               Control unit to No.4 G/E Soot blower                     *)
No4.Blower_No1_Sol_VV.SlNo                   :=                                              21;

No4.Blower_No2_Sol_VV.Tag                    :=    'ZV#04402 '                                 ;
No4.Blower_No2_Sol_VV.Name                   :=    'No.4 G/E Soot blower #2 Sol. VV '          ;
No4.Blower_No2_Sol_VV.Unit                   :=    ' '                                         ;
No4.Blower_No2_Sol_VV.Typ                    :=    'DO '                                       ;
No4.Blower_No2_Sol_VV.MoNo                   :=                                               2;
No4.Blower_No2_Sol_VV.ChNo                   :=                                              23;(*No.4 G/E Soot blower #2 Sol. VV               Control unit to No.4 G/E Soot blower                     *)
No4.Blower_No2_Sol_VV.SlNo                   :=                                              21;

No4.Blower_No3_Sol_VV.Tag                    :=    'ZV#04403 '                                 ;
No4.Blower_No3_Sol_VV.Name                   :=    'No.4 G/E Soot blower #3 Sol. VV '          ;
No4.Blower_No3_Sol_VV.Unit                   :=    ' '                                         ;
No4.Blower_No3_Sol_VV.Typ                    :=    'DO '                                       ;
No4.Blower_No3_Sol_VV.MoNo                   :=                                               2;
No4.Blower_No3_Sol_VV.ChNo                   :=                                              24;(*No.4 G/E Soot blower #3 Sol. VV               Control unit to No.4 G/E Soot blower                     *)
No4.Blower_No3_Sol_VV.SlNo                   :=                                              21;

No4.Blower_No4_Sol_VV.Tag                    :=    'ZV#04404 '                                 ;
No4.Blower_No4_Sol_VV.Name                   :=    'No.4 G/E Soot blower #4 Sol. VV '          ;
No4.Blower_No4_Sol_VV.Unit                   :=    ' '                                         ;
No4.Blower_No4_Sol_VV.Typ                    :=    'DO '                                       ;
No4.Blower_No4_Sol_VV.MoNo                   :=                                               2;
No4.Blower_No4_Sol_VV.ChNo                   :=                                              25;(*No.4 G/E Soot blower #4 Sol. VV               Control unit to No.4 G/E Soot blower                     *)
No4.Blower_No4_Sol_VV.SlNo                   :=                                              21;

No4.Bypass_Sys_Ready.Tag                     :=    'BV11-204 '                                 ;
No4.Bypass_Sys_Ready.Name                    :=    'No.4 Bypass Sys. Ready '                   ;
No4.Bypass_Sys_Ready.Unit                    :=    ' '                                         ;
No4.Bypass_Sys_Ready.Typ                     :=    'DO '                                       ;
No4.Bypass_Sys_Ready.MoNo                    :=                                               2;
No4.Bypass_Sys_Ready.ChNo                    :=                                              26;(*No.4 Bypass Sys. Ready                        Control unit to Yard                                     *)
No4.Bypass_Sys_Ready.SlNo                    :=                                              21;

No4.Bypass_Sys_Active.Tag                    :=    'BV11-224 '                                 ;
No4.Bypass_Sys_Active.Name                   :=    'No.4 Bypass Sys. Active';
No4.Bypass_Sys_Active.Unit                   :=    ' '                                         ;
No4.Bypass_Sys_Active.Typ                    :=    'DO '                                       ;
No4.Bypass_Sys_Active.MoNo                   :=                                               2;
No4.Bypass_Sys_Active.ChNo                   :=                                              27;(*No.4 Bypass Sys. Active(All flow through SC   Control unit to Yard                                     *)
No4.Bypass_Sys_Active.SlNo                   :=                                              21;

No4.RSV_Open_Cmd.Tag                         :=    'XC113401-01 '                              ;
No4.RSV_Open_Cmd.Name                        :=    'No.4 RSV Setpoint '                        ;
No4.RSV_Open_Cmd.Unit                        :=    ' '                                         ;
No4.RSV_Open_Cmd.Typ                         :=    'DO '                                       ;
No4.RSV_Open_Cmd.MoNo                        :=                                               2;
No4.RSV_Open_Cmd.ChNo                        :=                                              28;(*No.4 RSV Setpoint                             Control unit to No.4 RSV                                 *)
No4.RSV_Open_Cmd.SlNo                        :=                                              21;

No4.RBV_Open_Cmd.Tag                         :=    'XC113402-01 '                              ;
No4.RBV_Open_Cmd.Name                        :=    'No.4 RBV Setpoint '                        ;
No4.RBV_Open_Cmd.Unit                        :=    ' '                                         ;
No4.RBV_Open_Cmd.Typ                         :=    'DO '                                       ;
No4.RBV_Open_Cmd.MoNo                        :=                                               2;
No4.RBV_Open_Cmd.ChNo                        :=                                              29;(*No.4 RBV Setpoint                             Control unit to No.4 RBV                                 *)
No4.RBV_Open_Cmd.SlNo                        :=                                              21;


No4.Engine_Load.Tag                          :=    'ENG10-404 '                                ;
No4.Engine_Load.Name                         :=    'No.4 G/E Load signal '                     ;
No4.Engine_Load.Unit                         :=    '% '                                        ;
No4.Engine_Load.Typ                          :=    'AI '                                       ;
No4.Engine_Load.MoNo                         :=                                               4;
No4.Engine_Load.ChNo                         :=                                               1;(*No.4 G/E Load signal                          Yard to Control unit                                     *)
No4.Engine_Load.SlNo                         :=                                              25;
No4.Engine_Load.LV                           :=                                               0;
No4.Engine_Load.HV                           :=                                             100;
No4.Engine_Load.ENA_SF                       :=                       TRUE                     ;
No4.Engine_Load.SCD                          :=                                               1;

No4.Dosing_Urea_Flowmeter.Tag                :=    'FT#03456 '                                 ;
No4.Dosing_Urea_Flowmeter.Name               :=    'No.4 G/E Dosing urea flowmeter '           ;
No4.Dosing_Urea_Flowmeter.Unit               :=    'l/h '                                      ;
No4.Dosing_Urea_Flowmeter.Typ                :=    'AI '                                       ;
No4.Dosing_Urea_Flowmeter.MoNo               :=                                               4;
No4.Dosing_Urea_Flowmeter.ChNo               :=                                               2;(*No.4 G/E Dosing urea flowmeter                No.4 G/E Dosing unit to Control unit                     *)
No4.Dosing_Urea_Flowmeter.SlNo               :=                                              25;
No4.Dosing_Urea_Flowmeter.LV                 :=                                               0;
No4.Dosing_Urea_Flowmeter.HV                 :=                                             60;
No4.Dosing_Urea_Flowmeter.VHH                :=                                             130;
No4.Dosing_Urea_Flowmeter.DLY_HH             :=                                              60;
No4.Dosing_Urea_Flowmeter.ENA_HH             :=                       TRUE                     ;
No4.Dosing_Urea_Flowmeter.VHI                :=                                             120;
No4.Dosing_Urea_Flowmeter.DLY_HI             :=                                              60;
No4.Dosing_Urea_Flowmeter.ENA_HI             :=                       TRUE                     ;
No4.Dosing_Urea_Flowmeter.VLO                :=                                              80;
No4.Dosing_Urea_Flowmeter.DLY_LO             :=                                              60;
No4.Dosing_Urea_Flowmeter.ENA_LO             :=                       TRUE                     ;
No4.Dosing_Urea_Flowmeter.VLL                :=                                              70;
No4.Dosing_Urea_Flowmeter.DLY_LL             :=                                              60;
No4.Dosing_Urea_Flowmeter.ENA_LL             :=                       TRUE                     ;
No4.Dosing_Urea_Flowmeter.ENA_SF             :=                       TRUE                     ;
No4.Dosing_Urea_Flowmeter.SCD                :=                                               1;

No4.Dosing_Air_Flowmeter.Tag                 :=    'FT#03451 '                                 ;
No4.Dosing_Air_Flowmeter.Name                :=    'No.4 G/E Dosing air flowmeter(Option) '    ;
No4.Dosing_Air_Flowmeter.Unit                :=    'l/h '                                      ;
No4.Dosing_Air_Flowmeter.Typ                 :=    'AI '                                       ;
No4.Dosing_Air_Flowmeter.MoNo                :=                                               4;
No4.Dosing_Air_Flowmeter.ChNo                :=                                               3;(*No.4 G/E Dosing air flowmeter(Option)         No.4 G/E Dosing unit to Control unit                     *)
No4.Dosing_Air_Flowmeter.SlNo                :=                                              25;
No4.Dosing_Air_Flowmeter.LV                  :=                                               0;
No4.Dosing_Air_Flowmeter.HV                  :=                                             100;
No4.Dosing_Air_Flowmeter.ENA_SF              :=                       TRUE                     ;
No4.Dosing_Air_Flowmeter.SCD                 :=                                               1;

No4.Nox_Concentration.Tag                    :=    'NT#09450-1 '                               ;
No4.Nox_Concentration.Name                   :=    'No.4 NOx concentration '                   ;
No4.Nox_Concentration.Unit                   :=    'ppm '                                      ;
No4.Nox_Concentration.Typ                    :=    'AI '                                       ;
No4.Nox_Concentration.MoNo                   :=                                               4;
No4.Nox_Concentration.ChNo                   :=                                               4;(*No.4 NOx concentration                        No.4 NOx analyzer to No.4 G/E Soot blower to Control uni *)
No4.Nox_Concentration.SlNo                   :=                                              25;
No4.Nox_Concentration.LV                     :=                                               0;
No4.Nox_Concentration.HV                     :=                                            2000;
No4.Nox_Concentration.VHH                :=                                             300;
No4.Nox_Concentration.VHI                :=                                             250;
No4.Nox_Concentration.VLO                :=                                             250;
No4.Nox_Concentration.VLL                :=                                             300;
No4.Nox_Concentration.DLY_HH             :=                                              300;
No4.Nox_Concentration.ENA_HH             :=                       TRUE                     ;
No4.Nox_Concentration.DLY_HI             :=                                              300;
No4.Nox_Concentration.ENA_HI             :=                       TRUE                     ;
No4.Nox_Concentration.DLY_LO             :=                                              300;
No4.Nox_Concentration.ENA_LO             :=                       TRUE                     ;
No4.Nox_Concentration.DLY_LL             :=                                              300;
No4.Nox_Concentration.ENA_LL             :=                       TRUE                     ;
No4.Nox_Concentration.ENA_SF             :=                       TRUE                     ;
No4.Nox_Concentration.SCD                :=                                               1;

No4.Dosing_Urea_Inlet_PT.Tag                 :=    'PT#03454 '                                 ;
No4.Dosing_Urea_Inlet_PT.Name                :=    'No.4 G/E Dosing  urea inlet PT '           ;
No4.Dosing_Urea_Inlet_PT.Unit                :=    'bar '                                      ;
No4.Dosing_Urea_Inlet_PT.Typ                 :=    'AI '                                       ;
No4.Dosing_Urea_Inlet_PT.MoNo                :=                                               4;
No4.Dosing_Urea_Inlet_PT.ChNo                :=                                               5;(*No.4 G/E Dosing  urea inlet PT                No.4 G/E Dosing unit to Control unit                     *)
No4.Dosing_Urea_Inlet_PT.SlNo                :=                                              25;
No4.Dosing_Urea_Inlet_PT.LV                  :=                                               0;
No4.Dosing_Urea_Inlet_PT.HV                  :=                                              16;
No4.Dosing_Urea_Inlet_PT.VLO                 :=                                               5;
No4.Dosing_Urea_Inlet_PT.DLY_LO              :=                                               5;
No4.Dosing_Urea_Inlet_PT.ENA_LO              :=                       TRUE                     ;
No4.Dosing_Urea_Inlet_PT.VLL                 :=                                               4;
No4.Dosing_Urea_Inlet_PT.DLY_LL              :=                                               5;
No4.Dosing_Urea_Inlet_PT.ENA_LL              :=                       TRUE                     ;
No4.Dosing_Urea_Inlet_PT.ENA_SF              :=                       TRUE                     ;
No4.Dosing_Urea_Inlet_PT.SCD                 :=                                               1;

No4.Dosing_Urea_Outlet_PT.Tag                :=    'PT#03457 '                                 ;
No4.Dosing_Urea_Outlet_PT.Name               :=    'No.4 G/E Dosing urea outlet PT '           ;
No4.Dosing_Urea_Outlet_PT.Unit               :=    'bar '                                      ;
No4.Dosing_Urea_Outlet_PT.Typ                :=    'AI '                                       ;
No4.Dosing_Urea_Outlet_PT.MoNo               :=                                               4;
No4.Dosing_Urea_Outlet_PT.ChNo               :=                                               6;(*No.4 G/E Dosing urea outlet PT                No.4 G/E Dosing unit to Control unit                     *)
No4.Dosing_Urea_Outlet_PT.SlNo               :=                                              25;
No4.Dosing_Urea_Outlet_PT.LV                 :=                                               0;
No4.Dosing_Urea_Outlet_PT.HV                 :=                                              16;
No4.Dosing_Urea_Outlet_PT.ENA_SF             :=                       TRUE                     ;
No4.Dosing_Urea_Outlet_PT.SCD                :=                                               1;

No4.Dosing_Air_Inlet_PT.Tag                  :=    'PT#03450 '                                 ;
No4.Dosing_Air_Inlet_PT.Name                 :=    'No.4 G/E Dosing air inlet PT '             ;
No4.Dosing_Air_Inlet_PT.Unit                 :=    'bar '                                      ;
No4.Dosing_Air_Inlet_PT.Typ                  :=    'AI '                                       ;
No4.Dosing_Air_Inlet_PT.MoNo                 :=                                               4;
No4.Dosing_Air_Inlet_PT.ChNo                 :=                                               7;(*No.4 G/E Dosing air inlet PT                  No.4 G/E Dosing unit to Control unit                     *)
No4.Dosing_Air_Inlet_PT.SlNo                 :=                                              25;
No4.Dosing_Air_Inlet_PT.LV                   :=                                               0;
No4.Dosing_Air_Inlet_PT.HV                   :=                                              16;
No4.Dosing_Air_Inlet_PT.VLO                  :=                                               4;
No4.Dosing_Air_Inlet_PT.DLY_LO               :=                                               5;
No4.Dosing_Air_Inlet_PT.ENA_LO               :=                       TRUE                     ;
No4.Dosing_Air_Inlet_PT.VLL                  :=                                             3.5;
No4.Dosing_Air_Inlet_PT.DLY_LL               :=                                               5;
No4.Dosing_Air_Inlet_PT.ENA_LL               :=                       TRUE                     ;
No4.Dosing_Air_Inlet_PT.ENA_SF               :=                       TRUE                     ;
No4.Dosing_Air_Inlet_PT.SCD                  :=                                               1;

No4.Dosing_Air_Outlet_PT.Tag                 :=    'PT#03452 '                                 ;
No4.Dosing_Air_Outlet_PT.Name                :=    'No.4 G/E Dosing air outlet PT '            ;
No4.Dosing_Air_Outlet_PT.Unit                :=    'bar '                                      ;
No4.Dosing_Air_Outlet_PT.Typ                 :=    'AI '                                       ;
No4.Dosing_Air_Outlet_PT.MoNo                :=                                               4;
No4.Dosing_Air_Outlet_PT.ChNo                :=                                               8;(*No.4 G/E Dosing air outlet PT                 No.4 G/E Dosing unit to Control unit                     *)
No4.Dosing_Air_Outlet_PT.SlNo                :=                                              25;
No4.Dosing_Air_Outlet_PT.LV                  :=                                               0;
No4.Dosing_Air_Outlet_PT.HV                  :=                                              16;
No4.Dosing_Air_Outlet_PT.VLO                 :=                                               3;
No4.Dosing_Air_Outlet_PT.DLY_LO              :=                                               2;
No4.Dosing_Air_Outlet_PT.ENA_LO              :=                       TRUE                     ;
No4.Dosing_Air_Outlet_PT.VLL                 :=                                             2.5;
No4.Dosing_Air_Outlet_PT.DLY_LL              :=                                               2;
No4.Dosing_Air_Outlet_PT.ENA_LL              :=                       TRUE                     ;
No4.Dosing_Air_Outlet_PT.ENA_SF              :=                       TRUE                     ;
No4.Dosing_Air_Outlet_PT.SCD                 :=                                               1;

No4.Chamber_Inlet_Temp.Tag                   :=    'TC#05450 '                                 ;
No4.Chamber_Inlet_Temp.Name                  :=    'No.4 G/E Chamber inlet TEMP '              ;
No4.Chamber_Inlet_Temp.Unit                  :=    'degC '                                      ;
No4.Chamber_Inlet_Temp.Typ                   :=    'AI '                                       ;
No4.Chamber_Inlet_Temp.MoNo                  :=                                               4;
No4.Chamber_Inlet_Temp.ChNo                  :=                                               9;(*No.4 G/E Chamber inlet TEMP                   No.4 G/E Chamber to No.4 G/E Soot blower to Control unit *)
No4.Chamber_Inlet_Temp.SlNo                  :=                                              25;
No4.Chamber_Inlet_Temp.LV                    :=                                               0;
No4.Chamber_Inlet_Temp.HV                    :=                                             600;
No4.Chamber_Inlet_Temp.VHH                   :=                                             420;
No4.Chamber_Inlet_Temp.DLY_HH                :=                                              30;
No4.Chamber_Inlet_Temp.ENA_HH                :=                       TRUE                     ;
No4.Chamber_Inlet_Temp.VHI                   :=                                             400;
No4.Chamber_Inlet_Temp.DLY_HI                :=                                              30;
No4.Chamber_Inlet_Temp.ENA_HI                :=                       TRUE                     ;
No4.Chamber_Inlet_Temp.VLO                   :=                                             290;
No4.Chamber_Inlet_Temp.DLY_LO                :=                                              30;
No4.Chamber_Inlet_Temp.ENA_LO                :=                       TRUE                     ;
No4.Chamber_Inlet_Temp.VLL                   :=                                             285;
No4.Chamber_Inlet_Temp.DLY_LL                :=                                              30;
No4.Chamber_Inlet_Temp.ENA_LL                :=                       TRUE                     ;
No4.Chamber_Inlet_Temp.ENA_SF                :=                       TRUE                     ;
No4.Chamber_Inlet_Temp.SCD                   :=                                               1;

No4.Chamber_Outlet_Temp.Tag                  :=    'TC#05451 '                                 ;
No4.Chamber_Outlet_Temp.Name                 :=    'No.4 G/E Chamber outlet TEMP '             ;
No4.Chamber_Outlet_Temp.Unit                 :=    'degC '                                      ;
No4.Chamber_Outlet_Temp.Typ                  :=    'AI '                                       ;
No4.Chamber_Outlet_Temp.MoNo                 :=                                               4;
No4.Chamber_Outlet_Temp.ChNo                 :=                                              10;(*No.4 G/E Chamber outlet TEMP                  No.4 G/E Chamber to No.4 G/E Soot blower to Control unit *)
No4.Chamber_Outlet_Temp.SlNo                 :=                                              25;
No4.Chamber_Outlet_Temp.LV                   :=                                               0;
No4.Chamber_Outlet_Temp.HV                   :=                                             600;
No4.Chamber_Outlet_Temp.VHH                  :=                                             420;
No4.Chamber_Outlet_Temp.DLY_HH               :=                                              30;
No4.Chamber_Outlet_Temp.ENA_HH               :=                       TRUE                     ;
No4.Chamber_Outlet_Temp.VHI                  :=                                             400;
No4.Chamber_Outlet_Temp.DLY_HI               :=                                              30;
No4.Chamber_Outlet_Temp.ENA_HI               :=                       TRUE                     ;
No4.Chamber_Outlet_Temp.VLO                  :=                                             290;
No4.Chamber_Outlet_Temp.DLY_LO               :=                                              30;
No4.Chamber_Outlet_Temp.ENA_LO               :=                       TRUE                     ;
No4.Chamber_Outlet_Temp.VLL                  :=                                             285;
No4.Chamber_Outlet_Temp.DLY_LL               :=                                              30;
No4.Chamber_Outlet_Temp.ENA_LL               :=                       TRUE                     ;
No4.Chamber_Outlet_Temp.ENA_SF               :=                       TRUE                     ;
No4.Chamber_Outlet_Temp.SCD                  :=                                               1;

No4.Blower_Air_Inlet_PT.Tag                  :=    'PT#04451 '                                 ;
No4.Blower_Air_Inlet_PT.Name                 :=    'No.4 G/E Soot blower air inlet PT '        ;
No4.Blower_Air_Inlet_PT.Unit                 :=    'bar '                                      ;
No4.Blower_Air_Inlet_PT.Typ                  :=    'AI '                                       ;
No4.Blower_Air_Inlet_PT.MoNo                 :=                                               4;
No4.Blower_Air_Inlet_PT.ChNo                 :=                                              11;(*No.4 G/E Soot blower air inlet PT             No.4 G/E Soot blower to Control unit                     *)
No4.Blower_Air_Inlet_PT.SlNo                 :=                                              25;
No4.Blower_Air_Inlet_PT.LV                   :=                                               0;
No4.Blower_Air_Inlet_PT.HV                   :=                                              16;
No4.Blower_Air_Inlet_PT.VLO                  :=                                               2;
No4.Blower_Air_Inlet_PT.DLY_LO               :=                                               2;
No4.Blower_Air_Inlet_PT.ENA_LO               :=                       TRUE                     ;
No4.Blower_Air_Inlet_PT.VLL                  :=                                               1;
No4.Blower_Air_Inlet_PT.DLY_LL               :=                                               2;
No4.Blower_Air_Inlet_PT.ENA_LL               :=                       TRUE                     ;
No4.Blower_Air_Inlet_PT.ENA_SF               :=                       TRUE                     ;
No4.Blower_Air_Inlet_PT.SCD                  :=                                               1;

No4.Chamber_PDT.Tag                          :=    'PDT#04450 '                                ;
No4.Chamber_PDT.Name                         :=    'No.4 G/E Chamber PDT '                     ;
No4.Chamber_PDT.Unit                         :=    'mbar '                                     ;
No4.Chamber_PDT.Typ                          :=    'AI '                                       ;
No4.Chamber_PDT.MoNo                         :=                                               4;
No4.Chamber_PDT.ChNo                         :=                                              12;(*No.4 G/E Chamber PDT                          No.4 G/E Soot blower to Control unit                     *)
No4.Chamber_PDT.SlNo                         :=                                              25;
No4.Chamber_PDT.LV                           :=                                               0;
No4.Chamber_PDT.HV                           :=                                             100;
No4.Chamber_PDT.VHH                          :=                                              15;
No4.Chamber_PDT.DLY_HH                       :=                                               2;
No4.Chamber_PDT.ENA_HH                       :=                       TRUE                     ;
No4.Chamber_PDT.VHI                          :=                                              10;
No4.Chamber_PDT.DLY_HI                       :=                                               2;
No4.Chamber_PDT.ENA_HI                       :=                       TRUE                     ;
No4.Chamber_PDT.VLO                          :=                                             0.5;
No4.Chamber_PDT.DLY_LO                       :=                                               300;
No4.Chamber_PDT.ENA_LO                       :=                       TRUE                     ;
No4.Chamber_PDT.ENA_SF                       :=                       TRUE                     ;
No4.Chamber_PDT.SCD                          :=                                               1;

No4.RBV_PDT.Tag                              :=    'PDT113450 '                                ;
No4.RBV_PDT.Name                             :=    'No.4 RBV PDT '                             ;
No4.RBV_PDT.Unit                             :=    'mbar '                                     ;
No4.RBV_PDT.Typ                              :=    'AI '                                       ;
No4.RBV_PDT.MoNo                             :=                                               4;
No4.RBV_PDT.ChNo                             :=                                              13;(*No.4 RBV PDT                                  No.4 RBV to Control unit                                 *)
No4.RBV_PDT.SlNo                             :=                                              25;
No4.RBV_PDT.LV                               :=                                               0;
No4.RBV_PDT.HV                               :=                                             100;
No4.RBV_PDT.VHH                              :=                                              20;
No4.RBV_PDT.DLY_HH                           :=                                              30;
No4.RBV_PDT.ENA_HH                           :=                       TRUE                     ;
No4.RBV_PDT.VHI                              :=                                              17;
No4.RBV_PDT.DLY_HI                           :=                                              30;
No4.RBV_PDT.ENA_HI                           :=                       TRUE                     ;
No4.RBV_PDT.ENA_SF                           :=                       TRUE                     ;
No4.RBV_PDT.SCD                              :=                                               1;


No4.Reducing_Agent_Setpoint.Tag                  :=    '-'                                 ;
No4.Reducing_Agent_Setpoint.Name                 :=    'No.4 G/E Reducing Agent Setpoint '             ;
No4.Reducing_Agent_Setpoint.Unit                 :=    'l/h  '                                      ;
No4.Reducing_Agent_Setpoint.Typ                  :=    'AI '                                       ;
No4.Reducing_Agent_Setpoint.MoNo                 :=    4;
No4.Reducing_Agent_Setpoint.ChNo                 :=    16;
No4.Reducing_Agent_Setpoint.SlNo                 :=    25;
No4.Reducing_Agent_Setpoint.LV                   :=    0;
No4.Reducing_Agent_Setpoint.HV                   :=    60;
No4.Reducing_Agent_Setpoint.ENA_SF               :=    FALSE                     ;
No4.Reducing_Agent_Setpoint.SCD                  :=    1;

No4.Dosing_Control_VV.Tag                    :=    'XC#03403 '                                 ;
No4.Dosing_Control_VV.Name                   :=    'No.4 G/E Dosing urea control VV '          ;
No4.Dosing_Control_VV.Unit                   :=    '% '                                        ;
No4.Dosing_Control_VV.Typ                    :=    'AO '                                       ;
No4.Dosing_Control_VV.MoNo                   :=                                               4;
No4.Dosing_Control_VV.ChNo                   :=                                              17;(*No.4 G/E Dosing urea control VV               Control unit to No.4 G/E Dosing unit                     *)
No4.Dosing_Control_VV.SlNo                   :=                                              25;
No4.Dosing_Control_VV.LV                     :=                                               0;
No4.Dosing_Control_VV.HV                     :=                                             100;
No4.Dosing_Control_VV.SCD                    :=                                               1;

No4.Nox_Con_Out.Tag                          :=    'NOx11-404 '                                ;
No4.Nox_Con_Out.Name                         :=    'No.4 NOx con. '                            ;
No4.Nox_Con_Out.Unit                         :=    'ppm '                                      ;
No4.Nox_Con_Out.Typ                          :=    'AO '                                       ;
No4.Nox_Con_Out.MoNo                         :=                                               4;
No4.Nox_Con_Out.ChNo                         :=                                              18;(*No.4 NOx con.                                 Control unit to Yard                                     *)
No4.Nox_Con_Out.SlNo                         :=                                              25;
No4.Nox_Con_Out.LV                           :=                                               0;
No4.Nox_Con_Out.HV                           :=                                            2000;
No4.Nox_Con_Out.SCD                          :=                                               1;

No4.Dosing_Urea_Flowmeter_to_AMS.Tag                :=    'FM12-404'                                         ;
No4.Dosing_Urea_Flowmeter_to_AMS.Name               :=    'No.1 G/E Dosing urea flowmeter '           ;
No4.Dosing_Urea_Flowmeter_to_AMS.Unit               :=    'l/h '                                      ;
No4.Dosing_Urea_Flowmeter_to_AMS.Typ                :=    'AO '                                       ;
No4.Dosing_Urea_Flowmeter_to_AMS.MoNo               :=                                               1;
No4.Dosing_Urea_Flowmeter_to_AMS.ChNo               :=                                              19;(*No.1 G/E Dosing urea flowmeter                Control unit to Yard                                     *)
No4.Dosing_Urea_Flowmeter_to_AMS.SlNo               :=                                              25;
No4.Dosing_Urea_Flowmeter_to_AMS.LV                 :=                                               0;
No4.Dosing_Urea_Flowmeter_to_AMS.HV                 :=                                             60;
No4.Dosing_Urea_Flowmeter_to_AMS.SCD                :=                                               1;

No4.Reducing_Agent_Feedback.ChNo:=    	32	;	(* 	Reducing Agent Setpoint	    		 *)
No4.Reducing_Agent_Feedback.ENA_SF:=    FALSE	;
No4.Reducing_Agent_Feedback.HV	:=    	60	; (*1200	;3024s , 330; 131010s  *)
No4.Reducing_Agent_Feedback.LV	:=    	0	;
No4.Reducing_Agent_Feedback.MoNo:=    	2	;
No4.Reducing_Agent_Feedback.Name:=    	 'Reducing Agent Feedback '	;
No4.Reducing_Agent_Feedback.SCD	:=    	1	;					
No4.Reducing_Agent_Feedback.SlNo:=    	25	;
No4.Reducing_Agent_Feedback.Tag	:=    	 '- '	;
No4.Reducing_Agent_Feedback.Typ	:=    	 'AO '	;
No4.Reducing_Agent_Feedback.Unit:=    	 'l/h '	;
END_PROGRAM