PROGRAM BypassStop_NO3
VAR_IN_OUT
	IN:GE_Typ;
END_VAR


 No3.iBypassStopCnt:=	 No3.iBypassStopCnt+1;

CASE  No3.iBypassStopState OF
	0:
	 	(*No3.RBV_Open_Cmd.AV:=0;  (*0=open*)*)
	    No3.RBV.oValveCmdAuto :=1; (*1=open*)
		IF ( No3.iBypassStopCnt >5* uliTick100ms) THEN
			 No3.iBypassStopState :=  No3.iBypassStopState+1;
			 No3.iBypassStopCnt:=0;

		END_IF

	1:
		IF (No3.RBV_Open.PV) THEN
			 No3.iBypassStopState :=  No3.iBypassStopState+1;
			 No3.iBypassStopCnt:=0;
		END_IF;

		IF ( No3.iBypassStopCnt > No3.RSV.fOpTime* uliTick100ms) THEN
			 No3.iBypassStopState :=30;
			 No3.iBypassStopCnt:=0;
		END_IF
	2: 	(* wait flushing is finished  *)
		IF (No3.iFlushingEnable =0) THEN
			IF ( No3.iBypassStopCnt >5* uliTick100ms) THEN
				 No3.iBypassStopState :=  No3.iBypassStopState+1;
				 No3.iBypassStopCnt:=0;

			END_IF
		END_IF;

	3: 	(*No3.RSV_Open_Cmd.AV:=1;  (*0=open*)(* close cmd*)*)
		No3.RSV.oValveCmdAuto :=0;
		IF ( No3.iBypassStopCnt >5* uliTick100ms) THEN
			 No3.iBypassStopState :=  No3.iBypassStopState+1;
			 No3.iBypassStopCnt:=0;

		END_IF
	4: 	IF (No3.RSV_Close.PV) THEN
			 No3.iBypassStopState :=  No3.iBypassStopState+1;
			 No3.iBypassStopCnt:=0;
		END_IF;

		IF ( No3.iBypassStopCnt > No3.RBV.fOpTime* uliTick100ms) THEN
			 No3.iBypassStopState :=30;
			 No3.iBypassStopCnt:=0;
		END_IF
	5: (* normal terminated *)
		No3.bBypassStop :=0;
		No3.iBypassStopState :=0;
		No3.iBypassStopCnt:=0;
		No3.Bypass_Sys_Active.AV :=0;
	30: (* fault generation and terminate*)
		No3.bBypassStop :=0;
		No3.iBypassStopState :=0;
		No3.iBypassStopCnt:=0;
		No3.Bypass_Sys_Active.AV :=0;
END_CASE;
END_PROGRAM