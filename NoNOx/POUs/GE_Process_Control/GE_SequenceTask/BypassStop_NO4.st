PROGRAM BypassStop_NO4
VAR_IN_OUT
	IN:GE_Typ;
END_VAR


 No4.iBypassStopCnt:=	 No4.iBypassStopCnt+1;

CASE  No4.iBypassStopState OF
	0:
	 	(*No4.RBV_Open_Cmd.AV:=0;  (*0=open*)*)
	    No4.RBV.oValveCmdAuto :=1; (*1=open*)
		IF ( No4.iBypassStopCnt >5* uliTick100ms) THEN
			 No4.iBypassStopState :=  No4.iBypassStopState+1;
			 No4.iBypassStopCnt:=0;

		END_IF

	1:
		IF (No4.RBV_Open.PV) THEN
			 No4.iBypassStopState :=  No4.iBypassStopState+1;
			 No4.iBypassStopCnt:=0;
		END_IF;

		IF ( No4.iBypassStopCnt > No4.RSV.fOpTime* uliTick100ms) THEN
			 No4.iBypassStopState :=30;
			 No4.iBypassStopCnt:=0;
		END_IF
	2: 	(* wait flushing is finished  *)
		IF (No4.iFlushingEnable =0) THEN
			IF ( No4.iBypassStopCnt >5* uliTick100ms) THEN
				 No4.iBypassStopState :=  No4.iBypassStopState+1;
				 No4.iBypassStopCnt:=0;

			END_IF
		END_IF;

	3: 	(*No4.RSV_Open_Cmd.AV:=1;  (*0=open*)(* close cmd*)*)
		No4.RSV.oValveCmdAuto :=0;
		IF ( No4.iBypassStopCnt >5* uliTick100ms) THEN
			 No4.iBypassStopState :=  No4.iBypassStopState+1;
			 No4.iBypassStopCnt:=0;

		END_IF
	4: 	IF (No4.RSV_Close.PV) THEN
			 No4.iBypassStopState :=  No4.iBypassStopState+1;
			 No4.iBypassStopCnt:=0;
		END_IF;

		IF ( No4.iBypassStopCnt > No4.RBV.fOpTime* uliTick100ms) THEN
			 No4.iBypassStopState :=30;
			 No4.iBypassStopCnt:=0;
		END_IF
	5: (* normal terminated *)
		No4.bBypassStop :=0;
		No4.iBypassStopState :=0;
		No4.iBypassStopCnt:=0;
		No4.Bypass_Sys_Active.AV :=0;
	30: (* fault generation and terminate*)
		No4.bBypassStop :=0;
		No4.iBypassStopState :=0;
		No4.iBypassStopCnt:=0;
		No4.Bypass_Sys_Active.AV :=0;
END_CASE;
END_PROGRAM