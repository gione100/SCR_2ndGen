PROGRAM DosingPidFB_NO3

VAR
	iSetpointLowCount:UDINT:=0;
    DosingSetPoint:REAL;
 	LIDosingCV:LinearInterpolation;
	PIDFirstTimeReleaseCnt:UINT:=0;
 	error:REAL:=0.0;
	U_Old:REAL:=0.0;
	U_Out:REAL:=0.0;
 	rOutputSet:REAL:=0.0;
	PIDErrorCnt:UINT:=0;
	PIDFirstTimeReleaseDelay:UINT:=120;
	PIDOntime:UINT:=10;
	Kc:REAL:=0.25;
	K:REAL:=1.0;
	pid_reg3:pid_reg4_calc_1;
	DosingSetPoint2: REAL;
	rOutputSet_ReducingSP: REAL;
	rOutputSet_ControlVV: REAL;
	uiflushingdelaycount: UINT;
	AI_FB :   HAI         ;
END_VAR

 	No3.iDosingPIDCnt:= No3.iDosingPIDCnt+1;
	IF ( No3.iDosingPIDCnt >60000) THEN
		 No3.iDosingPIDCnt:=10;
	END_IF

	DosingSetPoint:= No3.Reducing_Agent_Setpoint.PV;
	IF (DosingSetPoint <=0.0) THEN
		DosingSetPoint :=0.0;
	ELSIF (DosingSetPoint >=120.0) THEN
		DosingSetPoint :=120.0;
	END_IF

	LIDosingCV(	(*input value*)			In1:= DosingSetPoint ,
					(*input DATA table*)	iC:= No3.stC4Dosing,
					(*OUTPUT DATA table*)	iB:= No3.stB4Dosing,
					(*Array number*)		MaxID:= No3.GE_SET.uiDosingLaw,
					(*output value*)		Out1=>rOutputSet_ControlVV);
	IF (rOutputSet_ControlVV <=0.0) THEN
		rOutputSet_ControlVV :=0.0;
	ELSIF (rOutputSet_ControlVV >=100.0) THEN
		rOutputSet_ControlVV :=100.0;
	END_IF

	IF (DosingSetPoint<= No3.GE_SET.stDosingReadyParamArr[12].VAL) THEN
		IF ( stControlParam.Bits.DosingSafetyCheck) THEN
			iSetpointLowCount:=0;
			(*No3.Dosing_Control_VV.AV :=U_Out:=U_Old:=0.0;*)
		ELSE
			iSetpointLowCount :=iSetpointLowCount+1;
			IF (iSetpointLowCount> 60* uliTick) THEN
			(*	 No3.iUreaInjectionState :=30;
				 No3.iUreaInjectionCnt :=0;   20200227 for nox test*)
				(* No3.fPIDEnable:=0;*)
			(*	 No3.DosingPIDbFirstTime:=TRUE;*);
			END_IF
		END_IF;

		(*No3.Dosing_Control_VV.AV :=U_Out:=U_Old:=0.0;*)
		uiflushingdelaycount:=0;
	ELSE
			No3.bFlushingRequested :=1;
			error:= DosingSetPoint- No3.Dosing_Urea_Flowmeter.PV;
			IF(No3.EngineLoad_over_deviation=TRUE OR  No3.NOX_over_deviation=TRUE)THEN
				No3.DosingPIDbFirstTime:= 1;
				 No3.iDosingPIDCnt:=0;
			END_IF

			U_Old :=  No3.Dosing_Control_VV.AV;
			 No3.pid_Dosing.OutPreSet :=U_Old;
			 No3.pid_Dosing.OutPre  :=U_Old;
			IF (( No3.iDosingPIDCnt > PIDOntime* uliTick) AND ( No3.DosingPIDbFirstTime)) THEN
				 No3.DosingPIDbFirstTime:=FALSE;
				 No3.iDosingPIDCnt:=0;
			END_IF

			IF ( No3.DosingPIDbFirstTime) THEN
				  	 No3.PIDFirstTimeReleaseCnt:=0;
				 	 No3.pid_Dosing.PreSet :=1;
					 No3.pid_Dosing.OutPreSet :=rOutputSet_ControlVV;
					 No3.pid_Dosing.OutMax:= No3.GE_SET.Dosing_PID_GainArr[7].VAL;
				 	 No3.pid_Dosing.OutMin:= No3.GE_SET.Dosing_PID_GainArr[8].VAL;
					pid_reg3(v:= No3.pid_Dosing );
					U_Out:= No3.pid_Dosing.Out;
			ELSE 
					 No3.PIDFirstTimeReleaseCnt:=  No3.PIDFirstTimeReleaseCnt+1;
					 No3.pid_Dosing.Kp:= No3.GE_SET.Dosing_PID_GainArr[1].VAL;
					 No3.pid_Dosing.Ki:= No3.GE_SET.Dosing_PID_GainArr[2].VAL;
					 No3.pid_Dosing.Kd:= No3.GE_SET.Dosing_PID_GainArr[3].VAL;
					 No3.pid_Dosing.Kc:=Kc;
					 No3.pid_Dosing.K:=K;
					 No3.pid_Dosing.rdt:=rdt;
					 No3.pid_Dosing.ErrDev:= No3.GE_SET.Dosing_PID_GainArr[4].VAL;
					 No3.pid_Dosing.OutMax:= No3.GE_SET.Dosing_PID_GainArr[7].VAL;
					 No3.pid_Dosing.OutMin:= No3.GE_SET.Dosing_PID_GainArr[8].VAL;
					IF (ABS(error)> No3.GE_SET.Dosing_PID_GainArr[10].VAL) THEN
						 No3.pid_Dosing.OutMaxRate:= No3.GE_SET.Dosing_PID_GainArr[5].VAL;
					ELSE
						 No3.pid_Dosing.OutMaxRate:= No3.GE_SET.Dosing_PID_GainArr[6].VAL;
					END_IF

				IF ( No3.iDosingPIDCnt>3) THEN
						 	 No3.pid_Dosing.PreSet :=0;
						 	 No3.pid_Dosing.OutPreSet :=U_Old;
							 No3.pid_Dosing.Ref :=DosingSetPoint;
							 No3.pid_Dosing.Fdb := No3.Dosing_Urea_Flowmeter.PV;
							pid_reg3(v:= No3.pid_Dosing );
							U_Out:= No3.pid_Dosing.Out;
					ELSE
						 No3.pid_Dosing.PreSet :=1;
						 No3.pid_Dosing.OutPreSet :=U_Old;
						 No3.pid_Dosing.Ref :=DosingSetPoint;
						 No3.pid_Dosing.Fdb := No3.Dosing_Urea_Flowmeter.PV;
						pid_reg3( v:= No3.pid_Dosing );
						U_Out:= No3.pid_Dosing.Out;
					END_IF
			END_IF
		No3.Dosing_Control_VV.AV := U_Out;
	END_IF

END_PROGRAM