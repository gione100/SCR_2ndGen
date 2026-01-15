FUNCTION_BLOCK old_FlushingFB
VAR_IN_OUT
	IN:GE_Typ;
END_VAR

VAR
	iLeftTime:INT:=0;
	rFlushingDosingCVV:REAL:=0.0;(*   FDS 32.0 --> modified at 2019.03.13.   --> 10 ->0 20191219 update  *)
	iFlushingCntA:INT:=35;(* 35 *)
	iFlushingCntB:INT:=15; (* 15 *)
	iFlushingCount:INT:=0;

END_VAR
 IN.iFlushingCnt:= IN.iFlushingCnt+1;

iFlushingCntA :=REAL_TO_INT(IN.GE_SET.stDosingReadyParamArr[8].VAL/12) ;
iFlushingCntB :=REAL_TO_INT(IN.GE_SET.stDosingReadyParamArr[9].VAL/12) ;
IF (IN.CoolingActive) THEN
	IN.CoolingActive:=0;
END_IF;

CASE  IN.iFlushingState OF
	0:
	 IN.iFlushingState := IN.iFlushingState+1;
	IN.iFlushingCnt:=0;
	1:
		IN.PROCESS_SCR.bFlushingRun:=1;
	    IN.sdtRemainTime:=CNT_TO_SDT(0);

		 IN.Dosing_Urea_Sol_VV.AV :=0;
		 IN.Dosing_Air_Sol_VV.AV :=0;
	 	 IN.Dosing_Purging_Sol_VV.AV :=0;
	 	 IN.PROCESS_SCR.bCooling :=0;

		 IN.FlushingActive :=1;
		 IN.Dosing_Control_VV.AV:=rFlushingDosingCVV;  (* Urea Control VV 10%  *)
		 IN.fPIDEnable:=0; (*  // pid control disable  *)


		IF ( IN.iFlushingCnt>  2* uliTick100ms) THEN
			 IN.iFlushingState := IN.iFlushingState+1;
			 IN.iFlushingCnt:=0;
			 IN.iUreaConsumptionTotal:= IN.iUreaConsumptionTotal+ IN.iUreaConsumptionNow;
		END_IF
	2:
		 IN.Dosing_Air_Sol_VV.AV :=1;
	 	 IN.Dosing_Purging_Sol_VV.AV :=0;
(*		iLeftTime:= uiCoolingLeftTime :=(( stDosingParam.FlushingTimeDelay1+ stDosingParam.FlushingTimeDelay2+14)* uliTick100ms);	 *)
		IF ( IN.iFlushingCnt>  2*uliTick100ms) THEN

			 IN.iFlushingState := IN.iFlushingState+1;
			 IN.iFlushingCnt:=0;
			iFlushingCount:=1;
		END_IF


	3:	(* // Dosing air inlet PT check   *)

		 IN.Dosing_Air_Sol_VV.AV :=1;
	 	 IN.Dosing_Purging_Sol_VV.AV :=0;
	(*
/////////////////////////////////////////////
////  MARK!!! Urea comsumtion now clear??
////////////////////////////////////////////		
		*)
(*		iLeftTime:= uiCoolingLeftTime :=((3* uliTick100ms- iFlushingCnt) +(10+ stDosingParam.FlushingTimeDelay2 + stDosingParam.FlushingTimeDelay1)* uliTick100ms); *)


		IF ( IN.iFlushingCnt>  uliTick100ms) THEN
			 IN.iFlushingState := IN.iFlushingState+1;
			 IN.iFlushingCnt:=0;
			IN.PROCESS_SCR.bFlushingTimeEnable :=1;

		END_IF

	4: (* // Flushing Step A process   *)
	(*	 IN.Dosing_Air_Sol_VV.AV :=1;  *)

	 	 IN.Dosing_Purging_Sol_VV.AV :=1;  (* Dosing purging Sol. V/V Activated (1=Activated) *)

		iLeftTime:= REAL_TO_INT((10* uliTick100ms- IN.iFlushingCnt)+(IN.GE_SET.stDosingReadyParamArr[8].VAL/12- iFlushingCount + IN.GE_SET.stDosingReadyParamArr[9].VAL/12)*12* uliTick100ms);
		IN.PROCESS_SCR.iFlushingTime :=(iLeftTime/10);
		IF ( IN.iFlushingCnt>  10* uliTick100ms) THEN
			 IN.iFlushingState := IN.iFlushingState+1;
			 IN.iFlushingCnt:=0;
		END_IF

	5: (* // dosing purging sol. v/v open  *)
	(*	 IN.Dosing_Air_Sol_VV.AV :=1;  *)

		 IN.Dosing_Purging_Sol_VV.AV :=0;
 		iLeftTime:= REAL_TO_INT((2* uliTick100ms- IN.iFlushingCnt)+(IN.GE_SET.stDosingReadyParamArr[8].VAL/12- iFlushingCount + IN.GE_SET.stDosingReadyParamArr[9].VAL/12)*12* uliTick100ms);
		IN.PROCESS_SCR.iFlushingTime :=UDINT_TO_UINT(iLeftTime/10);
		(* // time delay 240 sec  *)
		IF ( IN.iFlushingCnt>   2* uliTick100ms) THEN
			 IN.iFlushingState := IN.iFlushingState+1;
			 IN.iFlushingCnt:=0;
			iFlushingCount :=iFlushingCount+1;
		END_IF
	6: (* Check Flushing step A   *)

		IF ( iFlushingCount>=   iFlushingCntA) THEN
			 IN.iFlushingState := IN.iFlushingState+1;
			 IN.iFlushingCnt:=0;
			iFlushingCount :=1;
		ELSE
			 IN.iFlushingState := 3; (*  Step A *)
			 IN.iFlushingCnt:=0;
		END_IF


	7: (*  dosing air inlet sol. v/v close  *)

		IN.Dosing_Air_Sol_VV.AV :=0;

		IF ( IN.iFlushingCnt>    uliTick100ms) THEN
			 IN.iFlushingState := IN.iFlushingState+1;
			 IN.iFlushingCnt:=0;
		END_IF

	8:  (* // Flushing Step B process   *)
		(* Dosing purging Sol. V/V Activated (1=Activated) [ZV#03?01] *)

		IN.Dosing_Air_Sol_VV.AV :=0;
		 IN.Dosing_Purging_Sol_VV.AV :=1;
		iLeftTime:= REAL_TO_INT((10* uliTick100ms- IN.iFlushingCnt)+( IN.GE_SET.stDosingReadyParamArr[9].VAL/12- iFlushingCount)*12* uliTick100ms);
		IN.PROCESS_SCR.iFlushingTime :=UDINT_TO_UINT(iLeftTime/10);

		IF ( IN.iFlushingCnt> 10* uliTick100ms) THEN
			 IN.iFlushingState := IN.iFlushingState+1;
			 IN.iFlushingCnt:=0;
		END_IF
	9: (*  // Dosing purging Sol. V/V Close  *)
(*		Dosing purging Sol. V/V Deactivated (0=Deactivated)  *)

		IN.Dosing_Air_Sol_VV.AV :=0;
		 IN.Dosing_Purging_Sol_VV.AV :=0;
	(*	iLeftTime:= REAL_TO_UDINT((2* uliTick100ms- IN.iFlushingCnt)+( IN.GE_SET.stSettingParamArr[9].VAL/12- iFlushingCount-1)*12* uliTick100ms);
		IN.PROCESS_SCR.iFlushingTime :=UDINT_TO_UINT(iLeftTime/10);  *)

		IF ( IN.iFlushingCnt> 2* uliTick100ms) THEN
			 IN.iFlushingState := IN.iFlushingState+1;
			 IN.iFlushingCnt:=0;
			iLeftTime:= 0;
			iFlushingCount :=iFlushingCount+1;
		END_IF
	10: (* Check Flushing step B   *)

		IF ( iFlushingCount>=   iFlushingCntB) THEN
			 IN.iFlushingState := IN.iFlushingState+1;
			 IN.iFlushingCnt:=0;
			iFlushingCount :=1;
			IN.PROCESS_SCR.bFlushingTimeEnable :=0;
		ELSE
			 IN.iFlushingState := 8; (*  Step B *)
			 IN.iFlushingCnt:=0;
		END_IF
	11: (*  // flushing stop  *)

		CMN.Supply_Urea_Outlet_PT.ENA_SP:= 1;
(*		aiSupplyUreaOutletPT.flag.Bits.fSuppress:=1; *)
(*		 IN.Dosing_Sys_Flush_Seq_Running.AV :=0; *)
		(* // state transition to the dosingReady stop*)
		IN.PROCESS_SCR.bFlushingTimeEnable :=0;
		IN.Dosing_Control_VV.AV:=0;  (* Urea Control VV 10%-> 0% 20191218  *)
		IF (IN.bDosingUnitStop) OR (IN.bSootBlowingStop) THEN
			IN.bBypassStop :=1;
		END_IF;

		IF ( IN.iFlushingCnt> 2* uliTick100ms) THEN
			 IN.iFlushingState :=0;
			 IN.iFlushingCnt :=0;
			 IN.iFlushingEnable:=0;
			 bFlushingRequested :=0;
			IN.PROCESS_SCR.bFlushingRun :=0;
			IN.bDosingUnitStop:=0;
			IN.bSootBlowingStop :=0;
		END_IF

END_CASE

IF (iLeftTime <= 0) THEN
	iLeftTime:=0;
END_IF

	 IN.sdtRemainTime:=CNT_TO_SDT(iLeftTime);
	IN.PROCESS_SCR.iFlushingTime :=UDINT_TO_UINT(iLeftTime/10);
END_FUNCTION_BLOCK