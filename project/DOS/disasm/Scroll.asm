Module: F:\DOS\MICROWEB\dev\src\Nodes\Scroll.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: Scroll_TEXT BYTE USE16 0000033F bytes
0000                          ScrollBarNode::Data far * far ScrollBarNode::Construct( Allocator far &, int, int, void (far *)( )):
0000    55                        PUSH        BP 
0001    89 E5                     MOV         BP,SP 
0003    FF 76 08                  PUSH        word ptr 0x8[BP] 
0006    FF 76 06                  PUSH        word ptr 0x6[BP] 
0009    9A 00 00 00 00            CALL        ScrollBarNode::Data far * far Allocator::Alloc<ScrollBarNode::Data far,int far,int far,void (far * far)( Node far * )>( int, int, void (far *)( )) 
000E    5D                        POP         BP 
000F    CA 04 00                  RETF        0x0004 

Routine Size: 18 bytes,    Routine Base: Scroll_TEXT + 0000

0012                          void far ScrollBarNode::CalculateWidgetParams( Node far *, int far &, int far & ):
0012    56                        PUSH        SI 
0013    57                        PUSH        DI 
0014    55                        PUSH        BP 
0015    89 E5                     MOV         BP,SP 
0017    83 EC 0E                  SUB         SP,0x000e 
001A    50                        PUSH        AX 
001B    89 DE                     MOV         SI,BX 
001D    89 4E FE                  MOV         word ptr -0x2[BP],CX 
0020    8B 7E 0E                  MOV         DI,word ptr 0xe[BP] 
0023    89 5E FA                  MOV         word ptr -0x6[BP],BX 
0026    8E D9                     MOV         DS,CX 
0028    8B 44 09                  MOV         AX,word ptr 0x9[SI] 
002B    89 46 FC                  MOV         word ptr -0x4[BP],AX 
002E    8B 44 14                  MOV         AX,word ptr 0x14[SI] 
0031    89 46 F8                  MOV         word ptr -0x8[BP],AX 
0034    36 C4 1E 00 00            LES         BX,dword ptr SS:App far * far App::app 
0039    81 C3 22 1D               ADD         BX,0x1d22 
003D    26 8B 87 18 02            MOV         AX,word ptr ES:0x218[BX] 
0042    26 8B 9F 1A 02            MOV         BX,word ptr ES:0x21a[BX] 
0047    39 CB                     CMP         BX,CX 
0049    75 10                     JNE         L$1 
004B    39 C6                     CMP         SI,AX 
004D    75 0C                     JNE         L$1 
004F    8E C2                     MOV         ES,DX 
0051    8B 5E F0                  MOV         BX,word ptr -0x10[BP] 
0054    26 8B 47 06               MOV         AX,word ptr ES:0x6[BX] 
0058    89 46 F8                  MOV         word ptr -0x8[BP],AX 
005B                          L$1:
005B    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
005E    8B 47 16                  MOV         AX,word ptr 0x16[BX] 
0061    85 C0                     TEST        AX,AX 
0063    75 10                     JNE         L$2 
0065    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
0068    89 07                     MOV         word ptr [BX],AX 
006A    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
006D    8E 5E 10                  MOV         DS,word ptr 0x10[BP] 
0070    89 05                     MOV         word ptr [DI],AX 
0072    E9 B4 00                  JMP         L$6 
0075                          L$2:
0075    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
0078    26 8B 44 09               MOV         AX,word ptr ES:0x9[SI] 
007C    99                        CWD         
007D    89 C3                     MOV         BX,AX 
007F    89 D1                     MOV         CX,DX 
0081    9A 00 00 00 00            CALL        __I4M 
0086    89 46 F4                  MOV         word ptr -0xc[BP],AX 
0089    89 56 F2                  MOV         word ptr -0xe[BP],DX 
008C    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
008F    8B 47 16                  MOV         AX,word ptr 0x16[BX] 
0092    26 03 44 09               ADD         AX,word ptr ES:0x9[SI] 
0096    99                        CWD         
0097    89 C3                     MOV         BX,AX 
0099    89 D1                     MOV         CX,DX 
009B    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
009E    8B 56 F2                  MOV         DX,word ptr -0xe[BP] 
00A1    9A 00 00 00 00            CALL        __I4D 
00A6    8E 46 10                  MOV         ES,word ptr 0x10[BP] 
00A9    26 89 05                  MOV         word ptr ES:[DI],AX 
00AC    3D 0F 00                  CMP         AX,0x000f 
00AF    7D 05                     JGE         L$3 
00B1    26 C7 05 0F 00            MOV         word ptr ES:[DI],0x000f 
00B6                          L$3:
00B6    8E 46 10                  MOV         ES,word ptr 0x10[BP] 
00B9    26 8B 05                  MOV         AX,word ptr ES:[DI] 
00BC    3B 46 FC                  CMP         AX,word ptr -0x4[BP] 
00BF    7E 06                     JLE         L$4 
00C1    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
00C4    26 89 05                  MOV         word ptr ES:[DI],AX 
00C7                          L$4:
00C7    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
00CA    26 8B 44 09               MOV         AX,word ptr ES:0x9[SI] 
00CE    8E 46 10                  MOV         ES,word ptr 0x10[BP] 
00D1    26 2B 05                  SUB         AX,word ptr ES:[DI] 
00D4    89 46 F6                  MOV         word ptr -0xa[BP],AX 
00D7    99                        CWD         
00D8    89 C3                     MOV         BX,AX 
00DA    89 D1                     MOV         CX,DX 
00DC    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
00DF    99                        CWD         
00E0    89 C7                     MOV         DI,AX 
00E2    89 D6                     MOV         SI,DX 
00E4    89 D8                     MOV         AX,BX 
00E6    89 CA                     MOV         DX,CX 
00E8    89 FB                     MOV         BX,DI 
00EA    89 F1                     MOV         CX,SI 
00EC    9A 00 00 00 00            CALL        __I4M 
00F1    89 C3                     MOV         BX,AX 
00F3    89 D6                     MOV         SI,DX 
00F5    8B 7E FA                  MOV         DI,word ptr -0x6[BP] 
00F8    8B 45 16                  MOV         AX,word ptr 0x16[DI] 
00FB    99                        CWD         
00FC    89 C1                     MOV         CX,AX 
00FE    89 D7                     MOV         DI,DX 
0100    89 D8                     MOV         AX,BX 
0102    89 F2                     MOV         DX,SI 
0104    89 CB                     MOV         BX,CX 
0106    89 F9                     MOV         CX,DI 
0108    9A 00 00 00 00            CALL        __I4D 
010D    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
0110    89 07                     MOV         word ptr [BX],AX 
0112    85 C0                     TEST        AX,AX 
0114    7D 04                     JGE         L$5 
0116    C7 07 00 00               MOV         word ptr [BX],0x0000 
011A                          L$5:
011A    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
011D    8B 07                     MOV         AX,word ptr [BX] 
011F    3B 46 F6                  CMP         AX,word ptr -0xa[BP] 
0122    7E 05                     JLE         L$6 
0124    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
0127    89 07                     MOV         word ptr [BX],AX 
0129                          L$6:
0129    89 EC                     MOV         SP,BP 
012B    5D                        POP         BP 
012C    5F                        POP         DI 
012D    5E                        POP         SI 
012E    CA 08 00                  RETF        0x0008 

Routine Size: 287 bytes,    Routine Base: Scroll_TEXT + 0012

0131                          void far ScrollBarNode::Draw( DrawContext far &, Node far * ):
0131    56                        PUSH        SI 
0132    57                        PUSH        DI 
0133    55                        PUSH        BP 
0134    89 E5                     MOV         BP,SP 
0136    83 EC 0A                  SUB         SP,0x000a 
0139    89 DE                     MOV         SI,BX 
013B    89 4E FE                  MOV         word ptr -0x2[BP],CX 
013E    8D 4E F6                  LEA         CX,-0xa[BP] 
0141    16                        PUSH        SS 
0142    51                        PUSH        CX 
0143    8D 4E FA                  LEA         CX,-0x6[BP] 
0146    16                        PUSH        SS 
0147    51                        PUSH        CX 
0148    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
014B    8B 4E 0C                  MOV         CX,word ptr 0xc[BP] 
014E    0E                        PUSH        CS 
014F    E8 00 00                  CALL        void far ScrollBarNode::CalculateWidgetParams( Node far *, int far &, int far & ) 
0152    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0155    C5 3C                     LDS         DI,dword ptr [SI] 
0157    8B 5D 0A                  MOV         BX,word ptr 0xa[DI] 
015A    89 5E F8                  MOV         word ptr -0x8[BP],BX 
015D    8B 45 0C                  MOV         AX,word ptr 0xc[DI] 
0160    89 46 FC                  MOV         word ptr -0x4[BP],AX 
0163    FF 76 F6                  PUSH        word ptr -0xa[BP] 
0166    FF 76 FA                  PUSH        word ptr -0x6[BP] 
0169    C4 5E 0A                  LES         BX,dword ptr 0xa[BP] 
016C    26 FF 77 09               PUSH        word ptr ES:0x9[BX] 
0170    26 FF 77 05               PUSH        word ptr ES:0x5[BX] 
0174    26 FF 77 03               PUSH        word ptr ES:0x3[BX] 
0178    89 F3                     MOV         BX,SI 
017A    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
017D    89 F8                     MOV         AX,DI 
017F    8C DA                     MOV         DX,DS 
0181    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0184    8B 76 F8                  MOV         SI,word ptr -0x8[BP] 
0187    FF 5C 1C                  CALL        dword ptr 0x1c[SI] 
018A                          L$7:
018A    89 EC                     MOV         SP,BP 
018C    5D                        POP         BP 
018D    5F                        POP         DI 
018E    5E                        POP         SI 
018F    CA 04 00                  RETF        0x0004 

Routine Size: 97 bytes,    Routine Base: Scroll_TEXT + 0131

0192                          bool far ScrollBarNode::HandleEvent( Node far *, Event const far & ):
0192    56                        PUSH        SI 
0193    57                        PUSH        DI 
0194    55                        PUSH        BP 
0195    89 E5                     MOV         BP,SP 
0197    83 EC 18                  SUB         SP,0x0018 
019A    89 C7                     MOV         DI,AX 
019C    89 56 FC                  MOV         word ptr -0x4[BP],DX 
019F    89 DE                     MOV         SI,BX 
01A1    89 4E FE                  MOV         word ptr -0x2[BP],CX 
01A4    36 A1 00 00               MOV         AX,word ptr SS:App far * far App::app 
01A8    36 8B 16 02 00            MOV         DX,word ptr SS:App far * far App::app+0x2 
01AD    89 56 F8                  MOV         word ptr -0x8[BP],DX 
01B0    89 56 F4                  MOV         word ptr -0xc[BP],DX 
01B3    05 22 1D                  ADD         AX,0x1d22 
01B6    89 46 FA                  MOV         word ptr -0x6[BP],AX 
01B9    89 4E F2                  MOV         word ptr -0xe[BP],CX 
01BC    8D 56 F0                  LEA         DX,-0x10[BP] 
01BF    16                        PUSH        SS 
01C0    52                        PUSH        DX 
01C1    8D 56 E8                  LEA         DX,-0x18[BP] 
01C4    16                        PUSH        SS 
01C5    52                        PUSH        DX 
01C6    89 F8                     MOV         AX,DI 
01C8    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
01CB    0E                        PUSH        CS 
01CC    E8 00 00                  CALL        void far ScrollBarNode::CalculateWidgetParams( Node far *, int far &, int far & ) 
01CF    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
01D2    8B 44 09                  MOV         AX,word ptr 0x9[SI] 
01D5    2B 46 F0                  SUB         AX,word ptr -0x10[BP] 
01D8    89 46 F6                  MOV         word ptr -0xa[BP],AX 
01DB    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
01DE    8A 47 04                  MOV         AL,byte ptr 0x4[BX] 
01E1    3C 02                     CMP         AL,0x02 
01E3    72 5E                     JB          L$12 
01E5    76 5F                     JBE         L$13 
01E7    3C 05                     CMP         AL,0x05 
01E9    74 04                     JE          L$8 
01EB    3C 04                     CMP         AL,0x04 
01ED    75 59                     JNE         L$14 
01EF                          L$8:
01EF    B0 01                     MOV         AL,0x01 
01F1    EB 97                     JMP         L$7 
01F3                          L$9:
01F3    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
01F6    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
01F9    03 44 05                  ADD         AX,word ptr 0x5[SI] 
01FC    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
01FF    3B 47 0A                  CMP         AX,word ptr 0xa[BX] 
0202    7E 1C                     JLE         L$11 
0204    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
0207    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
020A    8B 9F 0A 02               MOV         BX,word ptr 0x20a[BX] 
020E    83 EB 18                  SUB         BX,0x0018 
0211    F7 DB                     NEG         BX 
0213                          L$10:
0213    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
0216    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
0219    9A 00 00 00 00            CALL        void far AppInterface::ScrollRelative( int ) 
021E    EB CF                     JMP         L$8 
0220                          L$11:
0220    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
0223    03 46 F0                  ADD         AX,word ptr -0x10[BP] 
0226    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0229    03 44 05                  ADD         AX,word ptr 0x5[SI] 
022C    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
022F    3B 47 0A                  CMP         AX,word ptr 0xa[BX] 
0232    7F 17                     JG          L$15 
0234    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
0237    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
023A    8B 9F 0A 02               MOV         BX,word ptr 0x20a[BX] 
023E    83 EB 18                  SUB         BX,0x0018 
0241    EB D0                     JMP         L$10 
0243                          L$12:
0243    E9 E6 00                  JMP         L$22 
0246                          L$13:
0246    EB 71                     JMP         L$19 
0248                          L$14:
0248    E9 EF 00                  JMP         L$24 
024B                          L$15:
024B    89 F3                     MOV         BX,SI 
024D    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
0250    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
0253    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
0256    9A 00 00 00 00            CALL        bool far AppInterface::FocusNode( Node far * ) 
025B    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
025E    8B 47 0A                  MOV         AX,word ptr 0xa[BX] 
0261    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0264    2B 44 05                  SUB         AX,word ptr 0x5[SI] 
0267    2B 46 E8                  SUB         AX,word ptr -0x18[BP] 
026A    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
026D    89 45 04                  MOV         word ptr 0x4[DI],AX 
0270    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0273    8B 44 14                  MOV         AX,word ptr 0x14[SI] 
0276    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0279    89 45 06                  MOV         word ptr 0x6[DI],AX 
027C    E9 70 FF                  JMP         L$8 
027F                          L$16:
027F    31 DB                     XOR         BX,BX 
0281    31 C9                     XOR         CX,CX 
0283    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
0286    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
0289    9A 00 00 00 00            CALL        bool far AppInterface::FocusNode( Node far * ) 
028E    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0291    8B 45 06                  MOV         AX,word ptr 0x6[DI] 
0294    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0297    89 44 14                  MOV         word ptr 0x14[SI],AX 
029A    8B 44 18                  MOV         AX,word ptr 0x18[SI] 
029D    8B 54 1A                  MOV         DX,word ptr 0x1a[SI] 
02A0    85 D2                     TEST        DX,DX 
02A2    75 07                     JNE         L$18 
02A4    85 C0                     TEST        AX,AX 
02A6    75 03                     JNE         L$18 
02A8                          L$17:
02A8    E9 44 FF                  JMP         L$8 
02AB                          L$18:
02AB    89 F0                     MOV         AX,SI 
02AD    8C DA                     MOV         DX,DS 
02AF    8E 5E F2                  MOV         DS,word ptr -0xe[BP] 
02B2    89 C3                     MOV         BX,AX 
02B4    FF 5F 18                  CALL        dword ptr 0x18[BX] 
02B7    EB EF                     JMP         L$17 
02B9                          L$19:
02B9    83 7E F6 00               CMP         word ptr -0xa[BP],0x0000 
02BD    7E E9                     JLE         L$17 
02BF    8B 47 0A                  MOV         AX,word ptr 0xa[BX] 
02C2    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
02C5    2B 44 05                  SUB         AX,word ptr 0x5[SI] 
02C8    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
02CB    2B 45 04                  SUB         AX,word ptr 0x4[DI] 
02CE    89 46 EE                  MOV         word ptr -0x12[BP],AX 
02D1    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
02D4    8B 44 16                  MOV         AX,word ptr 0x16[SI] 
02D7    99                        CWD         
02D8    89 C3                     MOV         BX,AX 
02DA    89 D1                     MOV         CX,DX 
02DC    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
02DF    99                        CWD         
02E0    9A 00 00 00 00            CALL        __I4M 
02E5    89 C3                     MOV         BX,AX 
02E7    89 56 EA                  MOV         word ptr -0x16[BP],DX 
02EA    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
02ED    99                        CWD         
02EE    89 C1                     MOV         CX,AX 
02F0    89 56 EC                  MOV         word ptr -0x14[BP],DX 
02F3    89 D8                     MOV         AX,BX 
02F5    8B 56 EA                  MOV         DX,word ptr -0x16[BP] 
02F8    89 CB                     MOV         BX,CX 
02FA    8B 4E EC                  MOV         CX,word ptr -0x14[BP] 
02FD    9A 00 00 00 00            CALL        __I4D 
0302    89 C2                     MOV         DX,AX 
0304    85 C0                     TEST        AX,AX 
0306    7D 04                     JGE         L$20 
0308    31 C0                     XOR         AX,AX 
030A    EB 08                     JMP         L$21 
030C                          L$20:
030C    3B 44 16                  CMP         AX,word ptr 0x16[SI] 
030F    7E 03                     JLE         L$21 
0311    8B 44 16                  MOV         AX,word ptr 0x16[SI] 
0314                          L$21:
0314    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0317    3B 45 06                  CMP         AX,word ptr 0x6[DI] 
031A    74 8C                     JE          L$17 
031C    89 45 06                  MOV         word ptr 0x6[DI],AX 
031F    89 F0                     MOV         AX,SI 
0321    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0324    9A 00 00 00 00            CALL        void far Node::Redraw() 
0329    E9 C3 FE                  JMP         L$8 
032C                          L$22:
032C    3C 01                     CMP         AL,0x01 
032E    75 03                     JNE         L$23 
0330    E9 4C FF                  JMP         L$16 
0333                          L$23:
0333    84 C0                     TEST        AL,AL 
0335    75 03                     JNE         L$24 
0337    E9 B9 FE                  JMP         L$9 
033A                          L$24:
033A    30 C0                     XOR         AL,AL 
033C    E9 4B FE                  JMP         L$7 

Routine Size: 429 bytes,    Routine Base: Scroll_TEXT + 0192

No disassembly errors

List of external references

SYMBOL
-------
__I4D			00A2 0109 02FE 
__I4M			0082 00ED 02E1 
App far * far App::app	0037 01A6 01AB 
bool far AppInterface::FocusNode( Node far * )
			0257 028A 
ScrollBarNode::Data far * far Allocator::Alloc<ScrollBarNode::Data far,int far,int far,void (far * far)( Node far * )>( int, int, void (far *)( ))
			000A 
void far AppInterface::ScrollRelative( int )
			021A 
void far Node::Redraw()	0325 
void far ScrollBarNode::CalculateWidgetParams( Node far *, int far &, int far & )
			0150 01CD 

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 BYTE USE16 00000000 bytes

Segment: _DATA PARA USE16 00000000 bytes

Segment: _BSS PARA USE16 00000000 bytes

BSS Size: 0 bytes

Segment: Scroll_DATA1 PARA USE16 00000000 bytes

File contains no line numbers.
Comdat: ScrollBarNode::Data far * far Allocator::Alloc<ScrollBarNode::Data far,int far,int far,void (far * far)( Node far * )>( int, int, void (far *)( )) SEGMENT ANY 'Scroll_TEXT' 00000069 bytes
0000                          ScrollBarNode::Data far * far Allocator::Alloc<ScrollBarNode::Data far,int far,int far,void (far * far)( Node far * )>( int, int, void (far *)( )):
0000    56                        PUSH        SI 
0001    57                        PUSH        DI 
0002    55                        PUSH        BP 
0003    89 E5                     MOV         BP,SP 
0005    50                        PUSH        AX 
0006    50                        PUSH        AX 
0007    89 C6                     MOV         SI,AX 
0009    8E DA                     MOV         DS,DX 
000B    89 5E FC                  MOV         word ptr -0x4[BP],BX 
000E    89 4E FE                  MOV         word ptr -0x2[BP],CX 
0011    C4 3C                     LES         DI,dword ptr [SI] 
0013    BB 1C 00                  MOV         BX,0x001c 
0016    26 FF 1D                  CALL        dword ptr ES:[DI] 
0019    85 D2                     TEST        DX,DX 
001B    75 04                     JNE         L$25 
001D    85 C0                     TEST        AX,AX 
001F    74 3C                     JE          L$27 
0021                          L$25:
0021    89 C3                     MOV         BX,AX 
0023    89 D1                     MOV         CX,DX 
0025    B8 1C 00                  MOV         AX,0x001c 
0028    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
002D    85 D2                     TEST        DX,DX 
002F    75 04                     JNE         L$26 
0031    85 C0                     TEST        AX,AX 
0033    74 2C                     JE          L$28 
0035                          L$26:
0035    BB 0C 00                  MOV         BX,0x000c 
0038    9A 00 00 00 00            CALL        far Node::Node( Node::Type ) 
003D    89 C3                     MOV         BX,AX 
003F    8E DA                     MOV         DS,DX 
0041    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
0044    89 47 14                  MOV         word ptr 0x14[BX],AX 
0047    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
004A    89 47 16                  MOV         word ptr 0x16[BX],AX 
004D    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
0050    89 47 18                  MOV         word ptr 0x18[BX],AX 
0053    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
0056    89 47 1A                  MOV         word ptr 0x1a[BX],AX 
0059    89 D8                     MOV         AX,BX 
005B    EB 04                     JMP         L$28 
005D                          L$27:
005D    31 C0                     XOR         AX,AX 
005F    31 D2                     XOR         DX,DX 
0061                          L$28:
0061    89 EC                     MOV         SP,BP 
0063    5D                        POP         BP 
0064    5F                        POP         DI 
0065    5E                        POP         SI 
0066    CA 04 00                  RETF        0x0004 

Routine Size: 105 bytes,    Routine Base: W?Alloc$::1f$Data$:ScrollBarNode$$1fi1fi1fpf(pf$Node$$)v:Allocator$f(iipf(pf$3$)v)pf$1:2$ + 0000

No disassembly errors

List of external references

SYMBOL
-------
far Node::Node( Node::Type )
			0039 
void far * far operator new( int unsigned, void far * )
			0029 

File contains no line numbers.
Comdat: Stack<Coord far >::Entry far * far Allocator::Alloc<Stack<Coord far >::Entry far >() SEGMENT ANY 'Scroll_TEXT' 0000002F bytes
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
0012    75 04                     JNE         L$29 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$30 
0018                          L$29:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$31 
0026                          L$30:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$31:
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
Comdat: Stack<LayoutParams far >::Entry far * far Allocator::Alloc<Stack<LayoutParams far >::Entry far >() SEGMENT ANY 'Scroll_TEXT' 0000002F bytes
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
0012    75 04                     JNE         L$32 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$33 
0018                          L$32:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$34 
0026                          L$33:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$34:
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
bool far ScrollBarNode::HandleEvent( Node far *, Event const far & )
			Scroll_TEXT		00000192
ScrollBarNode::Data far * far ScrollBarNode::Construct( Allocator far &, int, int, void (far *)( ))
			Scroll_TEXT		00000000
void far ScrollBarNode::CalculateWidgetParams( Node far *, int far &, int far & )
			Scroll_TEXT		00000012
void far ScrollBarNode::Draw( DrawContext far &, Node far * )
			Scroll_TEXT		00000131
