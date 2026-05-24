Module: F:\DOS\MICROWEB\dev\lib\mTCP\TCPLIB\trace.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: trace_TEXT PARA USE16 0000010B bytes
0000                          void far Trace_beginTracing():
0000    53                        PUSH        BX 
0001    51                        PUSH        CX 
0002    52                        PUSH        DX 
0003    36 8B 16 00 00            MOV         DX,word ptr SS:__iobuf far * far Trace_Stream 
0008    36 8B 1E 02 00            MOV         BX,word ptr SS:__iobuf far * far Trace_Stream+0x2 
000D    8C D0                     MOV         AX,SS 
000F    39 C3                     CMP         BX,AX 
0011    75 17                     JNE         L$1 
0013    81 FA 24 00               CMP         DX,offset ___iob+0x24 
0017    75 11                     JNE         L$1 
0019    36 A1 00 00               MOV         AX,word ptr SS:char far * far Trace_LogFile 
001D    36 8B 16 02 00            MOV         DX,word ptr SS:char far * far Trace_LogFile+0x2 
0022    85 D2                     TEST        DX,DX 
0024    75 08                     JNE         L$2 
0026    85 C0                     TEST        AX,AX 
0028    75 04                     JNE         L$2 
002A                          L$1:
002A    5A                        POP         DX 
002B    59                        POP         CX 
002C    5B                        POP         BX 
002D    CB                        RETF        
002E                          L$2:
002E    BB 00 00                  MOV         BX,offset L$5 
0031    B9 00 00                  MOV         CX,trace_DATA1 
0034    9A 00 00 00 00            CALL        fopen_ 
0039    36 A3 00 00               MOV         word ptr SS:__iobuf far * far Trace_Stream,AX 
003D    36 89 16 02 00            MOV         word ptr SS:__iobuf far * far Trace_Stream+0x2,DX 
0042    85 D2                     TEST        DX,DX 
0044    75 E4                     JNE         L$1 
0046    85 C0                     TEST        AX,AX 
0048    75 E0                     JNE         L$1 
004A    36 C7 06 00 00 24 00      MOV         word ptr SS:__iobuf far * far Trace_Stream,offset ___iob+0x24 
0051    36 8C 16 02 00            MOV         word ptr SS:__iobuf far * far Trace_Stream+0x2,SS 
0056    5A                        POP         DX 
0057    59                        POP         CX 
0058    5B                        POP         BX 
0059    CB                        RETF        

Routine Size: 90 bytes,    Routine Base: trace_TEXT + 0000

005A                          void far Trace_endTracing():
005A    52                        PUSH        DX 
005B    36 A1 00 00               MOV         AX,word ptr SS:__iobuf far * far Trace_Stream 
005F    36 8B 16 02 00            MOV         DX,word ptr SS:__iobuf far * far Trace_Stream+0x2 
0064    9A 00 00 00 00            CALL        fclose_ 
0069    5A                        POP         DX 
006A    CB                        RETF        
006B    FC                        CLD         

Routine Size: 18 bytes,    Routine Base: trace_TEXT + 005A

006C                          void far Trace_tprintf( char far *, ... ):
006C    53                        PUSH        BX 
006D    51                        PUSH        CX 
006E    52                        PUSH        DX 
006F    55                        PUSH        BP 
0070    89 E5                     MOV         BP,SP 
0072    83 EC 0E                  SUB         SP,0x000e 
0075    8C D2                     MOV         DX,SS 
0077    8D 46 FC                  LEA         AX,-0x4[BP] 
007A    9A 00 00 00 00            CALL        _dos_gettime_ 
007F    8C D2                     MOV         DX,SS 
0081    8D 46 F2                  LEA         AX,-0xe[BP] 
0084    9A 00 00 00 00            CALL        _dos_getdate_ 
0089    36 A0 00 00               MOV         AL,byte ptr SS:char far Trace_Severity 
008D    30 E4                     XOR         AH,AH 
008F    50                        PUSH        AX 
0090    8A 46 FF                  MOV         AL,byte ptr -0x1[BP] 
0093    50                        PUSH        AX 
0094    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
0097    50                        PUSH        AX 
0098    8A 46 FD                  MOV         AL,byte ptr -0x3[BP] 
009B    50                        PUSH        AX 
009C    8A 46 FC                  MOV         AL,byte ptr -0x4[BP] 
009F    50                        PUSH        AX 
00A0    8A 46 F2                  MOV         AL,byte ptr -0xe[BP] 
00A3    50                        PUSH        AX 
00A4    8A 46 F3                  MOV         AL,byte ptr -0xd[BP] 
00A7    50                        PUSH        AX 
00A8    FF 76 F4                  PUSH        word ptr -0xc[BP] 
00AB    B8 00 00                  MOV         AX,trace_DATA1 
00AE    50                        PUSH        AX 
00AF    B8 03 00                  MOV         AX,offset L$6 
00B2    50                        PUSH        AX 
00B3    36 FF 36 02 00            PUSH        word ptr SS:__iobuf far * far Trace_Stream+0x2 
00B8    36 FF 36 00 00            PUSH        word ptr SS:__iobuf far * far Trace_Stream 
00BD    9A 00 00 00 00            CALL        fprintf_ 
00C2    83 C4 18                  ADD         SP,0x0018 
00C5    8D 56 10                  LEA         DX,0x10[BP] 
00C8    89 56 F8                  MOV         word ptr -0x8[BP],DX 
00CB    8C 56 FA                  MOV         word ptr -0x6[BP],SS 
00CE    8D 56 F8                  LEA         DX,-0x8[BP] 
00D1    16                        PUSH        SS 
00D2    52                        PUSH        DX 
00D3    36 A1 00 00               MOV         AX,word ptr SS:__iobuf far * far Trace_Stream 
00D7    36 8B 16 02 00            MOV         DX,word ptr SS:__iobuf far * far Trace_Stream+0x2 
00DC    8B 5E 0C                  MOV         BX,word ptr 0xc[BP] 
00DF    8B 4E 0E                  MOV         CX,word ptr 0xe[BP] 
00E2    9A 00 00 00 00            CALL        vfprintf_ 
00E7    31 C0                     XOR         AX,AX 
00E9    89 46 F8                  MOV         word ptr -0x8[BP],AX 
00EC    89 46 FA                  MOV         word ptr -0x6[BP],AX 
00EF    36 F6 06 01 00 80         TEST        byte ptr SS:short unsigned far Trace_Debugging+0x1,0x80 
00F5    75 0D                     JNE         L$4 
00F7                          L$3:
00F7    36 C6 06 00 00 20         MOV         byte ptr SS:char far Trace_Severity,0x20 
00FD    89 EC                     MOV         SP,BP 
00FF    5D                        POP         BP 
0100    5A                        POP         DX 
0101    59                        POP         CX 
0102    5B                        POP         BX 
0103    CB                        RETF        
0104                          L$4:
0104    9A 00 00 00 00            CALL        flushall_ 
0109    EB EC                     JMP         L$3 

Routine Size: 159 bytes,    Routine Base: trace_TEXT + 006C

No disassembly errors

List of external references

SYMBOL
-------
___iob			0015 004F 
__iobuf far * far Trace_Stream
			0006 000B 003B 0040 004D 0054 005D 0062 00B6 00BB 00D5 00DA 
_dos_getdate_		0085 
_dos_gettime_		007B 
char far * far Trace_LogFile
			001B 0020 
char far Trace_Severity	008B 00FA 
fclose_			0065 
flushall_		0105 
fopen_			0035 
fprintf_		00BE 
short unsigned far Trace_Debugging
			00F2 
vfprintf_		00E3 

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 BYTE USE16 00000000 bytes

Segment: _DATA WORD USE16 00000005 bytes
0000                          __iobuf far * far Trace_Stream:
0000    24 00 00 00                                     DD	___iob+0x24
0004                          char far Trace_Severity:
0004    20                                               

Segment: _BSS WORD USE16 00000006 bytes
0000                          short unsigned far Trace_Debugging:
0002                          char far * far Trace_LogFile:

BSS Size: 6 bytes

Segment: trace_DATA1 BYTE USE16 0000002A bytes
0000                          L$5:
0000    61 63 00                                        ac.
0003                          L$6:
0003    25 30 34 64 2D 25 30 32 64 2D 25 30 32 64 20 25 %04d-%02d-%02d %
0013    30 32 64 3A 25 30 32 64 3A 25 30 32 64 2E 25 30 02d:%02d:%02d.%0
0023    32 64 20 25 63 20 00                            2d %c .

List of public symbols

SYMBOL			SECTION			OFFSET
--------------------------------------------------------
__iobuf far * far Trace_Stream
			_DATA			00000000
char far * far Trace_LogFile
			_BSS			00000002
char far Trace_Severity	_DATA			00000004
short unsigned far Trace_Debugging
			_BSS			00000000
void far Trace_beginTracing()
			trace_TEXT		00000000
void far Trace_endTracing()
			trace_TEXT		0000005A
void far Trace_tprintf( char far *, ... )
			trace_TEXT		0000006C
