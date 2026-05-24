Module: F:\DOS\MICROWEB\dev\src\Nodes\Block.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: Block_TEXT BYTE USE16 000001DC bytes
0000                          BlockNode::Data far * far BlockNode::Construct( Allocator far &, int, int ):
0000    EA 00 00 00 00            JMP         BlockNode::Data far * far Allocator::Alloc<BlockNode::Data far,int far,int far >( int, int ) 

Routine Size: 5 bytes,    Routine Base: Block_TEXT + 0000

0005                          void far BlockNode::BeginLayoutContext( Layout far &, Node far * ):
0005    56                        PUSH        SI 
0006    57                        PUSH        DI 
0007    55                        PUSH        BP 
0008    89 E5                     MOV         BP,SP 
000A    83 EC 06                  SUB         SP,0x0006 
000D    53                        PUSH        BX 
000E    51                        PUSH        CX 
000F    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
0012    89 5E FA                  MOV         word ptr -0x6[BP],BX 
0015    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
0018    89 46 FC                  MOV         word ptr -0x4[BP],AX 
001B    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
001E    89 CA                     MOV         DX,CX 
0020    9A 00 00 00 00            CALL        void far Layout::BreakNewLine() 
0025    8E D9                     MOV         DS,CX 
0027    8B 76 F8                  MOV         SI,word ptr -0x8[BP] 
002A    83 C6 14                  ADD         SI,0x0014 
002D    C5 3C                     LDS         DI,dword ptr [SI] 
002F    8B 15                     MOV         DX,word ptr [DI] 
0031    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
0034    8E D9                     MOV         DS,CX 
0036    8B 76 F8                  MOV         SI,word ptr -0x8[BP] 
0039    8B 4C 28                  MOV         CX,word ptr 0x28[SI] 
003C    01 C8                     ADD         AX,CX 
003E    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
0041    89 57 03                  MOV         word ptr 0x3[BX],DX 
0044    89 47 05                  MOV         word ptr 0x5[BX],AX 
0047    8B 5F 16                  MOV         BX,word ptr 0x16[BX] 
004A    89 F0                     MOV         AX,SI 
004C    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
004F    9A 00 00 00 00            CALL        void far Layout::PadVertical( int ) 
0054    8B 4E F6                  MOV         CX,word ptr -0xa[BP] 
0057    8D 5C 2C                  LEA         BX,0x2c[SI] 
005A    8E D9                     MOV         DS,CX 
005C    C5 37                     LDS         SI,dword ptr [BX] 
005E    8B 44 04                  MOV         AX,word ptr 0x4[SI] 
0061    8B 54 06                  MOV         DX,word ptr 0x6[SI] 
0064    85 D2                     TEST        DX,DX 
0066    75 04                     JNE         L$1 
0068    85 C0                     TEST        AX,AX 
006A    74 20                     JE          L$2 
006C                          L$1:
006C    89 C7                     MOV         DI,AX 
006E    8E C2                     MOV         ES,DX 
0070    8B 14                     MOV         DX,word ptr [SI] 
0072    8B 44 02                  MOV         AX,word ptr 0x2[SI] 
0075    26 89 15                  MOV         word ptr ES:[DI],DX 
0078    26 89 45 02               MOV         word ptr ES:0x2[DI],AX 
007C    8E D9                     MOV         DS,CX 
007E    C5 37                     LDS         SI,dword ptr [BX] 
0080    8B 54 04                  MOV         DX,word ptr 0x4[SI] 
0083    8B 44 06                  MOV         AX,word ptr 0x6[SI] 
0086    8E D9                     MOV         DS,CX 
0088    89 17                     MOV         word ptr [BX],DX 
008A    EB 56                     JMP         L$4 
008C                          L$2:
008C    8E D9                     MOV         DS,CX 
008E    8B 47 10                  MOV         AX,word ptr 0x10[BX] 
0091    8B 57 12                  MOV         DX,word ptr 0x12[BX] 
0094    9A 00 00 00 00            CALL        Stack<LayoutParams far >::Entry far * far Allocator::Alloc<Stack<LayoutParams far >::Entry far >() 
0099    89 C6                     MOV         SI,AX 
009B    89 56 FE                  MOV         word ptr -0x2[BP],DX 
009E    85 D2                     TEST        DX,DX 
00A0    75 04                     JNE         L$3 
00A2    85 C0                     TEST        AX,AX 
00A4    74 3F                     JE          L$5 
00A6                          L$3:
00A6    8E D9                     MOV         DS,CX 
00A8    C5 3F                     LDS         DI,dword ptr [BX] 
00AA    89 45 04                  MOV         word ptr 0x4[DI],AX 
00AD    89 55 06                  MOV         word ptr 0x6[DI],DX 
00B0    8E D9                     MOV         DS,CX 
00B2    8B 07                     MOV         AX,word ptr [BX] 
00B4    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
00B7    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
00BA    89 44 08                  MOV         word ptr 0x8[SI],AX 
00BD    89 54 0A                  MOV         word ptr 0xa[SI],DX 
00C0    C7 44 04 00 00            MOV         word ptr 0x4[SI],0x0000 
00C5    C7 44 06 00 00            MOV         word ptr 0x6[SI],0x0000 
00CA    8E D9                     MOV         DS,CX 
00CC    C5 3F                     LDS         DI,dword ptr [BX] 
00CE    8B 15                     MOV         DX,word ptr [DI] 
00D0    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
00D3    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
00D6    89 14                     MOV         word ptr [SI],DX 
00D8    89 44 02                  MOV         word ptr 0x2[SI],AX 
00DB    8E D9                     MOV         DS,CX 
00DD    89 37                     MOV         word ptr [BX],SI 
00DF    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
00E2                          L$4:
00E2    89 47 02                  MOV         word ptr 0x2[BX],AX 
00E5                          L$5:
00E5    C5 5E FA                  LDS         BX,dword ptr -0x6[BP] 
00E8    8B 5F 14                  MOV         BX,word ptr 0x14[BX] 
00EB    89 D9                     MOV         CX,BX 
00ED    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
00F0    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
00F3    9A 00 00 00 00            CALL        void far Layout::PadHorizontal( int, int ) 
00F8                          L$6:
00F8    89 EC                     MOV         SP,BP 
00FA    5D                        POP         BP 
00FB    5F                        POP         DI 
00FC    5E                        POP         SI 
00FD    CA 04 00                  RETF        0x0004 

Routine Size: 251 bytes,    Routine Base: Block_TEXT + 0005

0100                          void far BlockNode::EndLayoutContext( Layout far &, Node far * ):
0100    56                        PUSH        SI 
0101    57                        PUSH        DI 
0102    55                        PUSH        BP 
0103    89 E5                     MOV         BP,SP 
0105    50                        PUSH        AX 
0106    50                        PUSH        AX 
0107    53                        PUSH        BX 
0108    8B 76 0A                  MOV         SI,word ptr 0xa[BP] 
010B    89 76 FC                  MOV         word ptr -0x4[BP],SI 
010E    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
0111    89 46 FE                  MOV         word ptr -0x2[BP],AX 
0114    8E D8                     MOV         DS,AX 
0116    8D 5C 11                  LEA         BX,0x11[SI] 
0119    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
011C    30 E4                     XOR         AH,AH 
011E    8B 1F                     MOV         BX,word ptr [BX] 
0120    85 DB                     TEST        BX,BX 
0122    75 04                     JNE         L$7 
0124    85 C0                     TEST        AX,AX 
0126    74 74                     JE          L$10 
0128                          L$7:
0128    8E D9                     MOV         DS,CX 
012A    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
012D    83 C3 2C                  ADD         BX,0x002c 
0130    C4 3F                     LES         DI,dword ptr [BX] 
0132    26 8B 45 02               MOV         AX,word ptr ES:0x2[DI] 
0136    26 2B 05                  SUB         AX,word ptr ES:[DI] 
0139    8E 46 0C                  MOV         ES,word ptr 0xc[BP] 
013C    26 89 44 07               MOV         word ptr ES:0x7[SI],AX 
0140    C4 3F                     LES         DI,dword ptr [BX] 
0142    26 8B 55 08               MOV         DX,word ptr ES:0x8[DI] 
0146    26 8B 45 0A               MOV         AX,word ptr ES:0xa[DI] 
014A    85 C0                     TEST        AX,AX 
014C    75 04                     JNE         L$8 
014E    85 D2                     TEST        DX,DX 
0150    74 0B                     JE          L$9 
0152                          L$8:
0152    89 D0                     MOV         AX,DX 
0154    26 8B 55 0A               MOV         DX,word ptr ES:0xa[DI] 
0158    89 07                     MOV         word ptr [BX],AX 
015A    89 57 02                  MOV         word ptr 0x2[BX],DX 
015D                          L$9:
015D    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
0160    89 CA                     MOV         DX,CX 
0162    9A 00 00 00 00            CALL        void far Layout::BreakNewLine() 
0167    C5 5E FC                  LDS         BX,dword ptr -0x4[BP] 
016A    8B 5F 16                  MOV         BX,word ptr 0x16[BX] 
016D    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
0170    89 CA                     MOV         DX,CX 
0172    9A 00 00 00 00            CALL        void far Layout::PadVertical( int ) 
0177    8E D9                     MOV         DS,CX 
0179    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
017C    83 C3 14                  ADD         BX,0x0014 
017F    C5 3F                     LDS         DI,dword ptr [BX] 
0181    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
0184    8E D9                     MOV         DS,CX 
0186    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
0189    8B 57 28                  MOV         DX,word ptr 0x28[BX] 
018C    01 D0                     ADD         AX,DX 
018E    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
0191    8B 5C 05                  MOV         BX,word ptr 0x5[SI] 
0194    29 D8                     SUB         AX,BX 
0196    89 44 09                  MOV         word ptr 0x9[SI],AX 
0199    E9 5C FF                  JMP         L$6 
019C                          L$10:
019C    C7 44 09 00 00            MOV         word ptr 0x9[SI],0x0000 
01A1    8B 44 09                  MOV         AX,word ptr 0x9[SI] 
01A4    89 44 07                  MOV         word ptr 0x7[SI],AX 
01A7    8E C1                     MOV         ES,CX 
01A9    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
01AC    83 C3 2C                  ADD         BX,0x002c 
01AF    26 C5 37                  LDS         SI,dword ptr ES:[BX] 
01B2    8B 44 08                  MOV         AX,word ptr 0x8[SI] 
01B5    8B 54 0A                  MOV         DX,word ptr 0xa[SI] 
01B8    85 D2                     TEST        DX,DX 
01BA    75 04                     JNE         L$11 
01BC    85 C0                     TEST        AX,AX 
01BE    74 07                     JE          L$12 
01C0                          L$11:
01C0    26 89 07                  MOV         word ptr ES:[BX],AX 
01C3    26 89 57 02               MOV         word ptr ES:0x2[BX],DX 
01C7                          L$12:
01C7    C5 5E FC                  LDS         BX,dword ptr -0x4[BP] 
01CA    8B 5F 16                  MOV         BX,word ptr 0x16[BX] 
01CD    F7 DB                     NEG         BX 
01CF    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
01D2    89 CA                     MOV         DX,CX 
01D4    9A 00 00 00 00            CALL        void far Layout::PadVertical( int ) 
01D9    E9 1C FF                  JMP         L$6 

Routine Size: 220 bytes,    Routine Base: Block_TEXT + 0100

No disassembly errors

List of external references

SYMBOL
-------
BlockNode::Data far * far Allocator::Alloc<BlockNode::Data far,int far,int far >( int, int )
			0001 
Stack<LayoutParams far >::Entry far * far Allocator::Alloc<Stack<LayoutParams far >::Entry far >()
			0095 
void far Layout::BreakNewLine()
			0021 0163 
void far Layout::PadHorizontal( int, int )
			00F4 
void far Layout::PadVertical( int )
			0050 0173 01D5 

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 BYTE USE16 00000000 bytes

Segment: _DATA BYTE USE16 00000000 bytes

Segment: _BSS BYTE USE16 00000000 bytes

BSS Size: 0 bytes

Segment: Block_DATA1 PARA USE16 00000000 bytes

File contains no line numbers.
Comdat: BlockNode::Data far * far Allocator::Alloc<BlockNode::Data far,int far,int far >( int, int ) SEGMENT ANY 'Block_TEXT' 0000005B bytes
0000                          BlockNode::Data far * far Allocator::Alloc<BlockNode::Data far,int far,int far >( int, int ):
0000    56                        PUSH        SI 
0001    57                        PUSH        DI 
0002    55                        PUSH        BP 
0003    89 E5                     MOV         BP,SP 
0005    50                        PUSH        AX 
0006    50                        PUSH        AX 
0007    89 C6                     MOV         SI,AX 
0009    8E DA                     MOV         DS,DX 
000B    89 5E FE                  MOV         word ptr -0x2[BP],BX 
000E    89 4E FC                  MOV         word ptr -0x4[BP],CX 
0011    C4 3C                     LES         DI,dword ptr [SI] 
0013    BB 18 00                  MOV         BX,0x0018 
0016    26 FF 1D                  CALL        dword ptr ES:[DI] 
0019    85 D2                     TEST        DX,DX 
001B    75 04                     JNE         L$13 
001D    85 C0                     TEST        AX,AX 
001F    74 30                     JE          L$15 
0021                          L$13:
0021    89 C3                     MOV         BX,AX 
0023    89 D1                     MOV         CX,DX 
0025    B8 18 00                  MOV         AX,0x0018 
0028    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
002D    85 D2                     TEST        DX,DX 
002F    75 04                     JNE         L$14 
0031    85 C0                     TEST        AX,AX 
0033    74 20                     JE          L$16 
0035                          L$14:
0035    BB 07 00                  MOV         BX,0x0007 
0038    9A 00 00 00 00            CALL        far Node::Node( Node::Type ) 
003D    89 C3                     MOV         BX,AX 
003F    8E DA                     MOV         DS,DX 
0041    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
0044    89 47 14                  MOV         word ptr 0x14[BX],AX 
0047    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
004A    89 47 16                  MOV         word ptr 0x16[BX],AX 
004D    89 D8                     MOV         AX,BX 
004F    EB 04                     JMP         L$16 
0051                          L$15:
0051    31 C0                     XOR         AX,AX 
0053    31 D2                     XOR         DX,DX 
0055                          L$16:
0055    89 EC                     MOV         SP,BP 
0057    5D                        POP         BP 
0058    5F                        POP         DI 
0059    5E                        POP         SI 
005A    CB                        RETF        

Routine Size: 91 bytes,    Routine Base: W?Alloc$::1f$Data$:BlockNode$$1fi1fi:Allocator$f(ii)pf$1:2$ + 0000

No disassembly errors

List of external references

SYMBOL
-------
far Node::Node( Node::Type )
			0039 
void far * far operator new( int unsigned, void far * )
			0029 

File contains no line numbers.
Comdat: Stack<Coord far >::Entry far * far Allocator::Alloc<Stack<Coord far >::Entry far >() SEGMENT ANY 'Block_TEXT' 0000002F bytes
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
0012    75 04                     JNE         L$17 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$18 
0018                          L$17:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$19 
0026                          L$18:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$19:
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
Comdat: Stack<LayoutParams far >::Entry far * far Allocator::Alloc<Stack<LayoutParams far >::Entry far >() SEGMENT ANY 'Block_TEXT' 0000002F bytes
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
0012    75 04                     JNE         L$20 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$21 
0018                          L$20:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$22 
0026                          L$21:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$22:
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

List of public symbols

SYMBOL			SECTION			OFFSET
--------------------------------------------------------
BlockNode::Data far * far BlockNode::Construct( Allocator far &, int, int )
			Block_TEXT		00000000
void far BlockNode::BeginLayoutContext( Layout far &, Node far * )
			Block_TEXT		00000005
void far BlockNode::EndLayoutContext( Layout far &, Node far * )
			Block_TEXT		00000100
