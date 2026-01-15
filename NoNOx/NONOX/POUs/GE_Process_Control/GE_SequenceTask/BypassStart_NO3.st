PROGRAM BypassStart_NO3
VAR_IN_OUT
	IN:GE_Typ;
END_VAR


 No3.iBypassStartCnt:=	 No3.iBypassStartCnt+1;

CASE  No3.iBypassStartState OF 
	0:  
	 	(*No3.RSV_Open_Cmd.AV:=0;(* open cmd*)*)
		No3.RSV.oValveCmdAuto :=1;(*1=open*)
		IF ( No3.iBypassStartCnt >5* uliTick100ms) THEN
			 No3.iBypassStartState :=  No3.iBypassStartState+1;
			 No3.iBypassStartCnt:=0;
		END_IF
	1:
		IF (No3.RSV_Open.PV) THEN
			 No3.iBypassStartState :=  No3.iBypassStartState+1;
			 No3.iBypassStartCnt:=0;
		END_IF;
		IF ( No3.iBypassStartCnt > No3.RSV.fOpTime* uliTick100ms) THEN
			 No3.iBypassStartState :=30;
			 No3.iBypassStartCnt:=0;
		END_IF
	2: 	(*No3.RBV_Open_Cmd.AV:=1;  (* close cmd*)*)
		No3.RBV.oValveCmdAuto :=0;(* close cmd*)(*1=open*)
		IF ( No3.iBypassStartCnt >5* uliTick100ms) THEN
			 No3.iBypassStartState :=  No3.iBypassStartState+1;
			 No3.iBypassStartCnt:=0;

		END_IF
	3: 	IF (No3.RBV_Close.PV) THEN
			 No3.iBypassStartState :=  No3.iBypassStartState+1;
			 No3.iBypassStartCnt:=0;
		ELSE
			No3.RBV_Open_Cmd.AV:=1;
		END_IF;
		IF ( No3.iBypassStartCnt > No3.RBV.fOpTime* uliTick100ms) THEN
			 No3.iBypassStartState :=30;
			 No3.iBypassStartCnt:=0;
		END_IF

	4: (* normal terminated *)
		No3.bBypassStart :=0;
		No3.iBypassStartState :=0;
		No3.iBypassStartCnt:=0;
		No3.Bypass_Sys_Active.AV :=1;
	30: (* fault generation and terminate*)
		No3.bBypassStart :=0;
		No3.iBypassStartState :=0;
		No3.iBypassStartCnt:=0;


END_CASE;
END_PROGRAM