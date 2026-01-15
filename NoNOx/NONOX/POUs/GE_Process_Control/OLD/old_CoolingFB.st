FUNCTION_BLOCK old_CoolingFB
VAR_IN_OUT
	IN:GE_Typ;
END_VAR


VAR
 iLeftTime :INT:= 0;
END_VAR
IN.iCoolingCnt:= IN.iCoolingCnt+1;
(* // 20msec  *)
CASE  IN.iCoolingState OF
	0:
	  IN.iCoolingState :=  IN.iCoolingState+1;
	  IN.iCoolingCnt:=0;
	  iLeftTime:=0;
	1:
		iLeftTime:=0;
		IN.sdtRemainTime:=CNT_TO_SDT(0);
(*		 LP.Dosing_Air_Inlet_Sol_VV.AV :=1;   *)
		IN.Dosing_Air_Sol_VV.AV :=1;
		IF ( IN.iCoolingCnt>  uliTick100ms) THEN
			  IN.iCoolingState :=  IN.iCoolingState+1;
			  IN.iCoolingCnt:=0;
		END_IF
	2:
		iLeftTime:=0;
(*	 // Dosing Purging Sol. V/V open 		 *)
(*			 LP.Dosing_Purging_Sol_VV.AV :=1; *)
		IN.Dosing_Purging_Sol_VV.AV :=1;

		IF ( IN.iCoolingCnt>  uliTick100ms) THEN  
(*				// time delay  *)
			 IN.iCoolingState := IN.iCoolingState+1;
			 IN.iCoolingCnt:=0;
		END_IF
(*		// Cooling sequence *)
	3:
(*	// wait 300 sec for cooling    *)(* Modified at R2.50 *)

		 iLeftTime:= REAL_TO_UINT( (IN.GE_SET.stDosingReadyParamArr[7].VAL+IN.GE_SET.stDosingReadyParamArr[6].VAL)* uliTick100ms -IN.iCoolingCnt );
		 IN.PROCESS_SCR.iCoolingTime :=iLeftTime/10;
		IN.PROCESS_SCR.bCoolingTimeEnable :=1;
		IF ( IN.iCoolingCnt>  IN.GE_SET.stDosingReadyParamArr[6].VAL* uliTick100ms) THEN
		 	 IN.iCoolingState := IN.iCoolingState+1;
			 IN.iCoolingCnt:=0;
		END_IF

	4:
(*	// wait 300 sec for cooling *)
		 iLeftTime:= REAL_TO_UINT( IN.GE_SET.stDosingReadyParamArr[7].VAL* uliTick100ms -IN.iCoolingCnt);
	     IN.PROCESS_SCR.iCoolingTime :=iLeftTime/10;
		 IN.PROCESS_SCR.bCoolingTimeEnable :=1;
		IF ( ( IN.iCoolingCnt)>  IN.GE_SET.stDosingReadyParamArr[7].VAL* uliTick100ms) THEN
			 IN.iCoolingCnt:=0;
			 IN.CoolingActive:=1;
	 		 IN.PROCESS_SCR.bCooling :=1;
		END_IF

	30:
(*	//  Cooling stop  *)

	 	 IN.Dosing_Air_Sol_VV.AV :=0;
		 IN.Dosing_Purging_Sol_VV.AV :=0;
(*	 	//Dosing air inlet Sol. V/V Close *)
	 	 IN.PROCESS_SCR.bCoolingTimeEnable :=0;
(*		//time delay 3 sec 		 *)
		IF ( IN.iCoolingCnt>    uliTick100ms) THEN
			 IN.iCoolingState := IN.iCoolingState+1;
			 IN.iCoolingCnt:=0;

		END_IF
	31:
(*	// dosing purging sol. v/v open  *)
(*		 LP.Dosing_Purging_Sol_VV.AV :=0; *)
		IN.Dosing_Purging_Sol_VV.AV :=0;
		iLeftTime:=0;
(*		// time delay 240 sec *)
		IF ( IN.iCoolingCnt>  uliTick100ms) THEN
			 IN.iCoolingState :=0;
			 IN.iCoolingCnt :=0;
			 IN.CoolingRun :=0;

		END_IF

END_CASE

 	IF (iLeftTime <= 0) THEN
		iLeftTime:=0;
	END_IF

  	 IN.sdtRemainTime:=CNT_TO_SDT(iLeftTime);
(*	 *)

END_FUNCTION_BLOCK