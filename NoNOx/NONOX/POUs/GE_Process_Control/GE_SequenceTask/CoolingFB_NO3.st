PROGRAM CoolingFB_NO3
VAR
 iLeftTime :INT:= 0;

END_VAR


No3.iCoolingCnt:= No3.iCoolingCnt+1;
(* // 20msec  *)
CASE  No3.iCoolingState OF
	0:
	  No3.iCoolingState :=  No3.iCoolingState+1;
	  No3.iCoolingCnt:=0;
	  iLeftTime:=0;
	1:
		iLeftTime:=0;
		No3.sdtRemainTime:=CNT_TO_SDT(0);
(*		 LP.Dosing_Air_Inlet_Sol_VV.AV :=1;   *)
		No3.Dosing_Air_Sol_VV.AV :=1;
		IF ( No3.iCoolingCnt>  uliTick100ms) THEN
			  No3.iCoolingState :=  No3.iCoolingState+1;
			  No3.iCoolingCnt:=0;
		END_IF
	2:
		iLeftTime:=0;
(*	 // Dosing Purging Sol. V/V open 		 *)
(*			 LP.Dosing_Purging_Sol_VV.AV :=1; *)
		No3.Dosing_Purging_Sol_VV.AV :=1;

		IF ( No3.iCoolingCnt>  uliTick100ms) THEN  
(*				// time delay  *)
			 No3.iCoolingState := No3.iCoolingState+1;
			 No3.iCoolingCnt:=0;
		END_IF
(*		// Cooling sequence *)
		No3.uiCoolingTime:=No3.GE_SET.stDosingReadyParamArr[6].VAL;
	3:
(*	// wait 300 sec for cooling    *)(* Modified at R2.50 *)

		 iLeftTime:= REAL_TO_UINT( No3.uiCoolingTime* uliTick100ms -No3.iCoolingCnt );
		 No3.PROCESS_SCR.iCoolingTime :=iLeftTime/10;
		No3.PROCESS_SCR.bCoolingTimeEnable :=1;
(*		IF ( No3.iCoolingCnt>  No3.GE_SET.stDosingReadyParamArr[6].VAL* uliTick100ms) THEN*)
		IF ( No3.iCoolingCnt>  No3.uiCoolingTime* uliTick100ms) THEN
		 	 No3.iCoolingState := No3.iCoolingState+1;
			 No3.iCoolingCnt:=0;
		END_IF

	4:
(*	// wait 300 sec for cooling *)
		(* iLeftTime:= REAL_TO_UINT( No3.GE_SET.stDosingReadyParamArr[7].VAL* uliTick100ms -No3.iCoolingCnt);*)
	     No3.PROCESS_SCR.iCoolingTime :=iLeftTime/10;
		 No3.PROCESS_SCR.bCoolingTimeEnable :=1;
		IF ( ( No3.iCoolingCnt)>  No3.GE_SET.stDosingReadyParamArr[7].VAL* uliTick100ms) THEN
			 No3.iCoolingCnt:=0;
			 No3.CoolingActive:=1;
	 		 No3.PROCESS_SCR.bCooling :=1;
		END_IF

	30:
(*	//  Cooling stop  *)

	 	 No3.Dosing_Air_Sol_VV.AV :=0;
		 No3.Dosing_Purging_Sol_VV.AV :=0;
(*	 	//Dosing air inlet Sol. V/V Close *)
	 	 No3.PROCESS_SCR.bCoolingTimeEnable :=0;
(*		//time delay 3 sec 		 *)
		IF ( No3.iCoolingCnt>    uliTick100ms) THEN
			 No3.iCoolingState := No3.iCoolingState+1;
			 No3.iCoolingCnt:=0;

		END_IF
	31:
(*	// dosing purging sol. v/v open  *)
(*		 LP.Dosing_Purging_Sol_VV.AV :=0; *)
		No3.Dosing_Purging_Sol_VV.AV :=0;
		iLeftTime:=0;
(*		// time delay 240 sec *)
		IF ( No3.iCoolingCnt>  uliTick100ms) THEN
			 No3.iCoolingState :=0;
			 No3.iCoolingCnt :=0;
			 No3.CoolingRun :=0;

		END_IF

END_CASE

 	IF (iLeftTime <= 0 OR iLeftTime>No3.uiCoolingTime*uliTick100ms ) THEN
		iLeftTime:=0;
	END_IF

  	 No3.sdtRemainTime:=CNT_TO_SDT(iLeftTime);
(*	 *)

END_PROGRAM