PROGRAM CoolingFB_NO1
VAR
 	iLeftTime :UINT:= 0;

END_VAR


No1.iCoolingCnt:= No1.iCoolingCnt+1;
(* // 20msec  *)
CASE  No1.iCoolingState OF
	0:
	  No1.iCoolingState :=  No1.iCoolingState+1;
	  No1.iCoolingCnt:=0;
	  iLeftTime:=0;
	1:
		iLeftTime:=0;
		No1.sdtRemainTime:=CNT_TO_SDT(0);
(*		 LP.Dosing_Air_Inlet_Sol_VV.AV :=1;   *)
		No1.Dosing_Air_Sol_VV.AV :=1;
		IF ( No1.iCoolingCnt>  uliTick100ms) THEN
			  No1.iCoolingState :=  No1.iCoolingState+1;
			  No1.iCoolingCnt:=0;
		END_IF
	2:
		iLeftTime:=0;
(*	 // Dosing Purging Sol. V/V open 		 *)

		No1.Dosing_Purging_Sol_VV.AV :=1;

		IF ( No1.iCoolingCnt>  uliTick100ms) THEN
(*				// time delay  *)
			 No1.iCoolingState := No1.iCoolingState+1;
			 No1.iCoolingCnt:=0;
		END_IF
(*		// Cooling sequence *)
		No1.uiCoolingTime:=No1.GE_SET.stDosingReadyParamArr[6].VAL;
	3:
(*	// wait 300 sec for cooling    *)(* Modified at R2.50 *)

		 iLeftTime:= REAL_TO_UINT( No1.uiCoolingTime* uliTick100ms -No1.iCoolingCnt );
		 No1.PROCESS_SCR.iCoolingTime :=iLeftTime/10;
		No1.PROCESS_SCR.bCoolingTimeEnable :=1;
(*		IF ( No1.iCoolingCnt>  No1.GE_SET.stDosingReadyParamArr[6].VAL* uliTick100ms) THEN*)
		IF ( No1.iCoolingCnt>  No1.uiCoolingTime* uliTick100ms) THEN
		 	 No1.iCoolingState := No1.iCoolingState+1;
			 No1.iCoolingCnt:=0;
		END_IF

	4:
(*	// wait 300 sec for cooling *)
		(* iLeftTime:= REAL_TO_UINT( No1.GE_SET.stDosingReadyParamArr[7].VAL* uliTick100ms -No1.iCoolingCnt);*)
	     No1.PROCESS_SCR.iCoolingTime :=iLeftTime/10;
		 No1.PROCESS_SCR.bCoolingTimeEnable :=1;
		IF ( ( No1.iCoolingCnt)>  1* uliTick100ms) THEN
			 No1.iCoolingCnt:=0;
			 No1.CoolingActive:=1;
	 		 No1.PROCESS_SCR.bCooling :=1;
		END_IF

	30:
(*	//  Cooling stop  *)

	 	 No1.Dosing_Air_Sol_VV.AV :=0;
		 No1.Dosing_Purging_Sol_VV.AV :=0;
(*	 	//Dosing air inlet Sol. V/V Close *)
	 	 No1.PROCESS_SCR.bCoolingTimeEnable :=0;
(*		//time delay 3 sec 		 *)
		IF ( No1.iCoolingCnt>    uliTick100ms) THEN
			 No1.iCoolingState := No1.iCoolingState+1;
			 No1.iCoolingCnt:=0;

		END_IF
	31:
(*	// dosing purging sol. v/v open  *)

		No1.Dosing_Purging_Sol_VV.AV :=0;
		iLeftTime:=0;
(*		// time delay 240 sec *)
		IF ( No1.iCoolingCnt>  uliTick100ms) THEN
			 No1.iCoolingState :=0;
			 No1.iCoolingCnt :=0;
			 No1.CoolingRun :=0;

		END_IF

END_CASE

 	IF (iLeftTime <= 0 OR iLeftTime>No1.uiCoolingTime*uliTick100ms ) THEN
		iLeftTime:=0;
	END_IF

  	 No1.sdtRemainTime:=CNT_TO_SDT(iLeftTime);
(*	 *)

END_PROGRAM