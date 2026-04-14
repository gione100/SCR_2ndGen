PROGRAM FlushingProcess
VAR
	iLeftTime :UDINT:= 0;
	rFlushingDosingCVV:REAL:=0.0;(*   FDS 32.0 --> modified at 2017.08.31. S147   *)
	Dosing_Purging_sol_VV_run: BOOL;
	Dosing_Purging_sol_VV_open_count: UINT;
	Dosing_Purging_sol_VV_stop_count: UINT;
	now_time: UDINT;
END_VAR

 iFlushingCnt:= iFlushingCnt+1;

	IF(Dosing_Purging_sol_VV_run=1)THEN
		Dosing_Purging_sol_VV_open_count:=Dosing_Purging_sol_VV_open_count+1;

		IF(Dosing_Purging_sol_VV_open_count>10*uSeqTick)THEN
			Dosing_Purging_sol_VV_stop_count:=Dosing_Purging_sol_VV_stop_count+1;
			LP.Dosing_Purging_Sol_VV.AV :=0;
			IF(Dosing_Purging_sol_VV_stop_count>2*uSeqTick)THEN
				Dosing_Purging_sol_VV_open_count:=0;
				Dosing_Purging_sol_VV_stop_count:=0;
			END_IF
		ELSE
			LP.Dosing_Purging_Sol_VV.AV :=1;
		END_IF
	END_IF

CASE  iFlushingState OF
	0: iStatus.Data:= stFlushing;
		IF ( iFlushingCnt>  1*uliTick100ms) THEN
			 iFlushingState := iFlushingState+1;
			 iFlushingCnt:=0;
		END_IF


	1:	 iStatus.Data:= stFlushing;
		iStatusActive.Bits.FlushingActive:=0;
		 iCoolingState:=0;
		 iCoolingCnt:=0;
		 LP.Dosing_Urea_Inlet_Sol_VV.AV :=0;
		 LP.Dosing_Air_Inlet_Sol_VV.AV :=0;
		 LP.Dosing_Sys_Flush_Seq_Running.AV :=1;
		CoolingActive:=0;
		iStatusActive.Bits.CoolingActive:=0;
(*		LP.Dosing_Air_Outlet_PT.ENA_SP:= 1; *)
(*		aiDosingAirOutletPT.flag.Bits.fSuppress:=1; *)
		 Dosing.fPIDEnable:=0; (*  // pid control disable  *)
		 DosingPIDbFirstTime:=TRUE;
		DosingPIDbFirstTime:=0;
		iDosingPIDCnt:=0;
		IF ( (uiShipNo =SH909) OR (stControlParam.Bits.EngineTypeWINGD=1)) THEN  (* Program is modified for Sh919s comment  *)
			 LP.Dosing_Sys_Flush_Seq_Running.AV :=1;
		ELSE
			(* Silent flushing,  // added for silent flushing   *)	
			IF ( iDosingReadyState>= 30) THEN
				  LP.Dosing_Sys_Flush_Seq_Running.AV :=1;
			ELSE 
				IF (ercs.iReducingAgentAllowed=0) THEN
					 LP.Dosing_Sys_Flush_Seq_Running.AV :=1;
				END_IF;
			END_IF;
		END_IF;

(*		iLeftTime:= uiCoolingLeftTime :=(( stDosingParam.FlushingTimeDelay1+ stDosingParam.FlushingTimeDelay2+15)* uliTick100ms);*)
		iLeftTime:= uiCoolingLeftTime :=(( stDosingParam.FlushingTimeDelay1+ stDosingParam.FlushingTimeDelay2)* uliTick100ms);
		IF ( iFlushingCnt>  1) THEN
			 iFlushingState := iFlushingState+1;
			 iFlushingCnt:=0;
			 iUreaConsumptionTotal:= iUreaConsumptionTotal+ iUreaConsumptionNow;
		END_IF

	2: (* // Dosing control v/v close to 32%   *)
		 iStatus.Data:= stFlushing;
		LP.Dosing_Purging_Sol_VV.AV :=0;
(*		 Dosing.oDosingControlVV.rAOValue :=rFlushingDosingCVV;  *)
		LP.Dosing_Control_VV.AV:=rFlushingDosingCVV;

		iLeftTime:= uiCoolingLeftTime :=((stDosingParam.FlushingTimeDelay2 + stDosingParam.FlushingTimeDelay1)* uliTick100ms)+ (now_time-seccountup)*uliTick100ms;

		IF ( iFlushingCnt>  1) THEN
			 iFlushingState := iFlushingState+1;
			 iFlushingCnt:=0;
			now_time:= seccountup;
		END_IF
			
	3: (* // dosing purging sol. v/v open and  dosing air inlet sol open*)
		 iStatus.Data:= stFlushing;
		 LP.Dosing_Air_Inlet_Sol_VV.AV :=1;
	 	 Dosing_Purging_sol_VV_run:=1;
		iStatusActive.Bits.FlushingActive:=1;
 		iLeftTime:= uiCoolingLeftTime :=((stDosingParam.FlushingTimeDelay2 + stDosingParam.FlushingTimeDelay1)* uliTick100ms)+ (now_time-seccountup)*uliTick100ms;
		(*stDosingParam.FlushingTimeDelay1 =  flushing air and purging line*)
		(*stDosingParam.FlushingTimeDelay2 =  flushing  purging line only *)
		(* // time delay 240 sec  *)
		IF ( iLeftTime<=  (stDosingParam.FlushingTimeDelay2)* uliTick100ms) THEN
			 iFlushingState := iFlushingState+1;
			 iFlushingCnt:=0;
		END_IF
	4: (* // dosing air inlet sol. v/v close and dosing purging sol. v/v open*)
		 iStatus.Data:= stFlushing;
		 LP.Dosing_Air_Inlet_Sol_VV.AV :=0;
		 Dosing_Purging_sol_VV_run :=1;

  		iLeftTime:= uiCoolingLeftTime :=((stDosingParam.FlushingTimeDelay2 + stDosingParam.FlushingTimeDelay1)* uliTick100ms)+ (now_time-seccountup)*uliTick100ms;
(*		// TIME delay 360 sec *)
		IF ( iLeftTime=  0) THEN
			 iFlushingState := iFlushingState+1;
			 iFlushingCnt:=0;
		END_IF
	5:  (* // dosing purging sol. v/v close  *)
		 iStatus.Data:= stFlushing;
		 LP.Dosing_Air_Inlet_Sol_VV.AV :=0;
		 Dosing_Purging_sol_VV_run :=0;

		IF ( iFlushingCnt> 1) THEN
			 iFlushingState := iFlushingState+1;
			 iFlushingCnt:=0;
		END_IF
	6: (*  // Dosing Control V/V Close  *)
		 iStatus.Data:= stFlushing;
(*		 Dosing.oDosingControlVV.rAOValue := 0.0;  *)
		LP.Dosing_Control_VV.AV:=	0.0;
		LP.Dosing_Sys_Flush_Seq_Running.VAL:=0;
		IF ( iFlushingCnt> 1*uliTick100ms) THEN
			 iFlushingState := iFlushingState+1;
			 iFlushingCnt:=0;
			iLeftTime:= uiCoolingLeftTime :=0;
		
		END_IF
	7: (*  // flushing stop  *)
		 iStatus.Data:= stFlushing;
		CMN.Supply_Urea_Outlet_PT.ENA_SP:= 1;
		 LP.Dosing_Air_Inlet_Sol_VV.AV :=0;
		 LP.Dosing_Purging_Sol_VV.AV :=0;
(*		aiSupplyUreaOutletPT.flag.Bits.fSuppress:=1; *)
		 LP.Dosing_Sys_Flush_Seq_Running.AV :=0;
		(* // state transition to the dosingReady stop*) 
		iStatusActive.Bits.FlushingActive:=0;
		 iFlushingState :=0;
		 iFlushingCnt :=0;
		 iFlushingEnable:=0;
		 bFlushingRequested :=0;

END_CASE

IF (iLeftTime <= 0) THEN
	iLeftTime:=0;
END_IF
	 sdtRemainTime:=CNT_TO_SDT(iLeftTime);

END_PROGRAM