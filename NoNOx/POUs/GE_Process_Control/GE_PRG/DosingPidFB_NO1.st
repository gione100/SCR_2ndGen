PROGRAM DosingPidFB_NO1
VAR
	iSetpointLowCount:UDINT:=0;
    DosingSetPoint:REAL;
 	LIDosingCV:LinearInterpolation;
	LInoxTarget: LinearInterpolation;
	LInoxTarget2: LinearInterpolation;
	PIDFirstTimeReleaseCnt:UINT:=0;
 	error:REAL:=0.0;
 	NOx_error:REAL:=0.0;
	U_Old:REAL:=0.0;
	U_Out:REAL:=0.0;
 	rOutputSet:REAL:=0.0;
	PIDErrorCnt:UINT:=0;
	PIDOntime:UINT:=10;
	Kc:REAL:=0.25;
	K:REAL:=1.0;
	pid_reg1:pid_reg4_calc_1;
	DosingSetPoint2: REAL;
	rOutputSet_ReducingSP: REAL;
	rOutputSet_ControlVV: REAL;
	uiflushingdelaycount: UINT;
	AI_FB :   HAI;
	oldDosingSetPoint: REAL;
	rOutputSet_NOXTarget: REAL;
	NOxcontroloverflag: BOOL;
	nox_control_line: REAL;
END_VAR

 	No1.iDosingPIDCnt:= No1.iDosingPIDCnt+1;
	IF ( No1.iDosingPIDCnt >60000) THEN
		 No1.iDosingPIDCnt:=10;
	END_IF

	DosingSetPoint:= No1.Reducing_Agent_Setpoint.PV;
	IF (DosingSetPoint <=0.0) THEN
		DosingSetPoint :=0.0;
	ELSIF (DosingSetPoint >=120.0) THEN
		DosingSetPoint :=120.0;
	END_IF

	LIDosingCV(	(*input value*)			In1:= DosingSetPoint ,
					(*input DATA table*)	iC:= No1.stC4Dosing,
					(*OUTPUT DATA table*)	iB:= No1.stB4Dosing,
					(*Array number*)		MaxID:= No1.GE_SET.uiDosingLaw,
					(*output value*)		Out1=>rOutputSet_ControlVV);
	IF (rOutputSet_ControlVV <=0.0) THEN
		rOutputSet_ControlVV :=0.0;
	ELSIF (rOutputSet_ControlVV >=100.0) THEN
		rOutputSet_ControlVV :=100.0;
	END_IF

	IF (DosingSetPoint<= No1.GE_SET.stDosingReadyParamArr[12].VAL) THEN
		IF ( stControlParam.Bits.DosingSafetyCheck) THEN
			iSetpointLowCount:=0;
			(*No1.Dosing_Control_VV.AV :=U_Out:=U_Old:=0.0;*)
		ELSE
			iSetpointLowCount :=iSetpointLowCount+1;
			IF (iSetpointLowCount> 60* uliTick) THEN
			(*	 No1.iUreaInjectionState :=30;
				 No1.iUreaInjectionCnt :=0;   20200227 for nox test*)
				(* No1.fPIDEnable:=0;*)
			(*	 No1.DosingPIDbFirstTime:=TRUE;*);
			END_IF
		END_IF;

		(*No1.Dosing_Control_VV.AV :=U_Out:=U_Old:=0.0;*)
		uiflushingdelaycount:=0;
	ELSE
			No1.bFlushingRequested :=1;
			error:= DosingSetPoint- No1.Dosing_Urea_Flowmeter.PV;
			IF(No1.EngineLoad_over_deviation=TRUE OR  No1.NOX_over_deviation=TRUE)THEN
				No1.DosingPIDbFirstTime:= 1;
				 No1.iDosingPIDCnt:=0;
			END_IF

			U_Old :=  No1.Dosing_Control_VV.AV;
			 No1.pid_Dosing.OutPreSet :=U_Old;
			 No1.pid_Dosing.OutPre  :=U_Old;
			IF (( No1.iDosingPIDCnt > PIDOntime* uliTick) AND ( No1.DosingPIDbFirstTime)) THEN
				 No1.DosingPIDbFirstTime:=FALSE;
				 No1.iDosingPIDCnt:=0;
			END_IF

			IF ( No1.DosingPIDbFirstTime) THEN
				  	 No1.PIDFirstTimeReleaseCnt:=0;
				 	 No1.pid_Dosing.PreSet :=1;
					 No1.pid_Dosing.OutPreSet :=rOutputSet_ControlVV;
					 No1.pid_Dosing.OutMax:= No1.GE_SET.Dosing_PID_GainArr[7].VAL;
				 	 No1.pid_Dosing.OutMin:= No1.GE_SET.Dosing_PID_GainArr[8].VAL;
					pid_reg1(v:= No1.pid_Dosing );
					U_Out:= No1.pid_Dosing.Out;
			ELSE 
					 No1.PIDFirstTimeReleaseCnt:=  No1.PIDFirstTimeReleaseCnt+1;
					 No1.pid_Dosing.Kp:= No1.GE_SET.Dosing_PID_GainArr[1].VAL;
					 No1.pid_Dosing.Ki:= No1.GE_SET.Dosing_PID_GainArr[2].VAL;
					 No1.pid_Dosing.Kd:= No1.GE_SET.Dosing_PID_GainArr[3].VAL;
					 No1.pid_Dosing.Kc:=Kc;
					 No1.pid_Dosing.K:=K;
					 No1.pid_Dosing.rdt:=rdt;
					 No1.pid_Dosing.ErrDev:= No1.GE_SET.Dosing_PID_GainArr[4].VAL;
					 No1.pid_Dosing.OutMax:= No1.GE_SET.Dosing_PID_GainArr[7].VAL;
					 No1.pid_Dosing.OutMin:= No1.GE_SET.Dosing_PID_GainArr[8].VAL;
					IF (ABS(error)> No1.GE_SET.Dosing_PID_GainArr[10].VAL) THEN
						 No1.pid_Dosing.OutMaxRate:= No1.GE_SET.Dosing_PID_GainArr[5].VAL;
					ELSE
						 No1.pid_Dosing.OutMaxRate:= No1.GE_SET.Dosing_PID_GainArr[6].VAL;
					END_IF

				IF ( No1.iDosingPIDCnt>3) THEN
						 	 No1.pid_Dosing.PreSet :=0;
						 	 No1.pid_Dosing.OutPreSet :=U_Old;
							 No1.pid_Dosing.Ref :=DosingSetPoint;
							 No1.pid_Dosing.Fdb := No1.Dosing_Urea_Flowmeter.PV;
							pid_reg1(v:= No1.pid_Dosing );
							U_Out:= No1.pid_Dosing.Out;
					ELSE
						 No1.pid_Dosing.PreSet :=1;
						 No1.pid_Dosing.OutPreSet :=U_Old;
						 No1.pid_Dosing.Ref :=DosingSetPoint;
						 No1.pid_Dosing.Fdb := No1.Dosing_Urea_Flowmeter.PV;
						pid_reg1( v:= No1.pid_Dosing );
						U_Out:= No1.pid_Dosing.Out;
					END_IF
			END_IF
		No1.Dosing_Control_VV.AV := U_Out;
	END_IF


END_PROGRAM