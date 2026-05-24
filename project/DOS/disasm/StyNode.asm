Module: F:\DOS\MICROWEB\dev\src\Nodes\StyNode.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: StyNode_TEXT BYTE USE16 00000179 bytes
0000                          void far StyleNode::ApplyStyle( Node far * ):
0000    56                        PUSH        SI 
0001    57                        PUSH        DI 
0002    55                        PUSH        BP 
0003    89 E5                     MOV         BP,SP 
0005    83 EC 06                  SUB         SP,0x0006 
0008    53                        PUSH        BX 
0009    51                        PUSH        CX 
000A    89 D8                     MOV         AX,BX 
000C    89 CA                     MOV         DX,CX 
000E    9A 00 00 00 00            CALL        ElementStyle const far & far Node::GetStyle() 
0013    16                        PUSH        SS 
0014    07                        POP         ES 
0015    8D 7E FA                  LEA         DI,-0x6[BP] 
0018    8E DA                     MOV         DS,DX 
001A    89 C6                     MOV         SI,AX 
001C    A5                        MOVSW       
001D    A5                        MOVSW       
001E    A4                        MOVSB       
001F    8E C1                     MOV         ES,CX 
0021    8D 77 14                  LEA         SI,0x14[BX] 
0024    89 F3                     MOV         BX,SI 
0026    8E D9                     MOV         DS,CX 
0028    8A 04                     MOV         AL,byte ptr [SI] 
002A    84 C0                     TEST        AL,AL 
002C    74 20                     JE          L$1 
002E    98                        CBW         
002F    89 C2                     MOV         DX,AX 
0031    F7 D2                     NOT         DX 
0033    8A 46 FA                  MOV         AL,byte ptr -0x6[BP] 
0036    34 80                     XOR         AL,0x80 
0038    04 80                     ADD         AL,0x80 
003A    98                        CBW         
003B    21 C2                     AND         DX,AX 
003D    8A 44 02                  MOV         AL,byte ptr 0x2[SI] 
0040    34 80                     XOR         AL,0x80 
0042    04 80                     ADD         AL,0x80 
0044    98                        CBW         
0045    09 D0                     OR          AX,DX 
0047    80 66 FA 00               AND         byte ptr -0x6[BP],0x00 
004B    08 46 FA                  OR          byte ptr -0x6[BP],AL 
004E                          L$1:
004E    8A 47 01                  MOV         AL,byte ptr 0x1[BX] 
0051    D0 E8                     SHR         AL,0x01 
0053    D0 E8                     SHR         AL,0x01 
0055    24 01                     AND         AL,0x01 
0057    74 0A                     JE          L$2 
0059    8A 47 05                  MOV         AL,byte ptr 0x5[BX] 
005C    80 66 FD 00               AND         byte ptr -0x3[BP],0x00 
0060    08 46 FD                  OR          byte ptr -0x3[BP],AL 
0063                          L$2:
0063    8A 47 01                  MOV         AL,byte ptr 0x1[BX] 
0066    24 01                     AND         AL,0x01 
0068    74 0B                     JE          L$3 
006A    8B 47 03                  MOV         AX,word ptr 0x3[BX] 
006D    30 E4                     XOR         AH,AH 
006F    88 66 FB                  MOV         byte ptr -0x5[BP],AH 
0072    09 46 FB                  OR          word ptr -0x5[BP],AX 
0075                          L$3:
0075    8A 47 01                  MOV         AL,byte ptr 0x1[BX] 
0078    D0 E8                     SHR         AL,0x01 
007A    24 01                     AND         AL,0x01 
007C    74 14                     JE          L$4 
007E    8B 56 FB                  MOV         DX,word ptr -0x5[BP] 
0081    30 F6                     XOR         DH,DH 
0083    8B 47 03                  MOV         AX,word ptr 0x3[BX] 
0086    30 E4                     XOR         AH,AH 
0088    01 D0                     ADD         AX,DX 
008A    30 E4                     XOR         AH,AH 
008C    88 76 FB                  MOV         byte ptr -0x5[BP],DH 
008F    09 46 FB                  OR          word ptr -0x5[BP],AX 
0092                          L$4:
0092    B1 03                     MOV         CL,0x03 
0094    8A 47 01                  MOV         AL,byte ptr 0x1[BX] 
0097    D2 E8                     SHR         AL,CL 
0099    24 01                     AND         AL,0x01 
009B    74 06                     JE          L$5 
009D    8A 47 06                  MOV         AL,byte ptr 0x6[BX] 
00A0    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
00A3                          L$5:
00A3    8C D1                     MOV         CX,SS 
00A5    8D 5E FA                  LEA         BX,-0x6[BP] 
00A8    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
00AB    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
00AE    9A 00 00 00 00            CALL        void far Node::SetStyle( ElementStyle const far & ) 
00B3                          L$6:
00B3    89 EC                     MOV         SP,BP 
00B5    5D                        POP         BP 
00B6    5F                        POP         DI 
00B7    5E                        POP         SI 
00B8    CB                        RETF        

Routine Size: 185 bytes,    Routine Base: StyNode_TEXT + 0000

00B9                          void far StyleNode::GenerateLayout( Layout far &, Node far * ):
00B9    55                        PUSH        BP 
00BA    89 E5                     MOV         BP,SP 
00BC    89 D8                     MOV         AX,BX 
00BE    89 CA                     MOV         DX,CX 
00C0    C5 5E 06                  LDS         BX,dword ptr 0x6[BP] 
00C3    8A 5F 15                  MOV         BL,byte ptr 0x15[BX] 
00C6    D0 EB                     SHR         BL,0x01 
00C8    D0 EB                     SHR         BL,0x01 
00CA    80 E3 01                  AND         BL,0x01 
00CD    74 05                     JE          L$7 
00CF    9A 00 00 00 00            CALL        void far Layout::BreakNewLine() 
00D4                          L$7:
00D4    5D                        POP         BP 
00D5    CA 04 00                  RETF        0x0004 

Routine Size: 31 bytes,    Routine Base: StyNode_TEXT + 00B9

00D8                          StyleNode::Data far * far StyleNode::Construct( Allocator far & ):
00D8    EA 00 00 00 00            JMP         StyleNode::Data far * far Allocator::Alloc<StyleNode::Data far >() 

Routine Size: 5 bytes,    Routine Base: StyNode_TEXT + 00D8

00DD                          StyleNode::Data far * far StyleNode::ConstructFontStyle( Allocator far &, FontStyle::Type, int ):
00DD    56                        PUSH        SI 
00DE    57                        PUSH        DI 
00DF    55                        PUSH        BP 
00E0    89 E5                     MOV         BP,SP 
00E2    50                        PUSH        AX 
00E3    88 5E FE                  MOV         byte ptr -0x2[BP],BL 
00E6    9A 00 00 00 00            CALL        StyleNode::Data far * far Allocator::Alloc<StyleNode::Data far >() 
00EB    89 C6                     MOV         SI,AX 
00ED    89 D7                     MOV         DI,DX 
00EF    85 D2                     TEST        DX,DX 
00F1    75 04                     JNE         L$8 
00F3    85 C0                     TEST        AX,AX 
00F5    74 27                     JE          L$10 
00F7                          L$8:
00F7    8E DA                     MOV         DS,DX 
00F9    8D 5C 14                  LEA         BX,0x14[SI] 
00FC    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
00FF    88 07                     MOV         byte ptr [BX],AL 
0101    80 67 02 00               AND         byte ptr 0x2[BX],0x00 
0105    08 47 02                  OR          byte ptr 0x2[BX],AL 
0108    85 C9                     TEST        CX,CX 
010A    7C 0C                     JL          L$9 
010C    80 4F 01 01               OR          byte ptr 0x1[BX],0x01 
0110    30 ED                     XOR         CH,CH 
0112    88 6F 03                  MOV         byte ptr 0x3[BX],CH 
0115    09 4F 03                  OR          word ptr 0x3[BX],CX 
0118                          L$9:
0118    89 F0                     MOV         AX,SI 
011A    89 FA                     MOV         DX,DI 
011C    EB 95                     JMP         L$6 
011E                          L$10:
011E    31 C0                     XOR         AX,AX 
0120    31 D2                     XOR         DX,DX 
0122    EB 8F                     JMP         L$6 

Routine Size: 71 bytes,    Routine Base: StyNode_TEXT + 00DD

0124                          StyleNode::Data far * far StyleNode::ConstructFontSize( Allocator far &, int ):
0124    51                        PUSH        CX 
0125    89 D9                     MOV         CX,BX 
0127    9A 00 00 00 00            CALL        StyleNode::Data far * far Allocator::Alloc<StyleNode::Data far >() 
012C    85 D2                     TEST        DX,DX 
012E    75 04                     JNE         L$11 
0130    85 C0                     TEST        AX,AX 
0132    74 15                     JE          L$12 
0134                          L$11:
0134    8E DA                     MOV         DS,DX 
0136    89 C3                     MOV         BX,AX 
0138    83 C3 14                  ADD         BX,0x0014 
013B    80 4F 01 01               OR          byte ptr 0x1[BX],0x01 
013F    30 ED                     XOR         CH,CH 
0141    88 6F 03                  MOV         byte ptr 0x3[BX],CH 
0144    09 4F 03                  OR          word ptr 0x3[BX],CX 
0147    59                        POP         CX 
0148    CB                        RETF        
0149                          L$12:
0149    31 C0                     XOR         AX,AX 
014B    31 D2                     XOR         DX,DX 
014D    59                        POP         CX 
014E    CB                        RETF        

Routine Size: 43 bytes,    Routine Base: StyNode_TEXT + 0124

014F                          StyleNode::Data far * far StyleNode::ConstructAlignment( Allocator far &, ElementAlignment::Type ):
014F    51                        PUSH        CX 
0150    88 D9                     MOV         CL,BL 
0152    9A 00 00 00 00            CALL        StyleNode::Data far * far Allocator::Alloc<StyleNode::Data far >() 
0157    85 D2                     TEST        DX,DX 
0159    75 04                     JNE         L$13 
015B    85 C0                     TEST        AX,AX 
015D    74 14                     JE          L$14 
015F                          L$13:
015F    8E DA                     MOV         DS,DX 
0161    89 C3                     MOV         BX,AX 
0163    83 C3 14                  ADD         BX,0x0014 
0166    80 4F 01 04               OR          byte ptr 0x1[BX],0x04 
016A    80 67 05 00               AND         byte ptr 0x5[BX],0x00 
016E    08 4F 05                  OR          byte ptr 0x5[BX],CL 
0171    59                        POP         CX 
0172    CB                        RETF        
0173                          L$14:
0173    31 C0                     XOR         AX,AX 
0175    31 D2                     XOR         DX,DX 
0177    59                        POP         CX 
0178    CB                        RETF        

Routine Size: 42 bytes,    Routine Base: StyNode_TEXT + 014F

No disassembly errors

List of external references

SYMBOL
-------
ElementStyle const far & far Node::GetStyle()
			000F 
StyleNode::Data far * far Allocator::Alloc<StyleNode::Data far >()
			00D9 00E7 0128 0153 
void far Layout::BreakNewLine()
			00D0 
void far Node::SetStyle( ElementStyle const far & )
			00AF 

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 BYTE USE16 00000000 bytes

Segment: _DATA BYTE USE16 00000000 bytes

Segment: _BSS BYTE USE16 00000000 bytes

BSS Size: 0 bytes

Segment: StyNode_DATA1 PARA USE16 00000000 bytes

File contains no line numbers.
Comdat: StyleNode::Data far * far Allocator::Alloc<StyleNode::Data far >() SEGMENT ANY 'StyNode_TEXT' 00000050 bytes
0000                          StyleNode::Data far * far Allocator::Alloc<StyleNode::Data far >():
0000    53                        PUSH        BX 
0001    51                        PUSH        CX 
0002    56                        PUSH        SI 
0003    57                        PUSH        DI 
0004    89 C6                     MOV         SI,AX 
0006    8E DA                     MOV         DS,DX 
0008    C4 3C                     LES         DI,dword ptr [SI] 
000A    BB 1B 00                  MOV         BX,0x001b 
000D    26 FF 1D                  CALL        dword ptr ES:[DI] 
0010    85 D2                     TEST        DX,DX 
0012    75 04                     JNE         L$15 
0014    85 C0                     TEST        AX,AX 
0016    74 2F                     JE          L$17 
0018                          L$15:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 1B 00                  MOV         AX,0x001b 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    85 D2                     TEST        DX,DX 
0026    75 04                     JNE         L$16 
0028    85 C0                     TEST        AX,AX 
002A    74 1F                     JE          L$18 
002C                          L$16:
002C    BB 05 00                  MOV         BX,0x0005 
002F    9A 00 00 00 00            CALL        far Node::Node( Node::Type ) 
0034    8E DA                     MOV         DS,DX 
0036    89 C6                     MOV         SI,AX 
0038    83 C6 14                  ADD         SI,0x0014 
003B    C6 04 00                  MOV         byte ptr [SI],0x00 
003E    C6 44 01 00               MOV         byte ptr 0x1[SI],0x00 
0042    8D 44 EC                  LEA         AX,-0x14[SI] 
0045    EB 04                     JMP         L$18 
0047                          L$17:
0047    31 C0                     XOR         AX,AX 
0049    31 D2                     XOR         DX,DX 
004B                          L$18:
004B    5F                        POP         DI 
004C    5E                        POP         SI 
004D    59                        POP         CX 
004E    5B                        POP         BX 
004F    CB                        RETF        

Routine Size: 80 bytes,    Routine Base: W?Alloc$::1f$Data$:StyleNode$$:Allocator$f()pf$1:2$ + 0000

No disassembly errors

List of external references

SYMBOL
-------
far Node::Node( Node::Type )
			0030 
void far * far operator new( int unsigned, void far * )
			0020 

File contains no line numbers.
Comdat: Stack<Coord far >::Entry far * far Allocator::Alloc<Stack<Coord far >::Entry far >() SEGMENT ANY 'StyNode_TEXT' 0000002F bytes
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
0012    75 04                     JNE         L$19 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$20 
0018                          L$19:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$21 
0026                          L$20:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$21:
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
Comdat: Stack<LayoutParams far >::Entry far * far Allocator::Alloc<Stack<LayoutParams far >::Entry far >() SEGMENT ANY 'StyNode_TEXT' 0000002F bytes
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
0012    75 04                     JNE         L$22 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$23 
0018                          L$22:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$24 
0026                          L$23:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$24:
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
StyleNode::Data far * far StyleNode::Construct( Allocator far & )
			StyNode_TEXT		000000D8
StyleNode::Data far * far StyleNode::ConstructAlignment( Allocator far &, ElementAlignment::Type )
			StyNode_TEXT		0000014F
StyleNode::Data far * far StyleNode::ConstructFontSize( Allocator far &, int )
			StyNode_TEXT		00000124
StyleNode::Data far * far StyleNode::ConstructFontStyle( Allocator far &, FontStyle::Type, int )
			StyNode_TEXT		000000DD
void far StyleNode::ApplyStyle( Node far * )
			StyNode_TEXT		00000000
void far StyleNode::GenerateLayout( Layout far &, Node far * )
			StyNode_TEXT		000000B9
