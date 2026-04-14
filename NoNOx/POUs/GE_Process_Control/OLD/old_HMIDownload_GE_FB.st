FUNCTION_BLOCK old_HMIDownload_GE_FB
VAR_IN_OUT
	IN:GE_Typ;
END_VAR
VAR
	sdtDosing:SDT2;
 	sdtDosingNow:SDT2;
 	Time_TO_SDT:TIME_TO_SDT_S;
END_VAR
(* Dosing Time Update *)
Time_TO_SDT(TI:= IN.timSCRRunningTotal, OUT=>sdtDosing);
Time_TO_SDT(TI:= IN.timSCRRunningNow, OUT=>sdtDosingNow);


IN.PROCESS_SCR.TotalDosingTimeHour:=sdtDosing.HOUR;   (*  Total Dosing time Hour*)
IN.PROCESS_SCR.TotalDosingTimeMin:=sdtDosing.MINUTE;   (*  Total Dosing time Min*)
IN.PROCESS_SCR.TotalDosingTimeSec:=sdtDosing.SECOND;	   (*  Total Dosing time sec*)


IN.PROCESS_SCR.CurrentDosingTimeHour:=sdtDosingNow.HOUR;    (*  Current Dosing time Hour*)
IN.PROCESS_SCR.CurrentDosingTimeMin:=sdtDosingNow.MINUTE;	  (*  Current Dosing time Min*)
IN.PROCESS_SCR.CurrentDosingTimeSec:=sdtDosingNow.SECOND;	  (*  Current Dosing time Sec*)

(*IN.PROCESS_SCR.iSootBlowingCurrnetVV := IN.iSootBlowingVVno+1;  *)
(* IN.PROCESS_SCR.iSootBlowingWaitTime :=IN.iSootblowerDelayTime;  *)
END_FUNCTION_BLOCK