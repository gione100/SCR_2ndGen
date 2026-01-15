FUNCTION_BLOCK RPC_ResetMod
VAR_IN_OUT
	req			:	BOOL;
END_VAR
VAR_INPUT
	modName		:	STRING;
END_VAR
VAR_OUTPUT
	done		:	BOOL;
	busy		:	BOOL;
	error		:	BOOL;
	state		:	INT	:= 0;              (* Status *)
END_VAR
VAR
	fbConnect	:   SMI_Connect;       (* FB for connection handle *)
	fbCommand	:   SMI_Command;       (* FB for command *)
	CpuNb		:   DINT := 0;         (* local CPU *)
  	ProtVers	:   DWORD := 2;        (* protocol version *)
  	ConnId		:   DWORD;             (* Connection ID *)
END_VAR
VAR CONSTANT
	RPC_CMD			:	INT	:= 0;
	RPC_CON			:	INT	:= 1;
	RPC_WAITCON		:	INT	:= 2;
	RPC_RESET		:	INT	:= 3;
	RPC_WAITRESET	:	INT	:= 4;
	RPC_INIT		:	INT	:= 5;
	RPC_WAITINIT	:	INT	:= 6;
	RPC_RUN			:	INT	:= 7;
	RPC_DONE		:	INT	:= 8;
	RPC_ERR			:	INT	:= 255;
END_VAR
CASE state OF
	RPC_CMD		:	(* Wait for request *)
		IF req THEN
			state := state + 1;
			busy := TRUE;
			done := FALSE;
			error := FALSE;
		END_IF
		
	RPC_CON		:	(* Make connection *)
    	fbConnect.CpuNb := CpuNb;
    	fbConnect.MasterName := modName;
	    fbConnect.ProtVers := ProtVers;
	    fbConnect;
	    state := state + 1;
	    
	RPC_WAITCON	:	(* Wait for response of fbConnect*)
	    fbConnect;
	    IF fbConnect.Error THEN  (* in case of an error *)
	        state := 255;
	    END_IF
	    IF fbConnect.Done THEN   (* Status OK *)
	        state := state + 1;
	        ConnId := fbConnect.ConnId;
	    END_IF;
	    
	RPC_RESET	:	(* Send RESET to the module *)
		fbCommand.Req := TRUE;
    	fbCommand.ConnId := ConnId;
    	fbCommand.SmiFcnNumber := CMD_SMI_PROC_RESET;
    	fbCommand.ModuleName := modName;
    	fbCommand;
    	state := state + 1;
    	
    RPC_WAITRESET	:	(* Wait for reseting module *)
	    fbCommand.Req := FALSE;	
	    fbCommand;
  		IF fbCommand.Error THEN  (* in case of an error *)
        	state := 255;
    	END_IF
        IF fbCommand.State = 0 THEN  (* Status OK *)
        	state := state + 1;
    	END_IF
    	
	RPC_INIT	:		(* Send INIT to the module *)
		fbCommand.Req := TRUE;
    	fbCommand.ConnId := ConnId;
    	fbCommand.SmiFcnNumber := CMD_SMI_PROC_ENDOFINIT;
    	fbCommand.ModuleName := modName;
    	fbCommand;
    	state := state + 1;
    	
    RPC_WAITINIT:	(* Wait for INIT module *)
    	fbCommand.Req := FALSE;	
	    fbCommand;
  		IF fbCommand.Error THEN  (* in case of an error *)
        	state := 255;
    	END_IF
        IF fbCommand.State = 0 THEN  (* Status OK *)
        	state := state + 1;
    	END_IF
	RPC_RUN		:		(* Send RUN to the module *)
		fbCommand.Req := TRUE;
    	fbCommand.ConnId := ConnId;
    	fbCommand.SmiFcnNumber := CMD_SMI_PROC_RUN;
    	fbCommand.ModuleName := modName;
    	fbCommand;
    	state := state + 1;
    	
	RPC_DONE	:	
		state := 0;
		busy := FALSE;
		
	RPC_ERR		:	
		error := TRUE;
		busy := FALSE;
		done := FALSE;
		IF req THEN
			state := 0;
		END_IF
END_CASE

	req := FALSE;
END_FUNCTION_BLOCK