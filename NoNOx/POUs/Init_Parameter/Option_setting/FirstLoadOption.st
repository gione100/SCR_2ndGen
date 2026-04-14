PROGRAM FirstLoadOption
(* $Id: FirstLoadParam.pou 2018-02-12 $
$ Only run one time at program start process   $
Description: Initialize system parameters range and description *)
VAR

END_VAR
	(*Setting>controller>system parameter LP and HP*)
(*Setting>> PLC controller >> system*)
	LP_SET.stSystemParam[1].Name :='M/E SCR Enable';
	LP_SET.stSystemParam[2].Name :='-';
	LP_SET.stSystemParam[3].Name :='G/E SCR Enable';
	LP_SET.stSystemParam[4].Name :='Set value First time';
	LP_SET.stSystemParam[5].Name :='-';
	LP_SET.stSystemParam[6].Name :='G/E SCR No. 1';
	LP_SET.stSystemParam[7].Name :='G/E SCR No. 2';
	LP_SET.stSystemParam[8].Name :='G/E SCR No. 3';
	LP_SET.stSystemParam[9].Name :='G/E SCR No. 4';
	LP_SET.stSystemParam[10].Name :='-';
	LP_SET.stSystemParam[11].Name :='-';
	LP_SET.stSystemParam[12].Name :='Factory Test Mode';		(* gabi 1017 *)
	LP_SET.stSystemParam[13].Name :='-';
	LP_SET.stSystemParam[14].Name :='-';
	LP_SET.stSystemParam[15].Name :='-';
	LP_SET.stSystemParam[16].Name :='-';

	LP_SET.stSystemParam[1].EN :=1; (*  1= Enable M/E SCR, 0=Disable M/E SCR*)
	LP_SET.stSystemParam[2].EN :=1; (*  1= HP SCR, 0= LP SCR *)
	LP_SET.stSystemParam[3].EN :=1; (*  1= Enable G/E SCR, 0=Disable G/E SCR*)
	LP_SET.stSystemParam[4].EN :=1; (*  1= Enable Set value First time, 0=Disable Set value First time, call data from memory*)
	LP_SET.stSystemParam[5].EN :=1; (*  1= XFD Fan enable, blower remove*)
	LP_SET.stSystemParam[6].EN :=1; (*  1= Enable G/E SCR, 0=Disable G/E SCR*)
	LP_SET.stSystemParam[7].EN :=1; (*  1= Enable G/E SCR, 0=Disable G/E SCR*)
	LP_SET.stSystemParam[8].EN :=1; (*  1= Enable G/E SCR, 0=Disable G/E SCR*)
	LP_SET.stSystemParam[9].EN :=1; (*  1= Enable G/E SCR, 0=Disable G/E SCR*)
	LP_SET.stSystemParam[10].EN :=1; (*  1= Enable G/E SCR, 0=Disable G/E SCR*)
	LP_SET.stSystemParam[11].EN :=1; (*  1= Enable G/E SCR, 0=Disable G/E SCR*)
	LP_SET.stSystemParam[12].EN :=1; (*  1= Enable G/E SCR, 0=Disable G/E SCR*)
	LP_SET.stSystemParam[13].EN :=1; (*  1= Enable Transfer, 0=Disable Transfer*)
	LP_SET.stSystemParam[14].EN :=1; (*  1= Enable Bypass VV, 0=Disable Bypass VV*)
	LP_SET.stSystemParam[15].EN :=1; (*  1= Enable Burner control, 0=Disable Burner control*)
	LP_SET.stSystemParam[16].EN :=1; (*  1= Plazma Burner, 0=Duct Burner*)

	LP_SET.stSystemParam[1].VAL :=1; (*  1= Enable M/E SCR, 0=Disable M/E SCR*)
	LP_SET.stSystemParam[2].VAL :=0; (*  1= HP SCR, 0= LP SCR *)
	LP_SET.stSystemParam[3].VAL :=0; (*  1= Enable G/E SCR, 0=Disable G/E SCR*)
	LP_SET.stSystemParam[4].VAL :=0; (*  1= Enable Set value First time, 0=Disable Set value First time, call data from memory*)
	LP_SET.stSystemParam[5].VAL :=0; (*  1= XFD Fan enable, blower remove*)
	LP_SET.stSystemParam[6].VAL :=0; (*  1= Enable G/E SCR, 0=Disable G/E SCR*)
	LP_SET.stSystemParam[7].VAL :=0; (*  1= Enable G/E SCR, 0=Disable G/E SCR*)
	LP_SET.stSystemParam[8].VAL :=0; (*  1= Enable G/E SCR, 0=Disable G/E SCR*)
	LP_SET.stSystemParam[9].VAL :=0; (*  1= Enable G/E SCR, 0=Disable G/E SCR*)
	LP_SET.stSystemParam[10].VAL :=0; (*  1= Enable G/E SCR, 0=Disable G/E SCR*)
	LP_SET.stSystemParam[11].VAL :=0; (*  1= Enable G/E SCR, 0=Disable G/E SCR*)
	LP_SET.stSystemParam[12].VAL :=0; (*  1= Enable G/E SCR, 0=Disable G/E SCR*)
	LP_SET.stSystemParam[13].VAL :=0; (*  1= Enable Transfer, 0=Disable Transfer*)
	LP_SET.stSystemParam[14].VAL :=0; (*  1= Enable Bypass VV, 0=Disable Bypass VV*)
	LP_SET.stSystemParam[15].VAL :=0; (*  1= Enable Burner control, 0=Disable Burner control*)
	LP_SET.stSystemParam[16].VAL :=0; (*  1= Plazma Burner, 0=Duct Burner*)



(*Setting>> PLC controller >> Main engine*)
	LP_SET.stControlParam[1].Name :='With EGB(EWG)';
	LP_SET.stControlParam[2].Name :='-';
	LP_SET.stControlParam[3].Name :='-';
	LP_SET.stControlParam[4].Name :='-';
	LP_SET.stControlParam[5].Name :='Burner F.O Run Signal Pulse type';
	LP_SET.stControlParam[6].Name :='Separated RTV Line';
	LP_SET.stControlParam[7].Name :='Dosing Commissioning mode';
	LP_SET.stControlParam[8].Name :='With Nox Sensor';
	LP_SET.stControlParam[9].Name :='-';
	LP_SET.stControlParam[10].Name :='Burner FO Enable';
	LP_SET.stControlParam[11].Name :='-';
	LP_SET.stControlParam[12].Name :='Disable Venting Manual in Tier II';
	LP_SET.stControlParam[13].Name :='Chamber in/out Temp SD delay off';(*spare *)
	LP_SET.stControlParam[14].Name :='-';
	LP_SET.stControlParam[15].Name :='Blower continue run for sealing';
	LP_SET.stControlParam[16].Name :='-';

	LP_SET.stControlParam[1].EN :=1;
	LP_SET.stControlParam[2].EN :=1;
	LP_SET.stControlParam[3].EN :=1;
	LP_SET.stControlParam[4].EN :=1;
	LP_SET.stControlParam[5].EN :=1;
	LP_SET.stControlParam[6].EN :=1;
	LP_SET.stControlParam[7].EN :=1;
	LP_SET.stControlParam[8].EN :=1;
	LP_SET.stControlParam[9].EN :=1;
	LP_SET.stControlParam[10].EN :=1;
	LP_SET.stControlParam[11].EN :=1;
	LP_SET.stControlParam[12].EN :=1;
	LP_SET.stControlParam[13].EN :=1;
	LP_SET.stControlParam[14].EN :=1;
	LP_SET.stControlParam[15].EN :=1;
	LP_SET.stControlParam[16].EN :=1;

	LP_SET.stControlParam[1].VAL :=1; (*  1= with EGB*)
	LP_SET.stControlParam[2].VAL :=0; (*   *)
	LP_SET.stControlParam[3].VAL :=0; (*  1=NO2 urea storage tank used*)
	LP_SET.stControlParam[4].VAL :=0; (*  1= No2 MGO pump used*)
	LP_SET.stControlParam[5].VAL :=0; (*  1= Burner FO run signal pulse*)
	LP_SET.stControlParam[6].VAL :=0; (*  1= RTV line seperated*)
	LP_SET.stControlParam[7].VAL :=0; (*  1= Dosing manual mode*)
	LP_SET.stControlParam[8].VAL :=0; (*  1= with nox sensor*)
	LP_SET.stControlParam[9].VAL :=0; (*  1= ?*)
	LP_SET.stControlParam[10].VAL :=0; (*  1= ?*)
	LP_SET.stControlParam[11].VAL :=0; (*  1= Hils mode*)
	LP_SET.stControlParam[12].VAL :=0; (*  1= Auto venting mode*)
	LP_SET.stControlParam[13].VAL :=0; (*  1= Chamber Shutdown Delay Off *)
	LP_SET.stControlParam[14].VAL :=0; (*  1= Sile mode*)
	LP_SET.stControlParam[15].VAL :=0; (*  1= Blower continue run for sealing*)
	LP_SET.stControlParam[16].VAL :=0; (*  1= ?*)
END_PROGRAM