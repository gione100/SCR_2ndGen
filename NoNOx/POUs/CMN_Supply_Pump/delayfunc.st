PROGRAM delayfunc
VAR
	delaytime: INT:=0;
END_VAR
delaytime:=delaytime+1;

	IF (delaytime> 10*2) THEN
			delaytime:=0;
	 END_IF
END_PROGRAM