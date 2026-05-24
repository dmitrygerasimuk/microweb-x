Module: F:\DOS\MICROWEB\dev\src\Nodes\Status.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: Status_TEXT BYTE USE16 000001BB bytes
0000                          StatusBarNode::Data far * far StatusBarNode::Construct( Allocator far & ):
0000    EA 00 00 00 00            JMP         StatusBarNode::Data far * far Allocator::Alloc<StatusBarNode::Data far >() 

Routine Size: 5 bytes,    Routine Base: Status_TEXT + 0000

0005                          void far StatusBarNode::Draw( DrawContext far &, Node far * ):
0005    56                        PUSH        SI 
0006    57                        PUSH        DI 
0007    55                        PUSH        BP 
0008    89 E5                     MOV         BP,SP 
000A    83 EC 10                  SUB         SP,0x0010 
000D    53                        PUSH        BX 
000E    51                        PUSH        CX 
000F    8B 76 0A                  MOV         SI,word ptr 0xa[BP] 
0012    89 F0                     MOV         AX,SI 
0014    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
0017    9A 00 00 00 00            CALL        Font far * far Node::GetStyleFont() 
001C    89 46 F8                  MOV         word ptr -0x8[BP],AX 
001F    89 56 FA                  MOV         word ptr -0x6[BP],DX 
0022    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
0027    8A 47 09                  MOV         AL,byte ptr 0x9[BX] 
002A    88 46 FC                  MOV         byte ptr -0x4[BP],AL 
002D    8A 47 08                  MOV         AL,byte ptr 0x8[BX] 
0030    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
0033    8E D9                     MOV         DS,CX 
0035    8B 5E EE                  MOV         BX,word ptr -0x12[BP] 
0038    C5 3F                     LDS         DI,dword ptr [BX] 
003A    8B 5D 0A                  MOV         BX,word ptr 0xa[DI] 
003D    89 5E F4                  MOV         word ptr -0xc[BP],BX 
0040    8B 45 0C                  MOV         AX,word ptr 0xc[DI] 
0043    89 46 F6                  MOV         word ptr -0xa[BP],AX 
0046    8A 46 FC                  MOV         AL,byte ptr -0x4[BP] 
0049    30 E4                     XOR         AH,AH 
004B    50                        PUSH        AX 
004C    8E 46 0C                  MOV         ES,word ptr 0xc[BP] 
004F    26 FF 74 07               PUSH        word ptr ES:0x7[SI] 
0053    26 FF 74 05               PUSH        word ptr ES:0x5[SI] 
0057    26 FF 74 03               PUSH        word ptr ES:0x3[SI] 
005B    8B 5E EE                  MOV         BX,word ptr -0x12[BP] 
005E    89 F8                     MOV         AX,DI 
0060    8C DA                     MOV         DX,DS 
0062    C5 7E F4                  LDS         DI,dword ptr -0xc[BP] 
0065    FF 5D 04                  CALL        dword ptr 0x4[DI] 
0068    8E 5E EC                  MOV         DS,word ptr -0x14[BP] 
006B    8B 5E EE                  MOV         BX,word ptr -0x12[BP] 
006E    C5 3F                     LDS         DI,dword ptr [BX] 
0070    8B 5D 0A                  MOV         BX,word ptr 0xa[DI] 
0073    89 5E F6                  MOV         word ptr -0xa[BP],BX 
0076    8B 45 0C                  MOV         AX,word ptr 0xc[DI] 
0079    89 46 F4                  MOV         word ptr -0xc[BP],AX 
007C    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
007F    30 E4                     XOR         AH,AH 
0081    50                        PUSH        AX 
0082    8E 46 0C                  MOV         ES,word ptr 0xc[BP] 
0085    26 8B 44 09               MOV         AX,word ptr ES:0x9[SI] 
0089    48                        DEC         AX 
008A    50                        PUSH        AX 
008B    26 FF 74 07               PUSH        word ptr ES:0x7[SI] 
008F    26 8B 44 05               MOV         AX,word ptr ES:0x5[SI] 
0093    40                        INC         AX 
0094    50                        PUSH        AX 
0095    26 FF 74 03               PUSH        word ptr ES:0x3[SI] 
0099    8B 5E EE                  MOV         BX,word ptr -0x12[BP] 
009C    8B 4E EC                  MOV         CX,word ptr -0x14[BP] 
009F    89 F8                     MOV         AX,DI 
00A1    8C DA                     MOV         DX,DS 
00A3    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
00A6    8B 7E F6                  MOV         DI,word ptr -0xa[BP] 
00A9    FF 5D 0C                  CALL        dword ptr 0xc[DI] 
00AC    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
00AF    8D 5C 78                  LEA         BX,0x78[SI] 
00B2    80 3F 00                  CMP         byte ptr [BX],0x00 
00B5    74 08                     JE          L$1 
00B7    8C 5E F2                  MOV         word ptr -0xe[BP],DS 
00BA    8D 4C 78                  LEA         CX,0x78[SI] 
00BD    EB 06                     JMP         L$2 
00BF                          L$1:
00BF    8C 5E F2                  MOV         word ptr -0xe[BP],DS 
00C2    8D 4C 14                  LEA         CX,0x14[SI] 
00C5                          L$2:
00C5    8E 5E EC                  MOV         DS,word ptr -0x14[BP] 
00C8    8B 5E EE                  MOV         BX,word ptr -0x12[BP] 
00CB    8B 3F                     MOV         DI,word ptr [BX] 
00CD    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
00D0    89 46 F0                  MOV         word ptr -0x10[BP],AX 
00D3    8E D8                     MOV         DS,AX 
00D5    8B 5D 0A                  MOV         BX,word ptr 0xa[DI] 
00D8    89 5E F4                  MOV         word ptr -0xc[BP],BX 
00DB    8B 45 0C                  MOV         AX,word ptr 0xc[DI] 
00DE    89 46 F6                  MOV         word ptr -0xa[BP],AX 
00E1    89 F0                     MOV         AX,SI 
00E3    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
00E6    9A 00 00 00 00            CALL        ElementStyle const far & far Node::GetStyle() 
00EB    89 C3                     MOV         BX,AX 
00ED    8E DA                     MOV         DS,DX 
00EF    8A 07                     MOV         AL,byte ptr [BX] 
00F1    34 80                     XOR         AL,0x80 
00F3    04 80                     ADD         AL,0x80 
00F5    98                        CBW         
00F6    50                        PUSH        AX 
00F7    8A 46 FC                  MOV         AL,byte ptr -0x4[BP] 
00FA    30 E4                     XOR         AH,AH 
00FC    50                        PUSH        AX 
00FD    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
0100    8B 44 05                  MOV         AX,word ptr 0x5[SI] 
0103    40                        INC         AX 
0104    50                        PUSH        AX 
0105    8B 44 03                  MOV         AX,word ptr 0x3[SI] 
0108    40                        INC         AX 
0109    50                        PUSH        AX 
010A    FF 76 F2                  PUSH        word ptr -0xe[BP] 
010D    51                        PUSH        CX 
010E    FF 76 FA                  PUSH        word ptr -0x6[BP] 
0111    FF 76 F8                  PUSH        word ptr -0x8[BP] 
0114    8B 5E EE                  MOV         BX,word ptr -0x12[BP] 
0117    8B 4E EC                  MOV         CX,word ptr -0x14[BP] 
011A    89 F8                     MOV         AX,DI 
011C    8B 56 F0                  MOV         DX,word ptr -0x10[BP] 
011F    C5 76 F4                  LDS         SI,dword ptr -0xc[BP] 
0122    FF 5C 14                  CALL        dword ptr 0x14[SI] 
0125    89 EC                     MOV         SP,BP 
0127    5D                        POP         BP 
0128    5F                        POP         DI 
0129    5E                        POP         SI 
012A    CA 04 00                  RETF        0x0004 

Routine Size: 296 bytes,    Routine Base: Status_TEXT + 0005

012D                          void far StatusBarNode::SetStatus( Node far *, char const far *, StatusBarNode::StatusType ):
012D    56                        PUSH        SI 
012E    57                        PUSH        DI 
012F    55                        PUSH        BP 
0130    89 E5                     MOV         BP,SP 
0132    83 EC 06                  SUB         SP,0x0006 
0135    89 C7                     MOV         DI,AX 
0137    89 D6                     MOV         SI,DX 
0139    89 5E FC                  MOV         word ptr -0x4[BP],BX 
013C    89 4E FE                  MOV         word ptr -0x2[BP],CX 
013F    8A 4E 0A                  MOV         CL,byte ptr 0xa[BP] 
0142    8D 5D 14                  LEA         BX,0x14[DI] 
0145    83 7E FE 00               CMP         word ptr -0x2[BP],0x0000 
0149    75 06                     JNE         L$3 
014B    83 7E FC 00               CMP         word ptr -0x4[BP],0x0000 
014F    74 38                     JE          L$4 
0151                          L$3:
0151    B8 60 00                  MOV         AX,0x0060 
0154    50                        PUSH        AX 
0155    88 C8                     MOV         AL,CL 
0157    98                        CBW         
0158    BA 64 00                  MOV         DX,0x0064 
015B    F7 EA                     IMUL        DX 
015D    01 C3                     ADD         BX,AX 
015F    89 5E FA                  MOV         word ptr -0x6[BP],BX 
0162    89 F1                     MOV         CX,SI 
0164    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
0167    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
016A    9A 00 00 00 00            CALL        strncmp_ 
016F    85 C0                     TEST        AX,AX 
0171    74 40                     JE          L$6 
0173    B8 60 00                  MOV         AX,0x0060 
0176    50                        PUSH        AX 
0177    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
017A    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
017D    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
0180    89 F2                     MOV         DX,SI 
0182    9A 00 00 00 00            CALL        strncpy_ 
0187    EB 21                     JMP         L$5 
0189                          L$4:
0189    88 C8                     MOV         AL,CL 
018B    98                        CBW         
018C    BA 64 00                  MOV         DX,0x0064 
018F    F7 EA                     IMUL        DX 
0191    8E DE                     MOV         DS,SI 
0193    01 C3                     ADD         BX,AX 
0195    80 3F 00                  CMP         byte ptr [BX],0x00 
0198    74 19                     JE          L$6 
019A    88 C8                     MOV         AL,CL 
019C    98                        CBW         
019D    BA 64 00                  MOV         DX,0x0064 
01A0    F7 EA                     IMUL        DX 
01A2    8D 5D 14                  LEA         BX,0x14[DI] 
01A5    01 C3                     ADD         BX,AX 
01A7    C6 07 00                  MOV         byte ptr [BX],0x00 
01AA                          L$5:
01AA    89 F8                     MOV         AX,DI 
01AC    89 F2                     MOV         DX,SI 
01AE    9A 00 00 00 00            CALL        void far Node::Redraw() 
01B3                          L$6:
01B3    89 EC                     MOV         SP,BP 
01B5    5D                        POP         BP 
01B6    5F                        POP         DI 
01B7    5E                        POP         SI 
01B8    CA 02 00                  RETF        0x0002 

Routine Size: 142 bytes,    Routine Base: Status_TEXT + 012D

No disassembly errors

List of external references

SYMBOL
-------
ElementStyle const far & far Node::GetStyle()
			00E7 
Font far * far Node::GetStyleFont()
			0018 
StatusBarNode::Data far * far Allocator::Alloc<StatusBarNode::Data far >()
			0001 
strncmp_		016B 
strncpy_		0183 
VideoDriver far * far Platform::video
			0025 
void far Node::Redraw()	01AF 

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 BYTE USE16 00000000 bytes

Segment: _DATA PARA USE16 00000000 bytes

Segment: _BSS PARA USE16 00000000 bytes

BSS Size: 0 bytes

Segment: Status_DATA1 PARA USE16 00000000 bytes

File contains no line numbers.
Comdat: far StatusBarNode::Data::Message::Message() SEGMENT ANY 'Status_TEXT' 00000014 bytes
0000                          L$7:
0000                          far StatusBarNode::Data::Message::Message():
0000    53                        PUSH        BX 
0001    89 C3                     MOV         BX,AX 
0003    8E DA                     MOV         DS,DX 
0005    C6 07 00                  MOV         byte ptr [BX],0x00 
0008    C7 47 62 2E 00            MOV         word ptr 0x62[BX],0x002e 
000D    C7 47 60 2E 2E            MOV         word ptr 0x60[BX],0x2e2e 
0012    5B                        POP         BX 
0013    CB                        RETF        

Routine Size: 20 bytes,    Routine Base: W?$ct:Message$:Data$:StatusBarNode$f()_ + 0000

No disassembly errors

List of external references

SYMBOL
-------

File contains no line numbers.
Comdat: StatusBarNode::Data far * far Allocator::Alloc<StatusBarNode::Data far >() SEGMENT ANY 'Status_TEXT' 00000055 bytes
0000                          StatusBarNode::Data far * far Allocator::Alloc<StatusBarNode::Data far >():
0000    53                        PUSH        BX 
0001    51                        PUSH        CX 
0002    56                        PUSH        SI 
0003    57                        PUSH        DI 
0004    89 C6                     MOV         SI,AX 
0006    8E DA                     MOV         DS,DX 
0008    C4 3C                     LES         DI,dword ptr [SI] 
000A    BB DC 00                  MOV         BX,0x00dc 
000D    26 FF 1D                  CALL        dword ptr ES:[DI] 
0010    85 D2                     TEST        DX,DX 
0012    75 04                     JNE         L$8 
0014    85 C0                     TEST        AX,AX 
0016    74 34                     JE          L$10 
0018                          L$8:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 DC 00                  MOV         AX,0x00dc 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    85 D2                     TEST        DX,DX 
0026    75 04                     JNE         L$9 
0028    85 C0                     TEST        AX,AX 
002A    74 24                     JE          L$11 
002C                          L$9:
002C    BB 0B 00                  MOV         BX,0x000b 
002F    9A 00 00 00 00            CALL        far Node::Node( Node::Type ) 
0034    BE 00 00                  MOV         SI,seg char unsigned const far __typesig[] 
0037    56                        PUSH        SI 
0038    BE 00 00                  MOV         SI,offset char unsigned const far __typesig[] 
003B    56                        PUSH        SI 
003C    05 14 00                  ADD         AX,0x0014 
003F    BB 02 00                  MOV         BX,0x0002 
0042    9A 00 00 00 00            CALL        __wcpp_4_ctor_array__ 
0047    2D 14 00                  SUB         AX,0x0014 
004A    EB 04                     JMP         L$11 
004C                          L$10:
004C    31 C0                     XOR         AX,AX 
004E    31 D2                     XOR         DX,DX 
0050                          L$11:
0050    5F                        POP         DI 
0051    5E                        POP         SI 
0052    59                        POP         CX 
0053    5B                        POP         BX 
0054    CB                        RETF        

Routine Size: 85 bytes,    Routine Base: W?Alloc$::1f$Data$:StatusBarNode$$:Allocator$f()pf$1:2$ + 0000

No disassembly errors

List of external references

SYMBOL
-------
__wcpp_4_ctor_array__	0043 
char unsigned const far __typesig[]
			0035 0039 
far Node::Node( Node::Type )
			0030 
void far * far operator new( int unsigned, void far * )
			0020 

Segment: Status_DATA2 BYTE USE16 00000000 bytes

File contains no line numbers.
Comdat: Stack<Coord far >::Entry far * far Allocator::Alloc<Stack<Coord far >::Entry far >() SEGMENT ANY 'Status_TEXT' 0000002F bytes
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
0012    75 04                     JNE         L$12 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$13 
0018                          L$12:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$14 
0026                          L$13:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$14:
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
Comdat: Stack<LayoutParams far >::Entry far * far Allocator::Alloc<Stack<LayoutParams far >::Entry far >() SEGMENT ANY 'Status_TEXT' 0000002F bytes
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
0012    75 04                     JNE         L$15 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$16 
0018                          L$15:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$17 
0026                          L$16:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$17:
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

Comdat: char unsigned const far __typesig[] SEGMENT ANY 'Status_DATA1' 00000016 bytes
0000                          char unsigned const far __typesig[]:
0000    00 01 02 00                                     ....
0004    00 00 00 00                                     DD	L$7
0008    00 00 00 00                                     DD	far StatusBarNode::Data::Message::Message( StatusBarNode::Data::Message const far & )
000C    00 00 00 00                                     DD	far StatusBarNode::Data::Message::~Message()
0010    64 00                                           d.
0012    04 00 00 00                                     DD	char unsigned far __typeid[]+0x4

Comdat: char unsigned far __typeid[] SEGMENT ANY 'Status_DATA2' 00000024 bytes
0000                          char unsigned far __typeid[]:
0000    00 00 00 00 24 4D 65 73 73 61 67 65 24 3A 44 61 ....$Message$:Da
0010    74 61 24 3A 53 74 61 74 75 73 42 61 72 4E 6F 64 ta$:StatusBarNod
0020    65 24 24 00                                     e$$.

List of public symbols

SYMBOL			SECTION			OFFSET
--------------------------------------------------------
StatusBarNode::Data far * far StatusBarNode::Construct( Allocator far & )
			Status_TEXT		00000000
void far StatusBarNode::Draw( DrawContext far &, Node far * )
			Status_TEXT		00000005
void far StatusBarNode::SetStatus( Node far *, char const far *, StatusBarNode::StatusType )
			Status_TEXT		0000012D
