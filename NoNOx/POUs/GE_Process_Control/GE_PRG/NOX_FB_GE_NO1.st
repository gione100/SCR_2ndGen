PROGRAM NOX_FB_GE_NO1
VAR
	iNOXFBCnt: UINT;
	LInoxTarget2: LinearInterpolation;
	LInoxTarget1: LinearInterpolation;
	rOutputSet_NOXTarget: REAL;
	DosingSetPoint: REAL;
	NOXTarget: REAL;
	Check_NOX_Target_deviation:REAL := 150; (*ppm*)
	error:REAL:=0.0;
	U_Old:REAL:=0.0;
	U_Out:REAL:=0.0;
	Kc:REAL:=0.25;
	K:REAL:=1.0;
	pid_reg41:pid_reg4_calc_1;
	rOutputSet_dosingflow:REAL;
	cnt_nox_con_max: UINT;
END_VAR
	iNOXFBCnt:= iNOXFBCnt+1;
	LInoxTarget2((*input value*)		In1:= No1.Engine_Load.PV ,
				(*input DATA table*)	iC:= No1.stA4NOX,
				(*OUTPUT DATA table*)	iB:= No1.stC4NOX,
				(*Array number*)		MaxID:= No1.GE_SET.uiNOXLaw,
				(*output value*)		Out1=>rOutputSet_NOXTarget);
		No1.NOx_Target_ppm:= rOutputSet_NOXTarget;
		error:= No1.NOx_Target_ppm- No1.Nox_Concentration.PV;
		U_Old :=  No1.Nox_FB_Compenasator;




		No1.pid_NOx.OutPreSet :=U_Old;
		No1.pid_NOx.OutPre  :=U_Old;

		 No1.pid_NOx.Kp:= No1.GE_SET.NOX_PID_GainArr[1].VAL;
		 No1.pid_NOx.Ki:= No1.GE_SET.NOX_PID_GainArr[2].VAL;
		 No1.pid_NOx.Kd:= No1.GE_SET.NOX_PID_GainArr[3].VAL;
		 No1.pid_NOx.Kc:=Kc;
		 No1.pid_NOx.K:=K;
		 No1.pid_NOx.rdt:=rdt;
		 No1.pid_NOx.ErrDev:= No1.GE_SET.NOX_PID_GainArr[4].VAL;
		 No1.pid_NOx.OutMax:= No1.DosingSetPoint_ref * No1.GE_SET.NOX_PID_GainArr[7].VAL/100.0;
		 No1.pid_NOx.OutMin:= No1.DosingSetPoint_ref * No1.GE_SET.NOX_PID_GainArr[8].VAL/100.0;
		IF (ABS(error)> Check_NOX_Target_deviation) THEN
			No1.pid_NOx.OutMaxRate:= No1.GE_SET.NOX_PID_GainArr[5].VAL;
		ELSE
			No1.pid_NOx.OutMaxRate:= No1.GE_SET.NOX_PID_GainArr[6].VAL;
		END_IF

		IF ( iNOXFBCnt>3) THEN
			 No1.pid_NOx.PreSet :=0;
			No1.pid_NOx.OutPreSet :=U_Old;
			 No1.pid_NOx.Ref := No1.NOx_Target_ppm;
			 No1.pid_NOx.Fdb := No1.Nox_Concentration.PV;
			pid_reg41(v:= No1.pid_NOx );
			U_Out:= No1.pid_NOx.Out;

 		ELSE
			 No1.pid_NOx.PreSet :=1;
			 No1.pid_NOx.OutPreSet :=U_Old;
			 No1.pid_NOx.Ref :=No1.NOx_Target_ppm;
			 No1.pid_NOx.Fdb := No1.Nox_Concentration.PV;
			pid_reg41( v:= No1.pid_NOx );
			U_Out:= No1.pid_NOx.Out;
		END_IF

	No1.Nox_FB_Compenasator:=U_Out;

	IF(U_Out =No1.pid_NOx.OutMax OR U_Out =No1.pid_NOx.OutMin )THEN
		cnt_nox_con_max:=cnt_nox_con_max +1;
		IF(cnt_nox_con_max>600 * uMainTick)THEN
			No1.ioFault.Bits.NOx_compensation_timeout:=1;
		END_IF
	ELSE
		No1.ioFault.Bits.NOx_compensation_timeout:=0;
		cnt_nox_con_max:=0;
	END_IF

END_PROGRAM