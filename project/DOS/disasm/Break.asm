Module: F:\DOS\MICROWEB\dev\src\Nodes\Break.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: Break_TEXT BYTE USE16 00000173 bytes
0000                          BreakNode::Data far * far BreakNode::Construct( Allocator far &, int, bool, bool ):
0000    55                        PUSH        BP 
0001    89 E5                     MOV         BP,SP 
0003    50                        PUSH        AX 
0004    88 CD                     MOV         CH,CL 
0006    80 7E 06 00               CMP         byte ptr 0x6[BP],0x00 
000A    74 04                     JE          L$1 
000C    B1 01                     MOV         CL,0x01 
000E    EB 02                     JMP         L$2 
0010                          L$1:
0010    30 C9                     XOR         CL,CL 
0012                          L$2:
0012    88 4E FE                  MOV         byte ptr -0x2[BP],CL 
0015    C6 46 FF 00               MOV         byte ptr -0x1[BP],0x00 
0019    FF 76 FE                  PUSH        word ptr -0x2[BP] 
001C    84 ED                     TEST        CH,CH 
001E    74 04                     JE          L$3 
0020    B1 01                     MOV         CL,0x01 
0022    EB 02                     JMP         L$4 
0024                          L$3:
0024    30 C9                     XOR         CL,CL 
0026                          L$4:
0026    30 ED                     XOR         CH,CH 
0028    9A 00 00 00 00            CALL        BreakNode::Data far * far Allocator::Alloc<BreakNode::Data far,int far,bool far,bool far >( int, bool, bool ) 
002D    89 EC                     MOV         SP,BP 
002F    5D                        POP         BP 
0030    CA 02 00                  RETF        0x0002 

Routine Size: 51 bytes,    Routine Base: Break_TEXT + 0000

0033                          void far BreakNode::Draw( DrawContext far &, Node far * ):
0033    56                        PUSH        SI 
0034    57                        PUSH        DI 
0035    55                        PUSH        BP 
0036    89 E5                     MOV         BP,SP 
0038    83 EC 06                  SUB         SP,0x0006 
003B    89 DE                     MOV         SI,BX 
003D    8E D9                     MOV         DS,CX 
003F    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
0042    B1 06                     MOV         CL,0x06 
0044    8E 46 0C                  MOV         ES,word ptr 0xc[BP] 
0047    26 8A 47 14               MOV         AL,byte ptr ES:0x14[BX] 
004B    D2 E8                     SHR         AL,CL 
004D    24 01                     AND         AL,0x01 
004F    74 4D                     JE          L$5 
0051    36 C4 3E 00 00            LES         DI,dword ptr SS:App far * far App::app 
0056    26 8A 85 43 02            MOV         AL,byte ptr ES:0x243[DI] 
005B    8B 3C                     MOV         DI,word ptr [SI] 
005D    8B 54 02                  MOV         DX,word ptr 0x2[SI] 
0060    89 56 FA                  MOV         word ptr -0x6[BP],DX 
0063    8E C2                     MOV         ES,DX 
0065    26 8B 55 0A               MOV         DX,word ptr ES:0xa[DI] 
0069    89 56 FC                  MOV         word ptr -0x4[BP],DX 
006C    26 8B 55 0C               MOV         DX,word ptr ES:0xc[DI] 
0070    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0073    30 E4                     XOR         AH,AH 
0075    50                        PUSH        AX 
0076    8E 46 0C                  MOV         ES,word ptr 0xc[BP] 
0079    26 FF 77 07               PUSH        word ptr ES:0x7[BX] 
007D    26 8B 47 09               MOV         AX,word ptr ES:0x9[BX] 
0081    99                        CWD         
0082    2B C2                     SUB         AX,DX 
0084    D1 F8                     SAR         AX,0x01 
0086    26 03 47 05               ADD         AX,word ptr ES:0x5[BX] 
008A    50                        PUSH        AX 
008B    26 FF 77 03               PUSH        word ptr ES:0x3[BX] 
008F    89 F3                     MOV         BX,SI 
0091    8C D9                     MOV         CX,DS 
0093    89 F8                     MOV         AX,DI 
0095    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
0098    C5 76 FC                  LDS         SI,dword ptr -0x4[BP] 
009B    FF 5C 04                  CALL        dword ptr 0x4[SI] 
009E                          L$5:
009E    89 EC                     MOV         SP,BP 
00A0    5D                        POP         BP 
00A1    5F                        POP         DI 
00A2    5E                        POP         SI 
00A3    CA 04 00                  RETF        0x0004 

Routine Size: 115 bytes,    Routine Base: Break_TEXT + 0033

00A6                          void far BreakNode::GenerateLayout( Layout far &, Node far * ):
00A6    56                        PUSH        SI 
00A7    57                        PUSH        DI 
00A8    55                        PUSH        BP 
00A9    89 E5                     MOV         BP,SP 
00AB    83 EC 0A                  SUB         SP,0x000a 
00AE    89 DF                     MOV         DI,BX 
00B0    89 4E F6                  MOV         word ptr -0xa[BP],CX 
00B3    8B 76 0A                  MOV         SI,word ptr 0xa[BP] 
00B6    89 76 F8                  MOV         word ptr -0x8[BP],SI 
00B9    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
00BC    89 46 FA                  MOV         word ptr -0x6[BP],AX 
00BF    8E D9                     MOV         DS,CX 
00C1    8B 45 28                  MOV         AX,word ptr 0x28[DI] 
00C4    89 46 FC                  MOV         word ptr -0x4[BP],AX 
00C7    89 D8                     MOV         AX,BX 
00C9    89 CA                     MOV         DX,CX 
00CB    9A 00 00 00 00            CALL        void far Layout::BreakNewLine() 
00D0    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
00D3    8A 44 14                  MOV         AL,byte ptr 0x14[SI] 
00D6    88 C3                     MOV         BL,AL 
00D8    80 E3 3F                  AND         BL,0x3f 
00DB    30 FF                     XOR         BH,BH 
00DD    89 5E FE                  MOV         word ptr -0x2[BP],BX 
00E0    B1 07                     MOV         CL,0x07 
00E2    D2 E8                     SHR         AL,CL 
00E4    84 C0                     TEST        AL,AL 
00E6    74 0D                     JE          L$6 
00E8    83 7E FC 00               CMP         word ptr -0x4[BP],0x0000 
00EC    74 07                     JE          L$6 
00EE    C7 46 FE 00 00            MOV         word ptr -0x2[BP],0x0000 
00F3    EB 13                     JMP         L$7 
00F5                          L$6:
00F5    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
00F8    85 C0                     TEST        AX,AX 
00FA    74 0C                     JE          L$7 
00FC    89 C3                     MOV         BX,AX 
00FE    89 F8                     MOV         AX,DI 
0100    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
0103    9A 00 00 00 00            CALL        void far Layout::PadVertical( int ) 
0108                          L$7:
0108    B1 06                     MOV         CL,0x06 
010A    C5 5E F8                  LDS         BX,dword ptr -0x8[BP] 
010D    8A 47 14                  MOV         AL,byte ptr 0x14[BX] 
0110    D2 E8                     SHR         AL,CL 
0112    24 01                     AND         AL,0x01 
0114    74 88                     JE          L$5 
0116    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
0119    8D 4D 14                  LEA         CX,0x14[DI] 
011C    89 CB                     MOV         BX,CX 
011E    C4 07                     LES         AX,dword ptr [BX] 
0120    89 C3                     MOV         BX,AX 
0122    26 8B 17                  MOV         DX,word ptr ES:[BX] 
0125    26 8B 47 02               MOV         AX,word ptr ES:0x2[BX] 
0129    8B 5D 28                  MOV         BX,word ptr 0x28[DI] 
012C    01 D8                     ADD         AX,BX 
012E    8E 46 0C                  MOV         ES,word ptr 0xc[BP] 
0131    26 89 54 03               MOV         word ptr ES:0x3[SI],DX 
0135    26 89 44 05               MOV         word ptr ES:0x5[SI],AX 
0139    26 83 44 03 08            ADD         word ptr ES:0x3[SI],0x0008 
013E    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
0141    26 29 44 05               SUB         word ptr ES:0x5[SI],AX 
0145    8D 5D 2C                  LEA         BX,0x2c[DI] 
0148    C4 3F                     LES         DI,dword ptr [BX] 
014A    89 CB                     MOV         BX,CX 
014C    C5 07                     LDS         AX,dword ptr [BX] 
014E    26 8B 5D 02               MOV         BX,word ptr ES:0x2[DI] 
0152    89 C7                     MOV         DI,AX 
0154    2B 1D                     SUB         BX,word ptr [DI] 
0156    83 EB 10                  SUB         BX,0x0010 
0159    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
015C    89 5C 07                  MOV         word ptr 0x7[SI],BX 
015F    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
0162    89 44 09                  MOV         word ptr 0x9[SI],AX 
0165    85 C0                     TEST        AX,AX 
0167    74 03                     JE          L$9 
0169                          L$8:
0169    E9 32 FF                  JMP         L$5 
016C                          L$9:
016C    C7 44 09 01 00            MOV         word ptr 0x9[SI],0x0001 
0171    EB F6                     JMP         L$8 

Routine Size: 205 bytes,    Routine Base: Break_TEXT + 00A6

No disassembly errors

List of external references

SYMBOL
-------
App far * far App::app	0054 
BreakNode::Data far * far Allocator::Alloc<BreakNode::Data far,int far,bool far,bool far >( int, bool, bool )
			0029 
void far Layout::BreakNewLine()
			00CC 
void far Layout::PadVertical( int )
			0104 

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 BYTE USE16 00000000 bytes

Segment: _DATA PARA USE16 00000000 bytes

Segment: _BSS PARA USE16 00000000 bytes

BSS Size: 0 bytes

Segment: Break_DATA1 PARA USE16 00000000 bytes

File contains no line numbers.
Comdat: BreakNode::Data far * far Allocator::Alloc<BreakNode::Data far,int far,bool far,bool far >( int, bool, bool ) SEGMENT ANY 'Break_TEXT' 000000BE bytes
0000                          BreakNode::Data far * far Allocator::Alloc<BreakNode::Data far,int far,bool far,bool far >( int, bool, bool ):
0000    56                        PUSH        SI 
0001    57                        PUSH        DI 
0002    55                        PUSH        BP 
0003    89 E5                     MOV         BP,SP 
0005    83 EC 0A                  SUB         SP,0x000a 
0008    89 C6                     MOV         SI,AX 
000A    8E DA                     MOV         DS,DX 
000C    89 5E F8                  MOV         word ptr -0x8[BP],BX 
000F    88 4E FC                  MOV         byte ptr -0x4[BP],CL 
0012    C4 3C                     LES         DI,dword ptr [SI] 
0014    BB 15 00                  MOV         BX,0x0015 
0017    26 FF 1D                  CALL        dword ptr ES:[DI] 
001A    89 C3                     MOV         BX,AX 
001C    85 D2                     TEST        DX,DX 
001E    75 04                     JNE         L$10 
0020    85 C0                     TEST        AX,AX 
0022    74 2B                     JE          L$13 
0024                          L$10:
0024    89 D1                     MOV         CX,DX 
0026    B8 15 00                  MOV         AX,0x0015 
0029    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
002E    89 C1                     MOV         CX,AX 
0030    89 D6                     MOV         SI,DX 
0032    85 D2                     TEST        DX,DX 
0034    75 04                     JNE         L$11 
0036    85 C0                     TEST        AX,AX 
0038    74 17                     JE          L$14 
003A                          L$11:
003A    8A 46 0A                  MOV         AL,byte ptr 0xa[BP] 
003D    84 C0                     TEST        AL,AL 
003F    74 02                     JE          L$12 
0041    B0 01                     MOV         AL,0x01 
0043                          L$12:
0043    80 7E FC 00               CMP         byte ptr -0x4[BP],0x00 
0047    74 0A                     JE          L$15 
0049    C6 46 FA 01               MOV         byte ptr -0x6[BP],0x01 
004D    EB 08                     JMP         L$16 
004F                          L$13:
004F    EB 61                     JMP         L$19 
0051                          L$14:
0051    EB 63                     JMP         L$20 
0053                          L$15:
0053    C6 46 FA 00               MOV         byte ptr -0x6[BP],0x00 
0057                          L$16:
0057    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
005A    89 56 F6                  MOV         word ptr -0xa[BP],DX 
005D    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
0060    BB 04 00                  MOV         BX,0x0004 
0063    89 C8                     MOV         AX,CX 
0065    89 F2                     MOV         DX,SI 
0067    9A 00 00 00 00            CALL        far Node::Node( Node::Type ) 
006C    89 C3                     MOV         BX,AX 
006E    8E DA                     MOV         DS,DX 
0070    89 C6                     MOV         SI,AX 
0072    8A 46 F6                  MOV         AL,byte ptr -0xa[BP] 
0075    24 3F                     AND         AL,0x3f 
0077    80 67 14 C0               AND         byte ptr 0x14[BX],0xc0 
007B    08 47 14                  OR          byte ptr 0x14[BX],AL 
007E    83 C3 14                  ADD         BX,0x0014 
0081    8A 46 FA                  MOV         AL,byte ptr -0x6[BP] 
0084    84 C0                     TEST        AL,AL 
0086    74 02                     JE          L$17 
0088    B0 01                     MOV         AL,0x01 
008A                          L$17:
008A    24 01                     AND         AL,0x01 
008C    80 27 BF                  AND         byte ptr [BX],0xbf 
008F    B1 06                     MOV         CL,0x06 
0091    D2 E0                     SHL         AL,CL 
0093    08 07                     OR          byte ptr [BX],AL 
0095    8E DA                     MOV         DS,DX 
0097    8D 5C 14                  LEA         BX,0x14[SI] 
009A    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
009D    84 C0                     TEST        AL,AL 
009F    74 02                     JE          L$18 
00A1    B0 01                     MOV         AL,0x01 
00A3                          L$18:
00A3    24 01                     AND         AL,0x01 
00A5    80 27 7F                  AND         byte ptr [BX],0x7f 
00A8    B1 07                     MOV         CL,0x07 
00AA    D2 E0                     SHL         AL,CL 
00AC    08 07                     OR          byte ptr [BX],AL 
00AE    89 F0                     MOV         AX,SI 
00B0    EB 04                     JMP         L$20 
00B2                          L$19:
00B2    31 C0                     XOR         AX,AX 
00B4    31 D2                     XOR         DX,DX 
00B6                          L$20:
00B6    89 EC                     MOV         SP,BP 
00B8    5D                        POP         BP 
00B9    5F                        POP         DI 
00BA    5E                        POP         SI 
00BB    CA 02 00                  RETF        0x0002 

Routine Size: 190 bytes,    Routine Base: W?Alloc$::1f$Data$:BreakNode$$1fi1fq1fq:Allocator$f(iqq)pf$1:2$ + 0000

No disassembly errors

List of external references

SYMBOL
-------
far Node::Node( Node::Type )
			0068 
void far * far operator new( int unsigned, void far * )
			002A 

File contains no line numbers.
Comdat: Stack<Coord far >::Entry far * far Allocator::Alloc<Stack<Coord far >::Entry far >() SEGMENT ANY 'Break_TEXT' 0000002F bytes
0000                          Stack<Coord far >::Entry far * far Allocator::Alloc<Stack<Coord far >::Entry far >():
0000    53                        PUSH        BX 
0001    51                        PUSH        CX 
0002    56                        PUSH        SI 
0003    57                        PUSH        DI 
0004    89 C6                     MOV         SI,AX 
0006    8E DA                     MOV         DS,DX 
0008    C4 3C                     LES         DI,dword ptr [SI] 
000A    BB 0C 00                  MOV         BX,0x000c 
000D    26 FF 1D                  CALL        dword ptr ES:[DI] 
0010    85 D2                     TEST        DX,DX 
0012    75 04                     JNE         L$21 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$22 
0018                          L$21:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$23 
0026                          L$22:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$23:
002A    5F                        POP         DI 
002B    5E                        POP         SI 
002C    59                        POP         CX 
002D    5B                        POP         BX 
002E    CB                        RETF        

Routine Size: 47 bytes,    Routine Base: W?Alloc$::1f$Entry$:Stack$::1f$Coord$$$:Allocator$f()pf$1:2::1f$3$$ + 0000

No disassembly errors

List of external references

SYMBOL
-------
void far * far operator new( int unsigned, void far * )
			0020 

File contains no line numbers.
Comdat: Stack<LayoutParams far >::Entry far * far Allocator::Alloc<Stack<LayoutParams far >::Entry far >() SEGMENT ANY 'Break_TEXT' 0000002F bytes
0000                          Stack<LayoutParams far >::Entry far * far Allocator::Alloc<Stack<LayoutParams far >::Entry far >():
0000    53                        PUSH        BX 
0001    51                        PUSH        CX 
0002    56                        PUSH        SI 
0003    57                        PUSH        DI 
0004    89 C6                     MOV         SI,AX 
0006    8E DA                     MOV         DS,DX 
0008    C4 3C                     LES         DI,dword ptr [SI] 
000A    BB 0C 00                  MOV         BX,0x000c 
000D    26 FF 1D                  CALL        dword ptr ES:[DI] 
0010    85 D2                     TEST        DX,DX 
0012    75 04                     JNE         L$24 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$25 
0018                          L$24:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$26 
0026                          L$25:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$26:
002A    5F                        POP         DI 
002B    5E                        POP         SI 
002C    59                        POP         CX 
002D    5B                        POP         BX 
002E    CB                        RETF        

Routine Size: 47 bytes,    Routine Base: W?Alloc$::1f$Entry$:Stack$::1f$LayoutParams$$$:Allocator$f()pf$1:2::1f$3$$ + 0000

No disassembly errors

List of external references

SYMBOL
-------
void far * far operator new( int unsigned, void far * )
			0020 

Comdat: char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] SEGMENT ANY 'DGROUP:_DATA' 00000005 bytes
0000                          char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[]:
0000    61 6D 70 3B 00                                  amp;.

List of public symbols

SYMBOL			SECTION			OFFSET
--------------------------------------------------------
BreakNode::Data far * far BreakNode::Construct( Allocator far &, int, bool, bool )
			Break_TEXT		00000000
void far BreakNode::Draw( DrawContext far &, Node far * )
			Break_TEXT		00000033
void far BreakNode::GenerateLayout( Layout far &, Node far * )
			Break_TEXT		000000A6
