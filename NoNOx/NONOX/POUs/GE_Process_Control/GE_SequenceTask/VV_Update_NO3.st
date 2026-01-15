PROGRAM VV_Update_NO3

VAR
	SAVV_Update_RBV:SAVV_Update_Reverse_Goback_open;
	SAVV_Update_RSV:SAVV_Update_Reverse_Goback_close;
END_VAR


No3.RBV.iValveOpen :=No3.RBV_Open.PV;
No3.RBV.iValveClose :=No3.RBV_Close.PV;
SAVV_Update_RBV(INV:= No3.RBV,outV:= No3.RBV_Open_Cmd);

No3.RSV.iValveOpen :=No3.RSV_Open.PV;
No3.RSV.iValveClose :=No3.RSV_Close.PV;
SAVV_Update_RSV(INV:= No3.RSV,outV:= No3.RSV_Open_Cmd);
END_PROGRAM