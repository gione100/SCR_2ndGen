FUNCTION_BLOCK old_BypassStop
VAR_IN_OUT
	IN:GE_Typ;
END_VAR


 No1.iBypassStopCnt:=	 IN.iBypassStopCnt+1;

CASE  IN.iBypassStopState OF
	0:
	 	(*IN.RBV_Open_Cmd.AV:=0;  (*0=open*)*)
	    IN.RBV.oValveCmdAuto :=1; (*1=open*)
		IF ( IN.iBypassStopCnt >5* uliTick100ms) THEN
			 IN.iBypassStopState :=  IN.iBypassStopState+1;
			 IN.iBypassStopCnt:=0;

		END_IF

	1:
		IF (IN.RBV_Open.PV) THEN
			 IN.iBypassStopState :=  IN.iBypassStopState+1;
			 IN.iBypassStopCnt:=0;
		END_IF;

		IF ( IN.iBypassStopCnt > IN.RSV.fOpTime* uliTick100ms) THEN
			 IN.iBypassStopState :=30;
			 IN.iBypassStopCnt:=0;
		END_IF
	2: 	(* wait flushing is finished  *)
		IF (IN.iFlushingEnable =0) THEN
			IF ( IN.iBypassStopCnt >5* uliTick100ms) THEN
				 IN.iBypassStopState :=  IN.iBypassStopState+1;
				 IN.iBypassStopCnt:=0;

			END_IF
		END_IF;

	3: 	(*IN.RSV_Open_Cmd.AV:=1;  (*0=open*)(* close cmd*)*)
		IN.RSV.oValveCmdAuto :=0;
		IF ( IN.iBypassStopCnt >5* uliTick100ms) THEN
			 IN.iBypassStopState :=  IN.iBypassStopState+1;
			 IN.iBypassStopCnt:=0;

		END_IF
	4: 	IF (IN.RSV_Close.PV) THEN
			 IN.iBypassStopState :=  IN.iBypassStopState+1;
			 IN.iBypassStopCnt:=0;
		END_IF;

		IF ( IN.iBypassStopCnt > IN.RBV.fOpTime* uliTick100ms) THEN
			 IN.iBypassStopState :=30;
			 IN.iBypassStopCnt:=0;
		END_IF
	5: (* normal terminated *)
		IN.bBypassStop :=0;
		IN.iBypassStopState :=0;
		IN.iBypassStopCnt:=0;
	(*	IN.Bypass_Sys_Active.AV :=0;  *)
	30: (* fault generation and terminate*)
		IN.bBypassStop :=0;
		IN.iBypassStopState :=0;
		IN.iBypassStopCnt:=0;

END_CASE;
END_FUNCTION_BLOCK