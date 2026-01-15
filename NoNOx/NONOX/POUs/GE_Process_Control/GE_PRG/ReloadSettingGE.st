PROGRAM ReloadSettingGE
(* $Id: HMIDownload.st 2018-01-09 06:56:52Z hhi\yb.Kim $

Description: HMI setting download and update *)
VAR

 UpdateSetup:BOOL:=FALSE;
 sdtDosing:SDT2;
 sdtDosingNow:SDT2;
 Time_TO_SDT:TIME_TO_SDT_S;
 
END_VAR
(*data save from software value to memory*)

LoadOption_GE_From_MEM();
LoadParam_GE_NO1();
LoadParam_GE_NO2();
LoadParam_GE_NO3();
LoadParam_GE_NO4();


END_PROGRAM