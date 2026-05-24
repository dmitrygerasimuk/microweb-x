Module: F:\DOS\MICROWEB\dev\src\DOS\Hercules.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: Hercules_TEXT BYTE USE16 00000177 bytes
0000                          far HerculesDriver::HerculesDriver():
0000    53                        PUSH        BX 
0001    89 C3                     MOV         BX,AX 
0003    8E DA                     MOV         DS,DX 
0005    C7 47 14 04 00            MOV         word ptr 0x14[BX],offset void (far * const far __vftbl[])()+0x4 
000A    C7 47 16 00 00            MOV         word ptr 0x16[BX],seg void (far * const far __vftbl[])() 
000F    C7 07 D0 02               MOV         word ptr [BX],0x02d0 
0013    C7 47 02 5C 01            MOV         word ptr 0x2[BX],0x015c 
0018    5B                        POP         BX 
0019    CB                        RETF        

Routine Size: 26 bytes,    Routine Base: Hercules_TEXT + 0000

001A                          void far HerculesDriver::Init( VideoModeInfo far * ):
001A    56                        PUSH        SI 
001B    57                        PUSH        DI 
001C    55                        PUSH        BP 
001D    89 E5                     MOV         BP,SP 
001F    50                        PUSH        AX 
0020    50                        PUSH        AX 
0021    89 C6                     MOV         SI,AX 
0023    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0026    8E DA                     MOV         DS,DX 
0028    89 5C 10                  MOV         word ptr 0x10[SI],BX 
002B    89 4C 12                  MOV         word ptr 0x12[SI],CX 
002E    0E                        PUSH        CS 
002F    E8 00 00                  CALL        void far HerculesDriver::SetGraphicsMode() 
0032    BB 00 00                  MOV         BX,offset L$7 
0035    B9 00 00                  MOV         CX,Hercules_DATA2 
0038    B8 00 00                  MOV         AX,offset DataPack far Assets 
003B    8C D2                     MOV         DX,SS 
003D    9A 00 00 00 00            CALL        bool far DataPack::Load( char const far * ) 
0042    B8 42 00                  MOV         AX,0x0042 
0045    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
004A    85 D2                     TEST        DX,DX 
004C    75 04                     JNE         L$1 
004E    85 C0                     TEST        AX,AX 
0050    74 0D                     JE          L$2 
0052                          L$1:
0052    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0055    8B 4C 02                  MOV         CX,word ptr 0x2[SI] 
0058    8B 1C                     MOV         BX,word ptr [SI] 
005A    9A 00 00 00 00            CALL        far DrawSurface_1BPP::DrawSurface_1BPP( int, int ) 
005F                          L$2:
005F    89 C3                     MOV         BX,AX 
0061    8E DA                     MOV         DS,DX 
0063    C7 46 FC 00 00            MOV         word ptr -0x4[BP],0x0000 
0068    EB 5D                     JMP         L$4 
006A                          L$3:
006A    99                        CWD         
006B    B1 02                     MOV         CL,0x02 
006D    D3 E2                     SHL         DX,CL 
006F    1B C2                     SBB         AX,DX 
0071    D3 F8                     SAR         AX,CL 
0073    BA 5A 00                  MOV         DX,0x005a 
0076    F7 EA                     IMUL        DX 
0078    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
007B    D1 E2                     SHL         DX,0x01 
007D    D1 E2                     SHL         DX,0x01 
007F    C4 3F                     LES         DI,dword ptr [BX] 
0081    01 D7                     ADD         DI,DX 
0083    26 89 05                  MOV         word ptr ES:[DI],AX 
0086    26 C7 45 02 00 B0         MOV         word ptr ES:0x2[DI],0xb000 
008C    89 C1                     MOV         CX,AX 
008E    80 C5 20                  ADD         CH,0x20 
0091    C4 3F                     LES         DI,dword ptr [BX] 
0093    01 D7                     ADD         DI,DX 
0095    26 89 4D 04               MOV         word ptr ES:0x4[DI],CX 
0099    26 C7 45 06 00 B0         MOV         word ptr ES:0x6[DI],0xb000 
009F    89 C1                     MOV         CX,AX 
00A1    80 C5 40                  ADD         CH,0x40 
00A4    C4 3F                     LES         DI,dword ptr [BX] 
00A6    01 D7                     ADD         DI,DX 
00A8    26 89 4D 08               MOV         word ptr ES:0x8[DI],CX 
00AC    26 C7 45 0A 00 B0         MOV         word ptr ES:0xa[DI],0xb000 
00B2    80 C4 60                  ADD         AH,0x60 
00B5    C4 3F                     LES         DI,dword ptr [BX] 
00B7    01 D7                     ADD         DI,DX 
00B9    26 89 45 0C               MOV         word ptr ES:0xc[DI],AX 
00BD    26 C7 45 0E 00 B0         MOV         word ptr ES:0xe[DI],0xb000 
00C3    83 46 FC 04               ADD         word ptr -0x4[BP],0x0004 
00C7                          L$4:
00C7    C4 46 FC                  LES         AX,dword ptr -0x4[BP] 
00CA    26 3B 44 02               CMP         AX,word ptr ES:0x2[SI] 
00CE    7C 9A                     JL          L$3 
00D0    26 89 5C 04               MOV         word ptr ES:0x4[SI],BX 
00D4    26 8C 5C 06               MOV         word ptr ES:0x6[SI],DS 
00D8    36 8B 16 00 00            MOV         DX,word ptr SS:ColourScheme far monochromeColourScheme 
00DD    36 A1 02 00               MOV         AX,word ptr SS:ColourScheme far monochromeColourScheme+0x2 
00E1    06                        PUSH        ES 
00E2    1F                        POP         DS 
00E3    89 54 08                  MOV         word ptr 0x8[SI],DX 
00E6    89 44 0A                  MOV         word ptr 0xa[SI],AX 
00E9    89 EC                     MOV         SP,BP 
00EB    5D                        POP         BP 
00EC    5F                        POP         DI 
00ED    5E                        POP         SI 
00EE    CB                        RETF        

Routine Size: 213 bytes,    Routine Base: Hercules_TEXT + 001A

00EF                          void far HerculesDriver::SetGraphicsMode():
00EF    53                        PUSH        BX 
00F0    BA 03 00                  MOV         DX,0x0003 
00F3    B8 BF 03                  MOV         AX,0x03bf 
00F6    9A 00 00 00 00            CALL        outp_ 
00FB    31 DB                     XOR         BX,BX 
00FD                          L$5:
00FD    89 DA                     MOV         DX,BX 
00FF    B8 B4 03                  MOV         AX,0x03b4 
0102    9A 00 00 00 00            CALL        outp_ 
0107    36 8A 87 00 00            MOV         AL,byte ptr SS:char unsigned far graphicsModeCRTC[][BX] 
010C    30 E4                     XOR         AH,AH 
010E    89 C2                     MOV         DX,AX 
0110    B8 B5 03                  MOV         AX,0x03b5 
0113    9A 00 00 00 00            CALL        outp_ 
0118    43                        INC         BX 
0119    83 FB 0C                  CMP         BX,0x000c 
011C    72 DF                     JB          L$5 
011E    BA 0A 00                  MOV         DX,0x000a 
0121    B8 B8 03                  MOV         AX,0x03b8 
0124    9A 00 00 00 00            CALL        outp_ 
0129    5B                        POP         BX 
012A    CB                        RETF        

Routine Size: 60 bytes,    Routine Base: Hercules_TEXT + 00EF

012B                          void far HerculesDriver::Shutdown():

Routine Size: 0 bytes,    Routine Base: Hercules_TEXT + 012B

012B                          void far HerculesDriver::SetTextMode():
012B    53                        PUSH        BX 
012C    51                        PUSH        CX 
012D    57                        PUSH        DI 
012E    BA 03 00                  MOV         DX,0x0003 
0131    B8 BF 03                  MOV         AX,0x03bf 
0134    9A 00 00 00 00            CALL        outp_ 
0139    31 DB                     XOR         BX,BX 
013B                          L$6:
013B    89 DA                     MOV         DX,BX 
013D    B8 B4 03                  MOV         AX,0x03b4 
0140    9A 00 00 00 00            CALL        outp_ 
0145    36 8A 97 00 00            MOV         DL,byte ptr SS:char unsigned far textModeCRTC[][BX] 
014A    30 F6                     XOR         DH,DH 
014C    B8 B5 03                  MOV         AX,0x03b5 
014F    9A 00 00 00 00            CALL        outp_ 
0154    43                        INC         BX 
0155    83 FB 0C                  CMP         BX,0x000c 
0158    72 E1                     JB          L$6 
015A    BA 08 00                  MOV         DX,0x0008 
015D    B8 B8 03                  MOV         AX,0x03b8 
0160    9A 00 00 00 00            CALL        outp_ 
0165    B9 00 40                  MOV         CX,0x4000 
0168    30 C0                     XOR         AL,AL 
016A    31 FF                     XOR         DI,DI 
016C    BA 00 B0                  MOV         DX,0xb000 
016F    8E C2                     MOV         ES,DX 
0171    F3 AA                     REP STOSB   
0173    5F                        POP         DI 
0174    59                        POP         CX 
0175    5B                        POP         BX 
0176    CB                        RETF        

Routine Size: 76 bytes,    Routine Base: Hercules_TEXT + 012B

No disassembly errors

List of external references

SYMBOL
-------
bool far DataPack::Load( char const far * )
			003E 
char unsigned far graphicsModeCRTC[]
			010A 
char unsigned far textModeCRTC[]
			0148 
ColourScheme far monochromeColourScheme
			00DB 00DF 
DataPack far Assets	0039 
far DrawSurface_1BPP::DrawSurface_1BPP( int, int )
			005B 
outp_			00F7 0103 0114 0125 0135 0141 0150 0161 
void (far * const far __vftbl[])()
			0008 000D 
void far * far operator new( int unsigned )
			0046 
void far HerculesDriver::SetGraphicsMode()
			0030 

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 BYTE USE16 00000000 bytes

Segment: _DATA PARA USE16 0000001C bytes
0000                          char unsigned far graphicsModeCRTC[]:
0000    35 2D 2E 07 5B 02 57 57 02 03 00 00 00 00 00 00 5-..[.WW........
0010                          char unsigned far textModeCRTC[]:
0010    61 50 52 0F 19 06 19 19 02 0D 0B 0C             aPR.........

Segment: _BSS PARA USE16 00000000 bytes

BSS Size: 0 bytes

Segment: Hercules_DATA1 PARA USE16 00000000 bytes

Segment: Hercules_DATA2 BYTE USE16 00000008 bytes
0000                          L$7:
0000    45 47 41 2E 44 41 54 00                         EGA.DAT.

Comdat: char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] SEGMENT ANY 'DGROUP:_DATA' 00000008 bytes
0000                          char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[]:
0000    61 6D 70 3B 00 00 00 00                         amp;....

Comdat: void (far * const far __vftbl[])() SEGMENT ANY 'Hercules_DATA1' 0000000C bytes
0000                          void (far * const far __vftbl[])():
0000    00 00 00 00                                     ....
0004    00 00 00 00                                     DD	void far HerculesDriver::Init( VideoModeInfo far * )
0008    00 00 00 00                                     DD	void far HerculesDriver::Shutdown()

List of public symbols

SYMBOL			SECTION			OFFSET
--------------------------------------------------------
far HerculesDriver::HerculesDriver()
			Hercules_TEXT		00000000
void far HerculesDriver::Init( VideoModeInfo far * )
			Hercules_TEXT		0000001A
void far HerculesDriver::SetGraphicsMode()
			Hercules_TEXT		000000EF
void far HerculesDriver::SetTextMode()
			Hercules_TEXT		0000012B
void far HerculesDriver::Shutdown()
			Hercules_TEXT		0000012B
