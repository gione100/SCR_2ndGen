PROGRAM VV_Update_NO1

VAR
	SAVV_Update_RBV:SAVV_Update_Reverse_Goback_open;
	SAVV_Update_RSV:SAVV_Update_Reverse_Goback_close;
END_VAR


No1.RBV.iValveOpen :=No1.RBV_Open.PV;
No1.RBV.iValveClose :=No1.RBV_Close.PV;
SAVV_Update_RBV(INV:= No1.RBV,outV:= No1.RBV_Open_Cmd);

No1.RSV.iValveOpen :=No1.RSV_Open.PV;
No1.RSV.iValveClose :=No1.RSV_Close.PV;
SAVV_Update_RSV(INV:= No1.RSV,outV:= No1.RSV_Open_Cmd);
END_PROGRAM