PROGRAM SootBlowingFB_NO1
VAR_IN_OUT
	IN:GE_Typ;
END_VAR
VAR
	iCntTimerInterrupt:UINT:=0;
	cntBlower_Air_Inlet_PT_LL:UINT:=0;
	iLeftTime :UDINT:= 0;
	wSootBlowingOnTime2:WORD;
	iLeftTime2: DINT;
	itotalTime: DINT;
	iSootbloweronofftime: DINT;
	sootblowertotalnumber: DINT;
	wSootBlowingOffTime: WORD;
	isootblowingcountabnormal:DINT;
	ControlCnt: INT;
	cntSootBlowingPDTHI: INT;
END_VAR
(* // safety condition, engine is stop and RTV is closed then blowing stop  *)
(* IF ((( IN.Engine_Running.PV =0) AND ( hmiCmd.Bits.SootBlowing=0)) OR ( LP.RTV_Feedback.PV <1.0) OR ( bSootFire) OR ( al_LP_SystemAlarm.Bits.Emergency_Stop) ) THEN *)
IF(No1.PROCESS_SCR.bSootBlowingAutomode=0)THEN
	IF (No1.Engine_Running.PV =0)OR(al_GE_SystemAlarm.Bits.Emergency_Stop)THEN
		IF (( No1.iSootBlowingState>9) AND ( No1.iSootBlowingState <20)) THEN
			 No1.iSootBlowingState :=30;
			 No1.iSootBlowingCnt:=0;
		END_IF
	END_IF
	(*  No1.DosingUnitInterfaceOK*)
	IF ( No1.DosingUnitInterfaceOK= 0) THEN  (* Interface fault  *)
		IF (( No1.iSootBlowingState>9) AND ( No1.iSootBlowingState <20)) THEN
			 No1.iSootBlowingState :=30;
			 No1.iSootBlowingCnt:=0;
		END_IF
	END_IF;

ELSE
	IF(No1.PROCESS_SCR.bSootBlowingManStop=1)OR(al_GE_SystemAlarm.Bits.Emergency_Stop)THEN
		IF (( No1.iSootBlowingState>9) AND ( No1.iSootBlowingState <20)) THEN
				 No1.iSootBlowingState :=30;
				 No1.iSootBlowingCnt:=0;
		END_IF
	END_IF
END_IF


IF (LP_SET.stSystemParam[14].VAL=1) THEN  (*  GE SCR with Bypass VV*)
	IF ( No1.BypassSysInterceOK= 0) THEN  (* Bypass system Interface fault  *)
		IF (( No1.iSootBlowingState>9) AND ( No1.iSootBlowingState <20)) THEN
			 No1.iSootBlowingState :=30;
			 No1.iSootBlowingCnt:=0;
		END_IF
	END_IF;
END_IF;

(* wSootBlowingOnTime:=REAL_TO_WORD(No1.GE_SET.stDosingReadyParamArr[2].VAL*(UDINT_TO_REAL( uliTick100ms)));*)
 wSootBlowingOnTime:=REAL_TO_WORD(No1.GE_SET.stDosingReadyParamArr[4].VAL* uliTick100ms);
 wSootBlowingOffTime:=REAL_TO_WORD(No1.GE_SET.stDosingReadyParamArr[5].VAL* uliTick100ms);
 iSootbloweronofftime:=wSootBlowingOnTime+wSootBlowingOffTime+10;
 sootblowertotalnumber:=REAL_TO_DINT(No1.GE_SET.stDosingReadyParamArr[1].VAL );
IF ( wSootBlowingOnTime =0) THEN
	 wSootBlowingOnTime:=1;
END_IF

(* // safety condition, if BlowerPT <=3.0 bar then stop blowing
//IF ( aiBlowerPT.rAIValue <=3.0) THEN  *)
IF ( No1.Blower_Air_Inlet_PT.LL) THEN
		IF ( No1.iSootBlowingState <30) THEN
			 No1.iSootBlowingState :=30;
			 No1.iSootBlowingCnt:=0;
			 No1.bSootBlowingStop :=1;
		 END_IF;

END_IF

(* IF ( No1.bDosingUnitStop=1) OR (No1.bSootBlowingStop =1) THEN *) (* // quick shutdown for engine shutdown *)
 IF (No1.bSootBlowingStop =1) THEN
	IF ( No1.iSootBlowingState <30) THEN
		 No1.iSootBlowingState :=30;
		 No1.iSootBlowingCnt:=0;
	END_IF;
END_IF;


(* // safety condition, ChamberPDT is High, then delay time is decreased and increase the air consumtion  *)
IF ( No1.Chamber_PDT.HI=1 )THEN
	IF(isootblowingcountabnormal>5)THEN
(*		uiPopupWarningCode:=3;*)
		warningcode.Bits.No1ChamberManualCleaning:=1; (* popup "chamber manual cleaning"*) (*  BUG FIXED AT 2020.11.05. *)
	END_IF
ELSE
	isootblowingcountabnormal:=0;
END_IF

IF ( No1.Chamber_PDT.HI =0) THEN
	 No1.bSootBlowingPDTState:=0;
	 cntSootBlowingPDTHI:=0;
ELSE
	 cntSootBlowingPDTHI:= cntSootBlowingPDTHI+1;
		IF(cntSootBlowingPDTHI=1)THEN
			No1.bSootBlowingPDTState:=1;
			No1.iSootBlowingVVno:=0;
			No1.iSootBlowingState :=1;
		ELSE
			No1.bSootBlowingPDTState:=1;
		END_IF
END_IF

 No1.iSootBlowingCnt:=	 No1.iSootBlowingCnt+1;
 No1.PROCESS_SCR.iSootBlowingCurrnetVV :=No1.iSootBlowingVVno+1;

IF (	No1.iSootBlowingVVno >= (No1.GE_SET.stDosingReadyParamArr[1].VAL-1)) THEN
	No1.iSootBlowingVVno := REAL_TO_UINT(No1.GE_SET.stDosingReadyParamArr[1].VAL-1);
END_IF;

	CASE  No1.iSootBlowingState OF
		0:	No1.iSootBlowingVVno:=0;
			IF ( No1.iSootBlowingCnt >1* uliTick100ms) THEN
				 No1.iSootBlowingState :=  No1.iSootBlowingState+1;
				 No1.iSootBlowingCnt:=0;
				iCntTimerInterrupt :=iCntTimerInterrupt+1;
			END_IF

		1:
			IF ( No1.iSootBlowingCnt > 1* uliTick100ms) THEN
				 No1.iSootBlowingState :=10;
				 No1.iSootBlowingCnt:=0;
				iLeftTime:=0;
				iCntTimerInterrupt :=iCntTimerInterrupt+1;
			END_IF
		 
	
		10:(* //  Soot blower vv open and wait time delay process  *)
	 		(*soot blower on process*)
			CASE No1.iSootBlowingVVno OF
			0:	No1.Blower_No1_Sol_VV.AV :=1;
			1:	No1.Blower_No2_Sol_VV.AV :=1;
			2:	No1.Blower_No3_Sol_VV.AV :=1;
			3:	No1.Blower_No4_Sol_VV.AV :=1;
			END_CASE;
	
			IF ( No1.iSootBlowingCnt >=  wSootBlowingOnTime) THEN
				 No1.iSootBlowingState := No1.iSootBlowingState+1;
				(*N.iSootBlowingCnt:=0;*)
				iCntTimerInterrupt :=iCntTimerInterrupt+1;
			END_IF

			IF (No1.iSootBlowingVVno<(sootblowertotalnumber-1))THEN
				iLeftTime := ((iSootbloweronofftime)-UDINT_TO_INT(No1.iSootBlowingCnt));

			ELSE (*solvv over 3*)
				IF ( No1.bSootBlowingPDTState=0) THEN
					itotalTime:=REAL_TO_DINT((No1.GE_SET.stDosingReadyParamArr[2].VAL)*60*10.0);
				ELSE
					itotalTime:=REAL_TO_DINT((No1.GE_SET.stDosingReadyParamArr[3].VAL)*60*10.0);
				END_IF;
					iLeftTime :=itotalTime+((sootblowertotalnumber)*10)-(iSootbloweronofftime*(sootblowertotalnumber-1))-UDINT_TO_INT(No1.iSootBlowingCnt);
			END_IF

	
		11: (*// soot blower vv close   and wait time delay  *)
		 	 	No1.Blower_No1_Sol_VV.AV :=0;
		 	 	No1.Blower_No2_Sol_VV.AV :=0;
		 	 	No1.Blower_No3_Sol_VV.AV :=0;
		 	 	No1.Blower_No4_Sol_VV.AV :=0;

			IF (No1.iSootBlowingVVno<(sootblowertotalnumber-1))THEN
				iLeftTime := iSootbloweronofftime-UDINT_TO_INT(No1.iSootBlowingCnt);
				IF(iLeftTime<=0)THEN
					iCntTimerInterrupt :=iCntTimerInterrupt+1;
					No1.iSootBlowingVVno:=No1.iSootBlowingVVno+1;
					No1.iSootBlowingState :=10;
					No1.iSootBlowingCnt:=0;
						IF ( No1.bSootBlowingPDTState=1) THEN
							isootblowingcountabnormal:=isootblowingcountabnormal+1;
						END_IF
				END_IF
	
			ELSE
				IF ( No1.bSootBlowingPDTState=0) THEN
					itotalTime:=REAL_TO_DINT((No1.GE_SET.stDosingReadyParamArr[2].VAL)*60*10.0);
					iLeftTime :=itotalTime+((sootblowertotalnumber)*10)-(iSootbloweronofftime*(sootblowertotalnumber-1))-UDINT_TO_INT(No1.iSootBlowingCnt);
					IF(iLeftTime<=0)THEN
						iCntTimerInterrupt :=iCntTimerInterrupt+1;
						 No1.iSootBlowingVVno:=0;
						 No1.iSootBlowingState :=10;
						 No1.iSootBlowingCnt:=0;
					END_IF
				ELSE
					itotalTime:=REAL_TO_DINT((No1.GE_SET.stDosingReadyParamArr[3].VAL)*60*10.0);
					iLeftTime :=itotalTime+((sootblowertotalnumber)*10)-(iSootbloweronofftime*(sootblowertotalnumber-1))-UDINT_TO_INT(No1.iSootBlowingCnt);
					IF(iLeftTime<=0)THEN
						isootblowingcountabnormal:=isootblowingcountabnormal+1;
						iCntTimerInterrupt :=iCntTimerInterrupt+1;
						 No1.iSootBlowingVVno:=0;
						 No1.iSootBlowingState :=10;
						 No1.iSootBlowingCnt:=0;
					END_IF
				END_IF;
			END_IF
	
	30:	(* //  soot blowing stop  *)
			iLeftTime:=0;
			No1.SootBlowerOpStatus:=0;
	 	 	No1.Blower_No1_Sol_VV.AV :=0;
	 	 	No1.Blower_No2_Sol_VV.AV :=0;
	 	 	No1.Blower_No3_Sol_VV.AV :=0;
	 	 	No1.Blower_No4_Sol_VV.AV :=0;
			IF ( No1.iSootBlowingCnt > uliTick100ms) THEN
				 No1.iSootBlowingState :=0;
				 No1.iSootBlowingCnt:=0;
				iCntTimerInterrupt :=iCntTimerInterrupt+1;
				 No1.bSootBlowing :=FALSE;
			END_IF
	END_CASE;

	IF (iLeftTime <= 0) THEN
		iLeftTime:=0;
			No1.PROCESS_SCR.iSootBlowingWaitTime :=0;
	ELSE
(*	 No1.iSootblowerDelayTime :=UDINT_TO_WORD(iLeftTime/ liTick100ms);  *)
	 	No1.PROCESS_SCR.iSootBlowingWaitTime :=UDINT_TO_UINT(iLeftTime/10);

	END_IF


END_PROGRAM