PROGRAM FlushingFB_NO1
VAR
	iLeftTime:INT:=0;
	rFlushingDosingCVV:REAL:=0.0;(*   FDS 32.0 --> modified at 2019.03.13.   --> 10 ->0 20191219 update  *)
	iFlushingCntA:INT:=35;(* 35 *)
	iFlushingCntB:INT:=15; (* 15 *)
	iFlushingCount:INT:=0;

	uiPurgingTime: REAL;
	uiAirTime: REAL;
	now_time: UDINT;
END_VAR

No1.iFlushingCnt:= No1.iFlushingCnt+1;

IF (No1.CoolingActive) THEN
	No1.CoolingActive:=0;
END_IF;

CASE  No1.iFlushingState OF
	0:
	 No1.iFlushingState := No1.iFlushingState+1;
	No1.iFlushingCnt:=0;
	1:
		No1.PROCESS_SCR.bFlushingRun:=1;
	    No1.sdtRemainTime:=CNT_TO_SDT(0);

		 No1.Dosing_Urea_Sol_VV.AV :=0;
		 No1.Dosing_Air_Sol_VV.AV :=0;
	 	 No1.Dosing_Purging_Sol_VV.AV :=0;
	 	 No1.PROCESS_SCR.bCooling :=0;

		 No1.FlushingActive :=1;
		 No1.Dosing_Control_VV.AV:=rFlushingDosingCVV;  (* Urea Control VV 10%  *)
		 No1.fPIDEnable:=0; (*  // pid control disable  *)



		IF ( No1.iFlushingCnt>  1* uliTick100ms) THEN
			 No1.iFlushingState := No1.iFlushingState+1;
			 No1.iFlushingCnt:=0;
			No1.PROCESS_SCR.UreaConsumptionTotal:=  No1.PROCESS_SCR.UreaConsumptionTotal+  No1.PROCESS_SCR.UreaConsumptionNow;

		END_IF
	2:

(*		iLeftTime:= uiCoolingLeftTime :=(( stDosingParam.FlushingTimeDelay1+ stDosingParam.FlushingTimeDelay2+14)* uliTick100ms);	 *)
		IF ( No1.iFlushingCnt>  1*uliTick100ms) THEN
			 No1.iFlushingState := No1.iFlushingState+1;
			 No1.iFlushingCnt:=0;
			iFlushingCount:=0;
		END_IF
		iFlushingCntA :=REAL_TO_INT(No1.GE_SET.stDosingReadyParamArr[8].VAL*uliTick100ms) ;
		iFlushingCntB :=REAL_TO_INT(No1.GE_SET.stDosingReadyParamArr[9].VAL*uliTick100ms) ;

		No1.uiAirTime:= No1.GE_SET.stDosingReadyParamArr[8].VAL;
		No1.uiPurgingTime:= No1.GE_SET.stDosingReadyParamArr[9].VAL;
		now_time:= seccountup;

	3:	(* // Dosing air inlet PT check   *)
		No1.iFlushingState := No1.iFlushingState+1;
		No1.iFlushingCnt:=0;
		iFlushingCount :=iFlushingCount+1;

	4: (* // Flushing Step A process   *)
		 No1.Dosing_Air_Sol_VV.AV :=1;
		 No1.PROCESS_SCR.bFlushingTimeEnable :=1;
	 	 No1.Dosing_Purging_Sol_VV.AV :=1;  (* Dosing purging Sol. V/V Activated (1=Activated) *)
		(*iLeftTime:= REAL_TO_INT((10* uliTick100ms- No1.iFlushingCnt)+(No1.uiAirTime/12- iFlushingCount + No1.uiPurgingTime/12)*12* uliTick100ms);*)
		iLeftTime:= REAL_TO_UINT((No1.uiAirTime+ No1.uiPurgingTime)*uliTick100ms + (now_time-seccountup)*uliTick100ms);
		iFlushingCount :=iFlushingCount+1;
		IF ( No1.iFlushingCnt>  10* uliTick100ms OR iFlushingCount>=   iFlushingCntA) THEN
			 No1.iFlushingState := No1.iFlushingState+1;
			 No1.iFlushingCnt:=0;
		END_IF

	5: (* // dosing purging sol. v/v open  *)
	(*	 No1.Dosing_Air_Sol_VV.AV :=1;  *)
		 No1.Dosing_Purging_Sol_VV.AV :=0;
 		(*iLeftTime:= REAL_TO_INT((2* uliTick100ms- No1.iFlushingCnt)+(No1.uiAirTime/12- iFlushingCount + No1.uiPurgingTime/12)*12* uliTick100ms);*)
		iLeftTime:= REAL_TO_UINT((No1.uiAirTime+ No1.uiPurgingTime)*uliTick100ms + (now_time-seccountup)*uliTick100ms);
		iFlushingCount :=iFlushingCount+1;
		(* // time delay 240 sec  *)
		IF ( No1.iFlushingCnt>   2* uliTick100ms OR iFlushingCount>=   iFlushingCntA) THEN
			 No1.iFlushingState := No1.iFlushingState+1;
			 No1.iFlushingCnt:=0;
		END_IF

	6: (* Check Flushing step A   *)
		IF ( iFlushingCount>=   iFlushingCntA) THEN (*next step iFlushingCntA :=REAL_TO_INT(No1.GE_SET.stDosingReadyParamArr[8].VAL/12) ;*)
			 No1.iFlushingState := No1.iFlushingState+1;
			 No1.iFlushingCnt:=0;
			iFlushingCount :=0;
		ELSE
			 No1.iFlushingState := 3; (*  go back Step A *)
			 No1.iFlushingCnt:=0;
		END_IF


	7: (*  dosing air inlet sol. v/v close  *)
		No1.Dosing_Air_Sol_VV.AV :=0;
		IF ( No1.iFlushingCnt>    uliTick100ms) THEN
			 No1.iFlushingState := No1.iFlushingState+1;
			 No1.iFlushingCnt:=0;
		END_IF

	8:  (* // Flushing Step B process   *)
		(* Dosing purging Sol. V/V Activated (1=Activated) [ZV#03?01] *)
		No1.Dosing_Air_Sol_VV.AV :=0;
		 No1.Dosing_Purging_Sol_VV.AV :=1;
(*		iLeftTime:= REAL_TO_INT((10* uliTick100ms- No1.iFlushingCnt)+( No1.uiPurgingTime/12- iFlushingCount)*12* uliTick100ms);*)
		iLeftTime:= REAL_TO_UINT((No1.uiAirTime+ No1.uiPurgingTime)*uliTick100ms + (now_time-seccountup)*uliTick100ms);
		No1.PROCESS_SCR.iFlushingTime :=UDINT_TO_UINT(iLeftTime/10);
		IF ( No1.iFlushingCnt> 10* uliTick100ms) THEN
			 No1.iFlushingState := No1.iFlushingState+1;
			 No1.iFlushingCnt:=0;
		END_IF
		iFlushingCount :=iFlushingCount+1;

	9: (*  // Dosing purging Sol. V/V Close  *)
(*		Dosing purging Sol. V/V Deactivated (0=Deactivated)  *)
		No1.Dosing_Air_Sol_VV.AV :=0;
		 No1.Dosing_Purging_Sol_VV.AV :=0;
	(*	iLeftTime:= REAL_TO_UDINT((2* uliTick100ms- No1.iFlushingCnt)+( No1.GE_SET.stSettingParamArr[9].VAL/12- iFlushingCount-1)*12* uliTick100ms);
		No1.PROCESS_SCR.iFlushingTime :=UDINT_TO_UINT(iLeftTime/10);  *)

		iLeftTime:= REAL_TO_UINT((No1.uiAirTime+ No1.uiPurgingTime)*uliTick100ms + (now_time-seccountup)*uliTick100ms);
		IF ( No1.iFlushingCnt> 2* uliTick100ms) THEN
			 No1.iFlushingState := No1.iFlushingState+1;
			 No1.iFlushingCnt:=0;
		END_IF
		iFlushingCount :=iFlushingCount+1;

	10: (* Check Flushing step B   *)
		IF ( iFlushingCount>=   iFlushingCntB) THEN
			 No1.iFlushingState := No1.iFlushingState+1;
			 No1.iFlushingCnt:=0;
			iFlushingCount :=1;
			No1.PROCESS_SCR.bFlushingTimeEnable :=0;
		ELSE
			 No1.iFlushingState := 8; (*  Step B *)
			 No1.iFlushingCnt:=0;
		END_IF

	11: (*  // flushing stop  *)
		No1.SCR_Allowed_Stop_Temp:=0;
		No1.Engage_SCR_Temp:=0;
		No1.SCR_Allowed_Start_Temp:=0;
		CMN.Supply_Urea_Outlet_PT.ENA_SP:= 1;
(*		aiSupplyUreaOutletPT.flag.Bits.fSuppress:=1; *)
(*		 No1.Dosing_Sys_Flush_Seq_Running.AV :=0; *)
		(* // state transition to the dosingReady stop*)
		No1.PROCESS_SCR.bFlushingTimeEnable :=0;
		No1.Dosing_Control_VV.AV:=0;  (* Urea Control VV 10%-> 0% 20191218  *)
		IF (No1.bDosingUnitStop) OR (No1.bSootBlowingStop) THEN
			No1.bBypassStop :=1;
		END_IF;

		IF ( No1.iFlushingCnt> 2* uliTick100ms) THEN
			 No1.iFlushingState :=0;
			 No1.iFlushingCnt :=0;
			 No1.iFlushingEnable:=0;
			 bFlushingRequested :=0;
			No1.PROCESS_SCR.bFlushingRun :=0;
			No1.bDosingUnitStop:=0;
			No1.bSootBlowingStop :=0;
		END_IF

END_CASE

IF (iLeftTime <= 0) THEN
	iLeftTime:=0;
END_IF

	 No1.sdtRemainTime:=CNT_TO_SDT(iLeftTime);
	No1.PROCESS_SCR.iFlushingTime :=UDINT_TO_UINT(iLeftTime/10);
END_PROGRAM