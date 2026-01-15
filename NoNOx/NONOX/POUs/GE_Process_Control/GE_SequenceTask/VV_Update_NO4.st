PROGRAM VV_Update_NO4

VAR
	SAVV_Update_RBV:SAVV_Update_Reverse_Goback_open;
	SAVV_Update_RSV:SAVV_Update_Reverse_Goback_close;
END_VAR


No4.RBV.iValveOpen :=No4.RBV_Open.PV;
No4.RBV.iValveClose :=No4.RBV_Close.PV;
SAVV_Update_RBV(INV:= No4.RBV,outV:= No4.RBV_Open_Cmd);

No4.RSV.iValveOpen :=No4.RSV_Open.PV;
No4.RSV.iValveClose :=No4.RSV_Close.PV;
SAVV_Update_RSV(INV:= No4.RSV,outV:= No4.RSV_Open_Cmd);
END_PROGRAM