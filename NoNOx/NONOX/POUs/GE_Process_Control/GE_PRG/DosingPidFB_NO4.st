PROGRAM DosingPidFB_NO4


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
	pid_reg4:pid_reg4_calc_1;
	DosingSetPoint2: REAL;
	rOutputSet_ReducingSP: REAL;
	rOutputSet_ControlVV: REAL;
	uiflushingdelaycount: UINT;
	AI_FB :   HAI         ;
END_VAR

 	No4.iDosingPIDCnt:= No4.iDosingPIDCnt+1;
	IF ( No4.iDosingPIDCnt >60000) THEN
		 No4.iDosingPIDCnt:=10;
	END_IF

	DosingSetPoint:= No4.Reducing_Agent_Setpoint.PV;
	IF (DosingSetPoint <=0.0) THEN
		DosingSetPoint :=0.0;
	ELSIF (DosingSetPoint >=120.0) THEN
		DosingSetPoint :=120.0;
	END_IF

	LIDosingCV(	(*input value*)			In1:= DosingSetPoint ,
					(*input DATA table*)	iC:= No4.stC4Dosing,
					(*OUTPUT DATA table*)	iB:= No4.stB4Dosing,
					(*Array number*)		MaxID:= No4.GE_SET.uiDosingLaw,
					(*output value*)		Out1=>rOutputSet_ControlVV);
	IF (rOutputSet_ControlVV <=0.0) THEN
		rOutputSet_ControlVV :=0.0;
	ELSIF (rOutputSet_ControlVV >=100.0) THEN
		rOutputSet_ControlVV :=100.0;
	END_IF

	IF (DosingSetPoint<= No4.GE_SET.stDosingReadyParamArr[12].VAL) THEN
		IF ( stControlParam.Bits.DosingSafetyCheck) THEN
			iSetpointLowCount:=0;
			(*No4.Dosing_Control_VV.AV :=U_Out:=U_Old:=0.0;*)
		ELSE
			iSetpointLowCount :=iSetpointLowCount+1;
			IF (iSetpointLowCount> 60* uliTick) THEN
			(*	 No4.iUreaInjectionState :=30;
				 No4.iUreaInjectionCnt :=0;   20200227 for nox test*)
				(* No4.fPIDEnable:=0;*)
			(*	 No4.DosingPIDbFirstTime:=TRUE;*);
			END_IF
		END_IF;

		(*No4.Dosing_Control_VV.AV :=U_Out:=U_Old:=0.0;*)
		uiflushingdelaycount:=0;
	ELSE
			No4.bFlushingRequested :=1;
			error:= DosingSetPoint- No4.Dosing_Urea_Flowmeter.PV;
			IF(No4.EngineLoad_over_deviation=TRUE OR  No4.NOX_over_deviation=TRUE)THEN
				No4.DosingPIDbFirstTime:= 1;
				 No4.iDosingPIDCnt:=0;
			END_IF

			U_Old :=  No4.Dosing_Control_VV.AV;
			 No4.pid_Dosing.OutPreSet :=U_Old;
			 No4.pid_Dosing.OutPre  :=U_Old;
			IF (( No4.iDosingPIDCnt > PIDOntime* uliTick) AND ( No4.DosingPIDbFirstTime)) THEN
				 No4.DosingPIDbFirstTime:=FALSE;
				 No4.iDosingPIDCnt:=0;
			END_IF

			IF ( No4.DosingPIDbFirstTime) THEN
				  	 No4.PIDFirstTimeReleaseCnt:=0;
				 	 No4.pid_Dosing.PreSet :=1;
					 No4.pid_Dosing.OutPreSet :=rOutputSet_ControlVV;
					 No4.pid_Dosing.OutMax:= No4.GE_SET.Dosing_PID_GainArr[7].VAL;
				 	 No4.pid_Dosing.OutMin:= No4.GE_SET.Dosing_PID_GainArr[8].VAL;
					pid_reg4(v:= No4.pid_Dosing );
					U_Out:= No4.pid_Dosing.Out;
			ELSE 
					 No4.PIDFirstTimeReleaseCnt:=  No4.PIDFirstTimeReleaseCnt+1;
					 No4.pid_Dosing.Kp:= No4.GE_SET.Dosing_PID_GainArr[1].VAL;
					 No4.pid_Dosing.Ki:= No4.GE_SET.Dosing_PID_GainArr[2].VAL;
					 No4.pid_Dosing.Kd:= No4.GE_SET.Dosing_PID_GainArr[3].VAL;
					 No4.pid_Dosing.Kc:=Kc;
					 No4.pid_Dosing.K:=K;
					 No4.pid_Dosing.rdt:=rdt;
					 No4.pid_Dosing.ErrDev:= No4.GE_SET.Dosing_PID_GainArr[4].VAL;
					 No4.pid_Dosing.OutMax:= No4.GE_SET.Dosing_PID_GainArr[7].VAL;
					 No4.pid_Dosing.OutMin:= No4.GE_SET.Dosing_PID_GainArr[8].VAL;
					IF (ABS(error)> No4.GE_SET.Dosing_PID_GainArr[10].VAL) THEN
						 No4.pid_Dosing.OutMaxRate:= No4.GE_SET.Dosing_PID_GainArr[5].VAL;
					ELSE
						 No4.pid_Dosing.OutMaxRate:= No4.GE_SET.Dosing_PID_GainArr[6].VAL;
					END_IF

				IF ( No4.iDosingPIDCnt>3) THEN
						 	 No4.pid_Dosing.PreSet :=0;
						 	 No4.pid_Dosing.OutPreSet :=U_Old;
							 No4.pid_Dosing.Ref :=DosingSetPoint;
							 No4.pid_Dosing.Fdb := No4.Dosing_Urea_Flowmeter.PV;
							pid_reg4(v:= No4.pid_Dosing );
							U_Out:= No4.pid_Dosing.Out;
					ELSE
						 No4.pid_Dosing.PreSet :=1;
						 No4.pid_Dosing.OutPreSet :=U_Old;
						 No4.pid_Dosing.Ref :=DosingSetPoint;
						 No4.pid_Dosing.Fdb := No4.Dosing_Urea_Flowmeter.PV;
						pid_reg4( v:= No4.pid_Dosing );
						U_Out:= No4.pid_Dosing.Out;
					END_IF
			END_IF
		No4.Dosing_Control_VV.AV := U_Out;
	END_IF

END_PROGRAM