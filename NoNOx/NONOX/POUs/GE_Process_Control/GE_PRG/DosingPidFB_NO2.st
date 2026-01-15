PROGRAM DosingPidFB_NO2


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
	pid_reg2:pid_reg4_calc_1;
	DosingSetPoint2: REAL;
	rOutputSet_ReducingSP: REAL;
	rOutputSet_ControlVV: REAL;
	uiflushingdelaycount: UINT;
	AI_FB :   HAI         ;
END_VAR

 	No2.iDosingPIDCnt:= No2.iDosingPIDCnt+1;
	IF ( No2.iDosingPIDCnt >60000) THEN
		 No2.iDosingPIDCnt:=10;
	END_IF

	DosingSetPoint:= No2.Reducing_Agent_Setpoint.PV;
	IF (DosingSetPoint <=0.0) THEN
		DosingSetPoint :=0.0;
	ELSIF (DosingSetPoint >=120.0) THEN
		DosingSetPoint :=120.0;
	END_IF

	LIDosingCV(	(*input value*)			In1:= DosingSetPoint ,
					(*input DATA table*)	iC:= No2.stC4Dosing,
					(*OUTPUT DATA table*)	iB:= No2.stB4Dosing,
					(*Array number*)		MaxID:= No2.GE_SET.uiDosingLaw,
					(*output value*)		Out1=>rOutputSet_ControlVV);
	IF (rOutputSet_ControlVV <=0.0) THEN
		rOutputSet_ControlVV :=0.0;
	ELSIF (rOutputSet_ControlVV >=100.0) THEN
		rOutputSet_ControlVV :=100.0;
	END_IF

	IF (DosingSetPoint<= No2.GE_SET.stDosingReadyParamArr[12].VAL) THEN
		IF ( stControlParam.Bits.DosingSafetyCheck) THEN
			iSetpointLowCount:=0;
			(*No2.Dosing_Control_VV.AV :=U_Out:=U_Old:=0.0;*)
		ELSE
			iSetpointLowCount :=iSetpointLowCount+1;
			IF (iSetpointLowCount> 60* uliTick) THEN
			(*	 No2.iUreaInjectionState :=30;
				 No2.iUreaInjectionCnt :=0;   20200227 for nox test*)
				(* No2.fPIDEnable:=0;*)
			(*	 No2.DosingPIDbFirstTime:=TRUE;*);
			END_IF
		END_IF;

		(*No2.Dosing_Control_VV.AV :=U_Out:=U_Old:=0.0;*)
		uiflushingdelaycount:=0;
	ELSE
			No2.bFlushingRequested :=1;
			error:= DosingSetPoint- No2.Dosing_Urea_Flowmeter.PV;
			IF(No2.EngineLoad_over_deviation=TRUE OR  No2.NOX_over_deviation=TRUE)THEN
				No2.DosingPIDbFirstTime:= 1;
				 No2.iDosingPIDCnt:=0;
			END_IF

			U_Old :=  No2.Dosing_Control_VV.AV;
			 No2.pid_Dosing.OutPreSet :=U_Old;
			 No2.pid_Dosing.OutPre  :=U_Old;
			IF (( No2.iDosingPIDCnt > PIDOntime* uliTick) AND ( No2.DosingPIDbFirstTime)) THEN
				 No2.DosingPIDbFirstTime:=FALSE;
				 No2.iDosingPIDCnt:=0;
			END_IF

			IF ( No2.DosingPIDbFirstTime) THEN
				  	 No2.PIDFirstTimeReleaseCnt:=0;
				 	 No2.pid_Dosing.PreSet :=1;
					 No2.pid_Dosing.OutPreSet :=rOutputSet_ControlVV;
					 No2.pid_Dosing.OutMax:= No2.GE_SET.Dosing_PID_GainArr[7].VAL;
				 	 No2.pid_Dosing.OutMin:= No2.GE_SET.Dosing_PID_GainArr[8].VAL;
					pid_reg2(v:= No2.pid_Dosing );
					U_Out:= No2.pid_Dosing.Out;
			ELSE 
					 No2.PIDFirstTimeReleaseCnt:=  No2.PIDFirstTimeReleaseCnt+1;
					 No2.pid_Dosing.Kp:= No2.GE_SET.Dosing_PID_GainArr[1].VAL;
					 No2.pid_Dosing.Ki:= No2.GE_SET.Dosing_PID_GainArr[2].VAL;
					 No2.pid_Dosing.Kd:= No2.GE_SET.Dosing_PID_GainArr[3].VAL;
					 No2.pid_Dosing.Kc:=Kc;
					 No2.pid_Dosing.K:=K;
					 No2.pid_Dosing.rdt:=rdt;
					 No2.pid_Dosing.ErrDev:= No2.GE_SET.Dosing_PID_GainArr[4].VAL;
					 No2.pid_Dosing.OutMax:= No2.GE_SET.Dosing_PID_GainArr[7].VAL;
					 No2.pid_Dosing.OutMin:= No2.GE_SET.Dosing_PID_GainArr[8].VAL;
					IF (ABS(error)> No2.GE_SET.Dosing_PID_GainArr[10].VAL) THEN
						 No2.pid_Dosing.OutMaxRate:= No2.GE_SET.Dosing_PID_GainArr[5].VAL;
					ELSE
						 No2.pid_Dosing.OutMaxRate:= No2.GE_SET.Dosing_PID_GainArr[6].VAL;
					END_IF

				IF ( No2.iDosingPIDCnt>3) THEN
						 	 No2.pid_Dosing.PreSet :=0;
						 	 No2.pid_Dosing.OutPreSet :=U_Old;
							 No2.pid_Dosing.Ref :=DosingSetPoint;
							 No2.pid_Dosing.Fdb := No2.Dosing_Urea_Flowmeter.PV;
							pid_reg2(v:= No2.pid_Dosing );
							U_Out:= No2.pid_Dosing.Out;
					ELSE
						 No2.pid_Dosing.PreSet :=1;
						 No2.pid_Dosing.OutPreSet :=U_Old;
						 No2.pid_Dosing.Ref :=DosingSetPoint;
						 No2.pid_Dosing.Fdb := No2.Dosing_Urea_Flowmeter.PV;
						pid_reg2( v:= No2.pid_Dosing );
						U_Out:= No2.pid_Dosing.Out;
					END_IF
			END_IF
		No2.Dosing_Control_VV.AV := U_Out;
	END_IF

END_PROGRAM