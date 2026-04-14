PROGRAM BSV_PID_Control
VAR
(* iCnt:INT:=0; *)
(*	ErrDev:REAL:=10.0;  *)
 	Kc:REAL:=0.25;
	K:REAL:=1.0;
(*	rOutMax:REAL:=95.0; *)
(*	rOutMin:REAL:=5.0; *)
(*	// min, max is changed BY flowrate 20161213 *)
(*	rdt:REAL:=0.02; *)
	error:REAL:=0.0;
	 
	U_Old:REAL:=0.0;
	U_Out:REAL:=0.0;
	
	pid_reg4:pid_reg4_calc_1;
END_VAR
(* iCnt:=iCnt+1; *)

 iBSVPIDCnt:= iBSVPIDCnt+1;
	IF ( iBSVPIDCnt >60000) THEN
		 iBSVPIDCnt:=10;
	END_IF
	
(*	 rFlowErrorEGB_BV  *)
	error:= rFlowRateTarget- rMassFlowRate;
	U_Old:= LP.BSV_Setpoint.AV;
	 pid_BSV.OutPreSet :=U_Old;
	 pid_BSV.OutPre  :=U_Old;
	 pid_BSV.rdt:=rdt;
	 pid_BSV.Kc:=Kc;
	 pid_BSV.K:=K;
	 pid_BSV.Kp:= BSV_PID_Gain.Kp;
	 pid_BSV.Ki:= BSV_PID_Gain.Ki;
	 pid_BSV.Kd:= BSV_PID_Gain.Kd;

(*	// pid_BSV.OutMaxRate:= BSV_PID_Gain.Update_Devation; *)
	 pid_BSV.ErrDev:= BSV_PID_Gain.Settling_Error;
	 pid_BSV.OutMax:= BSV_PID_Gain.MaxOutput;
	 pid_BSV.OutMin:= BSV_PID_Gain.MinOutput;

	IF (ABS(error)> BSV_PID_Gain.Error_Window_Min) THEN
		 pid_BSV.OutMaxRate:= BSV_PID_Gain.MaxUpdate;
	ELSE
		 pid_BSV.OutMaxRate:= BSV_PID_Gain.MinUpdate;
	END_IF
	
	IF ( iBSVPIDCnt >3) THEN
	
	  
			 pid_BSV.PreSet :=0;
		
			 pid_BSV.Ref := rFlowRateTarget;
			 pid_BSV.Fdb := rMassFlowRate;
			pid_reg4(v:= pid_BSV );  		
	 
			U_Out:= pid_BSV.Out;		
	 
	 
	ELSE 	
		 pid_BSV.PreSet :=1;
		 pid_BSV.OutPreSet :=U_Old;		
		 pid_BSV.Ref := rFlowRateTarget;
		 pid_BSV.Fdb := rMassFlowRate;
		pid_reg4(v:= pid_BSV );  		
	
		U_Out:=U_Old;	
	END_IF
	 BSV.CmdPositionAuto :=LP.BSV_Setpoint.AV:=U_Out;
END_PROGRAM