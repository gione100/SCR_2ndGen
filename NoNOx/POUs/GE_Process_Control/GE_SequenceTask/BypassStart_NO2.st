PROGRAM BypassStart_NO2
VAR_IN_OUT
	IN:GE_Typ;
END_VAR


 No2.iBypassStartCnt:=	 No2.iBypassStartCnt+1;

CASE  No2.iBypassStartState OF 
	0:  
	 	(*No2.RSV_Open_Cmd.AV:=0;(* open cmd*)*)
		No2.RSV.oValveCmdAuto :=1;(*1=open*)
		IF ( No2.iBypassStartCnt >5* uliTick100ms) THEN
			 No2.iBypassStartState :=  No2.iBypassStartState+1;
			 No2.iBypassStartCnt:=0;
		END_IF
	1:
		IF (No2.RSV_Open.PV) THEN
			 No2.iBypassStartState :=  No2.iBypassStartState+1;
			 No2.iBypassStartCnt:=0;
		END_IF;
		IF ( No2.iBypassStartCnt > No2.RSV.fOpTime* uliTick100ms) THEN
			 No2.iBypassStartState :=30;
			 No2.iBypassStartCnt:=0;
		END_IF
	2: 	(*No2.RBV_Open_Cmd.AV:=1;  (* close cmd*)*)
		No2.RBV.oValveCmdAuto :=0;(* close cmd*)(*1=open*)
		IF ( No2.iBypassStartCnt >5* uliTick100ms) THEN
			 No2.iBypassStartState :=  No2.iBypassStartState+1;
			 No2.iBypassStartCnt:=0;

		END_IF
	3: 	IF (No2.RBV_Close.PV) THEN
			 No2.iBypassStartState :=  No2.iBypassStartState+1;
			 No2.iBypassStartCnt:=0;
		ELSE
			No2.RBV_Open_Cmd.AV:=1;
		END_IF;
		IF ( No2.iBypassStartCnt > No2.RBV.fOpTime* uliTick100ms) THEN
			 No2.iBypassStartState :=30;
			 No2.iBypassStartCnt:=0;
		END_IF
	4: (* normal terminated *)
		No2.bBypassStart :=0;
		No2.iBypassStartState :=0;
		No2.iBypassStartCnt:=0;
		No2.Bypass_Sys_Active.AV :=1;
	30: (* fault generation and terminate*)
		No2.bBypassStart :=0;
		No2.iBypassStartState :=0;
		No2.iBypassStartCnt:=0;

END_CASE;
END_PROGRAM