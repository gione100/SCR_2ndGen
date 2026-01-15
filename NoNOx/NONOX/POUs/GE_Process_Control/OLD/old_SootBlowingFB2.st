FUNCTION_BLOCK old_SootBlowingFB2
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
END_VAR
(* // safety condition, engine is stop and RTV is closed then blowing stop  *)
(* IF ((( IN.Engine_Running.PV =0) AND ( hmiCmd.Bits.SootBlowing=0)) OR ( LP.RTV_Feedback.PV <1.0) OR ( bSootFire) OR ( al_LP_SystemAlarm.Bits.Emergency_Stop) ) THEN *)
IF(IN.PROCESS_SCR.bSootBlowingAutomode=0)THEN
	IF (IN.Engine_Running.PV =0)OR(al_LP_SystemAlarm.Bits.Emergency_Stop)THEN
		IF (( IN.iSootBlowingState>9) AND ( IN.iSootBlowingState <20)) THEN
			 IN.iSootBlowingState :=30;
			 IN.iSootBlowingCnt:=0;
		END_IF
	END_IF
ELSE
	IF(IN.PROCESS_SCR.bSootBlowingManStop=1)OR(al_LP_SystemAlarm.Bits.Emergency_Stop)THEN
		IF (( IN.iSootBlowingState>9) AND ( IN.iSootBlowingState <20)) THEN
				 IN.iSootBlowingState :=30;
				 IN.iSootBlowingCnt:=0;
		END_IF
	END_IF
END_IF
(*  IN.DosingUnitInterfaceOK*)
IF ( IN.DosingUnitInterfaceOK= 0) THEN  (* Interface fault  *)
	IF (( IN.iSootBlowingState>9) AND ( IN.iSootBlowingState <20)) THEN
		 IN.iSootBlowingState :=30;
		 IN.iSootBlowingCnt:=0;
	END_IF
END_IF;

IF (LP_SET.stSystemParam[14].VAL=1) THEN  (*  GE SCR with Bypass VV*)
	IF ( IN.BypassSysInterceOK= 0) THEN  (* Bypass system Interface fault  *)
		IF (( IN.iSootBlowingState>9) AND ( IN.iSootBlowingState <20)) THEN
			 IN.iSootBlowingState :=30;
			 IN.iSootBlowingCnt:=0;
		END_IF
	END_IF;
END_IF;


(* wSootBlowingOnTime:=REAL_TO_WORD(IN.GE_SET.stDosingReadyParamArr[2].VAL*(UDINT_TO_REAL( uliTick100ms)));*)
 wSootBlowingOnTime:=REAL_TO_WORD(IN.GE_SET.stDosingReadyParamArr[4].VAL* uliTick100ms);
 wSootBlowingOffTime:=REAL_TO_WORD(IN.GE_SET.stDosingReadyParamArr[5].VAL* uliTick100ms);

IF ( wSootBlowingOnTime =0) THEN
	 wSootBlowingOnTime:=1;
END_IF

(* // safety condition, if BlowerPT <=3.0 bar then stop blowing
//IF ( aiBlowerPT.rAIValue <=3.0) THEN  *)
IF ( IN.Blower_Air_Inlet_PT.LL) THEN

		IF ( IN.iSootBlowingState <30) THEN
			 IN.iSootBlowingState :=30;
			 IN.iSootBlowingCnt:=0;
			 IN.bSootBlowingStop :=1;
		 END_IF;

END_IF

(* IF ( IN.bDosingUnitStop=1) OR (IN.bSootBlowingStop =1) THEN *) (* // quick shutdown for engine shutdown *)
 IF (IN.bSootBlowingStop =1) THEN
	IF ( IN.iSootBlowingState <30) THEN
		 IN.iSootBlowingState :=30;
		 IN.iSootBlowingCnt:=0;
	END_IF;
END_IF;


(* // safety condition, ChamberPDT is High, then delay time is decreased and increase the air consumtion  *)
IF ( IN.Chamber_PDT.HI=1 )THEN
	IF(isootblowingcountabnormal>5)THEN
(*		uiPopupWarningCode:=3;*)
		warningcode.Bits.MEChamberManualCleaning:=1; (* popup "chamber manual cleaning"*)
	END_IF
ELSE
	isootblowingcountabnormal:=0;
	warningcode.Bits.MEChamberManualCleaning:=0;
END_IF

IF ( IN.Chamber_PDT.HI =0) THEN
	 IN.bSootBlowingPDTState:=0;
	 uiSootBlowingPDTErrCnt:=0;
ELSE
	 IN.bSootBlowingPDTState:=1;
	 uiSootBlowingPDTErrCnt:= uiSootBlowingPDTErrCnt+1;
		IF(uiSootBlowingPDTErrCnt=1)THEN
			IN.iSootBlowingVVno:=0;
			IN.iSootBlowingState :=1;
			iLeftTime:=0;
		END_IF
END_IF

 IN.iSootBlowingCnt:=	 IN.iSootBlowingCnt+1;
 IN.PROCESS_SCR.iSootBlowingCurrnetVV :=IN.iSootBlowingVVno+1;

CASE  IN.iSootBlowingState OF
	0:	IN.iSootBlowingVVno:=0;
		IF ( IN.iSootBlowingCnt >1* uliTick100ms) THEN
			 IN.iSootBlowingState :=  IN.iSootBlowingState+1;
			 IN.iSootBlowingCnt:=0;
			iCntTimerInterrupt :=iCntTimerInterrupt+1;
		END_IF
	 
	1:
		IF ( IN.iSootBlowingCnt > 1* uliTick100ms) THEN
			 IN.iSootBlowingState :=10;
			 IN.iSootBlowingCnt:=0;
			iLeftTime:=0;
			iCntTimerInterrupt :=iCntTimerInterrupt+1;
		END_IF
	 

	10:(* //  Soot blower vv open and wait time delay process  *)
 		(*soot blower on process*)
		CASE IN.iSootBlowingVVno OF
		0:	IN.Blower_No1_Sol_VV.AV :=1;
		1:	IN.Blower_No2_Sol_VV.AV :=1;
		2:	IN.Blower_No3_Sol_VV.AV :=1;
		3:	IN.Blower_No4_Sol_VV.AV :=1;
		END_CASE;

		IF ( IN.iSootBlowingCnt >=  wSootBlowingOnTime) THEN
			 IN.iSootBlowingState := IN.iSootBlowingState+1;
			(*N.iSootBlowingCnt:=0;*)
			iCntTimerInterrupt :=iCntTimerInterrupt+1;
		END_IF

		IF (IN.iSootBlowingVVno<3)THEN
			iLeftTime := REAL_TO_DINT(((IN.GE_SET.stDosingReadyParamArr[4].VAL)*10.0+(IN.GE_SET.stDosingReadyParamArr[5].VAL)*10.0)-UDINT_TO_INT(IN.iSootBlowingCnt));
		ELSE
			IF ( IN.bSootBlowingPDTState=0) THEN
				itotalTime:=REAL_TO_DINT((IN.GE_SET.stDosingReadyParamArr[2].VAL)*60*10.0);
				iSootbloweronofftime:=REAL_TO_DINT((IN.GE_SET.stDosingReadyParamArr[4].VAL)*10.0+(IN.GE_SET.stDosingReadyParamArr[5].VAL)*10.0);
				sootblowertotalnumber:=REAL_TO_DINT(IN.GE_SET.stDosingReadyParamArr[1].VAL)-1;
				iLeftTime :=itotalTime-(iSootbloweronofftime*sootblowertotalnumber)-IN.iSootBlowingCnt;
			ELSE
				itotalTime:=REAL_TO_DINT((IN.GE_SET.stDosingReadyParamArr[3].VAL)*60*10.0);
				iSootbloweronofftime:=REAL_TO_DINT((IN.GE_SET.stDosingReadyParamArr[4].VAL)*10.0+(IN.GE_SET.stDosingReadyParamArr[5].VAL)*10.0);
				sootblowertotalnumber:=REAL_TO_DINT(IN.GE_SET.stDosingReadyParamArr[1].VAL)-1;
				iLeftTime :=itotalTime-(iSootbloweronofftime*sootblowertotalnumber)-IN.iSootBlowingCnt;
			END_IF;
		END_IF

	11: (*// soot blower vv close   and wait time delay  *)
	 	 	IN.Blower_No1_Sol_VV.AV :=0;
	 	 	IN.Blower_No2_Sol_VV.AV :=0;
	 	 	IN.Blower_No3_Sol_VV.AV :=0;
	 	 	IN.Blower_No4_Sol_VV.AV :=0;

		IF (IN.iSootBlowingVVno<3)THEN

			iLeftTime := REAL_TO_DINT(((IN.GE_SET.stDosingReadyParamArr[4].VAL)*10.0+(IN.GE_SET.stDosingReadyParamArr[5].VAL)*10.0)-UDINT_TO_INT(IN.iSootBlowingCnt));
			IF(iLeftTime<=0)THEN
				iCntTimerInterrupt :=iCntTimerInterrupt+1;
				 IN.iSootBlowingVVno:=IN.iSootBlowingVVno+1;
				 IN.iSootBlowingState :=10;
				 IN.iSootBlowingCnt:=0;
				IF ( IN.bSootBlowingPDTState=1) THEN
					isootblowingcountabnormal:=isootblowingcountabnormal+1;
				END_IF
			END_IF

		ELSE
			IF ( IN.bSootBlowingPDTState=0) THEN
				itotalTime:=REAL_TO_DINT((IN.GE_SET.stDosingReadyParamArr[2].VAL)*60*10.0);
				iSootbloweronofftime:=REAL_TO_DINT((IN.GE_SET.stDosingReadyParamArr[4].VAL)*10.0+(IN.GE_SET.stDosingReadyParamArr[5].VAL)*10.0);
				sootblowertotalnumber:=REAL_TO_DINT(IN.GE_SET.stDosingReadyParamArr[1].VAL)-1;
				iLeftTime :=itotalTime-(iSootbloweronofftime*sootblowertotalnumber)-IN.iSootBlowingCnt;
				IF(iLeftTime<=0)THEN
					iCntTimerInterrupt :=iCntTimerInterrupt+1;
					 IN.iSootBlowingVVno:=0;
					 IN.iSootBlowingState :=10;
					 IN.iSootBlowingCnt:=0;
				END_IF
			ELSE
				itotalTime:=REAL_TO_DINT((IN.GE_SET.stDosingReadyParamArr[3].VAL)*60*10.0);
				iSootbloweronofftime:=REAL_TO_DINT((IN.GE_SET.stDosingReadyParamArr[4].VAL)*10.0+(IN.GE_SET.stDosingReadyParamArr[5].VAL)*10.0);
				sootblowertotalnumber:=REAL_TO_DINT(IN.GE_SET.stDosingReadyParamArr[1].VAL)-1;
				iLeftTime :=itotalTime-(iSootbloweronofftime*sootblowertotalnumber)-IN.iSootBlowingCnt;
				IF(iLeftTime<=0)THEN
					isootblowingcountabnormal:=isootblowingcountabnormal+1;
					iCntTimerInterrupt :=iCntTimerInterrupt+1;
					 IN.iSootBlowingVVno:=0;
					 IN.iSootBlowingState :=10;
					 IN.iSootBlowingCnt:=0;
				END_IF
			END_IF;
		END_IF

	 (*	IF ( IN.iSootBlowingCnt >=  IN.GE_SET.stDosingReadyParamArr[5].VAL*10.0) THEN   (*  soot blower off time *)
			IN.iSootBlowingVVno:=	IN.iSootBlowingVVno+1;
			
			IF (IN.iSootBlowingVVno >= (IN.GE_SET.stDosingReadyParamArr[1].VAL-1)) THEN
				 IN.iSootBlowingState := IN.iSootBlowingState+1;
				 IN.iSootBlowingCnt:=0;
				 iSootBlowingVVno:=0;
			ELSE
				 IN.iSootBlowingState :=10;
				 IN.iSootBlowingCnt:=0;
			END_IF

			iCntTimerInterrupt :=iCntTimerInterrupt+1;
		END_IF
*)


	30:	(* //  soot blowing stop  *)
		iLeftTime:=0;
		IN.SootBlowerOpStatus:=0;
 	 	IN.Blower_No1_Sol_VV.AV :=0;
 	 	IN.Blower_No2_Sol_VV.AV :=0;
 	 	IN.Blower_No3_Sol_VV.AV :=0;
 	 	IN.Blower_No4_Sol_VV.AV :=0;
		IF ( IN.iSootBlowingCnt > uliTick100ms) THEN
			 IN.iSootBlowingState :=0;
			 IN.iSootBlowingCnt:=0;
			iCntTimerInterrupt :=iCntTimerInterrupt+1;
			 IN.bSootBlowing :=FALSE;
		END_IF
END_CASE;

	IF (iLeftTime <= 0) THEN
		iLeftTime:=0;
			IN.PROCESS_SCR.iSootBlowingWaitTime :=0;
	ELSE
(*	 IN.iSootblowerDelayTime :=UDINT_TO_WORD(iLeftTime/ liTick100ms);  *)
	 	IN.PROCESS_SCR.iSootBlowingWaitTime :=UDINT_TO_UINT(iLeftTime/10);
	END_IF

IF (	IN.iSootBlowingVVno >= (IN.GE_SET.stDosingReadyParamArr[1].VAL-1)) THEN
	IN.iSootBlowingVVno := REAL_TO_UINT(IN.GE_SET.stDosingReadyParamArr[1].VAL-1);
END_IF;
 IN.PROCESS_SCR.iSootBlowingCurrnetVV :=IN.iSootBlowingVVno+1;
END_FUNCTION_BLOCK