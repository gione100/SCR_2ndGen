(************************************************************************)
(* DESCRIPTION : This is the SCR SUPPLY Pump Status  PROGRAM			*)
(* 																		*)
(* Version 		: 0.1													*)
(* Autor		: C.G. Park												*)
(* Created 		: 2017.12.11											*)
(* Last Changes	: 2017.12.11											*)
(************************************************************************)
PROGRAM Data_Log
VAR
(* instances *)
	My_Datalogger		:	datlog_DataLogger;
	My_WriteData		:	datlog_WriteData;
	CopyDirToUSB		:	datalog_CopyDirToUSB;

	(* max logging variables *)
	MaxLoggingVars		:	INT		:=	100;

	(* commands *)
(*	DataLoggingTrigger	:	BOOL;	:=	TRUE;*)
(*	DataLoggerManEx		:	BOOL;			 *)
(*	bo_CopyDataToUsb	:	BOOL;			 *)

	(* Status *)
	DataLogger_Busy		:	BOOL;
	DataLogger_State	:	INT;
	DataLogger_ST		:	BOOL;
	DataLogger_DT		:	BOOL;
	DataLogger_ActDT	:	DT;

	dw_USBExportTimeS	:	DWORD;

	FileExzensionToCopy	:	STRING[3]	:=	'zip';
	DeleteCopyedFiles	:	BOOL;

	NbrFilesToCopy		:	UINT;					(* Number of files to copy to the FTP-Server *)
	NbrCopiedFiles		:	UINT;					(* Number of copyed files *)

(*	bo_ExportActive		:	BOOL;*)
	ExportProgress		:	REAL;
	
	 

END_VAR
(* FILL the datalogger structure with measure values *)
prg_LoggerData();

(* DataLogger *)
My_Datalogger (	Execute				:= g_DataLoggingTrigger,
				ManualExportStart	:= g_DataLoggerManEx,
				LoggingInterval		:= gLoggingInterval,
				NbrLoggingVars		:= MaxLoggingVars,
				stc_LogDat			:= g_stc_LogDataVal,
				stc_LogDatAr		:= g_stc_LogDatAr,
				DataLoggerState		=> DataLogger_State,
				FileSaveTrigg		=> ,
				ActTime				=> DataLogger_ActDT );

(* write the data to the csv file and create a zip file if we have an daychange *)
My_WriteData (	Execute					:= My_Datalogger.FileSaveTrigg,
				MaxSavedDayFiles		:= gMaxSavedDayFiles,
				MinimumFreeMediaSpace	:= gMinimumFreeMediaSpace,
				LoggerDataDirectory		:= gLoggerDataDirectory,
				LoggerDataFileName		:= gLoggerDataFileName,
				DataLoggerState			:= My_Datalogger.DataLoggerState,
				ActTime					:= My_Datalogger.ActTime,
				NbrOfDecimals			:= 3,
				DecimalCharacter		:= '.',
				NbrLoggingVars			:= MaxLoggingVars,
				Done					=> ,
				ExportActive			=> g_bo_ExportActive,
				ExportProgress			=> ExportProgress,
				Error					=> );


(* CPU-LED modification ( use it as status display ) *)
   datalog_CpuLedTask (	GreenLedOn			:= NOT g_bo_ExportActive,
						GreenLedBlink		:= g_bo_ExportActive,
						GreenLedBlink_ms	:= 100 );  
(* copy dir to USB *)
IF(g_bo_CopyDataToUsb AND NOT g_bo_ExportActive) THEN
	CopyDirToUSB (	Execute				:= g_bo_CopyDataToUsb AND NOT g_bo_ExportActive,
					SrcDir				:= gLoggerDataDirectory,
					DestDir				:= gDestDirectory,
					FileExtToCopy		:= FileExzensionToCopy,
					DeletecopiedFiles	:= DeleteCopyedFiles,
					Timeout_ms			:= 3000,
					NbrFilesToCopy		=> NbrFilesToCopy,
					NbrCopiedFiles		=> NbrCopiedFiles,
					DurationTimeS		=> dw_USBExportTimeS, 
					CDTU_State			=> ,
					Done				=> ,
					Error				=> );
END_IF

IF ( CopyDirToUSB.Done ) OR ( CopyDirToUSB.Error ) THEN
	(* Add Eventlog *)
	datalog_AddEvent ( EventText := 'I: Logfiles copied to USB device' );    
	g_bo_CopyDataToUsb := FALSE;
END_IF
END_PROGRAM