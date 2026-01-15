PROGRAM InterfaceCheckOkayFB_NO4
(*GE SCR interface check*)
VAR
	iCnt:UINT:=0;
	DosingSetPoint: BOOL;
END_VAR
iCnt:=iCnt+1;

IF (LP_SET.stSystemParam[14].VAL=1) THEN  (*  GE SCR with Bypass VV*)
	(* --------------------------------------------  *)
	(* if Bypass is applied *)
	(* --------------------------------------------  *)
	IF (No4.Bypass_Remote_Mode.PV=1 AND
	   (No4.RSV_OPEN.PV=1 OR No4.RSV_CLOSE.PV=1)AND
	   (No4.RBV_OPEN.PV=1 OR No4.RBV_CLOSE.PV=1)) THEN
		No4.Bypass_Sys_Ready.AV :=1;
	ELSE
		No4.Bypass_Sys_Ready.AV :=0;
	END_IF;

	IF((No4.RSV_Open.PV=1) AND(No4.RSV_Close.PV=0) AND
		(No4.RBV_Open.PV=0)AND (No4.RBV_Close.PV=1))THEN
		No4.Bypass_Sys_Active.AV :=1;
	ELSIF((No4.RSV_Open.PV=0) AND(No4.RSV_Close.PV=1) AND
		(No4.RBV_Open.PV=1)AND (No4.RBV_Close.PV=0))THEN
		No4.Bypass_Sys_Active.AV :=0;
	END_IF;

	IF (No4.RBV_PDT.SF =0) THEN
		IF ((No4.RSV_Close.PV XOR No4.RSV_Open.PV) AND (No4.RBV_Close.PV XOR No4.RBV_Open.PV)) THEN
			No4.BypassSysInterceOK:=1;
		ELSE
			No4.BypassSysInterceOK:=0;
		END_IF;
	ELSE
		No4.BypassSysInterceOK:=0;
	END_IF;
ELSE (*without bypass VV*)
	No4.Bypass_Sys_Ready.AV :=1;
	No4.BypassSysInterceOK:=1;
END_IF;



(* Internal status check *)
(* Dosing unit interface is OK *)
IF (No4.Dosing_Urea_Flowmeter.SF) OR (No4.Dosing_Urea_Inlet_PT.SF) OR (No4.Dosing_Urea_Outlet_PT.SF) OR (No4.Dosing_Air_Inlet_PT.SF) OR (No4.Dosing_Air_Outlet_PT.SF) OR (No4.Chamber_Inlet_Temp.SF) OR (No4.Chamber_Outlet_Temp.SF) OR (No4.Chamber_PDT.SF) OR (No4.Blower_Air_Inlet_PT.SF) THEN
	No4.DosingUnitInterfaceOK :=0;
ELSE
	No4.DosingUnitInterfaceOK :=1;
END_IF;


(*   set scr ready  *)
IF (( stInterface.Bits.UreaTankInterlockOkay=1) AND ( No4.SCR_Remote_Mode.PV =1)
	AND NOT( al_GE_SystemAlarm.Bits.Emergency_Stop) )THEN
	IF ( manMode1.Bits.Suppply_Automode) THEN
		IF ((( SupplyStarter.iNo1SupplyPumpAbnormal=0) AND ( SupplyStarter.iNo1SupplyPumpRemote=1))
		 OR (( SupplyStarter.iNo2SupplyPumpAbnormal=0) AND ( SupplyStarter.iNo2SupplyPumpRemote=1))) THEN
			IF ( al_LP_SystemAlarm.Bits.POWER_Fail=0) AND ( No4.bDosingUnitStop =0) THEN
				No4.SCR_Ready.AV :=1;
			ELSE
				No4.SCR_Ready.AV :=0;
			END_IF;
		ELSE
				No4.SCR_Ready.AV :=0;
		END_IF;
	ELSE
				No4.SCR_Ready.AV :=0;
	END_IF;
ELSE
				No4.SCR_Ready.AV :=0;
END_IF;

(*	//////////////////////////////////////////////////////////////////////////////////////// *)
(*	//  Interface okay check routine *)
(*	//  Bypass Interface Okay *)
   No4.SCR_Active.AV := No4.Dosing_Urea_Sol_VV.PV AND SupplyUnitRunning ;

	No4.PROCESS_SCR.bDosingSystemReady := No4.SCR_Ready.VAL ;
	No4.PROCESS_SCR.bDosingRun :=    No4.SCR_Active.PV;

(* Soot Blower Operation status display*)
	IF ( No4.bSootBlowing) THEN
		 No4.SootBlowerOpStatus :=2;
	ELSE
		 No4.SootBlowerOpStatus :=0;
	END_IF

END_PROGRAM