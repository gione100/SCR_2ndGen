PROGRAM UreaTankInterlockProcess
VAR
	No1UreaTankLevelLowLow : TON;
	No2UreaTankLevelLowLow : TON;
	PT:TIME:=T#2S;
	No1UreaTankLevelLow: TON;
	No2UreaTankLevelLow: TON;
END_VAR

(*   //  Urea tank Interlock Check *)
(*    // urea tank is only one  *)
   IF (stControlParam.Bits.UreaTankNo2=0) THEN
	   IF ( ams.iNO1UreaTankLevelLowLow =0) THEN
		   IF ( CMN.Supply_Urea_Inlet_PT.LO=0) THEN
				 stInterface.Bits.UreaTankInterlockOkay :=1;
			ELSE
				 stInterface.Bits.UreaTankInterlockOkay :=0;
			END_IF;
	   ELSE
		    stInterface.Bits.UreaTankInterlockOkay :=0;

	   END_IF
	ELSE (*	// urea tank is 2 then *)
	   IF ( ams.iNO1UreaTankLevelLowLow =0) AND ( ams.iNO2UreaTankLevelLowLow =0) THEN
			IF ( CMN.Supply_Urea_Inlet_PT.LO=0) THEN
				 stInterface.Bits.UreaTankInterlockOkay :=1;
			ELSE
				 stInterface.Bits.UreaTankInterlockOkay :=0;
			END_IF;
	   ELSE
		    stInterface.Bits.UreaTankInterlockOkay :=0;
	   END_IF
	END_IF;	   
END_PROGRAM