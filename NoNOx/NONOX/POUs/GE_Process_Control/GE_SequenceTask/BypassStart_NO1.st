PROGRAM BypassStart_NO1
VAR_IN_OUT
	IN:GE_Typ;
END_VAR


 No1.iBypassStartCnt:=	 No1.iBypassStartCnt+1;

CASE  No1.iBypassStartState OF 
	0:  
	 	(*No1.RSV_Open_Cmd.AV:=0;(* open cmd*)*)
		No1.RSV.oValveCmdAuto :=1;(*1=open*)
		IF ( No1.iBypassStartCnt >5* uliTick100ms) THEN
			 No1.iBypassStartState :=  No1.iBypassStartState+1;
			 No1.iBypassStartCnt:=0;
		END_IF
	1:
		IF (No1.RSV_Open.PV) THEN
			 No1.iBypassStartState :=  No1.iBypassStartState+1;
			 No1.iBypassStartCnt:=0;
		END_IF;
		IF ( No1.iBypassStartCnt > No1.RSV.fOpTime* uliTick100ms) THEN
			 No1.iBypassStartState :=30;
			 No1.iBypassStartCnt:=0;
		END_IF
	2: 	(*No1.RBV_Open_Cmd.AV:=1;  (* close cmd*)*)
		No1.RBV.oValveCmdAuto :=0;(* close cmd*)(*1=open*)
		IF ( No1.iBypassStartCnt >5* uliTick100ms) THEN
			 No1.iBypassStartState :=  No1.iBypassStartState+1;
			 No1.iBypassStartCnt:=0;

		END_IF
	3: 	IF (No1.RBV_Close.PV) THEN
			 No1.iBypassStartState :=  No1.iBypassStartState+1;
			 No1.iBypassStartCnt:=0;
		END_IF;
		IF ( No1.iBypassStartCnt > No1.RBV.fOpTime* uliTick100ms) THEN
			 No1.iBypassStartState :=30;
			 No1.iBypassStartCnt:=0;
		END_IF

	4: (* normal terminated *)
		No1.bBypassStart :=0;
		No1.iBypassStartState :=0;
		No1.iBypassStartCnt:=0;
		No1.Bypass_Sys_Active.AV :=1;
	30: (* fault generation and terminate*)
		No1.bBypassStart :=0;
		No1.iBypassStartState :=0;
		No1.iBypassStartCnt:=0;

END_CASE;
END_PROGRAM