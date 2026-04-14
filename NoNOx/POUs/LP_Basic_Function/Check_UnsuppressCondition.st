PROGRAM Check_UnsuppressCondition
VAR
	iTmp:WORD;
 (*ConvertBit:ConvertBit2Word;*)
	Emergencystop_value1:BOOL;
	Emergencystop_value2:BOOL;
	Emergencystop_value3:BOOL;
	UnsuppressedSupplyUreaInletPDS:UINT:=0;
	Unsuppressed_TDelay_SupplyUreaInletPDS: UINT:=10;
	UnsuppressedDosingUreaFlowmeter:UINT:=0;
	Unsuppressed_TDelay_DosingUreaFlowmeter: UINT:=60;
	UnsuppressedDosingAirOutletPT:UINT:=0;
	Unsuppressed_TDelay_DosingAirOutletPT: UINT:=5;
	UnsuppressedDosingUreaInletPT:UINT:=0;
	Unsuppressed_TDelay_DosingUreaInletPT: UINT:=15;
	diSupplyUreaInletPDS_ENA_SP:BOOL:=FALSE;
	UnsuppressedSupplyUreaOutletPT:UINT:=0;
	Unsuppressed_TDelay_SupplyUreaOutletPT: UINT:=60;

	cntReset_Alarm_Delay: UINT;
	SuppressedDosingUreaFlowmeter: UINT;
	suppressed_TDelay_DosingAirOutletPT: UINT;
	chamber_suppress_delay: UINT;
	suppressed_TDelay_SupplyUreaInletPDS: UINT;
	suppressedDosingUreaInletPT: UINT;
	Delay_chamberPDT: UINT;
	chamber_temp_suppress_delay: UINT;
	SUPPLY_ACTIVE:TON;
	SUPPLY_ACTIVE2:TON;
	PT2S:TIME:=T#2S;
	PT60S:TIME:=T#60S;
	PT10S:TIME:=T#10S;
	countsupplyureaoutlet: UINT;
	UnsuppressedSupplyUreaOutletPT2: UINT;
	temp: UINT;
END_VAR
(* // no unSuppress sensor check  *)

	CMN.Supply_Urea_Inlet_PT.ENA_SP := 0;
	CMN.Supply_Urea_Temp.ENA_SP := 0;

(* // some condition unSuppress sensor check  *)
	IF ( stControlParam.Bits.SealingBlowerEnable) THEN
		IF ( MainStatus =  stSealing) AND (blower.iRunning=1) AND ( LP.ASV_Open.PV  =TRUE AND LP.ASV_Close.PV  =FALSE) THEN
				LP.RTV_PDT.ENA_SP:= 0;
		ELSE
			 LP.RTV_PDT.ENA_SP:= 1;
		END_IF
	ELSE
		IF (( MainStatus =  stSealing))  THEN
			IF ( iSealingState>=13) AND ( iSealingState< 30)  THEN
				 LP.RTV_PDT.ENA_SP:=0;
			ELSE
				LP.RTV_PDT.ENA_SP:= 1;
			END_IF
		ELSE
			LP.RTV_PDT.ENA_SP:= 1;
		END_IF
	END_IF


	IF ( LP.Engage_SCR.PV =1 AND LP.Engine_Running.PV =1) THEN
	(*IF ( LP.RTV_Feedback.PV >=5 ) THEN*)
		LP.Blower_Air_Inlet_PT.ENA_SP:= 0;
	ELSE
		LP.Blower_Air_Inlet_PT.ENA_SP:= 1;

	END_IF


	IF ( LP.Dosing_Running_AMS.PV =1)THEN
	  	LP.Dosing_Urea_Outlet_PT.ENA_SP:= 0;
		UnsuppressedDosingUreaFlowmeter:=UnsuppressedDosingUreaFlowmeter+1;
		IF( UnsuppressedDosingUreaFlowmeter>Unsuppressed_TDelay_DosingUreaFlowmeter*uMainTick)THEN
			LP.Dosing_Urea_Flowmeter.ENA_SP:= 0;
			UnsuppressedDosingUreaFlowmeter:= Unsuppressed_TDelay_DosingUreaFlowmeter*50+1;
		END_IF
		SuppressedDosingUreaFlowmeter:=0;
	ELSE
		SuppressedDosingUreaFlowmeter:=SuppressedDosingUreaFlowmeter +1;
		IF(SuppressedDosingUreaFlowmeter>10)THEN
			LP.Dosing_Urea_Flowmeter.ENA_SP:= 1;
		  	LP.Dosing_Urea_Outlet_PT.ENA_SP:= 1;
			SuppressedDosingUreaFlowmeter:=2*50+1;
		END_IF
		UnsuppressedDosingUreaFlowmeter:=0;
	END_IF


	IF ( LP.Dosing_Urea_Inlet_Sol_VV.VAL) THEN
			UnsuppressedDosingUreaInletPT:=UnsuppressedDosingUreaInletPT+1;
			IF(UnsuppressedDosingUreaInletPT>Unsuppressed_TDelay_DosingUreaInletPT*uMainTick)THEN
				LP.Dosing_Urea_Inlet_PT.ENA_SP :=0;
				UnsuppressedDosingUreaInletPT:= Unsuppressed_TDelay_DosingUreaInletPT*50+1;
			END_IF
			suppressedDosingUreaInletPT:=0;
	ELSE
		suppressedDosingUreaInletPT:=suppressedDosingUreaInletPT+1;
		IF(suppressedDosingUreaInletPT>5)THEN
			LP.Dosing_Urea_Inlet_PT.ENA_SP:=1;
			suppressedDosingUreaInletPT:=10;
		END_IF
		UnsuppressedDosingUreaInletPT:=0;
	END_IF;


	IF (  LP.Dosing_Air_Inlet_Sol_VV.VAL=1 ) THEN

		    LP.Dosing_Air_Inlet_PT.ENA_SP:= 0;
			UnsuppressedDosingAirOutletPT:=UnsuppressedDosingAirOutletPT+1;
			IF(UnsuppressedDosingAirOutletPT>Unsuppressed_TDelay_DosingAirOutletPT*uMainTick)THEN
			    LP.Dosing_Air_Outlet_PT.ENA_SP:= 0;
				UnsuppressedDosingAirOutletPT:= Unsuppressed_TDelay_DosingAirOutletPT*50+1;
			END_IF
		suppressed_TDelay_DosingAirOutletPT:=0;
	ELSE
		suppressed_TDelay_DosingAirOutletPT:=suppressed_TDelay_DosingAirOutletPT+1;
		(*IF(suppressed_TDelay_DosingAirOutletPT>3)THEN*)
			LP.Dosing_Air_Outlet_PT.ENA_SP:= 1;
		    LP.Dosing_Air_Inlet_PT.ENA_SP:= 1;
			suppressed_TDelay_DosingAirOutletPT:=10;
		(*END_IF*)
		    UnsuppressedDosingAirOutletPT:= 0;
	
	END_IF

	(* //  CON1: supply pump run and then 60sec*)
	IF(SupplyUnitRunning=1)THEN
		(*IF(UnsuppressedSupplyUreaInletPDS>2*uMainTick)THEN*)
			diSupplyUreaInletPDS_ENA_SP:=0;
		(*	END_IF*)
		suppressed_TDelay_SupplyUreaInletPDS:=0;
	ELSE
		suppressed_TDelay_SupplyUreaInletPDS:=suppressed_TDelay_SupplyUreaInletPDS+1;
		IF(suppressed_TDelay_SupplyUreaInletPDS>3)THEN
			diSupplyUreaInletPDS_ENA_SP:=1;
			suppressed_TDelay_SupplyUreaInletPDS:=4;
			UnsuppressedSupplyUreaInletPDS:=0;
		END_IF
	END_IF

	 IF (( SupplyStarter.iNo1SupplyPumpRunning=1) OR ( SupplyStarter.iNo2SupplyPumpRunning=1)) THEN
		UnsuppressedSupplyUreaOutletPT:=UnsuppressedSupplyUreaOutletPT+1;
		IF (UnsuppressedSupplyUreaOutletPT>Unsuppressed_TDelay_SupplyUreaOutletPT*uMainTick)THEN (*60sec unsuppress time*)
				CMN.Supply_Urea_Outlet_PT.ENA_SP := 0;
				UnsuppressedSupplyUreaOutletPT:=Unsuppressed_TDelay_SupplyUreaOutletPT*50+1;
		END_IF
	ELSIF(
		( SupplyStarter.iNo1SupplyPumpRunning=0 AND  SupplyStarter.iNo2SupplyPumpRunning=0)
		)THEN
		CMN.Supply_Urea_Outlet_PT.ENA_SP := 1;
		UnsuppressedSupplyUreaOutletPT:=0;
		countsupplyureaoutlet:=0;
		UnsuppressedSupplyUreaOutletPT2:=0;
	END_IF;

	IF(	CMN.Supply_Urea_Outlet_PT.LL=1)THEN
			UnsuppressedSupplyUreaOutletPT2:=0;
			countsupplyureaoutlet:=	countsupplyureaoutlet +1;
			IF( countsupplyureaoutlet >1 *uMainTick)THEN
				CMN.Supply_Urea_Outlet_PT.ENA_SP := 1;
				UnsuppressedSupplyUreaOutletPT:=0;
				countsupplyureaoutlet:= 1*50 +1;
			END_IF
	ELSE
		countsupplyureaoutlet:=0;

	END_IF;

	IF ( stControlParam.Bits.WithNOxSensor=1) THEN
		LP.Nox_Concentration.ENA_SF:=1;
	ELSE
		LP.Nox_Concentration.ENA_SF:=0;
	END_IF;

	
	(* IF (( MainStatus =  stVenting) OR ( MainStatus =  stSealing)) AND ( blower.iRunning =1) THEN*)
	 IF ( LP.Engage_SCR.PV =1  AND  LP.Reducing_Agent_Available.PV=1) THEN
(*	 IF(LP.SCR_Active.PV =1 AND
		LP.Engine_Load.PV>=25
		) THEN*)
			 LP.Chamber_PDT.ENA_SP:= 0;
			 LP.Chamber_PDT.SP_OPT:= 0;
			chamber_suppress_delay:=0;
	ELSE
		chamber_suppress_delay:=chamber_suppress_delay+1;
		IF(chamber_suppress_delay>5)THEN
			LP.Chamber_PDT.ENA_SP:= 1;
			LP.Chamber_PDT.SP_OPT:= 2;
			chamber_suppress_delay:=6;
		END_IF
	END_IF


	IF (LP.Dosing_Running_AMS.PV =1) THEN
		LP.Chamber_Inlet_Temp.ENA_SP:= 0;
		LP.Chamber_Inlet_Temp.SP_OPT:= 0;
		chamber_temp_suppress_delay:=0;
	ELSE
		chamber_temp_suppress_delay:=chamber_temp_suppress_delay+1;
		IF(chamber_temp_suppress_delay>5)THEN
			 LP.Chamber_Inlet_Temp.ENA_SP:= 1;
			 LP.Chamber_Inlet_Temp.SP_OPT:= 2;
			chamber_temp_suppress_delay:=6;
		END_IF
	END_IF

 	LP_UDC.Temp_For_Udc_Inlet_Mean.ENA_SP:=0;
	LP_UDC.Temp_For_Udc_Inlet_1.ENA_SP:=0;
	LP_UDC.Temp_For_Udc_Inlet_2.ENA_SP:=0;
	LP_UDC.Temp_For_Udc_Inlet_3.ENA_SP:=0;


	IF( bDosingUnitStop=1)THEN
		temp:= temp+1;
		IF(temp>10)THEN
			chamber_temp_suppress_delay:=0;
			chamber_suppress_delay:=0;
			countsupplyureaoutlet:=0;
			UnsuppressedSupplyUreaOutletPT:=0;
			suppressed_TDelay_SupplyUreaInletPDS:=0;
			suppressed_TDelay_DosingAirOutletPT:=0;
			suppressedDosingUreaInletPT:=0;
		END_IF
	ELSE
		temp:=0;
	END_IF
END_PROGRAM