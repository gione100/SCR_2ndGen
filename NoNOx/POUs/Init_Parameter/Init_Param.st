 PROGRAM Init_Param
(* $Id: Init_Param.pou 2018-02-12 $
$ Only run one time at initial process   $
Description: Initialize program parameters *)
VAR
	counter: UINT;
	Real2TimeConv:HOURMIN2TIME;
	Time_TO_SDT:Time_TO_SDT_S;
	parameters : TCS_ARGINFO;  (* get software version inform.  *)
	btestmode:BOOL:=FALSE;
	bFirstRun:BOOL:=TRUE;
	check_test: INT;
END_VAR
	IF (stShipNo = 'SH909') THEN uiShipNo:=   0; END_IF
		   IF (stShipNo = 'S147') THEN uiShipNo:=   1; END_IF
		   IF (stShipNo = 'S2940') THEN uiShipNo:=   2; END_IF
		   IF (stShipNo = 'SH919') THEN uiShipNo:=   3; END_IF
		   IF (stShipNo = 'H3024') THEN uiShipNo:=   4; END_IF
		   IF (stShipNo = 'SH131010') THEN uiShipNo:=   5; END_IF
		   IF (stShipNo = 'SN2277') THEN uiShipNo:=   6; END_IF
		   (*IF (stShipNo = 'SHIP3024') THEN uiShipNo:=   10; END_IF*)
		   IF (stShipNo = 'H3097') THEN uiShipNo:=   11; END_IF
		   IF (stShipNo = 'DW2495') THEN uiShipNo:=   12; END_IF
		   IF (stShipNo = 'NTS0120809') THEN uiShipNo:=   13; END_IF

		IF(bFirstRun=TRUE)THEN
		(*AFter reboot , First load setting ///////////////////////////////////////////////////////////////////*)
		(*IO setting*)

			FirstLoadIOSettings_GE_1();
			FirstLoadIOSettings_GE_2();
			FirstLoadIOSettings_GE_3();
			FirstLoadIOSettings_GE_4();
			FirstLoadIOSettings_GE_CMN();
		(*option*)
			FirstLoadOption();
			FirstLoadOption_GE();
			FirstLoadOption_for_HMI();
		(*parameter*)
			First_Init_Param_LP();
			First_Init_Param_GE_NO1();
			First_Init_Param_GE_NO2();
			First_Init_Param_GE_NO3();
			First_Init_Param_GE_NO4();

			bFirstRun:=FALSE;

		END_IF

		IF(stSystemParam.Bits.EnableSetValueFirstTime=TRUE)THEN
			stSystemParam.Data.4:=stSystemParam.Bits.EnableSetValueFirstTime:=FALSE;
			datPump1RunningTime:= datDateNow-datDateNow;
			datPump2RunningTime:= datDateNow-datDateNow;
		(*no data in memory*)
		(*Set special point ///////////////////////////////////////////////////////////////////*)
		(*IO setting*)

		(*ship number indication 20191017 MJKIM*)
			IF (stShipNo = 'SH909') THEN uiShipNo:=   0; END_IF
		   IF (stShipNo = 'S147') THEN uiShipNo:=   1; END_IF
		   IF (stShipNo = 'S2940') THEN uiShipNo:=   2; END_IF
		   IF (stShipNo = 'SH919') THEN uiShipNo:=   3; END_IF
		   IF (stShipNo = 'H3024') THEN uiShipNo:=   4; END_IF
		   IF (stShipNo = 'SH131010') THEN uiShipNo:=   5; END_IF
		   IF (stShipNo = 'SN2277') THEN uiShipNo:=   6; END_IF
		   (*IF (stShipNo = 'SHIP3024') THEN uiShipNo:=   10; END_IF*)
		   IF (stShipNo = 'H3097') THEN uiShipNo:=   11; END_IF
		   IF (stShipNo = 'DW2495') THEN uiShipNo:=   12; END_IF
		   IF (stShipNo = 'NTS0120809') THEN uiShipNo:=   13; END_IF

			IF(uiShipNo=4)THEN
				LoadIOSettings_LP_3024();
			ELSIF(uiShipNo=5)THEN
				LoadIOSettings_LP_131010();
			ELSIF(uiShipNo=6)THEN
				LoadIOSettings_LP_2277();
			ELSIF(uiShipNo=11)THEN
				LoadIOSettings_LP_3097();
			ELSIF(uiShipNo=12)THEN
				LoadIOSettings_LP_DW2495();
			ELSIF(uiShipNo=13)THEN
				LoadIOSettings_LP_NTS();
			ELSIF(uiShipNo=100)THEN
				LoadIOSettings_LP();
			END_IF
		
		
		(*option*)
			IF(uiShipNo=4)THEN
				FirstLoadOption_for_3024();
			ELSIF(uiShipNo=5)THEN
				FirstLoadOption_for_131010();
			ELSIF(uiShipNo=6)THEN
				FirstLoadOption_for_2277();
			ELSIF(uiShipNo=11)THEN
				FirstLoadOption_for_3097();
			ELSIF(uiShipNo=12)THEN
				FirstLoadOption_for_DW2495();
			ELSIF(uiShipNo=13)THEN
				FirstLoadOption_for_NTS();
			ELSIF(uiShipNo=100)THEN
				FirstLoadOption();
			END_IF
		(*parameter*)
			First_Init_Param_LP();
			First_Init_Param_GE_NO1();
			First_Init_Param_GE_NO2();
			First_Init_Param_GE_NO3();
			First_Init_Param_GE_NO4();
		
			IF(uiShipNo=4)THEN
				Set_Param_LP_for_3024();
			ELSIF(uiShipNo=5)THEN
				Set_Param_LP_for_131010();
			ELSIF(uiShipNo=6)THEN
				Set_Param_LP_for_2277();
			ELSIF(uiShipNo=11)THEN
				Set_Param_LP_for_3097();
			ELSIF(uiShipNo=12)THEN
				Set_Param_LP_for_DW2495();
			ELSIF(uiShipNo=13)THEN
				Set_Param_LP_for_NTS();
			ELSIF(uiShipNo=100)THEN
				Set_Param_LP();
			END_IF
		
		(*save the values to the memory///////////////////////////////////////////////////////////////////*)
		(*option*)
			LoadOption();  (* load system option *)
			LoadOption_GE();
		(*parameter*)
			LoadParam_LP();		(* LP parameer setting*)
			LoadParam_GE_NO1();
			LoadParam_GE_NO2();
			LoadParam_GE_NO3();
			LoadParam_GE_NO4();
		
		ELSE (*memory load //////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////*)
		(*IO setting*)
			IF(uiShipNo=4)THEN
				LoadIOSettings_LP_3024();
			ELSIF(uiShipNo=5)THEN
				LoadIOSettings_LP_131010();
			ELSIF(uiShipNo=6)THEN
				LoadIOSettings_LP_2277();
			ELSIF(uiShipNo=11)THEN
				LoadIOSettings_LP_3097();
			ELSIF(uiShipNo=12)THEN
				LoadIOSettings_LP_DW2495();
			ELSIF(uiShipNo=13)THEN
				LoadIOSettings_LP_NTS();
			ELSE
				LoadIOSettings_LP();
			END_IF
		
			LoadIOSettings_GE_1();
			LoadIOSettings_GE_2();
			LoadIOSettings_GE_3();
			LoadIOSettings_GE_4();
			LoadIOSettings_GE_CMN();
		(*option*)
			LoadOption_From_MEM();
			LoadOption_GE_From_MEM();
			LoadOption_HMI_From_MEM();
		(*parameter*)
			(*IF(uiShipNo=4)THEN
				Set_Param_LP_for_3024();
			ELSIF(uiShipNo=11)THEN
				Set_Param_LP_for_3097();
			END_IF
			IF(bTestmode=TRUE)THEN (*for test time change*)
				Set_Param_LP_for_test();
			END_IF
			LoadParam_GE_NO1();
			LoadParam_GE_NO2();
			LoadParam_GE_NO3();
			LoadParam_GE_NO4();*)
			LoadParam_LP_From_MEM();		(* LP parameer setting*)
		
			LoadParam_GE_NO1_From_MEM();
			LoadParam_GE_NO2_From_MEM();
			LoadParam_GE_NO3_From_MEM();
			LoadParam_GE_NO4_From_MEM();
		END_IF
	Load_Internal_Param();

END_PROGRAM