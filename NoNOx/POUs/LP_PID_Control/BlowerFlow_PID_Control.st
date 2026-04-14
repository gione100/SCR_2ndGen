PROGRAM BlowerFlow_PID_Control
VAR
(* iCnt:INT:=0; *)
(*	rOutMax:REAL:=58.0;   *)(* Output Max value *)
(*	rOutMin:REAL:=5.0;   *)(* Output Min value *)

	error:REAL:=0.0;     (* error value *)
	U_Old:REAL:=0.0;     (* Control output old *)
	U_Out:REAL:=0.0;     (* Control output now calculated *)
	Kc:REAL:=0.25;
	K:REAL:=1.0;
(*	rdt:REAL:=0.02;  *)(* PID control sampling time 0.02 sec = 20 msec *)
 
	
	pid_reg4:pid_reg4_calc_1; (* PID calculation Function *)
END_VAR
(* iCnt:=iCnt+1; *)

	iBlowerFlowPIDCnt:= iBlowerFlowPIDCnt+1;
	IF ( iBlowerFlowPIDCnt>65500) THEN
		 iBlowerFlowPIDCnt:=4;
	END_IF

	error:= rFlowRateTarget- rMassFlowRate;
	 
	U_Old:= blower.oOutValue;
	 pid_Blower_Speed.OutPreSet :=U_Old;
	 pid_Blower_Speed.OutPre  :=U_Old;
	 pid_Blower_Speed.Kp:= Blower_Flow_PID_Gain.Kp;
	 pid_Blower_Speed.Ki:= Blower_Flow_PID_Gain.Ki; 
	 pid_Blower_Speed.Kd:= Blower_Flow_PID_Gain.Kd;
	 pid_Blower_Speed.ErrDev:= Blower_Flow_PID_Gain.Settling_Error;
	 pid_Blower_Speed.Kc:=Kc;
	 pid_Blower_Speed.K:=K;
	 pid_Blower_Speed.rdt:=rdt;	
	 pid_Blower_Speed.OutMax:= Blower_Flow_PID_Gain.MaxOutput;
	 pid_Blower_Speed.OutMin:= Blower_Flow_PID_Gain.MinOutput; 

	
	IF (ABS(error)> Blower_Flow_PID_Gain.Error_Window_Min) THEN
		 pid_Blower_Speed.OutMaxRate:= Blower_Flow_PID_Gain.MaxUpdate;
	ELSE
		 pid_Blower_Speed.OutMaxRate:= Blower_Flow_PID_Gain.MinUpdate;
	END_IF

	IF ( iBlowerFlowPIDCnt>3) THEN
		 pid_Blower_Speed.PreSet :=0;
		 pid_Blower_Speed.Ref := rFlowRateTarget;
		 pid_Blower_Speed.Fdb := rMassFlowRate;
		pid_reg4(v:= pid_Blower_Speed );  	
		U_Out:= pid_Blower_Speed.Out;
		 
		IF ( iBlowerFlowPIDCnt>65500) THEN
			 iBlowerPIDCnt:=4;
		END_IF
	ELSE 	
		 pid_Blower_Speed.PreSet :=1;
		 pid_Blower_Speed.OutPreSet :=U_Old;
	
		 pid_Blower_Speed.Ref := rFlowRateTarget;
		 pid_Blower_Speed.Fdb := rMassFlowRate;
		 pid_reg4(v:= pid_Blower_Speed );  	
(*		pid_reg4_calc( ADR( pid_Blower_Speed) );   *)
		U_Out:= pid_Blower_Speed.Out;
		
	END_IF 	
	
	 blower.oOutValue:=U_Out;
END_PROGRAM