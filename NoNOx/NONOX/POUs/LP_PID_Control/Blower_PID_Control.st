PROGRAM Blower_PID_Control
VAR
	error:REAL:=0.0;
	U_Old:REAL:=0.0;
	U_Out:REAL:=0.0;
	Kc:REAL:=0.25;
	K:REAL:=1.0;
	pid_reg4:pid_reg4_calc_1;
END_VAR
 	iBlowerPIDCnt:= iBlowerPIDCnt+1;
 	IF ( iBlowerPIDCnt >60000) THEN
		iBlowerPIDCnt:=10;
	END_IF

	error:= rhmiCalParameter.BlowerReferenc4Sealing- LP.RTV_PDT.PV;
	 
	U_Old:= blower.oOutValue;
	 pid_BlowerPDT.OutPreSet :=U_Old;

	 pid_BlowerPDT.OutPre  :=U_Old;
	 pid_BlowerPDT.Kp:= Blower_PDT_PID_Gain.Kp;
	 pid_BlowerPDT.Ki:= Blower_PDT_PID_Gain.Ki ;
	 pid_BlowerPDT.Kd:= Blower_PDT_PID_Gain.Kd;
	 pid_BlowerPDT.Kc:=Kc;
	 pid_BlowerPDT.K:=K;
	 pid_BlowerPDT.rdt:=rdt;
	 pid_BlowerPDT.ErrDev:= Blower_PDT_PID_Gain.Settling_Error;
	 pid_BlowerPDT.OutMax:= Blower_PDT_PID_Gain.MaxOutput;
	 pid_BlowerPDT.OutMin:= Blower_PDT_PID_Gain.MinOutput;

	IF (ABS(error)> Blower_PDT_PID_Gain.Error_Window_Min) THEN
		 pid_BlowerPDT.OutMaxRate:= Blower_PDT_PID_Gain.MaxUpdate;
	ELSE
		 pid_BlowerPDT.OutMaxRate:= Blower_PDT_PID_Gain.MinUpdate;
	END_IF

	IF ( iBlowerPIDCnt>3) THEN
		
		 pid_BlowerPDT.PreSet :=0;
	
		 pid_BlowerPDT.Ref := rhmiCalParameter.BlowerReferenc4Sealing;
		 pid_BlowerPDT.Fdb := LP.RTV_PDT.PV;
		pid_reg4(v:= pid_BlowerPDT );  				
		U_Out:= pid_BlowerPDT.Out;	
	ELSE
		 pid_BlowerPDT.PreSet :=1;
		 pid_BlowerPDT.OutPreSet :=U_Old;
		 pid_BlowerPDT.Ref := rhmiCalParameter.BlowerReferenc4Sealing;
		 pid_BlowerPDT.Fdb := LP.RTV_PDT.PV;
		pid_reg4( v:= pid_BlowerPDT );  				
		
		U_Out:= pid_BlowerPDT.Out;
	END_IF 	
	
	blower.oOutValue:=U_Out;
	
 

END_PROGRAM