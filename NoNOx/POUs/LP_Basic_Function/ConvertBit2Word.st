FUNCTION_BLOCK ConvertBit2Word
VAR_IN_OUT
	in:SENSORALARM_UC;
END_VAR


VAR
	iCnt:INT;
END_VAR
iCnt:=iCnt+1;



in.Data.0 :=in.Bits.bits[1];
in.Data.1 :=in.Bits.bits[2];
in.Data.2 :=in.Bits.bits[3];
in.Data.3 :=in.Bits.bits[4];
in.Data.4 :=in.Bits.bits[5];
in.Data.5 :=in.Bits.bits[6];
in.Data.6 :=in.Bits.bits[7];
in.Data.7 :=in.Bits.bits[8];
in.Data.8 :=in.Bits.bits[9];
in.Data.9 :=in.Bits.bits[10];
in.Data.10 :=in.Bits.bits[11];
in.Data.11 :=in.Bits.bits[12];
in.Data.12 :=in.Bits.bits[13];
in.Data.13 :=in.Bits.bits[14];
in.Data.14 :=in.Bits.bits[15];
in.Data.15 :=in.Bits.bits[16];

  (*
out.Bit0 := in.0;
out.Bit1 := in.1;
out.Bit2 := in.2;
out.Bit3 := in.3;
out.Bit4 := in.4;
out.Bit5 := in.5;
out.Bit6 := in.6;
out.Bit7 := in.7;
out.Bit8 := in.8;
out.Bit9 := in.9;
out.Bit10 := in.10;
out.Bit11 := in.11;
out.Bit12 := in.12;
out.Bit13 := in.13;
out.Bit14 := in.14;
out.Bit15 := in.15;
*)
END_FUNCTION_BLOCK