FUNCTION HAI_SiLS_VALUE : REAL
VAR_INPUT
	IN : AI_Typ;
	Val : REAL;
END_VAR

VAR
	rTmp : REAL;
END_VAR

	rTmp :=	MAX(MIN((IN.HV-IN.LV)*Val/100.0 , IN.HV), IN.LV);
		HAI_SiLS_VALUE := 0.0;
	(* Safety code is added for BUG Fix by YB.Kim at 2023.06.09. in the case of the not defiend AI value, HV and LV is 0, so zero divide is happened  *)
	IF ((IN.HV - IN.LV) <> 0) THEN	
(*		HAI_SiLS_VALUE := (rTmp -(IN.LV -(IN.HV-IN.LV)/4.0))*32767.0*16.0/((IN.HV-IN.LV)*20.0); *)
		HAI_SiLS_VALUE := (rTmp -(IN.LV -(IN.HV-IN.LV)/4.0))*65536.0*16.0/((IN.HV-IN.LV)*20.0);

	END_IF;	
END_FUNCTION