PROGRAM ValveInitialProcess
VAR

END_VAR
 iValveInitialCnt:= iValveInitialCnt+1;
		CASE  iValveInitialState OF
		0: 	
			 EGB_BV.CmdPositionAuto :=100.0;
			 RBV.oValveCmdAuto := OPEN;
			IF ( ASV.iValveOpen) THEN
				 ASV.oValveCmdAuto:=0;
			END_IF

			IF ( iValveInitialCnt> 10* uliTick100ms) THEN
				 iValveInitialState:= iValveInitialState+1;
				 iValveInitialCnt:=0;
			END_IF
		1:
(*check EGB-BV open *)
			IF (stControlParam.Bits.WithEGB=1) THEN
				IF ( iValveInitialCnt> stOpTime.EGB_BV* uliTick100ms) THEN
	 					iValveInitialState:= iValveInitialState+1;
					 	iValveInitialCnt:=0;
				END_IF

(*				IF ( ABS( EGB_BV.iFeedbackPosition.rAIValue - EGB_BV.oSetPosition.rAOValue )<10.0) THEN *)
				IF ( ABS( LP.EGB_Feedback.PV - LP.EGB_Setpoint.PV)<10.0) THEN
						 iValveInitialState := iValveInitialState+1;
						 iValveInitialCnt:=0;
						 eventList3.Bits.EGB_BVFullOpen :=1;
				END_IF
			ELSE
				IF ( iValveInitialCnt> 1* uliTick100ms) THEN
					 iValveInitialState:= iValveInitialState+1;
					 iValveInitialCnt:=0;
				END_IF
			END_IF;
		2:
(*check RBV open *)
			IF ( iValveInitialCnt>  stOpTime.RBV* uliTick100ms) THEN
				(* iStatusActive.Bits.ExtVVReady :=0;*)
				 iValveInitialState :=  iValveInitialState+1; 
				 iValveInitialCnt:=0;
			END_IF

			IF ( DI_0.Bits.RBV_Open =1) THEN
				 iValveInitialState := iValveInitialState+1;
				 iValveInitialCnt:=0;
				 eventList3.Bits.RBVOpen :=1;
			END_IF
		3:
(*check ASV close *)
		 	IF (iValveInitialCnt>  stOpTime.ASV* uliTick100ms) THEN
				iValveInitialState :=  iValveInitialState+1;
				iValveInitialCnt:=0;
			END_IF

			IF (DI_0.Bits.ASV_Close =1) THEN
				iValveInitialState := iValveInitialState+1;
				iValveInitialCnt:=0;
				eventList3.Bits.ASVClose :=1;
			END_IF
		4:
(* Set BTV Close  *)
			BTV.oValveCmdAuto:= Close;
			IF ( iValveInitialCnt> 1* uliTick100ms) THEN
				 iValveInitialState := iValveInitialState+1;
				 iValveInitialCnt:=0;
			END_IF
		5:
(*Check BTV close*)
		 	IF (iValveInitialCnt>  stOpTime.BTV* uliTick100ms) THEN
				iValveInitialState :=  iValveInitialState+1;
				iValveInitialCnt:=0;
			END_IF

			IF (DI_0.Bits.BTV_Close =1) THEN
				iValveInitialState := iValveInitialState+1;
				iValveInitialCnt:=0;
				eventList3.Bits.ASVClose :=1;
			END_IF
		6:
(* Set EGB-SV Close  *)
			 EGB_SV.oValveCmdAuto :=Close;
			IF ( iValveInitialCnt> 1* uliTick100ms) THEN
				 iValveInitialState := iValveInitialState+1;
				 iValveInitialCnt:=0;
			END_IF

		7:
(* Check EGB-SV Close  *)
			IF ( stControlParam.Bits.WithEGB=1) THEN
				IF ( iValveInitialCnt>  stOpTime.EGB_SV* uliTick100ms) THEN  
 					 iValveInitialState := iValveInitialState+1;
					 iValveInitialCnt:=0;
				END_IF
				
				IF (  DI_0.Bits.EGB_SV_Close =1) THEN
					 EGB_SV.fValveStatus.Bits.OP_flag :=0;  
					 iValveInitialState := iValveInitialState+1;
					 iValveInitialCnt:=0;
					 eventList3.Bits.EGB_SVClose :=1;
				END_IF
			ELSE
				IF ( iValveInitialCnt> 1* uliTick100ms) THEN 
					 iValveInitialState:= iValveInitialState+1;			
					 iValveInitialCnt:=0;
				END_IF
			END_IF;	
 		8:
(*Set BSV Close  *)
			 BSV.CmdPositionAuto :=0.0;
			IF (iValveInitialCnt> 1* uliTick100ms) THEN
				iValveInitialState := iValveInitialState+1;
				iValveInitialCnt:=0;
			END_IF
		9:
(*Check BSV close*)
		 	IF ( iValveInitialCnt>  stOpTime.BSV* uliTick100ms) THEN
				  iValveInitialState:= iValveInitialState+1;
				 iValveInitialCnt:=0;
			END_IF
			
			IF ( ABS( LP.BSV_Feedback.PV - LP.BSV_Setpoint.PV )<10.0) THEN
					 iValveInitialState := iValveInitialState+1;
					 iValveInitialCnt:=0;
				 	 BSV.fValveStatus.Bits.OP_flag :=0;
			END_IF

		 10:
(*Set RSV Close  *)
			 RSV.oValveCmdAuto:= CLOSE;
			IF ( iValveInitialCnt> 1* uliTick100ms) THEN
				 iValveInitialState := iValveInitialState+1;
				 iValveInitialCnt:=0;
			END_IF
		11:
(*Check RSV Close  *)
			IF ( iValveInitialCnt>  stOpTime.RSV* uliTick100ms) THEN
				 iValveInitialState :=  iValveInitialState+1;
				 iValveInitialCnt:=0;
			END_IF

			IF (  DI_0.Bits.RSV_Close =1) THEN
				 iValveInitialState := iValveInitialState+1;
				 iValveInitialCnt:=0;
				 eventList3.Bits.RSVClose :=1;
				 RSV.fValveStatus.Bits.OP_flag:=0;
			END_IF
		12:
(*Set RTV 0%*)
 			 RTV.CmdPositionAuto :=0.0;
			 RTV.fValveStatus.Bits.OP_flag :=1;

			IF ( iValveInitialCnt> 1* uliTick100ms) THEN
				 iValveInitialState := iValveInitialState+1;
				 iValveInitialCnt:=0;
			END_IF
		13:
(*Check  RTV  *)
			IF ( iValveInitialCnt>  stOpTime.RTV* uliTick100ms) THEN
				 iValveInitialState :=0;
				 iValveInitialCnt:=0;
				 MainStatus := stPrepare_Ready;
				 fAutoValveRun:=0; 
 			END_IF

			IF ( ABS( LP.RTV_Feedback.PV - LP.RTV_Setpoint.PV )<10.0) THEN
				 iValveInitialState :=0;
				 iValveInitialCnt:=0;
				 MainStatus := stPrepare_Ready;  
				 fAutoValveRun:=0; 
 			END_IF
		END_CASE
END_PROGRAM