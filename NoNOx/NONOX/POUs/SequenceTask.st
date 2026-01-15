PROGRAM SequenceTask  (* 100ms task *)
VAR
	(*SequenceTaskGE_No1:SequenceTask_GE_FB;
	SequenceTaskGE_No2:SequenceTask_GE_FB;
	SequenceTaskGE_No3:SequenceTask_GE_FB;
	SequenceTaskGE_No4:SequenceTask_GE_FB;*)

	iSequenceCnt:UINT:=0;
	modbus_start_delay:UINT:=0;
END_VAR
	iSequenceCnt:=iSequenceCnt+1;
(*	SequenceTask_test(IN:=No1);*)
	(* Get Local Date and Time *)
	datDateNow := Util_RTC_GetDateAndTime(Util_DT_Mode_Local);

	(* Modbus Reset once at Program start for normal operation of MODBUS -->  *)
	modbus_start_delay:=modbus_start_delay+1;
	IF(modbus_start_delay>50)THEN
		MOD_Reset(req := start,	modName := 'MODBUS',done => ,error => ,	state =>);
		start :=0;
	END_IF

	HMIDownload();
	HMIDownload_GE_NO1();
	HMIDownload_GE_NO2();
	HMIDownload_GE_NO3();
	HMIDownload_GE_NO4();

	SequenceTask_CMN(); (* Common sequence *)

	SequenceTask_LP_SCR();  (* LP SCR *)



	IF(uiShipNo=11)THEN
		ModbusUpdate();
	ELSE
		ModbusUpdate_Read_only();
	END_IF


	IF (LP_SET.stSystemParam[3].VAL=1) THEN (* 1= G/E SCR is Enabled *)
		IF (LP_SET.stSystemParam[6].VAL=1) THEN (* 1= G/E SCR No1 is Enabled *)
			(*SequenceTaskGE_No1(IN:=No1);*)
			SequenceTaskGE_No1(IN:=No1);
		END_IF;

		IF (LP_SET.stSystemParam[7].VAL=1) THEN (* 1= G/E SCR No2 is Enabled *)
			SequenceTaskGE_No2(IN:=No2);
		END_IF;
		IF (LP_SET.stSystemParam[8].VAL=1) THEN (* 1= G/E SCR No3 is Enabled *)
			SequenceTaskGE_No3(IN:=No3);
		END_IF;

		IF (LP_SET.stSystemParam[9].VAL=1) THEN (* 1= G/E SCR No4 is Enabled *)
			SequenceTaskGE_No4(IN:=No4);
		END_IF;
		ModbusUpdateGE();
	END_IF;


END_PROGRAM