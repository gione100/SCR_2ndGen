PROGRAM FlushingFB_NO3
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

No3.iFlushingCnt:= No3.iFlushingCnt+1;

IF (No3.CoolingActive) THEN
	No3.CoolingActive:=0;
END_IF;

CASE  No3.iFlushingState OF
	0:
	 No3.iFlushingState := No3.iFlushingState+1;
	No3.iFlushingCnt:=0;
	1:
		No3.PROCESS_SCR.bFlushingRun:=1;
	    No3.sdtRemainTime:=CNT_TO_SDT(0);

		 No3.Dosing_Urea_Sol_VV.AV :=0;
		 No3.Dosing_Air_Sol_VV.AV :=0;
	 	 No3.Dosing_Purging_Sol_VV.AV :=0;
	 	 No3.PROCESS_SCR.bCooling :=0;

		 No3.FlushingActive :=1;
		 No3.Dosing_Control_VV.AV:=rFlushingDosingCVV;  (* Urea Control VV 10%  *)
		 No3.fPIDEnable:=0; (*  // pid control disable  *)



		IF ( No3.iFlushingCnt>  1* uliTick100ms) THEN
			 No3.iFlushingState := No3.iFlushingState+1;
			 No3.iFlushingCnt:=0;
			No3.PROCESS_SCR.UreaConsumptionTotal:=  No3.PROCESS_SCR.UreaConsumptionTotal+  No3.PROCESS_SCR.UreaConsumptionNow;

		END_IF
	2:

(*		iLeftTime:= uiCoolingLeftTime :=(( stDosingParam.FlushingTimeDelay1+ stDosingParam.FlushingTimeDelay2+14)* uliTick100ms);	 *)
		IF ( No3.iFlushingCnt>  1*uliTick100ms) THEN
			 No3.iFlushingState := No3.iFlushingState+1;
			 No3.iFlushingCnt:=0;
			iFlushingCount:=0;
		END_IF
		iFlushingCntA :=REAL_TO_INT(No3.GE_SET.stDosingReadyParamArr[8].VAL*uliTick100ms) ;
		iFlushingCntB :=REAL_TO_INT(No3.GE_SET.stDosingReadyParamArr[9].VAL*uliTick100ms) ;

		No3.uiAirTime:= No3.GE_SET.stDosingReadyParamArr[8].VAL;
		No3.uiPurgingTime:= No3.GE_SET.stDosingReadyParamArr[9].VAL;
		now_time:= seccountup;

	3:	(* // Dosing air inlet PT check   *)
		No3.iFlushingState := No3.iFlushingState+1;
		No3.iFlushingCnt:=0;
		iFlushingCount :=iFlushingCount+1;

	4: (* // Flushing Step A process   *)
		 No3.Dosing_Air_Sol_VV.AV :=1;
		 No3.PROCESS_SCR.bFlushingTimeEnable :=1;
	 	 No3.Dosing_Purging_Sol_VV.AV :=1;  (* Dosing purging Sol. V/V Activated (1=Activated) *)
		(*iLeftTime:= REAL_TO_INT((10* uliTick100ms- No3.iFlushingCnt)+(No3.uiAirTime/12- iFlushingCount + No3.uiPurgingTime/12)*12* uliTick100ms);*)
		iLeftTime:= REAL_TO_UINT((No3.uiAirTime+ No3.uiPurgingTime)*uliTick100ms + (now_time-seccountup)*uliTick100ms);
		iFlushingCount :=iFlushingCount+1;
		IF ( No3.iFlushingCnt>  10* uliTick100ms OR iFlushingCount>=   iFlushingCntA) THEN
			 No3.iFlushingState := No3.iFlushingState+1;
			 No3.iFlushingCnt:=0;
		END_IF

	5: (* // dosing purging sol. v/v open  *)
	(*	 No3.Dosing_Air_Sol_VV.AV :=1;  *)
		 No3.Dosing_Purging_Sol_VV.AV :=0;
 		(*iLeftTime:= REAL_TO_INT((2* uliTick100ms- No3.iFlushingCnt)+(No3.uiAirTime/12- iFlushingCount + No3.uiPurgingTime/12)*12* uliTick100ms);*)
		iLeftTime:= REAL_TO_UINT((No3.uiAirTime+ No3.uiPurgingTime)*uliTick100ms + (now_time-seccountup)*uliTick100ms);
		iFlushingCount :=iFlushingCount+1;
		(* // time delay 240 sec  *)
		IF ( No3.iFlushingCnt>   2* uliTick100ms OR iFlushingCount>=   iFlushingCntA) THEN
			 No3.iFlushingState := No3.iFlushingState+1;
			 No3.iFlushingCnt:=0;
		END_IF

	6: (* Check Flushing step A   *)
		IF ( iFlushingCount>=   iFlushingCntA) THEN (*next step iFlushingCntA :=REAL_TO_INT(No3.GE_SET.stDosingReadyParamArr[8].VAL/12) ;*)
			 No3.iFlushingState := No3.iFlushingState+1;
			 No3.iFlushingCnt:=0;
			iFlushingCount :=0;
		ELSE
			 No3.iFlushingState := 3; (*  go back Step A *)
			 No3.iFlushingCnt:=0;
		END_IF


	7: (*  dosing air inlet sol. v/v close  *)
		No3.Dosing_Air_Sol_VV.AV :=0;
		IF ( No3.iFlushingCnt>    uliTick100ms) THEN
			 No3.iFlushingState := No3.iFlushingState+1;
			 No3.iFlushingCnt:=0;
		END_IF

	8:  (* // Flushing Step B process   *)
		(* Dosing purging Sol. V/V Activated (1=Activated) [ZV#03?01] *)
		No3.Dosing_Air_Sol_VV.AV :=0;
		 No3.Dosing_Purging_Sol_VV.AV :=1;
(*		iLeftTime:= REAL_TO_INT((10* uliTick100ms- No3.iFlushingCnt)+( No3.uiPurgingTime/12- iFlushingCount)*12* uliTick100ms);*)
		iLeftTime:= REAL_TO_UINT((No3.uiAirTime+ No3.uiPurgingTime)*uliTick100ms + (now_time-seccountup)*uliTick100ms);
		No3.PROCESS_SCR.iFlushingTime :=UDINT_TO_UINT(iLeftTime/10);
		IF ( No3.iFlushingCnt> 10* uliTick100ms) THEN
			 No3.iFlushingState := No3.iFlushingState+1;
			 No3.iFlushingCnt:=0;
		END_IF
		iFlushingCount :=iFlushingCount+1;

	9: (*  // Dosing purging Sol. V/V Close  *)
(*		Dosing purging Sol. V/V Deactivated (0=Deactivated)  *)
		No3.Dosing_Air_Sol_VV.AV :=0;
		 No3.Dosing_Purging_Sol_VV.AV :=0;
	(*	iLeftTime:= REAL_TO_UDINT((2* uliTick100ms- No3.iFlushingCnt)+( No3.GE_SET.stSettingParamArr[9].VAL/12- iFlushingCount-1)*12* uliTick100ms);
		No3.PROCESS_SCR.iFlushingTime :=UDINT_TO_UINT(iLeftTime/10);  *)

		iLeftTime:= REAL_TO_UINT((No3.uiAirTime+ No3.uiPurgingTime)*uliTick100ms + (now_time-seccountup)*uliTick100ms);
		IF ( No3.iFlushingCnt> 2* uliTick100ms) THEN
			 No3.iFlushingState := No3.iFlushingState+1;
			 No3.iFlushingCnt:=0;
		END_IF
		iFlushingCount :=iFlushingCount+1;

	10: (* Check Flushing step B   *)
		IF ( iFlushingCount>=   iFlushingCntB) THEN
			 No3.iFlushingState := No3.iFlushingState+1;
			 No3.iFlushingCnt:=0;
			iFlushingCount :=1;
			No3.PROCESS_SCR.bFlushingTimeEnable :=0;
		ELSE
			 No3.iFlushingState := 8; (*  Step B *)
			 No3.iFlushingCnt:=0;
		END_IF

	11: (*  // flushing stop  *)
		No3.SCR_Allowed_Stop_Temp:=0;
		No3.Engage_SCR_Temp:=0;
		No3.SCR_Allowed_Start_Temp:=0;
		CMN.Supply_Urea_Outlet_PT.ENA_SP:= 1;
(*		aiSupplyUreaOutletPT.flag.Bits.fSuppress:=1; *)
(*		 No3.Dosing_Sys_Flush_Seq_Running.AV :=0; *)
		(* // state transition to the dosingReady stop*)
		No3.PROCESS_SCR.bFlushingTimeEnable :=0;
		No3.Dosing_Control_VV.AV:=0;  (* Urea Control VV 10%-> 0% 20191218  *)
		IF (No3.bDosingUnitStop) OR (No3.bSootBlowingStop) THEN
			No3.bBypassStop :=1;
		END_IF;

		IF ( No3.iFlushingCnt> 2* uliTick100ms) THEN
			 No3.iFlushingState :=0;
			 No3.iFlushingCnt :=0;
			 No3.iFlushingEnable:=0;
			 bFlushingRequested :=0;
			No3.PROCESS_SCR.bFlushingRun :=0;
			No3.bDosingUnitStop:=0;
			No3.bSootBlowingStop :=0;
		END_IF

END_CASE

IF (iLeftTime <= 0) THEN
	iLeftTime:=0;
END_IF

	 No3.sdtRemainTime:=CNT_TO_SDT(iLeftTime);
	No3.PROCESS_SCR.iFlushingTime :=UDINT_TO_UINT(iLeftTime/10);
END_PROGRAM