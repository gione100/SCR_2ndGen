(*Soot blower once and delay 1hr/ soot blower solenoide valve number, and next soot blow start*)
(*for LP SCR*)
PROGRAM SootBlowingProcess
VAR

	iCntTimerInterrupt:UINT:=0;

(*	iSootBlowingVVno: UINT:=0; *)
	iSootBlowingVVR2:UINT:=0;

	iLeftTime :UDINT:= 0;

	test1: BOOL;
	test2: BOOL;
END_VAR
(* // safety condition, engine is stop and RTV is closed then blowing stop  *)
(*IF (( hmiCmd.Bits.SootBlowing=0) OR ( LP.RTV_Feedback.PV <1.0) OR ( IOFAULT2.Bits.bsootfire) OR ( al_LP_SystemAlarm.Bits.Emergency_Stop) ) THEN*)
IF ( ( LP.RTV_Feedback.PV <5.0) OR ( IOFAULT2.Bits.bsootfire) OR ( al_LP_SystemAlarm.Bits.Emergency_Stop) ) THEN
	IF (( iSootBlowingState>9) AND ( iSootBlowingState <20)) THEN
		 iSootBlowingState :=30;
		 iSootBlowingCnt:=0;
	END_IF
END_IF

 wSootBlowingOnTime:=REAL_TO_WORD(stSootBlowParam.rSootBlowingVVOnTime*(UDINT_TO_REAL( uliTick100ms)));

IF ( wSootBlowingOnTime =0) THEN
	 wSootBlowingOnTime:=5;
END_IF

(*chamber PDT HI and Soot blowing vv no over 5*)
IF ( LP.Chamber_PDT.HI=1 AND iSootBlowingVVno>(5-1)) THEN
(*	uiPopupWarningCode:=3;*)
	warningcode.Bits.MEChamberManualCleaning:=1; (* popup "chamber manual cleaning"*)

END_IF

(* // safety condition, ChamberPDT is High, then delay time is decreased and increase the air consumtion  *)
IF ( LP.Chamber_PDT.PV >=LP.Chamber_PDT.VHI ) THEN
	 bSootBlowingPDTState:=1;
	 uiSootBlowingPDTErrCnt:= uiSootBlowingPDTErrCnt+1;
		IF(uiSootBlowingPDTErrCnt=1)THEN
				iSootBlowingVVno:=0;
				iSootBlowingState :=10;
				iLeftTime:=0;
		END_IF
ELSE
	 bSootBlowingPDTState:=0;
	 uiSootBlowingPDTErrCnt:=0;

END_IF

IF(LP.Chamber_PDT.HH=1 OR LP.Blower_Air_Inlet_PT.LL)THEN
	iSootBlowingState:=30;
	iSootBlowingCnt:=0;
END_IF

 iSootBlowingCnt:=	 iSootBlowingCnt+1;

CASE  iSootBlowingState OF
	0:
		iStatusActive.Bits.SootBlowingActive:=0;
		IF ( iSootBlowingCnt >1* uliTick100ms) THEN
			 iSootBlowingState :=  iSootBlowingState+1;
			 iSootBlowingCnt:=0;
			iCntTimerInterrupt :=iCntTimerInterrupt+1;
		END_IF

	1:
		iStatusActive.Bits.SootBlowingActive:=1;
		IF ( iSootBlowingCnt > stSootBlowParam.SootBlowingTimeDelay4* uliTick100ms) THEN
			 iSootBlowingState :=10;
			 iSootBlowingCnt:=0;
			iCntTimerInterrupt :=iCntTimerInterrupt+1;
		END_IF

	(* //  Soot blower run 1 process  *)
	10:

(* // delay 5 min and soot blowing run 1 process
	//  to modify for the case when the v/v no is more than 16  *)

 		IF (iSootBlowingVVno >15) AND (iSootBlowingVVno <=31) THEN
			iSootBlowingVVR2 := iSootBlowingVVno MOD 16;
			 DO_4.Data :=DWORD_TO_WORD(PUTBIT( DO_4.Data,UINT_TO_BYTE(iSootBlowingVVR2),TRUE));
		ELSIF (iSootBlowingVVno >31) THEN
			iSootBlowingVVR2 := iSootBlowingVVno MOD 16;
			 DO_5.Data :=DWORD_TO_WORD(PUTBIT( DO_5.Data,UINT_TO_BYTE(iSootBlowingVVR2),TRUE));
	 	ELSE
			 DO_3.Data := DWORD_TO_WORD(PUTBIT( DO_3.Data,UINT_TO_BYTE(iSootBlowingVVno),TRUE));
		END_IF

		IF ( bSootBlowingPDTState=0) THEN
			iLeftTime :=REAL_TO_DINT( (stSootBlowParam.SootBlowingTimeDelay2)*10.0)+ wSootBlowingOnTime-UDINT_TO_INT( iSootBlowingCnt);
		ELSE
			iLeftTime :=REAL_TO_DINT(( stSootBlowParam.SootBlowingTimeDelay3)*10.0)+ wSootBlowingOnTime-UDINT_TO_INT( iSootBlowingCnt);
		END_IF;


		IF ( iSootBlowingCnt >  wSootBlowingOnTime) THEN
			 iSootBlowingState := iSootBlowingState+1;
			 iSootBlowingCnt:=0;
			iCntTimerInterrupt :=iCntTimerInterrupt+1;
		END_IF



	11: (*// valve close  *)

		 DO_3.Data :=0;
		 DO_4.Data :=0;
		 DO_5.Data :=0;
 	  
		IF ( bSootBlowingPDTState=0) THEN
			iLeftTime :=REAL_TO_DINT( (stSootBlowParam.SootBlowingTimeDelay2)*10.0)-UDINT_TO_INT( iSootBlowingCnt);
			IF ( iSootBlowingCnt >REAL_TO_UDINT( stSootBlowParam.SootBlowingTimeDelay2*10.0)) THEN
				iCntTimerInterrupt :=iCntTimerInterrupt+1;

				iSootBlowingVVno:=iSootBlowingVVno+1;
				
				IF (iSootBlowingVVno >= ( stSootBlowParam.SootBlowingSolVVCount)) THEN
					iSootBlowingVVno:=0;
				END_IF
				 iSootBlowingVVno:= iSootBlowingVVno ;
				 iSootBlowingState :=10;
				 iSootBlowingCnt:=0;
			END_IF

		ELSE
			iLeftTime :=REAL_TO_DINT( (stSootBlowParam.SootBlowingTimeDelay3)*10.0)-UDINT_TO_INT( iSootBlowingCnt);
			IF ( iSootBlowingCnt >REAL_TO_UDINT( stSootBlowParam.SootBlowingTimeDelay3*10.0)) THEN
				iCntTimerInterrupt :=iCntTimerInterrupt+1;

				iSootBlowingVVno:=iSootBlowingVVno+1;
				
				IF (iSootBlowingVVno >= ( stSootBlowParam.SootBlowingSolVVCount)) THEN
					iSootBlowingVVno:=0;
				END_IF
				 iSootBlowingVVno:= iSootBlowingVVno ;
				 iSootBlowingState :=10;
				 iSootBlowingCnt:=0;
			END_IF
	
		END_IF
 	
	30:	(* //  soot blowing stop  *)

		iSootBlowingVVno:=0;
		iLeftTime:=0;
		iStatusActive.Bits.SootBlowingActive:=0;
		 DO_3.Data :=0;
		 DO_4.Data :=0;
		 DO_5.Data :=0;

		 iSootBlowingState :=0;
		 iSootBlowingCnt:=0;
		iCntTimerInterrupt :=iCntTimerInterrupt+1;

		 bSootBlowing :=FALSE;
		IF ( hmiCmd.Bits.SootBlowing=1) THEN
			 hmiCmd.Bits.SootBlowing:=0;
		END_IF
END_CASE;

	IF (iLeftTime <= 0 OR iLeftTime >(stSootBlowParam.SootBlowingTimeDelay2)*20.0) THEN
		iLeftTime:=0;
	END_IF

	 iSootblowerDelayTime :=UDINT_TO_WORD(iLeftTime/ liTick100ms);

END_PROGRAM