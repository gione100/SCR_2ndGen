PROGRAM BurnerRunProcess
VAR
	iLeftTime :UDINT:= 0;
(*	iLeftTimeSec :UDINT:= 0;  *)
	iTmpCnt2:INT:=0;
 
	lBurnerRunningTime :UDINT :=0 ;
(*	lStandbyHeatStableTime:UDINT:=0;  *)
(*	rRTV_SetPOS:REAL:=7.0;  *)
	FlushingWaitTimeStart:INT:=5;  (* Flushing wait time 5 sec*)
	FlushingWaitTimeNormal:INT:=15;  (* Flushing wait time 5 sec*)
	

END_VAR
(*  Safety code *)
;
END_PROGRAM