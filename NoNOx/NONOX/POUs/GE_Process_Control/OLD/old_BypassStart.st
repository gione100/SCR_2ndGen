FUNCTION_BLOCK old_BypassStart
VAR_IN_OUT
	IN:GE_Typ;
END_VAR


 IN.iBypassStartCnt:=	 IN.iBypassStartCnt+1;

CASE  IN.iBypassStartState OF 
	0:  
	 	(*IN.RSV_Open_Cmd.AV:=0;(* open cmd*)*)
		IN.RSV.oValveCmdAuto :=1;(*1=open*)
		IF ( IN.iBypassStartCnt >5* uliTick100ms) THEN
			 IN.iBypassStartState :=  IN.iBypassStartState+1;
			 IN.iBypassStartCnt:=0;
		END_IF
	1:
		IF (IN.RSV_Open.PV) THEN
			 IN.iBypassStartState :=  IN.iBypassStartState+1;
			 IN.iBypassStartCnt:=0;
		END_IF;
		IF ( IN.iBypassStartCnt > IN.RSV.fOpTime* uliTick100ms) THEN
			 IN.iBypassStartState :=30;
			 IN.iBypassStartCnt:=0;
		END_IF
	2: 	(*IN.RBV_Open_Cmd.AV:=1;  (* close cmd*)*)
		IN.RBV.oValveCmdAuto :=0;(* close cmd*)(*1=open*)
		IF ( IN.iBypassStartCnt >5* uliTick100ms) THEN
			 IN.iBypassStartState :=  IN.iBypassStartState+1;
			 IN.iBypassStartCnt:=0;

		END_IF
	3: 	IF (IN.RBV_Close.PV) THEN
			 IN.iBypassStartState :=  IN.iBypassStartState+1;
			 IN.iBypassStartCnt:=0;
		ELSE
			IN.RBV_Open_Cmd.AV:=1;
		END_IF;
		IF ( IN.iBypassStartCnt > IN.RBV.fOpTime* uliTick100ms) THEN
			 IN.iBypassStartState :=30;
			 IN.iBypassStartCnt:=0;
		END_IF

(*	4: (* normal terminated *)
		IN.bBypassStart :=0;
		IN.iBypassStartState :=0;
		IN.iBypassStartCnt:=0;*)
	(*	IN.Bypass_Sys_Active.AV :=1;  *)
	30: (* fault generation and terminate*)
		IN.bBypassStart :=0;
		IN.iBypassStartState :=0;
		IN.iBypassStartCnt:=0;

END_CASE;
END_FUNCTION_BLOCK