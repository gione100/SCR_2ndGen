FUNCTION_BLOCK POSVALVE_Update
VAR_INPUT
	inVV:POSVV;
END_VAR

VAR_OUTPUT
outVV:POSVV;
END_VAR

VAR

END_VAR
outVV :=inVV;

IF (inVV.fValveStatus.Bits.ManMode) THEN
	outVV.oSetPosition:=outVV.CmdPositionMan;
ELSE
	outVV.oSetPosition:=outVV.CmdPositionAuto;
	outVV.CmdPositionMan:=inVV.CmdPositionAuto;
END_IF;
END_FUNCTION_BLOCK