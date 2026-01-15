FUNCTION_BLOCK DosingUnitRunningFB
VAR_IN_OUT
	IN:GE_Typ;
END_VAR
VAR
	cntDosingUreaInletPt:UINT:=0;
	cntDosingAirInletPt:UINT:=0;
	cntDosingAirOutletPt:UINT:=0;
	cntChamberinletTempLL:UINT:=0;
(*	cntChamberinletTempLow:UINT:=0;  *)
(*	cntChamberinletTempHigh:UINT:=0;  *)
	cntChamberinletTempHH:UINT:=0;
	cntChamberOutletTempLL:UINT:=0;
	cntChamberOutletTempHH:UINT:=0;
	cntChamberPDT:UINT:=0;
	cntAmmoniaSlip:UINT:=0;
	cntDosingFMError:UINT:=0;
	cntRBVPDT:UINT:=0;
(*	cntDosingUreaFmHH :UINT:=0;
	cntDosingUreaFmLL :UINT:=0;  *)
END_VAR

	(*  //  Dosing unit stop process enable condition  *)
	IF (IN.GE_SET.stControlParam[2].VAL=1) THEN  (* with Bypass system  *)
		IF (IN.RBV_PDT.HH) THEN
			cntRBVPDT :=cntRBVPDT+1;
			IF (cntRBVPDT> 60* uliTick100ms) THEN
			(*  // alarm code generation , chamber outlet temp hh --> soot fire  *)
			 IN.bDosingUnitStop :=1;
			 IN.stDosingStopCond.Bits.RBV_PDTFail :=1;
			END_IF
		ELSE
			IN.stDosingStopCond.Bits.RBV_PDTFail :=0;
			cntRBVPDT:=0;
		END_IF;
	END_IF;

	IF ( IN.Dosing_Urea_Flowmeter.PV > 1.3* IN.Dosing_Urea_Flowmeter.HV) THEN
		cntAmmoniaSlip:=cntAmmoniaSlip+1;
		IF (cntAmmoniaSlip > 300* uliTick100ms) THEN
			(*  // ammonia slip warning !!!   *)
(*			 uiPopupWarningCode:=3;*0*);
		END_IF
	ELSE
		cntAmmoniaSlip:=0;
	END_IF

(*	IF ( aiDosingFlowMeter.flag.Bits.oSF) THEN *)
	IF ( IN.Dosing_Urea_Flowmeter.SF) THEN
		cntDosingFMError:=cntDosingFMError+1;
		IF (cntDosingFMError > 10* uliTick100ms) THEN
			(*  // Dosing Flow meter no reply pop up warning !!!  *)
			 uiPopupWarningCode:=1;
			 IN.bDosingUnitStop :=1;
		END_IF
	ELSE
		cntDosingFMError:=0;
	END_IF
END_FUNCTION_BLOCK