FUNCTION AIO_Limit : REAL
VAR_INPUT
	Input : DINT;
END_VAR

VAR
	Value : DINT;
END_VAR
IF (Input >= 65535) THEN
	Value := 65535;
ELSIF (Input <= 0) THEN
	Value := 0;
ELSE
	Value := Input;
END_IF

AIO_Limit := DWORD_TO_REAL(Value);
END_FUNCTION