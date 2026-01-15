PROGRAM DI_Conversion_GE
(*  Program for DI conversion to update modbus *)
VAR
	alarm_pass: BOOL;
END_VAR
	DI_0_GE.Data := (( DI_0_Law_GE.Data AND NOT( DI_0_AutoFlag_GE.Data)) OR ( DI_0_ManSet_GE.Data AND  DI_0_AutoFlag_GE.Data) );
	DI_1_GE.Data := (( DI_1_Law_GE.Data AND NOT( DI_1_AutoFlag_GE.Data)) OR ( DI_1_ManSet_GE.Data AND  DI_1_AutoFlag_GE.Data));
	DI_2_GE.Data := (( DI_2_Law_GE.Data AND NOT( DI_2_AutoFlag_GE.Data)) OR ( DI_2_ManSet_GE.Data AND  DI_2_AutoFlag_GE.Data));
	DI_3_GE.Data := (( DI_3_Law_GE.Data AND NOT( DI_3_AutoFlag_GE.Data)) OR ( DI_3_ManSet_GE.Data AND  DI_3_AutoFlag_GE.Data));

	(*DI_0_GE.Bits.Engine_Running 			:=DI_0_GE.Data.0 ;
	DI_0_GE.Bits.SCR_Allowed_Start 			:=DI_0_GE.Data.1 ;
	DI_0_GE.Bits.SCR_Allowed_Stop 			:=DI_0_GE.Data.2;*)
	DI_0_GE.Bits.SCR_Remote_Mode 			:=DI_0_GE.Data.3;
	DI_0_GE.Bits.NOx_Common_Alarm 			:=DI_0_GE.Data.4;
	DI_0_GE.Bits.GE_Emcy_Stop_Cmd_Bridge 	:=DI_0_GE.Data.12;
	DI_0_GE.Bits.GE_Emcy_Stop_Cmd_ECR 		:=DI_0_GE.Data.13;
	DI_0_GE.Bits.GE_Emcy_Stop_Cmd_Panel 	:=DI_0_GE.Data.14;

(*	DI_1_GE.Bits.Engine_Running 			:=DI_1_GE.Data.0;
	DI_1_GE.Bits.SCR_Allowed_Start 			:=DI_1_GE.Data.1;
	DI_1_GE.Bits.SCR_Allowed_Stop 			:=DI_1_GE.Data.2;*)
	DI_1_GE.Bits.SCR_Remote_Mode 			:=DI_1_GE.Data.3;
	DI_1_GE.Bits.NOx_Common_Alarm 			:=DI_1_GE.Data.4;

	DI_1_GE.Bits.Reset_GE_Alarm 			:=DI_1_GE.Data.14;
	DI_1_GE.Bits.GE_Low_Sulfur_Fuel_Supplied:=DI_1_GE.Data.15;

(*	DI_2_GE.Bits.Engine_Running 			:=DI_2_GE.Data.0;
	DI_2_GE.Bits.SCR_Allowed_Start 			:=DI_2_GE.Data.1;
	DI_2_GE.Bits.SCR_Allowed_Stop 			:=DI_2_GE.Data.2;*)
	DI_2_GE.Bits.SCR_Remote_Mode 			:=DI_2_GE.Data.3;
	DI_2_GE.Bits.NOx_Common_Alarm 			:=DI_2_GE.Data.4;

(*	DI_3_GE.Bits.Engine_Running 			:=DI_3_GE.Data.0;
	DI_3_GE.Bits.SCR_Allowed_Start 			:=DI_3_GE.Data.1;
	DI_3_GE.Bits.SCR_Allowed_Stop 			:=DI_3_GE.Data.2;*)
	DI_3_GE.Bits.SCR_Remote_Mode 			:=DI_3_GE.Data.3;
	DI_3_GE.Bits.NOx_Common_Alarm			:=DI_3_GE.Data.4;

END_PROGRAM