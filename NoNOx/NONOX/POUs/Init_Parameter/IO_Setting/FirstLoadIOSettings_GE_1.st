PROGRAM FirstLoadIOSettings_GE_1
(* $Id: FirstLoadIOSettings.pou 2018-02-12 $
$ Only run one time at program start process   $
Description: Initialize IO parameters information; range and description *)
VAR

END_VAR
No1.Engine_Running.Tag                       :=    'ENG10-201 '                                ;
No1.Engine_Running.Name                      :=    'No.1 G/E Run signal '                      ;
No1.Engine_Running.Unit                      :=    ' '                                         ;
No1.Engine_Running.Typ                       :=    'DI '                                       ;
No1.Engine_Running.MoNo                      :=                                               3;
No1.Engine_Running.ChNo                      :=                                               1;(*No.1 G/E Run signal                           Yard to Control unit                                     *)
No1.Engine_Running.SlNo                      :=                                              18;

No1.SCR_Allowed_Start.Tag                    :=    'SCR10-211 '                                ;
No1.SCR_Allowed_Start.Name                   :=    'No.1 G/E SCR Allowed(Start) '              ;
No1.SCR_Allowed_Start.Unit                   :=    ' '                                         ;
No1.SCR_Allowed_Start.Typ                    :=    'DI '                                       ;
No1.SCR_Allowed_Start.MoNo                   :=                                               3;
No1.SCR_Allowed_Start.ChNo                   :=                                               2;(*No.1 G/E SCR Allowed(Start)                   Yard to Control unit                                     *)
No1.SCR_Allowed_Start.SlNo                   :=                                              18;

No1.SCR_Allowed_Stop.Tag                     :=    'SCR10-221 '                                ;
No1.SCR_Allowed_Stop.Name                    :=    'No.1 G/E SCR Allowed(Stop) '               ;
No1.SCR_Allowed_Stop.Unit                    :=    ' '                                         ;
No1.SCR_Allowed_Stop.Typ                     :=    'DI '                                       ;
No1.SCR_Allowed_Stop.MoNo                    :=                                               3;
No1.SCR_Allowed_Stop.ChNo                    :=                                               3;(*No.1 G/E SCR Allowed(Stop)                    Yard to Control unit                                     *)
No1.SCR_Allowed_Stop.SlNo                    :=                                              18;
No1.SCR_Remote_Mode.Tag                      :=    'SCR00-201 '                                ;
No1.SCR_Remote_Mode.Name                     :=    'No.1 G/E SCR Remote mode '                 ;
No1.SCR_Remote_Mode.Unit                     :=    ' '                                         ;
No1.SCR_Remote_Mode.Typ                      :=    'DI '                                       ;
No1.SCR_Remote_Mode.MoNo                     :=                                               3;
No1.SCR_Remote_Mode.ChNo                     :=                                               4;(*No.1 G/E SCR Remote mode                      Front door to IO module                                  *)
No1.SCR_Remote_Mode.SlNo                     :=                                              18;

No1.Nox_Common_Alarm.Tag                     :=    'NT#09150-2 '                               ;
No1.Nox_Common_Alarm.Name                    :=    'No.1 NOx common Alarm '                    ;
No1.Nox_Common_Alarm.Unit                    :=    ' '                                         ;
No1.Nox_Common_Alarm.Typ                     :=    'DI '                                       ;
No1.Nox_Common_Alarm.MoNo                    :=                                               3;
No1.Nox_Common_Alarm.ChNo                    :=                                               5;(*No.1 NOx common Alarm                         No.1 NOx analyzer to No.1 G/E Soot blower to Control uni *)
No1.Nox_Common_Alarm.SlNo                    :=                                              18;

No1.Engage_SCR.Tag                           :=    'BV10-211 '                                 ;
No1.Engage_SCR.Name                          :=    'No.1 All flow through SCR(Engage SCR) '   ;
No1.Engage_SCR.Unit                          :=    ' '                                         ;
No1.Engage_SCR.Typ                           :=    'DI '                                       ;
No1.Engage_SCR.MoNo                          :=                                               3;
No1.Engage_SCR.ChNo                          :=                                               6;(*No.1 All flow through SCR(Engage SCR)        Yard to Control unit                                     *)
No1.Engage_SCR.SlNo                          :=                                              18;

No1.Bypass_Remote_Mode.Tag                   :=    'BV00-201 '                                 ;
No1.Bypass_Remote_Mode.Name                  :=    'No.1 Bypass Remote mode '        ;
No1.Bypass_Remote_Mode.Unit                  :=    ' '                                         ;
No1.Bypass_Remote_Mode.Typ                   :=    'DI '                                       ;
No1.Bypass_Remote_Mode.MoNo                  :=                                               3;
No1.Bypass_Remote_Mode.ChNo                  :=                                               7;(*No.1 Bypass Remote mode(????)             Front door to IO module                                  *)
No1.Bypass_Remote_Mode.SlNo                  :=                                              18;

No1.RSV_Open.Tag                             :=    'XC113101-02 '                              ;
No1.RSV_Open.Name                            :=    'No.1 RSV Feedback (Open) '                 ;
No1.RSV_Open.Unit                            :=    ' '                                         ;
No1.RSV_Open.Typ                             :=    'DI '                                       ;
No1.RSV_Open.MoNo                            :=                                               3;
No1.RSV_Open.ChNo                            :=                                               8;(*No.1 RSV Feedback (Open)                      No.1 RSV to Control unit                                 *)
No1.RSV_Open.SlNo                            :=                                              18;

No1.RSV_Close.Tag                            :=    'XC113101-03 '                              ;
No1.RSV_Close.Name                           :=    'No.1 RSV Feedback (Close) '                ;
No1.RSV_Close.Unit                           :=    ' '                                         ;
No1.RSV_Close.Typ                            :=    'DI '                                       ;
No1.RSV_Close.MoNo                           :=                                               3;
No1.RSV_Close.ChNo                           :=                                               9;(*No.1 RSV Feedback (Close)                     No.1 RSV to Control unit                                 *)
No1.RSV_Close.SlNo                           :=                                              18;

No1.RBV_Open.Tag                             :=    'XC113102-02 '                              ;
No1.RBV_Open.Name                            :=    'No.1 RBV Feedback (Open) '                 ;
No1.RBV_Open.Unit                            :=    ' '                                         ;
No1.RBV_Open.Typ                             :=    'DI '                                       ;
No1.RBV_Open.MoNo                            :=                                               3;
No1.RBV_Open.ChNo                            :=                                              10;(*No.1 RBV Feedback (Open)                      No.1 RBV to Control unit                                 *)
No1.RBV_Open.SlNo                            :=                                              18;

No1.RBV_Close.Tag                            :=    'XC113102-03 '                              ;
No1.RBV_Close.Name                           :=    'No.1 RBV Feedback (Close) '                ;
No1.RBV_Close.Unit                           :=    ' '                                         ;
No1.RBV_Close.Typ                            :=    'DI '                                       ;
No1.RBV_Close.MoNo                           :=                                               3;
No1.RBV_Close.ChNo                           :=                                              11;(*No.1 RBV Feedback (Close)                     No.1 RBV to Control unit                                 *)
No1.RBV_Close.SlNo                           :=                                              18;



No1.SCR_Ready.Tag                            :=    'SCR11-201 '                                ;
No1.SCR_Ready.Name                           :=    'No.1 G/E SCR Ready '                       ;
No1.SCR_Ready.Unit                           :=    ' '                                         ;
No1.SCR_Ready.Typ                            :=    'DO '                                       ;
No1.SCR_Ready.MoNo                           :=                                               4;
No1.SCR_Ready.ChNo                           :=                                               1;(*No.1 G/E SCR Ready                            Control unit to Yard                                     *)
No1.SCR_Ready.SlNo                           :=                                              20;

No1.SCR_Active.Tag                           :=    'SCR11-221 '                                ;
No1.SCR_Active.Name                          :=    'No.1 G/E SCR Active '                      ;
No1.SCR_Active.Unit                          :=    ' '                                         ;
No1.SCR_Active.Typ                           :=    'DO '                                       ;
No1.SCR_Active.MoNo                          :=                                               4;
No1.SCR_Active.ChNo                          :=                                               2;(*No.1 G/E SCR Active                           Control unit to Yard                                     *)
No1.SCR_Active.SlNo                          :=                                              20;

No1.Dosing_Urea_Sol_VV.Tag                   :=    'ZV#03102 '                                 ;
No1.Dosing_Urea_Sol_VV.Name                  :=    'No.1 G/E Dosing urea Sol. VV '             ;
No1.Dosing_Urea_Sol_VV.Unit                  :=    ' '                                         ;
No1.Dosing_Urea_Sol_VV.Typ                   :=    'DO '                                       ;
No1.Dosing_Urea_Sol_VV.MoNo                  :=                                               4;
No1.Dosing_Urea_Sol_VV.ChNo                  :=                                               3;(*No.1 G/E Dosing urea Sol. VV                  Control unit to No.1 G/E Dosing unit                     *)
No1.Dosing_Urea_Sol_VV.SlNo                  :=                                              20;

No1.Dosing_Air_Sol_VV.Tag                    :=    'ZV#03100 '                                 ;
No1.Dosing_Air_Sol_VV.Name                   :=    'No.1 G/E Dosing air Sol. VV '              ;
No1.Dosing_Air_Sol_VV.Unit                   :=    ' '                                         ;
No1.Dosing_Air_Sol_VV.Typ                    :=    'DO '                                       ;
No1.Dosing_Air_Sol_VV.MoNo                   :=                                               4;
No1.Dosing_Air_Sol_VV.ChNo                   :=                                               4;(*No.1 G/E Dosing air Sol. VV                   Control unit to No.1 G/E Dosing unit                     *)
No1.Dosing_Air_Sol_VV.SlNo                   :=                                              20;

No1.Dosing_Purging_Sol_VV.Tag                :=    'ZV#03101 '                                 ;
No1.Dosing_Purging_Sol_VV.Name               :=    'No.1 G/E Dosing purging Sol. VV '          ;
No1.Dosing_Purging_Sol_VV.Unit               :=    ' '                                         ;
No1.Dosing_Purging_Sol_VV.Typ                :=    'DO '                                       ;
No1.Dosing_Purging_Sol_VV.MoNo               :=                                               4;
No1.Dosing_Purging_Sol_VV.ChNo               :=                                               5;(*No.1 G/E Dosing purging Sol. VV               Control unit to No.1 G/E Dosing unit                     *)
No1.Dosing_Purging_Sol_VV.SlNo               :=                                              20;

No1.Blower_No1_Sol_VV.Tag                    :=    'ZV#04101 '                                 ;
No1.Blower_No1_Sol_VV.Name                   :=    'No.1 G/E Soot blower #1 Sol. VV '          ;
No1.Blower_No1_Sol_VV.Unit                   :=    ' '                                         ;
No1.Blower_No1_Sol_VV.Typ                    :=    'DO '                                       ;
No1.Blower_No1_Sol_VV.MoNo                   :=                                               4;
No1.Blower_No1_Sol_VV.ChNo                   :=                                               6;(*No.1 G/E Soot blower #1 Sol. VV               Control unit to No.1 G/E Soot blower                     *)
No1.Blower_No1_Sol_VV.SlNo                   :=                                              20;

No1.Blower_No2_Sol_VV.Tag                    :=    'ZV#04102 '                                 ;
No1.Blower_No2_Sol_VV.Name                   :=    'No.1 G/E Soot blower #2 Sol. VV '          ;
No1.Blower_No2_Sol_VV.Unit                   :=    ' '                                         ;
No1.Blower_No2_Sol_VV.Typ                    :=    'DO '                                       ;
No1.Blower_No2_Sol_VV.MoNo                   :=                                               4;
No1.Blower_No2_Sol_VV.ChNo                   :=                                               7;(*No.1 G/E Soot blower #2 Sol. VV               Control unit to No.1 G/E Soot blower                     *)
No1.Blower_No2_Sol_VV.SlNo                   :=                                              20;

No1.Blower_No3_Sol_VV.Tag                    :=    'ZV#04103 '                                 ;
No1.Blower_No3_Sol_VV.Name                   :=    'No.1 G/E Soot blower #3 Sol. VV '          ;
No1.Blower_No3_Sol_VV.Unit                   :=    ' '                                         ;
No1.Blower_No3_Sol_VV.Typ                    :=    'DO '                                       ;
No1.Blower_No3_Sol_VV.MoNo                   :=                                               4;
No1.Blower_No3_Sol_VV.ChNo                   :=                                               8;(*No.1 G/E Soot blower #3 Sol. VV               Control unit to No.1 G/E Soot blower                     *)
No1.Blower_No3_Sol_VV.SlNo                   :=                                              20;

No1.Blower_No4_Sol_VV.Tag                    :=    'ZV#04104 '                                 ;
No1.Blower_No4_Sol_VV.Name                   :=    'No.1 G/E Soot blower #4 Sol. VV '          ;
No1.Blower_No4_Sol_VV.Unit                   :=    ' '                                         ;
No1.Blower_No4_Sol_VV.Typ                    :=    'DO '                                       ;
No1.Blower_No4_Sol_VV.MoNo                   :=                                               4;
No1.Blower_No4_Sol_VV.ChNo                   :=                                               9;(*No.1 G/E Soot blower #4 Sol. VV Control unit to No.1 G/E Soot blower *)
No1.Blower_No4_Sol_VV.SlNo                   :=                                              20;

No1.Bypass_Sys_Ready.Tag                     :=    'BV11-201 '                                 ;
No1.Bypass_Sys_Ready.Name                    :=    'No.1 Bypass Sys. Ready '                   ;
No1.Bypass_Sys_Ready.Unit                    :=    ' '                                         ;
No1.Bypass_Sys_Ready.Typ                     :=    'DO '                                       ;
No1.Bypass_Sys_Ready.MoNo                    :=                                               4;
No1.Bypass_Sys_Ready.ChNo                    :=                                              10;(*No.1 Bypass Sys. Ready                        Control unit to Yard                                     *)
No1.Bypass_Sys_Ready.SlNo                    :=                                              20;

No1.Bypass_Sys_Active.Tag                    :=    'BV11-221 '                                 ;
No1.Bypass_Sys_Active.Name                   :=    'No.1 Bypass Sys. Active';
No1.Bypass_Sys_Active.Unit                   :=    ' '                                         ;
No1.Bypass_Sys_Active.Typ                    :=    'DO '                                       ;
No1.Bypass_Sys_Active.MoNo                   :=                                               4;
No1.Bypass_Sys_Active.ChNo                   :=                                              11;(*No.1 Bypass Sys. Active(All flow through SC   Control unit to Yard                                     *)
No1.Bypass_Sys_Active.SlNo                   :=                                              20;

No1.RSV_Open_Cmd.Tag                         :=    'XC113101-01 '                              ;
No1.RSV_Open_Cmd.Name                        :=    'No.1 RSV Setpoint '                        ;
No1.RSV_Open_Cmd.Unit                        :=    ' '                                         ;
No1.RSV_Open_Cmd.Typ                         :=    'DO '                                       ;
No1.RSV_Open_Cmd.MoNo                        :=                                               4;
No1.RSV_Open_Cmd.ChNo                        :=                                              12;(*No.1 RSV Setpoint                             Control unit  to No.1 RSV                                *)
No1.RSV_Open_Cmd.SlNo                        :=                                              20;

No1.RBV_Open_Cmd.Tag                         :=    'XC113102-01 '                              ;
No1.RBV_Open_Cmd.Name                        :=    'No.1 RBV Setpoint '                        ;
No1.RBV_Open_Cmd.Unit                        :=    ' '                                         ;
No1.RBV_Open_Cmd.Typ                         :=    'DO '                                       ;
No1.RBV_Open_Cmd.MoNo                        :=                                               4;
No1.RBV_Open_Cmd.ChNo                        :=                                              13;(*No.1 RBV Setpoint                             Control unit to No.1 RBV                                 *)
No1.RBV_Open_Cmd.SlNo                        :=                                              20;

No1.Engine_Load.Tag                          :=    'ENG10-401 '                                ;
No1.Engine_Load.Name                         :=    'No.1 G/E Load signal '                     ;
No1.Engine_Load.Unit                         :=    '% '                                        ;
No1.Engine_Load.Typ                          :=    'AI '                                       ;
No1.Engine_Load.MoNo                         :=                                               3;
No1.Engine_Load.ChNo                         :=                                               1;(*No.1 G/E Load signal                          Yard to Control unit                                     *)
No1.Engine_Load.SlNo                         :=                                              22;
No1.Engine_Load.LV                           :=                                               0;
No1.Engine_Load.HV                           :=                                             120;
No1.Engine_Load.ENA_SF                       :=                       TRUE                     ;
No1.Engine_Load.SCD                          :=                                               1;

No1.Dosing_Urea_Flowmeter.Tag                :=    'FT#03156 '                                 ;
No1.Dosing_Urea_Flowmeter.Name               :=    'No.1 G/E Dosing urea flowmeter '           ;
No1.Dosing_Urea_Flowmeter.Unit               :=    'l/h '                                      ;
No1.Dosing_Urea_Flowmeter.Typ                :=    'AI '                                       ;
No1.Dosing_Urea_Flowmeter.MoNo               :=                                               3;
No1.Dosing_Urea_Flowmeter.ChNo               :=                                               2;(*No.1 G/E Dosing urea flowmeter                No.1 G/E Dosing unit to Control unit                     *)
No1.Dosing_Urea_Flowmeter.SlNo               :=                                              22;
No1.Dosing_Urea_Flowmeter.LV                 :=                                               0;
No1.Dosing_Urea_Flowmeter.HV                 :=                                             120;
No1.Dosing_Urea_Flowmeter.VHH                :=                                             130;
No1.Dosing_Urea_Flowmeter.DLY_HH             :=                                              60;
No1.Dosing_Urea_Flowmeter.ENA_HH             :=                       TRUE                     ;
No1.Dosing_Urea_Flowmeter.VHI                :=                                             120;
No1.Dosing_Urea_Flowmeter.DLY_HI             :=                                              60;
No1.Dosing_Urea_Flowmeter.ENA_HI             :=                       TRUE                     ;
No1.Dosing_Urea_Flowmeter.VLO                :=                                              80;
No1.Dosing_Urea_Flowmeter.DLY_LO             :=                                              60;
No1.Dosing_Urea_Flowmeter.ENA_LO             :=                       TRUE                     ;
No1.Dosing_Urea_Flowmeter.VLL                :=                                              70;
No1.Dosing_Urea_Flowmeter.DLY_LL             :=                                              60;
No1.Dosing_Urea_Flowmeter.ENA_LL             :=                       TRUE                     ;
No1.Dosing_Urea_Flowmeter.ENA_SF             :=                       TRUE                     ;
No1.Dosing_Urea_Flowmeter.SCD                :=                                               1;

No1.Dosing_Air_Flowmeter.Tag                 :=    'FT#03151 '                                 ;
No1.Dosing_Air_Flowmeter.Name                :=    'No.1 G/E Dosing air flowmeter(Option) '    ;
No1.Dosing_Air_Flowmeter.Unit                :=    'l/h '                                      ;
No1.Dosing_Air_Flowmeter.Typ                 :=    'AI '                                       ;
No1.Dosing_Air_Flowmeter.MoNo                :=                                               3;
No1.Dosing_Air_Flowmeter.ChNo                :=                                               3;(*No.1 G/E Dosing air flowmeter(Option)         No.1 G/E Dosing unit to Control unit                     *)
No1.Dosing_Air_Flowmeter.SlNo                :=                                              22;
No1.Dosing_Air_Flowmeter.LV                  :=                                               0;
No1.Dosing_Air_Flowmeter.HV                  :=                                             60;
No1.Dosing_Air_Flowmeter.ENA_SF              :=                       TRUE                     ;
No1.Dosing_Air_Flowmeter.SCD                 :=                                               1;

No1.Nox_Concentration.Tag                    :=    'NT#09150-1 '                               ;
No1.Nox_Concentration.Name                   :=    'No.1 NOx concentration '                   ;
No1.Nox_Concentration.Unit                   :=    'ppm '                                      ;
No1.Nox_Concentration.Typ                    :=    'AI '                                       ;
No1.Nox_Concentration.MoNo                   :=                                               3;
No1.Nox_Concentration.ChNo                   :=                                               4;(*No.1 NOx concentration                        No.1 NOx analyzer to  No.1 G/E Soot blower to Control un *)
No1.Nox_Concentration.SlNo                   :=                                              22;
No1.Nox_Concentration.LV                     :=                                               0;
No1.Nox_Concentration.HV                     :=                                            2000;
No1.Nox_Concentration.VHH                :=                                             300;
No1.Nox_Concentration.VHI                :=                                             250;
No1.Nox_Concentration.VLO                :=                                             250;
No1.Nox_Concentration.VLL                :=                                             300;
No1.Nox_Concentration.DLY_HH             :=                                              300;
No1.Nox_Concentration.ENA_HH             :=                       TRUE                     ;
No1.Nox_Concentration.DLY_HI             :=                                              300;
No1.Nox_Concentration.ENA_HI             :=                       TRUE                     ;
No1.Nox_Concentration.DLY_LO             :=                                              300;
No1.Nox_Concentration.ENA_LO             :=                       TRUE                     ;
No1.Nox_Concentration.DLY_LL             :=                                              300;
No1.Nox_Concentration.ENA_LL             :=                       TRUE                     ;
No1.Nox_Concentration.ENA_SF             :=                       TRUE                     ;
No1.Nox_Concentration.SCD                :=                                               1;

No1.Dosing_Urea_Inlet_PT.Tag                 :=    'PT#03154 '                                 ;
No1.Dosing_Urea_Inlet_PT.Name                :=    'No.1 G/E Dosing  urea inlet PT '           ;
No1.Dosing_Urea_Inlet_PT.Unit                :=    'bar '                                      ;
No1.Dosing_Urea_Inlet_PT.Typ                 :=    'AI '                                       ;
No1.Dosing_Urea_Inlet_PT.MoNo                :=                                               3;
No1.Dosing_Urea_Inlet_PT.ChNo                :=                                               5;(*No.1 G/E Dosing  urea inlet PT                No.1 G/E Dosing unit to Control unit                     *)
No1.Dosing_Urea_Inlet_PT.SlNo                :=                                              22;
No1.Dosing_Urea_Inlet_PT.LV                  :=                                               0;
No1.Dosing_Urea_Inlet_PT.HV                  :=                                              16;
No1.Dosing_Urea_Inlet_PT.VLO                 :=                                               5;
No1.Dosing_Urea_Inlet_PT.DLY_LO              :=                                               5;
No1.Dosing_Urea_Inlet_PT.ENA_LO              :=                       TRUE                     ;
No1.Dosing_Urea_Inlet_PT.VLL                 :=                                               4;
No1.Dosing_Urea_Inlet_PT.DLY_LL              :=                                               5;
No1.Dosing_Urea_Inlet_PT.ENA_LL              :=                       TRUE                     ;
No1.Dosing_Urea_Inlet_PT.ENA_SF              :=                       TRUE                     ;
No1.Dosing_Urea_Inlet_PT.SCD                 :=                                              30;

No1.Dosing_Urea_Outlet_PT.Tag                :=    'PT#03157 '                                 ;
No1.Dosing_Urea_Outlet_PT.Name               :=    'No.1 G/E Dosing urea outlet PT '           ;
No1.Dosing_Urea_Outlet_PT.Unit               :=    'bar '                                      ;
No1.Dosing_Urea_Outlet_PT.Typ                :=    'AI '                                       ;
No1.Dosing_Urea_Outlet_PT.MoNo               :=                                               3;
No1.Dosing_Urea_Outlet_PT.ChNo               :=                                               6;(*No.1 G/E Dosing urea outlet PT                No.1 G/E Dosing unit to Control unit                     *)
No1.Dosing_Urea_Outlet_PT.SlNo               :=                                              22;
No1.Dosing_Urea_Outlet_PT.LV                 :=                                               0;
No1.Dosing_Urea_Outlet_PT.HV                 :=                                              16;
No1.Dosing_Urea_Outlet_PT.ENA_SF             :=                       TRUE                     ;
No1.Dosing_Urea_Outlet_PT.SCD                :=                                               1;

No1.Dosing_Air_Inlet_PT.Tag                  :=    'PT#03150 '                                 ;
No1.Dosing_Air_Inlet_PT.Name                 :=    'No.1 G/E Dosing air inlet PT '             ;
No1.Dosing_Air_Inlet_PT.Unit                 :=    'bar '                                      ;
No1.Dosing_Air_Inlet_PT.Typ                  :=    'AI '                                       ;
No1.Dosing_Air_Inlet_PT.MoNo                 :=                                               3;
No1.Dosing_Air_Inlet_PT.ChNo                 :=                                               7;(*No.1 G/E Dosing air inlet PT                  No.1 G/E Dosing unit to Control unit                     *)
No1.Dosing_Air_Inlet_PT.SlNo                 :=                                              22;
No1.Dosing_Air_Inlet_PT.LV                   :=                                               0;
No1.Dosing_Air_Inlet_PT.HV                   :=                                              16;
No1.Dosing_Air_Inlet_PT.VLO                  :=                                               4;
No1.Dosing_Air_Inlet_PT.DLY_LO               :=                                               5;
No1.Dosing_Air_Inlet_PT.ENA_LO               :=                       TRUE                     ;
No1.Dosing_Air_Inlet_PT.VLL                  :=                                             3.5;
No1.Dosing_Air_Inlet_PT.DLY_LL               :=                                               5;
No1.Dosing_Air_Inlet_PT.ENA_LL               :=                       TRUE                     ;
No1.Dosing_Air_Inlet_PT.ENA_SF               :=                       TRUE                     ;
No1.Dosing_Air_Inlet_PT.SCD                  :=                                              10;

No1.Dosing_Air_Outlet_PT.Tag                 :=    'PT#03152 '                                 ;
No1.Dosing_Air_Outlet_PT.Name                :=    'No.1 G/E Dosing air outlet PT '            ;
No1.Dosing_Air_Outlet_PT.Unit                :=    'bar '                                      ;
No1.Dosing_Air_Outlet_PT.Typ                 :=    'AI '                                       ;
No1.Dosing_Air_Outlet_PT.MoNo                :=                                               3;
No1.Dosing_Air_Outlet_PT.ChNo                :=                                               8;(*No.1 G/E Dosing air outlet PT                 No.1 G/E Dosing unit to Control unit                     *)
No1.Dosing_Air_Outlet_PT.SlNo                :=                                              22;
No1.Dosing_Air_Outlet_PT.LV                  :=                                               0;
No1.Dosing_Air_Outlet_PT.HV                  :=                                              16;
No1.Dosing_Air_Outlet_PT.VLO                 :=                                               3;
No1.Dosing_Air_Outlet_PT.DLY_LO              :=                                               2;
No1.Dosing_Air_Outlet_PT.ENA_LO              :=                       TRUE                     ;
No1.Dosing_Air_Outlet_PT.VLL                 :=                                             2.5;
No1.Dosing_Air_Outlet_PT.DLY_LL              :=                                               2;
No1.Dosing_Air_Outlet_PT.ENA_LL              :=                       TRUE                     ;
No1.Dosing_Air_Outlet_PT.ENA_SF              :=                       TRUE                     ;
No1.Dosing_Air_Outlet_PT.SCD                 :=                                              10;

No1.Chamber_Inlet_Temp.Tag                   :=    'TC#05150 '                                 ;
No1.Chamber_Inlet_Temp.Name                  :=    'No.1 G/E Chamber inlet TEMP '              ;
No1.Chamber_Inlet_Temp.Unit                  :=    'degC '                                      ;
No1.Chamber_Inlet_Temp.Typ                   :=    'AI '                                       ;
No1.Chamber_Inlet_Temp.MoNo                  :=                                               3;
No1.Chamber_Inlet_Temp.ChNo                  :=                                               9;(*No.1 G/E Chamber inlet TEMP                   No.1 G/E Chamber to No.1 G/E Soot blower to Control unit *)
No1.Chamber_Inlet_Temp.SlNo                  :=                                              22;
No1.Chamber_Inlet_Temp.LV                    :=                                               0;
No1.Chamber_Inlet_Temp.HV                    :=                                             600;
No1.Chamber_Inlet_Temp.VHH                   :=                                             420;
No1.Chamber_Inlet_Temp.DLY_HH                :=                                              30;
No1.Chamber_Inlet_Temp.ENA_HH                :=                       TRUE                     ;
No1.Chamber_Inlet_Temp.VHI                   :=                                             400;
No1.Chamber_Inlet_Temp.DLY_HI                :=                                              30;
No1.Chamber_Inlet_Temp.ENA_HI                :=                       TRUE                     ;
No1.Chamber_Inlet_Temp.VLO                   :=                                             290;
No1.Chamber_Inlet_Temp.DLY_LO                :=                                              30;
No1.Chamber_Inlet_Temp.ENA_LO                :=                       TRUE                     ;
No1.Chamber_Inlet_Temp.VLL                   :=                                             285;
No1.Chamber_Inlet_Temp.DLY_LL                :=                                              30;
No1.Chamber_Inlet_Temp.ENA_LL                :=                       TRUE                     ;
No1.Chamber_Inlet_Temp.ENA_SF                :=                       TRUE                     ;
No1.Chamber_Inlet_Temp.SCD                   :=                                              60;

No1.Chamber_Outlet_Temp.Tag                  :=    'TC#05151 '                                 ;
No1.Chamber_Outlet_Temp.Name                 :=    'No.1 G/E Chamber outlet TEMP '             ;
No1.Chamber_Outlet_Temp.Unit                 :=    'degC '                                      ;
No1.Chamber_Outlet_Temp.Typ                  :=    'AI '                                       ;
No1.Chamber_Outlet_Temp.MoNo                 :=                                               3;
No1.Chamber_Outlet_Temp.ChNo                 :=                                              10;(*No.1 G/E Chamber outlet TEMP                  No.1 G/E Chamber to No.1 G/E Soot blower to Control unit *)
No1.Chamber_Outlet_Temp.SlNo                 :=                                              22;
No1.Chamber_Outlet_Temp.LV                   :=                                               0;
No1.Chamber_Outlet_Temp.HV                   :=                                             600;
No1.Chamber_Outlet_Temp.VHH                  :=                                             420;
No1.Chamber_Outlet_Temp.DLY_HH               :=                                              30;
No1.Chamber_Outlet_Temp.ENA_HH               :=                       TRUE                     ;
No1.Chamber_Outlet_Temp.VHI                  :=                                             400;
No1.Chamber_Outlet_Temp.DLY_HI               :=                                              30;
No1.Chamber_Outlet_Temp.ENA_HI               :=                       TRUE                     ;
No1.Chamber_Outlet_Temp.VLO                  :=                                             290;
No1.Chamber_Outlet_Temp.DLY_LO               :=                                              30;
No1.Chamber_Outlet_Temp.ENA_LO               :=                       TRUE                     ;
No1.Chamber_Outlet_Temp.VLL                  :=                                             285;
No1.Chamber_Outlet_Temp.DLY_LL               :=                                              30;
No1.Chamber_Outlet_Temp.ENA_LL               :=                       TRUE                     ;
No1.Chamber_Outlet_Temp.ENA_SF               :=                       TRUE                     ;
No1.Chamber_Outlet_Temp.SCD                  :=                                               1;

No1.Blower_Air_Inlet_PT.Tag                  :=    'PT#04151 '                                 ;
No1.Blower_Air_Inlet_PT.Name                 :=    'No.1 G/E Soot blower air inlet PT '        ;
No1.Blower_Air_Inlet_PT.Unit                 :=    'bar '                                      ;
No1.Blower_Air_Inlet_PT.Typ                  :=    'AI '                                       ;
No1.Blower_Air_Inlet_PT.MoNo                 :=                                               3;
No1.Blower_Air_Inlet_PT.ChNo                 :=                                              11;(*No.1 G/E Soot blower air inlet PT             No.1 G/E Soot blower to Control unit                     *)
No1.Blower_Air_Inlet_PT.SlNo                 :=                                              22;
No1.Blower_Air_Inlet_PT.LV                   :=                                               0;
No1.Blower_Air_Inlet_PT.HV                   :=                                              16;
No1.Blower_Air_Inlet_PT.VLO                  :=                                               2;
No1.Blower_Air_Inlet_PT.DLY_LO               :=                                               2;
No1.Blower_Air_Inlet_PT.ENA_LO               :=                       TRUE                     ;
No1.Blower_Air_Inlet_PT.VLL                  :=                                               1;
No1.Blower_Air_Inlet_PT.DLY_LL               :=                                               2;
No1.Blower_Air_Inlet_PT.ENA_LL               :=                       TRUE                     ;
No1.Blower_Air_Inlet_PT.ENA_SF               :=                       TRUE                     ;
No1.Blower_Air_Inlet_PT.SCD                  :=                                               1;

No1.Chamber_PDT.Tag                          :=    'PDT#04150 '                                ;
No1.Chamber_PDT.Name                         :=    'No.1 G/E Chamber PDT '                     ;
No1.Chamber_PDT.Unit                         :=    'mbar '                                     ;
No1.Chamber_PDT.Typ                          :=    'AI '                                       ;
No1.Chamber_PDT.MoNo                         :=                                               3;
No1.Chamber_PDT.ChNo                         :=                                              12;(*No.1 G/E Chamber PDT                          No.1 G/E Soot blower to Control unit                     *)
No1.Chamber_PDT.SlNo                         :=                                              22;
No1.Chamber_PDT.LV                           :=                                               0;
No1.Chamber_PDT.HV                           :=                                             100;
No1.Chamber_PDT.VHH                          :=                                              15;
No1.Chamber_PDT.DLY_HH                       :=                                               2;
No1.Chamber_PDT.ENA_HH                       :=                       TRUE                     ;
No1.Chamber_PDT.VHI                          :=                                              10;
No1.Chamber_PDT.DLY_HI                       :=                                               2;
No1.Chamber_PDT.ENA_HI                       :=                       TRUE                     ;
No1.Chamber_PDT.VLO                          :=                                             0.5;
No1.Chamber_PDT.DLY_LO                       :=                                               300;
No1.Chamber_PDT.ENA_LO                       :=                       TRUE                     ;
No1.Chamber_PDT.ENA_SF                       :=                       TRUE                     ;
No1.Chamber_PDT.SCD                          :=                                               1;

No1.RBV_PDT.Tag                              :=    'PDT113150 '                                ;
No1.RBV_PDT.Name                             :=    'No.1 RBV PDT '                             ;
No1.RBV_PDT.Unit                             :=    'mbar '                                     ;
No1.RBV_PDT.Typ                              :=    'AI '                                       ;
No1.RBV_PDT.MoNo                             :=                                               3;
No1.RBV_PDT.ChNo                             :=                                              13;(*No.1 RBV PDT                                  No.1 RBV to Control unit                                 *)
No1.RBV_PDT.SlNo                             :=                                              22;
No1.RBV_PDT.LV                               :=                                               0;
No1.RBV_PDT.HV                               :=                                             100;
No1.RBV_PDT.VHH                              :=                                              20;
No1.RBV_PDT.DLY_HH                           :=                                              30;
No1.RBV_PDT.ENA_HH                           :=                       TRUE                     ;
No1.RBV_PDT.VHI                              :=                                              17;
No1.RBV_PDT.DLY_HI                           :=                                              30;
No1.RBV_PDT.ENA_HI                           :=                       TRUE                     ;
No1.RBV_PDT.ENA_SF                           :=                       TRUE                     ;
No1.RBV_PDT.SCD                              :=                                               1;
(*

No1.Nox_Concentration2.Tag                    :=    'temp'                               ;
No1.Nox_Concentration2.Name                   :=    'No.1 NOx sesnor 2'                   ;
No1.Nox_Concentration2.Unit                   :=    'ppm '                                      ;
No1.Nox_Concentration2.Typ                    :=    'AI '                                       ;
No1.Nox_Concentration2.MoNo                   :=                                               3;
No1.Nox_Concentration2.ChNo                   :=                                               14;(*No.1 NOx concentration                        No.1 NOx analyzer to  No.1 G/E Soot blower to Control un *)
No1.Nox_Concentration2.SlNo                   :=                                              22;
No1.Nox_Concentration2.LV                     :=                                               0;
No1.Nox_Concentration2.HV                     :=                                            2000;
No1.Nox_Concentration2.ENA_SF                 :=                       TRUE                     ;
No1.Nox_Concentration2.SCD                    :=                                               1;


No1.Nox_Concentration3.Tag                    :=    'temp'                               ;
No1.Nox_Concentration3.Name                   :=    'No.1 NOx sesnor 3'                   ;
No1.Nox_Concentration3.Unit                   :=    'ppm '                                      ;
No1.Nox_Concentration3.Typ                    :=    'AI '                                       ;
No1.Nox_Concentration3.MoNo                   :=                                               3;
No1.Nox_Concentration3.ChNo                   :=                                               15;(*No.1 NOx concentration                        No.1 NOx analyzer to  No.1 G/E Soot blower to Control un *)
No1.Nox_Concentration3.SlNo                   :=                                              22;
No1.Nox_Concentration3.LV                     :=                                               0;
No1.Nox_Concentration3.HV                     :=                                            2000;
No1.Nox_Concentration3.ENA_SF                 :=                       TRUE                     ;
No1.Nox_Concentration3.SCD                    :=                                               1;
*)

No1.Reducing_Agent_Setpoint.MoNo                 :=    3;
No1.Reducing_Agent_Setpoint.SlNo                 :=    22;
No1.Reducing_Agent_Setpoint.ChNo                 :=    16;
No1.Reducing_Agent_Setpoint.Tag                  :=    '-'                                 ;
No1.Reducing_Agent_Setpoint.Name                 :=    'No.1 G/E Reducing Agent Setpoint '             ;
No1.Reducing_Agent_Setpoint.Unit                 :=    'l/h  '                                      ;
No1.Reducing_Agent_Setpoint.Typ                  :=    'AI '                                       ;
No1.Reducing_Agent_Setpoint.LV                   :=    0;
No1.Reducing_Agent_Setpoint.HV                   :=    120;
No1.Reducing_Agent_Setpoint.ENA_SF               :=    FALSE                     ;
No1.Reducing_Agent_Setpoint.SCD                  :=    1;

No1.Dosing_Control_VV.MoNo                   :=                                               3;
No1.Dosing_Control_VV.SlNo                   :=                                              22;
No1.Dosing_Control_VV.ChNo                   :=                                              17;(*No.1 G/E Dosing urea control VV               Control unit to No.1 G/E Dosing unit                     *)
No1.Dosing_Control_VV.Tag                    :=    'XC#03103 '                                 ;
No1.Dosing_Control_VV.Name                   :=    'No.1 G/E Dosing urea control VV '          ;
No1.Dosing_Control_VV.Unit                   :=    '% '                                        ;
No1.Dosing_Control_VV.Typ                    :=    'AO '                                       ;
No1.Dosing_Control_VV.LV                     :=                                               0;
No1.Dosing_Control_VV.HV                     :=                                             100;
No1.Dosing_Control_VV.SCD                    :=                                               1;

No1.Nox_Con_Out.MoNo                         :=                                               3;
No1.Nox_Con_Out.SlNo                         :=                                              22;
No1.Nox_Con_Out.ChNo                         :=                                              18;(*No.1 NOx con.                                 Control unit to Yard                                     *)
No1.Nox_Con_Out.Tag                          :=    'NOx11-401 '                                ;
No1.Nox_Con_Out.Name                         :=    'No.1 NOx con. '                            ;
No1.Nox_Con_Out.Unit                         :=    'ppm '                                      ;
No1.Nox_Con_Out.Typ                          :=    'AO '                                       ;
No1.Nox_Con_Out.LV                           :=                                               0;
No1.Nox_Con_Out.HV                           :=                                            2000;
No1.Nox_Con_Out.SCD                          :=                                               1;

No1.Dosing_Urea_Flowmeter_to_AMS.MoNo               :=                                               3;
No1.Dosing_Urea_Flowmeter_to_AMS.SlNo               :=                                              22;
No1.Dosing_Urea_Flowmeter_to_AMS.ChNo               :=                                              19;(*No.1 G/E Dosing urea flowmeter                Control unit to Yard                                     *)
No1.Dosing_Urea_Flowmeter_to_AMS.Tag                :=    'FM12-401'                                         ;
No1.Dosing_Urea_Flowmeter_to_AMS.Name               :=    'No.1 G/E Dosing urea flowmeter '           ;
No1.Dosing_Urea_Flowmeter_to_AMS.Unit               :=    'l/h '                                      ;
No1.Dosing_Urea_Flowmeter_to_AMS.Typ                :=    'AO '                                       ;
No1.Dosing_Urea_Flowmeter_to_AMS.LV                 :=                                               0;
No1.Dosing_Urea_Flowmeter_to_AMS.HV                 :=                                             120;
No1.Dosing_Urea_Flowmeter_to_AMS.SCD                :=                                               1;

No1.Reducing_Agent_Feedback.MoNo:=    	3	;
No1.Reducing_Agent_Feedback.SlNo:=    	22	;
No1.Reducing_Agent_Feedback.ChNo:=    	32	;	(* 	Reducing Agent Setpoint	    		 *)
No1.Reducing_Agent_Feedback.ENA_SF:=    FALSE	;
No1.Reducing_Agent_Feedback.HV	:=    	120	; (*1200	;3024s , 330; 131010s  *)
No1.Reducing_Agent_Feedback.LV	:=    	0	;
No1.Reducing_Agent_Feedback.Name:=    	 'Reducing Agent Feedback '	;
No1.Reducing_Agent_Feedback.SCD	:=    	1	;
No1.Reducing_Agent_Feedback.Tag	:=    	 '- '	;
No1.Reducing_Agent_Feedback.Typ	:=    	 'AO '	;
No1.Reducing_Agent_Feedback.Unit:=    	 'l/h '	;


END_PROGRAM