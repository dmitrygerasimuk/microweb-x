Module: F:\DOS\MICROWEB\dev\src\Font.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: Font_TEXT BYTE USE16 00000091 bytes
0000                          int far Font::CalculateWidth( char const far *, FontStyle::Type ):
0000    56                        PUSH        SI 
0001    57                        PUSH        DI 
0002    55                        PUSH        BP 
0003    89 E5                     MOV         BP,SP 
0005    83 EC 06                  SUB         SP,0x0006 
0008    89 C7                     MOV         DI,AX 
000A    89 56 FC                  MOV         word ptr -0x4[BP],DX 
000D    8E D9                     MOV         DS,CX 
000F    31 C9                     XOR         CX,CX 
0011    F6 46 0A 01               TEST        byte ptr 0xa[BP],0x01 
0015    74 05                     JE          L$1 
0017    B8 01 00                  MOV         AX,0x0001 
001A    EB 02                     JMP         L$2 
001C                          L$1:
001C    31 C0                     XOR         AX,AX 
001E                          L$2:
001E    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
0021    8E 46 FC                  MOV         ES,word ptr -0x4[BP] 
0024                          L$3:
0024    8A 07                     MOV         AL,byte ptr [BX] 
0026    84 C0                     TEST        AL,AL 
0028    74 2C                     JE          L$4 
002A    30 E4                     XOR         AH,AH 
002C    43                        INC         BX 
002D    2D 20 00                  SUB         AX,0x0020 
0030    85 C0                     TEST        AX,AX 
0032    7C F0                     JL          L$3 
0034    BA 05 00                  MOV         DX,0x0005 
0037    F7 EA                     IMUL        DX 
0039    89 FE                     MOV         SI,DI 
003B    01 C6                     ADD         SI,AX 
003D    26 8A 04                  MOV         AL,byte ptr ES:[SI] 
0040    84 C0                     TEST        AL,AL 
0042    74 E0                     JE          L$3 
0044    30 E4                     XOR         AH,AH 
0046    8A 56 FE                  MOV         DL,byte ptr -0x2[BP] 
0049    88 56 FA                  MOV         byte ptr -0x6[BP],DL 
004C    88 66 FB                  MOV         byte ptr -0x5[BP],AH 
004F    03 46 FA                  ADD         AX,word ptr -0x6[BP] 
0052    01 C1                     ADD         CX,AX 
0054    EB CE                     JMP         L$3 
0056                          L$4:
0056    89 C8                     MOV         AX,CX 
0058    89 EC                     MOV         SP,BP 
005A    5D                        POP         BP 
005B    5F                        POP         DI 
005C    5E                        POP         SI 
005D    CA 02 00                  RETF        0x0002 

Routine Size: 96 bytes,    Routine Base: Font_TEXT + 0000

0060                          int far Font::GetGlyphWidth( char, FontStyle::Type ):
0060    56                        PUSH        SI 
0061    89 C6                     MOV         SI,AX 
0063    8E DA                     MOV         DS,DX 
0065    88 D8                     MOV         AL,BL 
0067    30 E4                     XOR         AH,AH 
0069    2D 20 00                  SUB         AX,0x0020 
006C    85 C0                     TEST        AX,AX 
006E    7D 04                     JGE         L$5 
0070    31 C0                     XOR         AX,AX 
0072    5E                        POP         SI 
0073    CB                        RETF        
0074                          L$5:
0074    BB 05 00                  MOV         BX,0x0005 
0077    F7 EB                     IMUL        BX 
0079    89 F3                     MOV         BX,SI 
007B    01 C3                     ADD         BX,AX 
007D    8A 07                     MOV         AL,byte ptr [BX] 
007F    30 E4                     XOR         AH,AH 
0081    89 C3                     MOV         BX,AX 
0083    85 C0                     TEST        AX,AX 
0085    74 06                     JE          L$6 
0087    F6 C1 01                  TEST        CL,0x01 
008A    74 01                     JE          L$6 
008C    43                        INC         BX 
008D                          L$6:
008D    89 D8                     MOV         AX,BX 
008F    5E                        POP         SI 
0090    CB                        RETF        

Routine Size: 49 bytes,    Routine Base: Font_TEXT + 0060

No disassembly errors

List of external references

SYMBOL
-------

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 BYTE USE16 00000000 bytes

Segment: _DATA BYTE USE16 00000000 bytes

Segment: _BSS BYTE USE16 00000000 bytes

BSS Size: 0 bytes

List of public symbols

SYMBOL			SECTION			OFFSET
--------------------------------------------------------
int far Font::CalculateWidth( char const far *, FontStyle::Type )
			Font_TEXT		00000000
int far Font::GetGlyphWidth( char, FontStyle::Type )
			Font_TEXT		00000060
