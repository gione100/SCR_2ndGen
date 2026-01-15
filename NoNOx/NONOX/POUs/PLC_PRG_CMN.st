PROGRAM PLC_PRG_CMN
VAR

 iCnt: INT:=0;
(*  CheckIO: CheckIO_GE; *)
(*  flagFirstRun4Pump:BOOL:=1; *)
END_VAR
	iCnt:=iCnt+1;

	cardId3 := Mio_GetIdToCard(3);
	cardId4 := Mio_GetIdToCard(4);
	cardId5 := Mio_GetIdToCard(5);
	cardId6 := Mio_GetIdToCard(6);
	cardId7 := Mio_GetIdToCard(7);
	cardId8 := Mio_GetIdToCard(8);
	cardId9 := Mio_GetIdToCard(9);
	cardId10 := Mio_GetIdToCard(10);
	cardId11 := Mio_GetIdToCard(11);
	cardId12 := Mio_GetIdToCard(12);
	cardId13 := Mio_GetIdToCard(13);
	cardId14 := Mio_GetIdToCard(14);
	cardId15 := Mio_GetIdToCard(15);
	cardId16 := Mio_GetIdToCard(16);
	cardId17 := Mio_GetIdToCard(17);
	cardId18 := Mio_GetIdToCard(18);
	cardId19 := Mio_GetIdToCard(19);
	cardId20 := Mio_GetIdToCard(20);
	cardId21 := Mio_GetIdToCard(21);
	cardId22 := Mio_GetIdToCard(22);
	cardId23 := Mio_GetIdToCard(23);
	cardId24 := Mio_GetIdToCard(24);
	cardId25 := Mio_GetIdToCard(25);
	cardId26 := Mio_GetIdToCard(26);
	cardId27 := Mio_GetIdToCard(27);
	cardId28 := Mio_GetIdToCard(28);
	cardId29 := Mio_GetIdToCard(29);
	cardId30 := Mio_GetIdToCard(30);

	GetDIValue_CMN();
	GetAIValue_CMN();

(*  alarm status calculate  *)
    CheckSensorAlarm();
	CheckSensorAlarm_GE();


(*	SetAOValue_CMN(); *) (*	//Update AO Output value  *)
(*	SetDOValue_CMN(); *)
END_PROGRAM