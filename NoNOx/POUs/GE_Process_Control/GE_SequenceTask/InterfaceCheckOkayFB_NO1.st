PROGRAM InterfaceCheckOkayFB_NO1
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
	IF (No1.Bypass_Remote_Mode.PV=1 AND
	   (No1.RSV_OPEN.PV=1 OR No1.RSV_CLOSE.PV=1)AND
	   (No1.RBV_OPEN.PV=1 OR No1.RBV_CLOSE.PV=1)) THEN
		No1.Bypass_Sys_Ready.AV :=1;
	ELSE
		No1.Bypass_Sys_Ready.AV :=0;
	END_IF;

	IF((No1.RSV_Open.PV=1) AND(No1.RSV_Close.PV=0) AND
		(No1.RBV_Open.PV=0)AND (No1.RBV_Close.PV=1))THEN
		No1.Bypass_Sys_Active.AV :=1;
	ELSIF((No1.RSV_Open.PV=0) AND(No1.RSV_Close.PV=1) AND
		(No1.RBV_Open.PV=1)AND (No1.RBV_Close.PV=0))THEN
		No1.Bypass_Sys_Active.AV :=0;
	END_IF;

	IF (No1.RBV_PDT.SF =0) THEN
		IF ((No1.RSV_Close.PV XOR No1.RSV_Open.PV) AND (No1.RBV_Close.PV XOR No1.RBV_Open.PV)) THEN
			No1.BypassSysInterceOK:=1;
		ELSE
			No1.BypassSysInterceOK:=0;
		END_IF;
	ELSE
		No1.BypassSysInterceOK:=0;
	END_IF;
ELSE (*without bypass VV*)
	No1.Bypass_Sys_Ready.AV :=1;
	No1.BypassSysInterceOK:=1;
END_IF;



(* Internal status check *)
(* Dosing unit interface is OK *)
IF (No1.Dosing_Urea_Flowmeter.SF) OR (No1.Dosing_Urea_Inlet_PT.SF) OR (No1.Dosing_Urea_Outlet_PT.SF) OR (No1.Dosing_Air_Inlet_PT.SF) OR (No1.Dosing_Air_Outlet_PT.SF) OR (No1.Chamber_Inlet_Temp.SF) OR (No1.Chamber_Outlet_Temp.SF) OR (No1.Chamber_PDT.SF) OR (No1.Blower_Air_Inlet_PT.SF) THEN
	No1.DosingUnitInterfaceOK :=0;
ELSE
	No1.DosingUnitInterfaceOK :=1;
END_IF;


(*   set scr ready  *)
IF (( stInterface.Bits.UreaTankInterlockOkay=1) AND ( No1.SCR_Remote_Mode.PV =1)
	AND NOT( al_GE_SystemAlarm.Bits.Emergency_Stop) )THEN
	IF ( manMode1.Bits.Suppply_Automode) THEN
		IF ((( SupplyStarter.iNo1SupplyPumpAbnormal=0) AND ( SupplyStarter.iNo1SupplyPumpRemote=1))
		 OR (( SupplyStarter.iNo2SupplyPumpAbnormal=0) AND ( SupplyStarter.iNo2SupplyPumpRemote=1))) THEN
			IF ( al_LP_SystemAlarm.Bits.POWER_Fail=0) AND ( No1.bDosingUnitStop =0) THEN
				No1.SCR_Ready.AV :=1;
			ELSE
				No1.SCR_Ready.AV :=0;
			END_IF;
		ELSE
				No1.SCR_Ready.AV :=0;
		END_IF;
	ELSE
				No1.SCR_Ready.AV :=0;
	END_IF;
ELSE
				No1.SCR_Ready.AV :=0;
END_IF;

(*	//////////////////////////////////////////////////////////////////////////////////////// *)
(*	//  Interface okay check routine *)
(*	//  Bypass Interface Okay *)
   No1.SCR_Active.AV := No1.Dosing_Urea_Sol_VV.PV AND SupplyUnitRunning ;
	No1.PROCESS_SCR.bDosingRun :=    No1.SCR_Active.PV;

	No1.PROCESS_SCR.bDosingSystemReady := No1.SCR_Ready.VAL ;


(* Soot Blower Operation status display*)
	IF ( No1.bSootBlowing) THEN
		 No1.SootBlowerOpStatus :=2;
	ELSE
		 No1.SootBlowerOpStatus :=0;
	END_IF

END_PROGRAM