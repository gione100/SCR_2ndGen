FUNCTION_BLOCK old_InterfaceCheckOkayFB
(*GE SCR interface check*)
VAR_IN_OUT
	IN:GE_Typ;
END_VAR
VAR
	iCnt:UINT:=0;
	DosingFM_TOF: TON;
	DosingSetPoint: BOOL;

END_VAR
iCnt:=iCnt+1;

IF (LP_SET.stSystemParam[14].VAL=1) THEN  (*  GE SCR with Bypass VV*)
	(* --------------------------------------------  *)
	(* if Bypass is applied *)
	(* --------------------------------------------  *)
	IF (IN.Bypass_Remote_Mode.PV=1 AND
	   (IN.RSV_OPEN.PV=1 OR IN.RSV_CLOSE.PV=1)AND
	   (IN.RBV_OPEN.PV=1 OR IN.RBV_CLOSE.PV=1)) THEN
		IN.Bypass_Sys_Ready.AV :=1;
	ELSE
		IN.Bypass_Sys_Ready.AV :=0;
	END_IF;

	IF((IN.RSV_Open.PV=1) AND(IN.RSV_Close.PV=0) AND
		(IN.RBV_Open.PV=0)AND (IN.RBV_Close.PV=1))THEN
		IN.Bypass_Sys_Active.AV :=1;
	ELSIF((IN.RSV_Open.PV=0) AND(IN.RSV_Close.PV=1) AND
		(IN.RBV_Open.PV=1)AND (IN.RBV_Close.PV=0))THEN
		IN.Bypass_Sys_Active.AV :=0;
	END_IF;

	IF (IN.RBV_PDT.SF =0) THEN
		IF ((IN.RSV_Close.PV XOR IN.RSV_Open.PV) AND (IN.RBV_Close.PV XOR IN.RBV_Open.PV)) THEN
			IN.BypassSysInterceOK:=1;
		ELSE
			IN.BypassSysInterceOK:=0;
		END_IF;
	ELSE
		IN.BypassSysInterceOK:=0;
	END_IF;
ELSE (*without bypass VV*)
	IN.Bypass_Sys_Ready.AV :=1;
	IN.BypassSysInterceOK:=1;
END_IF;



(* Internal status check *)
(* Dosing unit interface is OK *)
IF (IN.Dosing_Urea_Flowmeter.SF) OR (IN.Dosing_Urea_Inlet_PT.SF) OR (IN.Dosing_Urea_Outlet_PT.SF) OR (IN.Dosing_Air_Inlet_PT.SF) OR (IN.Dosing_Air_Outlet_PT.SF) OR (IN.Chamber_Inlet_Temp.SF) OR (IN.Chamber_Outlet_Temp.SF) OR (IN.Chamber_PDT.SF) OR (IN.Blower_Air_Inlet_PT.SF) THEN
	IN.DosingUnitInterfaceOK :=0;
ELSE
	IN.DosingUnitInterfaceOK :=1;
END_IF;


(*    Bypass Sys Ready Check  *)
IF (( stInterface.Bits.UreaTankInterlockOkay=1) AND ( IN.SCR_Remote_Mode.PV =1)
	AND NOT( al_GE_SystemAlarm.Bits.Emergency_Stop) )THEN
	IF ( manMode1.Bits.Suppply_Automode) THEN
		IF ((( SupplyStarter.iNo1SupplyPumpAbnormal=0) AND ( SupplyStarter.iNo1SupplyPumpRemote=1))
		 OR (( SupplyStarter.iNo2SupplyPumpAbnormal=0) AND ( SupplyStarter.iNo2SupplyPumpRemote=1))) THEN
			IF ( al_LP_SystemAlarm.Bits.POWER_Fail=0) AND ( al_GE_SystemAlarm.Bits.Emergency_Stop =0) THEN
				IN.SCR_Ready.AV :=1;
			ELSE
				IN.SCR_Ready.AV :=0;
			END_IF;
		ELSE
				IN.SCR_Ready.AV :=0;
		END_IF;
	ELSE
				IN.SCR_Ready.AV :=0;
	END_IF;
ELSE
				IN.SCR_Ready.AV :=0;
END_IF;

(*	//////////////////////////////////////////////////////////////////////////////////////// *)
(*	//  Interface okay check routine *)
(*	//  Bypass Interface Okay *)
   IN.SCR_Active.AV := IN.Dosing_Urea_Sol_VV.PV AND SupplyUnitRunning ;

	IN.PROCESS_SCR.bDosingSystemReady := IN.SCR_Ready.VAL ;
	IN.PROCESS_SCR.bDosingRun :=    IN.SCR_Active.PV;

(* IN.Dosing_Urea_Flowmeter.ENA_SP:= 0;	 *)
(*DosingFM_TOF(IN:= IN.Dosing_Urea_Sol_VV.PV  ,PT:=T#60S);
IN.Dosing_Urea_Flowmeter.ENA_SP:= NOT(DosingFM_TOF.Q);*)

(* Soot Blower Operation status display*)
	IF ( IN.bSootBlowing) THEN
		 IN.SootBlowerOpStatus :=2;
	ELSE
		 IN.SootBlowerOpStatus :=0;
	END_IF

END_FUNCTION_BLOCK