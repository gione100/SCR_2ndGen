FUNCTION Mio_GetValueDI : BOOL
VAR_INPUT
	CardId: DINT;
	Chan: DINT;
END_VAR
VAR
	retValue_DI 	: 	MIO_RETVALUE;
END_VAR
retValue_DI:=Mio_GetValue(CardId,Chan);
Mio_GetValueDI :=DINT_TO_BOOL(retValue_DI.Value);
END_FUNCTION