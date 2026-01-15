PROGRAM FirstLoadIOSettings_GE_CMN
(* $Id: FirstLoadIOSettings.pou 2018-02-12 $
$ Only run one time at program start process   $
Description: Initialize IO parameters information; range and description *)
VAR

END_VAR
(*
CMN.GE_Emcy_Stop_Cmd_Local.Tag                        :=    '?'                                 ;
CMN.GE_Emcy_Stop_Cmd_Local.Name                       :=    'G/E SCR Emcy stop cmd.(From local) '                   ;
CMN.GE_Emcy_Stop_Cmd_Local.Unit                       :=    ' '                                         ;
CMN.GE_Emcy_Stop_Cmd_Local.Typ                        :=    'DI '                                       ;
CMN.GE_Emcy_Stop_Cmd_Local.MoNo                       :=                                               3;
CMN.GE_Emcy_Stop_Cmd_Local.ChNo                       :=                                              15;(*G/E SCR Emcy stop cmd.                    local                                 *)
CMN.GE_Emcy_Stop_Cmd_Local.SlNo                       :=                                              18;
*)

CMN.GE_Emcy_Stop_Cmd_Panel.Tag                  :=    'SCR00-912'                                 ;
CMN.GE_Emcy_Stop_Cmd_Panel.Name                 :=   'G/E SCR Emcy stop cmd.(From Panel)'              ;
CMN.GE_Emcy_Stop_Cmd_Panel.Unit                 :=    ' '                                         ;
CMN.GE_Emcy_Stop_Cmd_Panel.Typ                  :=    'DI '                                       ;
CMN.GE_Emcy_Stop_Cmd_Panel.MoNo                 :=                                               3;
CMN.GE_Emcy_Stop_Cmd_Panel.ChNo                 :=                                              12;(*G/E SCR Emcy stop cmd.                        Front door to IO module                                      *)
CMN.GE_Emcy_Stop_Cmd_Panel.SlNo                 :=                                              18;
CMN.GE_Emcy_Stop_Cmd_Panel.DLY                 :=0;

CMN.GE_Emcy_Stop_Cmd_Bridge.Tag                 :=    'SCR10-914'                                 ;
CMN.GE_Emcy_Stop_Cmd_Bridge.Name                :=    'G/E SCR Emcy Stop cmd.(From Bridge)'              ;
CMN.GE_Emcy_Stop_Cmd_Bridge.Unit                :=    ' '                                         ;
CMN.GE_Emcy_Stop_Cmd_Bridge.Typ                 :=    'DI '                                       ;
CMN.GE_Emcy_Stop_Cmd_Bridge.MoNo                :=                                               3;
CMN.GE_Emcy_Stop_Cmd_Bridge.ChNo                :=                                              13;(*Em'cy Stop cmd(from Bridge)                   Bridge to Control unit                                   *)
CMN.GE_Emcy_Stop_Cmd_Bridge.SlNo                :=                                              18;
CMN.GE_Emcy_Stop_Cmd_Bridge.DLY                 :=0;

CMN.GE_Emcy_Stop_Cmd_ECR.Tag                    :=    'SCR10-913'                                 ;
CMN.GE_Emcy_Stop_Cmd_ECR.Name                   :=    'G/E SCR Emcy Stop cmd.(From ECR)'                 ;
CMN.GE_Emcy_Stop_Cmd_ECR.Unit                   :=    ' '                                         ;
CMN.GE_Emcy_Stop_Cmd_ECR.Typ                    :=    'DI '                                       ;
CMN.GE_Emcy_Stop_Cmd_ECR.MoNo                   :=                                               3;
CMN.GE_Emcy_Stop_Cmd_ECR.ChNo                   :=                                              14;(*Em'cy Stop cmd(from ECR)                      ECR to Control unit                                      *)
CMN.GE_Emcy_Stop_Cmd_ECR.SlNo                   :=                                              18;
CMN.GE_Emcy_Stop_Cmd_ECR.DLY                 :=0;

CMN.SCR_Shunt_Trip.Tag                       :=    'SCR00-808 '                                ;
CMN.SCR_Shunt_Trip.Name                      :=    'SCR shunt trip '                           ;
CMN.SCR_Shunt_Trip.Unit                      :=    ' '                                         ;
CMN.SCR_Shunt_Trip.Typ                       :=    'DI '                                       ;
CMN.SCR_Shunt_Trip.MoNo                      :=                                               3;
CMN.SCR_Shunt_Trip.ChNo                      :=                                              16;(*SCR shunt trip                                Internal relay to IO module                              *)
CMN.SCR_Shunt_Trip.SlNo                      :=                                              18;


CMN.Transfer_Pump_Auto.Tag                   :=    'SCR00-200 '                                ;
CMN.Transfer_Pump_Auto.Name                  :=    'Transfer pump Auto mode '                  ;
CMN.Transfer_Pump_Auto.Unit                  :=    ' '                                         ;
CMN.Transfer_Pump_Auto.Typ                   :=    'DI '                                       ;
CMN.Transfer_Pump_Auto.MoNo                  :=                                               3;
CMN.Transfer_Pump_Auto.ChNo                  :=                                              28;(*Transfer pump Auto mode                       Front door to IO module                                  *)
CMN.Transfer_Pump_Auto.SlNo                  :=                                              18;

CMN.Transfer_Urea_Inlet_PDS.Tag              :=    'PDS007050 '                                ;
CMN.Transfer_Urea_Inlet_PDS.Name             :=    'Transfer  urea inlet PDS '                 ;
CMN.Transfer_Urea_Inlet_PDS.Unit             :=    'bar '                                      ;
CMN.Transfer_Urea_Inlet_PDS.Typ              :=    'DI '                                       ;
CMN.Transfer_Urea_Inlet_PDS.MoNo             :=                                               3;
CMN.Transfer_Urea_Inlet_PDS.ChNo             :=                                              29;(*Transfer  urea inlet PDS                      Transfer unit to Control unit                            *)
CMN.Transfer_Urea_Inlet_PDS.SlNo             :=                                              18;

CMN.Reset_Alarm.Tag                          :=    'BV00-900 '                                 ;
CMN.Reset_Alarm.Name                         :=    'G/E Alarm Reset'                              ;
CMN.Reset_Alarm.Unit                         :=    ' '                                         ;
CMN.Reset_Alarm.Typ                          :=    'DI '                                       ;
CMN.Reset_Alarm.MoNo                         :=                                               3;
CMN.Reset_Alarm.ChNo                         :=                                              30;(*Reset Alarm                                   Yard to Control unit                                     *)
CMN.Reset_Alarm.SlNo                         :=                                              18;
CMN.Reset_Alarm.DLY                         :=                                              0;

CMN.GE_Low_Sulfur_Fuel_Supplied.Tag          :=    'ENG10-702'                                 ;
CMN.GE_Low_Sulfur_Fuel_Supplied.Name         :=    'G/E Low Sulfur fuel supplied'                              ;
CMN.GE_Low_Sulfur_Fuel_Supplied.Unit         :=    ' '                                         ;
CMN.GE_Low_Sulfur_Fuel_Supplied.Typ          :=    'DI '                                       ;
CMN.GE_Low_Sulfur_Fuel_Supplied.MoNo         :=                                               3;
CMN.GE_Low_Sulfur_Fuel_Supplied.ChNo         :=                                              31;(*Reset Alarm                                   Yard to Control unit                                     *)
CMN.GE_Low_Sulfur_Fuel_Supplied.SlNo         :=                                              18;


CMN.GE_SCR_Common_Alarm_Lamp.Tag             :=    'SCR01-382'                                ;
CMN.GE_SCR_Common_Alarm_Lamp.Name            :=    'G/E SCR common Alarm LAMP'                ;
CMN.GE_SCR_Common_Alarm_Lamp.Unit            :=    ' '                                         ;
CMN.GE_SCR_Common_Alarm_Lamp.Typ             :=    'DO '                                       ;
CMN.GE_SCR_Common_Alarm_Lamp.MoNo            :=                                               4;
CMN.GE_SCR_Common_Alarm_Lamp.ChNo            :=                                              14;(*G/E SCR common Alarm LAMP                     IO module to ESD                                         *)
CMN.GE_SCR_Common_Alarm_Lamp.SlNo            :=                                              20;
CMN.GE_SCR_Common_Alarm_Lamp.DLY                 :=                                              0;

CMN.GE_Common_Alarm_Buzzer.Tag                  :=    'SCR01-390'                                ;
CMN.GE_Common_Alarm_Buzzer.Name                 :=    'G/E SCR Common Alarm Buzzer'                      ;
CMN.GE_Common_Alarm_Buzzer.Unit                 :=    ' '                                         ;
CMN.GE_Common_Alarm_Buzzer.Typ                  :=    'DO '                                       ;
CMN.GE_Common_Alarm_Buzzer.MoNo                 :=                                               4;
CMN.GE_Common_Alarm_Buzzer.ChNo                 :=                                              15;(*Common Alarm Buzzer                           IO module to ESD                                         *)
CMN.GE_Common_Alarm_Buzzer.SlNo                 :=                                              20;
CMN.GE_Common_Alarm_Buzzer.DLY                 :=                                              0;
(*
CMN.Bypass_Common_Alarm_Lamp.Tag             :=    'SCR00-910 '                                ;
CMN.Bypass_Common_Alarm_Lamp.Name            :=    'Bypass sys. common Alarm LAMP(????) '  ;
CMN.Bypass_Common_Alarm_Lamp.Unit            :=    ' '                                         ;
CMN.Bypass_Common_Alarm_Lamp.Typ             :=    'DO '                                       ;
CMN.Bypass_Common_Alarm_Lamp.MoNo            :=                                               4;
CMN.Bypass_Common_Alarm_Lamp.ChNo            :=                                              16;(*Bypass sys. common Alarm LAMP(????)       IO module to Front door                                  *)
CMN.Bypass_Common_Alarm_Lamp.SlNo            :=                                              20;
*)

CMN.GE_SCR_Common_Alarm.Tag                   :=    'SCR11-331'                                 ;
CMN.GE_SCR_Common_Alarm.Name                  :=    'G/E SCR common Alarm'              ;
CMN.GE_SCR_Common_Alarm.Unit                  :=    ' '                                         ;
CMN.GE_SCR_Common_Alarm.Typ                   :=    'DO '                                       ;
CMN.GE_SCR_Common_Alarm.MoNo                  :=                                               4;
CMN.GE_SCR_Common_Alarm.ChNo                  :=                                              30;(*G/E SCR common Alarm(Major)                   Control unit to Yard                                     *)
CMN.GE_SCR_Common_Alarm.SlNo                  :=                                              20;

CMN.GE_SCR_Emcy_Stopped.Tag                   :=    'SCR11-902'                                 ;
CMN.GE_SCR_Emcy_Stopped.Name                  :=    'G/E SCR Emcy Stopped'              ;
CMN.GE_SCR_Emcy_Stopped.Unit                  :=    ' '                                         ;
CMN.GE_SCR_Emcy_Stopped.Typ                   :=    'DO '                                       ;
CMN.GE_SCR_Emcy_Stopped.MoNo                  :=                                               4;
CMN.GE_SCR_Emcy_Stopped.ChNo                  :=                                              31;(*G/E SCR common Alarm(Minor)                   Control unit to Yard                                     *)
CMN.GE_SCR_Emcy_Stopped.SlNo                  :=                                              20;

END_PROGRAM