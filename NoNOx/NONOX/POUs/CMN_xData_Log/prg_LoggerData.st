(*****************************************************************************
 
	Typ:		Program 

	Name:		prg_LoggerData 

	Desc:		fill out the data structures		
 
****************************************************************************** 
	Copyright	: by Bachmann electronic GmbH, Austria 
	Built at	: 2015-01-13 
	Changed at	: 2015-01-13
*****************************************************************************)
PROGRAM prg_LoggerData
VAR
	bo_LoggerInit	:	BOOL;
	i				: INT;
END_VAR
IF ( NOT bo_LoggerInit ) THEN

	(* name of the variables *)

  	FOR i:=1 TO 100 DO
		g_st_LogDataNames[i]	:=	CONCAT('Value', INT_TO_STRING(i)) ;
	END_FOR

	(* init ready *)
	bo_LoggerInit := TRUE;
ELSE

	(* data for logger *)
	(* DI/ DO  *)
	g_stc_LogDataVal.LogDaten[1]:= modbusmap[100];
	g_stc_LogDataVal.LogDaten[2]:= modbusmap[101];

  (*	FOR i:=1 TO 99 DO
		g_stc_LogDataVal.LogDaten[i]	:=	modbusmap[99+i];
	END_FOR*)
(*
	g_stc_LogDataVal.LogDaten[21] := 21100;
  	FOR i:=22 TO 30 DO
		g_stc_LogDataVal.LogDaten[i]	:=	g_stc_LogDataVal.LogDaten[i-1] + 0.0001 ;
	END_FOR
*)

END_IF;
END_PROGRAM