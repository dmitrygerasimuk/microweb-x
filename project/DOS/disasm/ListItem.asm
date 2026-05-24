Module: F:\DOS\MICROWEB\dev\src\Nodes\ListItem.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: ListItem_TEXT BYTE USE16 0000031C bytes
0000                          ListNode::Data far * far ListNode::Construct( Allocator far & ):
0000    EA 00 00 00 00            JMP         ListNode::Data far * far Allocator::Alloc<ListNode::Data far >() 

Routine Size: 5 bytes,    Routine Base: ListItem_TEXT + 0000

0005                          void far ListNode::BeginLayoutContext( Layout far &, Node far * ):
0005    56                        PUSH        SI 
0006    57                        PUSH        DI 
0007    55                        PUSH        BP 
0008    89 E5                     MOV         BP,SP 
000A    50                        PUSH        AX 
000B    53                        PUSH        BX 
000C    51                        PUSH        CX 
000D    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
0010    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
0013    9A 00 00 00 00            CALL        Font far * far Node::GetStyleFont() 
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
001F    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
0022    9A 00 00 00 00            CALL        void far Layout::BreakNewLine() 
0027    8E D9                     MOV         DS,CX 
0029    8A 87 60 04               MOV         AL,byte ptr 0x460[BX] 
002D    30 E4                     XOR         AH,AH 
002F    99                        CWD         
0030    2B C2                     SUB         AX,DX 
0032    D1 F8                     SAR         AX,0x01 
0034    89 C3                     MOV         BX,AX 
0036    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
0039    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
003C    9A 00 00 00 00            CALL        void far Layout::PadVertical( int ) 
0041    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
0044    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
0047    83 C3 2C                  ADD         BX,0x002c 
004A    8E D9                     MOV         DS,CX 
004C    C5 37                     LDS         SI,dword ptr [BX] 
004E    8B 44 04                  MOV         AX,word ptr 0x4[SI] 
0051    8B 54 06                  MOV         DX,word ptr 0x6[SI] 
0054    85 D2                     TEST        DX,DX 
0056    75 04                     JNE         L$1 
0058    85 C0                     TEST        AX,AX 
005A    74 20                     JE          L$2 
005C                          L$1:
005C    89 C7                     MOV         DI,AX 
005E    8E C2                     MOV         ES,DX 
0060    8B 14                     MOV         DX,word ptr [SI] 
0062    8B 44 02                  MOV         AX,word ptr 0x2[SI] 
0065    26 89 15                  MOV         word ptr ES:[DI],DX 
0068    26 89 45 02               MOV         word ptr ES:0x2[DI],AX 
006C    8E D9                     MOV         DS,CX 
006E    C5 37                     LDS         SI,dword ptr [BX] 
0070    8B 54 04                  MOV         DX,word ptr 0x4[SI] 
0073    8B 44 06                  MOV         AX,word ptr 0x6[SI] 
0076    8E D9                     MOV         DS,CX 
0078    89 17                     MOV         word ptr [BX],DX 
007A    EB 56                     JMP         L$4 
007C                          L$2:
007C    8E D9                     MOV         DS,CX 
007E    8B 47 10                  MOV         AX,word ptr 0x10[BX] 
0081    8B 57 12                  MOV         DX,word ptr 0x12[BX] 
0084    9A 00 00 00 00            CALL        Stack<LayoutParams far >::Entry far * far Allocator::Alloc<Stack<LayoutParams far >::Entry far >() 
0089    89 C6                     MOV         SI,AX 
008B    89 56 FE                  MOV         word ptr -0x2[BP],DX 
008E    85 D2                     TEST        DX,DX 
0090    75 04                     JNE         L$3 
0092    85 C0                     TEST        AX,AX 
0094    74 3F                     JE          L$5 
0096                          L$3:
0096    8E D9                     MOV         DS,CX 
0098    C5 3F                     LDS         DI,dword ptr [BX] 
009A    89 45 04                  MOV         word ptr 0x4[DI],AX 
009D    89 55 06                  MOV         word ptr 0x6[DI],DX 
00A0    8E D9                     MOV         DS,CX 
00A2    8B 07                     MOV         AX,word ptr [BX] 
00A4    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
00A7    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
00AA    89 44 08                  MOV         word ptr 0x8[SI],AX 
00AD    89 54 0A                  MOV         word ptr 0xa[SI],DX 
00B0    C7 44 04 00 00            MOV         word ptr 0x4[SI],0x0000 
00B5    C7 44 06 00 00            MOV         word ptr 0x6[SI],0x0000 
00BA    8E D9                     MOV         DS,CX 
00BC    C5 3F                     LDS         DI,dword ptr [BX] 
00BE    8B 15                     MOV         DX,word ptr [DI] 
00C0    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
00C3    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
00C6    89 14                     MOV         word ptr [SI],DX 
00C8    89 44 02                  MOV         word ptr 0x2[SI],AX 
00CB    8E D9                     MOV         DS,CX 
00CD    89 37                     MOV         word ptr [BX],SI 
00CF    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
00D2                          L$4:
00D2    89 47 02                  MOV         word ptr 0x2[BX],AX 
00D5                          L$5:
00D5    31 C9                     XOR         CX,CX 
00D7    BB 10 00                  MOV         BX,0x0010 
00DA    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
00DD    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
00E0                          L$6:
00E0    9A 00 00 00 00            CALL        void far Layout::PadHorizontal( int, int ) 
00E5                          L$7:
00E5    89 EC                     MOV         SP,BP 
00E7                          L$8:
00E7    5D                        POP         BP 
00E8    5F                        POP         DI 
00E9    5E                        POP         SI 
00EA    CA 04 00                  RETF        0x0004 

Routine Size: 232 bytes,    Routine Base: ListItem_TEXT + 0005

00ED                          void far ListNode::EndLayoutContext( Layout far &, Node far * ):
00ED    56                        PUSH        SI 
00EE    57                        PUSH        DI 
00EF    55                        PUSH        BP 
00F0    89 E5                     MOV         BP,SP 
00F2    50                        PUSH        AX 
00F3    50                        PUSH        AX 
00F4    89 DF                     MOV         DI,BX 
00F6    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
00F9    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
00FC    9A 00 00 00 00            CALL        Font far * far Node::GetStyleFont() 
0101    89 46 FC                  MOV         word ptr -0x4[BP],AX 
0104    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0107    8E D9                     MOV         DS,CX 
0109    83 C3 2C                  ADD         BX,0x002c 
010C    C4 37                     LES         SI,dword ptr [BX] 
010E    26 8B 44 08               MOV         AX,word ptr ES:0x8[SI] 
0112    26 8B 54 0A               MOV         DX,word ptr ES:0xa[SI] 
0116    85 D2                     TEST        DX,DX 
0118    75 04                     JNE         L$9 
011A    85 C0                     TEST        AX,AX 
011C    74 05                     JE          L$10 
011E                          L$9:
011E    89 07                     MOV         word ptr [BX],AX 
0120    89 57 02                  MOV         word ptr 0x2[BX],DX 
0123                          L$10:
0123    89 F8                     MOV         AX,DI 
0125    89 CA                     MOV         DX,CX 
0127    9A 00 00 00 00            CALL        void far Layout::BreakNewLine() 
012C    C5 5E FC                  LDS         BX,dword ptr -0x4[BP] 
012F    8A 87 60 04               MOV         AL,byte ptr 0x460[BX] 
0133    30 E4                     XOR         AH,AH 
0135    99                        CWD         
0136    2B C2                     SUB         AX,DX 
0138    D1 F8                     SAR         AX,0x01 
013A    89 C3                     MOV         BX,AX 
013C    89 F8                     MOV         AX,DI 
013E    89 CA                     MOV         DX,CX 
0140    9A 00 00 00 00            CALL        void far Layout::PadVertical( int ) 
0145    EB 9E                     JMP         L$7 

Routine Size: 90 bytes,    Routine Base: ListItem_TEXT + 00ED

0147                          ListItemNode::Data far * far ListItemNode::Construct( Allocator far & ):
0147    EA 00 00 00 00            JMP         ListItemNode::Data far * far Allocator::Alloc<ListItemNode::Data far >() 

Routine Size: 5 bytes,    Routine Base: ListItem_TEXT + 0147

014C                          void far ListItemNode::Draw( DrawContext far &, Node far * ):
014C    56                        PUSH        SI 
014D    57                        PUSH        DI 
014E    55                        PUSH        BP 
014F    89 E5                     MOV         BP,SP 
0151    83 EC 0C                  SUB         SP,0x000c 
0154    51                        PUSH        CX 
0155    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
0158    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
015B    9A 00 00 00 00            CALL        Font far * far Node::GetStyleFont() 
0160    89 C1                     MOV         CX,AX 
0162    89 56 FA                  MOV         word ptr -0x6[BP],DX 
0165    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
0168    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
016B    9A 00 00 00 00            CALL        ElementStyle const far & far Node::GetStyle() 
0170    16                        PUSH        SS 
0171    07                        POP         ES 
0172    8D 7E F4                  LEA         DI,-0xc[BP] 
0175    8E DA                     MOV         DS,DX 
0177    89 C6                     MOV         SI,AX 
0179    A5                        MOVSW       
017A    A5                        MOVSW       
017B    A4                        MOVSB       
017C    83 7E 0C 00               CMP         word ptr 0xc[BP],0x0000 
0180    75 09                     JNE         L$12 
0182    83 7E 0A 00               CMP         word ptr 0xa[BP],0x0000 
0186    75 03                     JNE         L$12 
0188                          L$11:
0188    E9 5A FF                  JMP         L$7 
018B                          L$12:
018B    8E 5E F2                  MOV         DS,word ptr -0xe[BP] 
018E    C5 37                     LDS         SI,dword ptr [BX] 
0190    8B 44 0A                  MOV         AX,word ptr 0xa[SI] 
0193    89 46 FE                  MOV         word ptr -0x2[BP],AX 
0196    8B 44 0C                  MOV         AX,word ptr 0xc[SI] 
0199    89 46 FC                  MOV         word ptr -0x4[BP],AX 
019C    31 C0                     XOR         AX,AX 
019E    50                        PUSH        AX 
019F    8A 46 F8                  MOV         AL,byte ptr -0x8[BP] 
01A2    50                        PUSH        AX 
01A3    C4 7E 0A                  LES         DI,dword ptr 0xa[BP] 
01A6    26 FF 75 05               PUSH        word ptr ES:0x5[DI] 
01AA    26 FF 75 03               PUSH        word ptr ES:0x3[DI] 
01AE    B8 00 00                  MOV         AX,ListItem_DATA2 
01B1    50                        PUSH        AX 
01B2    B8 00 00                  MOV         AX,offset L$19 
01B5    50                        PUSH        AX 
01B6    FF 76 FA                  PUSH        word ptr -0x6[BP] 
01B9    51                        PUSH        CX 
01BA    8B 4E F2                  MOV         CX,word ptr -0xe[BP] 
01BD    89 F0                     MOV         AX,SI 
01BF    8C DA                     MOV         DX,DS 
01C1    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
01C4    8B 76 FE                  MOV         SI,word ptr -0x2[BP] 
01C7    FF 5C 14                  CALL        dword ptr 0x14[SI] 
01CA    EB BC                     JMP         L$11 

Routine Size: 128 bytes,    Routine Base: ListItem_TEXT + 014C

01CC                          void far ListItemNode::BeginLayoutContext( Layout far &, Node far * ):
01CC    56                        PUSH        SI 
01CD    57                        PUSH        DI 
01CE    55                        PUSH        BP 
01CF    89 E5                     MOV         BP,SP 
01D1    83 EC 06                  SUB         SP,0x0006 
01D4    53                        PUSH        BX 
01D5    51                        PUSH        CX 
01D6    8B 7E 0A                  MOV         DI,word ptr 0xa[BP] 
01D9    89 F8                     MOV         AX,DI 
01DB    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
01DE    9A 00 00 00 00            CALL        Font far * far Node::GetStyleFont() 
01E3    89 46 FA                  MOV         word ptr -0x6[BP],AX 
01E6    89 56 FC                  MOV         word ptr -0x4[BP],DX 
01E9    89 D8                     MOV         AX,BX 
01EB    89 CA                     MOV         DX,CX 
01ED    9A 00 00 00 00            CALL        void far Layout::BreakNewLine() 
01F2    8E D9                     MOV         DS,CX 
01F4    8D 77 14                  LEA         SI,0x14[BX] 
01F7    C4 1C                     LES         BX,dword ptr [SI] 
01F9    26 8B 0F                  MOV         CX,word ptr ES:[BX] 
01FC    26 8B 47 02               MOV         AX,word ptr ES:0x2[BX] 
0200    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
0203    8B 57 28                  MOV         DX,word ptr 0x28[BX] 
0206    01 D0                     ADD         AX,DX 
0208    8E 46 0C                  MOV         ES,word ptr 0xc[BP] 
020B    26 89 4D 03               MOV         word ptr ES:0x3[DI],CX 
020F    26 89 45 05               MOV         word ptr ES:0x5[DI],AX 
0213    8C D9                     MOV         CX,DS 
0215    83 C3 2C                  ADD         BX,0x002c 
0218    C4 07                     LES         AX,dword ptr [BX] 
021A    C5 14                     LDS         DX,dword ptr [SI] 
021C    89 C6                     MOV         SI,AX 
021E    26 8B 44 02               MOV         AX,word ptr ES:0x2[SI] 
0222    89 D6                     MOV         SI,DX 
0224    2B 04                     SUB         AX,word ptr [SI] 
0226    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
0229    89 45 07                  MOV         word ptr 0x7[DI],AX 
022C    8E D9                     MOV         DS,CX 
022E    C5 37                     LDS         SI,dword ptr [BX] 
0230    8B 44 04                  MOV         AX,word ptr 0x4[SI] 
0233    8B 54 06                  MOV         DX,word ptr 0x6[SI] 
0236    85 D2                     TEST        DX,DX 
0238    75 04                     JNE         L$13 
023A    85 C0                     TEST        AX,AX 
023C    74 23                     JE          L$14 
023E                          L$13:
023E    89 C7                     MOV         DI,AX 
0240    8E C2                     MOV         ES,DX 
0242    8B 14                     MOV         DX,word ptr [SI] 
0244    8B 44 02                  MOV         AX,word ptr 0x2[SI] 
0247    26 89 15                  MOV         word ptr ES:[DI],DX 
024A    26 89 45 02               MOV         word ptr ES:0x2[DI],AX 
024E    8E D9                     MOV         DS,CX 
0250    C5 37                     LDS         SI,dword ptr [BX] 
0252    8B 44 04                  MOV         AX,word ptr 0x4[SI] 
0255    8B 54 06                  MOV         DX,word ptr 0x6[SI] 
0258    8E D9                     MOV         DS,CX 
025A    89 07                     MOV         word ptr [BX],AX 
025C    89 57 02                  MOV         word ptr 0x2[BX],DX 
025F    EB 59                     JMP         L$16 
0261                          L$14:
0261    8E D9                     MOV         DS,CX 
0263    8B 47 10                  MOV         AX,word ptr 0x10[BX] 
0266    8B 57 12                  MOV         DX,word ptr 0x12[BX] 
0269    9A 00 00 00 00            CALL        Stack<LayoutParams far >::Entry far * far Allocator::Alloc<Stack<LayoutParams far >::Entry far >() 
026E    89 C6                     MOV         SI,AX 
0270    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0273    85 D2                     TEST        DX,DX 
0275    75 04                     JNE         L$15 
0277    85 C0                     TEST        AX,AX 
0279    74 3F                     JE          L$16 
027B                          L$15:
027B    8E D9                     MOV         DS,CX 
027D    C5 3F                     LDS         DI,dword ptr [BX] 
027F    89 45 04                  MOV         word ptr 0x4[DI],AX 
0282    89 55 06                  MOV         word ptr 0x6[DI],DX 
0285    8E D9                     MOV         DS,CX 
0287    8B 07                     MOV         AX,word ptr [BX] 
0289    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
028C    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
028F    89 44 08                  MOV         word ptr 0x8[SI],AX 
0292    89 54 0A                  MOV         word ptr 0xa[SI],DX 
0295    C7 44 04 00 00            MOV         word ptr 0x4[SI],0x0000 
029A    C7 44 06 00 00            MOV         word ptr 0x6[SI],0x0000 
029F    8E D9                     MOV         DS,CX 
02A1    C5 3F                     LDS         DI,dword ptr [BX] 
02A3    8B 05                     MOV         AX,word ptr [DI] 
02A5    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
02A8    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
02AB    89 04                     MOV         word ptr [SI],AX 
02AD    89 54 02                  MOV         word ptr 0x2[SI],DX 
02B0    8E D9                     MOV         DS,CX 
02B2    89 37                     MOV         word ptr [BX],SI 
02B4    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
02B7    89 47 02                  MOV         word ptr 0x2[BX],AX 
02BA                          L$16:
02BA    31 C9                     XOR         CX,CX 
02BC    BB 95 00                  MOV         BX,0x0095 
02BF    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
02C2    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
02C5    9A 00 00 00 00            CALL        int far Font::GetGlyphWidth( char, FontStyle::Type ) 
02CA    89 C3                     MOV         BX,AX 
02CC    D1 E3                     SHL         BX,0x01 
02CE    31 C9                     XOR         CX,CX 
02D0    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
02D3    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
02D6    E9 07 FE                  JMP         L$6 

Routine Size: 269 bytes,    Routine Base: ListItem_TEXT + 01CC

02D9                          void far ListItemNode::EndLayoutContext( Layout far &, Node far * ):
02D9    56                        PUSH        SI 
02DA    57                        PUSH        DI 
02DB    55                        PUSH        BP 
02DC    89 E5                     MOV         BP,SP 
02DE    89 DF                     MOV         DI,BX 
02E0    8E C1                     MOV         ES,CX 
02E2    8D 77 2C                  LEA         SI,0x2c[BX] 
02E5    26 C5 1C                  LDS         BX,dword ptr ES:[SI] 
02E8    8B 47 08                  MOV         AX,word ptr 0x8[BX] 
02EB    8B 57 0A                  MOV         DX,word ptr 0xa[BX] 
02EE    85 D2                     TEST        DX,DX 
02F0    75 04                     JNE         L$17 
02F2    85 C0                     TEST        AX,AX 
02F4    74 07                     JE          L$18 
02F6                          L$17:
02F6    26 89 04                  MOV         word ptr ES:[SI],AX 
02F9    26 89 54 02               MOV         word ptr ES:0x2[SI],DX 
02FD                          L$18:
02FD    89 F8                     MOV         AX,DI 
02FF    89 CA                     MOV         DX,CX 
0301    9A 00 00 00 00            CALL        void far Layout::BreakNewLine() 
0306    8E D9                     MOV         DS,CX 
0308    8D 5D 14                  LEA         BX,0x14[DI] 
030B    C5 37                     LDS         SI,dword ptr [BX] 
030D    8B 5C 02                  MOV         BX,word ptr 0x2[SI] 
0310    C5 76 0A                  LDS         SI,dword ptr 0xa[BP] 
0313    2B 5C 05                  SUB         BX,word ptr 0x5[SI] 
0316    89 5C 09                  MOV         word ptr 0x9[SI],BX 
0319    E9 CB FD                  JMP         L$8 

Routine Size: 67 bytes,    Routine Base: ListItem_TEXT + 02D9

No disassembly errors

List of external references

SYMBOL
-------
ElementStyle const far & far Node::GetStyle()
			016C 
Font far * far Node::GetStyleFont()
			0014 00FD 015C 01DF 
int far Font::GetGlyphWidth( char, FontStyle::Type )
			02C6 
ListItemNode::Data far * far Allocator::Alloc<ListItemNode::Data far >()
			0148 
ListNode::Data far * far Allocator::Alloc<ListNode::Data far >()
			0001 
Stack<LayoutParams far >::Entry far * far Allocator::Alloc<Stack<LayoutParams far >::Entry far >()
			0085 026A 
void far Layout::BreakNewLine()
			0023 0128 01EE 0302 
void far Layout::PadHorizontal( int, int )
			00E1 
void far Layout::PadVertical( int )
			003D 0141 

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 BYTE USE16 00000000 bytes

Segment: _DATA BYTE USE16 00000000 bytes

Segment: _BSS BYTE USE16 00000000 bytes

BSS Size: 0 bytes

Segment: ListItem_DATA1 PARA USE16 00000000 bytes

Segment: ListItem_DATA2 BYTE USE16 00000002 bytes
0000                          L$19:
0000    95 00                                           ..

File contains no line numbers.
Comdat: ListNode::Data far * far Allocator::Alloc<ListNode::Data far >() SEGMENT ANY 'ListItem_TEXT' 0000003F bytes
0000                          ListNode::Data far * far Allocator::Alloc<ListNode::Data far >():
0000    53                        PUSH        BX 
0001    51                        PUSH        CX 
0002    56                        PUSH        SI 
0003    57                        PUSH        DI 
0004    89 C6                     MOV         SI,AX 
0006    8E DA                     MOV         DS,DX 
0008    C4 3C                     LES         DI,dword ptr [SI] 
000A    BB 15 00                  MOV         BX,0x0015 
000D    26 FF 1D                  CALL        dword ptr ES:[DI] 
0010    85 D2                     TEST        DX,DX 
0012    75 04                     JNE         L$20 
0014    85 C0                     TEST        AX,AX 
0016    74 1E                     JE          L$22 
0018                          L$20:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 15 00                  MOV         AX,0x0015 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    85 D2                     TEST        DX,DX 
0026    75 04                     JNE         L$21 
0028    85 C0                     TEST        AX,AX 
002A    74 0E                     JE          L$23 
002C                          L$21:
002C    BB 12 00                  MOV         BX,0x0012 
002F    9A 00 00 00 00            CALL        far Node::Node( Node::Type ) 
0034    EB 04                     JMP         L$23 
0036                          L$22:
0036    31 C0                     XOR         AX,AX 
0038    31 D2                     XOR         DX,DX 
003A                          L$23:
003A    5F                        POP         DI 
003B    5E                        POP         SI 
003C    59                        POP         CX 
003D    5B                        POP         BX 
003E    CB                        RETF        

Routine Size: 63 bytes,    Routine Base: W?Alloc$::1f$Data$:ListNode$$:Allocator$f()pf$1:2$ + 0000

No disassembly errors

List of external references

SYMBOL
-------
far Node::Node( Node::Type )
			0030 
void far * far operator new( int unsigned, void far * )
			0020 

File contains no line numbers.
Comdat: ListItemNode::Data far * far Allocator::Alloc<ListItemNode::Data far >() SEGMENT ANY 'ListItem_TEXT' 0000003F bytes
0000                          ListItemNode::Data far * far Allocator::Alloc<ListItemNode::Data far >():
0000    53                        PUSH        BX 
0001    51                        PUSH        CX 
0002    56                        PUSH        SI 
0003    57                        PUSH        DI 
0004    89 C6                     MOV         SI,AX 
0006    8E DA                     MOV         DS,DX 
0008    C4 3C                     LES         DI,dword ptr [SI] 
000A    BB 16 00                  MOV         BX,0x0016 
000D    26 FF 1D                  CALL        dword ptr ES:[DI] 
0010    85 D2                     TEST        DX,DX 
0012    75 04                     JNE         L$24 
0014    85 C0                     TEST        AX,AX 
0016    74 1E                     JE          L$26 
0018                          L$24:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 16 00                  MOV         AX,0x0016 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    85 D2                     TEST        DX,DX 
0026    75 04                     JNE         L$25 
0028    85 C0                     TEST        AX,AX 
002A    74 0E                     JE          L$27 
002C                          L$25:
002C    BB 13 00                  MOV         BX,0x0013 
002F    9A 00 00 00 00            CALL        far Node::Node( Node::Type ) 
0034    EB 04                     JMP         L$27 
0036                          L$26:
0036    31 C0                     XOR         AX,AX 
0038    31 D2                     XOR         DX,DX 
003A                          L$27:
003A    5F                        POP         DI 
003B    5E                        POP         SI 
003C    59                        POP         CX 
003D    5B                        POP         BX 
003E    CB                        RETF        

Routine Size: 63 bytes,    Routine Base: W?Alloc$::1f$Data$:ListItemNode$$:Allocator$f()pf$1:2$ + 0000

No disassembly errors

List of external references

SYMBOL
-------
far Node::Node( Node::Type )
			0030 
void far * far operator new( int unsigned, void far * )
			0020 

File contains no line numbers.
Comdat: Stack<Coord far >::Entry far * far Allocator::Alloc<Stack<Coord far >::Entry far >() SEGMENT ANY 'ListItem_TEXT' 0000002F bytes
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
0012    75 04                     JNE         L$28 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$29 
0018                          L$28:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$30 
0026                          L$29:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$30:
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
Comdat: Stack<LayoutParams far >::Entry far * far Allocator::Alloc<Stack<LayoutParams far >::Entry far >() SEGMENT ANY 'ListItem_TEXT' 0000002F bytes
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
0012    75 04                     JNE         L$31 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$32 
0018                          L$31:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$33 
0026                          L$32:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$33:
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
ListItemNode::Data far * far ListItemNode::Construct( Allocator far & )
			ListItem_TEXT		00000147
ListNode::Data far * far ListNode::Construct( Allocator far & )
			ListItem_TEXT		00000000
void far ListItemNode::BeginLayoutContext( Layout far &, Node far * )
			ListItem_TEXT		000001CC
void far ListItemNode::Draw( DrawContext far &, Node far * )
			ListItem_TEXT		0000014C
void far ListItemNode::EndLayoutContext( Layout far &, Node far * )
			ListItem_TEXT		000002D9
void far ListNode::BeginLayoutContext( Layout far &, Node far * )
			ListItem_TEXT		00000005
void far ListNode::EndLayoutContext( Layout far &, Node far * )
			ListItem_TEXT		000000ED
