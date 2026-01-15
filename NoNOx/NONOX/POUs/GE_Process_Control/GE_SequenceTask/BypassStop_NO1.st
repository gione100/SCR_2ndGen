PROGRAM BypassStop_NO1
VAR_IN_OUT
	IN:GE_Typ;
END_VAR


 No1.iBypassStopCnt:=	 No1.iBypassStopCnt+1;

CASE  No1.iBypassStopState OF
	0:	(*Set RBV open*)
	 	(*No1.RBV_Open_Cmd.AV:=0;  (*0=open*)*)
	    No1.RBV.oValveCmdAuto :=1; (*1=open*)
		IF ( No1.iBypassStopCnt >5* uliTick100ms) THEN
			 No1.iBypassStopState :=  No1.iBypassStopState+1;
			 No1.iBypassStopCnt:=0;

		END_IF

	1:
		IF (No1.RBV_Open.PV) THEN
			 No1.iBypassStopState :=  No1.iBypassStopState+1;
			 No1.iBypassStopCnt:=0;
		END_IF;

		IF ( No1.iBypassStopCnt > No1.RSV.fOpTime* uliTick100ms) THEN
			 No1.iBypassStopState :=30;
			 No1.iBypassStopCnt:=0;
		END_IF
	2: 	(* wait flushing is finished  *)
		IF (No1.iFlushingEnable =0) THEN
			IF ( No1.iBypassStopCnt >5* uliTick100ms) THEN
				 No1.iBypassStopState :=  No1.iBypassStopState+1;
				 No1.iBypassStopCnt:=0;

			END_IF
		END_IF;

	3:	(*Set RSV close*)
		(*No1.RSV_Open_Cmd.AV:=1;  (*0=open*)(* close cmd*)*)
		No1.RSV.oValveCmdAuto :=0; (*1=open*)
		IF ( No1.iBypassStopCnt >5* uliTick100ms) THEN
			 No1.iBypassStopState :=  No1.iBypassStopState+1;
			 No1.iBypassStopCnt:=0;

		END_IF
	4: 	IF (No1.RSV_Close.PV) THEN
			 No1.iBypassStopState :=  No1.iBypassStopState+1;
			 No1.iBypassStopCnt:=0;
		END_IF;

		IF ( No1.iBypassStopCnt > No1.RBV.fOpTime* uliTick100ms) THEN
			 No1.iBypassStopState :=30;
			 No1.iBypassStopCnt:=0;
		END_IF
	5: (* normal terminated *)
		No1.bBypassStop :=0;
		No1.iBypassStopState :=0;
		No1.iBypassStopCnt:=0;
		No1.Bypass_Sys_Active.AV :=0;
	30: (* fault generation and terminate*)
		No1.bBypassStop :=0;
		No1.iBypassStopState :=0;
		No1.iBypassStopCnt:=0;
		No1.Bypass_Sys_Active.AV :=0;
END_CASE;
END_PROGRAM