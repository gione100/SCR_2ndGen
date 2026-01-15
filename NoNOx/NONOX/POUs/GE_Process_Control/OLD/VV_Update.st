FUNCTION_BLOCK VV_Update

VAR_IN_OUT
	IN:GE_Typ;
END_VAR

VAR
	SAVV_Update_RBV:SAVV_Update_Reverse_Goback_open;
	SAVV_Update_RSV:SAVV_Update_Reverse_Goback_open;
END_VAR
IN.RBV.iValveOpen :=IN.RBV_Open.PV;
IN.RBV.iValveClose :=IN.RBV_Close.PV;
SAVV_Update_RBV(INV:= IN.RBV,outV:= IN.RBV_Open_Cmd);

IN.RSV.iValveOpen :=IN.RSV_Open.PV;
IN.RSV.iValveClose :=IN.RSV_Close.PV;
SAVV_Update_RSV(INV:= IN.RSV,outV:= IN.RSV_Open_Cmd);
END_FUNCTION_BLOCK