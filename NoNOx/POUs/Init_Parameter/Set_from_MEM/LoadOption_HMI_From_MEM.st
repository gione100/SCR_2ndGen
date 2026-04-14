PROGRAM LoadOption_HMI_From_MEM
(* $Id: FirstLoadParam.pou 2018-02-12 $
$ Only run one time at program start process   $
Description: Initialize system parameters range and description *)
VAR

END_VAR

(*Setting>> PLC controller >> HMI*)


	 LP_SET.stHMIParam[1].VAL:= stHMIParam.Bits.option01 := stHMIParam.Data.0 ;
	 LP_SET.stHMIParam[2].VAL:= stHMIParam.Bits.option02 := stHMIParam.Data.1 ;
	 LP_SET.stHMIParam[3].VAL:= stHMIParam.Bits.option03 := stHMIParam.Data.2 ;
	 LP_SET.stHMIParam[4].VAL:= stHMIParam.Bits.option04 := stHMIParam.Data.3 ;
	 LP_SET.stHMIParam[5].VAL:= stHMIParam.Bits.option05 := stHMIParam.Data.4 ;
	 LP_SET.stHMIParam[6].VAL:= stHMIParam.Bits.option06 := stHMIParam.Data.5 ;
	 LP_SET.stHMIParam[7].VAL:= stHMIParam.Bits.option07 := stHMIParam.Data.6 ;
	 LP_SET.stHMIParam[8].VAL:= stHMIParam.Bits.option08 := stHMIParam.Data.7 ;
	 LP_SET.stHMIParam[9].VAL:= stHMIParam.Bits.option09 := stHMIParam.Data.8 ;
	 LP_SET.stHMIParam[10].VAL:= stHMIParam.Bits.option10 := stHMIParam.Data.9 ;
	 LP_SET.stHMIParam[11].VAL:= stHMIParam.Bits.option11 := stHMIParam.Data.10 ;
	 LP_SET.stHMIParam[12].VAL:= stHMIParam.Bits.option12 := stHMIParam.Data.11 ;
	 LP_SET.stHMIParam[13].VAL:= stHMIParam.Bits.option13 := stHMIParam.Data.12;
	 LP_SET.stHMIParam[14].VAL:= stHMIParam.Bits.option14 := stHMIParam.Data.13 ;
	 LP_SET.stHMIParam[15].VAL:= stHMIParam.Bits.option15 := stHMIParam.Data.14 ;
	 LP_SET.stHMIParam[16].VAL:= stHMIParam.Bits.option16 := stHMIParam.Data.15 ;
END_PROGRAM