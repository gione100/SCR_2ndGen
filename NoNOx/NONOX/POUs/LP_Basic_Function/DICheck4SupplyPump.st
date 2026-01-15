PROGRAM DICheck4SupplyPump
VAR
   (* No1StartCheck:DI_Check;
	No2StartCheck:DI_Check;  
	No1StopCheck:DI_Check;
	No2StopCheck:DI_Check;  *)
	No1RemoteCheck:DI_Check;
	No2RemoteCheck:DI_Check;
	No1AbnormalCheck:DI_Check;
	No2AbnormalCheck:DI_Check;
	No1RunningCheck:DI_Check;
	No2RunningCheck:DI_Check;
(*	No1StartCmdCheck:DI_Check;
	No2StartCmdCheck:DI_Check;
	No1StopCmdCheck:DI_Check;
	No2StopCmdCheck:DI_Check;
*)	Engage_SCR_Check:DI_Check;
	ReducingAgentAllowed_Check:DI_Check;
END_VAR
No1RemoteCheck(iIn:= DI_1.Bits.No1SupplyPumpRemote,iDelay:=1,oOut=> SupplyStarter.iNo1SupplyPumpRemote);
No2RemoteCheck(iIn:= DI_1.Bits.No2SupplyPumpRemote,iDelay:=1,oOut=> SupplyStarter.iNo2SupplyPumpRemote);
No1AbnormalCheck(iIn:=NOT( DI_1.Bits.No1SupplyPumpAbnormal),iDelay:=2,oOut=> SupplyStarter.iNo1SupplyPumpAbnormal);
No2AbnormalCheck(iIn:=NOT( DI_1.Bits.No2SupplyPumpAbnormal),iDelay:=2,oOut=> SupplyStarter.iNo2SupplyPumpAbnormal);
No1RunningCheck(iIn:= DI_1.Bits.No1SupplyPumpRunning,iDelay:=1,oOut=> SupplyStarter.iNo1SupplyPumpRunning);
No2RunningCheck(iIn:= DI_1.Bits.No2SupplyPumpRunning,iDelay:=1,oOut=> SupplyStarter.iNo2SupplyPumpRunning);

Engage_SCR_Check(iIn:= DI_0.Bits.EngageSCR, iDelay:=1,oOut=> ercs.iEngageSCR);
ReducingAgentAllowed_Check(iIn:= DI_0.Bits.ReducingAgentAllowed,iDelay:=1,oOut=>ercs.iReducingAgentAllowed);

END_PROGRAM