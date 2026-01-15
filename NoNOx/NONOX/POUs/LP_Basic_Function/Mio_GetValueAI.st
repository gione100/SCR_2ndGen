FUNCTION Mio_GetValueAI : DINT
VAR_INPUT
	CardId: DINT;
	Chan: DINT;
END_VAR

VAR
	retValue_AI 	: 	MIO_RETVALUE;
END_VAR
retValue_AI:=Mio_GetValue(CardId,Chan);
Mio_GetValueAI :=(retValue_AI.Value);
END_FUNCTION