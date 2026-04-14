PROGRAM CheckIO_Sec
VAR
	iCnt:UINT:=0;
	Check_Engineload_deviation: REAL := 5; (*%*)
	Check_NOX_deviation: REAL := 50; (*ppm*)
	Check_NOX_Target_deviation: REAL := 150; (*ppm*)

	LP_Engineload_deviation: REAL;
	No1_Engineload_deviation: REAL;
	No2_Engineload_deviation: REAL;
	No3_Engineload_deviation: REAL;
	No4_Engineload_deviation: REAL;

	LP_NOX_sensor_value_deviation: REAL;
	No1_NOX_sensor_value_deviation: REAL;
	No2_NOX_sensor_value_deviation: REAL;
	No3_NOX_sensor_value_deviation: REAL;
	No4_NOX_sensor_value_deviation: REAL;

	old_No1_Engine_Load: REAL;
	old_No1_Nox_Concentration: REAL;
	old_No2_Engine_Load: REAL;
	old_No2_Nox_Concentration: REAL;
	old_No3_Engine_Load: REAL;
	old_No3_Nox_Concentration: REAL;
	old_No4_Engine_Load: REAL;
	old_No4_Nox_Concentration: REAL;
	burner_run_count2: UINT;
	burner_run_count: UINT;
	blow_run_count: UINT;
	blow_run_count2: UINT;
END_VAR
iCnt:=iCnt+1;

	No1_Engineload_deviation:= ABS(No1.Engine_Load.PV - old_No1_Engine_Load);
	IF (No1_Engineload_deviation< Check_Engineload_deviation) THEN
		No1.EngineLoad_over_deviation:=	FALSE;
	ELSE
		No1.EngineLoad_over_deviation:=	TRUE;
	END_IF;

	No2_Engineload_deviation:= ABS(No2.Engine_Load.PV - old_No2_Engine_Load);
	IF (No2_Engineload_deviation< Check_Engineload_deviation) THEN
		No2.EngineLoad_over_deviation:=	FALSE;
	ELSE
		No2.EngineLoad_over_deviation:=	TRUE;
	END_IF;

	No3_Engineload_deviation:=(ABS( No3.Engine_Load.PV - old_No3_Engine_Load));
	IF (No3_Engineload_deviation< Check_Engineload_deviation) THEN
		No3.EngineLoad_over_deviation:=	FALSE;
	ELSE
		No3.EngineLoad_over_deviation:=	TRUE;
	END_IF;

	No4_Engineload_deviation:=(ABS( No4.Engine_Load.PV - old_No4_Engine_Load));
	IF (No4_Engineload_deviation< Check_Engineload_deviation) THEN
		No4.EngineLoad_over_deviation:=	FALSE;
	ELSE
		No4.EngineLoad_over_deviation:=	TRUE;
	END_IF;


	No1_NOX_sensor_value_deviation:= ABS(No1.Nox_Concentration.PV - old_No1_Nox_Concentration);
	IF (No1_NOX_sensor_value_deviation< Check_NOX_deviation) THEN
		No1.NOX_over_deviation:=	FALSE;
	ELSE
		No1.NOX_over_deviation:=	TRUE;
	END_IF;

	No2_NOX_sensor_value_deviation:= ABS(No2.Nox_Concentration.PV - old_No2_Nox_Concentration);
	IF (No2_NOX_sensor_value_deviation< Check_NOX_deviation) THEN
		No2.NOX_over_deviation:=	FALSE;
	ELSE
		No2.NOX_over_deviation:=	TRUE;
	END_IF;


	No3_NOX_sensor_value_deviation:= ABS(No3.Nox_Concentration.PV - old_No3_Nox_Concentration);
	IF (No3_NOX_sensor_value_deviation< Check_NOX_deviation) THEN
		No3.NOX_over_deviation:=	FALSE;
	ELSE
		No3.NOX_over_deviation:=	TRUE;
	END_IF;


	No4_NOX_sensor_value_deviation:= ABS(No4.Nox_Concentration.PV - old_No4_Nox_Concentration);
	IF (No4_NOX_sensor_value_deviation< Check_NOX_deviation) THEN
		No4.NOX_over_deviation:=	FALSE;
	ELSE
		No4.NOX_over_deviation:=	TRUE;
	END_IF;

	seccountup:= seccountup + 1;

 	old_No1_Engine_Load:=No1.Engine_Load.PV ;
	old_No1_Nox_Concentration:=No1.Nox_Concentration.PV;

	old_No2_Engine_Load:=No2.Engine_Load.PV ;
	old_No2_Nox_Concentration:=No2.Nox_Concentration.PV;

	old_No3_Engine_Load:=No3.Engine_Load.PV ;
	old_No3_Nox_Concentration:=No3.Nox_Concentration.PV;

	old_No4_Engine_Load:=No4.Engine_Load.PV ;
	old_No4_Nox_Concentration:=No4.Nox_Concentration.PV;
(*safety alarm*)


	IF(LP_BURNER.Blower_Allowed.PV=1)THEN
		blow_run_count :=blow_run_count+1;
		IF(LP_BURNER.Blower_Running.PV=0)THEN
			IF(blow_run_count>  stOpTime.Blower) THEN (*300 sec *)
				al_LP_SystemAlarm.Bits.Blower_seq_fail:=1;
			END_IF
		ELSE
			blow_run_count:=0;
			al_LP_SystemAlarm.Bits.Blower_seq_fail:=0;
		END_IF
	ELSE
		blow_run_count:=0;
	END_IF

	IF(LP_BURNER.Blower_Allowed.PV=0)THEN
		blow_run_count2 :=blow_run_count2+1;
		IF(LP_BURNER.Blower_Running.PV=1)THEN
			IF(blow_run_count2>  stOpTime.Blower) THEN (*300 sec *)
				al_LP_SystemAlarm.Bits.Blower_seq_fail:=1;
			END_IF
		ELSE
			blow_run_count2:=0;
			al_LP_SystemAlarm.Bits.Blower_seq_fail:=0;
		END_IF
	ELSE
		blow_run_count2:=0;
	END_IF

	IF(LP_BURNER.Burner_Allowed.PV=1)THEN
		burner_run_count :=burner_run_count+1;
		IF(LP_BURNER.Burner_Running.PV=0)THEN
			IF( burner_run_count>  stOpTime.Burner) THEN (*600 sec *)
					al_LP_SystemAlarm.Bits.Burner_seq_fail:=1;
			END_IF
		ELSE
			burner_run_count:=1;
			al_LP_SystemAlarm.Bits.Burner_seq_fail:=0;
		END_IF
	ELSE
		burner_run_count:=1;
	END_IF

	IF(LP_BURNER.Burner_Allowed.PV=0)THEN
		burner_run_count2 :=burner_run_count2+1;
		IF(LP_BURNER.Burner_Running.PV=1)THEN
			IF( burner_run_count2>  stOpTime.Burner) THEN (*600 sec *)
					al_LP_SystemAlarm.Bits.Burner_seq_fail:=1;
			END_IF
		ELSE
			burner_run_count2:=1;
			al_LP_SystemAlarm.Bits.Burner_seq_fail:=0;
		END_IF
	ELSE
		burner_run_count2:=1;
	END_IF

END_PROGRAM