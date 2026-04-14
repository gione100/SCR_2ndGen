PROGRAM CoolingProcess
VAR
	iLeftTime :UDINT:= 0;
	now_time: UDINT;
END_VAR
 iCoolingCnt:= iCoolingCnt+1;
(* // 100msec  *)



CASE  iCoolingState OF
	0:  iStatus.Data:= stCooling;
		iFlushingState:=0;
		iFlushingCnt:=0;
		CoolingActive:=0;
		bCoolingEnabled:=1;
		iStatusActive.Bits.CoolingActive:=0;
		 LP.PROCESS_SCR.bCooling :=0; (*20190426 mjkim cooling led off*)
		IF ( iCoolingCnt>  uliTick100ms) THEN
			 iCoolingState := iCoolingState+1;
			 iCoolingCnt:=0;
		END_IF
	1:	iStatus.Data:= stCooling;
(*	//Dosing air inlet Sol. V/V Open *)

		LP.Dosing_Air_Inlet_Sol_VV.AV :=1;
		IF ( iCoolingCnt>  uliTick100ms) THEN
			 iCoolingState := iCoolingState+1;
			 iCoolingCnt:=0;
		END_IF
	2:	 (*	 // Dosing Purging Sol. V/V open 		 *)
iStatus.Data:= stCooling;
	 	LP.Dosing_Purging_Sol_VV.AV :=1;

		IF ( iCoolingCnt>  uliTick100ms) THEN
			 iCoolingState := iCoolingState+1;
			 iCoolingCnt:=0;
			now_time:=seccountup;
		END_IF

	3:(*	// wait 360 after dosing cooling activated air line and urea line*)
iStatus.Data:= stCooling;

		iLeftTime:= uiCoolingLeftTime :=(stDosingReadyParam.NozzleCoolingTime* uliTick100ms) + (now_time-seccountup)*uliTick100ms;(*+1 *)
	 	IF ( iLeftTime=0) THEN
 			iCoolingCnt:=0;
		 	 LP.Dosing_Purging_Sol_VV.AV :=0;
 		 	 iCoolingState := iCoolingState+1;
	 	END_IF
	4:(*	// wait 240 after dosing purging sol vv deactivated air line only  *)
iStatus.Data:= stCooling;
	 	IF ( iCoolingCnt>  3) THEN
			 CoolingActive:=1;
iStatusActive.Bits.CoolingActive:=1;
			 LP.PROCESS_SCR.bCooling :=1; (*20190426 mjkim cooling led off*)
			 iCoolingState := 30;
			 iCoolingCnt:=0;
		END_IF
	(*	IF (LP.Dosing_Air_Inlet_PT.VAL<5)THEN
			LP.Dosing_Air_Inlet_PT.DLY_LO;
		END_IF
*)
	30:iStatus.Data:= stCooling;
(*	//  Cooling stop  *)
	 		 iCoolingState := iCoolingState+1;
			 iCoolingCnt:=0;

	31:(*	//  Cooling stop  *)(*	 	//Dosing air inlet Sol. V/V Close  and dosing purging sol. v/v close*)
		iStatus.Data:= stCooling;
		iLeftTime:=0;
	 	LP.Dosing_Air_Inlet_Sol_VV.AV :=0;
		LP.Dosing_Purging_Sol_VV.AV :=0;
		 iCoolingState :=0;
		 iCoolingCnt :=0;
		 bCoolingEnabled:=0;

END_CASE

	IF (iLeftTime <= 0) THEN
		iLeftTime:=0;
	END_IF

 	sdtRemainTime:=CNT_TO_SDT(iLeftTime);

END_PROGRAM