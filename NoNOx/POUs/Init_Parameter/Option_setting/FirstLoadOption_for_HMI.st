PROGRAM FirstLoadOption_for_HMI
(* $Id: FirstLoadParam.pou 2018-02-12 $
$ Only run one time at program start process   $
Description: Initialize system parameters range and description *)
VAR

END_VAR

(*Setting>> PLC controller >> HMI *)

	LP_SET.stHMIParam[1].Name :='Moduler SCR system';
	LP_SET.stHMIParam[2].Name :='0: RTV PDT / 1: RSV PDT';
	LP_SET.stHMIParam[3].Name :='option 3';
	LP_SET.stHMIParam[4].Name :='option 4';
	LP_SET.stHMIParam[5].Name :='option 5';
	LP_SET.stHMIParam[6].Name :='option 6';
	LP_SET.stHMIParam[7].Name :='option 7';
	LP_SET.stHMIParam[8].Name :='option 8';
	LP_SET.stHMIParam[9].Name :='option 9';
	LP_SET.stHMIParam[10].Name :='option 10';
	LP_SET.stHMIParam[11].Name :='option 11';
	LP_SET.stHMIParam[12].Name :='option 12';
	LP_SET.stHMIParam[13].Name :='option 13';
	LP_SET.stHMIParam[14].Name :='option 14';
	LP_SET.stHMIParam[15].Name :='0: Test Panel/ 1: Test PLC';
	LP_SET.stHMIParam[16].Name :='Delivery DOne Enable';

	LP_SET.stHMIParam[1].EN :=1;
	LP_SET.stHMIParam[2].EN :=1;
	LP_SET.stHMIParam[3].EN :=1;
	LP_SET.stHMIParam[4].EN :=1;
	LP_SET.stHMIParam[5].EN :=1;
	LP_SET.stHMIParam[6].EN :=1;
	LP_SET.stHMIParam[7].EN :=1;
	LP_SET.stHMIParam[8].EN :=1;
	LP_SET.stHMIParam[9].EN :=1;
	LP_SET.stHMIParam[10].EN :=1;
	LP_SET.stHMIParam[11].EN :=1;
	LP_SET.stHMIParam[12].EN :=1;
	LP_SET.stHMIParam[13].EN :=1;
	LP_SET.stHMIParam[14].EN :=1;
	LP_SET.stHMIParam[15].EN :=1;
	LP_SET.stHMIParam[16].EN :=1;

	LP_SET.stHMIParam[1].VAL :=0; (*  1= with EGB*)
	LP_SET.stHMIParam[2].VAL :=0; (*   *)
	LP_SET.stHMIParam[3].VAL :=0; (*  1=NO2 urea storage tank used*)
	LP_SET.stHMIParam[4].VAL :=0; (*  1= No2 MGO pump used*)
	LP_SET.stHMIParam[5].VAL :=0; (*  1= Burner FO run signal pulse*)
	LP_SET.stHMIParam[6].VAL :=0; (*  1= RTV line seperated*)
	LP_SET.stHMIParam[7].VAL :=0; (*  1= Dosing manual mode*)
	LP_SET.stHMIParam[8].VAL :=0; (*  1= with nox sensor*)
	LP_SET.stHMIParam[9].VAL :=0; (*  1= ?*)
	LP_SET.stHMIParam[10].VAL :=0; (*  1= ?*)
	LP_SET.stHMIParam[11].VAL :=0; (*  1= Hils mode*)
	LP_SET.stHMIParam[12].VAL :=0; (*  1= Auto venting mode*)
	LP_SET.stHMIParam[13].VAL :=0; (*  1= Chamber Shutdown Delay Off *)
	LP_SET.stHMIParam[14].VAL :=0; (*  1= Sile mode*)
	LP_SET.stHMIParam[15].VAL :=0; (*  1= Blower continue run for sealing*)
	LP_SET.stHMIParam[16].VAL :=0; (*  1= ?*)
END_PROGRAM