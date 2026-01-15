PROGRAM EGB_BV_PID_Control
VAR
	error:REAL:=0.0;
	U_Old:REAL:=0.0;
	U_Out:REAL:=0.0;
	Kc:REAL:=0.25;
	K:REAL:=1.0;
	pid_reg4_minus:pid_reg4_calc_1_minus;
END_VAR
	 iEGBBVPIDCnt:= iEGBBVPIDCnt+1;
	IF ( iEGBBVPIDCnt >60000) THEN
		 iEGBBVPIDCnt:=10;
	END_IF

(*	 rFlowErrorEGB_BV  *)
	error:= rFlowRateTarget- rMassFlowRate;

	U_Old:=	 EGB_BV.oSetPosition;
	 pid_EGB_BV.OutPreSet :=U_Old;
	 pid_EGB_BV.OutPre  :=U_Old;
	 pid_EGB_BV.Kc:=Kc;
	 pid_EGB_BV.K:=K;
	 pid_EGB_BV.rdt:=rdt;
	 pid_EGB_BV.Ki:= EGB_BV_PID_Gain.Ki;
	 pid_EGB_BV.Kp:= EGB_BV_PID_Gain.Kp;
	 pid_EGB_BV.Kd:= EGB_BV_PID_Gain.Kd;
	 pid_EGB_BV.ErrDev:= EGB_BV_PID_Gain.Settling_Error;

	 pid_EGB_BV.OutMax:= EGB_BV_PID_Gain.MaxOutput;
	 pid_EGB_BV.OutMin:= EGB_BV_PID_Gain.MinOutput;
	
	IF (ABS(error)> EGB_BV_PID_Gain.Error_Window_Min) THEN
		 pid_EGB_BV.OutMaxRate:= EGB_BV_PID_Gain.MaxUpdate;
	ELSE
		 pid_EGB_BV.OutMaxRate:= EGB_BV_PID_Gain.MinUpdate;
	END_IF
	
	
	IF ( iEGBBVPIDCnt>3) THEN
		 pid_EGB_BV.PreSet :=0;

		 pid_EGB_BV.Ref := rFlowRateTarget;
		 pid_EGB_BV.Fdb := rMassFlowRate;

		 pid_reg4_minus(v:= pid_EGB_BV );

		 U_Out:= pid_EGB_BV.Out;		
	ELSE
		 pid_EGB_BV.PreSet :=1;
		 pid_EGB_BV.OutPreSet :=U_Old;
		 pid_EGB_BV.Ref := rFlowRateTarget;
		 pid_EGB_BV.Fdb := rMassFlowRate;
		pid_reg4_minus( v:= pid_EGB_BV );  	
		
		U_Out:=pid_EGB_BV.Out;	
	END_IF 	
	
	 EGB_BV.CmdPositionAuto:=U_Out;

END_PROGRAM