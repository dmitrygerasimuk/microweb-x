Module: F:\DOS\MICROWEB\dev\src\Nodes\Text.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: Text_TEXT BYTE USE16 00000826 bytes
0000                          TextElement::Data far * far TextElement::Construct( Allocator far &, char const far * ):
0000    56                        PUSH        SI 
0001    57                        PUSH        DI 
0002    55                        PUSH        BP 
0003    89 E5                     MOV         BP,SP 
0005    83 EC 10                  SUB         SP,0x0010 
0008    50                        PUSH        AX 
0009    52                        PUSH        DX 
000A    B8 00 00                  MOV         AX,offset MemBlockAllocator far MemoryManager::pageBlockAllocator 
000D    8C D2                     MOV         DX,SS 
000F    8D 76 F0                  LEA         SI,-0x10[BP] 
0012    9A 00 00 00 00            CALL        MemBlockHandle far MemBlockAllocator::AllocString( char const far * ) 
0017    16                        PUSH        SS 
0018    07                        POP         ES 
0019    8D 7E F8                  LEA         DI,-0x8[BP] 
001C    16                        PUSH        SS 
001D    1F                        POP         DS 
001E    8D 76 F0                  LEA         SI,-0x10[BP] 
0021    A5                        MOVSW       
0022    A5                        MOVSW       
0023    A5                        MOVSW       
0024    A4                        MOVSB       
0025    8A 46 F8                  MOV         AL,byte ptr -0x8[BP] 
0028    84 C0                     TEST        AL,AL 
002A    76 1D                     JBE         L$1 
002C    3C 04                     CMP         AL,0x04 
002E    77 19                     JA          L$1 
0030    FF 76 FE                  PUSH        word ptr -0x2[BP] 
0033    FF 76 FC                  PUSH        word ptr -0x4[BP] 
0036    FF 76 FA                  PUSH        word ptr -0x6[BP] 
0039    FF 76 F8                  PUSH        word ptr -0x8[BP] 
003C    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
003F    8B 56 EC                  MOV         DX,word ptr -0x14[BP] 
0042    9A 00 00 00 00            CALL        TextElement::Data far * far Allocator::Alloc<TextElement::Data far,MemBlockHandle far >( MemBlockHandle ) 
0047    EB 04                     JMP         L$2 
0049                          L$1:
0049    31 C0                     XOR         AX,AX 
004B    31 D2                     XOR         DX,DX 
004D                          L$2:
004D    89 EC                     MOV         SP,BP 
004F    5D                        POP         BP 
0050    5F                        POP         DI 
0051    5E                        POP         SI 
0052    CB                        RETF        

Routine Size: 83 bytes,    Routine Base: Text_TEXT + 0000

0053                          void far TextElement::Draw( DrawContext far &, Node far * ):
0053    56                        PUSH        SI 
0054    57                        PUSH        DI 
0055    55                        PUSH        BP 
0056    89 E5                     MOV         BP,SP 
0058    83 EC 10                  SUB         SP,0x0010 
005B    53                        PUSH        BX 
005C    51                        PUSH        CX 
005D    8B 76 0A                  MOV         SI,word ptr 0xa[BP] 
0060    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
0063    8D 5C 11                  LEA         BX,0x11[SI] 
0066    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
0069    30 E4                     XOR         AH,AH 
006B    8B 17                     MOV         DX,word ptr [BX] 
006D    85 D2                     TEST        DX,DX 
006F    74 03                     JE          L$4 
0071                          L$3:
0071    E9 54 01                  JMP         L$9 
0074                          L$4:
0074    85 C0                     TEST        AX,AX 
0076    75 F9                     JNE         L$3 
0078    8D 5C 14                  LEA         BX,0x14[SI] 
007B    8A 07                     MOV         AL,byte ptr [BX] 
007D    84 C0                     TEST        AL,AL 
007F    76 F0                     JBE         L$3 
0081    3C 04                     CMP         AL,0x04 
0083    77 EC                     JA          L$3 
0085    89 F0                     MOV         AX,SI 
0087    8C DA                     MOV         DX,DS 
0089    9A 00 00 00 00            CALL        Font far * far Node::GetStyleFont() 
008E    89 46 F6                  MOV         word ptr -0xa[BP],AX 
0091    89 56 F8                  MOV         word ptr -0x8[BP],DX 
0094    89 F0                     MOV         AX,SI 
0096    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
0099    9A 00 00 00 00            CALL        ElementStyle const far & far Node::GetStyle() 
009E    89 C3                     MOV         BX,AX 
00A0    8E DA                     MOV         DS,DX 
00A2    8A 47 04                  MOV         AL,byte ptr 0x4[BX] 
00A5    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
00A8    8D 44 14                  LEA         AX,0x14[SI] 
00AB    BA 1F 00                  MOV         DX,0x001f 
00AE    52                        PUSH        DX 
00AF    BB 00 00                  MOV         BX,offset L$55 
00B2    B9 00 00                  MOV         CX,Text_DATA2 
00B5    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
00B8    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
00BD    89 46 FA                  MOV         word ptr -0x6[BP],AX 
00C0    89 56 FC                  MOV         word ptr -0x4[BP],DX 
00C3    36 C5 1E 00 00            LDS         BX,dword ptr SS:App far * far App::app 
00C8    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
00CB    3A 87 42 02               CMP         AL,byte ptr 0x242[BX] 
00CF    75 39                     JNE         L$7 
00D1    8D 87 22 1D               LEA         AX,0x1d22[BX] 
00D5    89 F3                     MOV         BX,SI 
00D7    8B 4E 0C                  MOV         CX,word ptr 0xc[BP] 
00DA    8C DA                     MOV         DX,DS 
00DC    9A 00 00 00 00            CALL        bool far AppInterface::IsInterfaceNode( Node far * ) 
00E1    84 C0                     TEST        AL,AL 
00E3    75 25                     JNE         L$7 
00E5    8E 5E EC                  MOV         DS,word ptr -0x14[BP] 
00E8    8B 5E EE                  MOV         BX,word ptr -0x12[BP] 
00EB    8B 1F                     MOV         BX,word ptr [BX] 
00ED    8B 7E EE                  MOV         DI,word ptr -0x12[BP] 
00F0    8E 5D 02                  MOV         DS,word ptr 0x2[DI] 
00F3    80 7F 08 00               CMP         byte ptr 0x8[BX],0x00 
00F7    75 0D                     JNE         L$6 
00F9    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
00FD    75 02                     JNE         L$5 
00FF    B0 01                     MOV         AL,0x01 
0101                          L$5:
0101    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
0104    EB 04                     JMP         L$7 
0106                          L$6:
0106    80 76 FE 08               XOR         byte ptr -0x2[BP],0x08 
010A                          L$7:
010A    8E 5E EC                  MOV         DS,word ptr -0x14[BP] 
010D    8B 5E EE                  MOV         BX,word ptr -0x12[BP] 
0110    8B 3F                     MOV         DI,word ptr [BX] 
0112    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
0115    89 46 F0                  MOV         word ptr -0x10[BP],AX 
0118    8E D8                     MOV         DS,AX 
011A    8B 5D 0A                  MOV         BX,word ptr 0xa[DI] 
011D    89 5E F2                  MOV         word ptr -0xe[BP],BX 
0120    8B 45 0C                  MOV         AX,word ptr 0xc[DI] 
0123    89 46 F4                  MOV         word ptr -0xc[BP],AX 
0126    89 F0                     MOV         AX,SI 
0128    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
012B    9A 00 00 00 00            CALL        ElementStyle const far & far Node::GetStyle() 
0130    89 C3                     MOV         BX,AX 
0132    8E DA                     MOV         DS,DX 
0134    8A 07                     MOV         AL,byte ptr [BX] 
0136    34 80                     XOR         AL,0x80 
0138    04 80                     ADD         AL,0x80 
013A    98                        CBW         
013B    50                        PUSH        AX 
013C    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
013F    30 E4                     XOR         AH,AH 
0141    50                        PUSH        AX 
0142    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
0145    FF 74 05                  PUSH        word ptr 0x5[SI] 
0148    FF 74 03                  PUSH        word ptr 0x3[SI] 
014B    FF 76 FC                  PUSH        word ptr -0x4[BP] 
014E    FF 76 FA                  PUSH        word ptr -0x6[BP] 
0151    FF 76 F8                  PUSH        word ptr -0x8[BP] 
0154    FF 76 F6                  PUSH        word ptr -0xa[BP] 
0157    8B 5E EE                  MOV         BX,word ptr -0x12[BP] 
015A    8B 4E EC                  MOV         CX,word ptr -0x14[BP] 
015D    89 F8                     MOV         AX,DI 
015F    8B 56 F0                  MOV         DX,word ptr -0x10[BP] 
0162    C5 7E F2                  LDS         DI,dword ptr -0xe[BP] 
0165    FF 5D 14                  CALL        dword ptr 0x14[DI] 
0168    36 C5 1E 00 00            LDS         BX,dword ptr SS:App far * far App::app 
016D    81 C3 22 1D               ADD         BX,0x1d22 
0171    8B 87 18 02               MOV         AX,word ptr 0x218[BX] 
0175    8B 8F 1A 02               MOV         CX,word ptr 0x21a[BX] 
0179    85 C9                     TEST        CX,CX 
017B    75 04                     JNE         L$8 
017D    85 C0                     TEST        AX,AX 
017F    74 47                     JE          L$9 
0181                          L$8:
0181    89 C3                     MOV         BX,AX 
0183    89 F0                     MOV         AX,SI 
0185    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
0188    9A 00 00 00 00            CALL        bool far Node::IsChildOf( Node far * ) 
018D    84 C0                     TEST        AL,AL 
018F    74 37                     JE          L$9 
0191    8E 5E EC                  MOV         DS,word ptr -0x14[BP] 
0194    8B 5E EE                  MOV         BX,word ptr -0x12[BP] 
0197    C5 3F                     LDS         DI,dword ptr [BX] 
0199    8B 5D 0A                  MOV         BX,word ptr 0xa[DI] 
019C    89 5E F2                  MOV         word ptr -0xe[BP],BX 
019F    8B 45 0C                  MOV         AX,word ptr 0xc[DI] 
01A2    89 46 F4                  MOV         word ptr -0xc[BP],AX 
01A5    8E 46 0C                  MOV         ES,word ptr 0xc[BP] 
01A8    26 FF 74 09               PUSH        word ptr ES:0x9[SI] 
01AC    26 FF 74 07               PUSH        word ptr ES:0x7[SI] 
01B0    26 FF 74 05               PUSH        word ptr ES:0x5[SI] 
01B4    26 FF 74 03               PUSH        word ptr ES:0x3[SI] 
01B8    8B 5E EE                  MOV         BX,word ptr -0x12[BP] 
01BB    8B 4E EC                  MOV         CX,word ptr -0x14[BP] 
01BE    89 F8                     MOV         AX,DI 
01C0    8C DA                     MOV         DX,DS 
01C2    C5 76 F2                  LDS         SI,dword ptr -0xe[BP] 
01C5    FF 5C 10                  CALL        dword ptr 0x10[SI] 
01C8                          L$9:
01C8    89 EC                     MOV         SP,BP 
01CA    5D                        POP         BP 
01CB    5F                        POP         DI 
01CC    5E                        POP         SI 
01CD    CA 04 00                  RETF        0x0004 

Routine Size: 381 bytes,    Routine Base: Text_TEXT + 0053

01D0                          void far TextElement::GenerateLayout( Layout far &, Node far * ):
01D0    56                        PUSH        SI 
01D1    57                        PUSH        DI 
01D2    55                        PUSH        BP 
01D3    89 E5                     MOV         BP,SP 
01D5    83 EC 3A                  SUB         SP,0x003a 
01D8    89 DF                     MOV         DI,BX 
01DA    89 4E FA                  MOV         word ptr -0x6[BP],CX 
01DD    8B 76 0A                  MOV         SI,word ptr 0xa[BP] 
01E0    89 76 CC                  MOV         word ptr -0x34[BP],SI 
01E3    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
01E6    89 46 DC                  MOV         word ptr -0x24[BP],AX 
01E9    89 F0                     MOV         AX,SI 
01EB    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
01EE    9A 00 00 00 00            CALL        Font far * far Node::GetStyleFont() 
01F3    89 C3                     MOV         BX,AX 
01F5    8E DA                     MOV         DS,DX 
01F7    89 46 CE                  MOV         word ptr -0x32[BP],AX 
01FA    89 56 D0                  MOV         word ptr -0x30[BP],DX 
01FD    8A 97 60 04               MOV         DL,byte ptr 0x460[BX] 
0201    30 F6                     XOR         DH,DH 
0203    89 56 EA                  MOV         word ptr -0x16[BP],DX 
0206    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
0209    83 7C 1C FF               CMP         word ptr 0x1c[SI],0xffff 
020D    74 38                     JE          L$11 
020F    8E D9                     MOV         DS,CX 
0211    8D 5D 2C                  LEA         BX,0x2c[DI] 
0214    C4 07                     LES         AX,dword ptr [BX] 
0216    8D 5D 14                  LEA         BX,0x14[DI] 
0219    C5 0F                     LDS         CX,dword ptr [BX] 
021B    89 C3                     MOV         BX,AX 
021D    26 8B 47 02               MOV         AX,word ptr ES:0x2[BX] 
0221    89 CB                     MOV         BX,CX 
0223    2B 07                     SUB         AX,word ptr [BX] 
0225    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
0228    3B 44 1C                  CMP         AX,word ptr 0x1c[SI] 
022B    75 1A                     JNE         L$11 
022D    8D 5C 11                  LEA         BX,0x11[SI] 
0230    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
0233    30 E4                     XOR         AH,AH 
0235    8B 1F                     MOV         BX,word ptr [BX] 
0237    85 DB                     TEST        BX,BX 
0239    75 04                     JNE         L$10 
023B    85 C0                     TEST        AX,AX 
023D    74 0B                     JE          L$12 
023F                          L$10:
023F    8D 5C 11                  LEA         BX,0x11[SI] 
0242    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
0245    EB 11                     JMP         L$14 
0247                          L$11:
0247    E9 B3 00                  JMP         L$18 
024A                          L$12:
024A    E9 77 00                  JMP         L$17 
024D                          L$13:
024D    8E 5E F2                  MOV         DS,word ptr -0xe[BP] 
0250    8D 5C 0E                  LEA         BX,0xe[SI] 
0253    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
0256    30 E4                     XOR         AH,AH 
0258                          L$14:
0258    8B 17                     MOV         DX,word ptr [BX] 
025A    89 C6                     MOV         SI,AX 
025C    89 56 F2                  MOV         word ptr -0xe[BP],DX 
025F    83 7E F2 00               CMP         word ptr -0xe[BP],0x0000 
0263    75 07                     JNE         L$15 
0265    85 F6                     TEST        SI,SI 
0267    75 03                     JNE         L$15 
0269    E9 5C FF                  JMP         L$9 
026C                          L$15:
026C    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
026F    8D 5D 14                  LEA         BX,0x14[DI] 
0272    C5 07                     LDS         AX,dword ptr [BX] 
0274    89 C3                     MOV         BX,AX 
0276    8B 17                     MOV         DX,word ptr [BX] 
0278    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
027B    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
027E    8B 5D 28                  MOV         BX,word ptr 0x28[DI] 
0281    2B 5E EA                  SUB         BX,word ptr -0x16[BP] 
0284    01 D8                     ADD         AX,BX 
0286    8E 5E F2                  MOV         DS,word ptr -0xe[BP] 
0289    89 54 03                  MOV         word ptr 0x3[SI],DX 
028C    89 44 05                  MOV         word ptr 0x5[SI],AX 
028F    FF 74 09                  PUSH        word ptr 0x9[SI] 
0292    FF 74 07                  PUSH        word ptr 0x7[SI] 
0295    89 F3                     MOV         BX,SI 
0297    8C D9                     MOV         CX,DS 
0299    89 F8                     MOV         AX,DI 
029B    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
029E    9A 00 00 00 00            CALL        void far Layout::ProgressCursor( Node far *, int, int ) 
02A3    8E 5E F2                  MOV         DS,word ptr -0xe[BP] 
02A6    8D 5C 0E                  LEA         BX,0xe[SI] 
02A9    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
02AC    30 E4                     XOR         AH,AH 
02AE    8B 17                     MOV         DX,word ptr [BX] 
02B0    85 D2                     TEST        DX,DX 
02B2    75 04                     JNE         L$16 
02B4    85 C0                     TEST        AX,AX 
02B6    74 95                     JE          L$13 
02B8                          L$16:
02B8    89 F8                     MOV         AX,DI 
02BA    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
02BD    9A 00 00 00 00            CALL        void far Layout::BreakNewLine() 
02C2    EB 89                     JMP         L$13 
02C4                          L$17:
02C4    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
02C7    8D 5D 14                  LEA         BX,0x14[DI] 
02CA    C5 07                     LDS         AX,dword ptr [BX] 
02CC    89 C3                     MOV         BX,AX 
02CE    8B 0F                     MOV         CX,word ptr [BX] 
02D0    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
02D3    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
02D6    8B 5D 28                  MOV         BX,word ptr 0x28[DI] 
02D9    29 D3                     SUB         BX,DX 
02DB    01 D8                     ADD         AX,BX 
02DD    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
02E0    89 4C 03                  MOV         word ptr 0x3[SI],CX 
02E3    89 44 05                  MOV         word ptr 0x5[SI],AX 
02E6    FF 74 09                  PUSH        word ptr 0x9[SI] 
02E9    FF 74 07                  PUSH        word ptr 0x7[SI] 
02EC    89 F3                     MOV         BX,SI 
02EE    8C D9                     MOV         CX,DS 
02F0    89 F8                     MOV         AX,DI 
02F2    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
02F5    9A 00 00 00 00            CALL        void far Layout::ProgressCursor( Node far *, int, int ) 
02FA    E9 CB FE                  JMP         L$9 
02FD                          L$18:
02FD    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
0300    8D 5D 2C                  LEA         BX,0x2c[DI] 
0303    C4 07                     LES         AX,dword ptr [BX] 
0305    8D 5D 14                  LEA         BX,0x14[DI] 
0308    C5 17                     LDS         DX,dword ptr [BX] 
030A    89 C3                     MOV         BX,AX 
030C    26 8B 47 02               MOV         AX,word ptr ES:0x2[BX] 
0310    89 D3                     MOV         BX,DX 
0312    2B 07                     SUB         AX,word ptr [BX] 
0314    8E 5E DC                  MOV         DS,word ptr -0x24[BP] 
0317    8B 5E CC                  MOV         BX,word ptr -0x34[BP] 
031A    89 47 1C                  MOV         word ptr 0x1c[BX],AX 
031D    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
0320    8D 5C 11                  LEA         BX,0x11[SI] 
0323    EB 40                     JMP         L$20 
0325                          L$19:
0325    C5 5E EE                  LDS         BX,dword ptr -0x12[BP] 
0328    C7 47 14 00 00            MOV         word ptr 0x14[BX],0x0000 
032D    C7 47 16 00 00            MOV         word ptr 0x16[BX],0x0000 
0332    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
0335    8D 5D 14                  LEA         BX,0x14[DI] 
0338    C5 07                     LDS         AX,dword ptr [BX] 
033A    89 C3                     MOV         BX,AX 
033C    8B 0F                     MOV         CX,word ptr [BX] 
033E    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
0341    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
0344    8B 55 28                  MOV         DX,word ptr 0x28[DI] 
0347    01 D0                     ADD         AX,DX 
0349    C5 5E EE                  LDS         BX,dword ptr -0x12[BP] 
034C    89 4F 03                  MOV         word ptr 0x3[BX],CX 
034F    89 47 05                  MOV         word ptr 0x5[BX],AX 
0352    83 C3 07                  ADD         BX,0x0007 
0355    C7 47 02 00 00            MOV         word ptr 0x2[BX],0x0000 
035A    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
035D    89 07                     MOV         word ptr [BX],AX 
035F    8B 5E EE                  MOV         BX,word ptr -0x12[BP] 
0362    83 C3 0E                  ADD         BX,0x000e 
0365                          L$20:
0365    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
0368    30 E4                     XOR         AH,AH 
036A    8B 17                     MOV         DX,word ptr [BX] 
036C    89 46 EE                  MOV         word ptr -0x12[BP],AX 
036F    89 56 F0                  MOV         word ptr -0x10[BP],DX 
0372    83 7E F0 00               CMP         word ptr -0x10[BP],0x0000 
0376    75 AD                     JNE         L$19 
0378    83 7E EE 00               CMP         word ptr -0x12[BP],0x0000 
037C    75 A7                     JNE         L$19 
037E    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
0381    8D 5C 07                  LEA         BX,0x7[SI] 
0384    C7 47 02 00 00            MOV         word ptr 0x2[BX],0x0000 
0389    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
038C    89 07                     MOV         word ptr [BX],AX 
038E    8B 46 CC                  MOV         AX,word ptr -0x34[BP] 
0391    05 14 00                  ADD         AX,0x0014 
0394    BA 6C 00                  MOV         DX,0x006c 
0397    52                        PUSH        DX 
0398    BB 19 00                  MOV         BX,offset L$56 
039B    B9 00 00                  MOV         CX,Text_DATA2 
039E    8B 56 DC                  MOV         DX,word ptr -0x24[BP] 
03A1    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
03A6    89 46 D4                  MOV         word ptr -0x2c[BP],AX 
03A9    89 56 D6                  MOV         word ptr -0x2a[BP],DX 
03AC    31 C0                     XOR         AX,AX 
03AE    89 46 DA                  MOV         word ptr -0x26[BP],AX 
03B1    89 46 E8                  MOV         word ptr -0x18[BP],AX 
03B4    89 46 D8                  MOV         word ptr -0x28[BP],AX 
03B7    89 46 F4                  MOV         word ptr -0xc[BP],AX 
03BA    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
03BD    8D 5C 11                  LEA         BX,0x11[SI] 
03C0    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
03C3    8B 17                     MOV         DX,word ptr [BX] 
03C5    89 46 F6                  MOV         word ptr -0xa[BP],AX 
03C8    89 56 F8                  MOV         word ptr -0x8[BP],DX 
03CB    30 C0                     XOR         AL,AL 
03CD    88 66 FC                  MOV         byte ptr -0x4[BP],AH 
03D0    89 46 EC                  MOV         word ptr -0x14[BP],AX 
03D3    E9 71 02                  JMP         L$42 
03D6                          L$21:
03D6    30 C0                     XOR         AL,AL 
03D8                          L$22:
03D8    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
03DB    80 F9 20                  CMP         CL,0x20 
03DE    74 05                     JE          L$23 
03E0    80 F9 09                  CMP         CL,0x09 
03E3    75 0C                     JNE         L$24 
03E5                          L$23:
03E5    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
03E8    89 46 E8                  MOV         word ptr -0x18[BP],AX 
03EB    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
03EE    89 46 D8                  MOV         word ptr -0x28[BP],AX 
03F1                          L$24:
03F1    80 F9 1F                  CMP         CL,0x1f 
03F4    75 0D                     JNE         L$25 
03F6    C5 5E D4                  LDS         BX,dword ptr -0x2c[BP] 
03F9    03 5E EC                  ADD         BX,word ptr -0x14[BP] 
03FC    C6 07 20                  MOV         byte ptr [BX],0x20 
03FF    C6 46 FC 01               MOV         byte ptr -0x4[BP],0x01 
0403                          L$25:
0403    89 F0                     MOV         AX,SI 
0405    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
0408    9A 00 00 00 00            CALL        ElementStyle const far & far Node::GetStyle() 
040D    89 C3                     MOV         BX,AX 
040F    8E DA                     MOV         DS,DX 
0411    8A 07                     MOV         AL,byte ptr [BX] 
0413    34 80                     XOR         AL,0x80 
0415    04 80                     ADD         AL,0x80 
0417    98                        CBW         
0418    88 CB                     MOV         BL,CL 
041A    30 FF                     XOR         BH,BH 
041C    89 C1                     MOV         CX,AX 
041E    8B 46 CE                  MOV         AX,word ptr -0x32[BP] 
0421    8B 56 D0                  MOV         DX,word ptr -0x30[BP] 
0424    9A 00 00 00 00            CALL        int far Font::GetGlyphWidth( char, FontStyle::Type ) 
0429    89 46 D2                  MOV         word ptr -0x2e[BP],AX 
042C    01 46 F4                  ADD         word ptr -0xc[BP],AX 
042F    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
0432    8D 5D 2C                  LEA         BX,0x2c[DI] 
0435    C4 07                     LES         AX,dword ptr [BX] 
0437    8D 5D 14                  LEA         BX,0x14[DI] 
043A    C5 17                     LDS         DX,dword ptr [BX] 
043C    89 C3                     MOV         BX,AX 
043E    26 8B 47 02               MOV         AX,word ptr ES:0x2[BX] 
0442    89 D3                     MOV         BX,DX 
0444    2B 07                     SUB         AX,word ptr [BX] 
0446    3B 46 F4                  CMP         AX,word ptr -0xc[BP] 
0449    7D 04                     JGE         L$26 
044B    B0 01                     MOV         AL,0x01 
044D    EB 02                     JMP         L$27 
044F                          L$26:
044F    30 C0                     XOR         AL,AL 
0451                          L$27:
0451    88 C2                     MOV         DL,AL 
0453    84 C0                     TEST        AL,AL 
0455    75 03                     JNE         L$28 
0457    E9 79 00                  JMP         L$30 
045A                          L$28:
045A    83 7E E8 00               CMP         word ptr -0x18[BP],0x0000 
045E    75 73                     JNE         L$30 
0460    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
0463    89 46 E2                  MOV         word ptr -0x1e[BP],AX 
0466    8D 5D 2C                  LEA         BX,0x2c[DI] 
0469    89 5E DE                  MOV         word ptr -0x22[BP],BX 
046C    8E D8                     MOV         DS,AX 
046E    8B 1F                     MOV         BX,word ptr [BX] 
0470    89 5E C6                  MOV         word ptr -0x3a[BP],BX 
0473    8B 5E DE                  MOV         BX,word ptr -0x22[BP] 
0476    8E 5F 02                  MOV         DS,word ptr 0x2[BX] 
0479    89 46 E4                  MOV         word ptr -0x1c[BP],AX 
047C    8D 5D 14                  LEA         BX,0x14[DI] 
047F    89 5E E0                  MOV         word ptr -0x20[BP],BX 
0482    8E C0                     MOV         ES,AX 
0484    26 C4 07                  LES         AX,dword ptr ES:[BX] 
0487    8B 5E C6                  MOV         BX,word ptr -0x3a[BP] 
048A    8B 4F 02                  MOV         CX,word ptr 0x2[BX] 
048D    89 C3                     MOV         BX,AX 
048F    26 2B 0F                  SUB         CX,word ptr ES:[BX] 
0492    8B 5E C6                  MOV         BX,word ptr -0x3a[BP] 
0495    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
0498    2B 07                     SUB         AX,word ptr [BX] 
049A    39 C1                     CMP         CX,AX 
049C    7D 35                     JGE         L$30 
049E    89 F8                     MOV         AX,DI 
04A0    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
04A3    9A 00 00 00 00            CALL        void far Layout::BreakNewLine() 
04A8    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
04AB    8B 5E DE                  MOV         BX,word ptr -0x22[BP] 
04AE    C5 07                     LDS         AX,dword ptr [BX] 
04B0    8E 46 E4                  MOV         ES,word ptr -0x1c[BP] 
04B3    8B 5E E0                  MOV         BX,word ptr -0x20[BP] 
04B6    26 8B 17                  MOV         DX,word ptr ES:[BX] 
04B9    26 8B 4F 02               MOV         CX,word ptr ES:0x2[BX] 
04BD    89 C3                     MOV         BX,AX 
04BF    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
04C2    8E D9                     MOV         DS,CX 
04C4    89 D3                     MOV         BX,DX 
04C6    2B 07                     SUB         AX,word ptr [BX] 
04C8    3B 46 F4                  CMP         AX,word ptr -0xc[BP] 
04CB    7D 04                     JGE         L$29 
04CD    B2 01                     MOV         DL,0x01 
04CF    EB 02                     JMP         L$30 
04D1                          L$29:
04D1    30 D2                     XOR         DL,DL 
04D3                          L$30:
04D3    84 D2                     TEST        DL,DL 
04D5    75 09                     JNE         L$31 
04D7    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
04DB    75 03                     JNE         L$31 
04DD    E9 64 01                  JMP         L$41 
04E0                          L$31:
04E0    8B 46 DA                  MOV         AX,word ptr -0x26[BP] 
04E3    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
04E7    75 03                     JNE         L$32 
04E9    E9 75 00                  JMP         L$33 
04EC                          L$32:
04EC    84 D2                     TEST        DL,DL 
04EE    75 71                     JNE         L$33 
04F0    8B 56 EC                  MOV         DX,word ptr -0x14[BP] 
04F3    42                        INC         DX 
04F4    29 C2                     SUB         DX,AX 
04F6    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
04F9    89 5E E6                  MOV         word ptr -0x1a[BP],BX 
04FC    C7 46 C8 FF FF            MOV         word ptr -0x38[BP],0xffff 
0501    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
0504    8D 5C 11                  LEA         BX,0x11[SI] 
0507    8A 4F 02                  MOV         CL,byte ptr 0x2[BX] 
050A    88 4E CA                  MOV         byte ptr -0x36[BP],CL 
050D    C6 46 CB 00               MOV         byte ptr -0x35[BP],0x00 
0511    8B 1F                     MOV         BX,word ptr [BX] 
0513    85 DB                     TEST        BX,BX 
0515    75 75                     JNE         L$36 
0517    83 7E CA 00               CMP         word ptr -0x36[BP],0x0000 
051B    75 6F                     JNE         L$36 
051D    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
0520    8D 5D 14                  LEA         BX,0x14[DI] 
0523    C5 07                     LDS         AX,dword ptr [BX] 
0525    89 C3                     MOV         BX,AX 
0527    8B 0F                     MOV         CX,word ptr [BX] 
0529    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
052C    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
052F    8B 55 28                  MOV         DX,word ptr 0x28[DI] 
0532    2B 56 EA                  SUB         DX,word ptr -0x16[BP] 
0535    01 D0                     ADD         AX,DX 
0537    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
053A    89 4C 03                  MOV         word ptr 0x3[SI],CX 
053D    89 44 05                  MOV         word ptr 0x5[SI],AX 
0540    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
0543    89 44 07                  MOV         word ptr 0x7[SI],AX 
0546    8B 46 EA                  MOV         AX,word ptr -0x16[BP] 
0549    89 44 09                  MOV         word ptr 0x9[SI],AX 
054C    50                        PUSH        AX 
054D    FF 76 F4                  PUSH        word ptr -0xc[BP] 
0550    89 F3                     MOV         BX,SI 
0552    8C D9                     MOV         CX,DS 
0554    89 F8                     MOV         AX,DI 
0556    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
0559    9A 00 00 00 00            CALL        void far Layout::ProgressCursor( Node far *, int, int ) 
055E    E9 FC 00                  JMP         L$44 
0561                          L$33:
0561    83 7E E8 00               CMP         word ptr -0x18[BP],0x0000 
0565    74 11                     JE          L$34 
0567    8B 56 E8                  MOV         DX,word ptr -0x18[BP] 
056A    29 C2                     SUB         DX,AX 
056C    8B 5E D8                  MOV         BX,word ptr -0x28[BP] 
056F    89 5E E6                  MOV         word ptr -0x1a[BP],BX 
0572    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
0575    43                        INC         BX 
0576    EB 11                     JMP         L$35 
0578                          L$34:
0578    8B 56 EC                  MOV         DX,word ptr -0x14[BP] 
057B    29 C2                     SUB         DX,AX 
057D    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
0580    2B 5E D2                  SUB         BX,word ptr -0x2e[BP] 
0583    89 5E E6                  MOV         word ptr -0x1a[BP],BX 
0586    8B 5E EC                  MOV         BX,word ptr -0x14[BP] 
0589                          L$35:
0589    89 5E C8                  MOV         word ptr -0x38[BP],BX 
058C                          L$36:
058C    83 7E F8 00               CMP         word ptr -0x8[BP],0x0000 
0590    75 34                     JNE         L$39 
0592    83 7E F6 00               CMP         word ptr -0xa[BP],0x0000 
0596    75 2E                     JNE         L$39 
0598    89 D1                     MOV         CX,DX 
059A    89 C3                     MOV         BX,AX 
059C    B8 00 00                  MOV         AX,offset LinearAllocator far MemoryManager::pageAllocator 
059F    8C D2                     MOV         DX,SS 
05A1    0E                        PUSH        CS 
05A2    E8 D1 00                  CALL        SubTextElement::Data far * far SubTextElement::Construct( Allocator far &, int, int ) 
05A5    89 C3                     MOV         BX,AX 
05A7    89 46 F6                  MOV         word ptr -0xa[BP],AX 
05AA    89 56 F8                  MOV         word ptr -0x8[BP],DX 
05AD    85 D2                     TEST        DX,DX 
05AF    75 04                     JNE         L$37 
05B1    85 C0                     TEST        AX,AX 
05B3    74 0E                     JE          L$38 
05B5                          L$37:
05B5    89 D1                     MOV         CX,DX 
05B7    89 F0                     MOV         AX,SI 
05B9    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
05BC    9A 00 00 00 00            CALL        void far Node::AddChild( Node far * ) 
05C1    EB 0C                     JMP         L$40 
05C3                          L$38:
05C3    E9 97 00                  JMP         L$44 
05C6                          L$39:
05C6    C5 5E F6                  LDS         BX,dword ptr -0xa[BP] 
05C9    89 47 14                  MOV         word ptr 0x14[BX],AX 
05CC    89 57 16                  MOV         word ptr 0x16[BX],DX 
05CF                          L$40:
05CF    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
05D2    8D 5D 14                  LEA         BX,0x14[DI] 
05D5    C5 07                     LDS         AX,dword ptr [BX] 
05D7    89 C3                     MOV         BX,AX 
05D9    8B 0F                     MOV         CX,word ptr [BX] 
05DB    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
05DE    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
05E1    8B 55 28                  MOV         DX,word ptr 0x28[DI] 
05E4    2B 56 EA                  SUB         DX,word ptr -0x16[BP] 
05E7    01 D0                     ADD         AX,DX 
05E9    C5 5E F6                  LDS         BX,dword ptr -0xa[BP] 
05EC    89 4F 03                  MOV         word ptr 0x3[BX],CX 
05EF    89 47 05                  MOV         word ptr 0x5[BX],AX 
05F2    8B 46 E6                  MOV         AX,word ptr -0x1a[BP] 
05F5    89 47 07                  MOV         word ptr 0x7[BX],AX 
05F8    8B 46 EA                  MOV         AX,word ptr -0x16[BP] 
05FB    89 47 09                  MOV         word ptr 0x9[BX],AX 
05FE    8B 46 C8                  MOV         AX,word ptr -0x38[BP] 
0601    89 46 DA                  MOV         word ptr -0x26[BP],AX 
0604    8B 46 E6                  MOV         AX,word ptr -0x1a[BP] 
0607    29 46 F4                  SUB         word ptr -0xc[BP],AX 
060A    FF 76 EA                  PUSH        word ptr -0x16[BP] 
060D    50                        PUSH        AX 
060E    8C D9                     MOV         CX,DS 
0610    89 F8                     MOV         AX,DI 
0612    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
0615    9A 00 00 00 00            CALL        void far Layout::ProgressCursor( Node far *, int, int ) 
061A    C5 5E F6                  LDS         BX,dword ptr -0xa[BP] 
061D    83 C3 0E                  ADD         BX,0x000e 
0620    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
0623    30 E4                     XOR         AH,AH 
0625    8B 17                     MOV         DX,word ptr [BX] 
0627    89 46 F6                  MOV         word ptr -0xa[BP],AX 
062A    89 56 F8                  MOV         word ptr -0x8[BP],DX 
062D    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
0630    84 C0                     TEST        AL,AL 
0632    75 29                     JNE         L$44 
0634    89 46 E8                  MOV         word ptr -0x18[BP],AX 
0637    89 46 D8                  MOV         word ptr -0x28[BP],AX 
063A    89 F8                     MOV         AX,DI 
063C    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
063F    9A 00 00 00 00            CALL        void far Layout::BreakNewLine() 
0644                          L$41:
0644    FF 46 EC                  INC         word ptr -0x14[BP] 
0647                          L$42:
0647    C5 5E D4                  LDS         BX,dword ptr -0x2c[BP] 
064A    03 5E EC                  ADD         BX,word ptr -0x14[BP] 
064D    8A 0F                     MOV         CL,byte ptr [BX] 
064F    80 7F 01 00               CMP         byte ptr 0x1[BX],0x00 
0653    74 03                     JE          L$43 
0655    E9 7E FD                  JMP         L$21 
0658                          L$43:
0658    B0 01                     MOV         AL,0x01 
065A    E9 7B FD                  JMP         L$22 
065D                          L$44:
065D    80 7E FC 00               CMP         byte ptr -0x4[BP],0x00 
0661    75 03                     JNE         L$46 
0663                          L$45:
0663    E9 62 FB                  JMP         L$9 
0666                          L$46:
0666    8B 46 CC                  MOV         AX,word ptr -0x34[BP] 
0669    05 14 00                  ADD         AX,0x0014 
066C    8B 56 DC                  MOV         DX,word ptr -0x24[BP] 
066F    9A 00 00 00 00            CALL        void far MemBlockHandle::Commit() 
0674    EB ED                     JMP         L$45 

Routine Size: 1190 bytes,    Routine Base: Text_TEXT + 01D0

0676                          SubTextElement::Data far * far SubTextElement::Construct( Allocator far &, int, int ):
0676    EA 00 00 00 00            JMP         SubTextElement::Data far * far Allocator::Alloc<SubTextElement::Data far,int far,int far >( int, int ) 

Routine Size: 5 bytes,    Routine Base: Text_TEXT + 0676

067B                          void far SubTextElement::GenerateLayout( Layout far &, Node far * ):
067B    55                        PUSH        BP 
067C    89 E5                     MOV         BP,SP 
067E    5D                        POP         BP 
067F    CA 04 00                  RETF        0x0004 

Routine Size: 7 bytes,    Routine Base: Text_TEXT + 067B

0682                          void far SubTextElement::Draw( DrawContext far &, Node far * ):
0682    56                        PUSH        SI 
0683    57                        PUSH        DI 
0684    55                        PUSH        BP 
0685    89 E5                     MOV         BP,SP 
0687    83 EC 16                  SUB         SP,0x0016 
068A    53                        PUSH        BX 
068B    51                        PUSH        CX 
068C    8B 76 0A                  MOV         SI,word ptr 0xa[BP] 
068F    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
0692    8D 5C 0B                  LEA         BX,0xb[SI] 
0695    8A 4F 02                  MOV         CL,byte ptr 0x2[BX] 
0698    30 ED                     XOR         CH,CH 
069A    8B 3F                     MOV         DI,word ptr [BX] 
069C    89 76 F0                  MOV         word ptr -0x10[BP],SI 
069F    8C 5E FA                  MOV         word ptr -0x6[BP],DS 
06A2    85 FF                     TEST        DI,DI 
06A4    75 04                     JNE         L$47 
06A6    85 C9                     TEST        CX,CX 
06A8    74 B9                     JE          L$45 
06AA                          L$47:
06AA    8C D8                     MOV         AX,DS 
06AC    85 C0                     TEST        AX,AX 
06AE    75 04                     JNE         L$48 
06B0    85 F6                     TEST        SI,SI 
06B2    74 AF                     JE          L$45 
06B4                          L$48:
06B4    8E DF                     MOV         DS,DI 
06B6    89 CB                     MOV         BX,CX 
06B8    83 C3 14                  ADD         BX,0x0014 
06BB    8A 07                     MOV         AL,byte ptr [BX] 
06BD    84 C0                     TEST        AL,AL 
06BF    76 A2                     JBE         L$45 
06C1    3C 04                     CMP         AL,0x04 
06C3    77 9E                     JA          L$45 
06C5    89 F0                     MOV         AX,SI 
06C7    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
06CA    9A 00 00 00 00            CALL        Font far * far Node::GetStyleFont() 
06CF    89 46 F2                  MOV         word ptr -0xe[BP],AX 
06D2    89 56 F4                  MOV         word ptr -0xc[BP],DX 
06D5    89 F0                     MOV         AX,SI 
06D7    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
06DA    9A 00 00 00 00            CALL        ElementStyle const far & far Node::GetStyle() 
06DF    89 C3                     MOV         BX,AX 
06E1    8E DA                     MOV         DS,DX 
06E3    8A 47 04                  MOV         AL,byte ptr 0x4[BX] 
06E6    88 46 FC                  MOV         byte ptr -0x4[BP],AL 
06E9    89 C8                     MOV         AX,CX 
06EB    05 14 00                  ADD         AX,0x0014 
06EE    BA FC 00                  MOV         DX,0x00fc 
06F1    52                        PUSH        DX 
06F2    BB 32 00                  MOV         BX,offset L$57 
06F5    B9 00 00                  MOV         CX,Text_DATA2 
06F8    89 FA                     MOV         DX,DI 
06FA    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
06FF    89 56 F8                  MOV         word ptr -0x8[BP],DX 
0702    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
0705    8B 5C 14                  MOV         BX,word ptr 0x14[SI] 
0708    01 C3                     ADD         BX,AX 
070A    89 5E F6                  MOV         word ptr -0xa[BP],BX 
070D    8E DA                     MOV         DS,DX 
070F    8E 46 FA                  MOV         ES,word ptr -0x6[BP] 
0712    26 03 5C 16               ADD         BX,word ptr ES:0x16[SI] 
0716    8A 07                     MOV         AL,byte ptr [BX] 
0718    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
071B    C6 07 00                  MOV         byte ptr [BX],0x00 
071E    36 C5 1E 00 00            LDS         BX,dword ptr SS:App far * far App::app 
0723    8A 46 FC                  MOV         AL,byte ptr -0x4[BP] 
0726    3A 87 42 02               CMP         AL,byte ptr 0x242[BX] 
072A    75 27                     JNE         L$52 
072C    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
072F    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
0732    8B 1F                     MOV         BX,word ptr [BX] 
0734    8B 7E E8                  MOV         DI,word ptr -0x18[BP] 
0737    8E 5D 02                  MOV         DS,word ptr 0x2[DI] 
073A    80 7F 08 00               CMP         byte ptr 0x8[BX],0x00 
073E    75 0F                     JNE         L$51 
0740    84 C0                     TEST        AL,AL 
0742    75 04                     JNE         L$49 
0744    B0 01                     MOV         AL,0x01 
0746    EB 02                     JMP         L$50 
0748                          L$49:
0748    30 C0                     XOR         AL,AL 
074A                          L$50:
074A    88 46 FC                  MOV         byte ptr -0x4[BP],AL 
074D    EB 04                     JMP         L$52 
074F                          L$51:
074F    80 76 FC 08               XOR         byte ptr -0x4[BP],0x08 
0753                          L$52:
0753    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
0756    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
0759    8B 3F                     MOV         DI,word ptr [BX] 
075B    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
075E    89 46 EA                  MOV         word ptr -0x16[BP],AX 
0761    8E D8                     MOV         DS,AX 
0763    8B 5D 0A                  MOV         BX,word ptr 0xa[DI] 
0766    89 5E EC                  MOV         word ptr -0x14[BP],BX 
0769    8B 45 0C                  MOV         AX,word ptr 0xc[DI] 
076C    89 46 EE                  MOV         word ptr -0x12[BP],AX 
076F    89 F0                     MOV         AX,SI 
0771    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
0774    9A 00 00 00 00            CALL        ElementStyle const far & far Node::GetStyle() 
0779    89 C3                     MOV         BX,AX 
077B    8E DA                     MOV         DS,DX 
077D    8A 07                     MOV         AL,byte ptr [BX] 
077F    34 80                     XOR         AL,0x80 
0781    04 80                     ADD         AL,0x80 
0783    98                        CBW         
0784    50                        PUSH        AX 
0785    8A 56 FC                  MOV         DL,byte ptr -0x4[BP] 
0788    30 F6                     XOR         DH,DH 
078A    52                        PUSH        DX 
078B    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
078E    FF 74 05                  PUSH        word ptr 0x5[SI] 
0791    FF 74 03                  PUSH        word ptr 0x3[SI] 
0794    FF 76 F8                  PUSH        word ptr -0x8[BP] 
0797    FF 76 F6                  PUSH        word ptr -0xa[BP] 
079A    FF 76 F4                  PUSH        word ptr -0xc[BP] 
079D    FF 76 F2                  PUSH        word ptr -0xe[BP] 
07A0    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
07A3    8B 4E E6                  MOV         CX,word ptr -0x1a[BP] 
07A6    89 F8                     MOV         AX,DI 
07A8    8B 56 EA                  MOV         DX,word ptr -0x16[BP] 
07AB    C5 7E EC                  LDS         DI,dword ptr -0x14[BP] 
07AE    FF 5D 14                  CALL        dword ptr 0x14[DI] 
07B1    36 C5 1E 00 00            LDS         BX,dword ptr SS:App far * far App::app 
07B6    81 C3 22 1D               ADD         BX,0x1d22 
07BA    8B 97 18 02               MOV         DX,word ptr 0x218[BX] 
07BE    8B 8F 1A 02               MOV         CX,word ptr 0x21a[BX] 
07C2    85 C9                     TEST        CX,CX 
07C4    75 04                     JNE         L$53 
07C6    85 D2                     TEST        DX,DX 
07C8    74 47                     JE          L$54 
07CA                          L$53:
07CA    89 D3                     MOV         BX,DX 
07CC    89 F0                     MOV         AX,SI 
07CE    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
07D1    9A 00 00 00 00            CALL        bool far Node::IsChildOf( Node far * ) 
07D6    84 C0                     TEST        AL,AL 
07D8    74 37                     JE          L$54 
07DA    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
07DD    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
07E0    C5 3F                     LDS         DI,dword ptr [BX] 
07E2    8B 5D 0A                  MOV         BX,word ptr 0xa[DI] 
07E5    89 5E EC                  MOV         word ptr -0x14[BP],BX 
07E8    8B 45 0C                  MOV         AX,word ptr 0xc[DI] 
07EB    89 46 EE                  MOV         word ptr -0x12[BP],AX 
07EE    8E 46 0C                  MOV         ES,word ptr 0xc[BP] 
07F1    26 FF 74 09               PUSH        word ptr ES:0x9[SI] 
07F5    26 FF 74 07               PUSH        word ptr ES:0x7[SI] 
07F9    26 FF 74 05               PUSH        word ptr ES:0x5[SI] 
07FD    26 FF 74 03               PUSH        word ptr ES:0x3[SI] 
0801    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
0804    8B 4E E6                  MOV         CX,word ptr -0x1a[BP] 
0807    89 F8                     MOV         AX,DI 
0809    8C DA                     MOV         DX,DS 
080B    C5 76 EC                  LDS         SI,dword ptr -0x14[BP] 
080E    FF 5C 10                  CALL        dword ptr 0x10[SI] 
0811                          L$54:
0811    C5 5E F6                  LDS         BX,dword ptr -0xa[BP] 
0814    8E 46 FA                  MOV         ES,word ptr -0x6[BP] 
0817    8B 76 F0                  MOV         SI,word ptr -0x10[BP] 
081A    26 03 5C 16               ADD         BX,word ptr ES:0x16[SI] 
081E    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
0821    88 07                     MOV         byte ptr [BX],AL 
0823    E9 A2 F9                  JMP         L$9 

Routine Size: 420 bytes,    Routine Base: Text_TEXT + 0682

No disassembly errors

List of external references

SYMBOL
-------
App far * far App::app	00C6 016B 0721 07B4 
bool far AppInterface::IsInterfaceNode( Node far * )
			00DD 
bool far Node::IsChildOf( Node far * )
			0189 07D2 
ElementStyle const far & far Node::GetStyle()
			009A 012C 0409 06DB 0775 
Font far * far Node::GetStyleFont()
			008A 01EF 06CB 
int far Font::GetGlyphWidth( char, FontStyle::Type )
			0425 
LinearAllocator far MemoryManager::pageAllocator
			059D 
MemBlockAllocator far MemoryManager::pageBlockAllocator
			000B 
MemBlockHandle far MemBlockAllocator::AllocString( char const far * )
			0013 
SubTextElement::Data far * far Allocator::Alloc<SubTextElement::Data far,int far,int far >( int, int )
			0677 
TextElement::Data far * far Allocator::Alloc<TextElement::Data far,MemBlockHandle far >( MemBlockHandle )
			0043 
void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned )
			00B9 03A2 06FB 
void far Layout::BreakNewLine()
			02BE 04A4 0640 
void far Layout::ProgressCursor( Node far *, int, int )
			029F 02F6 055A 0616 
void far MemBlockHandle::Commit()
			0670 
void far Node::AddChild( Node far * )
			05BD 

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 BYTE USE16 00000000 bytes

Segment: _DATA PARA USE16 00000000 bytes

Segment: _BSS PARA USE16 00000000 bytes

BSS Size: 0 bytes

Segment: Text_DATA1 PARA USE16 00000000 bytes

Segment: Text_DATA2 BYTE USE16 0000004B bytes
0000                          L$55:
0000    2E 2E 5C 2E 2E 5C 73 72 63 5C 4E 6F 64 65 73 5C ..\..\src\Nodes\
0010    54 65 78 74 2E 63 70 70 00                      Text.cpp.
0019                          L$56:
0019    2E 2E 5C 2E 2E 5C 73 72 63 5C 4E 6F 64 65 73 5C ..\..\src\Nodes\
0029    54 65 78 74 2E 63 70 70 00                      Text.cpp.
0032                          L$57:
0032    2E 2E 5C 2E 2E 5C 73 72 63 5C 4E 6F 64 65 73 5C ..\..\src\Nodes\
0042    54 65 78 74 2E 63 70 70 00                      Text.cpp.

File contains no line numbers.
Comdat: far MemBlockHandle::MemBlockHandle( MemBlockHandle const far & ) SEGMENT ANY 'Text_TEXT' 00000018 bytes
0000                          L$58:
0000                          far MemBlockHandle::MemBlockHandle( MemBlockHandle const far & ):
0000    56                        PUSH        SI 
0001    89 C6                     MOV         SI,AX 
0003    8E C2                     MOV         ES,DX 
0005    8E D9                     MOV         DS,CX 
0007    8A 07                     MOV         AL,byte ptr [BX] 
0009    26 88 04                  MOV         byte ptr ES:[SI],AL 
000C    43                        INC         BX 
000D    8D 44 01                  LEA         AX,0x1[SI] 
0010    9A 00 00 00 00            CALL        far MemBlockHandle::__fdhid::__fdhid( MemBlockHandle::__fdhid const far & ) 
0015    48                        DEC         AX 
0016    5E                        POP         SI 
0017    CB                        RETF        

Routine Size: 24 bytes,    Routine Base: W?$ct:MemBlockHandle$f(rfx$0$)_ + 0000

No disassembly errors

List of external references

SYMBOL
-------
far MemBlockHandle::__fdhid::__fdhid( MemBlockHandle::__fdhid const far & )
			0011 

File contains no line numbers.
Comdat: far MemBlockHandle::__fdhid::__fdhid( MemBlockHandle::__fdhid const far & ) SEGMENT ANY 'Text_TEXT' 00000010 bytes
0000                          far MemBlockHandle::__fdhid::__fdhid( MemBlockHandle::__fdhid const far & ):
0000    56                        PUSH        SI 
0001    57                        PUSH        DI 
0002    8E C2                     MOV         ES,DX 
0004    89 C7                     MOV         DI,AX 
0006    8E D9                     MOV         DS,CX 
0008    89 DE                     MOV         SI,BX 
000A    A5                        MOVSW       
000B    A5                        MOVSW       
000C    A5                        MOVSW       
000D    5F                        POP         DI 
000E    5E                        POP         SI 
000F    CB                        RETF        

Routine Size: 16 bytes,    Routine Base: W?$ct:__fdhid$:MemBlockHandle$f(rfx$0:1$)_ + 0000

No disassembly errors

List of external references

SYMBOL
-------

File contains no line numbers.
Comdat: TextElement::Data far * far Allocator::Alloc<TextElement::Data far,MemBlockHandle far >( MemBlockHandle ) SEGMENT ANY 'Text_TEXT' 00000060 bytes
0000                          TextElement::Data far * far Allocator::Alloc<TextElement::Data far,MemBlockHandle far >( MemBlockHandle ):
0000    53                        PUSH        BX 
0001    51                        PUSH        CX 
0002    56                        PUSH        SI 
0003    57                        PUSH        DI 
0004    55                        PUSH        BP 
0005    89 E5                     MOV         BP,SP 
0007    89 C6                     MOV         SI,AX 
0009    8E DA                     MOV         DS,DX 
000B    C4 3C                     LES         DI,dword ptr [SI] 
000D    BB 1E 00                  MOV         BX,0x001e 
0010    26 FF 1D                  CALL        dword ptr ES:[DI] 
0013    85 D2                     TEST        DX,DX 
0015    75 04                     JNE         L$59 
0017    85 C0                     TEST        AX,AX 
0019    74 39                     JE          L$61 
001B                          L$59:
001B    89 C3                     MOV         BX,AX 
001D    89 D1                     MOV         CX,DX 
001F    B8 1E 00                  MOV         AX,0x001e 
0022    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0027    85 D2                     TEST        DX,DX 
0029    75 04                     JNE         L$60 
002B    85 C0                     TEST        AX,AX 
002D    74 29                     JE          L$62 
002F                          L$60:
002F    BB 01 00                  MOV         BX,0x0001 
0032    9A 00 00 00 00            CALL        far Node::Node( Node::Type ) 
0037    05 14 00                  ADD         AX,0x0014 
003A    8C D1                     MOV         CX,SS 
003C    8D 5E 0E                  LEA         BX,0xe[BP] 
003F    9A 00 00 00 00            CALL        L$58 
0044    8E DA                     MOV         DS,DX 
0046    89 C3                     MOV         BX,AX 
0048    83 EB 14                  SUB         BX,0x0014 
004B    C7 47 1C FF FF            MOV         word ptr 0x1c[BX],0xffff 
0050    89 D8                     MOV         AX,BX 
0052    EB 04                     JMP         L$62 
0054                          L$61:
0054    31 C0                     XOR         AX,AX 
0056    31 D2                     XOR         DX,DX 
0058                          L$62:
0058    5D                        POP         BP 
0059    5F                        POP         DI 
005A    5E                        POP         SI 
005B    59                        POP         CX 
005C    5B                        POP         BX 
005D    CA 08 00                  RETF        0x0008 

Routine Size: 96 bytes,    Routine Base: W?Alloc$::1f$Data$:TextElement$$1f$MemBlockHandle$$:Allocator$f($3$)pf$1:2$ + 0000

No disassembly errors

List of external references

SYMBOL
-------
far Node::Node( Node::Type )
			0033 
void far * far operator new( int unsigned, void far * )
			0023 

File contains no line numbers.
Comdat: SubTextElement::Data far * far Allocator::Alloc<SubTextElement::Data far,int far,int far >( int, int ) SEGMENT ANY 'Text_TEXT' 0000005B bytes
0000                          SubTextElement::Data far * far Allocator::Alloc<SubTextElement::Data far,int far,int far >( int, int ):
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
001B    75 04                     JNE         L$63 
001D    85 C0                     TEST        AX,AX 
001F    74 30                     JE          L$65 
0021                          L$63:
0021    89 C3                     MOV         BX,AX 
0023    89 D1                     MOV         CX,DX 
0025    B8 18 00                  MOV         AX,0x0018 
0028    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
002D    85 D2                     TEST        DX,DX 
002F    75 04                     JNE         L$64 
0031    85 C0                     TEST        AX,AX 
0033    74 20                     JE          L$66 
0035                          L$64:
0035    BB 02 00                  MOV         BX,0x0002 
0038    9A 00 00 00 00            CALL        far Node::Node( Node::Type ) 
003D    89 C3                     MOV         BX,AX 
003F    8E DA                     MOV         DS,DX 
0041    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
0044    89 47 14                  MOV         word ptr 0x14[BX],AX 
0047    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
004A    89 47 16                  MOV         word ptr 0x16[BX],AX 
004D    89 D8                     MOV         AX,BX 
004F    EB 04                     JMP         L$66 
0051                          L$65:
0051    31 C0                     XOR         AX,AX 
0053    31 D2                     XOR         DX,DX 
0055                          L$66:
0055    89 EC                     MOV         SP,BP 
0057    5D                        POP         BP 
0058    5F                        POP         DI 
0059    5E                        POP         SI 
005A    CB                        RETF        

Routine Size: 91 bytes,    Routine Base: W?Alloc$::1f$Data$:SubTextElement$$1fi1fi:Allocator$f(ii)pf$1:2$ + 0000

No disassembly errors

List of external references

SYMBOL
-------
far Node::Node( Node::Type )
			0039 
void far * far operator new( int unsigned, void far * )
			0029 

File contains no line numbers.
Comdat: Stack<Coord far >::Entry far * far Allocator::Alloc<Stack<Coord far >::Entry far >() SEGMENT ANY 'Text_TEXT' 0000002F bytes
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
0012    75 04                     JNE         L$67 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$68 
0018                          L$67:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$69 
0026                          L$68:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$69:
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
Comdat: Stack<LayoutParams far >::Entry far * far Allocator::Alloc<Stack<LayoutParams far >::Entry far >() SEGMENT ANY 'Text_TEXT' 0000002F bytes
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
0012    75 04                     JNE         L$70 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$71 
0018                          L$70:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$72 
0026                          L$71:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$72:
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
SubTextElement::Data far * far SubTextElement::Construct( Allocator far &, int, int )
			Text_TEXT		00000676
TextElement::Data far * far TextElement::Construct( Allocator far &, char const far * )
			Text_TEXT		00000000
void far SubTextElement::Draw( DrawContext far &, Node far * )
			Text_TEXT		00000682
void far SubTextElement::GenerateLayout( Layout far &, Node far * )
			Text_TEXT		0000067B
void far TextElement::Draw( DrawContext far &, Node far * )
			Text_TEXT		00000053
void far TextElement::GenerateLayout( Layout far &, Node far * )
			Text_TEXT		000001D0
