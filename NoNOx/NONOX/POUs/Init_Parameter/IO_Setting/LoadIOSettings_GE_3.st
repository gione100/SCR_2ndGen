PROGRAM LoadIOSettings_GE_3
(* $Id: FirstLoadIOSettings.pou 2018-02-12 $
$ Only run one time at program start process   $
Description: Initialize IO parameters information; range and description *)
VAR

END_VAR
(**************************DI ***)

No3.Engine_Running.Tag                       :=    'ENG10-203 '                                ;
No3.Engine_Running.Name                      :=    'No.3 G/E Run signal '                      ;
No3.Engine_Running.Unit                      :=    ' '                                         ;
No3.Engine_Running.Typ                       :=    'DI '                                       ;
No3.Engine_Running.MoNo                      :=                                               4;
No3.Engine_Running.ChNo                      :=                                               1;(*No.3 G/E Run signal                           Yard to Control unit                                     *)
No3.Engine_Running.SlNo                      :=                                              19;

No3.SCR_Allowed_Start.Tag                    :=    'SCR10-113 '                                ;
No3.SCR_Allowed_Start.Name                   :=    'No.3 G/E Tier III mode'              ;(*No.3 G/E SCR Allowed(Start)*)
No3.SCR_Allowed_Start.Unit                   :=    ' '                                         ;
No3.SCR_Allowed_Start.Typ                    :=    'DI '                                       ;
No3.SCR_Allowed_Start.MoNo                   :=                                               4;
No3.SCR_Allowed_Start.ChNo                   :=                                               2;(*No.3 G/E SCR Allowed(Start)                   Yard to Control unit                                     *)
No3.SCR_Allowed_Start.SlNo                   :=                                              19;

No3.SCR_Allowed_Stop.Tag                     :=    'SCR10-013 '                                ;
No3.SCR_Allowed_Stop.Name                    :=    'No.3 G/E Tier II mode'               ;(*No.3 G/E SCR Allowed(Stop)*)
No3.SCR_Allowed_Stop.Unit                    :=    ' '                                         ;
No3.SCR_Allowed_Stop.Typ                     :=    'DI '                                       ;
No3.SCR_Allowed_Stop.MoNo                    :=                                               4;
No3.SCR_Allowed_Stop.ChNo                    :=                                               3;(*No.3 G/E SCR Allowed(Stop)                    Yard to Control unit                                     *)
No3.SCR_Allowed_Stop.SlNo                    :=                                              19;

No3.SCR_Remote_Mode.Tag                      :=    'SCR00-203 '                                ;
No3.SCR_Remote_Mode.Name                     :=    'No.3 G/E SCR Remote mode'                 ;
No3.SCR_Remote_Mode.Unit                     :=    ' '                                         ;
No3.SCR_Remote_Mode.Typ                      :=    'DI '                                       ;
No3.SCR_Remote_Mode.MoNo                     :=                                               4;
No3.SCR_Remote_Mode.ChNo                     :=                                               4;(*No.3 G/E SCR Remote mode                      Front door to IO module                                  *)
No3.SCR_Remote_Mode.SlNo                     :=                                              19;

No3.Nox_Common_Alarm.Tag                     :=    'NT109350-2'                               ;
No3.Nox_Common_Alarm.Name                    :=    'No.3 G/E Nox sensor Alarm'                    ;
No3.Nox_Common_Alarm.Unit                    :=    ' '                                         ;
No3.Nox_Common_Alarm.Typ                     :=    'DI '                                       ;
No3.Nox_Common_Alarm.MoNo                    :=                                               4;
No3.Nox_Common_Alarm.ChNo                    :=                                               5;(*No.3 NOx common Alarm                         No.3 NOx analyzer to No.3 G/E Soot blower to Control uni *)
No3.Nox_Common_Alarm.SlNo                    :=                                              19;
No3.Nox_Common_Alarm.DLY                     :=    60;

(*
No3.Engage_SCR.Tag                           :=    'BV10-113 '                                 ;
No3.Engage_SCR.Name                          :=    'No.3 G/E Tier III preparation mode'   ;(*No.3 All flow through SCR(Engage SCR)*)
No3.Engage_SCR.Unit                          :=    ' '                                         ;
No3.Engage_SCR.Typ                           :=    'DI '                                       ;
No3.Engage_SCR.MoNo                          :=                                               4;
No3.Engage_SCR.ChNo                          :=                                               6;(*No.3 All flow through SCR(Engage SCR)        Yard to Control unit                                     *)
No3.Engage_SCR.SlNo                          :=                                              19;

No3.Bypass_Remote_Mode.Tag                   :=    'BV00-203 '                                 ;
No3.Bypass_Remote_Mode.Name                  :=    'No.3 Bypass Remote mode '        ;
No3.Bypass_Remote_Mode.Unit                  :=    ' '                                         ;
No3.Bypass_Remote_Mode.Typ                   :=    'DI '                                       ;
No3.Bypass_Remote_Mode.MoNo                  :=                                               4;
No3.Bypass_Remote_Mode.ChNo                  :=                                               7;(*No.3 Bypass Remote mode(????)             Front door to IO module                                  *)
No3.Bypass_Remote_Mode.SlNo                  :=                                              19;

No3.RSV_Open.Tag                             :=    'XC113301-02 '                              ;
No3.RSV_Open.Name                            :=    'No.3 RSV Feedback (Open) '                 ;
No3.RSV_Open.Unit                            :=    ' '                                         ;
No3.RSV_Open.Typ                             :=    'DI '                                       ;
No3.RSV_Open.MoNo                            :=                                               4;
No3.RSV_Open.ChNo                            :=                                               8;(*No.3 RSV Feedback (Open)                      No.3 RSV to Control unit                                 *)
No3.RSV_Open.SlNo                            :=                                              19;

No3.RSV_Close.Tag                            :=    'XC113301-03 '                              ;
No3.RSV_Close.Name                           :=    'No.3 RSV Feedback (Close) '                ;
No3.RSV_Close.Unit                           :=    ' '                                         ;
No3.RSV_Close.Typ                            :=    'DI '                                       ;
No3.RSV_Close.MoNo                           :=                                               4;
No3.RSV_Close.ChNo                           :=                                               9;(*No.3 RSV Feedback (Close)                     No.3 RSV to Control unit                                 *)
No3.RSV_Close.SlNo                           :=                                              19;

No3.RBV_Open.Tag                             :=    'XC113302-02 '                              ;
No3.RBV_Open.Name                            :=    'No.3 RBV Feedback (Open) '                 ;
No3.RBV_Open.Unit                            :=    ' '                                         ;
No3.RBV_Open.Typ                             :=    'DI '                                       ;
No3.RBV_Open.MoNo                            :=                                               4;
No3.RBV_Open.ChNo                            :=                                              10;(*No.3 RBV Feedback (Open)                      No.3 RBV to Control unit                                 *)
No3.RBV_Open.SlNo                            :=                                              19;

No3.RBV_Close.Tag                            :=    'XC113302-03 '                              ;
No3.RBV_Close.Name                           :=    'No.3 RBV Feedback (Close) '                ;
No3.RBV_Close.Unit                           :=    ' '                                         ;
No3.RBV_Close.Typ                            :=    'DI '                                       ;
No3.RBV_Close.MoNo                           :=                                               4;
No3.RBV_Close.ChNo                           :=                                              11;(*No.3 RBV Feedback (Close)                     No.3 RBV to Control unit                                 *)
No3.RBV_Close.SlNo                           :=                                              19;
*)
(**************************DO ***)
No3.SCR_Ready.Tag                            :=    'SCR11-203 '                                ;
No3.SCR_Ready.Name                           :=    'No.3 G/E SCR Ready '                       ;
No3.SCR_Ready.Unit                           :=    ' '                                         ;
No3.SCR_Ready.Typ                            :=    'DO '                                       ;
No3.SCR_Ready.MoNo                           :=                                               5;
No3.SCR_Ready.ChNo                           :=                                               1;(*No.3 G/E SCR Ready                            Control unit to Yard                                     *)
No3.SCR_Ready.SlNo                           :=                                              21;

No3.SCR_Active.Tag                           :=    'SCR11-223 '                                ;
No3.SCR_Active.Name                          :=    'No.3 G/E Tier III Active'                      ;(*No.3 G/E SCR Active *)
No3.SCR_Active.Unit                          :=    ' '                                         ;
No3.SCR_Active.Typ                           :=    'DO '                                       ;
No3.SCR_Active.MoNo                          :=                                               5;
No3.SCR_Active.ChNo                          :=                                               2;(*No.3 G/E SCR Active                           Control unit to Yard                                     *)
No3.SCR_Active.SlNo                          :=                                              21;

No3.Dosing_Urea_Sol_VV.Tag                   :=    'ZV103302 '                                 ;
No3.Dosing_Urea_Sol_VV.Name                  :=    'No.3 G/E Dosing urea Sol. VV '             ;
No3.Dosing_Urea_Sol_VV.Unit                  :=    ' '                                         ;
No3.Dosing_Urea_Sol_VV.Typ                   :=    'DO '                                       ;
No3.Dosing_Urea_Sol_VV.MoNo                  :=                                               5;
No3.Dosing_Urea_Sol_VV.ChNo                  :=                                               3;(*No.3 G/E Dosing urea Sol. VV                  Control unit to No.3 G/E Dosing unit                     *)
No3.Dosing_Urea_Sol_VV.SlNo                  :=                                              21;

No3.Dosing_Air_Sol_VV.Tag                    :=    'ZV103300 '                                 ;
No3.Dosing_Air_Sol_VV.Name                   :=    'No.3 G/E Dosing air Sol. VV '              ;
No3.Dosing_Air_Sol_VV.Unit                   :=    ' '                                         ;
No3.Dosing_Air_Sol_VV.Typ                    :=    'DO '                                       ;
No3.Dosing_Air_Sol_VV.MoNo                   :=                                               5;
No3.Dosing_Air_Sol_VV.ChNo                   :=                                               4;(*No.3 G/E Dosing air Sol. VV                   Control unit to No.3 G/E Dosing unit                     *)
No3.Dosing_Air_Sol_VV.SlNo                   :=                                              21;

No3.Dosing_Purging_Sol_VV.Tag                :=    'ZV103301 '                                 ;
No3.Dosing_Purging_Sol_VV.Name               :=    'No.3 G/E Dosing purging Sol. VV '          ;
No3.Dosing_Purging_Sol_VV.Unit               :=    ' '                                         ;
No3.Dosing_Purging_Sol_VV.Typ                :=    'DO '                                       ;
No3.Dosing_Purging_Sol_VV.MoNo               :=                                               5;
No3.Dosing_Purging_Sol_VV.ChNo               :=                                               5;(*No.3 G/E Dosing purging Sol. VV               Control unit to No.3 G/E Dosing unit                     *)
No3.Dosing_Purging_Sol_VV.SlNo               :=                                              21;

No3.Blower_No1_Sol_VV.Tag                    :=    'ZV104301 '                                 ;
No3.Blower_No1_Sol_VV.Name                   :=    'No.3 G/E Soot blower #1 Sol. VV '          ;
No3.Blower_No1_Sol_VV.Unit                   :=    ' '                                         ;
No3.Blower_No1_Sol_VV.Typ                    :=    'DO '                                       ;
No3.Blower_No1_Sol_VV.MoNo                   :=                                               5;
No3.Blower_No1_Sol_VV.ChNo                   :=                                               6;(*No.3 G/E Soot blower #1 Sol. VV               Control unit to No.3 G/E Soot blower                     *)
No3.Blower_No1_Sol_VV.SlNo                   :=                                              21;

No3.Blower_No2_Sol_VV.Tag                    :=    'ZV104302 '                                 ;
No3.Blower_No2_Sol_VV.Name                   :=    'No.3 G/E Soot blower #2 Sol. VV '          ;
No3.Blower_No2_Sol_VV.Unit                   :=    ' '                                         ;
No3.Blower_No2_Sol_VV.Typ                    :=    'DO '                                       ;
No3.Blower_No2_Sol_VV.MoNo                   :=                                               5;
No3.Blower_No2_Sol_VV.ChNo                   :=                                               7;(*No.3 G/E Soot blower #2 Sol. VV               Control unit to No.3 G/E Soot blower                     *)
No3.Blower_No2_Sol_VV.SlNo                   :=                                              21;

No3.Blower_No3_Sol_VV.Tag                    :=    'ZV104303 '                                 ;
No3.Blower_No3_Sol_VV.Name                   :=    'No.3 G/E Soot blower #3 Sol. VV '          ;
No3.Blower_No3_Sol_VV.Unit                   :=    ' '                                         ;
No3.Blower_No3_Sol_VV.Typ                    :=    'DO '                                       ;
No3.Blower_No3_Sol_VV.MoNo                   :=                                               5;
No3.Blower_No3_Sol_VV.ChNo                   :=                                               8;(*No.3 G/E Soot blower #3 Sol. VV               Control unit to No.3 G/E Soot blower                     *)
No3.Blower_No3_Sol_VV.SlNo                   :=                                              21;

No3.Blower_No4_Sol_VV.Tag                    :=    'ZV104304 '                                 ;
No3.Blower_No4_Sol_VV.Name                   :=    'No.3 G/E Soot blower #4 Sol. VV '          ;
No3.Blower_No4_Sol_VV.Unit                   :=    ' '                                         ;
No3.Blower_No4_Sol_VV.Typ                    :=    'DO '                                       ;
No3.Blower_No4_Sol_VV.MoNo                   :=                                               5;
No3.Blower_No4_Sol_VV.ChNo                   :=                                               9;(*No.3 G/E Soot blower #4 Sol. VV Control unit to No.3 G/E Soot blower *)
No3.Blower_No4_Sol_VV.SlNo                   :=                                              21;

No3.Bypass_Sys_Ready.Tag                     :=    'BV11-203 '                                 ;
No3.Bypass_Sys_Ready.Name                    :=    'No.3 G/E Bypass system Ready'                   ;
No3.Bypass_Sys_Ready.Unit                    :=    ' '                                         ;
No3.Bypass_Sys_Ready.Typ                     :=    'DO '                                       ;
No3.Bypass_Sys_Ready.MoNo                    :=                                               5;
No3.Bypass_Sys_Ready.ChNo                    :=                                              10;(*No.3 Bypass Sys. Ready                        Control unit to Yard                                     *)
No3.Bypass_Sys_Ready.SlNo                    :=                                              21;

No3.Bypass_Sys_Active.Tag                    :=    'BV11-223 '                                 ;
No3.Bypass_Sys_Active.Name                   :=    'No.3 G/E Tier III preparation Active';(*No.3 Bypass Sys. Active*)
No3.Bypass_Sys_Active.Unit                   :=    ' '                                         ;
No3.Bypass_Sys_Active.Typ                    :=    'DO '                                       ;
No3.Bypass_Sys_Active.MoNo                   :=                                               5;
No3.Bypass_Sys_Active.ChNo                   :=                                              11;(*No.3 Bypass Sys. Active(All flow through SC   Control unit to Yard                                     *)
No3.Bypass_Sys_Active.SlNo                   :=                                              21;

No3.RSV_Open_Cmd.Tag                         :=    'XC113301-01 '                              ;
No3.RSV_Open_Cmd.Name                        :=    'No.3 RSV Setpoint (open=0)'                        ;
No3.RSV_Open_Cmd.Unit                        :=    ' '                                         ;
No3.RSV_Open_Cmd.Typ                         :=    'DO '                                       ;
No3.RSV_Open_Cmd.MoNo                        :=                                               5;
No3.RSV_Open_Cmd.ChNo                        :=                                              12;(*No.3 RSV Setpoint                             Control unit  to No.3 RSV                                *)
No3.RSV_Open_Cmd.SlNo                        :=                                              21;

No3.RBV_Open_Cmd.Tag                         :=    'XC113302-01 '                              ;
No3.RBV_Open_Cmd.Name                        :=    'No.3 RBV Setpoint (open=0)'                        ;
No3.RBV_Open_Cmd.Unit                        :=    ' '                                         ;
No3.RBV_Open_Cmd.Typ                         :=    'DO '                                       ;
No3.RBV_Open_Cmd.MoNo                        :=                                               5;
No3.RBV_Open_Cmd.ChNo                        :=                                              13;(*No.3 RBV Setpoint                             Control unit to No.3 RBV                                 *)
No3.RBV_Open_Cmd.SlNo                        :=                                              21;

(****************************AI ********)
No3.Engine_Load.Tag                          :=    'ENG10-403 '                                ;
No3.Engine_Load.Name                         :=    'No.3 G/E Load signal '                     ;
No3.Engine_Load.Unit                         :=    '% '                                        ;
No3.Engine_Load.Typ                          :=    'AI '                                       ;
No3.Engine_Load.MoNo                         :=                                               5;
No3.Engine_Load.ChNo                         :=                                               1;(*No.3 G/E Load signal                          Yard to Control unit                                     *)
No3.Engine_Load.SlNo                         :=                                              24;
No3.Engine_Load.LV                           :=                                               0;
No3.Engine_Load.HV                           :=                                             120;
No3.Engine_Load.ENA_SF                       :=                       TRUE                     ;
No3.Engine_Load.SCD                          :=                                               1;

No3.Dosing_Urea_Flowmeter.Tag                :=    'FT103356 '                                 ;
No3.Dosing_Urea_Flowmeter.Name               :=    'No.3 G/E Dosing urea flowmeter '           ;
No3.Dosing_Urea_Flowmeter.Unit               :=    'l/h '                                      ;
No3.Dosing_Urea_Flowmeter.Typ                :=    'AI '                                       ;
No3.Dosing_Urea_Flowmeter.MoNo               :=                       5;
No3.Dosing_Urea_Flowmeter.ChNo               :=                       2;(*No.3 G/E Dosing urea flowmeter                No.3 G/E Dosing unit to Control unit                     *)
No3.Dosing_Urea_Flowmeter.SlNo               :=                       24;
No3.Dosing_Urea_Flowmeter.LV                 :=                       0;
No3.Dosing_Urea_Flowmeter.HV                 :=                       60;
No3.Dosing_Urea_Flowmeter.VLL                :=                       70;
No3.Dosing_Urea_Flowmeter.VLO                :=                       80;
No3.Dosing_Urea_Flowmeter.VHI                :=                      120;
No3.Dosing_Urea_Flowmeter.VHH                :=                      130;
No3.Dosing_Urea_Flowmeter.ENA_LL             :=                       TRUE;
No3.Dosing_Urea_Flowmeter.ENA_LO             :=                       TRUE;
No3.Dosing_Urea_Flowmeter.ENA_HI             :=                       TRUE;
No3.Dosing_Urea_Flowmeter.ENA_HH             :=                       TRUE;
No3.Dosing_Urea_Flowmeter.DLY_HH             :=                       100;
No3.Dosing_Urea_Flowmeter.DLY_HI             :=                       100;
No3.Dosing_Urea_Flowmeter.DLY_LO             :=                       100;
No3.Dosing_Urea_Flowmeter.DLY_LL             :=                       100;
No3.Dosing_Urea_Flowmeter.ENA_SF             :=                       TRUE;
No3.Dosing_Urea_Flowmeter.SCD                :=                       1;

No3.Dosing_Air_Flowmeter.Tag                 :=    'FT#03351 '                                 ;
No3.Dosing_Air_Flowmeter.Name                :=    'No.3 G/E Dosing air flowmeter(Option) '    ;
No3.Dosing_Air_Flowmeter.Unit                :=    'l/h '                                      ;
No3.Dosing_Air_Flowmeter.Typ                 :=    'AI '                                       ;
No3.Dosing_Air_Flowmeter.MoNo                :=                                               5;
No3.Dosing_Air_Flowmeter.ChNo                :=                                               3;(*No.3 G/E Dosing air flowmeter(Option)         No.3 G/E Dosing unit to Control unit                     *)
No3.Dosing_Air_Flowmeter.SlNo                :=                                              24;
No3.Dosing_Air_Flowmeter.LV                  :=                                               0;
No3.Dosing_Air_Flowmeter.HV                  :=                                             100;
No3.Dosing_Air_Flowmeter.ENA_SF              :=                       FALSE                     ;
No3.Dosing_Air_Flowmeter.SCD                 :=                                               1;

No3.Nox_Concentration.Tag                    :=    'NT109350-1 '                               ;
No3.Nox_Concentration.Name                   :=    'No.3 NOx concentration '                   ;
No3.Nox_Concentration.Unit                   :=    'ppm '                                      ;
No3.Nox_Concentration.Typ                    :=    'AI '                                       ;
No3.Nox_Concentration.MoNo                   :=                                               5;
No3.Nox_Concentration.ChNo                   :=                                               4;(*No.3 NOx concentration                        No.3 NOx analyzer to  No.3 G/E Soot blower to Control un *)
No3.Nox_Concentration.SlNo                   :=                                              24;
No3.Nox_Concentration.LV                     :=                                               0;
No3.Nox_Concentration.HV                     :=                                            2000;
No3.Nox_Concentration.ENA_SF                 :=                       TRUE                     ;
No3.Nox_Concentration.SCD                    :=                                               1;

No3.Dosing_Urea_Inlet_PT.Tag                 :=    'PT103354 '                                 ;
No3.Dosing_Urea_Inlet_PT.Name                :=    'No.3 G/E Dosing  urea inlet PT '           ;
No3.Dosing_Urea_Inlet_PT.Unit                :=    'bar '                                      ;
No3.Dosing_Urea_Inlet_PT.Typ                 :=    'AI '                                       ;
No3.Dosing_Urea_Inlet_PT.MoNo                :=                                               5;
No3.Dosing_Urea_Inlet_PT.ChNo                :=                                               5;(*No.3 G/E Dosing  urea inlet PT                No.3 G/E Dosing unit to Control unit                     *)
No3.Dosing_Urea_Inlet_PT.SlNo                :=                                              24;
No3.Dosing_Urea_Inlet_PT.LV                  :=                                               0;
No3.Dosing_Urea_Inlet_PT.HV                  :=                                              16;
No3.Dosing_Urea_Inlet_PT.VLO                 :=                                               5;
No3.Dosing_Urea_Inlet_PT.VLL                 :=                                               4;
No3.Dosing_Urea_Inlet_PT.ENA_SF              :=                       TRUE                     ;
No3.Dosing_Urea_Inlet_PT.ENA_LL              :=                       TRUE                     ;
No3.Dosing_Urea_Inlet_PT.ENA_LO              :=                       TRUE                     ;
No3.Dosing_Urea_Inlet_PT.DLY_LL              :=                                               30;
No3.Dosing_Urea_Inlet_PT.DLY_LO              :=                                               30;
No3.Dosing_Urea_Inlet_PT.SCD                 :=                                              1;

No3.Dosing_Urea_Outlet_PT.Tag                :=    'PT103357 '                                 ;
No3.Dosing_Urea_Outlet_PT.Name               :=    'No.3 G/E Dosing urea outlet PT '           ;
No3.Dosing_Urea_Outlet_PT.Unit               :=    'bar '                                      ;
No3.Dosing_Urea_Outlet_PT.Typ                :=    'AI '                                       ;
No3.Dosing_Urea_Outlet_PT.MoNo               :=                                               5;
No3.Dosing_Urea_Outlet_PT.ChNo               :=                                               6;(*No.3 G/E Dosing urea outlet PT                No.3 G/E Dosing unit to Control unit                     *)
No3.Dosing_Urea_Outlet_PT.SlNo               :=                                              24;
No3.Dosing_Urea_Outlet_PT.LV                 :=                                               0;
No3.Dosing_Urea_Outlet_PT.HV                 :=                                              16;
No3.Dosing_Urea_Outlet_PT.ENA_SF             :=                       TRUE                     ;
No3.Dosing_Urea_Outlet_PT.SCD                :=                                               1;

No3.Dosing_Air_Inlet_PT.Tag                  :=    'PT103350 '                                 ;
No3.Dosing_Air_Inlet_PT.Name                 :=    'No.3 G/E Dosing air inlet PT '             ;
No3.Dosing_Air_Inlet_PT.Unit                 :=    'bar '                                      ;
No3.Dosing_Air_Inlet_PT.Typ                  :=    'AI '                                       ;
No3.Dosing_Air_Inlet_PT.MoNo                 :=                                               5;
No3.Dosing_Air_Inlet_PT.ChNo                 :=                                               7;(*No.3 G/E Dosing air inlet PT                  No.3 G/E Dosing unit to Control unit                     *)
No3.Dosing_Air_Inlet_PT.SlNo                 :=                                              24;
No3.Dosing_Air_Inlet_PT.LV                   :=                                               0;
No3.Dosing_Air_Inlet_PT.HV                   :=                                              16;
No3.Dosing_Air_Inlet_PT.VLL                  :=                                             3.5;
No3.Dosing_Air_Inlet_PT.VLO                  :=                                               4;
No3.Dosing_Air_Inlet_PT.ENA_SF               :=                       TRUE                     ;
No3.Dosing_Air_Inlet_PT.ENA_LL               :=                       TRUE                     ;
No3.Dosing_Air_Inlet_PT.ENA_LO               :=                       TRUE                     ;
No3.Dosing_Air_Inlet_PT.DLY_LL               :=                                               10;
No3.Dosing_Air_Inlet_PT.DLY_LO               :=                                               10;
No3.Dosing_Air_Inlet_PT.SCD                  :=                                              10;

No3.Dosing_Air_Outlet_PT.Tag                 :=    'PT103352 '                                 ;
No3.Dosing_Air_Outlet_PT.Name                :=    'No.3 G/E Dosing air outlet PT '            ;
No3.Dosing_Air_Outlet_PT.Unit                :=    'bar '                                      ;
No3.Dosing_Air_Outlet_PT.Typ                 :=    'AI '                                       ;
No3.Dosing_Air_Outlet_PT.MoNo                :=                                               5;
No3.Dosing_Air_Outlet_PT.ChNo                :=                                               8;(*No.3 G/E Dosing air outlet PT                 No.3 G/E Dosing unit to Control unit                     *)
No3.Dosing_Air_Outlet_PT.SlNo                :=                                              24;
No3.Dosing_Air_Outlet_PT.LV                  :=                                               0;
No3.Dosing_Air_Outlet_PT.HV                  :=                                              16;
No3.Dosing_Air_Outlet_PT.VLL                 :=                                             2.5;
No3.Dosing_Air_Outlet_PT.VLO                 :=                                               3;
No3.Dosing_Air_Outlet_PT.ENA_SF              :=                       TRUE                     ;
No3.Dosing_Air_Outlet_PT.ENA_LL              :=                       TRUE                     ;
No3.Dosing_Air_Outlet_PT.ENA_LO              :=                       TRUE                     ;
No3.Dosing_Air_Outlet_PT.DLY_LL              :=                                               10;
No3.Dosing_Air_Outlet_PT.DLY_LO              :=                                               10;
No3.Dosing_Air_Outlet_PT.SCD                 :=                                              10;

No3.Chamber_Inlet_Temp.Tag                   :=    'TC105350 '                                 ;
No3.Chamber_Inlet_Temp.Name                  :=    'No.3 G/E Chamber inlet TEMP '              ;
No3.Chamber_Inlet_Temp.Unit                  :=    'degC '                                      ;
No3.Chamber_Inlet_Temp.Typ                   :=    'AI '                                       ;
No3.Chamber_Inlet_Temp.MoNo                  :=                                               5;
No3.Chamber_Inlet_Temp.ChNo                  :=                                               9;(*No.3 G/E Chamber inlet TEMP                   No.3 G/E Chamber to No.3 G/E Soot blower to Control unit *)
No3.Chamber_Inlet_Temp.SlNo                  :=                                              24;
No3.Chamber_Inlet_Temp.LV                    :=                                               0;
No3.Chamber_Inlet_Temp.HV                    :=                                             600;
(*No3.Chamber_Inlet_Temp.VLL                   :=                                             285;
No3.Chamber_Inlet_Temp.VLO                   :=                                             290;*)
No3.Chamber_Inlet_Temp.VHI                   :=                                             400;
No3.Chamber_Inlet_Temp.VHH                   :=                                             420;
No3.Chamber_Inlet_Temp.ENA_SF                :=                       TRUE                     ;
No3.Chamber_Inlet_Temp.ENA_LL                :=                       TRUE                     ;
No3.Chamber_Inlet_Temp.ENA_LO                :=                       TRUE                     ;
No3.Chamber_Inlet_Temp.ENA_HI                :=                       TRUE                     ;
No3.Chamber_Inlet_Temp.ENA_HH                :=                       TRUE                     ;
No3.Chamber_Inlet_Temp.DLY_HH                :=                                              60;
No3.Chamber_Inlet_Temp.DLY_HI                :=                                              60;
No3.Chamber_Inlet_Temp.DLY_LO                :=                                              60;
No3.Chamber_Inlet_Temp.DLY_LL                :=                                              60;
No3.Chamber_Inlet_Temp.SCD                   :=                                              1;

No3.Chamber_Outlet_Temp.Tag                  :=    'TC105351 '                                 ;
No3.Chamber_Outlet_Temp.Name                 :=    'No.3 G/E Chamber outlet TEMP '             ;
No3.Chamber_Outlet_Temp.Unit                 :=    'degC '                                      ;
No3.Chamber_Outlet_Temp.Typ                  :=    'AI '                                       ;
No3.Chamber_Outlet_Temp.MoNo                 :=                                               5;
No3.Chamber_Outlet_Temp.ChNo                 :=                                              10;(*No.3 G/E Chamber outlet TEMP                  No.3 G/E Chamber to No.3 G/E Soot blower to Control unit *)
No3.Chamber_Outlet_Temp.SlNo                 :=                                              24;
No3.Chamber_Outlet_Temp.LV                   :=                                               0;
No3.Chamber_Outlet_Temp.HV                   :=                                             600;

No3.Chamber_Outlet_Temp.VLL                  :=                                             285;
No3.Chamber_Outlet_Temp.VLO                  :=                                             290;
No3.Chamber_Outlet_Temp.VHI                  :=                                             400;
No3.Chamber_Outlet_Temp.VHH                  :=                                             420;
No3.Chamber_Outlet_Temp.ENA_SF               :=                       TRUE                     ;
No3.Chamber_Outlet_Temp.ENA_LL               :=                       TRUE                     ;
No3.Chamber_Outlet_Temp.ENA_LO               :=                       TRUE                     ;
No3.Chamber_Outlet_Temp.ENA_HI               :=                       TRUE                     ;
No3.Chamber_Outlet_Temp.ENA_HH               :=                       TRUE                     ;
No3.Chamber_Outlet_Temp.DLY_HH               :=                                              60;
No3.Chamber_Outlet_Temp.DLY_HI               :=                                              60;
No3.Chamber_Outlet_Temp.DLY_LO               :=                                              60;
No3.Chamber_Outlet_Temp.DLY_LL               :=                                              60;
No3.Chamber_Outlet_Temp.SCD                  :=                                               1;

No3.Blower_Air_Inlet_PT.Tag                  :=    'PT104351 '                                 ;
No3.Blower_Air_Inlet_PT.Name                 :=    'No.3 G/E Soot blower air inlet PT '        ;
No3.Blower_Air_Inlet_PT.Unit                 :=    'bar '                                      ;
No3.Blower_Air_Inlet_PT.Typ                  :=    'AI '                                       ;
No3.Blower_Air_Inlet_PT.MoNo                 :=                                               5;
No3.Blower_Air_Inlet_PT.ChNo                 :=                                              11;(*No.3 G/E Soot blower air inlet PT             No.3 G/E Soot blower to Control unit                     *)
No3.Blower_Air_Inlet_PT.SlNo                 :=                                              24;
No3.Blower_Air_Inlet_PT.LV                   :=                                               0;
No3.Blower_Air_Inlet_PT.HV                   :=                                              16;
No3.Blower_Air_Inlet_PT.VLL                  :=                                               1;
No3.Blower_Air_Inlet_PT.VLO                  :=                                               2;
No3.Blower_Air_Inlet_PT.ENA_SF               :=                       TRUE                     ;
No3.Blower_Air_Inlet_PT.ENA_LL               :=                       TRUE                     ;
No3.Blower_Air_Inlet_PT.ENA_LO               :=                       TRUE                     ;
No3.Blower_Air_Inlet_PT.DLY_LL               :=                                               10;
No3.Blower_Air_Inlet_PT.DLY_LO               :=                                               10;
No3.Blower_Air_Inlet_PT.SCD                  :=                                               1;

No3.Chamber_PDT.Tag                          :=    'PDT104350 '                                ;
No3.Chamber_PDT.Name                         :=    'No.3 G/E Chamber PDT '                     ;
No3.Chamber_PDT.Unit                         :=    'mbar '                                     ;
No3.Chamber_PDT.Typ                          :=    'AI '                                       ;
No3.Chamber_PDT.MoNo                         :=                                               5;
No3.Chamber_PDT.ChNo                         :=                                              12;(*No.3 G/E Chamber PDT                          No.3 G/E Soot blower to Control unit                     *)
No3.Chamber_PDT.SlNo                         :=                                              24;
No3.Chamber_PDT.LV                           :=                                               0;
No3.Chamber_PDT.HV                           :=                                             100;
No3.Chamber_PDT.VHH                          :=                                              15;
No3.Chamber_PDT.VHI                          :=                                              10;
No3.Chamber_PDT.VLO                          :=                                             0.5;
No3.Chamber_PDT.ENA_SF                       :=                       TRUE                     ;
No3.Chamber_PDT.ENA_LO                       :=                       TRUE                     ;
No3.Chamber_PDT.ENA_HI                       :=                       TRUE                     ;
No3.Chamber_PDT.ENA_HH                       :=                       TRUE                     ;
No3.Chamber_PDT.DLY_LO                       :=                                               300;
No3.Chamber_PDT.DLY_HI                       :=                                               60;
No3.Chamber_PDT.DLY_HH                       :=                                               60;
No3.Chamber_PDT.SCD                          :=                                               1;

No3.RBV_PDT.Tag                              :=    'PDT113350 '                                ;
No3.RBV_PDT.Name                             :=    'No.3 RBV PDT '                             ;
No3.RBV_PDT.Unit                             :=    'mbar '                                     ;
No3.RBV_PDT.Typ                              :=    'AI '                                       ;
No3.RBV_PDT.MoNo                             :=                        5;
No3.RBV_PDT.ChNo                             :=                        13;(*No.3 RBV PDT                                  No.3 RBV to Control unit                                 *)
No3.RBV_PDT.SlNo                             :=                        24;
No3.RBV_PDT.LV                               :=                        0;
No3.RBV_PDT.HV                               :=                       100;
No3.RBV_PDT.VHI                              :=                       17;
No3.RBV_PDT.VHH                              :=                       20;
No3.RBV_PDT.ENA_SF                           :=                       FALSE                     ;
No3.RBV_PDT.ENA_HI                           :=                       TRUE                     ;
No3.RBV_PDT.ENA_HH                           :=                       TRUE                     ;
No3.RBV_PDT.DLY_HI                           :=                       60;
No3.RBV_PDT.DLY_HH                           :=                       60;
No3.RBV_PDT.SCD                              :=                                               1;

No3.Reducing_Agent_Setpoint.MoNo                 :=    5;
No3.Reducing_Agent_Setpoint.SlNo                 :=    24;
No3.Reducing_Agent_Setpoint.ChNo                 :=    16;
No3.Reducing_Agent_Setpoint.Tag                  :=    '-'                                 ;
No3.Reducing_Agent_Setpoint.Name                 :=    'No.3 G/E Reducing Agent Setpoint '             ;
No3.Reducing_Agent_Setpoint.Unit                 :=    'l/h  '                                      ;
No3.Reducing_Agent_Setpoint.Typ                  :=    'AI '                                       ;
No3.Reducing_Agent_Setpoint.LV                   :=    0;
No3.Reducing_Agent_Setpoint.HV                   :=    60;
No3.Reducing_Agent_Setpoint.ENA_SF               :=    FALSE                     ;
No3.Reducing_Agent_Setpoint.SCD                  :=    1;

No3.Dosing_Control_VV.MoNo                   :=                                               5;
No3.Dosing_Control_VV.SlNo                   :=                                              24;
No3.Dosing_Control_VV.ChNo                   :=                                              17;(*No.3 G/E Dosing urea control VV               Control unit to No.3 G/E Dosing unit                     *)
No3.Dosing_Control_VV.Tag                    :=    'XC103303 '                                 ;
No3.Dosing_Control_VV.Name                   :=    'No.3 G/E Dosing urea control VV '          ;
No3.Dosing_Control_VV.Unit                   :=    '% '                                        ;
No3.Dosing_Control_VV.Typ                    :=    'AO '                                       ;
No3.Dosing_Control_VV.LV                     :=                                               0;
No3.Dosing_Control_VV.HV                     :=                                             100;
No3.Dosing_Control_VV.SCD                    :=                                               1;

No3.Nox_Con_Out.MoNo                         :=                                               5;
No3.Nox_Con_Out.SlNo                         :=                                              24;
No3.Nox_Con_Out.ChNo                         :=                                              18;(*No.3 NOx con.                                 Control unit to Yard                                     *)
No3.Nox_Con_Out.Tag                          :=    'NOx11-403 '                                ;
No3.Nox_Con_Out.Name                         :=    'No.3 G/E NOx concentration'                            ;
No3.Nox_Con_Out.Unit                         :=    'ppm '                                      ;
No3.Nox_Con_Out.Typ                          :=    'AO '                                       ;
No3.Nox_Con_Out.LV                           :=                                               0;
No3.Nox_Con_Out.HV                           :=                                            2000;
No3.Nox_Con_Out.SCD                          :=                                               1;

No3.Dosing_Urea_Flowmeter_to_AMS.MoNo               :=                                               5;
No3.Dosing_Urea_Flowmeter_to_AMS.SlNo               :=                                              24;
No3.Dosing_Urea_Flowmeter_to_AMS.ChNo               :=                                              19;(*No.3 G/E Dosing urea flowmeter                Control unit to Yard                                     *)
No3.Dosing_Urea_Flowmeter_to_AMS.Tag                :=    'FM12-403'                                         ;
No3.Dosing_Urea_Flowmeter_to_AMS.Name               :=    'No.3 G/E Dosing urea flowmeter to AMS'           ;
No3.Dosing_Urea_Flowmeter_to_AMS.Unit               :=    'l/h '                                      ;
No3.Dosing_Urea_Flowmeter_to_AMS.Typ                :=    'AO '                                       ;
No3.Dosing_Urea_Flowmeter_to_AMS.LV                 :=                                               0;
No3.Dosing_Urea_Flowmeter_to_AMS.HV                 :=                                             60;
No3.Dosing_Urea_Flowmeter_to_AMS.SCD                :=                                               1;

No3.Reducing_Agent_Feedback.MoNo:=    	5	;
No3.Reducing_Agent_Feedback.SlNo:=    	24	;
No3.Reducing_Agent_Feedback.ChNo:=    	32	;	(* 	Reducing Agent Setpoint	    		 *)
No3.Reducing_Agent_Feedback.ENA_SF:=    FALSE	;
No3.Reducing_Agent_Feedback.HV	:=    	60	; (*1200	;3024s , 330; 131010s  *)
No3.Reducing_Agent_Feedback.LV	:=    	0	;
No3.Reducing_Agent_Feedback.Name:=    	 'Reducing Agent Feedback '	;
No3.Reducing_Agent_Feedback.SCD	:=    	1	;
No3.Reducing_Agent_Feedback.Tag	:=    	 '- '	;
No3.Reducing_Agent_Feedback.Typ	:=    	 'AO '	;
No3.Reducing_Agent_Feedback.Unit:=    	 'l/h '	;
END_PROGRAM