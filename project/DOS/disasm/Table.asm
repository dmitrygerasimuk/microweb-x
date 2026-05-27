Module: F:\DOS\MICROWEB\dev\src\Nodes\Table.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: Table_TEXT BYTE USE16 00001EFA bytes
0000                          TableNode::Data far * far TableNode::Construct( Allocator far & ):
0000    53                        PUSH        BX 
0001    9A 00 00 00 00            CALL        TableNode::Data far * far Allocator::Alloc<TableNode::Data far >() 
0006    89 C3                     MOV         BX,AX 
0008    85 D2                     TEST        DX,DX 
000A    75 04                     JNE         L$1 
000C    85 C0                     TEST        AX,AX 
000E    74 0E                     JE          L$2 
0010                          L$1:
0010    8E DA                     MOV         DS,DX 
0012    C7 47 1C 02 00            MOV         word ptr 0x1c[BX],0x0002 
0017    C7 47 1A 02 00            MOV         word ptr 0x1a[BX],0x0002 
001C    5B                        POP         BX 
001D    CB                        RETF        
001E                          L$2:
001E    31 C0                     XOR         AX,AX 
0020    31 D2                     XOR         DX,DX 
0022    5B                        POP         BX 
0023    CB                        RETF        

Routine Size: 36 bytes,    Routine Base: Table_TEXT + 0000

0024                          void far TableNode::Draw( DrawContext far &, Node far * ):
0024    56                        PUSH        SI 
0025    57                        PUSH        DI 
0026    55                        PUSH        BP 
0027    89 E5                     MOV         BP,SP 
0029    83 EC 18                  SUB         SP,0x0018 
002C    89 DE                     MOV         SI,BX 
002E    89 4E FC                  MOV         word ptr -0x4[BP],CX 
0031    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
0034    89 5E E8                  MOV         word ptr -0x18[BP],BX 
0037    8C 5E F0                  MOV         word ptr -0x10[BP],DS 
003A    8B 47 03                  MOV         AX,word ptr 0x3[BX] 
003D    89 46 FA                  MOV         word ptr -0x6[BP],AX 
0040    8B 47 05                  MOV         AX,word ptr 0x5[BX] 
0043    89 46 F6                  MOV         word ptr -0xa[BP],AX 
0046    8B 47 07                  MOV         AX,word ptr 0x7[BX] 
0049    89 46 F8                  MOV         word ptr -0x8[BP],AX 
004C    8B 47 09                  MOV         AX,word ptr 0x9[BX] 
004F    89 46 F2                  MOV         word ptr -0xe[BP],AX 
0052    80 7F 2E FF               CMP         byte ptr 0x2e[BX],0xff 
0056    74 10                     JE          L$3 
0058    8E D9                     MOV         DS,CX 
005A    C5 1C                     LDS         BX,dword ptr [SI] 
005C    80 7F 08 00               CMP         byte ptr 0x8[BX],0x00 
0060    74 06                     JE          L$3 
0062    C6 46 FE 01               MOV         byte ptr -0x2[BP],0x01 
0066    EB 04                     JMP         L$4 
0068                          L$3:
0068    C6 46 FE 00               MOV         byte ptr -0x2[BP],0x00 
006C                          L$4:
006C    8E 5E F0                  MOV         DS,word ptr -0x10[BP] 
006F    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
0072    80 7F 1E 00               CMP         byte ptr 0x1e[BX],0x00 
0076    75 03                     JNE         L$5 
0078    E9 14 01                  JMP         L$7 
007B                          L$5:
007B    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
0080    8A 47 09                  MOV         AL,byte ptr 0x9[BX] 
0083    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0086    C5 3C                     LDS         DI,dword ptr [SI] 
0088    8B 5D 0A                  MOV         BX,word ptr 0xa[DI] 
008B    89 5E EA                  MOV         word ptr -0x16[BP],BX 
008E    8E 45 0C                  MOV         ES,word ptr 0xc[DI] 
0091    88 46 EC                  MOV         byte ptr -0x14[BP],AL 
0094    C6 46 ED 00               MOV         byte ptr -0x13[BP],0x00 
0098    FF 76 EC                  PUSH        word ptr -0x14[BP] 
009B    FF 76 F8                  PUSH        word ptr -0x8[BP] 
009E    FF 76 F6                  PUSH        word ptr -0xa[BP] 
00A1    FF 76 FA                  PUSH        word ptr -0x6[BP] 
00A4    89 F3                     MOV         BX,SI 
00A6    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
00A9    89 F8                     MOV         AX,DI 
00AB    8C DA                     MOV         DX,DS 
00AD    8B 7E EA                  MOV         DI,word ptr -0x16[BP] 
00B0    26 FF 5D 04               CALL        dword ptr ES:0x4[DI] 
00B4    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
00B7    C5 3C                     LDS         DI,dword ptr [SI] 
00B9    8B 5D 0A                  MOV         BX,word ptr 0xa[DI] 
00BC    89 5E EA                  MOV         word ptr -0x16[BP],BX 
00BF    8E 45 0C                  MOV         ES,word ptr 0xc[DI] 
00C2    FF 76 EC                  PUSH        word ptr -0x14[BP] 
00C5    FF 76 F8                  PUSH        word ptr -0x8[BP] 
00C8    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
00CB    03 46 F2                  ADD         AX,word ptr -0xe[BP] 
00CE    48                        DEC         AX 
00CF    50                        PUSH        AX 
00D0    FF 76 FA                  PUSH        word ptr -0x6[BP] 
00D3    89 F3                     MOV         BX,SI 
00D5    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
00D8    89 F8                     MOV         AX,DI 
00DA    8C DA                     MOV         DX,DS 
00DC    8B 7E EA                  MOV         DI,word ptr -0x16[BP] 
00DF    26 FF 5D 04               CALL        dword ptr ES:0x4[DI] 
00E3    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
00E6    C5 3C                     LDS         DI,dword ptr [SI] 
00E8    8B 5D 0A                  MOV         BX,word ptr 0xa[DI] 
00EB    89 5E EA                  MOV         word ptr -0x16[BP],BX 
00EE    8E 45 0C                  MOV         ES,word ptr 0xc[DI] 
00F1    FF 76 EC                  PUSH        word ptr -0x14[BP] 
00F4    8B 46 F2                  MOV         AX,word ptr -0xe[BP] 
00F7    48                        DEC         AX 
00F8    48                        DEC         AX 
00F9    89 46 EE                  MOV         word ptr -0x12[BP],AX 
00FC    50                        PUSH        AX 
00FD    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
0100    40                        INC         AX 
0101    89 46 F4                  MOV         word ptr -0xc[BP],AX 
0104    50                        PUSH        AX 
0105    FF 76 FA                  PUSH        word ptr -0x6[BP] 
0108    89 F3                     MOV         BX,SI 
010A    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
010D    89 F8                     MOV         AX,DI 
010F    8C DA                     MOV         DX,DS 
0111    8B 7E EA                  MOV         DI,word ptr -0x16[BP] 
0114    26 FF 5D 08               CALL        dword ptr ES:0x8[DI] 
0118    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
011B    C5 3C                     LDS         DI,dword ptr [SI] 
011D    8B 5D 0A                  MOV         BX,word ptr 0xa[DI] 
0120    89 5E EA                  MOV         word ptr -0x16[BP],BX 
0123    8E 45 0C                  MOV         ES,word ptr 0xc[DI] 
0126    FF 76 EC                  PUSH        word ptr -0x14[BP] 
0129    FF 76 EE                  PUSH        word ptr -0x12[BP] 
012C    FF 76 F4                  PUSH        word ptr -0xc[BP] 
012F    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
0132    03 46 F8                  ADD         AX,word ptr -0x8[BP] 
0135    48                        DEC         AX 
0136    50                        PUSH        AX 
0137    89 F3                     MOV         BX,SI 
0139    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
013C    89 F8                     MOV         AX,DI 
013E    8C DA                     MOV         DX,DS 
0140    8B 7E EA                  MOV         DI,word ptr -0x16[BP] 
0143    26 FF 5D 08               CALL        dword ptr ES:0x8[DI] 
0147    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
014B    74 40                     JE          L$6 
014D    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0150    C5 3C                     LDS         DI,dword ptr [SI] 
0152    8B 5D 0A                  MOV         BX,word ptr 0xa[DI] 
0155    89 5E EC                  MOV         word ptr -0x14[BP],BX 
0158    8B 45 0C                  MOV         AX,word ptr 0xc[DI] 
015B    89 46 EA                  MOV         word ptr -0x16[BP],AX 
015E    8E 46 F0                  MOV         ES,word ptr -0x10[BP] 
0161    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
0164    26 8A 47 2E               MOV         AL,byte ptr ES:0x2e[BX] 
0168    30 E4                     XOR         AH,AH 
016A    50                        PUSH        AX 
016B    FF 76 EE                  PUSH        word ptr -0x12[BP] 
016E    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
0171    48                        DEC         AX 
0172    48                        DEC         AX 
0173    50                        PUSH        AX 
0174    FF 76 F4                  PUSH        word ptr -0xc[BP] 
0177    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
017A    40                        INC         AX 
017B    50                        PUSH        AX 
017C    89 F3                     MOV         BX,SI 
017E    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
0181    89 F8                     MOV         AX,DI 
0183    8C DA                     MOV         DX,DS 
0185    8E 5E EA                  MOV         DS,word ptr -0x16[BP] 
0188    8B 76 EC                  MOV         SI,word ptr -0x14[BP] 
018B    EB 3E                     JMP         L$8 
018D                          L$6:
018D    EB 3F                     JMP         L$9 
018F                          L$7:
018F    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
0193    74 39                     JE          L$9 
0195    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0198    C5 3C                     LDS         DI,dword ptr [SI] 
019A    8B 5D 0A                  MOV         BX,word ptr 0xa[DI] 
019D    89 5E EA                  MOV         word ptr -0x16[BP],BX 
01A0    8B 45 0C                  MOV         AX,word ptr 0xc[DI] 
01A3    89 46 EC                  MOV         word ptr -0x14[BP],AX 
01A6    8E 46 F0                  MOV         ES,word ptr -0x10[BP] 
01A9    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
01AC    26 8A 47 2E               MOV         AL,byte ptr ES:0x2e[BX] 
01B0    30 E4                     XOR         AH,AH 
01B2    50                        PUSH        AX 
01B3    FF 76 F2                  PUSH        word ptr -0xe[BP] 
01B6    FF 76 F8                  PUSH        word ptr -0x8[BP] 
01B9    FF 76 F6                  PUSH        word ptr -0xa[BP] 
01BC    FF 76 FA                  PUSH        word ptr -0x6[BP] 
01BF    89 F3                     MOV         BX,SI 
01C1    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
01C4    89 F8                     MOV         AX,DI 
01C6    8C DA                     MOV         DX,DS 
01C8    C5 76 EA                  LDS         SI,dword ptr -0x16[BP] 
01CB                          L$8:
01CB    FF 5C 0C                  CALL        dword ptr 0xc[SI] 
01CE                          L$9:
01CE    89 EC                     MOV         SP,BP 
01D0    5D                        POP         BP 
01D1    5F                        POP         DI 
01D2    5E                        POP         SI 
01D3    CA 04 00                  RETF        0x0004 

Routine Size: 434 bytes,    Routine Base: Table_TEXT + 0024

01D6                          void far TableNode::BeginLayoutContext( Layout far &, Node far * ):
01D6    56                        PUSH        SI 
01D7    57                        PUSH        DI 
01D8    55                        PUSH        BP 
01D9    89 E5                     MOV         BP,SP 
01DB    83 EC 08                  SUB         SP,0x0008 
01DE    53                        PUSH        BX 
01DF    51                        PUSH        CX 
01E0    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
01E3    89 5E F8                  MOV         word ptr -0x8[BP],BX 
01E6    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
01E9    89 46 FA                  MOV         word ptr -0x6[BP],AX 
01EC    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
01EF    89 CA                     MOV         DX,CX 
01F1    9A 00 00 00 00            CALL        void far Layout::BreakNewLine() 
01F6    8E D9                     MOV         DS,CX 
01F8    8B 5E F6                  MOV         BX,word ptr -0xa[BP] 
01FB    FF 47 2A                  INC         word ptr 0x2a[BX] 
01FE    83 C3 14                  ADD         BX,0x0014 
0201    C5 37                     LDS         SI,dword ptr [BX] 
0203    8B 54 04                  MOV         DX,word ptr 0x4[SI] 
0206    8B 44 06                  MOV         AX,word ptr 0x6[SI] 
0209    85 C0                     TEST        AX,AX 
020B    75 04                     JNE         L$10 
020D    85 D2                     TEST        DX,DX 
020F    74 23                     JE          L$11 
0211                          L$10:
0211    89 D7                     MOV         DI,DX 
0213    8E C0                     MOV         ES,AX 
0215    8B 14                     MOV         DX,word ptr [SI] 
0217    8B 44 02                  MOV         AX,word ptr 0x2[SI] 
021A    26 89 15                  MOV         word ptr ES:[DI],DX 
021D    26 89 45 02               MOV         word ptr ES:0x2[DI],AX 
0221    8E D9                     MOV         DS,CX 
0223    C5 37                     LDS         SI,dword ptr [BX] 
0225    8B 44 04                  MOV         AX,word ptr 0x4[SI] 
0228    8B 54 06                  MOV         DX,word ptr 0x6[SI] 
022B    8E D9                     MOV         DS,CX 
022D    89 07                     MOV         word ptr [BX],AX 
022F    89 57 02                  MOV         word ptr 0x2[BX],DX 
0232    EB 59                     JMP         L$13 
0234                          L$11:
0234    8E D9                     MOV         DS,CX 
0236    8B 47 10                  MOV         AX,word ptr 0x10[BX] 
0239    8B 57 12                  MOV         DX,word ptr 0x12[BX] 
023C    9A 00 00 00 00            CALL        Stack<Coord far >::Entry far * far Allocator::Alloc<Stack<Coord far >::Entry far >() 
0241    89 C6                     MOV         SI,AX 
0243    89 56 FC                  MOV         word ptr -0x4[BP],DX 
0246    85 D2                     TEST        DX,DX 
0248    75 04                     JNE         L$12 
024A    85 C0                     TEST        AX,AX 
024C    74 3F                     JE          L$13 
024E                          L$12:
024E    8E D9                     MOV         DS,CX 
0250    C5 3F                     LDS         DI,dword ptr [BX] 
0252    89 45 04                  MOV         word ptr 0x4[DI],AX 
0255    89 55 06                  MOV         word ptr 0x6[DI],DX 
0258    8E D9                     MOV         DS,CX 
025A    8B 17                     MOV         DX,word ptr [BX] 
025C    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
025F    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0262    89 54 08                  MOV         word ptr 0x8[SI],DX 
0265    89 44 0A                  MOV         word ptr 0xa[SI],AX 
0268    C7 44 04 00 00            MOV         word ptr 0x4[SI],0x0000 
026D    C7 44 06 00 00            MOV         word ptr 0x6[SI],0x0000 
0272    8E D9                     MOV         DS,CX 
0274    C5 3F                     LDS         DI,dword ptr [BX] 
0276    8B 05                     MOV         AX,word ptr [DI] 
0278    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
027B    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
027E    89 04                     MOV         word ptr [SI],AX 
0280    89 54 02                  MOV         word ptr 0x2[SI],DX 
0283    8E D9                     MOV         DS,CX 
0285    89 37                     MOV         word ptr [BX],SI 
0287    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
028A    89 47 02                  MOV         word ptr 0x2[BX],AX 
028D                          L$13:
028D    8B 4E F4                  MOV         CX,word ptr -0xc[BP] 
0290    8B 5E F6                  MOV         BX,word ptr -0xa[BP] 
0293    83 C3 2C                  ADD         BX,0x002c 
0296    8E D9                     MOV         DS,CX 
0298    C5 37                     LDS         SI,dword ptr [BX] 
029A    8B 54 04                  MOV         DX,word ptr 0x4[SI] 
029D    8B 44 06                  MOV         AX,word ptr 0x6[SI] 
02A0    85 C0                     TEST        AX,AX 
02A2    75 04                     JNE         L$14 
02A4    85 D2                     TEST        DX,DX 
02A6    74 23                     JE          L$15 
02A8                          L$14:
02A8    89 D7                     MOV         DI,DX 
02AA    8E C0                     MOV         ES,AX 
02AC    8B 14                     MOV         DX,word ptr [SI] 
02AE    8B 44 02                  MOV         AX,word ptr 0x2[SI] 
02B1    26 89 15                  MOV         word ptr ES:[DI],DX 
02B4    26 89 45 02               MOV         word ptr ES:0x2[DI],AX 
02B8    8E D9                     MOV         DS,CX 
02BA    C5 37                     LDS         SI,dword ptr [BX] 
02BC    8B 44 04                  MOV         AX,word ptr 0x4[SI] 
02BF    8B 54 06                  MOV         DX,word ptr 0x6[SI] 
02C2    8E D9                     MOV         DS,CX 
02C4    89 07                     MOV         word ptr [BX],AX 
02C6    89 57 02                  MOV         word ptr 0x2[BX],DX 
02C9    EB 59                     JMP         L$17 
02CB                          L$15:
02CB    8E D9                     MOV         DS,CX 
02CD    8B 47 10                  MOV         AX,word ptr 0x10[BX] 
02D0    8B 57 12                  MOV         DX,word ptr 0x12[BX] 
02D3    9A 00 00 00 00            CALL        Stack<LayoutParams far >::Entry far * far Allocator::Alloc<Stack<LayoutParams far >::Entry far >() 
02D8    89 C6                     MOV         SI,AX 
02DA    89 56 FE                  MOV         word ptr -0x2[BP],DX 
02DD    85 D2                     TEST        DX,DX 
02DF    75 04                     JNE         L$16 
02E1    85 C0                     TEST        AX,AX 
02E3    74 3F                     JE          L$17 
02E5                          L$16:
02E5    8E D9                     MOV         DS,CX 
02E7    C5 3F                     LDS         DI,dword ptr [BX] 
02E9    89 45 04                  MOV         word ptr 0x4[DI],AX 
02EC    89 55 06                  MOV         word ptr 0x6[DI],DX 
02EF    8E D9                     MOV         DS,CX 
02F1    8B 07                     MOV         AX,word ptr [BX] 
02F3    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
02F6    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
02F9    89 44 08                  MOV         word ptr 0x8[SI],AX 
02FC    89 54 0A                  MOV         word ptr 0xa[SI],DX 
02FF    C7 44 04 00 00            MOV         word ptr 0x4[SI],0x0000 
0304    C7 44 06 00 00            MOV         word ptr 0x6[SI],0x0000 
0309    8E D9                     MOV         DS,CX 
030B    C5 3F                     LDS         DI,dword ptr [BX] 
030D    8B 05                     MOV         AX,word ptr [DI] 
030F    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0312    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0315    89 04                     MOV         word ptr [SI],AX 
0317    89 54 02                  MOV         word ptr 0x2[SI],DX 
031A    8E D9                     MOV         DS,CX 
031C    89 37                     MOV         word ptr [BX],SI 
031E    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
0321    89 47 02                  MOV         word ptr 0x2[BX],AX 
0324                          L$17:
0324    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
0327    8B 5E F6                  MOV         BX,word ptr -0xa[BP] 
032A    83 C3 14                  ADD         BX,0x0014 
032D    C4 37                     LES         SI,dword ptr [BX] 
032F    26 8B 14                  MOV         DX,word ptr ES:[SI] 
0332    26 8B 44 02               MOV         AX,word ptr ES:0x2[SI] 
0336    C4 76 0A                  LES         SI,dword ptr 0xa[BP] 
0339    26 89 54 03               MOV         word ptr ES:0x3[SI],DX 
033D    26 89 44 05               MOV         word ptr ES:0x5[SI],AX 
0341    8B 76 F6                  MOV         SI,word ptr -0xa[BP] 
0344    83 C6 2C                  ADD         SI,0x002c 
0347    C4 3C                     LES         DI,dword ptr [SI] 
0349    C5 37                     LDS         SI,dword ptr [BX] 
034B    26 8B 5D 02               MOV         BX,word ptr ES:0x2[DI] 
034F    2B 1C                     SUB         BX,word ptr [SI] 
0351    C5 76 F8                  LDS         SI,dword ptr -0x8[BP] 
0354    80 7C 14 02               CMP         byte ptr 0x14[SI],0x02 
0358    75 04                     JNE         L$18 
035A    C6 44 14 00               MOV         byte ptr 0x14[SI],0x00 
035E                          L$18:
035E    C5 76 F8                  LDS         SI,dword ptr -0x8[BP] 
0361    89 5C 30                  MOV         word ptr 0x30[SI],BX 
0364    89 F3                     MOV         BX,SI 
0366    80 7F 14 00               CMP         byte ptr 0x14[BX],0x00 
036A    75 03                     JNE         L$20 
036C                          L$19:
036C    E9 5F FE                  JMP         L$9 
036F                          L$20:
036F    8B 5F 1A                  MOV         BX,word ptr 0x1a[BX] 
0372    89 D9                     MOV         CX,BX 
0374    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
0377    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
037A    9A 00 00 00 00            CALL        void far Layout::PadHorizontal( int, int ) 
037F    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
0382    89 F3                     MOV         BX,SI 
0384    83 7F 18 00               CMP         word ptr 0x18[BX],0x0000 
0388    7E E2                     JLE         L$19 
038A    8B 5F 1A                  MOV         BX,word ptr 0x1a[BX] 
038D    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
0390    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
0393                          L$21:
0393    9A 00 00 00 00            CALL        void far Layout::PadVertical( int ) 
0398    EB D2                     JMP         L$19 

Routine Size: 452 bytes,    Routine Base: Table_TEXT + 01D6

039A                          void far TableNode::EndLayoutContext( Layout far &, Node far * ):
039A    56                        PUSH        SI 
039B    57                        PUSH        DI 
039C    55                        PUSH        BP 
039D    89 E5                     MOV         BP,SP 
039F    83 EC 74                  SUB         SP,0x0074 
03A2    53                        PUSH        BX 
03A3    51                        PUSH        CX 
03A4    8B 76 0A                  MOV         SI,word ptr 0xa[BP] 
03A7    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
03AA    89 46 BE                  MOV         word ptr -0x42[BP],AX 
03AD    8E D9                     MOV         DS,CX 
03AF    8D 7F 2C                  LEA         DI,0x2c[BX] 
03B2    C4 1D                     LES         BX,dword ptr [DI] 
03B4    26 8B 57 08               MOV         DX,word ptr ES:0x8[BX] 
03B8    26 8B 47 0A               MOV         AX,word ptr ES:0xa[BX] 
03BC    85 C0                     TEST        AX,AX 
03BE    75 04                     JNE         L$22 
03C0    85 D2                     TEST        DX,DX 
03C2    74 0B                     JE          L$23 
03C4                          L$22:
03C4    89 D0                     MOV         AX,DX 
03C6    26 8B 57 0A               MOV         DX,word ptr ES:0xa[BX] 
03CA    89 05                     MOV         word ptr [DI],AX 
03CC    89 55 02                  MOV         word ptr 0x2[DI],DX 
03CF                          L$23:
03CF    8E 5E 88                  MOV         DS,word ptr -0x78[BP] 
03D2    8B 5E 8A                  MOV         BX,word ptr -0x76[BP] 
03D5    83 C3 14                  ADD         BX,0x0014 
03D8    C4 3F                     LES         DI,dword ptr [BX] 
03DA    26 8B 55 08               MOV         DX,word ptr ES:0x8[DI] 
03DE    26 8B 45 0A               MOV         AX,word ptr ES:0xa[DI] 
03E2    85 C0                     TEST        AX,AX 
03E4    75 04                     JNE         L$24 
03E6    85 D2                     TEST        DX,DX 
03E8    74 0B                     JE          L$25 
03EA                          L$24:
03EA    89 D0                     MOV         AX,DX 
03EC    26 8B 55 0A               MOV         DX,word ptr ES:0xa[DI] 
03F0    89 07                     MOV         word ptr [BX],AX 
03F2    89 57 02                  MOV         word ptr 0x2[BX],DX 
03F5                          L$25:
03F5    8E 5E BE                  MOV         DS,word ptr -0x42[BP] 
03F8    80 7C 14 00               CMP         byte ptr 0x14[SI],0x00 
03FC    75 24                     JNE         L$26 
03FE    8B 54 2A                  MOV         DX,word ptr 0x2a[SI] 
0401    8B 44 2C                  MOV         AX,word ptr 0x2c[SI] 
0404    85 C0                     TEST        AX,AX 
0406    75 65                     JNE         L$32 
0408    85 D2                     TEST        DX,DX 
040A    75 61                     JNE         L$32 
040C    C7 44 16 00 00            MOV         word ptr 0x16[SI],0x0000 
0411    8B 44 16                  MOV         AX,word ptr 0x16[SI] 
0414    89 44 18                  MOV         word ptr 0x18[SI],AX 
0417    8B 5C 26                  MOV         BX,word ptr 0x26[SI] 
041A    8B 44 28                  MOV         AX,word ptr 0x28[SI] 
041D    89 46 D2                  MOV         word ptr -0x2e[BP],AX 
0420    EB 34                     JMP         L$30 
0422                          L$26:
0422    E9 A4 10                  JMP         L$242 
0425                          L$27:
0425    8E D9                     MOV         DS,CX 
0427    03 45 1A                  ADD         AX,word ptr 0x1a[DI] 
042A    8B 55 20                  MOV         DX,word ptr 0x20[DI] 
042D    8B 4D 22                  MOV         CX,word ptr 0x22[DI] 
0430    89 D7                     MOV         DI,DX 
0432                          L$28:
0432    85 C9                     TEST        CX,CX 
0434    75 EF                     JNE         L$27 
0436    85 FF                     TEST        DI,DI 
0438    75 EB                     JNE         L$27 
043A    8E 5E BE                  MOV         DS,word ptr -0x42[BP] 
043D    FF 44 18                  INC         word ptr 0x18[SI] 
0440    3B 44 16                  CMP         AX,word ptr 0x16[SI] 
0443    7E 03                     JLE         L$29 
0445    89 44 16                  MOV         word ptr 0x16[SI],AX 
0448                          L$29:
0448    8E 5E D2                  MOV         DS,word ptr -0x2e[BP] 
044B    8B 47 18                  MOV         AX,word ptr 0x18[BX] 
044E    8B 7F 1A                  MOV         DI,word ptr 0x1a[BX] 
0451    89 C3                     MOV         BX,AX 
0453    89 7E D2                  MOV         word ptr -0x2e[BP],DI 
0456                          L$30:
0456    83 7E D2 00               CMP         word ptr -0x2e[BP],0x0000 
045A    75 04                     JNE         L$31 
045C    85 DB                     TEST        BX,BX 
045E    74 10                     JE          L$33 
0460                          L$31:
0460    31 C0                     XOR         AX,AX 
0462    8E 5E D2                  MOV         DS,word ptr -0x2e[BP] 
0465    8B 7F 1C                  MOV         DI,word ptr 0x1c[BX] 
0468    8B 4F 1E                  MOV         CX,word ptr 0x1e[BX] 
046B    EB C5                     JMP         L$28 
046D                          L$32:
046D    E9 F4 05                  JMP         L$112 
0470                          L$33:
0470    8E 5E BE                  MOV         DS,word ptr -0x42[BP] 
0473    8B 54 2A                  MOV         DX,word ptr 0x2a[SI] 
0476    8B 44 2C                  MOV         AX,word ptr 0x2c[SI] 
0479    85 C0                     TEST        AX,AX 
047B    75 5E                     JNE         L$37 
047D    85 D2                     TEST        DX,DX 
047F    75 5A                     JNE         L$37 
0481    8B 44 18                  MOV         AX,word ptr 0x18[SI] 
0484    D1 E0                     SHL         AX,0x01 
0486    D1 E0                     SHL         AX,0x01 
0488    F7 64 16                  MUL         word ptr 0x16[SI] 
048B    89 46 AE                  MOV         word ptr -0x52[BP],AX 
048E    36 8B 16 0E 00            MOV         DX,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0xe 
0493    89 D0                     MOV         AX,DX 
0495    81 FA 00 04               CMP         DX,0x0400 
0499    73 05                     JAE         L$34 
049B    B8 00 04                  MOV         AX,0x0400 
049E    EB 09                     JMP         L$35 
04A0                          L$34:
04A0    81 FA 00 40               CMP         DX,0x4000 
04A4    76 03                     JBE         L$35 
04A6    B8 00 40                  MOV         AX,0x4000 
04A9                          L$35:
04A9    2D 08 00                  SUB         AX,0x0008 
04AC    3B 46 AE                  CMP         AX,word ptr -0x52[BP] 
04AF    73 09                     JAE         L$36 
04B1    36 C6 06 1C 00 01         MOV         byte ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x1c,0x01 
04B7    E9 C3 00                  JMP         L$47 
04BA                          L$36:
04BA    36 8B 16 08 00            MOV         DX,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x8 
04BF    36 A1 0A 00               MOV         AX,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0xa 
04C3    85 C0                     TEST        AX,AX 
04C5    75 52                     JNE         L$41 
04C7    85 D2                     TEST        DX,DX 
04C9    75 4E                     JNE         L$41 
04CB    36 A1 0E 00               MOV         AX,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0xe 
04CF    89 C1                     MOV         CX,AX 
04D1    3D 00 04                  CMP         AX,0x0400 
04D4    73 08                     JAE         L$38 
04D6    B9 00 04                  MOV         CX,0x0400 
04D9    EB 0B                     JMP         L$39 
04DB                          L$37:
04DB    E9 D3 01                  JMP         L$61 
04DE                          L$38:
04DE    3D 00 40                  CMP         AX,0x4000 
04E1    76 03                     JBE         L$39 
04E3    B9 00 40                  MOV         CX,0x4000 
04E6                          L$39:
04E6    89 C8                     MOV         AX,CX 
04E8    9A 00 00 00 00            CALL        void far * far operator new []( int unsigned ) 
04ED    89 C3                     MOV         BX,AX 
04EF    85 D2                     TEST        DX,DX 
04F1    75 0A                     JNE         L$40 
04F3    85 C0                     TEST        AX,AX 
04F5    75 06                     JNE         L$40 
04F7    31 C3                     XOR         BX,AX 
04F9    31 C9                     XOR         CX,CX 
04FB    EB 38                     JMP         L$44 
04FD                          L$40:
04FD    89 C7                     MOV         DI,AX 
04FF    8E C2                     MOV         ES,DX 
0501    8E DA                     MOV         DS,DX 
0503    C7 07 00 00               MOV         word ptr [BX],0x0000 
0507    C7 47 02 00 00            MOV         word ptr 0x2[BX],0x0000 
050C    89 C8                     MOV         AX,CX 
050E    81 F9 00 04               CMP         CX,0x0400 
0512    73 07                     JAE         L$42 
0514    B8 00 04                  MOV         AX,0x0400 
0517    EB 0B                     JMP         L$43 
0519                          L$41:
0519    EB 69                     JMP         L$48 
051B                          L$42:
051B    81 F9 00 40               CMP         CX,0x4000 
051F    76 03                     JBE         L$43 
0521    B8 00 40                  MOV         AX,0x4000 
0524                          L$43:
0524    2D 08 00                  SUB         AX,0x0008 
0527    26 89 45 04               MOV         word ptr ES:0x4[DI],AX 
052B    26 C7 45 06 00 00         MOV         word ptr ES:0x6[DI],0x0000 
0531    89 FB                     MOV         BX,DI 
0533    8C C1                     MOV         CX,ES 
0535                          L$44:
0535    36 89 1E 04 00            MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x4,BX 
053A    36 89 0E 06 00            MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x6,CX 
053F    36 89 1E 08 00            MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x8,BX 
0544    36 89 0E 0A 00            MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0xa,CX 
0549    85 C9                     TEST        CX,CX 
054B    75 04                     JNE         L$45 
054D    85 DB                     TEST        BX,BX 
054F    74 26                     JE          L$46 
0551                          L$45:
0551    B8 01 00                  MOV         AX,0x0001 
0554    36 A3 10 00               MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x10,AX 
0558    30 C0                     XOR         AL,AL 
055A    36 A3 12 00               MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x12,AX 
055E    8E D9                     MOV         DS,CX 
0560    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
0563    05 08 00                  ADD         AX,0x0008 
0566    8B 57 06                  MOV         DX,word ptr 0x6[BX] 
0569    83 D2 00                  ADC         DX,0x0000 
056C    36 A3 14 00               MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x14,AX 
0570    36 89 16 16 00            MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x16,DX 
0575    EB 0D                     JMP         L$48 
0577                          L$46:
0577    36 C6 06 1C 00 02         MOV         byte ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x1c,0x02 
057D                          L$47:
057D    31 C9                     XOR         CX,CX 
057F    31 DB                     XOR         BX,BX 
0581    E9 24 01                  JMP         L$60 
0584                          L$48:
0584    36 C5 1E 08 00            LDS         BX,dword ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x8 
0589    8D 47 08                  LEA         AX,0x8[BX] 
058C    8C 5E E4                  MOV         word ptr -0x1c[BP],DS 
058F    36 8B 3E 0C 00            MOV         DI,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0xc 
0594    01 C7                     ADD         DI,AX 
0596    36 A1 0C 00               MOV         AX,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0xc 
059A    03 46 AE                  ADD         AX,word ptr -0x52[BP] 
059D    83 7F 06 00               CMP         word ptr 0x6[BX],0x0000 
05A1    75 5D                     JNE         L$52 
05A3    3B 47 04                  CMP         AX,word ptr 0x4[BX] 
05A6    76 58                     JBE         L$52 
05A8    8B 17                     MOV         DX,word ptr [BX] 
05AA    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
05AD    85 C0                     TEST        AX,AX 
05AF    75 52                     JNE         L$53 
05B1    85 D2                     TEST        DX,DX 
05B3    75 4E                     JNE         L$53 
05B5    36 A1 0E 00               MOV         AX,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0xe 
05B9    89 C1                     MOV         CX,AX 
05BB    3D 00 04                  CMP         AX,0x0400 
05BE    73 05                     JAE         L$49 
05C0    B9 00 04                  MOV         CX,0x0400 
05C3    EB 08                     JMP         L$50 
05C5                          L$49:
05C5    3D 00 40                  CMP         AX,0x4000 
05C8    76 03                     JBE         L$50 
05CA    B9 00 40                  MOV         CX,0x4000 
05CD                          L$50:
05CD    89 C8                     MOV         AX,CX 
05CF    9A 00 00 00 00            CALL        void far * far operator new []( int unsigned ) 
05D4    89 C3                     MOV         BX,AX 
05D6    85 D2                     TEST        DX,DX 
05D8    75 0A                     JNE         L$51 
05DA    85 C0                     TEST        AX,AX 
05DC    75 06                     JNE         L$51 
05DE    31 C9                     XOR         CX,CX 
05E0    31 C0                     XOR         AX,AX 
05E2    EB 3B                     JMP         L$56 
05E4                          L$51:
05E4    89 C7                     MOV         DI,AX 
05E6    8E C2                     MOV         ES,DX 
05E8    8E DA                     MOV         DS,DX 
05EA    C7 07 00 00               MOV         word ptr [BX],0x0000 
05EE    C7 47 02 00 00            MOV         word ptr 0x2[BX],0x0000 
05F3    89 C8                     MOV         AX,CX 
05F5    81 F9 00 04               CMP         CX,0x0400 
05F9    73 0A                     JAE         L$54 
05FB    B8 00 04                  MOV         AX,0x0400 
05FE    EB 0E                     JMP         L$55 
0600                          L$52:
0600    E9 81 00                  JMP         L$59 
0603                          L$53:
0603    EB 5D                     JMP         L$58 
0605                          L$54:
0605    81 F9 00 40               CMP         CX,0x4000 
0609    76 03                     JBE         L$55 
060B    B8 00 40                  MOV         AX,0x4000 
060E                          L$55:
060E    2D 08 00                  SUB         AX,0x0008 
0611    26 89 45 04               MOV         word ptr ES:0x4[DI],AX 
0615    26 C7 45 06 00 00         MOV         word ptr ES:0x6[DI],0x0000 
061B    89 F9                     MOV         CX,DI 
061D    8C C0                     MOV         AX,ES 
061F                          L$56:
061F    36 C5 1E 08 00            LDS         BX,dword ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x8 
0624    89 0F                     MOV         word ptr [BX],CX 
0626    89 47 02                  MOV         word ptr 0x2[BX],AX 
0629    36 C5 1E 08 00            LDS         BX,dword ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x8 
062E    8B 17                     MOV         DX,word ptr [BX] 
0630    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
0633    85 C0                     TEST        AX,AX 
0635    75 07                     JNE         L$57 
0637    85 D2                     TEST        DX,DX 
0639    75 03                     JNE         L$57 
063B    E9 39 FF                  JMP         L$46 
063E                          L$57:
063E    36 83 06 10 00 01         ADD         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x10,0x0001 
0644    36 83 16 12 00 00         ADC         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x12,0x0000 
064A    C5 3F                     LDS         DI,dword ptr [BX] 
064C    8B 45 04                  MOV         AX,word ptr 0x4[DI] 
064F    05 08 00                  ADD         AX,0x0008 
0652    8B 55 06                  MOV         DX,word ptr 0x6[DI] 
0655    83 D2 00                  ADC         DX,0x0000 
0658    36 01 06 14 00            ADD         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x14,AX 
065D    36 11 16 16 00            ADC         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x16,DX 
0662                          L$58:
0662    36 C5 1E 08 00            LDS         BX,dword ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x8 
0667    8B 17                     MOV         DX,word ptr [BX] 
0669    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
066C    36 89 16 08 00            MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x8,DX 
0671    36 A3 0A 00               MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0xa,AX 
0675    36 C7 06 0C 00 00 00      MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0xc,0x0000 
067C    89 D7                     MOV         DI,DX 
067E    83 C7 08                  ADD         DI,0x0008 
0681    89 46 E4                  MOV         word ptr -0x1c[BP],AX 
0684                          L$59:
0684    31 C0                     XOR         AX,AX 
0686    8B 56 AE                  MOV         DX,word ptr -0x52[BP] 
0689    36 01 16 18 00            ADD         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x18,DX 
068E    36 11 06 1A 00            ADC         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x1a,AX 
0693    36 01 16 0C 00            ADD         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0xc,DX 
0698    B1 04                     MOV         CL,0x04 
069A    89 F8                     MOV         AX,DI 
069C    D3 E8                     SHR         AX,CL 
069E    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
06A1    01 C3                     ADD         BX,AX 
06A3    89 F9                     MOV         CX,DI 
06A5    83 E1 0F                  AND         CX,0x000f 
06A8                          L$60:
06A8    8E 5E BE                  MOV         DS,word ptr -0x42[BP] 
06AB    89 4C 2A                  MOV         word ptr 0x2a[SI],CX 
06AE    89 5C 2C                  MOV         word ptr 0x2c[SI],BX 
06B1                          L$61:
06B1    8E 5E BE                  MOV         DS,word ptr -0x42[BP] 
06B4    8B 54 22                  MOV         DX,word ptr 0x22[SI] 
06B7    8B 44 24                  MOV         AX,word ptr 0x24[SI] 
06BA    85 C0                     TEST        AX,AX 
06BC    75 5B                     JNE         L$65 
06BE    85 D2                     TEST        DX,DX 
06C0    75 57                     JNE         L$65 
06C2    B1 03                     MOV         CL,0x03 
06C4    8B 44 16                  MOV         AX,word ptr 0x16[SI] 
06C7    D3 E0                     SHL         AX,CL 
06C9    89 46 BA                  MOV         word ptr -0x46[BP],AX 
06CC    36 8B 16 0E 00            MOV         DX,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0xe 
06D1    89 D0                     MOV         AX,DX 
06D3    81 FA 00 04               CMP         DX,0x0400 
06D7    73 05                     JAE         L$62 
06D9    B8 00 04                  MOV         AX,0x0400 
06DC    EB 09                     JMP         L$63 
06DE                          L$62:
06DE    81 FA 00 40               CMP         DX,0x4000 
06E2    76 03                     JBE         L$63 
06E4    B8 00 40                  MOV         AX,0x4000 
06E7                          L$63:
06E7    2D 08 00                  SUB         AX,0x0008 
06EA    3B 46 BA                  CMP         AX,word ptr -0x46[BP] 
06ED    73 09                     JAE         L$64 
06EF    36 C6 06 1C 00 01         MOV         byte ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x1c,0x01 
06F5    E9 C3 00                  JMP         L$75 
06F8                          L$64:
06F8    36 8B 16 08 00            MOV         DX,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x8 
06FD    36 A1 0A 00               MOV         AX,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0xa 
0701    85 C0                     TEST        AX,AX 
0703    75 52                     JNE         L$69 
0705    85 D2                     TEST        DX,DX 
0707    75 4E                     JNE         L$69 
0709    36 A1 0E 00               MOV         AX,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0xe 
070D    89 C1                     MOV         CX,AX 
070F    3D 00 04                  CMP         AX,0x0400 
0712    73 08                     JAE         L$66 
0714    B9 00 04                  MOV         CX,0x0400 
0717    EB 0B                     JMP         L$67 
0719                          L$65:
0719    E9 D3 01                  JMP         L$89 
071C                          L$66:
071C    3D 00 40                  CMP         AX,0x4000 
071F    76 03                     JBE         L$67 
0721    B9 00 40                  MOV         CX,0x4000 
0724                          L$67:
0724    89 C8                     MOV         AX,CX 
0726    9A 00 00 00 00            CALL        void far * far operator new []( int unsigned ) 
072B    89 C3                     MOV         BX,AX 
072D    85 D2                     TEST        DX,DX 
072F    75 0A                     JNE         L$68 
0731    85 C0                     TEST        AX,AX 
0733    75 06                     JNE         L$68 
0735    31 C3                     XOR         BX,AX 
0737    31 C9                     XOR         CX,CX 
0739    EB 38                     JMP         L$72 
073B                          L$68:
073B    89 C7                     MOV         DI,AX 
073D    8E C2                     MOV         ES,DX 
073F    8E DA                     MOV         DS,DX 
0741    C7 07 00 00               MOV         word ptr [BX],0x0000 
0745    C7 47 02 00 00            MOV         word ptr 0x2[BX],0x0000 
074A    89 C8                     MOV         AX,CX 
074C    81 F9 00 04               CMP         CX,0x0400 
0750    73 07                     JAE         L$70 
0752    B8 00 04                  MOV         AX,0x0400 
0755    EB 0B                     JMP         L$71 
0757                          L$69:
0757    EB 69                     JMP         L$76 
0759                          L$70:
0759    81 F9 00 40               CMP         CX,0x4000 
075D    76 03                     JBE         L$71 
075F    B8 00 40                  MOV         AX,0x4000 
0762                          L$71:
0762    2D 08 00                  SUB         AX,0x0008 
0765    26 89 45 04               MOV         word ptr ES:0x4[DI],AX 
0769    26 C7 45 06 00 00         MOV         word ptr ES:0x6[DI],0x0000 
076F    89 FB                     MOV         BX,DI 
0771    8C C1                     MOV         CX,ES 
0773                          L$72:
0773    36 89 1E 04 00            MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x4,BX 
0778    36 89 0E 06 00            MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x6,CX 
077D    36 89 1E 08 00            MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x8,BX 
0782    36 89 0E 0A 00            MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0xa,CX 
0787    85 C9                     TEST        CX,CX 
0789    75 04                     JNE         L$73 
078B    85 DB                     TEST        BX,BX 
078D    74 26                     JE          L$74 
078F                          L$73:
078F    B8 01 00                  MOV         AX,0x0001 
0792    36 A3 10 00               MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x10,AX 
0796    30 C0                     XOR         AL,AL 
0798    36 A3 12 00               MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x12,AX 
079C    8E D9                     MOV         DS,CX 
079E    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
07A1    05 08 00                  ADD         AX,0x0008 
07A4    8B 57 06                  MOV         DX,word ptr 0x6[BX] 
07A7    83 D2 00                  ADC         DX,0x0000 
07AA    36 A3 14 00               MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x14,AX 
07AE    36 89 16 16 00            MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x16,DX 
07B3    EB 0D                     JMP         L$76 
07B5                          L$74:
07B5    36 C6 06 1C 00 02         MOV         byte ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x1c,0x02 
07BB                          L$75:
07BB    31 DB                     XOR         BX,BX 
07BD    31 C9                     XOR         CX,CX 
07BF    E9 24 01                  JMP         L$88 
07C2                          L$76:
07C2    36 C5 1E 08 00            LDS         BX,dword ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x8 
07C7    8D 47 08                  LEA         AX,0x8[BX] 
07CA    8C 5E E6                  MOV         word ptr -0x1a[BP],DS 
07CD    36 8B 3E 0C 00            MOV         DI,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0xc 
07D2    01 C7                     ADD         DI,AX 
07D4    36 A1 0C 00               MOV         AX,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0xc 
07D8    03 46 BA                  ADD         AX,word ptr -0x46[BP] 
07DB    83 7F 06 00               CMP         word ptr 0x6[BX],0x0000 
07DF    75 5D                     JNE         L$80 
07E1    3B 47 04                  CMP         AX,word ptr 0x4[BX] 
07E4    76 58                     JBE         L$80 
07E6    8B 17                     MOV         DX,word ptr [BX] 
07E8    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
07EB    85 C0                     TEST        AX,AX 
07ED    75 52                     JNE         L$81 
07EF    85 D2                     TEST        DX,DX 
07F1    75 4E                     JNE         L$81 
07F3    36 A1 0E 00               MOV         AX,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0xe 
07F7    89 C1                     MOV         CX,AX 
07F9    3D 00 04                  CMP         AX,0x0400 
07FC    73 05                     JAE         L$77 
07FE    B9 00 04                  MOV         CX,0x0400 
0801    EB 08                     JMP         L$78 
0803                          L$77:
0803    3D 00 40                  CMP         AX,0x4000 
0806    76 03                     JBE         L$78 
0808    B9 00 40                  MOV         CX,0x4000 
080B                          L$78:
080B    89 C8                     MOV         AX,CX 
080D    9A 00 00 00 00            CALL        void far * far operator new []( int unsigned ) 
0812    89 C3                     MOV         BX,AX 
0814    85 D2                     TEST        DX,DX 
0816    75 0A                     JNE         L$79 
0818    85 C0                     TEST        AX,AX 
081A    75 06                     JNE         L$79 
081C    31 C9                     XOR         CX,CX 
081E    31 C0                     XOR         AX,AX 
0820    EB 3B                     JMP         L$84 
0822                          L$79:
0822    89 C7                     MOV         DI,AX 
0824    8E C2                     MOV         ES,DX 
0826    8E DA                     MOV         DS,DX 
0828    C7 07 00 00               MOV         word ptr [BX],0x0000 
082C    C7 47 02 00 00            MOV         word ptr 0x2[BX],0x0000 
0831    89 C8                     MOV         AX,CX 
0833    81 F9 00 04               CMP         CX,0x0400 
0837    73 0A                     JAE         L$82 
0839    B8 00 04                  MOV         AX,0x0400 
083C    EB 0E                     JMP         L$83 
083E                          L$80:
083E    E9 81 00                  JMP         L$87 
0841                          L$81:
0841    EB 5D                     JMP         L$86 
0843                          L$82:
0843    81 F9 00 40               CMP         CX,0x4000 
0847    76 03                     JBE         L$83 
0849    B8 00 40                  MOV         AX,0x4000 
084C                          L$83:
084C    2D 08 00                  SUB         AX,0x0008 
084F    26 89 45 04               MOV         word ptr ES:0x4[DI],AX 
0853    26 C7 45 06 00 00         MOV         word ptr ES:0x6[DI],0x0000 
0859    89 F9                     MOV         CX,DI 
085B    8C C0                     MOV         AX,ES 
085D                          L$84:
085D    36 C5 1E 08 00            LDS         BX,dword ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x8 
0862    89 0F                     MOV         word ptr [BX],CX 
0864    89 47 02                  MOV         word ptr 0x2[BX],AX 
0867    36 C5 1E 08 00            LDS         BX,dword ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x8 
086C    8B 17                     MOV         DX,word ptr [BX] 
086E    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
0871    85 C0                     TEST        AX,AX 
0873    75 07                     JNE         L$85 
0875    85 D2                     TEST        DX,DX 
0877    75 03                     JNE         L$85 
0879    E9 39 FF                  JMP         L$74 
087C                          L$85:
087C    36 83 06 10 00 01         ADD         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x10,0x0001 
0882    36 83 16 12 00 00         ADC         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x12,0x0000 
0888    C5 3F                     LDS         DI,dword ptr [BX] 
088A    8B 55 04                  MOV         DX,word ptr 0x4[DI] 
088D    83 C2 08                  ADD         DX,0x0008 
0890    8B 45 06                  MOV         AX,word ptr 0x6[DI] 
0893    15 00 00                  ADC         AX,0x0000 
0896    36 01 16 14 00            ADD         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x14,DX 
089B    36 11 06 16 00            ADC         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x16,AX 
08A0                          L$86:
08A0    36 C5 1E 08 00            LDS         BX,dword ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x8 
08A5    8B 17                     MOV         DX,word ptr [BX] 
08A7    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
08AA    36 89 16 08 00            MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x8,DX 
08AF    36 A3 0A 00               MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0xa,AX 
08B3    36 C7 06 0C 00 00 00      MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0xc,0x0000 
08BA    89 D7                     MOV         DI,DX 
08BC    83 C7 08                  ADD         DI,0x0008 
08BF    89 46 E6                  MOV         word ptr -0x1a[BP],AX 
08C2                          L$87:
08C2    31 C0                     XOR         AX,AX 
08C4    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
08C7    36 01 16 18 00            ADD         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x18,DX 
08CC    36 11 06 1A 00            ADC         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x1a,AX 
08D1    36 01 16 0C 00            ADD         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0xc,DX 
08D6    B1 04                     MOV         CL,0x04 
08D8    89 F8                     MOV         AX,DI 
08DA    D3 E8                     SHR         AX,CL 
08DC    8B 4E E6                  MOV         CX,word ptr -0x1a[BP] 
08DF    01 C1                     ADD         CX,AX 
08E1    89 FB                     MOV         BX,DI 
08E3    83 E3 0F                  AND         BX,0x000f 
08E6                          L$88:
08E6    8E 5E BE                  MOV         DS,word ptr -0x42[BP] 
08E9    89 5C 22                  MOV         word ptr 0x22[SI],BX 
08EC    89 4C 24                  MOV         word ptr 0x24[SI],CX 
08EF                          L$89:
08EF    8E 5E BE                  MOV         DS,word ptr -0x42[BP] 
08F2    8B 54 2A                  MOV         DX,word ptr 0x2a[SI] 
08F5    8B 44 2C                  MOV         AX,word ptr 0x2c[SI] 
08F8    85 C0                     TEST        AX,AX 
08FA    75 04                     JNE         L$90 
08FC    85 D2                     TEST        DX,DX 
08FE    74 0E                     JE          L$91 
0900                          L$90:
0900    8B 54 22                  MOV         DX,word ptr 0x22[SI] 
0903    8B 44 24                  MOV         AX,word ptr 0x24[SI] 
0906    85 C0                     TEST        AX,AX 
0908    75 2A                     JNE         L$93 
090A    85 D2                     TEST        DX,DX 
090C    75 26                     JNE         L$93 
090E                          L$91:
090E    8E 5E BE                  MOV         DS,word ptr -0x42[BP] 
0911    C6 44 14 02               MOV         byte ptr 0x14[SI],0x02 
0915    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
0918    C7 47 07 00 00            MOV         word ptr 0x7[BX],0x0000 
091D    C7 47 09 00 00            MOV         word ptr 0x9[BX],0x0000 
0922    8E 5E 88                  MOV         DS,word ptr -0x78[BP] 
0925    8B 5E 8A                  MOV         BX,word ptr -0x76[BP] 
0928    83 7F 2A 00               CMP         word ptr 0x2a[BX],0x0000 
092C    7E 03                     JLE         L$92 
092E    FF 4F 2A                  DEC         word ptr 0x2a[BX] 
0931                          L$92:
0931    E9 FB 0B                  JMP         L$247 
0934                          L$93:
0934    31 C9                     XOR         CX,CX 
0936    EB 15                     JMP         L$95 
0938                          L$94:
0938    89 CB                     MOV         BX,CX 
093A    D1 E3                     SHL         BX,0x01 
093C    D1 E3                     SHL         BX,0x01 
093E    C5 44 2A                  LDS         AX,dword ptr 0x2a[SI] 
0941    01 C3                     ADD         BX,AX 
0943    C7 07 00 00               MOV         word ptr [BX],0x0000 
0947    C7 47 02 00 00            MOV         word ptr 0x2[BX],0x0000 
094C    41                        INC         CX 
094D                          L$95:
094D    8E 5E BE                  MOV         DS,word ptr -0x42[BP] 
0950    8B 44 18                  MOV         AX,word ptr 0x18[SI] 
0953    F7 6C 16                  IMUL        word ptr 0x16[SI] 
0956    39 C1                     CMP         CX,AX 
0958    7C DE                     JL          L$94 
095A    C7 46 AC 00 00            MOV         word ptr -0x54[BP],0x0000 
095F    8B 5C 26                  MOV         BX,word ptr 0x26[SI] 
0962    89 5E 90                  MOV         word ptr -0x70[BP],BX 
0965    8B 44 28                  MOV         AX,word ptr 0x28[SI] 
0968    89 46 B4                  MOV         word ptr -0x4c[BP],AX 
096B    EB 18                     JMP         L$97 
096D                          L$96:
096D    8E 5E B4                  MOV         DS,word ptr -0x4c[BP] 
0970    8B 5E 90                  MOV         BX,word ptr -0x70[BP] 
0973    8B 5F 18                  MOV         BX,word ptr 0x18[BX] 
0976    8B 7E 90                  MOV         DI,word ptr -0x70[BP] 
0979    8B 45 1A                  MOV         AX,word ptr 0x1a[DI] 
097C    89 5E 90                  MOV         word ptr -0x70[BP],BX 
097F    89 46 B4                  MOV         word ptr -0x4c[BP],AX 
0982    FF 46 AC                  INC         word ptr -0x54[BP] 
0985                          L$97:
0985    83 7E B4 00               CMP         word ptr -0x4c[BP],0x0000 
0989    75 06                     JNE         L$98 
098B    83 7E 90 00               CMP         word ptr -0x70[BP],0x0000 
098F    74 62                     JE          L$103 
0991                          L$98:
0991    31 C9                     XOR         CX,CX 
0993    8E 5E B4                  MOV         DS,word ptr -0x4c[BP] 
0996    8B 5E 90                  MOV         BX,word ptr -0x70[BP] 
0999    8B 5F 1C                  MOV         BX,word ptr 0x1c[BX] 
099C    8B 7E 90                  MOV         DI,word ptr -0x70[BP] 
099F    8B 45 1E                  MOV         AX,word ptr 0x1e[DI] 
09A2    EB 17                     JMP         L$100 
09A4                          L$99:
09A4    8E 5E 8C                  MOV         DS,word ptr -0x74[BP] 
09A7    89 4F 16                  MOV         word ptr 0x16[BX],CX 
09AA    8B 46 AC                  MOV         AX,word ptr -0x54[BP] 
09AD    89 47 18                  MOV         word ptr 0x18[BX],AX 
09B0    03 4F 1A                  ADD         CX,word ptr 0x1a[BX] 
09B3    8B 57 20                  MOV         DX,word ptr 0x20[BX] 
09B6    8B 47 22                  MOV         AX,word ptr 0x22[BX] 
09B9    89 D3                     MOV         BX,DX 
09BB                          L$100:
09BB    89 46 8C                  MOV         word ptr -0x74[BP],AX 
09BE    83 7E 8C 00               CMP         word ptr -0x74[BP],0x0000 
09C2    75 04                     JNE         L$101 
09C4    85 DB                     TEST        BX,BX 
09C6    74 A5                     JE          L$96 
09C8                          L$101:
09C8    8E 5E BE                  MOV         DS,word ptr -0x42[BP] 
09CB    3B 4C 16                  CMP         CX,word ptr 0x16[SI] 
09CE    7D 25                     JGE         L$104 
09D0    8B 46 AC                  MOV         AX,word ptr -0x54[BP] 
09D3    F7 6C 16                  IMUL        word ptr 0x16[SI] 
09D6    89 C2                     MOV         DX,AX 
09D8    01 CA                     ADD         DX,CX 
09DA    D1 E2                     SHL         DX,0x01 
09DC    D1 E2                     SHL         DX,0x01 
09DE    C5 7C 2A                  LDS         DI,dword ptr 0x2a[SI] 
09E1    01 D7                     ADD         DI,DX 
09E3    8B 15                     MOV         DX,word ptr [DI] 
09E5    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
09E8    85 C0                     TEST        AX,AX 
09EA    75 04                     JNE         L$102 
09EC    85 D2                     TEST        DX,DX 
09EE    74 05                     JE          L$104 
09F0                          L$102:
09F0    41                        INC         CX 
09F1    EB D5                     JMP         L$101 
09F3                          L$103:
09F3    EB 6F                     JMP         L$112 
09F5                          L$104:
09F5    8E 5E BE                  MOV         DS,word ptr -0x42[BP] 
09F8    3B 4C 16                  CMP         CX,word ptr 0x16[SI] 
09FB    75 03                     JNE         L$105 
09FD    E9 6D FF                  JMP         L$96 
0A00                          L$105:
0A00    C7 46 C4 00 00            MOV         word ptr -0x3c[BP],0x0000 
0A05    EB 3A                     JMP         L$109 
0A07                          L$106:
0A07    8B 46 AC                  MOV         AX,word ptr -0x54[BP] 
0A0A    03 46 C4                  ADD         AX,word ptr -0x3c[BP] 
0A0D    F7 6C 16                  IMUL        word ptr 0x16[SI] 
0A10    01 C8                     ADD         AX,CX 
0A12    03 46 B6                  ADD         AX,word ptr -0x4a[BP] 
0A15    D1 E0                     SHL         AX,0x01 
0A17    D1 E0                     SHL         AX,0x01 
0A19    C5 7C 2A                  LDS         DI,dword ptr 0x2a[SI] 
0A1C    01 C7                     ADD         DI,AX 
0A1E    89 1D                     MOV         word ptr [DI],BX 
0A20    8B 46 8C                  MOV         AX,word ptr -0x74[BP] 
0A23    89 45 02                  MOV         word ptr 0x2[DI],AX 
0A26    FF 46 B6                  INC         word ptr -0x4a[BP] 
0A29                          L$107:
0A29    8B 46 B6                  MOV         AX,word ptr -0x4a[BP] 
0A2C    8E 5E 8C                  MOV         DS,word ptr -0x74[BP] 
0A2F    3B 47 1A                  CMP         AX,word ptr 0x1a[BX] 
0A32    7D 0A                     JGE         L$108 
0A34    01 C8                     ADD         AX,CX 
0A36    8E 5E BE                  MOV         DS,word ptr -0x42[BP] 
0A39    3B 44 16                  CMP         AX,word ptr 0x16[SI] 
0A3C    7C C9                     JL          L$106 
0A3E                          L$108:
0A3E    FF 46 C4                  INC         word ptr -0x3c[BP] 
0A41                          L$109:
0A41    8B 46 C4                  MOV         AX,word ptr -0x3c[BP] 
0A44    8E 5E 8C                  MOV         DS,word ptr -0x74[BP] 
0A47    3B 47 1C                  CMP         AX,word ptr 0x1c[BX] 
0A4A    7C 03                     JL          L$111 
0A4C                          L$110:
0A4C    E9 55 FF                  JMP         L$99 
0A4F                          L$111:
0A4F    8B 46 AC                  MOV         AX,word ptr -0x54[BP] 
0A52    03 46 C4                  ADD         AX,word ptr -0x3c[BP] 
0A55    8E 5E BE                  MOV         DS,word ptr -0x42[BP] 
0A58    3B 44 18                  CMP         AX,word ptr 0x18[SI] 
0A5B    7D EF                     JGE         L$110 
0A5D    C7 46 B6 00 00            MOV         word ptr -0x4a[BP],0x0000 
0A62    EB C5                     JMP         L$107 
0A64                          L$112:
0A64    31 C0                     XOR         AX,AX 
0A66    B1 03                     MOV         CL,0x03 
0A68    EB 1D                     JMP         L$114 
0A6A                          L$113:
0A6A    89 C3                     MOV         BX,AX 
0A6C    D3 E3                     SHL         BX,CL 
0A6E    C5 54 22                  LDS         DX,dword ptr 0x22[SI] 
0A71    01 D3                     ADD         BX,DX 
0A73    C7 07 00 00               MOV         word ptr [BX],0x0000 
0A77    C7 47 02 00 00            MOV         word ptr 0x2[BX],0x0000 
0A7C    C7 47 04 00 00            MOV         word ptr 0x4[BX],0x0000 
0A81    C7 47 06 00 00            MOV         word ptr 0x6[BX],0x0000 
0A86    40                        INC         AX 
0A87                          L$114:
0A87    8E 5E BE                  MOV         DS,word ptr -0x42[BP] 
0A8A    3B 44 16                  CMP         AX,word ptr 0x16[SI] 
0A8D    7C DB                     JL          L$113 
0A8F    8B 4C 16                  MOV         CX,word ptr 0x16[SI] 
0A92    EB 06                     JMP         L$116 
0A94                          L$115:
0A94    8E 5E BE                  MOV         DS,word ptr -0x42[BP] 
0A97    FF 4C 16                  DEC         word ptr 0x16[SI] 
0A9A                          L$116:
0A9A    49                        DEC         CX 
0A9B    85 C9                     TEST        CX,CX 
0A9D    7C 60                     JL          L$123 
0A9F    30 C0                     XOR         AL,AL 
0AA1    8E 5E BE                  MOV         DS,word ptr -0x42[BP] 
0AA4    8B 5C 26                  MOV         BX,word ptr 0x26[SI] 
0AA7    8B 54 28                  MOV         DX,word ptr 0x28[SI] 
0AAA    EB 0B                     JMP         L$118 
0AAC                          L$117:
0AAC    8E 5E B0                  MOV         DS,word ptr -0x50[BP] 
0AAF    8B 7F 18                  MOV         DI,word ptr 0x18[BX] 
0AB2    8B 57 1A                  MOV         DX,word ptr 0x1a[BX] 
0AB5    89 FB                     MOV         BX,DI 
0AB7                          L$118:
0AB7    89 56 B0                  MOV         word ptr -0x50[BP],DX 
0ABA    83 7E B0 00               CMP         word ptr -0x50[BP],0x0000 
0ABE    75 04                     JNE         L$119 
0AC0    85 DB                     TEST        BX,BX 
0AC2    74 3D                     JE          L$124 
0AC4                          L$119:
0AC4    84 C0                     TEST        AL,AL 
0AC6    75 39                     JNE         L$124 
0AC8    8E 5E B0                  MOV         DS,word ptr -0x50[BP] 
0ACB    8B 7F 1C                  MOV         DI,word ptr 0x1c[BX] 
0ACE    8B 57 1E                  MOV         DX,word ptr 0x1e[BX] 
0AD1    EB 0F                     JMP         L$121 
0AD3                          L$120:
0AD3    8E 5E A2                  MOV         DS,word ptr -0x5e[BP] 
0AD6    8B 55 20                  MOV         DX,word ptr 0x20[DI] 
0AD9    89 56 D6                  MOV         word ptr -0x2a[BP],DX 
0ADC    8B 55 22                  MOV         DX,word ptr 0x22[DI] 
0ADF    8B 7E D6                  MOV         DI,word ptr -0x2a[BP] 
0AE2                          L$121:
0AE2    89 56 A2                  MOV         word ptr -0x5e[BP],DX 
0AE5    83 7E A2 00               CMP         word ptr -0x5e[BP],0x0000 
0AE9    75 04                     JNE         L$122 
0AEB    85 FF                     TEST        DI,DI 
0AED    74 BD                     JE          L$117 
0AEF                          L$122:
0AEF    84 C0                     TEST        AL,AL 
0AF1    75 B9                     JNE         L$117 
0AF3    8E 5E A2                  MOV         DS,word ptr -0x5e[BP] 
0AF6    3B 4D 16                  CMP         CX,word ptr 0x16[DI] 
0AF9    75 D8                     JNE         L$120 
0AFB    B0 01                     MOV         AL,0x01 
0AFD    EB D4                     JMP         L$120 
0AFF                          L$123:
0AFF    EB 04                     JMP         L$125 
0B01                          L$124:
0B01    84 C0                     TEST        AL,AL 
0B03    74 8F                     JE          L$115 
0B05                          L$125:
0B05    8E 5E 88                  MOV         DS,word ptr -0x78[BP] 
0B08    8B 7E 8A                  MOV         DI,word ptr -0x76[BP] 
0B0B    83 C7 2C                  ADD         DI,0x002c 
0B0E    C5 1D                     LDS         BX,dword ptr [DI] 
0B10    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
0B13    2B 07                     SUB         AX,word ptr [BX] 
0B15    89 46 AA                  MOV         word ptr -0x56[BP],AX 
0B18    8E 5E BE                  MOV         DS,word ptr -0x42[BP] 
0B1B    8D 5C 32                  LEA         BX,0x32[SI] 
0B1E    83 3F 00                  CMP         word ptr [BX],0x0000 
0B21    74 11                     JE          L$126 
0B23    8B 5C 32                  MOV         BX,word ptr 0x32[SI] 
0B26    8B 46 8A                  MOV         AX,word ptr -0x76[BP] 
0B29    8B 56 88                  MOV         DX,word ptr -0x78[BP] 
0B2C    9A 00 00 00 00            CALL        int far Layout::CalculateWidth( ExplicitDimension ) 
0B31    89 46 AA                  MOV         word ptr -0x56[BP],AX 
0B34                          L$126:
0B34    C7 46 C6 00 00            MOV         word ptr -0x3a[BP],0x0000 
0B39    EB 09                     JMP         L$128 
0B3B                          L$127:
0B3B    FF 46 C6                  INC         word ptr -0x3a[BP] 
0B3E    83 7E C6 02               CMP         word ptr -0x3a[BP],0x0002 
0B42    7D 43                     JGE         L$132 
0B44                          L$128:
0B44    8E 5E BE                  MOV         DS,word ptr -0x42[BP] 
0B47    8B 5C 26                  MOV         BX,word ptr 0x26[SI] 
0B4A    89 5E C2                  MOV         word ptr -0x3e[BP],BX 
0B4D    8B 44 28                  MOV         AX,word ptr 0x28[SI] 
0B50    89 46 A6                  MOV         word ptr -0x5a[BP],AX 
0B53    EB 15                     JMP         L$130 
0B55                          L$129:
0B55    8E 5E A6                  MOV         DS,word ptr -0x5a[BP] 
0B58    8B 5E C2                  MOV         BX,word ptr -0x3e[BP] 
0B5B    8B 5F 18                  MOV         BX,word ptr 0x18[BX] 
0B5E    8B 7E C2                  MOV         DI,word ptr -0x3e[BP] 
0B61    8B 7D 1A                  MOV         DI,word ptr 0x1a[DI] 
0B64    89 5E C2                  MOV         word ptr -0x3e[BP],BX 
0B67    89 7E A6                  MOV         word ptr -0x5a[BP],DI 
0B6A                          L$130:
0B6A    83 7E A6 00               CMP         word ptr -0x5a[BP],0x0000 
0B6E    75 06                     JNE         L$131 
0B70    83 7E C2 00               CMP         word ptr -0x3e[BP],0x0000 
0B74    74 C5                     JE          L$127 
0B76                          L$131:
0B76    8E 5E A6                  MOV         DS,word ptr -0x5a[BP] 
0B79    8B 5E C2                  MOV         BX,word ptr -0x3e[BP] 
0B7C    8B 7F 1C                  MOV         DI,word ptr 0x1c[BX] 
0B7F    8B 47 1E                  MOV         AX,word ptr 0x1e[BX] 
0B82    89 46 94                  MOV         word ptr -0x6c[BP],AX 
0B85    EB 11                     JMP         L$134 
0B87                          L$132:
0B87    E9 36 02                  JMP         L$161 
0B8A                          L$133:
0B8A    8E 5E 94                  MOV         DS,word ptr -0x6c[BP] 
0B8D    8B 45 20                  MOV         AX,word ptr 0x20[DI] 
0B90    8B 55 22                  MOV         DX,word ptr 0x22[DI] 
0B93    89 C7                     MOV         DI,AX 
0B95    89 56 94                  MOV         word ptr -0x6c[BP],DX 
0B98                          L$134:
0B98    83 7E 94 00               CMP         word ptr -0x6c[BP],0x0000 
0B9C    75 04                     JNE         L$135 
0B9E    85 FF                     TEST        DI,DI 
0BA0    74 B3                     JE          L$129 
0BA2                          L$135:
0BA2    83 7E C6 00               CMP         word ptr -0x3a[BP],0x0000 
0BA6    75 09                     JNE         L$136 
0BA8    8E 5E 94                  MOV         DS,word ptr -0x6c[BP] 
0BAB    83 7D 1A 01               CMP         word ptr 0x1a[DI],0x0001 
0BAF    7F D9                     JG          L$133 
0BB1                          L$136:
0BB1    83 7E C6 01               CMP         word ptr -0x3a[BP],0x0001 
0BB5    75 09                     JNE         L$137 
0BB7    8E 5E 94                  MOV         DS,word ptr -0x6c[BP] 
0BBA    83 7D 1A 01               CMP         word ptr 0x1a[DI],0x0001 
0BBE    74 CA                     JE          L$133 
0BC0                          L$137:
0BC0    8E 5E BE                  MOV         DS,word ptr -0x42[BP] 
0BC3    8B 44 1C                  MOV         AX,word ptr 0x1c[SI] 
0BC6    D1 E0                     SHL         AX,0x01 
0BC8    8E 5E 94                  MOV         DS,word ptr -0x6c[BP] 
0BCB    8B 55 07                  MOV         DX,word ptr 0x7[DI] 
0BCE    01 C2                     ADD         DX,AX 
0BD0    89 56 A8                  MOV         word ptr -0x58[BP],DX 
0BD3    31 C0                     XOR         AX,AX 
0BD5    89 46 CA                  MOV         word ptr -0x36[BP],AX 
0BD8    89 46 9C                  MOV         word ptr -0x64[BP],AX 
0BDB    8D 5D 24                  LEA         BX,0x24[DI] 
0BDE    83 3F 00                  CMP         word ptr [BX],0x0000 
0BE1    74 4F                     JE          L$141 
0BE3    8D 5D 24                  LEA         BX,0x24[DI] 
0BE6    83 3F 00                  CMP         word ptr [BX],0x0000 
0BE9    7D 10                     JGE         L$139 
0BEB    8D 5D 24                  LEA         BX,0x24[DI] 
0BEE    8B 07                     MOV         AX,word ptr [BX] 
0BF0    85 C0                     TEST        AX,AX 
0BF2    7D 02                     JGE         L$138 
0BF4    F7 D8                     NEG         AX 
0BF6                          L$138:
0BF6    89 46 9C                  MOV         word ptr -0x64[BP],AX 
0BF9    EB 37                     JMP         L$141 
0BFB                          L$139:
0BFB    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
0C00    C5 47 10                  LDS         AX,dword ptr 0x10[BX] 
0C03    89 C3                     MOV         BX,AX 
0C05    8B 47 0E                  MOV         AX,word ptr 0xe[BX] 
0C08    99                        CWD         
0C09    89 46 DE                  MOV         word ptr -0x22[BP],AX 
0C0C    89 D1                     MOV         CX,DX 
0C0E    8E 5E 94                  MOV         DS,word ptr -0x6c[BP] 
0C11    8D 5D 24                  LEA         BX,0x24[DI] 
0C14    8B 07                     MOV         AX,word ptr [BX] 
0C16    85 C0                     TEST        AX,AX 
0C18    7D 02                     JGE         L$140 
0C1A    F7 D8                     NEG         AX 
0C1C                          L$140:
0C1C    99                        CWD         
0C1D    8B 5E DE                  MOV         BX,word ptr -0x22[BP] 
0C20    9A 00 00 00 00            CALL        __I4M 
0C25    BB 64 00                  MOV         BX,0x0064 
0C28    31 C9                     XOR         CX,CX 
0C2A    9A 00 00 00 00            CALL        __I4D 
0C2F    89 46 CA                  MOV         word ptr -0x36[BP],AX 
0C32                          L$141:
0C32    8B 46 A8                  MOV         AX,word ptr -0x58[BP] 
0C35    3B 46 AA                  CMP         AX,word ptr -0x56[BP] 
0C38    7E 06                     JLE         L$142 
0C3A    8B 46 AA                  MOV         AX,word ptr -0x56[BP] 
0C3D    89 46 A8                  MOV         word ptr -0x58[BP],AX 
0C40                          L$142:
0C40    8B 46 CA                  MOV         AX,word ptr -0x36[BP] 
0C43    3B 46 AA                  CMP         AX,word ptr -0x56[BP] 
0C46    7E 06                     JLE         L$143 
0C48    8B 46 AA                  MOV         AX,word ptr -0x56[BP] 
0C4B    89 46 CA                  MOV         word ptr -0x36[BP],AX 
0C4E                          L$143:
0C4E    83 7E C6 00               CMP         word ptr -0x3a[BP],0x0000 
0C52    75 63                     JNE         L$148 
0C54    B1 03                     MOV         CL,0x03 
0C56    8E 5E 94                  MOV         DS,word ptr -0x6c[BP] 
0C59    8B 45 16                  MOV         AX,word ptr 0x16[DI] 
0C5C    D3 E0                     SHL         AX,CL 
0C5E    8E 5E BE                  MOV         DS,word ptr -0x42[BP] 
0C61    C5 5C 22                  LDS         BX,dword ptr 0x22[SI] 
0C64    01 C3                     ADD         BX,AX 
0C66    8B 07                     MOV         AX,word ptr [BX] 
0C68    3B 46 A8                  CMP         AX,word ptr -0x58[BP] 
0C6B    7D 05                     JGE         L$144 
0C6D    8B 46 A8                  MOV         AX,word ptr -0x58[BP] 
0C70    89 07                     MOV         word ptr [BX],AX 
0C72                          L$144:
0C72    B1 03                     MOV         CL,0x03 
0C74    8E 5E 94                  MOV         DS,word ptr -0x6c[BP] 
0C77    8B 45 16                  MOV         AX,word ptr 0x16[DI] 
0C7A    D3 E0                     SHL         AX,CL 
0C7C    8E 5E BE                  MOV         DS,word ptr -0x42[BP] 
0C7F    C5 5C 22                  LDS         BX,dword ptr 0x22[SI] 
0C82    01 C3                     ADD         BX,AX 
0C84    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
0C87    3B 46 9C                  CMP         AX,word ptr -0x64[BP] 
0C8A    7D 06                     JGE         L$145 
0C8C    8B 46 9C                  MOV         AX,word ptr -0x64[BP] 
0C8F    89 47 06                  MOV         word ptr 0x6[BX],AX 
0C92                          L$145:
0C92    B1 03                     MOV         CL,0x03 
0C94    8E 5E 94                  MOV         DS,word ptr -0x6c[BP] 
0C97    8B 45 16                  MOV         AX,word ptr 0x16[DI] 
0C9A    D3 E0                     SHL         AX,CL 
0C9C    8E 5E BE                  MOV         DS,word ptr -0x42[BP] 
0C9F    C5 5C 22                  LDS         BX,dword ptr 0x22[SI] 
0CA2    01 C3                     ADD         BX,AX 
0CA4    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
0CA7    3B 46 CA                  CMP         AX,word ptr -0x36[BP] 
0CAA    7C 03                     JL          L$147 
0CAC                          L$146:
0CAC    E9 DB FE                  JMP         L$133 
0CAF                          L$147:
0CAF    8B 46 CA                  MOV         AX,word ptr -0x36[BP] 
0CB2    89 47 04                  MOV         word ptr 0x4[BX],AX 
0CB5    EB F5                     JMP         L$146 
0CB7                          L$148:
0CB7    8E 5E 94                  MOV         DS,word ptr -0x6c[BP] 
0CBA    8B 55 1A                  MOV         DX,word ptr 0x1a[DI] 
0CBD    4A                        DEC         DX 
0CBE    8E 5E BE                  MOV         DS,word ptr -0x42[BP] 
0CC1    8B 44 1A                  MOV         AX,word ptr 0x1a[SI] 
0CC4    F7 EA                     IMUL        DX 
0CC6    89 46 CC                  MOV         word ptr -0x34[BP],AX 
0CC9    31 C0                     XOR         AX,AX 
0CCB    89 46 92                  MOV         word ptr -0x6e[BP],AX 
0CCE    89 46 B2                  MOV         word ptr -0x4e[BP],AX 
0CD1    B1 03                     MOV         CL,0x03 
0CD3    EB 21                     JMP         L$150 
0CD5                          L$149:
0CD5    8B 55 16                  MOV         DX,word ptr 0x16[DI] 
0CD8    01 C2                     ADD         DX,AX 
0CDA    D3 E2                     SHL         DX,CL 
0CDC    8E 5E BE                  MOV         DS,word ptr -0x42[BP] 
0CDF    C5 5C 22                  LDS         BX,dword ptr 0x22[SI] 
0CE2    01 D3                     ADD         BX,DX 
0CE4    8B 17                     MOV         DX,word ptr [BX] 
0CE6    01 56 CC                  ADD         word ptr -0x34[BP],DX 
0CE9    8B 57 06                  MOV         DX,word ptr 0x6[BX] 
0CEC    01 56 92                  ADD         word ptr -0x6e[BP],DX 
0CEF    8B 57 04                  MOV         DX,word ptr 0x4[BX] 
0CF2    01 56 B2                  ADD         word ptr -0x4e[BP],DX 
0CF5    40                        INC         AX 
0CF6                          L$150:
0CF6    8E 5E 94                  MOV         DS,word ptr -0x6c[BP] 
0CF9    3B 45 1A                  CMP         AX,word ptr 0x1a[DI] 
0CFC    7C D7                     JL          L$149 
0CFE    8B 46 CC                  MOV         AX,word ptr -0x34[BP] 
0D01    3B 46 A8                  CMP         AX,word ptr -0x58[BP] 
0D04    7D 36                     JGE         L$153 
0D06    C7 46 8E 00 00            MOV         word ptr -0x72[BP],0x0000 
0D0B    B1 03                     MOV         CL,0x03 
0D0D    8E 46 94                  MOV         ES,word ptr -0x6c[BP] 
0D10    EB 1F                     JMP         L$152 
0D12                          L$151:
0D12    8B 5D 16                  MOV         BX,word ptr 0x16[DI] 
0D15    01 C3                     ADD         BX,AX 
0D17    D3 E3                     SHL         BX,CL 
0D19    8E 5E BE                  MOV         DS,word ptr -0x42[BP] 
0D1C    C5 54 22                  LDS         DX,dword ptr 0x22[SI] 
0D1F    01 D3                     ADD         BX,DX 
0D21    8B 46 A8                  MOV         AX,word ptr -0x58[BP] 
0D24    2B 46 CC                  SUB         AX,word ptr -0x34[BP] 
0D27    99                        CWD         
0D28    26 F7 7D 1A               IDIV        word ptr ES:0x1a[DI] 
0D2C    01 07                     ADD         word ptr [BX],AX 
0D2E    FF 46 8E                  INC         word ptr -0x72[BP] 
0D31                          L$152:
0D31    8B 46 8E                  MOV         AX,word ptr -0x72[BP] 
0D34    8E 5E 94                  MOV         DS,word ptr -0x6c[BP] 
0D37    3B 45 1A                  CMP         AX,word ptr 0x1a[DI] 
0D3A    7C D6                     JL          L$151 
0D3C                          L$153:
0D3C    8B 46 92                  MOV         AX,word ptr -0x6e[BP] 
0D3F    3B 46 9C                  CMP         AX,word ptr -0x64[BP] 
0D42    7D 38                     JGE         L$156 
0D44    C7 46 FA 00 00            MOV         word ptr -0x6[BP],0x0000 
0D49    B1 03                     MOV         CL,0x03 
0D4B    8E 46 94                  MOV         ES,word ptr -0x6c[BP] 
0D4E    EB 21                     JMP         L$155 
0D50                          L$154:
0D50    8B 45 16                  MOV         AX,word ptr 0x16[DI] 
0D53    03 46 FA                  ADD         AX,word ptr -0x6[BP] 
0D56    D3 E0                     SHL         AX,CL 
0D58    8E 5E BE                  MOV         DS,word ptr -0x42[BP] 
0D5B    C5 5C 22                  LDS         BX,dword ptr 0x22[SI] 
0D5E    01 C3                     ADD         BX,AX 
0D60    8B 46 9C                  MOV         AX,word ptr -0x64[BP] 
0D63    2B 46 92                  SUB         AX,word ptr -0x6e[BP] 
0D66    99                        CWD         
0D67    26 F7 7D 1A               IDIV        word ptr ES:0x1a[DI] 
0D6B    01 47 06                  ADD         word ptr 0x6[BX],AX 
0D6E    FF 46 FA                  INC         word ptr -0x6[BP] 
0D71                          L$155:
0D71    8E 5E 94                  MOV         DS,word ptr -0x6c[BP] 
0D74    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
0D77    3B 45 1A                  CMP         AX,word ptr 0x1a[DI] 
0D7A    7C D4                     JL          L$154 
0D7C                          L$156:
0D7C    8B 46 B2                  MOV         AX,word ptr -0x4e[BP] 
0D7F    3B 46 CA                  CMP         AX,word ptr -0x36[BP] 
0D82    7C 03                     JL          L$158 
0D84                          L$157:
0D84    E9 03 FE                  JMP         L$133 
0D87                          L$158:
0D87    C7 46 96 00 00            MOV         word ptr -0x6a[BP],0x0000 
0D8C    B1 03                     MOV         CL,0x03 
0D8E    8E 46 94                  MOV         ES,word ptr -0x6c[BP] 
0D91    EB 20                     JMP         L$160 
0D93                          L$159:
0D93    8B 55 16                  MOV         DX,word ptr 0x16[DI] 
0D96    01 C2                     ADD         DX,AX 
0D98    D3 E2                     SHL         DX,CL 
0D9A    8E 5E BE                  MOV         DS,word ptr -0x42[BP] 
0D9D    C5 5C 22                  LDS         BX,dword ptr 0x22[SI] 
0DA0    01 D3                     ADD         BX,DX 
0DA2    8B 46 CA                  MOV         AX,word ptr -0x36[BP] 
0DA5    2B 46 B2                  SUB         AX,word ptr -0x4e[BP] 
0DA8    99                        CWD         
0DA9    26 F7 7D 1A               IDIV        word ptr ES:0x1a[DI] 
0DAD    01 47 04                  ADD         word ptr 0x4[BX],AX 
0DB0    FF 46 96                  INC         word ptr -0x6a[BP] 
0DB3                          L$160:
0DB3    8B 46 96                  MOV         AX,word ptr -0x6a[BP] 
0DB6    8E 5E 94                  MOV         DS,word ptr -0x6c[BP] 
0DB9    3B 45 1A                  CMP         AX,word ptr 0x1a[DI] 
0DBC    7C D5                     JL          L$159 
0DBE    EB C4                     JMP         L$157 
0DC0                          L$161:
0DC0    8E 5E BE                  MOV         DS,word ptr -0x42[BP] 
0DC3    C7 44 20 00 00            MOV         word ptr 0x20[SI],0x0000 
0DC8    8B 44 16                  MOV         AX,word ptr 0x16[SI] 
0DCB    40                        INC         AX 
0DCC    F7 6C 1A                  IMUL        word ptr 0x1a[SI] 
0DCF    89 46 DC                  MOV         word ptr -0x24[BP],AX 
0DD2    8D 5C 32                  LEA         BX,0x32[SI] 
0DD5    8B 07                     MOV         AX,word ptr [BX] 
0DD7    85 C0                     TEST        AX,AX 
0DD9    75 6B                     JNE         L$168 
0DDB    89 46 A4                  MOV         word ptr -0x5c[BP],AX 
0DDE    8E 5E 88                  MOV         DS,word ptr -0x78[BP] 
0DE1    8B 5E 8A                  MOV         BX,word ptr -0x76[BP] 
0DE4    83 C3 2C                  ADD         BX,0x002c 
0DE7    C5 3F                     LDS         DI,dword ptr [BX] 
0DE9    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
0DEC    2B 05                     SUB         AX,word ptr [DI] 
0DEE    2B 46 DC                  SUB         AX,word ptr -0x24[BP] 
0DF1    89 46 E8                  MOV         word ptr -0x18[BP],AX 
0DF4    85 C0                     TEST        AX,AX 
0DF6    7D 05                     JGE         L$162 
0DF8    C7 46 E8 00 00            MOV         word ptr -0x18[BP],0x0000 
0DFD                          L$162:
0DFD    31 C0                     XOR         AX,AX 
0DFF    EB 20                     JMP         L$165 
0E01                          L$163:
0E01    83 7F 06 00               CMP         word ptr 0x6[BX],0x0000 
0E05    74 3B                     JE          L$167 
0E07    C7 47 02 00 00            MOV         word ptr 0x2[BX],0x0000 
0E0C                          L$164:
0E0C    B1 03                     MOV         CL,0x03 
0E0E    89 C3                     MOV         BX,AX 
0E10    D3 E3                     SHL         BX,CL 
0E12    8E 5E BE                  MOV         DS,word ptr -0x42[BP] 
0E15    C5 4C 22                  LDS         CX,dword ptr 0x22[SI] 
0E18    01 CB                     ADD         BX,CX 
0E1A    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
0E1D    01 56 A4                  ADD         word ptr -0x5c[BP],DX 
0E20    40                        INC         AX 
0E21                          L$165:
0E21    8E 5E BE                  MOV         DS,word ptr -0x42[BP] 
0E24    3B 44 16                  CMP         AX,word ptr 0x16[SI] 
0E27    7D 20                     JGE         L$169 
0E29    B1 03                     MOV         CL,0x03 
0E2B    89 C3                     MOV         BX,AX 
0E2D    D3 E3                     SHL         BX,CL 
0E2F    C5 54 22                  LDS         DX,dword ptr 0x22[SI] 
0E32    01 D3                     ADD         BX,DX 
0E34    83 7F 04 00               CMP         word ptr 0x4[BX],0x0000 
0E38    74 C7                     JE          L$163 
0E3A    8B 57 04                  MOV         DX,word ptr 0x4[BX] 
0E3D                          L$166:
0E3D    89 57 02                  MOV         word ptr 0x2[BX],DX 
0E40    EB CA                     JMP         L$164 
0E42                          L$167:
0E42    8B 17                     MOV         DX,word ptr [BX] 
0E44    EB F7                     JMP         L$166 
0E46                          L$168:
0E46    E9 CD 00                  JMP         L$182 
0E49                          L$169:
0E49    C7 46 F2 00 00            MOV         word ptr -0xe[BP],0x0000 
0E4E    EB 03                     JMP         L$171 
0E50                          L$170:
0E50    FF 46 F2                  INC         word ptr -0xe[BP] 
0E53                          L$171:
0E53    8E 5E BE                  MOV         DS,word ptr -0x42[BP] 
0E56    8B 46 F2                  MOV         AX,word ptr -0xe[BP] 
0E59    3B 44 16                  CMP         AX,word ptr 0x16[SI] 
0E5C    7D 09                     JGE         L$172 
0E5E    30 ED                     XOR         CH,CH 
0E60    C7 46 9E 00 00            MOV         word ptr -0x62[BP],0x0000 
0E65    EB 44                     JMP         L$176 
0E67                          L$172:
0E67    E9 95 00                  JMP         L$181 
0E6A                          L$173:
0E6A    8B 46 A4                  MOV         AX,word ptr -0x5c[BP] 
0E6D    99                        CWD         
0E6E    89 C3                     MOV         BX,AX 
0E70    89 D1                     MOV         CX,DX 
0E72    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
0E75    8B 56 D0                  MOV         DX,word ptr -0x30[BP] 
0E78    9A 00 00 00 00            CALL        __I4M 
0E7D    BB 64 00                  MOV         BX,0x0064 
0E80    2B 5E F4                  SUB         BX,word ptr -0xc[BP] 
0E83    B9 00 00                  MOV         CX,0x0000 
0E86    1B 4E D0                  SBB         CX,word ptr -0x30[BP] 
0E89    9A 00 00 00 00            CALL        __I4D 
0E8E                          L$174:
0E8E    89 45 02                  MOV         word ptr 0x2[DI],AX 
0E91    B1 03                     MOV         CL,0x03 
0E93    8B 5E 9E                  MOV         BX,word ptr -0x62[BP] 
0E96    D3 E3                     SHL         BX,CL 
0E98    8E 5E BE                  MOV         DS,word ptr -0x42[BP] 
0E9B    C5 54 22                  LDS         DX,dword ptr 0x22[SI] 
0E9E    01 D3                     ADD         BX,DX 
0EA0    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
0EA3    01 46 A4                  ADD         word ptr -0x5c[BP],AX 
0EA6    B5 01                     MOV         CH,0x01 
0EA8                          L$175:
0EA8    FF 46 9E                  INC         word ptr -0x62[BP] 
0EAB                          L$176:
0EAB    8B 46 9E                  MOV         AX,word ptr -0x62[BP] 
0EAE    8E 5E BE                  MOV         DS,word ptr -0x42[BP] 
0EB1    3B 44 16                  CMP         AX,word ptr 0x16[SI] 
0EB4    7D 42                     JGE         L$180 
0EB6    B1 03                     MOV         CL,0x03 
0EB8    89 C3                     MOV         BX,AX 
0EBA    D3 E3                     SHL         BX,CL 
0EBC    C5 7C 22                  LDS         DI,dword ptr 0x22[SI] 
0EBF    01 DF                     ADD         DI,BX 
0EC1    8B 45 06                  MOV         AX,word ptr 0x6[DI] 
0EC4    85 C0                     TEST        AX,AX 
0EC6    74 E0                     JE          L$175 
0EC8    F7 6E A4                  IMUL        word ptr -0x5c[BP] 
0ECB    99                        CWD         
0ECC    BB 64 00                  MOV         BX,0x0064 
0ECF    F7 FB                     IDIV        BX 
0ED1    3B 45 02                  CMP         AX,word ptr 0x2[DI] 
0ED4    74 D2                     JE          L$175 
0ED6    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
0ED9    29 46 A4                  SUB         word ptr -0x5c[BP],AX 
0EDC    8B 45 06                  MOV         AX,word ptr 0x6[DI] 
0EDF    99                        CWD         
0EE0    89 46 F4                  MOV         word ptr -0xc[BP],AX 
0EE3    89 56 D0                  MOV         word ptr -0x30[BP],DX 
0EE6    85 D2                     TEST        DX,DX 
0EE8    7F 09                     JG          L$179 
0EEA    74 03                     JE          L$178 
0EEC                          L$177:
0EEC    E9 7B FF                  JMP         L$173 
0EEF                          L$178:
0EEF    39 D8                     CMP         AX,BX 
0EF1    72 F9                     JB          L$177 
0EF3                          L$179:
0EF3    8B 46 A4                  MOV         AX,word ptr -0x5c[BP] 
0EF6    EB 96                     JMP         L$174 
0EF8                          L$180:
0EF8    84 ED                     TEST        CH,CH 
0EFA    74 03                     JE          L$181 
0EFC    E9 51 FF                  JMP         L$170 
0EFF                          L$181:
0EFF    8B 46 A4                  MOV         AX,word ptr -0x5c[BP] 
0F02    3B 46 E8                  CMP         AX,word ptr -0x18[BP] 
0F05    7F 0F                     JG          L$182 
0F07    8E 5E BE                  MOV         DS,word ptr -0x42[BP] 
0F0A    03 46 DC                  ADD         AX,word ptr -0x24[BP] 
0F0D    89 44 20                  MOV         word ptr 0x20[SI],AX 
0F10    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
0F13    89 47 07                  MOV         word ptr 0x7[BX],AX 
0F16                          L$182:
0F16    8E 5E BE                  MOV         DS,word ptr -0x42[BP] 
0F19    8D 5C 32                  LEA         BX,0x32[SI] 
0F1C    83 3F 00                  CMP         word ptr [BX],0x0000 
0F1F    75 06                     JNE         L$183 
0F21    83 7C 20 00               CMP         word ptr 0x20[SI],0x0000 
0F25    75 1B                     JNE         L$184 
0F27                          L$183:
0F27    8E 5E BE                  MOV         DS,word ptr -0x42[BP] 
0F2A    8D 5C 32                  LEA         BX,0x32[SI] 
0F2D    83 3F 00                  CMP         word ptr [BX],0x0000 
0F30    74 13                     JE          L$185 
0F32    8B 5C 32                  MOV         BX,word ptr 0x32[SI] 
0F35    8B 46 8A                  MOV         AX,word ptr -0x76[BP] 
0F38    8B 56 88                  MOV         DX,word ptr -0x78[BP] 
0F3B    9A 00 00 00 00            CALL        int far Layout::CalculateWidth( ExplicitDimension ) 
0F40    EB 13                     JMP         L$186 
0F42                          L$184:
0F42    E9 25 03                  JMP         L$225 
0F45                          L$185:
0F45    8E 5E 88                  MOV         DS,word ptr -0x78[BP] 
0F48    8B 7E 8A                  MOV         DI,word ptr -0x76[BP] 
0F4B    83 C7 2C                  ADD         DI,0x002c 
0F4E    C5 1D                     LDS         BX,dword ptr [DI] 
0F50    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
0F53    2B 07                     SUB         AX,word ptr [BX] 
0F55                          L$186:
0F55    8E 5E BE                  MOV         DS,word ptr -0x42[BP] 
0F58    89 44 20                  MOV         word ptr 0x20[SI],AX 
0F5B    8E 5E BE                  MOV         DS,word ptr -0x42[BP] 
0F5E    8B 44 20                  MOV         AX,word ptr 0x20[SI] 
0F61    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
0F64    89 47 07                  MOV         word ptr 0x7[BX],AX 
0F67    2B 46 DC                  SUB         AX,word ptr -0x24[BP] 
0F6A    89 46 98                  MOV         word ptr -0x68[BP],AX 
0F6D    89 C7                     MOV         DI,AX 
0F6F    31 C0                     XOR         AX,AX 
0F71    89 46 A0                  MOV         word ptr -0x60[BP],AX 
0F74    89 46 FE                  MOV         word ptr -0x2[BP],AX 
0F77    8E 5E BE                  MOV         DS,word ptr -0x42[BP] 
0F7A    8B 44 16                  MOV         AX,word ptr 0x16[SI] 
0F7D    85 C0                     TEST        AX,AX 
0F7F    74 0A                     JE          L$187 
0F81    89 C3                     MOV         BX,AX 
0F83    D1 E3                     SHL         BX,0x01 
0F85    8B 44 20                  MOV         AX,word ptr 0x20[SI] 
0F88    99                        CWD         
0F89    F7 FB                     IDIV        BX 
0F8B                          L$187:
0F8B    89 46 E2                  MOV         word ptr -0x1e[BP],AX 
0F8E    83 7E 98 00               CMP         word ptr -0x68[BP],0x0000 
0F92    7D 07                     JGE         L$188 
0F94    C7 46 98 00 00            MOV         word ptr -0x68[BP],0x0000 
0F99    31 FF                     XOR         DI,DI 
0F9B                          L$188:
0F9B    31 C0                     XOR         AX,AX 
0F9D    89 46 FC                  MOV         word ptr -0x4[BP],AX 
0FA0    89 46 EE                  MOV         word ptr -0x12[BP],AX 
0FA3    EB 3F                     JMP         L$194 
0FA5                          L$189:
0FA5    C7 47 02 00 00            MOV         word ptr 0x2[BX],0x0000 
0FAA                          L$190:
0FAA    B1 03                     MOV         CL,0x03 
0FAC    89 C3                     MOV         BX,AX 
0FAE    D3 E3                     SHL         BX,CL 
0FB0    8E 5E BE                  MOV         DS,word ptr -0x42[BP] 
0FB3    C5 54 22                  LDS         DX,dword ptr 0x22[SI] 
0FB6    01 D3                     ADD         BX,DX 
0FB8    83 7F 02 00               CMP         word ptr 0x2[BX],0x0000 
0FBC    74 05                     JE          L$191 
0FBE    2B 7F 02                  SUB         DI,word ptr 0x2[BX] 
0FC1    EB 20                     JMP         L$193 
0FC3                          L$191:
0FC3    83 7F 06 00               CMP         word ptr 0x6[BX],0x0000 
0FC7    74 0B                     JE          L$192 
0FC9    8B 57 06                  MOV         DX,word ptr 0x6[BX] 
0FCC    01 56 FC                  ADD         word ptr -0x4[BP],DX 
0FCF    FF 46 EE                  INC         word ptr -0x12[BP] 
0FD2    EB 0F                     JMP         L$193 
0FD4                          L$192:
0FD4    8B 17                     MOV         DX,word ptr [BX] 
0FD6    01 56 A0                  ADD         word ptr -0x60[BP],DX 
0FD9    85 D2                     TEST        DX,DX 
0FDB    74 06                     JE          L$193 
0FDD    8B 56 E2                  MOV         DX,word ptr -0x1e[BP] 
0FE0    01 56 FE                  ADD         word ptr -0x2[BP],DX 
0FE3                          L$193:
0FE3    40                        INC         AX 
0FE4                          L$194:
0FE4    8E 5E BE                  MOV         DS,word ptr -0x42[BP] 
0FE7    3B 44 16                  CMP         AX,word ptr 0x16[SI] 
0FEA    7D 19                     JGE         L$195 
0FEC    B1 03                     MOV         CL,0x03 
0FEE    89 C3                     MOV         BX,AX 
0FF0    D3 E3                     SHL         BX,CL 
0FF2    C5 54 22                  LDS         DX,dword ptr 0x22[SI] 
0FF5    01 D3                     ADD         BX,DX 
0FF7    83 7F 04 00               CMP         word ptr 0x4[BX],0x0000 
0FFB    74 A8                     JE          L$189 
0FFD    8B 57 04                  MOV         DX,word ptr 0x4[BX] 
1000    89 57 02                  MOV         word ptr 0x2[BX],DX 
1003    EB A5                     JMP         L$190 
1005                          L$195:
1005    85 FF                     TEST        DI,DI 
1007    7D 02                     JGE         L$196 
1009    31 FF                     XOR         DI,DI 
100B                          L$196:
100B    83 7E EE 00               CMP         word ptr -0x12[BP],0x0000 
100F    74 11                     JE          L$197 
1011    85 FF                     TEST        DI,DI 
1013    7E 0D                     JLE         L$197 
1015    89 7E F6                  MOV         word ptr -0xa[BP],DI 
1018    31 C0                     XOR         AX,AX 
101A    89 46 EC                  MOV         word ptr -0x14[BP],AX 
101D    89 46 B8                  MOV         word ptr -0x48[BP],AX 
1020    EB 52                     JMP         L$202 
1022                          L$197:
1022    E9 A6 00                  JMP         L$204 
1025                          L$198:
1025    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
1028    99                        CWD         
1029    89 C3                     MOV         BX,AX 
102B    89 D1                     MOV         CX,DX 
102D    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
1030    99                        CWD         
1031    9A 00 00 00 00            CALL        __I4M 
1036    BB 64 00                  MOV         BX,0x0064 
1039    31 C9                     XOR         CX,CX 
103B                          L$199:
103B    9A 00 00 00 00            CALL        __I4D 
1040    B1 03                     MOV         CL,0x03 
1042    8B 5E B8                  MOV         BX,word ptr -0x48[BP] 
1045    D3 E3                     SHL         BX,CL 
1047    8E 5E BE                  MOV         DS,word ptr -0x42[BP] 
104A    C5 54 22                  LDS         DX,dword ptr 0x22[SI] 
104D    01 D3                     ADD         BX,DX 
104F    3B 07                     CMP         AX,word ptr [BX] 
1051    7D 09                     JGE         L$200 
1053    8B 17                     MOV         DX,word ptr [BX] 
1055    3B 56 F6                  CMP         DX,word ptr -0xa[BP] 
1058    7D 02                     JGE         L$200 
105A    89 D0                     MOV         AX,DX 
105C                          L$200:
105C    B1 03                     MOV         CL,0x03 
105E    8B 5E B8                  MOV         BX,word ptr -0x48[BP] 
1061    D3 E3                     SHL         BX,CL 
1063    8E 5E BE                  MOV         DS,word ptr -0x42[BP] 
1066    C5 4C 22                  LDS         CX,dword ptr 0x22[SI] 
1069    01 CB                     ADD         BX,CX 
106B    89 47 02                  MOV         word ptr 0x2[BX],AX 
106E    01 46 EC                  ADD         word ptr -0x14[BP],AX 
1071                          L$201:
1071    FF 46 B8                  INC         word ptr -0x48[BP] 
1074                          L$202:
1074    8B 46 B8                  MOV         AX,word ptr -0x48[BP] 
1077    8E 5E BE                  MOV         DS,word ptr -0x42[BP] 
107A    3B 44 16                  CMP         AX,word ptr 0x16[SI] 
107D    7D 43                     JGE         L$203 
107F    B1 03                     MOV         CL,0x03 
1081    D3 E0                     SHL         AX,CL 
1083    C5 5C 22                  LDS         BX,dword ptr 0x22[SI] 
1086    01 C3                     ADD         BX,AX 
1088    83 7F 06 00               CMP         word ptr 0x6[BX],0x0000 
108C    74 E3                     JE          L$201 
108E    83 7F 02 00               CMP         word ptr 0x2[BX],0x0000 
1092    75 DD                     JNE         L$201 
1094    83 7E FC 64               CMP         word ptr -0x4[BP],0x0064 
1098    7C 8B                     JL          L$198 
109A    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
109D    99                        CWD         
109E    89 C3                     MOV         BX,AX 
10A0    89 D1                     MOV         CX,DX 
10A2    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
10A5    99                        CWD         
10A6    9A 00 00 00 00            CALL        __I4M 
10AB    89 46 D8                  MOV         word ptr -0x28[BP],AX 
10AE    89 56 D6                  MOV         word ptr -0x2a[BP],DX 
10B1    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
10B4    99                        CWD         
10B5    89 C3                     MOV         BX,AX 
10B7    89 D1                     MOV         CX,DX 
10B9    8B 46 D8                  MOV         AX,word ptr -0x28[BP] 
10BC    8B 56 D6                  MOV         DX,word ptr -0x2a[BP] 
10BF    E9 79 FF                  JMP         L$199 
10C2                          L$203:
10C2    2B 7E EC                  SUB         DI,word ptr -0x14[BP] 
10C5    85 FF                     TEST        DI,DI 
10C7    7D 02                     JGE         L$204 
10C9    31 FF                     XOR         DI,DI 
10CB                          L$204:
10CB    C7 46 9A 00 00            MOV         word ptr -0x66[BP],0x0000 
10D0    3B 7E FE                  CMP         DI,word ptr -0x2[BP] 
10D3    7D 2E                     JGE         L$207 
10D5    8B 46 98                  MOV         AX,word ptr -0x68[BP] 
10D8    2B 46 FE                  SUB         AX,word ptr -0x2[BP] 
10DB    89 46 EA                  MOV         word ptr -0x16[BP],AX 
10DE    8B 46 98                  MOV         AX,word ptr -0x68[BP] 
10E1    29 F8                     SUB         AX,DI 
10E3    89 46 F8                  MOV         word ptr -0x8[BP],AX 
10E6    83 7E EA 00               CMP         word ptr -0x16[BP],0x0000 
10EA    7D 05                     JGE         L$205 
10EC    C7 46 EA 00 00            MOV         word ptr -0x16[BP],0x0000 
10F1                          L$205:
10F1    83 7E F8 00               CMP         word ptr -0x8[BP],0x0000 
10F5    7F 05                     JG          L$206 
10F7    C7 46 F8 01 00            MOV         word ptr -0x8[BP],0x0001 
10FC                          L$206:
10FC    C7 46 C8 00 00            MOV         word ptr -0x38[BP],0x0000 
1101    EB 1A                     JMP         L$209 
1103                          L$207:
1103    EB 69                     JMP         L$212 
1105                          L$208:
1105    B1 03                     MOV         CL,0x03 
1107    8B 5E C8                  MOV         BX,word ptr -0x38[BP] 
110A    D3 E3                     SHL         BX,CL 
110C    8E 5E BE                  MOV         DS,word ptr -0x42[BP] 
110F    C5 54 22                  LDS         DX,dword ptr 0x22[SI] 
1112    01 D3                     ADD         BX,DX 
1114    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
1117    01 46 9A                  ADD         word ptr -0x66[BP],AX 
111A    FF 46 C8                  INC         word ptr -0x38[BP] 
111D                          L$209:
111D    8B 46 C8                  MOV         AX,word ptr -0x38[BP] 
1120    8E 5E BE                  MOV         DS,word ptr -0x42[BP] 
1123    3B 44 16                  CMP         AX,word ptr 0x16[SI] 
1126    7D 4D                     JGE         L$213 
1128    B1 03                     MOV         CL,0x03 
112A    D3 E0                     SHL         AX,CL 
112C    C5 7C 22                  LDS         DI,dword ptr 0x22[SI] 
112F    01 C7                     ADD         DI,AX 
1131    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
1134    85 C0                     TEST        AX,AX 
1136    75 0D                     JNE         L$211 
1138    83 3D 00                  CMP         word ptr [DI],0x0000 
113B    74 C8                     JE          L$208 
113D    8B 46 E2                  MOV         AX,word ptr -0x1e[BP] 
1140                          L$210:
1140    89 45 02                  MOV         word ptr 0x2[DI],AX 
1143    EB C0                     JMP         L$208 
1145                          L$211:
1145    99                        CWD         
1146    89 C3                     MOV         BX,AX 
1148    89 D1                     MOV         CX,DX 
114A    8B 46 EA                  MOV         AX,word ptr -0x16[BP] 
114D    99                        CWD         
114E    9A 00 00 00 00            CALL        __I4M 
1153    89 46 D8                  MOV         word ptr -0x28[BP],AX 
1156    89 56 D6                  MOV         word ptr -0x2a[BP],DX 
1159    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
115C    99                        CWD         
115D    89 C3                     MOV         BX,AX 
115F    89 D1                     MOV         CX,DX 
1161    8B 46 D8                  MOV         AX,word ptr -0x28[BP] 
1164    8B 56 D6                  MOV         DX,word ptr -0x2a[BP] 
1167    9A 00 00 00 00            CALL        __I4D 
116C    EB D2                     JMP         L$210 
116E                          L$212:
116E    C7 46 D4 00 00            MOV         word ptr -0x2c[BP],0x0000 
1173    EB 1A                     JMP         L$215 
1175                          L$213:
1175    EB 6F                     JMP         L$216 
1177                          L$214:
1177    B1 03                     MOV         CL,0x03 
1179    8B 5E D4                  MOV         BX,word ptr -0x2c[BP] 
117C    D3 E3                     SHL         BX,CL 
117E    8E 5E BE                  MOV         DS,word ptr -0x42[BP] 
1181    C5 54 22                  LDS         DX,dword ptr 0x22[SI] 
1184    01 D3                     ADD         BX,DX 
1186    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
1189    01 46 9A                  ADD         word ptr -0x66[BP],AX 
118C    FF 46 D4                  INC         word ptr -0x2c[BP] 
118F                          L$215:
118F    8B 46 D4                  MOV         AX,word ptr -0x2c[BP] 
1192    8E 5E BE                  MOV         DS,word ptr -0x42[BP] 
1195    3B 44 16                  CMP         AX,word ptr 0x16[SI] 
1198    7D 4C                     JGE         L$216 
119A    B1 03                     MOV         CL,0x03 
119C    D3 E0                     SHL         AX,CL 
119E    C5 54 22                  LDS         DX,dword ptr 0x22[SI] 
11A1    01 C2                     ADD         DX,AX 
11A3    89 56 F0                  MOV         word ptr -0x10[BP],DX 
11A6    89 D3                     MOV         BX,DX 
11A8    83 7F 02 00               CMP         word ptr 0x2[BX],0x0000 
11AC    75 C9                     JNE         L$214 
11AE    83 7E A0 00               CMP         word ptr -0x60[BP],0x0000 
11B2    74 C3                     JE          L$214 
11B4    8B 07                     MOV         AX,word ptr [BX] 
11B6    99                        CWD         
11B7    89 C3                     MOV         BX,AX 
11B9    89 D1                     MOV         CX,DX 
11BB    89 F8                     MOV         AX,DI 
11BD    99                        CWD         
11BE    9A 00 00 00 00            CALL        __I4M 
11C3    89 46 D6                  MOV         word ptr -0x2a[BP],AX 
11C6    89 D3                     MOV         BX,DX 
11C8    8B 46 A0                  MOV         AX,word ptr -0x60[BP] 
11CB    99                        CWD         
11CC    89 46 D8                  MOV         word ptr -0x28[BP],AX 
11CF    89 D1                     MOV         CX,DX 
11D1    8B 46 D6                  MOV         AX,word ptr -0x2a[BP] 
11D4    89 DA                     MOV         DX,BX 
11D6    8B 5E D8                  MOV         BX,word ptr -0x28[BP] 
11D9    9A 00 00 00 00            CALL        __I4D 
11DE    8B 5E F0                  MOV         BX,word ptr -0x10[BP] 
11E1    89 47 02                  MOV         word ptr 0x2[BX],AX 
11E4    EB 91                     JMP         L$214 
11E6                          L$216:
11E6    8B 46 9A                  MOV         AX,word ptr -0x66[BP] 
11E9    3B 46 98                  CMP         AX,word ptr -0x68[BP] 
11EC    7D 44                     JGE         L$220 
11EE    8E 5E BE                  MOV         DS,word ptr -0x42[BP] 
11F1    83 7C 16 00               CMP         word ptr 0x16[SI],0x0000 
11F5    7E 3B                     JLE         L$220 
11F7    8B 46 98                  MOV         AX,word ptr -0x68[BP] 
11FA    2B 46 9A                  SUB         AX,word ptr -0x66[BP] 
11FD    89 46 E0                  MOV         word ptr -0x20[BP],AX 
1200    BB FF FF                  MOV         BX,0xffff 
1203    31 C0                     XOR         AX,AX 
1205    B1 03                     MOV         CL,0x03 
1207    EB 01                     JMP         L$218 
1209                          L$217:
1209    40                        INC         AX 
120A                          L$218:
120A    8E 5E BE                  MOV         DS,word ptr -0x42[BP] 
120D    3B 44 16                  CMP         AX,word ptr 0x16[SI] 
1210    7D 11                     JGE         L$219 
1212    89 C2                     MOV         DX,AX 
1214    D3 E2                     SHL         DX,CL 
1216    C5 7C 22                  LDS         DI,dword ptr 0x22[SI] 
1219    01 D7                     ADD         DI,DX 
121B    83 7D 06 00               CMP         word ptr 0x6[DI],0x0000 
121F    74 E8                     JE          L$217 
1221    89 C3                     MOV         BX,AX 
1223                          L$219:
1223    85 DB                     TEST        BX,BX 
1225    7D 26                     JGE         L$223 
1227    8E 5E BE                  MOV         DS,word ptr -0x42[BP] 
122A    8B 44 16                  MOV         AX,word ptr 0x16[SI] 
122D    48                        DEC         AX 
122E    B1 03                     MOV         CL,0x03 
1230    EB 03                     JMP         L$222 
1232                          L$220:
1232    EB 36                     JMP         L$225 
1234                          L$221:
1234    48                        DEC         AX 
1235                          L$222:
1235    85 C0                     TEST        AX,AX 
1237    7C 14                     JL          L$223 
1239    89 C2                     MOV         DX,AX 
123B    D3 E2                     SHL         DX,CL 
123D    8E 5E BE                  MOV         DS,word ptr -0x42[BP] 
1240    C5 7C 22                  LDS         DI,dword ptr 0x22[SI] 
1243    01 D7                     ADD         DI,DX 
1245    83 7D 04 00               CMP         word ptr 0x4[DI],0x0000 
1249    75 E9                     JNE         L$221 
124B    89 C3                     MOV         BX,AX 
124D                          L$223:
124D    85 DB                     TEST        BX,BX 
124F    7D 07                     JGE         L$224 
1251    8E 5E BE                  MOV         DS,word ptr -0x42[BP] 
1254    8B 5C 16                  MOV         BX,word ptr 0x16[SI] 
1257    4B                        DEC         BX 
1258                          L$224:
1258    B1 03                     MOV         CL,0x03 
125A    D3 E3                     SHL         BX,CL 
125C    8E 5E BE                  MOV         DS,word ptr -0x42[BP] 
125F    C5 54 22                  LDS         DX,dword ptr 0x22[SI] 
1262    01 D3                     ADD         BX,DX 
1264    8B 46 E0                  MOV         AX,word ptr -0x20[BP] 
1267    01 47 02                  ADD         word ptr 0x2[BX],AX 
126A                          L$225:
126A    8B 46 88                  MOV         AX,word ptr -0x78[BP] 
126D    89 46 DA                  MOV         word ptr -0x26[BP],AX 
1270    8B 5E 8A                  MOV         BX,word ptr -0x76[BP] 
1273    83 C3 14                  ADD         BX,0x0014 
1276    8E D8                     MOV         DS,AX 
1278    C5 0F                     LDS         CX,dword ptr [BX] 
127A    89 CF                     MOV         DI,CX 
127C    8B 55 04                  MOV         DX,word ptr 0x4[DI] 
127F    8B 45 06                  MOV         AX,word ptr 0x6[DI] 
1282    85 C0                     TEST        AX,AX 
1284    75 04                     JNE         L$226 
1286    85 D2                     TEST        DX,DX 
1288    74 29                     JE          L$227 
128A                          L$226:
128A    89 56 D6                  MOV         word ptr -0x2a[BP],DX 
128D    8E C0                     MOV         ES,AX 
128F    8B 05                     MOV         AX,word ptr [DI] 
1291    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
1294    8B 7E D6                  MOV         DI,word ptr -0x2a[BP] 
1297    26 89 05                  MOV         word ptr ES:[DI],AX 
129A    26 89 55 02               MOV         word ptr ES:0x2[DI],DX 
129E    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
12A1    C5 3F                     LDS         DI,dword ptr [BX] 
12A3    8B 45 04                  MOV         AX,word ptr 0x4[DI] 
12A6    8B 55 06                  MOV         DX,word ptr 0x6[DI] 
12A9    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
12AC    89 07                     MOV         word ptr [BX],AX 
12AE    89 57 02                  MOV         word ptr 0x2[BX],DX 
12B1    EB 62                     JMP         L$229 
12B3                          L$227:
12B3    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
12B6    8B 47 10                  MOV         AX,word ptr 0x10[BX] 
12B9    8B 57 12                  MOV         DX,word ptr 0x12[BX] 
12BC    9A 00 00 00 00            CALL        Stack<Coord far >::Entry far * far Allocator::Alloc<Stack<Coord far >::Entry far >() 
12C1    89 C1                     MOV         CX,AX 
12C3    89 56 BC                  MOV         word ptr -0x44[BP],DX 
12C6    85 D2                     TEST        DX,DX 
12C8    75 04                     JNE         L$228 
12CA    85 C0                     TEST        AX,AX 
12CC    74 47                     JE          L$229 
12CE                          L$228:
12CE    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
12D1    C5 3F                     LDS         DI,dword ptr [BX] 
12D3    89 45 04                  MOV         word ptr 0x4[DI],AX 
12D6    89 55 06                  MOV         word ptr 0x6[DI],DX 
12D9    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
12DC    8B 07                     MOV         AX,word ptr [BX] 
12DE    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
12E1    8E 5E BC                  MOV         DS,word ptr -0x44[BP] 
12E4    89 CF                     MOV         DI,CX 
12E6    89 45 08                  MOV         word ptr 0x8[DI],AX 
12E9    89 55 0A                  MOV         word ptr 0xa[DI],DX 
12EC    C7 45 04 00 00            MOV         word ptr 0x4[DI],0x0000 
12F1    C7 45 06 00 00            MOV         word ptr 0x6[DI],0x0000 
12F6    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
12F9    C5 3F                     LDS         DI,dword ptr [BX] 
12FB    8B 05                     MOV         AX,word ptr [DI] 
12FD    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
1300    8E 5E BC                  MOV         DS,word ptr -0x44[BP] 
1303    89 CF                     MOV         DI,CX 
1305    89 05                     MOV         word ptr [DI],AX 
1307    89 55 02                  MOV         word ptr 0x2[DI],DX 
130A    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
130D    89 0F                     MOV         word ptr [BX],CX 
130F    8B 46 BC                  MOV         AX,word ptr -0x44[BP] 
1312    89 47 02                  MOV         word ptr 0x2[BX],AX 
1315                          L$229:
1315    8B 46 88                  MOV         AX,word ptr -0x78[BP] 
1318    89 46 C0                  MOV         word ptr -0x40[BP],AX 
131B    8B 5E 8A                  MOV         BX,word ptr -0x76[BP] 
131E    83 C3 2C                  ADD         BX,0x002c 
1321    8E D8                     MOV         DS,AX 
1323    C5 0F                     LDS         CX,dword ptr [BX] 
1325    89 CF                     MOV         DI,CX 
1327    8B 45 04                  MOV         AX,word ptr 0x4[DI] 
132A    8B 55 06                  MOV         DX,word ptr 0x6[DI] 
132D    85 D2                     TEST        DX,DX 
132F    75 04                     JNE         L$230 
1331    85 C0                     TEST        AX,AX 
1333    74 29                     JE          L$231 
1335                          L$230:
1335    89 46 D6                  MOV         word ptr -0x2a[BP],AX 
1338    8E C2                     MOV         ES,DX 
133A    8B 05                     MOV         AX,word ptr [DI] 
133C    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
133F    8B 7E D6                  MOV         DI,word ptr -0x2a[BP] 
1342    26 89 05                  MOV         word ptr ES:[DI],AX 
1345    26 89 55 02               MOV         word ptr ES:0x2[DI],DX 
1349    8E 5E C0                  MOV         DS,word ptr -0x40[BP] 
134C    C5 3F                     LDS         DI,dword ptr [BX] 
134E    8B 45 04                  MOV         AX,word ptr 0x4[DI] 
1351    8B 55 06                  MOV         DX,word ptr 0x6[DI] 
1354    8E 5E C0                  MOV         DS,word ptr -0x40[BP] 
1357    89 07                     MOV         word ptr [BX],AX 
1359    89 57 02                  MOV         word ptr 0x2[BX],DX 
135C    EB 62                     JMP         L$233 
135E                          L$231:
135E    8E 5E C0                  MOV         DS,word ptr -0x40[BP] 
1361    8B 47 10                  MOV         AX,word ptr 0x10[BX] 
1364    8B 57 12                  MOV         DX,word ptr 0x12[BX] 
1367    9A 00 00 00 00            CALL        Stack<LayoutParams far >::Entry far * far Allocator::Alloc<Stack<LayoutParams far >::Entry far >() 
136C    89 C1                     MOV         CX,AX 
136E    89 56 CE                  MOV         word ptr -0x32[BP],DX 
1371    85 D2                     TEST        DX,DX 
1373    75 04                     JNE         L$232 
1375    85 C0                     TEST        AX,AX 
1377    74 47                     JE          L$233 
1379                          L$232:
1379    8E 5E C0                  MOV         DS,word ptr -0x40[BP] 
137C    C5 3F                     LDS         DI,dword ptr [BX] 
137E    89 45 04                  MOV         word ptr 0x4[DI],AX 
1381    89 55 06                  MOV         word ptr 0x6[DI],DX 
1384    8E 5E C0                  MOV         DS,word ptr -0x40[BP] 
1387    8B 07                     MOV         AX,word ptr [BX] 
1389    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
138C    8E 5E CE                  MOV         DS,word ptr -0x32[BP] 
138F    89 CF                     MOV         DI,CX 
1391    89 45 08                  MOV         word ptr 0x8[DI],AX 
1394    89 55 0A                  MOV         word ptr 0xa[DI],DX 
1397    C7 45 04 00 00            MOV         word ptr 0x4[DI],0x0000 
139C    C7 45 06 00 00            MOV         word ptr 0x6[DI],0x0000 
13A1    8E 5E C0                  MOV         DS,word ptr -0x40[BP] 
13A4    C5 3F                     LDS         DI,dword ptr [BX] 
13A6    8B 05                     MOV         AX,word ptr [DI] 
13A8    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
13AB    8E 5E CE                  MOV         DS,word ptr -0x32[BP] 
13AE    89 CF                     MOV         DI,CX 
13B0    89 05                     MOV         word ptr [DI],AX 
13B2    89 55 02                  MOV         word ptr 0x2[DI],DX 
13B5    8E 5E C0                  MOV         DS,word ptr -0x40[BP] 
13B8    89 0F                     MOV         word ptr [BX],CX 
13BA    8B 46 CE                  MOV         AX,word ptr -0x32[BP] 
13BD    89 47 02                  MOV         word ptr 0x2[BX],AX 
13C0                          L$233:
13C0    8E 5E 88                  MOV         DS,word ptr -0x78[BP] 
13C3    8B 5E 8A                  MOV         BX,word ptr -0x76[BP] 
13C6    83 C3 2C                  ADD         BX,0x002c 
13C9    C4 3F                     LES         DI,dword ptr [BX] 
13CB    8B 5E 8A                  MOV         BX,word ptr -0x76[BP] 
13CE    83 C3 14                  ADD         BX,0x0014 
13D1    C5 07                     LDS         AX,dword ptr [BX] 
13D3    26 8B 4D 02               MOV         CX,word ptr ES:0x2[DI] 
13D7    89 C3                     MOV         BX,AX 
13D9    2B 0F                     SUB         CX,word ptr [BX] 
13DB    8E 5E BE                  MOV         DS,word ptr -0x42[BP] 
13DE    3B 4C 20                  CMP         CX,word ptr 0x20[SI] 
13E1    7E 2D                     JLE         L$234 
13E3    31 C3                     XOR         BX,AX 
13E5    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
13E8    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
13EB    9A 00 00 00 00            CALL        ElementStyle const far & far Node::GetStyle() 
13F0    89 C7                     MOV         DI,AX 
13F2    8E DA                     MOV         DS,DX 
13F4    8A 45 03                  MOV         AL,byte ptr 0x3[DI] 
13F7    34 80                     XOR         AL,0x80 
13F9    04 80                     ADD         AL,0x80 
13FB    3C 01                     CMP         AL,0x01 
13FD    75 13                     JNE         L$235 
13FF    8E 5E BE                  MOV         DS,word ptr -0x42[BP] 
1402    89 C8                     MOV         AX,CX 
1404    2B 44 20                  SUB         AX,word ptr 0x20[SI] 
1407    99                        CWD         
1408    2B C2                     SUB         AX,DX 
140A    D1 F8                     SAR         AX,0x01 
140C    89 C3                     MOV         BX,AX 
140E    EB 24                     JMP         L$236 
1410                          L$234:
1410    EB 4C                     JMP         L$237 
1412                          L$235:
1412    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
1415    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
1418    9A 00 00 00 00            CALL        ElementStyle const far & far Node::GetStyle() 
141D    89 C7                     MOV         DI,AX 
141F    8E DA                     MOV         DS,DX 
1421    8A 45 03                  MOV         AL,byte ptr 0x3[DI] 
1424    34 80                     XOR         AL,0x80 
1426    04 80                     ADD         AL,0x80 
1428    3C 02                     CMP         AL,0x02 
142A    75 08                     JNE         L$236 
142C    8E 5E BE                  MOV         DS,word ptr -0x42[BP] 
142F    89 CB                     MOV         BX,CX 
1431    2B 5C 20                  SUB         BX,word ptr 0x20[SI] 
1434                          L$236:
1434    85 DB                     TEST        BX,BX 
1436    74 26                     JE          L$237 
1438    31 C9                     XOR         CX,CX 
143A    8B 46 8A                  MOV         AX,word ptr -0x76[BP] 
143D    8B 56 88                  MOV         DX,word ptr -0x78[BP] 
1440    9A 00 00 00 00            CALL        void far Layout::PadHorizontal( int, int ) 
1445    8E 5E 88                  MOV         DS,word ptr -0x78[BP] 
1448    8B 5E 8A                  MOV         BX,word ptr -0x76[BP] 
144B    83 C3 14                  ADD         BX,0x0014 
144E    C5 3F                     LDS         DI,dword ptr [BX] 
1450    8B 15                     MOV         DX,word ptr [DI] 
1452    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
1455    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
1458    89 57 03                  MOV         word ptr 0x3[BX],DX 
145B    89 47 05                  MOV         word ptr 0x5[BX],AX 
145E                          L$237:
145E    8E 5E BE                  MOV         DS,word ptr -0x42[BP] 
1461    C6 44 14 01               MOV         byte ptr 0x14[SI],0x01 
1465    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
1468    8B 4E 0C                  MOV         CX,word ptr 0xc[BP] 
146B    8B 46 8A                  MOV         AX,word ptr -0x76[BP] 
146E    8B 56 88                  MOV         DX,word ptr -0x78[BP] 
1471    9A 00 00 00 00            CALL        void far Layout::RecalculateLayoutForNode( Node far * ) 
1476    8E 46 88                  MOV         ES,word ptr -0x78[BP] 
1479    8B 5E 8A                  MOV         BX,word ptr -0x76[BP] 
147C    83 C3 2C                  ADD         BX,0x002c 
147F    26 C5 3F                  LDS         DI,dword ptr ES:[BX] 
1482    8B 45 08                  MOV         AX,word ptr 0x8[DI] 
1485    8B 55 0A                  MOV         DX,word ptr 0xa[DI] 
1488    85 D2                     TEST        DX,DX 
148A    75 04                     JNE         L$238 
148C    85 C0                     TEST        AX,AX 
148E    74 0C                     JE          L$239 
1490                          L$238:
1490    89 C2                     MOV         DX,AX 
1492    8B 45 0A                  MOV         AX,word ptr 0xa[DI] 
1495    26 89 17                  MOV         word ptr ES:[BX],DX 
1498    26 89 47 02               MOV         word ptr ES:0x2[BX],AX 
149C                          L$239:
149C    8E 46 88                  MOV         ES,word ptr -0x78[BP] 
149F    8B 7E 8A                  MOV         DI,word ptr -0x76[BP] 
14A2    83 C7 14                  ADD         DI,0x0014 
14A5    26 C5 1D                  LDS         BX,dword ptr ES:[DI] 
14A8    8B 47 08                  MOV         AX,word ptr 0x8[BX] 
14AB    8B 57 0A                  MOV         DX,word ptr 0xa[BX] 
14AE    85 D2                     TEST        DX,DX 
14B0    75 04                     JNE         L$240 
14B2    85 C0                     TEST        AX,AX 
14B4    74 0C                     JE          L$241 
14B6                          L$240:
14B6    89 C2                     MOV         DX,AX 
14B8    8B 47 0A                  MOV         AX,word ptr 0xa[BX] 
14BB    26 89 15                  MOV         word ptr ES:[DI],DX 
14BE    26 89 45 02               MOV         word ptr ES:0x2[DI],AX 
14C2                          L$241:
14C2    8E 5E BE                  MOV         DS,word ptr -0x42[BP] 
14C5    C6 44 14 02               MOV         byte ptr 0x14[SI],0x02 
14C9                          L$242:
14C9    8E 5E BE                  MOV         DS,word ptr -0x42[BP] 
14CC    8B 5C 26                  MOV         BX,word ptr 0x26[SI] 
14CF    8B 4C 28                  MOV         CX,word ptr 0x28[SI] 
14D2    8B 7E 0A                  MOV         DI,word ptr 0xa[BP] 
14D5    EB 0A                     JMP         L$244 
14D7                          L$243:
14D7    8E D9                     MOV         DS,CX 
14D9    8B 47 18                  MOV         AX,word ptr 0x18[BX] 
14DC    8B 4F 1A                  MOV         CX,word ptr 0x1a[BX] 
14DF    89 C3                     MOV         BX,AX 
14E1                          L$244:
14E1    85 C9                     TEST        CX,CX 
14E3    75 04                     JNE         L$245 
14E5    85 DB                     TEST        BX,BX 
14E7    74 2C                     JE          L$246 
14E9                          L$245:
14E9    8E D9                     MOV         DS,CX 
14EB    8B 47 18                  MOV         AX,word ptr 0x18[BX] 
14EE    8B 57 1A                  MOV         DX,word ptr 0x1a[BX] 
14F1    85 D2                     TEST        DX,DX 
14F3    75 E2                     JNE         L$243 
14F5    85 C0                     TEST        AX,AX 
14F7    75 DE                     JNE         L$243 
14F9    8B 57 05                  MOV         DX,word ptr 0x5[BX] 
14FC    03 57 09                  ADD         DX,word ptr 0x9[BX] 
14FF    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
1502    2B 55 05                  SUB         DX,word ptr 0x5[DI] 
1505    8E 5E BE                  MOV         DS,word ptr -0x42[BP] 
1508    8B 44 1A                  MOV         AX,word ptr 0x1a[SI] 
150B    01 C2                     ADD         DX,AX 
150D    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
1510    89 55 09                  MOV         word ptr 0x9[DI],DX 
1513    EB C2                     JMP         L$243 
1515                          L$246:
1515    8E 5E 88                  MOV         DS,word ptr -0x78[BP] 
1518    8B 5E 8A                  MOV         BX,word ptr -0x76[BP] 
151B    FF 4F 2A                  DEC         word ptr 0x2a[BX] 
151E    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
1521    8B 5F 09                  MOV         BX,word ptr 0x9[BX] 
1524    8B 46 8A                  MOV         AX,word ptr -0x76[BP] 
1527    8B 56 88                  MOV         DX,word ptr -0x78[BP] 
152A    9A 00 00 00 00            CALL        void far Layout::PadVertical( int ) 
152F                          L$247:
152F    8B 46 8A                  MOV         AX,word ptr -0x76[BP] 
1532    8B 56 88                  MOV         DX,word ptr -0x78[BP] 
1535    9A 00 00 00 00            CALL        void far Layout::BreakNewLine() 
153A    E9 91 EC                  JMP         L$9 

Routine Size: 4515 bytes,    Routine Base: Table_TEXT + 039A

153D                          TableRowNode::Data far * far TableRowNode::Construct( Allocator far & ):
153D    EA 00 00 00 00            JMP         TableRowNode::Data far * far Allocator::Alloc<TableRowNode::Data far >() 

Routine Size: 5 bytes,    Routine Base: Table_TEXT + 153D

1542                          void far TableRowNode::BeginLayoutContext( Layout far &, Node far * ):
1542    56                        PUSH        SI 
1543    57                        PUSH        DI 
1544    55                        PUSH        BP 
1545    89 E5                     MOV         BP,SP 
1547    83 EC 08                  SUB         SP,0x0008 
154A    53                        PUSH        BX 
154B    8B 76 0A                  MOV         SI,word ptr 0xa[BP] 
154E    89 76 F8                  MOV         word ptr -0x8[BP],SI 
1551    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
1554    89 46 FA                  MOV         word ptr -0x6[BP],AX 
1557    89 D8                     MOV         AX,BX 
1559    89 CA                     MOV         DX,CX 
155B    9A 00 00 00 00            CALL        void far Layout::BreakNewLine() 
1560    BB 0D 00                  MOV         BX,0x000d 
1563    89 F0                     MOV         AX,SI 
1565    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
1568    9A 00 00 00 00            CALL        TableNode::Data far * far Node::FindParentDataOfType<TableNode::Data far >( Node::Type ) 
156D    89 C3                     MOV         BX,AX 
156F    89 C7                     MOV         DI,AX 
1571    8E DA                     MOV         DS,DX 
1573    85 D2                     TEST        DX,DX 
1575    75 04                     JNE         L$248 
1577    85 C0                     TEST        AX,AX 
1579    74 33                     JE          L$250 
157B                          L$248:
157B    80 7F 14 00               CMP         byte ptr 0x14[BX],0x00 
157F    75 2F                     JNE         L$251 
1581    8B 57 2A                  MOV         DX,word ptr 0x2a[BX] 
1584    8B 47 2C                  MOV         AX,word ptr 0x2c[BX] 
1587    85 C0                     TEST        AX,AX 
1589    75 60                     JNE         L$256 
158B    85 D2                     TEST        DX,DX 
158D    75 5C                     JNE         L$256 
158F    8B 57 26                  MOV         DX,word ptr 0x26[BX] 
1592    8B 47 28                  MOV         AX,word ptr 0x28[BX] 
1595    85 C0                     TEST        AX,AX 
1597    75 0F                     JNE         L$249 
1599    85 D2                     TEST        DX,DX 
159B    75 0B                     JNE         L$249 
159D    89 77 26                  MOV         word ptr 0x26[BX],SI 
15A0    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
15A3    89 47 28                  MOV         word ptr 0x28[BX],AX 
15A6    EB 36                     JMP         L$255 
15A8                          L$249:
15A8    89 D6                     MOV         SI,DX 
15AA    89 C3                     MOV         BX,AX 
15AC    EB 08                     JMP         L$253 
15AE                          L$250:
15AE    EB 64                     JMP         L$258 
15B0                          L$251:
15B0    EB 3B                     JMP         L$257 
15B2                          L$252:
15B2    89 C3                     MOV         BX,AX 
15B4    89 D6                     MOV         SI,DX 
15B6                          L$253:
15B6    85 DB                     TEST        BX,BX 
15B8    75 04                     JNE         L$254 
15BA    85 F6                     TEST        SI,SI 
15BC    74 20                     JE          L$255 
15BE                          L$254:
15BE    8E C3                     MOV         ES,BX 
15C0    26 8B 54 18               MOV         DX,word ptr ES:0x18[SI] 
15C4    26 8B 44 1A               MOV         AX,word ptr ES:0x1a[SI] 
15C8    85 C0                     TEST        AX,AX 
15CA    75 E6                     JNE         L$252 
15CC    85 D2                     TEST        DX,DX 
15CE    75 E2                     JNE         L$252 
15D0    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
15D3    26 89 44 18               MOV         word ptr ES:0x18[SI],AX 
15D7    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
15DA    26 89 44 1A               MOV         word ptr ES:0x1a[SI],AX 
15DE                          L$255:
15DE    8B 45 18                  MOV         AX,word ptr 0x18[DI] 
15E1    C4 5E F8                  LES         BX,dword ptr -0x8[BP] 
15E4    26 89 47 14               MOV         word ptr ES:0x14[BX],AX 
15E8    FF 45 18                  INC         word ptr 0x18[DI] 
15EB                          L$256:
15EB    EB 27                     JMP         L$258 
15ED                          L$257:
15ED    8E C1                     MOV         ES,CX 
15EF    8B 7E F6                  MOV         DI,word ptr -0xa[BP] 
15F2    83 C7 14                  ADD         DI,0x0014 
15F5    26 C4 05                  LES         AX,dword ptr ES:[DI] 
15F8    89 C7                     MOV         DI,AX 
15FA    26 8B 15                  MOV         DX,word ptr ES:[DI] 
15FD    26 8B 45 02               MOV         AX,word ptr ES:0x2[DI] 
1601    8E 46 0C                  MOV         ES,word ptr 0xc[BP] 
1604    26 89 54 03               MOV         word ptr ES:0x3[SI],DX 
1608    26 89 44 05               MOV         word ptr ES:0x5[SI],AX 
160C    8B 47 20                  MOV         AX,word ptr 0x20[BX] 
160F    06                        PUSH        ES 
1610    1F                        POP         DS 
1611    89 44 07                  MOV         word ptr 0x7[SI],AX 
1614                          L$258:
1614    8B 5E F6                  MOV         BX,word ptr -0xa[BP] 
1617    83 C3 14                  ADD         BX,0x0014 
161A    8E D9                     MOV         DS,CX 
161C    C5 37                     LDS         SI,dword ptr [BX] 
161E    8B 54 04                  MOV         DX,word ptr 0x4[SI] 
1621    8B 44 06                  MOV         AX,word ptr 0x6[SI] 
1624    85 C0                     TEST        AX,AX 
1626    75 04                     JNE         L$259 
1628    85 D2                     TEST        DX,DX 
162A    74 23                     JE          L$260 
162C                          L$259:
162C    89 D7                     MOV         DI,DX 
162E    8E C0                     MOV         ES,AX 
1630    8B 04                     MOV         AX,word ptr [SI] 
1632    8B 54 02                  MOV         DX,word ptr 0x2[SI] 
1635    26 89 05                  MOV         word ptr ES:[DI],AX 
1638    26 89 55 02               MOV         word ptr ES:0x2[DI],DX 
163C    8E D9                     MOV         DS,CX 
163E    C5 37                     LDS         SI,dword ptr [BX] 
1640    8B 44 04                  MOV         AX,word ptr 0x4[SI] 
1643    8B 54 06                  MOV         DX,word ptr 0x6[SI] 
1646    8E D9                     MOV         DS,CX 
1648    89 07                     MOV         word ptr [BX],AX 
164A    89 57 02                  MOV         word ptr 0x2[BX],DX 
164D    EB 59                     JMP         L$262 
164F                          L$260:
164F    8E D9                     MOV         DS,CX 
1651    8B 47 10                  MOV         AX,word ptr 0x10[BX] 
1654    8B 57 12                  MOV         DX,word ptr 0x12[BX] 
1657    9A 00 00 00 00            CALL        Stack<Coord far >::Entry far * far Allocator::Alloc<Stack<Coord far >::Entry far >() 
165C    89 C6                     MOV         SI,AX 
165E    89 56 FE                  MOV         word ptr -0x2[BP],DX 
1661    85 D2                     TEST        DX,DX 
1663    75 04                     JNE         L$261 
1665    85 C0                     TEST        AX,AX 
1667    74 3F                     JE          L$262 
1669                          L$261:
1669    8E D9                     MOV         DS,CX 
166B    C5 3F                     LDS         DI,dword ptr [BX] 
166D    89 45 04                  MOV         word ptr 0x4[DI],AX 
1670    89 55 06                  MOV         word ptr 0x6[DI],DX 
1673    8E D9                     MOV         DS,CX 
1675    8B 07                     MOV         AX,word ptr [BX] 
1677    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
167A    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
167D    89 44 08                  MOV         word ptr 0x8[SI],AX 
1680    89 54 0A                  MOV         word ptr 0xa[SI],DX 
1683    C7 44 04 00 00            MOV         word ptr 0x4[SI],0x0000 
1688    C7 44 06 00 00            MOV         word ptr 0x6[SI],0x0000 
168D    8E D9                     MOV         DS,CX 
168F    C5 3F                     LDS         DI,dword ptr [BX] 
1691    8B 05                     MOV         AX,word ptr [DI] 
1693    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
1696    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1699    89 04                     MOV         word ptr [SI],AX 
169B    89 54 02                  MOV         word ptr 0x2[SI],DX 
169E    8E D9                     MOV         DS,CX 
16A0    89 37                     MOV         word ptr [BX],SI 
16A2    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
16A5    89 47 02                  MOV         word ptr 0x2[BX],AX 
16A8                          L$262:
16A8    8B 5E F6                  MOV         BX,word ptr -0xa[BP] 
16AB    83 C3 2C                  ADD         BX,0x002c 
16AE    8E D9                     MOV         DS,CX 
16B0    C5 37                     LDS         SI,dword ptr [BX] 
16B2    8B 54 04                  MOV         DX,word ptr 0x4[SI] 
16B5    8B 44 06                  MOV         AX,word ptr 0x6[SI] 
16B8    85 C0                     TEST        AX,AX 
16BA    75 04                     JNE         L$263 
16BC    85 D2                     TEST        DX,DX 
16BE    74 24                     JE          L$264 
16C0                          L$263:
16C0    89 D7                     MOV         DI,DX 
16C2    8E C0                     MOV         ES,AX 
16C4    8B 14                     MOV         DX,word ptr [SI] 
16C6    8B 44 02                  MOV         AX,word ptr 0x2[SI] 
16C9    26 89 15                  MOV         word ptr ES:[DI],DX 
16CC    26 89 45 02               MOV         word ptr ES:0x2[DI],AX 
16D0    8E D9                     MOV         DS,CX 
16D2    C5 37                     LDS         SI,dword ptr [BX] 
16D4    8B 44 04                  MOV         AX,word ptr 0x4[SI] 
16D7    8B 54 06                  MOV         DX,word ptr 0x6[SI] 
16DA    8E D9                     MOV         DS,CX 
16DC    89 07                     MOV         word ptr [BX],AX 
16DE    89 57 02                  MOV         word ptr 0x2[BX],DX 
16E1    E9 EA EA                  JMP         L$9 
16E4                          L$264:
16E4    8E D9                     MOV         DS,CX 
16E6    8B 47 10                  MOV         AX,word ptr 0x10[BX] 
16E9    8B 57 12                  MOV         DX,word ptr 0x12[BX] 
16EC    9A 00 00 00 00            CALL        Stack<LayoutParams far >::Entry far * far Allocator::Alloc<Stack<LayoutParams far >::Entry far >() 
16F1    89 C6                     MOV         SI,AX 
16F3    89 56 FC                  MOV         word ptr -0x4[BP],DX 
16F6    85 D2                     TEST        DX,DX 
16F8    75 07                     JNE         L$266 
16FA    85 C0                     TEST        AX,AX 
16FC    75 03                     JNE         L$266 
16FE                          L$265:
16FE    E9 CD EA                  JMP         L$9 
1701                          L$266:
1701    8E D9                     MOV         DS,CX 
1703    C5 3F                     LDS         DI,dword ptr [BX] 
1705    89 45 04                  MOV         word ptr 0x4[DI],AX 
1708    89 55 06                  MOV         word ptr 0x6[DI],DX 
170B    8E D9                     MOV         DS,CX 
170D    8B 07                     MOV         AX,word ptr [BX] 
170F    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
1712    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
1715    89 44 08                  MOV         word ptr 0x8[SI],AX 
1718    89 54 0A                  MOV         word ptr 0xa[SI],DX 
171B    C7 44 04 00 00            MOV         word ptr 0x4[SI],0x0000 
1720    C7 44 06 00 00            MOV         word ptr 0x6[SI],0x0000 
1725    8E D9                     MOV         DS,CX 
1727    C5 3F                     LDS         DI,dword ptr [BX] 
1729    8B 15                     MOV         DX,word ptr [DI] 
172B    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
172E    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
1731    89 14                     MOV         word ptr [SI],DX 
1733    89 44 02                  MOV         word ptr 0x2[SI],AX 
1736    8E D9                     MOV         DS,CX 
1738    89 37                     MOV         word ptr [BX],SI 
173A    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
173D    89 47 02                  MOV         word ptr 0x2[BX],AX 
1740    EB BC                     JMP         L$265 

Routine Size: 512 bytes,    Routine Base: Table_TEXT + 1542

1742                          void far TableRowNode::EndLayoutContext( Layout far &, Node far * ):
1742    56                        PUSH        SI 
1743    57                        PUSH        DI 
1744    55                        PUSH        BP 
1745    89 E5                     MOV         BP,SP 
1747    83 EC 12                  SUB         SP,0x0012 
174A    53                        PUSH        BX 
174B    8B 76 0A                  MOV         SI,word ptr 0xa[BP] 
174E    89 F7                     MOV         DI,SI 
1750    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
1753    89 46 FA                  MOV         word ptr -0x6[BP],AX 
1756    BB 0D 00                  MOV         BX,0x000d 
1759    89 F0                     MOV         AX,SI 
175B    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
175E    9A 00 00 00 00            CALL        TableNode::Data far * far Node::FindParentDataOfType<TableNode::Data far >( Node::Type ) 
1763    89 46 F0                  MOV         word ptr -0x10[BP],AX 
1766    89 56 F2                  MOV         word ptr -0xe[BP],DX 
1769    85 D2                     TEST        DX,DX 
176B    75 04                     JNE         L$267 
176D    85 C0                     TEST        AX,AX 
176F    74 8D                     JE          L$265 
1771                          L$267:
1771    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
1774    89 CA                     MOV         DX,CX 
1776    9A 00 00 00 00            CALL        void far Layout::BreakNewLine() 
177B    8E D9                     MOV         DS,CX 
177D    8B 5E EC                  MOV         BX,word ptr -0x14[BP] 
1780    83 C3 2C                  ADD         BX,0x002c 
1783    89 5E F8                  MOV         word ptr -0x8[BP],BX 
1786    8B 1F                     MOV         BX,word ptr [BX] 
1788    89 5E FC                  MOV         word ptr -0x4[BP],BX 
178B    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
178E    8E 47 02                  MOV         ES,word ptr 0x2[BX] 
1791    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
1794    26 8B 57 08               MOV         DX,word ptr ES:0x8[BX] 
1798    26 8B 47 0A               MOV         AX,word ptr ES:0xa[BX] 
179C    85 C0                     TEST        AX,AX 
179E    75 04                     JNE         L$268 
17A0    85 D2                     TEST        DX,DX 
17A2    74 08                     JE          L$269 
17A4                          L$268:
17A4    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
17A7    89 17                     MOV         word ptr [BX],DX 
17A9    89 47 02                  MOV         word ptr 0x2[BX],AX 
17AC                          L$269:
17AC    8E C1                     MOV         ES,CX 
17AE    8B 5E EC                  MOV         BX,word ptr -0x14[BP] 
17B1    83 C3 14                  ADD         BX,0x0014 
17B4    89 5E F6                  MOV         word ptr -0xa[BP],BX 
17B7    26 8B 1F                  MOV         BX,word ptr ES:[BX] 
17BA    89 5E F4                  MOV         word ptr -0xc[BP],BX 
17BD    8B 5E F6                  MOV         BX,word ptr -0xa[BP] 
17C0    26 8E 5F 02               MOV         DS,word ptr ES:0x2[BX] 
17C4    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
17C7    8B 57 08                  MOV         DX,word ptr 0x8[BX] 
17CA    8B 47 0A                  MOV         AX,word ptr 0xa[BX] 
17CD    85 C0                     TEST        AX,AX 
17CF    75 04                     JNE         L$270 
17D1    85 D2                     TEST        DX,DX 
17D3    74 0A                     JE          L$271 
17D5                          L$270:
17D5    8B 5E F6                  MOV         BX,word ptr -0xa[BP] 
17D8    26 89 17                  MOV         word ptr ES:[BX],DX 
17DB    26 89 47 02               MOV         word ptr ES:0x2[BX],AX 
17DF                          L$271:
17DF    C5 5E F0                  LDS         BX,dword ptr -0x10[BP] 
17E2    80 7F 14 00               CMP         byte ptr 0x14[BX],0x00 
17E6    75 03                     JNE         L$272 
17E8    E9 E3 E9                  JMP         L$9 
17EB                          L$272:
17EB    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
17EE    C7 44 09 00 00            MOV         word ptr 0x9[SI],0x0000 
17F3    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
17F6    8B 5D 1C                  MOV         BX,word ptr 0x1c[DI] 
17F9    8B 45 1E                  MOV         AX,word ptr 0x1e[DI] 
17FC    89 46 FE                  MOV         word ptr -0x2[BP],AX 
17FF    EB 0E                     JMP         L$274 
1801                          L$273:
1801    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1804    8B 47 20                  MOV         AX,word ptr 0x20[BX] 
1807    8B 57 22                  MOV         DX,word ptr 0x22[BX] 
180A    89 C3                     MOV         BX,AX 
180C    89 56 FE                  MOV         word ptr -0x2[BP],DX 
180F                          L$274:
180F    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
1812    85 C0                     TEST        AX,AX 
1814    75 04                     JNE         L$275 
1816    85 DB                     TEST        BX,BX 
1818    74 26                     JE          L$276 
181A                          L$275:
181A    8E D8                     MOV         DS,AX 
181C    8B 47 05                  MOV         AX,word ptr 0x5[BX] 
181F    03 47 09                  ADD         AX,word ptr 0x9[BX] 
1822    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
1825    8B 54 05                  MOV         DX,word ptr 0x5[SI] 
1828    89 56 EE                  MOV         word ptr -0x12[BP],DX 
182B    8B 54 09                  MOV         DX,word ptr 0x9[SI] 
182E    01 56 EE                  ADD         word ptr -0x12[BP],DX 
1831    3B 46 EE                  CMP         AX,word ptr -0x12[BP] 
1834    7E CB                     JLE         L$273 
1836    8B 54 05                  MOV         DX,word ptr 0x5[SI] 
1839    29 D0                     SUB         AX,DX 
183B    89 44 09                  MOV         word ptr 0x9[SI],AX 
183E    EB C1                     JMP         L$273 
1840                          L$276:
1840    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
1843    8B 5D 1C                  MOV         BX,word ptr 0x1c[DI] 
1846    8B 7D 1E                  MOV         DI,word ptr 0x1e[DI] 
1849    EB 13                     JMP         L$278 
184B                          L$277:
184B    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
184E    8B 44 09                  MOV         AX,word ptr 0x9[SI] 
1851    8E DF                     MOV         DS,DI 
1853    89 47 09                  MOV         word ptr 0x9[BX],AX 
1856    8B 47 20                  MOV         AX,word ptr 0x20[BX] 
1859    8B 7F 22                  MOV         DI,word ptr 0x22[BX] 
185C    89 C3                     MOV         BX,AX 
185E                          L$278:
185E    85 FF                     TEST        DI,DI 
1860    75 E9                     JNE         L$277 
1862    85 DB                     TEST        BX,BX 
1864    75 E5                     JNE         L$277 
1866    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
1869    8B 5C 09                  MOV         BX,word ptr 0x9[SI] 
186C    C5 76 F0                  LDS         SI,dword ptr -0x10[BP] 
186F    03 5C 1A                  ADD         BX,word ptr 0x1a[SI] 
1872    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
1875    89 CA                     MOV         DX,CX 
1877    E9 19 EB                  JMP         L$21 

Routine Size: 312 bytes,    Routine Base: Table_TEXT + 1742

187A                          void far TableRowNode::ApplyStyle( Node far * ):
187A    56                        PUSH        SI 
187B    57                        PUSH        DI 
187C    55                        PUSH        BP 
187D    89 E5                     MOV         BP,SP 
187F    83 EC 06                  SUB         SP,0x0006 
1882    53                        PUSH        BX 
1883    51                        PUSH        CX 
1884    89 D8                     MOV         AX,BX 
1886    89 CA                     MOV         DX,CX 
1888    9A 00 00 00 00            CALL        ElementStyle const far & far Node::GetStyle() 
188D    16                        PUSH        SS 
188E    07                        POP         ES 
188F    8D 7E FA                  LEA         DI,-0x6[BP] 
1892    8E DA                     MOV         DS,DX 
1894    89 C6                     MOV         SI,AX 
1896    A5                        MOVSW       
1897    A5                        MOVSW       
1898    A4                        MOVSB       
1899    80 66 FD 00               AND         byte ptr -0x3[BP],0x00 
189D                          L$279:
189D    8C D1                     MOV         CX,SS 
189F    8D 5E FA                  LEA         BX,-0x6[BP] 
18A2    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
18A5    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
18A8    9A 00 00 00 00            CALL        void far Node::SetStyle( ElementStyle const far & ) 
18AD    89 EC                     MOV         SP,BP 
18AF    5D                        POP         BP 
18B0    5F                        POP         DI 
18B1    5E                        POP         SI 
18B2    CB                        RETF        

Routine Size: 57 bytes,    Routine Base: Table_TEXT + 187A

18B3                          TableCellNode::Data far * far TableCellNode::Construct( Allocator far &, bool ):
18B3    84 DB                     TEST        BL,BL 
18B5    74 02                     JE          L$280 
18B7    B3 01                     MOV         BL,0x01 
18B9                          L$280:
18B9    30 FF                     XOR         BH,BH 
18BB    EA 00 00 00 00            JMP         TableCellNode::Data far * far Allocator::Alloc<TableCellNode::Data far,bool far >( bool ) 

Routine Size: 13 bytes,    Routine Base: Table_TEXT + 18B3

18C0                          void far TableCellNode::ApplyStyle( Node far * ):
18C0    56                        PUSH        SI 
18C1    57                        PUSH        DI 
18C2    55                        PUSH        BP 
18C3    89 E5                     MOV         BP,SP 
18C5    83 EC 06                  SUB         SP,0x0006 
18C8    53                        PUSH        BX 
18C9    51                        PUSH        CX 
18CA    89 D8                     MOV         AX,BX 
18CC    89 CA                     MOV         DX,CX 
18CE    9A 00 00 00 00            CALL        ElementStyle const far & far Node::GetStyle() 
18D3    16                        PUSH        SS 
18D4    07                        POP         ES 
18D5    8D 7E FA                  LEA         DI,-0x6[BP] 
18D8    8E DA                     MOV         DS,DX 
18DA    89 C6                     MOV         SI,AX 
18DC    A5                        MOVSW       
18DD    A5                        MOVSW       
18DE    A4                        MOVSB       
18DF    8A 46 FD                  MOV         AL,byte ptr -0x3[BP] 
18E2    24 00                     AND         AL,0x00 
18E4    8E D9                     MOV         DS,CX 
18E6    80 7F 14 00               CMP         byte ptr 0x14[BX],0x00 
18EA    74 0F                     JE          L$281 
18EC    0C 01                     OR          AL,0x01 
18EE    88 46 FD                  MOV         byte ptr -0x3[BP],AL 
18F1    80 66 FA 00               AND         byte ptr -0x6[BP],0x00 
18F5    80 4E FA 01               OR          byte ptr -0x6[BP],0x01 
18F9    EB A2                     JMP         L$279 
18FB                          L$281:
18FB    88 46 FD                  MOV         byte ptr -0x3[BP],AL 
18FE    EB 9D                     JMP         L$279 

Routine Size: 64 bytes,    Routine Base: Table_TEXT + 18C0

1900                          void far TableCellNode::BeginLayoutContext( Layout far &, Node far * ):
1900    56                        PUSH        SI 
1901    57                        PUSH        DI 
1902    55                        PUSH        BP 
1903    89 E5                     MOV         BP,SP 
1905    83 EC 16                  SUB         SP,0x0016 
1908    53                        PUSH        BX 
1909    51                        PUSH        CX 
190A    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
190D    89 5E EC                  MOV         word ptr -0x14[BP],BX 
1910    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
1913    89 46 EE                  MOV         word ptr -0x12[BP],AX 
1916    BB 0D 00                  MOV         BX,0x000d 
1919    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
191C    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
191F    9A 00 00 00 00            CALL        TableNode::Data far * far Node::FindParentDataOfType<TableNode::Data far >( Node::Type ) 
1924    89 C6                     MOV         SI,AX 
1926    89 56 FA                  MOV         word ptr -0x6[BP],DX 
1929    BB 0E 00                  MOV         BX,0x000e 
192C    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
192F    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
1932    9A 00 00 00 00            CALL        TableRowNode::Data far * far Node::FindParentDataOfType<TableRowNode::Data far >( Node::Type ) 
1937    89 C1                     MOV         CX,AX 
1939    89 56 F8                  MOV         word ptr -0x8[BP],DX 
193C    8B 46 E6                  MOV         AX,word ptr -0x1a[BP] 
193F    89 46 FE                  MOV         word ptr -0x2[BP],AX 
1942    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
1945    83 C3 2C                  ADD         BX,0x002c 
1948    8E D8                     MOV         DS,AX 
194A    8B 07                     MOV         AX,word ptr [BX] 
194C    8E 5F 02                  MOV         DS,word ptr 0x2[BX] 
194F    89 C7                     MOV         DI,AX 
1951    8B 45 04                  MOV         AX,word ptr 0x4[DI] 
1954    8B 55 06                  MOV         DX,word ptr 0x6[DI] 
1957    85 D2                     TEST        DX,DX 
1959    75 04                     JNE         L$282 
195B    85 C0                     TEST        AX,AX 
195D    74 29                     JE          L$283 
195F                          L$282:
195F    89 46 EA                  MOV         word ptr -0x16[BP],AX 
1962    8E C2                     MOV         ES,DX 
1964    8B 05                     MOV         AX,word ptr [DI] 
1966    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
1969    8B 7E EA                  MOV         DI,word ptr -0x16[BP] 
196C    26 89 05                  MOV         word ptr ES:[DI],AX 
196F    26 89 55 02               MOV         word ptr ES:0x2[DI],DX 
1973    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1976    C5 3F                     LDS         DI,dword ptr [BX] 
1978    8B 45 04                  MOV         AX,word ptr 0x4[DI] 
197B    8B 55 06                  MOV         DX,word ptr 0x6[DI] 
197E    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1981    89 07                     MOV         word ptr [BX],AX 
1983    89 57 02                  MOV         word ptr 0x2[BX],DX 
1986    EB 5F                     JMP         L$285 
1988                          L$283:
1988    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
198B    8B 47 10                  MOV         AX,word ptr 0x10[BX] 
198E    8B 57 12                  MOV         DX,word ptr 0x12[BX] 
1991    9A 00 00 00 00            CALL        Stack<LayoutParams far >::Entry far * far Allocator::Alloc<Stack<LayoutParams far >::Entry far >() 
1996    89 46 F2                  MOV         word ptr -0xe[BP],AX 
1999    89 56 F4                  MOV         word ptr -0xc[BP],DX 
199C    85 D2                     TEST        DX,DX 
199E    75 04                     JNE         L$284 
19A0    85 C0                     TEST        AX,AX 
19A2    74 43                     JE          L$285 
19A4                          L$284:
19A4    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
19A7    C5 3F                     LDS         DI,dword ptr [BX] 
19A9    89 45 04                  MOV         word ptr 0x4[DI],AX 
19AC    89 55 06                  MOV         word ptr 0x6[DI],DX 
19AF    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
19B2    8B 17                     MOV         DX,word ptr [BX] 
19B4    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
19B7    C5 7E F2                  LDS         DI,dword ptr -0xe[BP] 
19BA    89 55 08                  MOV         word ptr 0x8[DI],DX 
19BD    89 45 0A                  MOV         word ptr 0xa[DI],AX 
19C0    C7 45 04 00 00            MOV         word ptr 0x4[DI],0x0000 
19C5    C7 45 06 00 00            MOV         word ptr 0x6[DI],0x0000 
19CA    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
19CD    C5 3F                     LDS         DI,dword ptr [BX] 
19CF    8B 05                     MOV         AX,word ptr [DI] 
19D1    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
19D4    C5 7E F2                  LDS         DI,dword ptr -0xe[BP] 
19D7    89 05                     MOV         word ptr [DI],AX 
19D9    89 55 02                  MOV         word ptr 0x2[DI],DX 
19DC    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
19DF    89 3F                     MOV         word ptr [BX],DI 
19E1    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
19E4    89 47 02                  MOV         word ptr 0x2[BX],AX 
19E7                          L$285:
19E7    83 7E FA 00               CMP         word ptr -0x6[BP],0x0000 
19EB    75 04                     JNE         L$286 
19ED    85 F6                     TEST        SI,SI 
19EF    74 4B                     JE          L$289 
19F1                          L$286:
19F1    83 7E F8 00               CMP         word ptr -0x8[BP],0x0000 
19F5    75 04                     JNE         L$287 
19F7    85 C9                     TEST        CX,CX 
19F9    74 41                     JE          L$289 
19FB                          L$287:
19FB    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
19FE    80 7C 14 00               CMP         byte ptr 0x14[SI],0x00 
1A02    75 3B                     JNE         L$290 
1A04    8B 54 2A                  MOV         DX,word ptr 0x2a[SI] 
1A07    8B 44 2C                  MOV         AX,word ptr 0x2c[SI] 
1A0A    85 C0                     TEST        AX,AX 
1A0C    75 2E                     JNE         L$289 
1A0E    85 D2                     TEST        DX,DX 
1A10    75 2A                     JNE         L$289 
1A12    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
1A15    89 CB                     MOV         BX,CX 
1A17    8B 57 1C                  MOV         DX,word ptr 0x1c[BX] 
1A1A    8B 47 1E                  MOV         AX,word ptr 0x1e[BX] 
1A1D    85 C0                     TEST        AX,AX 
1A1F    75 12                     JNE         L$288 
1A21    85 D2                     TEST        DX,DX 
1A23    75 0E                     JNE         L$288 
1A25    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
1A28    89 47 1C                  MOV         word ptr 0x1c[BX],AX 
1A2B    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
1A2E    89 47 1E                  MOV         word ptr 0x1e[BX],AX 
1A31    EB 3A                     JMP         L$294 
1A33                          L$288:
1A33    89 D3                     MOV         BX,DX 
1A35    89 CF                     MOV         DI,CX 
1A37    8B 45 1E                  MOV         AX,word ptr 0x1e[DI] 
1A3A    EB 07                     JMP         L$292 
1A3C                          L$289:
1A3C    E9 E8 00                  JMP         L$299 
1A3F                          L$290:
1A3F    EB 52                     JMP         L$295 
1A41                          L$291:
1A41    89 D3                     MOV         BX,DX 
1A43                          L$292:
1A43    89 46 F0                  MOV         word ptr -0x10[BP],AX 
1A46    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
1A49    85 C0                     TEST        AX,AX 
1A4B    75 04                     JNE         L$293 
1A4D    85 DB                     TEST        BX,BX 
1A4F    74 1C                     JE          L$294 
1A51                          L$293:
1A51    8E D8                     MOV         DS,AX 
1A53    8B 57 20                  MOV         DX,word ptr 0x20[BX] 
1A56    8B 47 22                  MOV         AX,word ptr 0x22[BX] 
1A59    85 C0                     TEST        AX,AX 
1A5B    75 E4                     JNE         L$291 
1A5D    85 D2                     TEST        DX,DX 
1A5F    75 E0                     JNE         L$291 
1A61    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
1A64    89 47 20                  MOV         word ptr 0x20[BX],AX 
1A67    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
1A6A    89 47 22                  MOV         word ptr 0x22[BX],AX 
1A6D                          L$294:
1A6D    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
1A70    89 CB                     MOV         BX,CX 
1A72    8B 47 14                  MOV         AX,word ptr 0x14[BX] 
1A75    C5 5E EC                  LDS         BX,dword ptr -0x14[BP] 
1A78    89 47 18                  MOV         word ptr 0x18[BX],AX 
1A7B    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
1A7E    89 CB                     MOV         BX,CX 
1A80    8B 47 16                  MOV         AX,word ptr 0x16[BX] 
1A83    C5 5E EC                  LDS         BX,dword ptr -0x14[BP] 
1A86    89 47 16                  MOV         word ptr 0x16[BX],AX 
1A89    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
1A8C    89 CB                     MOV         BX,CX 
1A8E    FF 47 16                  INC         word ptr 0x16[BX] 
1A91    EB A9                     JMP         L$289 
1A93                          L$295:
1A93    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
1A96    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
1A99    83 C3 14                  ADD         BX,0x0014 
1A9C    C5 3F                     LDS         DI,dword ptr [BX] 
1A9E    8B 05                     MOV         AX,word ptr [DI] 
1AA0    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
1AA3    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
1AA6    89 47 03                  MOV         word ptr 0x3[BX],AX 
1AA9    89 57 05                  MOV         word ptr 0x5[BX],DX 
1AAC    B1 03                     MOV         CL,0x03 
1AAE    C5 5E EC                  LDS         BX,dword ptr -0x14[BP] 
1AB1    8B 5F 16                  MOV         BX,word ptr 0x16[BX] 
1AB4    D3 E3                     SHL         BX,CL 
1AB6    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
1AB9    C5 54 22                  LDS         DX,dword ptr 0x22[SI] 
1ABC    01 D3                     ADD         BX,DX 
1ABE    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
1AC1    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
1AC4    89 47 07                  MOV         word ptr 0x7[BX],AX 
1AC7    B8 01 00                  MOV         AX,0x0001 
1ACA    8B 7E 0A                  MOV         DI,word ptr 0xa[BP] 
1ACD    EB 24                     JMP         L$297 
1ACF                          L$296:
1ACF    8E 5E EE                  MOV         DS,word ptr -0x12[BP] 
1AD2    8B 5F 16                  MOV         BX,word ptr 0x16[BX] 
1AD5    01 C3                     ADD         BX,AX 
1AD7    B1 03                     MOV         CL,0x03 
1AD9    D3 E3                     SHL         BX,CL 
1ADB    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
1ADE    C5 4C 22                  LDS         CX,dword ptr 0x22[SI] 
1AE1    01 CB                     ADD         BX,CX 
1AE3    8B 5F 02                  MOV         BX,word ptr 0x2[BX] 
1AE6    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
1AE9    03 5C 1A                  ADD         BX,word ptr 0x1a[SI] 
1AEC    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
1AEF    01 5D 07                  ADD         word ptr 0x7[DI],BX 
1AF2    40                        INC         AX 
1AF3                          L$297:
1AF3    C5 5E EC                  LDS         BX,dword ptr -0x14[BP] 
1AF6    3B 47 1A                  CMP         AX,word ptr 0x1a[BX] 
1AF9    7D 08                     JGE         L$298 
1AFB    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
1AFE    3B 44 16                  CMP         AX,word ptr 0x16[SI] 
1B01    7C CC                     JL          L$296 
1B03                          L$298:
1B03    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
1B06    8B 5F 07                  MOV         BX,word ptr 0x7[BX] 
1B09    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
1B0C    8B 56 E6                  MOV         DX,word ptr -0x1a[BP] 
1B0F    9A 00 00 00 00            CALL        void far Layout::RestrictHorizontal( int ) 
1B14    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
1B17    8B 5C 1C                  MOV         BX,word ptr 0x1c[SI] 
1B1A    89 D9                     MOV         CX,BX 
1B1C    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
1B1F    8B 56 E6                  MOV         DX,word ptr -0x1a[BP] 
1B22    9A 00 00 00 00            CALL        void far Layout::PadHorizontal( int, int ) 
1B27                          L$299:
1B27    8B 46 E6                  MOV         AX,word ptr -0x1a[BP] 
1B2A    89 46 FC                  MOV         word ptr -0x4[BP],AX 
1B2D    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
1B30    83 C3 14                  ADD         BX,0x0014 
1B33    8E D8                     MOV         DS,AX 
1B35    C5 0F                     LDS         CX,dword ptr [BX] 
1B37    89 CF                     MOV         DI,CX 
1B39    8B 45 04                  MOV         AX,word ptr 0x4[DI] 
1B3C    8B 55 06                  MOV         DX,word ptr 0x6[DI] 
1B3F    85 D2                     TEST        DX,DX 
1B41    75 04                     JNE         L$300 
1B43    85 C0                     TEST        AX,AX 
1B45    74 26                     JE          L$301 
1B47                          L$300:
1B47    89 46 EA                  MOV         word ptr -0x16[BP],AX 
1B4A    8E C2                     MOV         ES,DX 
1B4C    8B 05                     MOV         AX,word ptr [DI] 
1B4E    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
1B51    8B 7E EA                  MOV         DI,word ptr -0x16[BP] 
1B54    26 89 05                  MOV         word ptr ES:[DI],AX 
1B57    26 89 55 02               MOV         word ptr ES:0x2[DI],DX 
1B5B    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
1B5E    C5 3F                     LDS         DI,dword ptr [BX] 
1B60    8B 55 04                  MOV         DX,word ptr 0x4[DI] 
1B63    8B 45 06                  MOV         AX,word ptr 0x6[DI] 
1B66    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
1B69    89 17                     MOV         word ptr [BX],DX 
1B6B    EB 5F                     JMP         L$303 
1B6D                          L$301:
1B6D    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
1B70    8B 47 10                  MOV         AX,word ptr 0x10[BX] 
1B73    8B 57 12                  MOV         DX,word ptr 0x12[BX] 
1B76    9A 00 00 00 00            CALL        Stack<Coord far >::Entry far * far Allocator::Alloc<Stack<Coord far >::Entry far >() 
1B7B    89 C1                     MOV         CX,AX 
1B7D    89 56 F6                  MOV         word ptr -0xa[BP],DX 
1B80    85 D2                     TEST        DX,DX 
1B82    75 04                     JNE         L$302 
1B84    85 C0                     TEST        AX,AX 
1B86    74 47                     JE          L$304 
1B88                          L$302:
1B88    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
1B8B    C5 3F                     LDS         DI,dword ptr [BX] 
1B8D    89 45 04                  MOV         word ptr 0x4[DI],AX 
1B90    89 55 06                  MOV         word ptr 0x6[DI],DX 
1B93    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
1B96    8B 07                     MOV         AX,word ptr [BX] 
1B98    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
1B9B    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
1B9E    89 CF                     MOV         DI,CX 
1BA0    89 45 08                  MOV         word ptr 0x8[DI],AX 
1BA3    89 55 0A                  MOV         word ptr 0xa[DI],DX 
1BA6    C7 45 04 00 00            MOV         word ptr 0x4[DI],0x0000 
1BAB    C7 45 06 00 00            MOV         word ptr 0x6[DI],0x0000 
1BB0    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
1BB3    C5 3F                     LDS         DI,dword ptr [BX] 
1BB5    8B 15                     MOV         DX,word ptr [DI] 
1BB7    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
1BBA    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
1BBD    89 CF                     MOV         DI,CX 
1BBF    89 15                     MOV         word ptr [DI],DX 
1BC1    89 45 02                  MOV         word ptr 0x2[DI],AX 
1BC4    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
1BC7    89 0F                     MOV         word ptr [BX],CX 
1BC9    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
1BCC                          L$303:
1BCC    89 47 02                  MOV         word ptr 0x2[BX],AX 
1BCF                          L$304:
1BCF    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
1BD2    85 C0                     TEST        AX,AX 
1BD4    75 07                     JNE         L$305 
1BD6    85 F6                     TEST        SI,SI 
1BD8    75 03                     JNE         L$305 
1BDA    E9 F1 E5                  JMP         L$9 
1BDD                          L$305:
1BDD    8E D8                     MOV         DS,AX 
1BDF    8B 5C 1C                  MOV         BX,word ptr 0x1c[SI] 
1BE2    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
1BE5    8B 56 E6                  MOV         DX,word ptr -0x1a[BP] 
1BE8    E9 A8 E7                  JMP         L$21 

Routine Size: 747 bytes,    Routine Base: Table_TEXT + 1900

1BEB                          void far TableCellNode::EndLayoutContext( Layout far &, Node far * ):
1BEB    56                        PUSH        SI 
1BEC    57                        PUSH        DI 
1BED    55                        PUSH        BP 
1BEE    89 E5                     MOV         BP,SP 
1BF0    83 EC 0E                  SUB         SP,0x000e 
1BF3    53                        PUSH        BX 
1BF4    51                        PUSH        CX 
1BF5    8B 76 0A                  MOV         SI,word ptr 0xa[BP] 
1BF8    BB 0D 00                  MOV         BX,0x000d 
1BFB    89 F0                     MOV         AX,SI 
1BFD    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
1C00    9A 00 00 00 00            CALL        TableNode::Data far * far Node::FindParentDataOfType<TableNode::Data far >( Node::Type ) 
1C05    89 C7                     MOV         DI,AX 
1C07    89 56 FE                  MOV         word ptr -0x2[BP],DX 
1C0A    89 46 FA                  MOV         word ptr -0x6[BP],AX 
1C0D    89 56 FC                  MOV         word ptr -0x4[BP],DX 
1C10    BB 0E 00                  MOV         BX,0x000e 
1C13    89 F0                     MOV         AX,SI 
1C15    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
1C18    9A 00 00 00 00            CALL        TableRowNode::Data far * far Node::FindParentDataOfType<TableRowNode::Data far >( Node::Type ) 
1C1D    83 7E FE 00               CMP         word ptr -0x2[BP],0x0000 
1C21    75 04                     JNE         L$306 
1C23    85 FF                     TEST        DI,DI 
1C25    74 3A                     JE          L$307 
1C27                          L$306:
1C27    8C D1                     MOV         CX,SS 
1C29    8D 5E F2                  LEA         BX,-0xe[BP] 
1C2C    89 F0                     MOV         AX,SI 
1C2E    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
1C31    9A 00 00 00 00            CALL        void far Node::CalculateEncapsulatingRect( Rect far & ) 
1C36    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
1C39    03 46 F8                  ADD         AX,word ptr -0x8[BP] 
1C3C    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1C3F    8B 5D 1C                  MOV         BX,word ptr 0x1c[DI] 
1C42    01 C3                     ADD         BX,AX 
1C44    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
1C47    8B 44 05                  MOV         AX,word ptr 0x5[SI] 
1C4A    29 C3                     SUB         BX,AX 
1C4C    89 5C 09                  MOV         word ptr 0x9[SI],BX 
1C4F    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1C52    80 7D 14 00               CMP         byte ptr 0x14[DI],0x00 
1C56    75 09                     JNE         L$307 
1C58    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
1C5B    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
1C5E    89 44 07                  MOV         word ptr 0x7[SI],AX 
1C61                          L$307:
1C61    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
1C64    8B 56 EE                  MOV         DX,word ptr -0x12[BP] 
1C67    9A 00 00 00 00            CALL        void far Layout::BreakNewLine() 
1C6C    8E 5E EE                  MOV         DS,word ptr -0x12[BP] 
1C6F    8B 7E F0                  MOV         DI,word ptr -0x10[BP] 
1C72    83 C7 14                  ADD         DI,0x0014 
1C75    C4 1D                     LES         BX,dword ptr [DI] 
1C77    26 8B 4F 08               MOV         CX,word ptr ES:0x8[BX] 
1C7B    26 8B 47 0A               MOV         AX,word ptr ES:0xa[BX] 
1C7F    85 C0                     TEST        AX,AX 
1C81    75 04                     JNE         L$308 
1C83    85 C9                     TEST        CX,CX 
1C85    74 05                     JE          L$309 
1C87                          L$308:
1C87    89 0D                     MOV         word ptr [DI],CX 
1C89    89 45 02                  MOV         word ptr 0x2[DI],AX 
1C8C                          L$309:
1C8C    8E 46 EE                  MOV         ES,word ptr -0x12[BP] 
1C8F    8B 5E F0                  MOV         BX,word ptr -0x10[BP] 
1C92    83 C3 2C                  ADD         BX,0x002c 
1C95    26 C5 3F                  LDS         DI,dword ptr ES:[BX] 
1C98    8B 45 08                  MOV         AX,word ptr 0x8[DI] 
1C9B    8B 4D 0A                  MOV         CX,word ptr 0xa[DI] 
1C9E    85 C9                     TEST        CX,CX 
1CA0    75 04                     JNE         L$310 
1CA2    85 C0                     TEST        AX,AX 
1CA4    74 07                     JE          L$311 
1CA6                          L$310:
1CA6    26 89 07                  MOV         word ptr ES:[BX],AX 
1CA9    26 89 4F 02               MOV         word ptr ES:0x2[BX],CX 
1CAD                          L$311:
1CAD    83 7E FC 00               CMP         word ptr -0x4[BP],0x0000 
1CB1    75 09                     JNE         L$313 
1CB3    83 7E FA 00               CMP         word ptr -0x6[BP],0x0000 
1CB7    75 03                     JNE         L$313 
1CB9                          L$312:
1CB9    E9 12 E5                  JMP         L$9 
1CBC                          L$313:
1CBC    C5 5E FA                  LDS         BX,dword ptr -0x6[BP] 
1CBF    80 7F 14 00               CMP         byte ptr 0x14[BX],0x00 
1CC3    74 F4                     JE          L$312 
1CC5    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
1CC8    8B 5C 07                  MOV         BX,word ptr 0x7[SI] 
1CCB    C5 76 FA                  LDS         SI,dword ptr -0x6[BP] 
1CCE    03 5C 1A                  ADD         BX,word ptr 0x1a[SI] 
1CD1    31 C9                     XOR         CX,CX 
1CD3    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
1CD6    8B 56 EE                  MOV         DX,word ptr -0x12[BP] 
1CD9    9A 00 00 00 00            CALL        void far Layout::PadHorizontal( int, int ) 
1CDE    EB D9                     JMP         L$312 

Routine Size: 245 bytes,    Routine Base: Table_TEXT + 1BEB

1CE0                          void far TableCellNode::Draw( DrawContext far &, Node far * ):
1CE0    56                        PUSH        SI 
1CE1    57                        PUSH        DI 
1CE2    55                        PUSH        BP 
1CE3    89 E5                     MOV         BP,SP 
1CE5    83 EC 20                  SUB         SP,0x0020 
1CE8    89 DE                     MOV         SI,BX 
1CEA    89 4E FC                  MOV         word ptr -0x4[BP],CX 
1CED    8B 7E 0A                  MOV         DI,word ptr 0xa[BP] 
1CF0    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
1CF5    8A 4F 09                  MOV         CL,byte ptr 0x9[BX] 
1CF8    BB 0D 00                  MOV         BX,0x000d 
1CFB    89 F8                     MOV         AX,DI 
1CFD    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
1D00    9A 00 00 00 00            CALL        TableNode::Data far * far Node::FindParentDataOfType<TableNode::Data far >( Node::Type ) 
1D05    89 46 F4                  MOV         word ptr -0xc[BP],AX 
1D08    89 56 F0                  MOV         word ptr -0x10[BP],DX 
1D0B    89 46 E4                  MOV         word ptr -0x1c[BP],AX 
1D0E    89 56 E6                  MOV         word ptr -0x1a[BP],DX 
1D11    BB 0E 00                  MOV         BX,0x000e 
1D14    89 F8                     MOV         AX,DI 
1D16    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
1D19    9A 00 00 00 00            CALL        Node far * far Node::FindParentOfType( Node::Type ) 
1D1E    89 7E E8                  MOV         word ptr -0x18[BP],DI 
1D21    8B 5E 0C                  MOV         BX,word ptr 0xc[BP] 
1D24    89 5E F8                  MOV         word ptr -0x8[BP],BX 
1D27    83 7E F0 00               CMP         word ptr -0x10[BP],0x0000 
1D2B    75 06                     JNE         L$314 
1D2D    83 7E F4 00               CMP         word ptr -0xc[BP],0x0000 
1D31    74 86                     JE          L$312 
1D33                          L$314:
1D33    8E 5E F0                  MOV         DS,word ptr -0x10[BP] 
1D36    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
1D39    80 7F 14 00               CMP         byte ptr 0x14[BX],0x00 
1D3D    75 03                     JNE         L$316 
1D3F                          L$315:
1D3F    E9 8C E4                  JMP         L$9 
1D42                          L$316:
1D42    85 D2                     TEST        DX,DX 
1D44    75 04                     JNE         L$317 
1D46    85 C0                     TEST        AX,AX 
1D48    74 F5                     JE          L$315 
1D4A                          L$317:
1D4A    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
1D4D    8B 45 03                  MOV         AX,word ptr 0x3[DI] 
1D50    89 46 FA                  MOV         word ptr -0x6[BP],AX 
1D53    8B 45 05                  MOV         AX,word ptr 0x5[DI] 
1D56    89 46 F2                  MOV         word ptr -0xe[BP],AX 
1D59    8B 45 07                  MOV         AX,word ptr 0x7[DI] 
1D5C    89 46 F6                  MOV         word ptr -0xa[BP],AX 
1D5F    8B 45 09                  MOV         AX,word ptr 0x9[DI] 
1D62    89 46 EA                  MOV         word ptr -0x16[BP],AX 
1D65    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
1D68    C5 1C                     LDS         BX,dword ptr [SI] 
1D6A    80 7F 08 00               CMP         byte ptr 0x8[BX],0x00 
1D6E    74 1B                     JE          L$318 
1D70    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
1D73    8A 45 1E                  MOV         AL,byte ptr 0x1e[DI] 
1D76    3C FF                     CMP         AL,0xff 
1D78    74 11                     JE          L$318 
1D7A    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
1D7D    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
1D80    3A 47 2E                  CMP         AL,byte ptr 0x2e[BX] 
1D83    74 06                     JE          L$318 
1D85    C6 46 FE 01               MOV         byte ptr -0x2[BP],0x01 
1D89    EB 04                     JMP         L$319 
1D8B                          L$318:
1D8B    C6 46 FE 00               MOV         byte ptr -0x2[BP],0x00 
1D8F                          L$319:
1D8F    C5 5E E4                  LDS         BX,dword ptr -0x1c[BP] 
1D92    80 7F 1E 00               CMP         byte ptr 0x1e[BX],0x00 
1D96    75 03                     JNE         L$320 
1D98    E9 0E 01                  JMP         L$323 
1D9B                          L$320:
1D9B    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
1D9E    C5 3C                     LDS         DI,dword ptr [SI] 
1DA0    8B 5D 0A                  MOV         BX,word ptr 0xa[DI] 
1DA3    89 5E E0                  MOV         word ptr -0x20[BP],BX 
1DA6    8E 45 0C                  MOV         ES,word ptr 0xc[DI] 
1DA9    88 4E E2                  MOV         byte ptr -0x1e[BP],CL 
1DAC    C6 46 E3 00               MOV         byte ptr -0x1d[BP],0x00 
1DB0    FF 76 E2                  PUSH        word ptr -0x1e[BP] 
1DB3    FF 76 F6                  PUSH        word ptr -0xa[BP] 
1DB6    FF 76 F2                  PUSH        word ptr -0xe[BP] 
1DB9    FF 76 FA                  PUSH        word ptr -0x6[BP] 
1DBC    89 F3                     MOV         BX,SI 
1DBE    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
1DC1    89 F8                     MOV         AX,DI 
1DC3    8C DA                     MOV         DX,DS 
1DC5    8B 7E E0                  MOV         DI,word ptr -0x20[BP] 
1DC8    26 FF 5D 04               CALL        dword ptr ES:0x4[DI] 
1DCC    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
1DCF    C5 3C                     LDS         DI,dword ptr [SI] 
1DD1    8B 5D 0A                  MOV         BX,word ptr 0xa[DI] 
1DD4    89 5E E0                  MOV         word ptr -0x20[BP],BX 
1DD7    8E 45 0C                  MOV         ES,word ptr 0xc[DI] 
1DDA    FF 76 E2                  PUSH        word ptr -0x1e[BP] 
1DDD    FF 76 F6                  PUSH        word ptr -0xa[BP] 
1DE0    8B 46 F2                  MOV         AX,word ptr -0xe[BP] 
1DE3    03 46 EA                  ADD         AX,word ptr -0x16[BP] 
1DE6    48                        DEC         AX 
1DE7    50                        PUSH        AX 
1DE8    FF 76 FA                  PUSH        word ptr -0x6[BP] 
1DEB    89 F3                     MOV         BX,SI 
1DED    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
1DF0    89 F8                     MOV         AX,DI 
1DF2    8C DA                     MOV         DX,DS 
1DF4    8B 7E E0                  MOV         DI,word ptr -0x20[BP] 
1DF7    26 FF 5D 04               CALL        dword ptr ES:0x4[DI] 
1DFB    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
1DFE    C5 3C                     LDS         DI,dword ptr [SI] 
1E00    8B 5D 0A                  MOV         BX,word ptr 0xa[DI] 
1E03    89 5E E0                  MOV         word ptr -0x20[BP],BX 
1E06    8E 45 0C                  MOV         ES,word ptr 0xc[DI] 
1E09    FF 76 E2                  PUSH        word ptr -0x1e[BP] 
1E0C    8B 46 EA                  MOV         AX,word ptr -0x16[BP] 
1E0F    48                        DEC         AX 
1E10    48                        DEC         AX 
1E11    89 46 EC                  MOV         word ptr -0x14[BP],AX 
1E14    50                        PUSH        AX 
1E15    8B 46 F2                  MOV         AX,word ptr -0xe[BP] 
1E18    40                        INC         AX 
1E19    89 46 EE                  MOV         word ptr -0x12[BP],AX 
1E1C    50                        PUSH        AX 
1E1D    FF 76 FA                  PUSH        word ptr -0x6[BP] 
1E20    89 F3                     MOV         BX,SI 
1E22    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
1E25    89 F8                     MOV         AX,DI 
1E27    8C DA                     MOV         DX,DS 
1E29    8B 7E E0                  MOV         DI,word ptr -0x20[BP] 
1E2C    26 FF 5D 08               CALL        dword ptr ES:0x8[DI] 
1E30    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
1E33    C5 3C                     LDS         DI,dword ptr [SI] 
1E35    8B 5D 0A                  MOV         BX,word ptr 0xa[DI] 
1E38    89 5E E0                  MOV         word ptr -0x20[BP],BX 
1E3B    8E 45 0C                  MOV         ES,word ptr 0xc[DI] 
1E3E    FF 76 E2                  PUSH        word ptr -0x1e[BP] 
1E41    FF 76 EC                  PUSH        word ptr -0x14[BP] 
1E44    FF 76 EE                  PUSH        word ptr -0x12[BP] 
1E47    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
1E4A    03 46 F6                  ADD         AX,word ptr -0xa[BP] 
1E4D    48                        DEC         AX 
1E4E    50                        PUSH        AX 
1E4F    89 F3                     MOV         BX,SI 
1E51    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
1E54    89 F8                     MOV         AX,DI 
1E56    8C DA                     MOV         DX,DS 
1E58    8B 7E E0                  MOV         DI,word ptr -0x20[BP] 
1E5B    26 FF 5D 08               CALL        dword ptr ES:0x8[DI] 
1E5F    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
1E63    75 03                     JNE         L$322 
1E65                          L$321:
1E65    E9 66 E3                  JMP         L$9 
1E68                          L$322:
1E68    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
1E6B    C5 3C                     LDS         DI,dword ptr [SI] 
1E6D    8B 5D 0A                  MOV         BX,word ptr 0xa[DI] 
1E70    89 5E E2                  MOV         word ptr -0x1e[BP],BX 
1E73    8B 45 0C                  MOV         AX,word ptr 0xc[DI] 
1E76    89 46 E0                  MOV         word ptr -0x20[BP],AX 
1E79    8E 46 F8                  MOV         ES,word ptr -0x8[BP] 
1E7C    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
1E7F    26 8A 47 1E               MOV         AL,byte ptr ES:0x1e[BX] 
1E83    30 E4                     XOR         AH,AH 
1E85    50                        PUSH        AX 
1E86    FF 76 EC                  PUSH        word ptr -0x14[BP] 
1E89    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
1E8C    48                        DEC         AX 
1E8D    48                        DEC         AX 
1E8E    50                        PUSH        AX 
1E8F    FF 76 EE                  PUSH        word ptr -0x12[BP] 
1E92    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
1E95    40                        INC         AX 
1E96    50                        PUSH        AX 
1E97    89 F3                     MOV         BX,SI 
1E99    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
1E9C    89 F8                     MOV         AX,DI 
1E9E    8C DA                     MOV         DX,DS 
1EA0    8E 5E E0                  MOV         DS,word ptr -0x20[BP] 
1EA3    8B 76 E2                  MOV         SI,word ptr -0x1e[BP] 
1EA6    E9 22 E3                  JMP         L$8 
1EA9                          L$323:
1EA9    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
1EAC    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
1EAF    80 7F 1E FF               CMP         byte ptr 0x1e[BX],0xff 
1EB3    74 B0                     JE          L$321 
1EB5    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
1EB8    C5 3C                     LDS         DI,dword ptr [SI] 
1EBA    80 7D 08 00               CMP         byte ptr 0x8[DI],0x00 
1EBE    74 A5                     JE          L$321 
1EC0    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
1EC4    74 9F                     JE          L$321 
1EC6    8B 5D 0A                  MOV         BX,word ptr 0xa[DI] 
1EC9    89 5E E0                  MOV         word ptr -0x20[BP],BX 
1ECC    8B 45 0C                  MOV         AX,word ptr 0xc[DI] 
1ECF    89 46 E2                  MOV         word ptr -0x1e[BP],AX 
1ED2    8E 46 F8                  MOV         ES,word ptr -0x8[BP] 
1ED5    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
1ED8    26 8A 57 1E               MOV         DL,byte ptr ES:0x1e[BX] 
1EDC    30 F6                     XOR         DH,DH 
1EDE    52                        PUSH        DX 
1EDF    FF 76 EA                  PUSH        word ptr -0x16[BP] 
1EE2    FF 76 F6                  PUSH        word ptr -0xa[BP] 
1EE5    FF 76 F2                  PUSH        word ptr -0xe[BP] 
1EE8    FF 76 FA                  PUSH        word ptr -0x6[BP] 
1EEB    89 F3                     MOV         BX,SI 
1EED    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
1EF0    89 F8                     MOV         AX,DI 
1EF2    8C DA                     MOV         DX,DS 
1EF4    C5 76 E0                  LDS         SI,dword ptr -0x20[BP] 
1EF7    E9 D1 E2                  JMP         L$8 

Routine Size: 538 bytes,    Routine Base: Table_TEXT + 1CE0

No disassembly errors

List of external references

SYMBOL
-------
__I4D			0C2B 0E8A 103C 1168 11DA 
__I4M			0C21 0E79 1032 10A7 114F 11BF 
ElementStyle const far & far Node::GetStyle()
			13EC 1419 1889 18CF 
int far Layout::CalculateWidth( ExplicitDimension )
			0B2D 0F3C 
LinearAllocator far MemoryManager::pageAllocator
			0491 04B4 04BD 04C1 04CD 0538 053D 0542 0547 0556 055C 056E 0573 057A 0587 0592 0598 05B7 0622 062C 0641 0647 065B 0660 0665 066F 0673 0678 068C 0691 0696 06CF 06F2 06FB 06FF 070B 0776 077B 0780 0785 0794 079A 07AC 07B1 07B8 07C5 07D0 07D6 07F5 0860 086A 087F 0885 0899 089E 08A3 08AD 08B1 08B6 08CA 08CF 08D4 
Node far * far Node::FindParentOfType( Node::Type )
			1D1A 
Stack<Coord far >::Entry far * far Allocator::Alloc<Stack<Coord far >::Entry far >()
			023D 12BD 1658 1B77 
Stack<LayoutParams far >::Entry far * far Allocator::Alloc<Stack<LayoutParams far >::Entry far >()
			02D4 1368 16ED 1992 
TableCellNode::Data far * far Allocator::Alloc<TableCellNode::Data far,bool far >( bool )
			18BC 
TableNode::Data far * far Allocator::Alloc<TableNode::Data far >()
			0002 
TableNode::Data far * far Node::FindParentDataOfType<TableNode::Data far >( Node::Type )
			1569 175F 1920 1C01 1D01 
TableRowNode::Data far * far Allocator::Alloc<TableRowNode::Data far >()
			153E 
TableRowNode::Data far * far Node::FindParentDataOfType<TableRowNode::Data far >( Node::Type )
			1933 1C19 
VideoDriver far * far Platform::video
			007E 0BFE 1CF3 
void far * far operator new []( int unsigned )
			04E9 05D0 0727 080E 
void far Layout::BreakNewLine()
			01F2 1536 155C 1777 1C68 
void far Layout::PadHorizontal( int, int )
			037B 1441 1B23 1CDA 
void far Layout::PadVertical( int )
			0394 152B 
void far Layout::RecalculateLayoutForNode( Node far * )
			1472 
void far Layout::RestrictHorizontal( int )
			1B10 
void far Node::CalculateEncapsulatingRect( Rect far & )
			1C32 
void far Node::SetStyle( ElementStyle const far & )
			18A9 

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 BYTE USE16 00000000 bytes

Segment: _DATA BYTE USE16 00000000 bytes

Segment: _BSS BYTE USE16 00000000 bytes

BSS Size: 0 bytes

Segment: Table_DATA1 PARA USE16 00000000 bytes

Segment: Table_DATA2 BYTE USE16 000000FE bytes
0000    4C 49 4E 41 4C 4C 4F 43 20 66 61 69 6C 2D 74 6F LINALLOC fail-to
0010    6F 2D 6C 61 72 67 65 20 73 69 7A 65 3D 25 6C 75 o-large size=%lu
0020    20 63 68 75 6E 6B 44 61 74 61 3D 25 75 00 4C 49  chunkData=%u.LI
0030    4E 41 4C 4C 4F 43 20 69 6E 69 74 20 66 69 72 73 NALLOC init firs
0040    74 3D 25 70 20 63 68 75 6E 6B 3D 25 75 00 4C 49 t=%p chunk=%u.LI
0050    4E 41 4C 4C 4F 43 20 66 61 69 6C 2D 6E 6F 2D 63 NALLOC fail-no-c
0060    75 72 72 65 6E 74 20 73 69 7A 65 3D 25 6C 75 20 urrent size=%lu 
0070    63 68 75 6E 6B 73 3D 25 6C 64 20 75 73 65 64 3D chunks=%ld used=
0080    25 6C 64 00 4C 49 4E 41 4C 4C 4F 43 20 66 61 69 %ld.LINALLOC fai
0090    6C 2D 6E 65 77 2D 63 68 75 6E 6B 20 73 69 7A 65 l-new-chunk size
00A0    3D 25 6C 75 20 63 68 75 6E 6B 73 3D 25 6C 64 20 =%lu chunks=%ld 
00B0    75 73 65 64 3D 25 6C 64 20 63 68 75 6E 6B 3D 25 used=%ld chunk=%
00C0    75 00 4C 49 4E 41 4C 4C 4F 43 20 6E 65 77 2D 63 u.LINALLOC new-c
00D0    68 75 6E 6B 20 63 68 75 6E 6B 73 3D 25 6C 64 20 hunk chunks=%ld 
00E0    75 73 65 64 3D 25 6C 64 20 72 65 71 75 65 73 74 used=%ld request
00F0    3D 25 6C 75 20 63 68 75 6E 6B 3D 25 75 00       =%lu chunk=%u.

File contains no line numbers.
Comdat: TableNode::Data far * far Allocator::Alloc<TableNode::Data far >() SEGMENT ANY 'Table_TEXT' 00000090 bytes
0000                          TableNode::Data far * far Allocator::Alloc<TableNode::Data far >():
0000    53                        PUSH        BX 
0001    51                        PUSH        CX 
0002    56                        PUSH        SI 
0003    57                        PUSH        DI 
0004    89 C6                     MOV         SI,AX 
0006    8E DA                     MOV         DS,DX 
0008    C4 3C                     LES         DI,dword ptr [SI] 
000A    BB 34 00                  MOV         BX,0x0034 
000D    26 FF 1D                  CALL        dword ptr ES:[DI] 
0010    85 D2                     TEST        DX,DX 
0012    75 04                     JNE         L$324 
0014    85 C0                     TEST        AX,AX 
0016    74 6F                     JE          L$326 
0018                          L$324:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 34 00                  MOV         AX,0x0034 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    85 D2                     TEST        DX,DX 
0026    75 04                     JNE         L$325 
0028    85 C0                     TEST        AX,AX 
002A    74 5F                     JE          L$327 
002C                          L$325:
002C    BB 0D 00                  MOV         BX,0x000d 
002F    9A 00 00 00 00            CALL        far Node::Node( Node::Type ) 
0034    89 C3                     MOV         BX,AX 
0036    8E DA                     MOV         DS,DX 
0038    C6 47 14 00               MOV         byte ptr 0x14[BX],0x00 
003C    C7 47 16 00 00            MOV         word ptr 0x16[BX],0x0000 
0041    C7 47 18 00 00            MOV         word ptr 0x18[BX],0x0000 
0046    C7 47 1A 02 00            MOV         word ptr 0x1a[BX],0x0002 
004B    C7 47 1C 02 00            MOV         word ptr 0x1c[BX],0x0002 
0050    C6 47 1E 00               MOV         byte ptr 0x1e[BX],0x00 
0054    C7 47 22 00 00            MOV         word ptr 0x22[BX],0x0000 
0059    C7 47 24 00 00            MOV         word ptr 0x24[BX],0x0000 
005E    C7 47 26 00 00            MOV         word ptr 0x26[BX],0x0000 
0063    C7 47 28 00 00            MOV         word ptr 0x28[BX],0x0000 
0068    C7 47 2A 00 00            MOV         word ptr 0x2a[BX],0x0000 
006D    C7 47 2C 00 00            MOV         word ptr 0x2c[BX],0x0000 
0072    C6 47 2E FF               MOV         byte ptr 0x2e[BX],0xff 
0076    C7 47 30 FF FF            MOV         word ptr 0x30[BX],0xffff 
007B    83 C3 32                  ADD         BX,0x0032 
007E    C7 07 00 00               MOV         word ptr [BX],0x0000 
0082    8D 47 CE                  LEA         AX,-0x32[BX] 
0085    EB 04                     JMP         L$327 
0087                          L$326:
0087    31 C0                     XOR         AX,AX 
0089    31 D2                     XOR         DX,DX 
008B                          L$327:
008B    5F                        POP         DI 
008C    5E                        POP         SI 
008D    59                        POP         CX 
008E    5B                        POP         BX 
008F    CB                        RETF        

Routine Size: 144 bytes,    Routine Base: W?Alloc$::1f$Data$:TableNode$$:Allocator$f()pf$1:2$ + 0000

No disassembly errors

List of external references

SYMBOL
-------
far Node::Node( Node::Type )
			0030 
void far * far operator new( int unsigned, void far * )
			0020 

File contains no line numbers.
Comdat: TableRowNode::Data far * far Allocator::Alloc<TableRowNode::Data far >() SEGMENT ANY 'Table_TEXT' 00000061 bytes
0000                          TableRowNode::Data far * far Allocator::Alloc<TableRowNode::Data far >():
0000    53                        PUSH        BX 
0001    51                        PUSH        CX 
0002    56                        PUSH        SI 
0003    57                        PUSH        DI 
0004    89 C6                     MOV         SI,AX 
0006    8E DA                     MOV         DS,DX 
0008    C4 3C                     LES         DI,dword ptr [SI] 
000A    BB 20 00                  MOV         BX,0x0020 
000D    26 FF 1D                  CALL        dword ptr ES:[DI] 
0010    85 D2                     TEST        DX,DX 
0012    75 04                     JNE         L$328 
0014    85 C0                     TEST        AX,AX 
0016    74 40                     JE          L$330 
0018                          L$328:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 20 00                  MOV         AX,0x0020 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    85 D2                     TEST        DX,DX 
0026    75 04                     JNE         L$329 
0028    85 C0                     TEST        AX,AX 
002A    74 30                     JE          L$331 
002C                          L$329:
002C    BB 0E 00                  MOV         BX,0x000e 
002F    9A 00 00 00 00            CALL        far Node::Node( Node::Type ) 
0034    89 C3                     MOV         BX,AX 
0036    8E DA                     MOV         DS,DX 
0038    C7 47 14 00 00            MOV         word ptr 0x14[BX],0x0000 
003D    C7 47 16 00 00            MOV         word ptr 0x16[BX],0x0000 
0042    C7 47 18 00 00            MOV         word ptr 0x18[BX],0x0000 
0047    C7 47 1A 00 00            MOV         word ptr 0x1a[BX],0x0000 
004C    C7 47 1C 00 00            MOV         word ptr 0x1c[BX],0x0000 
0051    C7 47 1E 00 00            MOV         word ptr 0x1e[BX],0x0000 
0056    EB 04                     JMP         L$331 
0058                          L$330:
0058    31 C0                     XOR         AX,AX 
005A    31 D2                     XOR         DX,DX 
005C                          L$331:
005C    5F                        POP         DI 
005D    5E                        POP         SI 
005E    59                        POP         CX 
005F    5B                        POP         BX 
0060    CB                        RETF        

Routine Size: 97 bytes,    Routine Base: W?Alloc$::1f$Data$:TableRowNode$$:Allocator$f()pf$1:2$ + 0000

No disassembly errors

List of external references

SYMBOL
-------
far Node::Node( Node::Type )
			0030 
void far * far operator new( int unsigned, void far * )
			0020 

File contains no line numbers.
Comdat: TableCellNode::Data far * far Allocator::Alloc<TableCellNode::Data far,bool far >( bool ) SEGMENT ANY 'Table_TEXT' 0000009C bytes
0000                          TableCellNode::Data far * far Allocator::Alloc<TableCellNode::Data far,bool far >( bool ):
0000    51                        PUSH        CX 
0001    56                        PUSH        SI 
0002    57                        PUSH        DI 
0003    55                        PUSH        BP 
0004    89 E5                     MOV         BP,SP 
0006    50                        PUSH        AX 
0007    89 C6                     MOV         SI,AX 
0009    8E DA                     MOV         DS,DX 
000B    88 5E FE                  MOV         byte ptr -0x2[BP],BL 
000E    C4 3C                     LES         DI,dword ptr [SI] 
0010    BB 26 00                  MOV         BX,0x0026 
0013    26 FF 1D                  CALL        dword ptr ES:[DI] 
0016    85 D2                     TEST        DX,DX 
0018    75 04                     JNE         L$332 
001A    85 C0                     TEST        AX,AX 
001C    74 3C                     JE          L$336 
001E                          L$332:
001E    89 C3                     MOV         BX,AX 
0020    89 D1                     MOV         CX,DX 
0022    B8 26 00                  MOV         AX,0x0026 
0025    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
002A    89 C6                     MOV         SI,AX 
002C    89 D7                     MOV         DI,DX 
002E    85 D2                     TEST        DX,DX 
0030    75 04                     JNE         L$333 
0032    85 C0                     TEST        AX,AX 
0034    74 5F                     JE          L$340 
0036                          L$333:
0036    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
003A    74 04                     JE          L$334 
003C    B1 01                     MOV         CL,0x01 
003E    EB 02                     JMP         L$335 
0040                          L$334:
0040    30 C9                     XOR         CL,CL 
0042                          L$335:
0042    BB 0F 00                  MOV         BX,0x000f 
0045    89 F0                     MOV         AX,SI 
0047    89 FA                     MOV         DX,DI 
0049    9A 00 00 00 00            CALL        far Node::Node( Node::Type ) 
004E    89 C3                     MOV         BX,AX 
0050    8E DA                     MOV         DS,DX 
0052    84 C9                     TEST        CL,CL 
0054    74 06                     JE          L$337 
0056    B0 01                     MOV         AL,0x01 
0058    EB 04                     JMP         L$338 
005A                          L$336:
005A    EB 35                     JMP         L$339 
005C                          L$337:
005C    30 C0                     XOR         AL,AL 
005E                          L$338:
005E    88 47 14                  MOV         byte ptr 0x14[BX],AL 
0061    C7 47 16 00 00            MOV         word ptr 0x16[BX],0x0000 
0066    C7 47 18 00 00            MOV         word ptr 0x18[BX],0x0000 
006B    C7 47 1A 01 00            MOV         word ptr 0x1a[BX],0x0001 
0070    C7 47 1C 01 00            MOV         word ptr 0x1c[BX],0x0001 
0075    C6 47 1E FF               MOV         byte ptr 0x1e[BX],0xff 
0079    C7 47 20 00 00            MOV         word ptr 0x20[BX],0x0000 
007E    C7 47 22 00 00            MOV         word ptr 0x22[BX],0x0000 
0083    83 C3 24                  ADD         BX,0x0024 
0086    C7 07 00 00               MOV         word ptr [BX],0x0000 
008A    8D 47 DC                  LEA         AX,-0x24[BX] 
008D    8C DA                     MOV         DX,DS 
008F    EB 04                     JMP         L$340 
0091                          L$339:
0091    31 C0                     XOR         AX,AX 
0093    31 D2                     XOR         DX,DX 
0095                          L$340:
0095    89 EC                     MOV         SP,BP 
0097    5D                        POP         BP 
0098    5F                        POP         DI 
0099    5E                        POP         SI 
009A    59                        POP         CX 
009B    CB                        RETF        

Routine Size: 156 bytes,    Routine Base: W?Alloc$::1f$Data$:TableCellNode$$1fq:Allocator$f(q)pf$1:2$ + 0000

No disassembly errors

List of external references

SYMBOL
-------
far Node::Node( Node::Type )
			004A 
void far * far operator new( int unsigned, void far * )
			0026 

File contains no line numbers.
Comdat: TableNode::Data far * far Node::FindParentDataOfType<TableNode::Data far >( Node::Type ) SEGMENT ANY 'Table_TEXT' 0000001D bytes
0000                          TableNode::Data far * far Node::FindParentDataOfType<TableNode::Data far >( Node::Type ):
0000    51                        PUSH        CX 
0001    89 C1                     MOV         CX,AX 
0003    88 D8                     MOV         AL,BL 
0005    98                        CBW         
0006    89 C3                     MOV         BX,AX 
0008    89 C8                     MOV         AX,CX 
000A    9A 00 00 00 00            CALL        Node far * far Node::FindParentOfType( Node::Type ) 
000F    85 D2                     TEST        DX,DX 
0011    75 08                     JNE         L$341 
0013    85 C0                     TEST        AX,AX 
0015    75 04                     JNE         L$341 
0017    31 C0                     XOR         AX,AX 
0019    31 D2                     XOR         DX,DX 
001B                          L$341:
001B    59                        POP         CX 
001C    CB                        RETF        

Routine Size: 29 bytes,    Routine Base: W?FindParentDataOfType$::1f$Data$:TableNode$$:Node$f($Type$:3$)pf$1:2$ + 0000

No disassembly errors

List of external references

SYMBOL
-------
Node far * far Node::FindParentOfType( Node::Type )
			000B 

File contains no line numbers.
Comdat: TableRowNode::Data far * far Node::FindParentDataOfType<TableRowNode::Data far >( Node::Type ) SEGMENT ANY 'Table_TEXT' 0000001D bytes
0000                          TableRowNode::Data far * far Node::FindParentDataOfType<TableRowNode::Data far >( Node::Type ):
0000    51                        PUSH        CX 
0001    89 C1                     MOV         CX,AX 
0003    88 D8                     MOV         AL,BL 
0005    98                        CBW         
0006    89 C3                     MOV         BX,AX 
0008    89 C8                     MOV         AX,CX 
000A    9A 00 00 00 00            CALL        Node far * far Node::FindParentOfType( Node::Type ) 
000F    85 D2                     TEST        DX,DX 
0011    75 08                     JNE         L$342 
0013    85 C0                     TEST        AX,AX 
0015    75 04                     JNE         L$342 
0017    31 C0                     XOR         AX,AX 
0019    31 D2                     XOR         DX,DX 
001B                          L$342:
001B    59                        POP         CX 
001C    CB                        RETF        

Routine Size: 29 bytes,    Routine Base: W?FindParentDataOfType$::1f$Data$:TableRowNode$$:Node$f($Type$:3$)pf$1:2$ + 0000

No disassembly errors

List of external references

SYMBOL
-------
Node far * far Node::FindParentOfType( Node::Type )
			000B 

File contains no line numbers.
Comdat: Stack<Coord far >::Entry far * far Allocator::Alloc<Stack<Coord far >::Entry far >() SEGMENT ANY 'Table_TEXT' 0000002F bytes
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
0012    75 04                     JNE         L$343 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$344 
0018                          L$343:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$345 
0026                          L$344:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$345:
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
Comdat: Stack<LayoutParams far >::Entry far * far Allocator::Alloc<Stack<LayoutParams far >::Entry far >() SEGMENT ANY 'Table_TEXT' 0000002F bytes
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
0012    75 04                     JNE         L$346 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$347 
0018                          L$346:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$348 
0026                          L$347:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$348:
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
TableCellNode::Data far * far TableCellNode::Construct( Allocator far &, bool )
			Table_TEXT		000018B3
TableNode::Data far * far TableNode::Construct( Allocator far & )
			Table_TEXT		00000000
TableRowNode::Data far * far TableRowNode::Construct( Allocator far & )
			Table_TEXT		0000153D
void far TableCellNode::ApplyStyle( Node far * )
			Table_TEXT		000018C0
void far TableCellNode::BeginLayoutContext( Layout far &, Node far * )
			Table_TEXT		00001900
void far TableCellNode::Draw( DrawContext far &, Node far * )
			Table_TEXT		00001CE0
void far TableCellNode::EndLayoutContext( Layout far &, Node far * )
			Table_TEXT		00001BEB
void far TableNode::BeginLayoutContext( Layout far &, Node far * )
			Table_TEXT		000001D6
void far TableNode::Draw( DrawContext far &, Node far * )
			Table_TEXT		00000024
void far TableNode::EndLayoutContext( Layout far &, Node far * )
			Table_TEXT		0000039A
void far TableRowNode::ApplyStyle( Node far * )
			Table_TEXT		0000187A
void far TableRowNode::BeginLayoutContext( Layout far &, Node far * )
			Table_TEXT		00001542
void far TableRowNode::EndLayoutContext( Layout far &, Node far * )
			Table_TEXT		00001742
