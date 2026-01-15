PROGRAM Set_Law_Flag
VAR
	iTmp: UINT;
	count: UINT;
END_VAR
	count:= count+1;
	uiDosingLawFlag:=0;

	IF ( uiDosingLaw=0) THEN
		  uiDosingLaw:=6;
	END_IF

	FOR iTmp:=0 TO  ( uiDosingLaw-1) DO
		 uiDosingLawFlag:= PUTBIT( uiDosingLawFlag,iTmp,TRUE);
	END_FOR


	uiMassFlowLawFlag:=0;

	IF ( uiMassFlowLaw=0) THEN
		  uiMassFlowLaw:=6;
	END_IF

	FOR iTmp:=0 TO  ( uiMassFlowLaw-1) DO
		 uiMassFlowLawFlag:= PUTBIT( uiMassFlowLawFlag,iTmp,TRUE);
	END_FOR

	uiMassFlowLawOld:= uiMassFlowLaw;
	uiDosingLawOld:= uiDosingLaw;

END_PROGRAM