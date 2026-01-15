PROGRAM VV_Update_NO2

VAR
	SAVV_Update_RBV:SAVV_Update_Reverse_Goback_open;
	SAVV_Update_RSV:SAVV_Update_Reverse_Goback_close;
END_VAR


No2.RBV.iValveOpen :=No2.RBV_Open.PV;
No2.RBV.iValveClose :=No2.RBV_Close.PV;
SAVV_Update_RBV(INV:= No2.RBV,outV:= No2.RBV_Open_Cmd);

No2.RSV.iValveOpen :=No2.RSV_Open.PV;
No2.RSV.iValveClose :=No2.RSV_Close.PV;
SAVV_Update_RSV(INV:= No2.RSV,outV:= No2.RSV_Open_Cmd);
END_PROGRAM