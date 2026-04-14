PROGRAM Check_AI_Sensor_GE4

VAR

	bFirstRun: BOOL;
	rOutputSet_nox: REAL;
	LINoxTarget: LinearInterpolation;

	cnt_nox_con_HH: UINT;
	cnt_nox_con_HI: UINT;
	cnt_nox_con_LO: UINT;
	cnt_nox_con_LL: UINT;
	no4_alarm_count: BOOL;
END_VAR


	LINoxTarget(	(*input value*)			In1:= No4.Engine_Load.PV ,
					(*input DATA table*)	iC:= No4.stA4NOX,
					(*OUTPUT DATA table*)	iB:= No4.stC4NOX,
					(*Array number*)		MaxID:= No4.GE_SET.uiNOXLaw,
					(*output value*)		Out1=>rOutputSet_nox);
IF ( No4.GE_SET.stControlParam[7].VAL=1 AND No4.GE_SET.stControlParam[8].VAL=1) THEN (*ge nox*)
	No4.Nox_Concentration.ENA_HH:=1;
	No4.Nox_Concentration.ENA_HI:=1;
	No4.Nox_Concentration.ENA_LO:=1;
	No4.Nox_Concentration.ENA_LL:=1;
	No4.Nox_Concentration.VHH:=350;
	No4.Nox_Concentration.VHI:=250;
	No4.Nox_Concentration.VLO:=250;
	No4.Nox_Concentration.VLL:=300;
	No4.Nox_Concentration.DLY_HH:=300;
	No4.Nox_Concentration.DLY_HI:=300;
	No4.Nox_Concentration.DLY_LO:=300;
	No4.Nox_Concentration.DLY_LL:=300;

	IF( (No4.Nox_Concentration.PV -rOutputSet_nox) <= No4.Nox_Concentration.VLL)THEN
		cnt_nox_con_LL:=cnt_nox_con_LL+1;
		IF(cnt_nox_con_LL>No4.Nox_Concentration.DLY_LL * uMainTick)THEN
			No4.ALARM_LL.Data.3 :=No4.ALARM_LL.Bits.Nox_Concentration :=No4.Nox_Concentration.LL:=1 ;
		END_IF
	ELSE
		cnt_nox_con_LL:=0;
		No4.ALARM_LL.Data.3 :=No4.ALARM_LL.Bits.Nox_Concentration :=No4.Nox_Concentration.LL:=0;
	END_IF

	IF(  (No4.Nox_Concentration.PV -rOutputSet_nox )<= No4.Nox_Concentration.VLO)THEN
		cnt_nox_con_LO:=cnt_nox_con_LO+1;
		IF(cnt_nox_con_LO>No4.Nox_Concentration.DLY_LO * uMainTick)THEN
			No4.ALARM_LO.Data.3 :=No4.ALARM_LO.Bits.Nox_Concentration :=No4.Nox_Concentration.LO:=1 ;
		END_IF
	ELSE
		cnt_nox_con_LO:=0;
		No4.ALARM_LO.Data.3 :=No4.ALARM_LO.Bits.Nox_Concentration :=No4.Nox_Concentration.LO:=0;
	END_IF

	IF(  (No4.Nox_Concentration.PV -rOutputSet_nox) >= No4.Nox_Concentration.VHI)THEN
		cnt_nox_con_HI:=cnt_nox_con_HI+1;
		IF(cnt_nox_con_HI>No4.Nox_Concentration.DLY_HI * uMainTick)THEN
			No4.ALARM_HI.Data.3 :=No4.ALARM_HI.Bits.Nox_Concentration :=No4.Nox_Concentration.HI:=1 ;
		END_IF
	ELSE
		cnt_nox_con_HI:=0;
		No4.ALARM_HI.Data.3 :=No4.ALARM_HI.Bits.Nox_Concentration :=No4.Nox_Concentration.HI:=0;
	END_IF

	IF(  (No4.Nox_Concentration.PV -rOutputSet_nox) >= No4.Nox_Concentration.VHH)THEN
		cnt_nox_con_HH:=cnt_nox_con_HH+1;
		IF(cnt_nox_con_HH>No4.Nox_Concentration.DLY_HH * uMainTick)THEN
			No4.ALARM_HH.Data.3 :=No4.ALARM_HH.Bits.Nox_Concentration :=No4.Nox_Concentration.HH:=1 ;
		END_IF
	ELSE
		cnt_nox_con_HH:=0;
		No4.ALARM_HH.Data.3 :=No4.ALARM_HH.Bits.Nox_Concentration :=No4.Nox_Concentration.HH:=0;
	END_IF
ELSE
	No4.Nox_Concentration.ENA_HH:=0;
	No4.Nox_Concentration.ENA_HI:=0;
	No4.Nox_Concentration.ENA_LO:=0;
	No4.Nox_Concentration.ENA_LL:=0;
	No4.Nox_Concentration.HH:=0;
	No4.Nox_Concentration.HI:=0;
	No4.Nox_Concentration.LO:=0;
	No4.Nox_Concentration.LL:=0;
	No4.Nox_Concentration.VHH:=0;
	No4.Nox_Concentration.VHI:=0;
	No4.Nox_Concentration.VLO:=0;
	No4.Nox_Concentration.VLL:=0;
	No4.Nox_Concentration.DLY_HH:=0;
	No4.Nox_Concentration.DLY_HI:=0;
	No4.Nox_Concentration.DLY_LO:=0;
	No4.Nox_Concentration.DLY_LL:=0;
END_IF

No4.ALARM_SF.Data.0 := No4.ALARM_SF.Bits.Engine_Load  :=No4.Engine_Load.SF;
No4.ALARM_SF.Data.1 :=No4.ALARM_SF.Bits.Dosing_Urea_Flowmeter :=No4.Dosing_Urea_Flowmeter.SF ;
No4.ALARM_SF.Data.3 :=No4.ALARM_SF.Bits.Nox_Concentration :=No4.Nox_Concentration.SF ;
No4.ALARM_SF.Data.4 :=No4.ALARM_SF.Bits.Dosing_Urea_Inlet_PT :=No4.Dosing_Urea_Inlet_PT.SF ;
No4.ALARM_SF.Data.5 :=No4.ALARM_SF.Bits.Dosing_Urea_Outlet_PT:=No4.Dosing_Urea_Outlet_PT.SF ;
No4.ALARM_SF.Data.6 :=No4.ALARM_SF.Bits.Dosing_Air_Inlet_PT:=No4.Dosing_Air_Inlet_PT.SF ;
No4.ALARM_SF.Data.7 :=No4.ALARM_SF.Bits.Dosing_Air_Outlet_PT:=No4.Dosing_Air_Outlet_PT.SF ;
No4.ALARM_SF.Data.8 :=No4.ALARM_SF.Bits.Chamber_Inlet_Temp:=No4.Chamber_Inlet_Temp.SF ;
No4.ALARM_SF.Data.9 :=No4.ALARM_SF.Bits.Chamber_Outlet_Temp:=No4.Chamber_Outlet_Temp.SF ;
No4.ALARM_SF.Data.10 :=No4.ALARM_SF.Bits.Blower_Air_Inlet_PT :=No4.Blower_Air_Inlet_PT.SF ;
No4.ALARM_SF.Data.11 :=No4.ALARM_SF.Bits.Chamber_PDT :=No4.Chamber_PDT.SF ;
No4.ALARM_SF.Data.12 :=No4.ALARM_SF.Bits.RBV_PDT :=No4.RBV_PDT.SF ;
No4.ALARM_SF.Data.13:=0;
No4.ALARM_SF.Data.14:= 0;
No4.ALARM_SF.Data.15:= 0;

No4.ALARM_LL.Data.0 := No4.ALARM_LL.Bits.Engine_Load  :=No4.Engine_Load.LL;
No4.ALARM_LL.Data.1 :=No4.ALARM_LL.Bits.Dosing_Urea_Flowmeter :=No4.Dosing_Urea_Flowmeter.LL ;

No4.ALARM_LL.Data.4 :=No4.ALARM_LL.Bits.Dosing_Urea_Inlet_PT :=No4.Dosing_Urea_Inlet_PT.LL ;
No4.ALARM_LL.Data.5 :=No4.ALARM_LL.Bits.Dosing_Urea_Outlet_PT:=No4.Dosing_Urea_Outlet_PT.LL ;
No4.ALARM_LL.Data.6 :=No4.ALARM_LL.Bits.Dosing_Air_Inlet_PT:=No4.Dosing_Air_Inlet_PT.LL ;
No4.ALARM_LL.Data.7 :=No4.ALARM_LL.Bits.Dosing_Air_Outlet_PT:=No4.Dosing_Air_Outlet_PT.LL ;
No4.ALARM_LL.Data.8 :=No4.ALARM_LL.Bits.Chamber_Inlet_Temp:=No4.Chamber_Inlet_Temp.LL ;
No4.ALARM_LL.Data.9 :=No4.ALARM_LL.Bits.Chamber_Outlet_Temp:=No4.Chamber_Outlet_Temp.LL ;
No4.ALARM_LL.Data.10 :=No4.ALARM_LL.Bits.Blower_Air_Inlet_PT :=No4.Blower_Air_Inlet_PT.LL ;
No4.ALARM_LL.Data.11 :=No4.ALARM_LL.Bits.Chamber_PDT :=No4.Chamber_PDT.LL ;
No4.ALARM_LL.Data.12 :=No4.ALARM_LL.Bits.RBV_PDT :=No4.RBV_PDT.LL ;

No4.ALARM_LO.Data.0 := No4.ALARM_LO.Bits.Engine_Load  :=No4.Engine_Load.LO;
No4.ALARM_LO.Data.1 :=No4.ALARM_LO.Bits.Dosing_Urea_Flowmeter :=No4.Dosing_Urea_Flowmeter.LO ;

No4.ALARM_LO.Data.4 :=No4.ALARM_LO.Bits.Dosing_Urea_Inlet_PT :=No4.Dosing_Urea_Inlet_PT.LO ;
No4.ALARM_LO.Data.5 :=No4.ALARM_LO.Bits.Dosing_Urea_Outlet_PT:=No4.Dosing_Urea_Outlet_PT.LO ;
No4.ALARM_LO.Data.6 :=No4.ALARM_LO.Bits.Dosing_Air_Inlet_PT:=No4.Dosing_Air_Inlet_PT.LO ;
No4.ALARM_LO.Data.7 :=No4.ALARM_LO.Bits.Dosing_Air_Outlet_PT:=No4.Dosing_Air_Outlet_PT.LO ;
No4.ALARM_LO.Data.8 :=No4.ALARM_LO.Bits.Chamber_Inlet_Temp:=No4.Chamber_Inlet_Temp.LO ;
No4.ALARM_LO.Data.9 :=No4.ALARM_LO.Bits.Chamber_Outlet_Temp:=No4.Chamber_Outlet_Temp.LO ;
No4.ALARM_LO.Data.10 :=No4.ALARM_LO.Bits.Blower_Air_Inlet_PT :=No4.Blower_Air_Inlet_PT.LO ;
No4.ALARM_LO.Data.11 :=No4.ALARM_LO.Bits.Chamber_PDT :=No4.Chamber_PDT.LO ;
No4.ALARM_LO.Data.12 :=No4.ALARM_LO.Bits.RBV_PDT :=No4.RBV_PDT.LO ;

No4.ALARM_HI.Data.0 := No4.ALARM_HI.Bits.Engine_Load  :=No4.Engine_Load.HI;
No4.ALARM_HI.Data.1 :=No4.ALARM_HI.Bits.Dosing_Urea_Flowmeter :=No4.Dosing_Urea_Flowmeter.HI ;

No4.ALARM_HI.Data.4 :=No4.ALARM_HI.Bits.Dosing_Urea_Inlet_PT :=No4.Dosing_Urea_Inlet_PT.HI ;
No4.ALARM_HI.Data.5 :=No4.ALARM_HI.Bits.Dosing_Urea_Outlet_PT:=No4.Dosing_Urea_Outlet_PT.HI ;
No4.ALARM_HI.Data.6 :=No4.ALARM_HI.Bits.Dosing_Air_Inlet_PT:=No4.Dosing_Air_Inlet_PT.HI ;
No4.ALARM_HI.Data.7 :=No4.ALARM_HI.Bits.Dosing_Air_Outlet_PT:=No4.Dosing_Air_Outlet_PT.HI ;
No4.ALARM_HI.Data.8 :=No4.ALARM_HI.Bits.Chamber_Inlet_Temp:=No4.Chamber_Inlet_Temp.HI ;
No4.ALARM_HI.Data.9 :=No4.ALARM_HI.Bits.Chamber_Outlet_Temp:=No4.Chamber_Outlet_Temp.HI ;
No4.ALARM_HI.Data.10 :=No4.ALARM_HI.Bits.Blower_Air_Inlet_PT :=No4.Blower_Air_Inlet_PT.HI ;
No4.ALARM_HI.Data.11 :=No4.ALARM_HI.Bits.Chamber_PDT :=No4.Chamber_PDT.HI ;
No4.ALARM_HI.Data.12 :=No4.ALARM_HI.Bits.RBV_PDT :=No4.RBV_PDT.HI ;

No4.ALARM_HH.Data.0 := No4.ALARM_HH.Bits.Engine_Load  :=No4.Engine_Load.HH;
No4.ALARM_HH.Data.1 :=No4.ALARM_HH.Bits.Dosing_Urea_Flowmeter :=No4.Dosing_Urea_Flowmeter.HH ;

No4.ALARM_HH.Data.4 :=No4.ALARM_HH.Bits.Dosing_Urea_Inlet_PT :=No4.Dosing_Urea_Inlet_PT.HH ;
No4.ALARM_HH.Data.5 :=No4.ALARM_HH.Bits.Dosing_Urea_Outlet_PT:=No4.Dosing_Urea_Outlet_PT.HH ;
No4.ALARM_HH.Data.6 :=No4.ALARM_HH.Bits.Dosing_Air_Inlet_PT:=No4.Dosing_Air_Inlet_PT.HH ;
No4.ALARM_HH.Data.7 :=No4.ALARM_HH.Bits.Dosing_Air_Outlet_PT:=No4.Dosing_Air_Outlet_PT.HH ;
No4.ALARM_HH.Data.8 :=No4.ALARM_HH.Bits.Chamber_Inlet_Temp:=No4.Chamber_Inlet_Temp.HH ;
No4.ALARM_HH.Data.9 :=No4.ALARM_HH.Bits.Chamber_Outlet_Temp:=No4.Chamber_Outlet_Temp.HH ;
No4.ALARM_HH.Data.10 :=No4.ALARM_HH.Bits.Blower_Air_Inlet_PT :=No4.Blower_Air_Inlet_PT.HH ;
No4.ALARM_HH.Data.11 :=No4.ALARM_HH.Bits.Chamber_PDT :=No4.Chamber_PDT.HH ;
No4.ALARM_HH.Data.12 :=No4.ALARM_HH.Bits.RBV_PDT :=No4.RBV_PDT.HH ;

IF(flagInit_FirstTime_GE4=TRUE AND LP_SET.stSystemParam[9].VAL=0) THEN
		No4.Engine_Load.ENA_SF:=0;
		No4.Dosing_Urea_Flowmeter.ENA_SF:=0;
		No4.Nox_Concentration.ENA_SF:=0;
		No4.Dosing_Urea_Inlet_PT.ENA_SF:=0;
		No4.Dosing_Urea_Outlet_PT.ENA_SF:=0;
		No4.Dosing_Air_Inlet_PT.ENA_SF:=0;
		No4.Dosing_Air_Outlet_PT.ENA_SF:=0;
		No4.Chamber_Inlet_Temp.ENA_SF:=0;
		No4.Chamber_Outlet_Temp.ENA_SF:=0;
		No4.Blower_Air_Inlet_PT.ENA_SF:=0;
		No4.Chamber_PDT.ENA_SF:=0;
		No4.Dosing_Urea_Flowmeter.ENA_SP:= 0;
ELSIF(flagInit_FirstTime_GE4=TRUE AND LP_SET.stSystemParam[9].VAL=1) THEN
		IF(uiShipNo=11)THEN
			No4.Engine_Load.ENA_SF:=0;
		ELSE
			No4.Engine_Load.ENA_SF:=1;
		END_IF
		No4.Dosing_Urea_Flowmeter.ENA_SF:=1;
		No4.Nox_Concentration.ENA_SF:=0;    (*  2026.04.03. YB.Kim, modified by Claim, NOx sensor Fail is disabled *)
		No4.Dosing_Urea_Inlet_PT.ENA_SF:=1;
		No4.Dosing_Urea_Outlet_PT.ENA_SF:=1;
		No4.Dosing_Air_Inlet_PT.ENA_SF:=1;
		No4.Dosing_Air_Outlet_PT.ENA_SF:=1;
		No4.Chamber_Inlet_Temp.ENA_SF:=1;
		No4.Chamber_Outlet_Temp.ENA_SF:=1;
		No4.Blower_Air_Inlet_PT.ENA_SF:=1;
		No4.Chamber_PDT.ENA_SF:=1;
		No4.Dosing_Urea_Flowmeter.ENA_SP:= 1;

END_IF

No4.RBV_PDT.ENA_SF:=0;
No4.Dosing_Air_Flowmeter.ENA_SF:=0;


IF( No4.ALARM_HH.Data>0 OR No4.ALARM_HI.Data >0 OR No4.ALARM_LL.Data >0 OR No4.ALARM_LO.Data >0 OR No4.ALARM_SF.Data>0 ) THEN
	No4.Alarm_ON_OFF:=1;
ELSE
	No4.Alarm_ON_OFF:=0;
END_IF
END_PROGRAM