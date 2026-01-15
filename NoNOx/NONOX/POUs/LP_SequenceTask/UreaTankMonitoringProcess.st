PROGRAM UreaTankMonitoringProcess
VAR
	No1UreaTankLevelLowLow : TON;
	No2UreaTankLevelLowLow : TON;
	PT:TIME:=T#2S;
	No1UreaTankLevelLow: TON;
	No2UreaTankLevelLow: TON;
END_VAR
(*   3-3 urea tank interlock process *)
(*   // check Urea tank LowLow *)
(*    // urea tank is only one  *)
	No1UreaTankLevelLowLow(IN:= ams.iNO1UreaTankLevelLowLow,PT:=PT);

	IF (No1UreaTankLevelLowLow.Q) THEN
		  al_CMN_SystemAlarm.Data.4:=  al_CMN_SystemAlarm.Bits.No1UreaTankLevelLoLo:=1;
	ELSE
		  al_CMN_SystemAlarm.Data.4:= al_CMN_SystemAlarm.Bits.No1UreaTankLevelLoLo:=0;
	END_IF

	No1UreaTankLevelLow(IN:= ams.iNO1UreaTankLevelLow,PT:=PT);

	IF (No1UreaTankLevelLow.Q) THEN
		  al_CMN_SystemAlarm.Data.6:=  al_CMN_SystemAlarm.Bits.No1UreaTankLevelLow:=1;
	ELSE
		  al_CMN_SystemAlarm.Data.6:= al_CMN_SystemAlarm.Bits.No1UreaTankLevelLow:=0;
	END_IF
(* //////////////////////////////////////////////////// *)
(* //  If Urea tank No 2 is used(SH909) *)
(* //////////////////////////////////////////////////// *)
	IF (stControlParam.Bits.UreaTankNo2=1) THEN

		No2UreaTankLevelLowLow(IN:= ams.iNO2UreaTankLevelLowLow,PT:=PT);

		IF (No2UreaTankLevelLowLow.Q) THEN
			  al_CMN_SystemAlarm.Data.5:=al_CMN_SystemAlarm.Bits.No2UreaTankLevelLoLo:=1;
		ELSE
			  al_CMN_SystemAlarm.Data.5:=al_CMN_SystemAlarm.Bits.No2UreaTankLevelLoLo:=0;
		END_IF

		No2UreaTankLevelLow(IN:= ams.iNO2UreaTankLevelLow,PT:=PT);
	
		IF (No2UreaTankLevelLow.Q) THEN
			  al_CMN_SystemAlarm.Data.7:=  al_CMN_SystemAlarm.Bits.No2UreaTankLevelLow:=1;
		ELSE
			  al_CMN_SystemAlarm.Data.7:= al_CMN_SystemAlarm.Bits.No2UreaTankLevelLow:=0;
		END_IF

	END_IF


END_PROGRAM