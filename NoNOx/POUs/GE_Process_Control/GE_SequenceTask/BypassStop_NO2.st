PROGRAM BypassStop_NO2
VAR_IN_OUT
	IN:GE_Typ;
END_VAR


 No2.iBypassStopCnt:=	 No2.iBypassStopCnt+1;

CASE  No2.iBypassStopState OF
	0:
	 	(*No2.RBV_Open_Cmd.AV:=0;   *)
	    No2.RBV.oValveCmdAuto :=1; (*1=open, open cmd*)
		IF ( No2.iBypassStopCnt >5* uliTick100ms) THEN
			 No2.iBypassStopState :=  No2.iBypassStopState+1;
			 No2.iBypassStopCnt:=0;

		END_IF

	1:
		IF (No2.RBV_Open.PV) THEN
			 No2.iBypassStopState :=  No2.iBypassStopState+1;
			 No2.iBypassStopCnt:=0;
		END_IF;

		IF ( No2.iBypassStopCnt > No2.RSV.fOpTime* uliTick100ms) THEN
			 No2.iBypassStopState :=30;
			 No2.iBypassStopCnt:=0;
		END_IF
	2: 	(* wait flushing is finished  *)
		IF (No2.iFlushingEnable =0) THEN
			IF ( No2.iBypassStopCnt >5* uliTick100ms) THEN
				 No2.iBypassStopState :=  No2.iBypassStopState+1;
				 No2.iBypassStopCnt:=0;

			END_IF
		END_IF;

	3: 	(*No2.RSV_Open_Cmd.AV:=1;*)
		No2.RSV.oValveCmdAuto :=0;(*1=open, close cmd*)
		IF ( No2.iBypassStopCnt >5* uliTick100ms) THEN
			 No2.iBypassStopState :=  No2.iBypassStopState+1;
			 No2.iBypassStopCnt:=0;

		END_IF
	4: 	IF (No2.RSV_Close.PV) THEN
			 No2.iBypassStopState :=  No2.iBypassStopState+1;
			 No2.iBypassStopCnt:=0;
		END_IF;

		IF ( No2.iBypassStopCnt > No2.RBV.fOpTime* uliTick100ms) THEN
			 No2.iBypassStopState :=30;
			 No2.iBypassStopCnt:=0;
		END_IF
	5: (* normal terminated *)
		No2.bBypassStop :=0;
		No2.iBypassStopState :=0;
		No2.iBypassStopCnt:=0;
		No2.Bypass_Sys_Active.AV :=0;
	30: (* fault generation and terminate*)
		No2.bBypassStop :=0;
		No2.iBypassStopState :=0;
		No2.iBypassStopCnt:=0;
		No2.Bypass_Sys_Active.AV :=0;
END_CASE;
END_PROGRAM