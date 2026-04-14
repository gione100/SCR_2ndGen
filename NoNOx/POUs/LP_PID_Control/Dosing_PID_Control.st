PROGRAM Dosing_PID_Control
VAR

	iSetpointLowCount:UDINT:=0;
   	DosingSetPoint:REAL;
 	LIDosingCV:LinearInterpolation;

	error:REAL:=0.0;
 	errer_percent:REAL:=0.0;
	U_Old:REAL:=0.0;
	U_Out:REAL:=0.0;

	rOutputSet:REAL:=0.0;
	PIDErrorCnt:UINT:=0;
	PIDFirstTimeReleaseDelay:UINT:=60;
	PIDOntime:UINT:=10;
 	PIDFirstTimeDelay:UINT:=10;
	Kc:REAL:=0.25;
	K:REAL:=1.0;
 
	pid_reg4:pid_reg4_calc_1;
END_VAR
(* iCnt:=iCnt+1; *)

	 iDosingPIDCnt:= iDosingPIDCnt+1;
	IF ( iDosingPIDCnt >60000) THEN
		 iDosingPIDCnt:=10;
	END_IF


(*	DosingSetPoint:= aiReducingAgentSetpoint.rAIValue; *)
	DosingSetPoint:= LP.Reducing_Agent_Setpoint.PV;

	IF (DosingSetPoint<= stDosingReadyParam.rDosingSetpointMinLimit) THEN
		IF ( stControlParam.Bits.DosingSafetyCheck) AND ( LP.Reducing_Agent_Setpoint.Man) THEN
			 LP.Dosing_Control_VV.AV :=U_Out:=U_Old:=0.0;
		ELSE
			iSetpointLowCount :=iSetpointLowCount+1;
			IF (iSetpointLowCount> 10* uliTick) THEN
				 iUreaInjectionState :=40;
				 iUreaInjectionCnt :=0;
				 Dosing.fPIDEnable:=0;
				 DosingPIDbFirstTime:=TRUE;
			END_IF
		END_IF;

(*		 Dosing.oDosingControlVV.rAOValue:=U_Out:=U_Old:=0.0; *)
		LP.Dosing_Control_VV.AV :=U_Out:=U_Old:=0.0;
	ELSE
		 bFlushingRequested :=1;
		error:= DosingSetPoint- LP.Dosing_Urea_Flowmeter.PV;
		IF ( ABS(error) >  Dosing_PID_Gain.Error_Window_Max) AND ( PIDFirstTimeReleaseCnt>  PIDFirstTimeReleaseDelay* uliTick) THEN
			PIDErrorCnt:=PIDErrorCnt+1;
			IF (PIDErrorCnt > PIDFirstTimeDelay* uliTick) THEN
			 DosingPIDbFirstTime:= 1;
			END_IF;
		ELSE
			 PIDErrorCnt:=0;
		END_IF


		LIDosingCV(In1:= LP.Reducing_Agent_Setpoint.PV,iB:= stB4Dosing,iC:= stC4Dosing,MaxID:= uiDosingLaw,Out1=>rOutputSet);

		IF (rOutputSet <0.0) THEN
			rOutputSet :=0.0;
		ELSIF (rOutputSet >100.0) THEN
			rOutputSet :=100.0;
		END_IF



(*		U_Old:= Dosing.oDosingControlVV.rAOValue; *)
		U_Old :=LP.Dosing_Control_VV.PV;
		 pid_Dosing.OutPreSet :=U_Old;
		 pid_Dosing.OutPre  :=U_Old;

		IF ( iDosingPIDCnt > PIDOntime* uliTick) AND ( DosingPIDbFirstTime) THEN
			 DosingPIDbFirstTime:=FALSE;
			 iDosingPIDCnt:=0;
		END_IF

		IF ( DosingPIDbFirstTime) THEN
			  PIDFirstTimeReleaseCnt:=0;
			 	 pid_Dosing.PreSet :=1;
				 pid_Dosing.OutPreSet :=rOutputSet;
				 pid_Dosing.OutMax:= Dosing_PID_Gain.MaxOutput;
			 	 pid_Dosing.OutMin:= Dosing_PID_Gain.MinOutput;
				(*pid_reg4(v:= pid_Dosing );
				U_Out:= pid_Dosing.Out;*)   
				LIDosingCV(In1:= LP.Reducing_Agent_Setpoint.PV,iB:= stB4Dosing,iC:= stC4Dosing,MaxID:= uiDosingLaw,Out1=>rOutputSet);
				U_Out:= rOutputSet;
		ELSE 
			 PIDFirstTimeReleaseCnt:= PIDFirstTimeReleaseCnt+1;
			 pid_Dosing.Ki:= Dosing_PID_Gain.Ki;
			 pid_Dosing.Kp:= Dosing_PID_Gain.Kp;
			 pid_Dosing.Kd:= Dosing_PID_Gain.Kd;
			 pid_Dosing.Kc:=Kc;
			 pid_Dosing.K:=K;
			 pid_Dosing.rdt:=rdt;
			 pid_Dosing.ErrDev:= Dosing_PID_Gain.Settling_Error;
			 pid_Dosing.OutMax:= Dosing_PID_Gain.MaxOutput;
			 pid_Dosing.OutMin:= Dosing_PID_Gain.MinOutput;


			IF (ABS(error)> Dosing_PID_Gain.Error_Window_Min) THEN
				 pid_Dosing.OutMaxRate:= Dosing_PID_Gain.MaxUpdate;
			ELSE
				 pid_Dosing.OutMaxRate:= Dosing_PID_Gain.MinUpdate;
			END_IF
			
			
			IF ( iDosingPIDCnt>3) THEN
				
				 	 pid_Dosing.PreSet :=0;
				 	 pid_Dosing.OutPreSet :=U_Old;
					 pid_Dosing.Ref :=DosingSetPoint;
					 pid_Dosing.Fdb := LP.Dosing_Urea_Flowmeter.PV;
(*					 aiDosingFlowMeter.rAIValue; *)

					pid_reg4(v:= pid_Dosing );

					U_Out:= pid_Dosing.Out;		 
				
			ELSE
				 pid_Dosing.PreSet :=1;
				 pid_Dosing.OutPreSet :=U_Old;
				 pid_Dosing.Ref :=DosingSetPoint;
				 pid_Dosing.Fdb := LP.Dosing_Urea_Flowmeter.PV;
(*				 aiDosingFlowMeter.rAIValue; *)
				pid_reg4( v:= pid_Dosing );  		
	
				U_Out:= pid_Dosing.Out;	
			END_IF 	
		END_IF
		
(*		 Dosing.oDosingControlVV.rAOValue:=U_Out; *)
		LP.Dosing_Control_VV.AV := U_Out;
	
	END_IF


END_PROGRAM