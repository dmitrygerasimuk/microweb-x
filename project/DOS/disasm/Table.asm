Module: F:\DOS\MICROWEB\dev\src\Nodes\Table.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: Table_TEXT BYTE USE16 00001F53 bytes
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
039F    83 EC 6C                  SUB         SP,0x006c 
03A2    53                        PUSH        BX 
03A3    51                        PUSH        CX 
03A4    8B 76 0A                  MOV         SI,word ptr 0xa[BP] 
03A7    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
03AA    89 46 DE                  MOV         word ptr -0x22[BP],AX 
03AD    8E C1                     MOV         ES,CX 
03AF    8D 7F 2C                  LEA         DI,0x2c[BX] 
03B2    26 C5 1D                  LDS         BX,dword ptr ES:[DI] 
03B5    8B 57 08                  MOV         DX,word ptr 0x8[BX] 
03B8    8B 47 0A                  MOV         AX,word ptr 0xa[BX] 
03BB    85 C0                     TEST        AX,AX 
03BD    75 04                     JNE         L$22 
03BF    85 D2                     TEST        DX,DX 
03C1    74 0C                     JE          L$23 
03C3                          L$22:
03C3    89 D0                     MOV         AX,DX 
03C5    8B 57 0A                  MOV         DX,word ptr 0xa[BX] 
03C8    26 89 05                  MOV         word ptr ES:[DI],AX 
03CB    26 89 55 02               MOV         word ptr ES:0x2[DI],DX 
03CF                          L$23:
03CF    8E 46 90                  MOV         ES,word ptr -0x70[BP] 
03D2    8B 7E 92                  MOV         DI,word ptr -0x6e[BP] 
03D5    83 C7 14                  ADD         DI,0x0014 
03D8    26 C5 1D                  LDS         BX,dword ptr ES:[DI] 
03DB    8B 57 08                  MOV         DX,word ptr 0x8[BX] 
03DE    8B 47 0A                  MOV         AX,word ptr 0xa[BX] 
03E1    85 C0                     TEST        AX,AX 
03E3    75 04                     JNE         L$24 
03E5    85 D2                     TEST        DX,DX 
03E7    74 0C                     JE          L$25 
03E9                          L$24:
03E9    89 D0                     MOV         AX,DX 
03EB    8B 57 0A                  MOV         DX,word ptr 0xa[BX] 
03EE    26 89 05                  MOV         word ptr ES:[DI],AX 
03F1    26 89 55 02               MOV         word ptr ES:0x2[DI],DX 
03F5                          L$25:
03F5    8E 5E DE                  MOV         DS,word ptr -0x22[BP] 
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
041D    89 46 B6                  MOV         word ptr -0x4a[BP],AX 
0420    EB 34                     JMP         L$30 
0422                          L$26:
0422    E9 FD 10                  JMP         L$223 
0425                          L$27:
0425    8E DA                     MOV         DS,DX 
0427    03 45 1A                  ADD         AX,word ptr 0x1a[DI] 
042A    8B 4D 20                  MOV         CX,word ptr 0x20[DI] 
042D    8B 55 22                  MOV         DX,word ptr 0x22[DI] 
0430    89 CF                     MOV         DI,CX 
0432                          L$28:
0432    85 D2                     TEST        DX,DX 
0434    75 EF                     JNE         L$27 
0436    85 FF                     TEST        DI,DI 
0438    75 EB                     JNE         L$27 
043A    8E 5E DE                  MOV         DS,word ptr -0x22[BP] 
043D    FF 44 18                  INC         word ptr 0x18[SI] 
0440    3B 44 16                  CMP         AX,word ptr 0x16[SI] 
0443    7E 03                     JLE         L$29 
0445    89 44 16                  MOV         word ptr 0x16[SI],AX 
0448                          L$29:
0448    8E 5E B6                  MOV         DS,word ptr -0x4a[BP] 
044B    8B 47 18                  MOV         AX,word ptr 0x18[BX] 
044E    8B 7F 1A                  MOV         DI,word ptr 0x1a[BX] 
0451    89 C3                     MOV         BX,AX 
0453    89 7E B6                  MOV         word ptr -0x4a[BP],DI 
0456                          L$30:
0456    83 7E B6 00               CMP         word ptr -0x4a[BP],0x0000 
045A    75 04                     JNE         L$31 
045C    85 DB                     TEST        BX,BX 
045E    74 10                     JE          L$33 
0460                          L$31:
0460    31 C0                     XOR         AX,AX 
0462    8E 5E B6                  MOV         DS,word ptr -0x4a[BP] 
0465    8B 7F 1C                  MOV         DI,word ptr 0x1c[BX] 
0468    8B 57 1E                  MOV         DX,word ptr 0x1e[BX] 
046B    EB C5                     JMP         L$28 
046D                          L$32:
046D    E9 7C 07                  JMP         L$114 
0470                          L$33:
0470    8E 5E DE                  MOV         DS,word ptr -0x22[BP] 
0473    8B 54 2A                  MOV         DX,word ptr 0x2a[SI] 
0476    8B 44 2C                  MOV         AX,word ptr 0x2c[SI] 
0479    85 C0                     TEST        AX,AX 
047B    75 49                     JNE         L$36 
047D    85 D2                     TEST        DX,DX 
047F    75 45                     JNE         L$36 
0481    8B 44 18                  MOV         AX,word ptr 0x18[SI] 
0484    D1 E0                     SHL         AX,0x01 
0486    D1 E0                     SHL         AX,0x01 
0488    F7 64 16                  MUL         word ptr 0x16[SI] 
048B    89 C1                     MOV         CX,AX 
048D    36 A1 0E 00               MOV         AX,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0xe 
0491    89 C2                     MOV         DX,AX 
0493    3D 00 04                  CMP         AX,0x0400 
0496    73 05                     JAE         L$34 
0498    BA 00 04                  MOV         DX,0x0400 
049B    EB 08                     JMP         L$35 
049D                          L$34:
049D    3D 00 40                  CMP         AX,0x4000 
04A0    76 03                     JBE         L$35 
04A2    BA 00 40                  MOV         DX,0x4000 
04A5                          L$35:
04A5    89 D0                     MOV         AX,DX 
04A7    2D 08 00                  SUB         AX,0x0008 
04AA    39 C1                     CMP         CX,AX 
04AC    76 43                     JBE         L$40 
04AE    36 C6 06 1C 00 01         MOV         byte ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x1c,0x01 
04B4    36 8B 16 0E 00            MOV         DX,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0xe 
04B9    89 D0                     MOV         AX,DX 
04BB    81 FA 00 04               CMP         DX,0x0400 
04BF    73 08                     JAE         L$37 
04C1    B8 00 04                  MOV         AX,0x0400 
04C4    EB 0C                     JMP         L$38 
04C6                          L$36:
04C6    E9 B6 02                  JMP         L$63 
04C9                          L$37:
04C9    81 FA 00 40               CMP         DX,0x4000 
04CD    76 03                     JBE         L$38 
04CF    B8 00 40                  MOV         AX,0x4000 
04D2                          L$38:
04D2    2D 08 00                  SUB         AX,0x0008 
04D5    50                        PUSH        AX 
04D6    31 C0                     XOR         AX,AX 
04D8    50                        PUSH        AX 
04D9    51                        PUSH        CX 
04DA    B8 00 00                  MOV         AX,Table_DATA2 
04DD    50                        PUSH        AX 
04DE    B8 00 00                  MOV         AX,offset L$305 
04E1    50                        PUSH        AX 
04E2    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
04E7    83 C4 0A                  ADD         SP,0x000a 
04EA                          L$39:
04EA    31 DB                     XOR         BX,BX 
04EC    31 C0                     XOR         AX,AX 
04EE    E9 85 02                  JMP         L$62 
04F1                          L$40:
04F1    36 8B 16 08 00            MOV         DX,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x8 
04F6    36 A1 0A 00               MOV         AX,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0xa 
04FA    85 C0                     TEST        AX,AX 
04FC    75 50                     JNE         L$44 
04FE    85 D2                     TEST        DX,DX 
0500    75 4C                     JNE         L$44 
0502    36 A1 0E 00               MOV         AX,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0xe 
0506    89 C7                     MOV         DI,AX 
0508    3D 00 04                  CMP         AX,0x0400 
050B    73 05                     JAE         L$41 
050D    BF 00 04                  MOV         DI,0x0400 
0510    EB 08                     JMP         L$42 
0512                          L$41:
0512    3D 00 40                  CMP         AX,0x4000 
0515    76 03                     JBE         L$42 
0517    BF 00 40                  MOV         DI,0x4000 
051A                          L$42:
051A    89 F8                     MOV         AX,DI 
051C    9A 00 00 00 00            CALL        void far * far operator new []( int unsigned ) 
0521    89 C3                     MOV         BX,AX 
0523    85 D2                     TEST        DX,DX 
0525    75 0A                     JNE         L$43 
0527    85 C0                     TEST        AX,AX 
0529    75 06                     JNE         L$43 
052B    31 C3                     XOR         BX,AX 
052D    31 FF                     XOR         DI,DI 
052F    EB 3B                     JMP         L$47 
0531                          L$43:
0531    89 46 FE                  MOV         word ptr -0x2[BP],AX 
0534    8E C2                     MOV         ES,DX 
0536    8E DA                     MOV         DS,DX 
0538    C7 07 00 00               MOV         word ptr [BX],0x0000 
053C    C7 47 02 00 00            MOV         word ptr 0x2[BX],0x0000 
0541    89 F8                     MOV         AX,DI 
0543    81 FF 00 04               CMP         DI,0x0400 
0547    73 08                     JAE         L$45 
0549    B8 00 04                  MOV         AX,0x0400 
054C    EB 0C                     JMP         L$46 
054E                          L$44:
054E    E9 A5 00                  JMP         L$50 
0551                          L$45:
0551    81 FF 00 40               CMP         DI,0x4000 
0555    76 03                     JBE         L$46 
0557    B8 00 40                  MOV         AX,0x4000 
055A                          L$46:
055A    2D 08 00                  SUB         AX,0x0008 
055D    8B 5E FE                  MOV         BX,word ptr -0x2[BP] 
0560    26 89 47 04               MOV         word ptr ES:0x4[BX],AX 
0564    26 C7 47 06 00 00         MOV         word ptr ES:0x6[BX],0x0000 
056A    8C C7                     MOV         DI,ES 
056C                          L$47:
056C    36 89 1E 04 00            MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x4,BX 
0571    36 89 3E 06 00            MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x6,DI 
0576    36 89 1E 08 00            MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x8,BX 
057B    36 89 3E 0A 00            MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0xa,DI 
0580    85 FF                     TEST        DI,DI 
0582    75 04                     JNE         L$48 
0584    85 DB                     TEST        BX,BX 
0586    74 3D                     JE          L$49 
0588                          L$48:
0588    B8 01 00                  MOV         AX,0x0001 
058B    36 A3 10 00               MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x10,AX 
058F    30 C0                     XOR         AL,AL 
0591    36 A3 12 00               MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x12,AX 
0595    8E DF                     MOV         DS,DI 
0597    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
059A    05 08 00                  ADD         AX,0x0008 
059D    8B 57 06                  MOV         DX,word ptr 0x6[BX] 
05A0    83 D2 00                  ADC         DX,0x0000 
05A3    36 A3 14 00               MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x14,AX 
05A7    36 89 16 16 00            MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x16,DX 
05AC    36 FF 36 0E 00            PUSH        word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0xe 
05B1    57                        PUSH        DI 
05B2    53                        PUSH        BX 
05B3    B8 00 00                  MOV         AX,Table_DATA2 
05B6    50                        PUSH        AX 
05B7    B8 2E 00                  MOV         AX,offset L$306 
05BA    50                        PUSH        AX 
05BB    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
05C0    83 C4 0A                  ADD         SP,0x000a 
05C3    EB 31                     JMP         L$50 
05C5                          L$49:
05C5    36 C6 06 1C 00 02         MOV         byte ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x1c,0x02 
05CB    36 FF 36 1A 00            PUSH        word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x1a 
05D0    36 FF 36 18 00            PUSH        word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x18 
05D5    36 FF 36 12 00            PUSH        word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x12 
05DA    36 FF 36 10 00            PUSH        word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x10 
05DF    31 C0                     XOR         AX,AX 
05E1    50                        PUSH        AX 
05E2    51                        PUSH        CX 
05E3    B8 00 00                  MOV         AX,Table_DATA2 
05E6    50                        PUSH        AX 
05E7    B8 4E 00                  MOV         AX,offset L$307 
05EA    50                        PUSH        AX 
05EB    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
05F0    83 C4 10                  ADD         SP,0x0010 
05F3    E9 F4 FE                  JMP         L$39 
05F6                          L$50:
05F6    36 C5 1E 08 00            LDS         BX,dword ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x8 
05FB    8D 47 08                  LEA         AX,0x8[BX] 
05FE    8C DF                     MOV         DI,DS 
0600    36 8B 16 0C 00            MOV         DX,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0xc 
0605    01 C2                     ADD         DX,AX 
0607    36 A1 0C 00               MOV         AX,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0xc 
060B    01 C8                     ADD         AX,CX 
060D    83 7F 06 00               CMP         word ptr 0x6[BX],0x0000 
0611    75 5E                     JNE         L$54 
0613    3B 47 04                  CMP         AX,word ptr 0x4[BX] 
0616    76 59                     JBE         L$54 
0618    8B 17                     MOV         DX,word ptr [BX] 
061A    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
061D    85 C0                     TEST        AX,AX 
061F    75 53                     JNE         L$55 
0621    85 D2                     TEST        DX,DX 
0623    75 4F                     JNE         L$55 
0625    36 A1 0E 00               MOV         AX,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0xe 
0629    89 C7                     MOV         DI,AX 
062B    3D 00 04                  CMP         AX,0x0400 
062E    73 05                     JAE         L$51 
0630    BF 00 04                  MOV         DI,0x0400 
0633    EB 08                     JMP         L$52 
0635                          L$51:
0635    3D 00 40                  CMP         AX,0x4000 
0638    76 03                     JBE         L$52 
063A    BF 00 40                  MOV         DI,0x4000 
063D                          L$52:
063D    89 F8                     MOV         AX,DI 
063F    9A 00 00 00 00            CALL        void far * far operator new []( int unsigned ) 
0644    89 C3                     MOV         BX,AX 
0646    85 D2                     TEST        DX,DX 
0648    75 0A                     JNE         L$53 
064A    85 C0                     TEST        AX,AX 
064C    75 06                     JNE         L$53 
064E    31 FF                     XOR         DI,DI 
0650    31 C0                     XOR         AX,AX 
0652    EB 40                     JMP         L$58 
0654                          L$53:
0654    89 46 F4                  MOV         word ptr -0xc[BP],AX 
0657    8E C2                     MOV         ES,DX 
0659    8E DA                     MOV         DS,DX 
065B    C7 07 00 00               MOV         word ptr [BX],0x0000 
065F    C7 47 02 00 00            MOV         word ptr 0x2[BX],0x0000 
0664    89 F8                     MOV         AX,DI 
0666    81 FF 00 04               CMP         DI,0x0400 
066A    73 0B                     JAE         L$56 
066C    B8 00 04                  MOV         AX,0x0400 
066F    EB 0F                     JMP         L$57 
0671                          L$54:
0671    E9 E2 00                  JMP         L$61 
0674                          L$55:
0674    E9 C0 00                  JMP         L$60 
0677                          L$56:
0677    81 FF 00 40               CMP         DI,0x4000 
067B    76 03                     JBE         L$57 
067D    B8 00 40                  MOV         AX,0x4000 
0680                          L$57:
0680    2D 08 00                  SUB         AX,0x0008 
0683    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
0686    26 89 47 04               MOV         word ptr ES:0x4[BX],AX 
068A    26 C7 47 06 00 00         MOV         word ptr ES:0x6[BX],0x0000 
0690    89 DF                     MOV         DI,BX 
0692    8C C0                     MOV         AX,ES 
0694                          L$58:
0694    36 C5 1E 08 00            LDS         BX,dword ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x8 
0699    89 3F                     MOV         word ptr [BX],DI 
069B    89 47 02                  MOV         word ptr 0x2[BX],AX 
069E    36 C5 1E 08 00            LDS         BX,dword ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x8 
06A3    8B 07                     MOV         AX,word ptr [BX] 
06A5    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
06A8    85 D2                     TEST        DX,DX 
06AA    75 3A                     JNE         L$59 
06AC    85 C0                     TEST        AX,AX 
06AE    75 36                     JNE         L$59 
06B0    36 C6 06 1C 00 02         MOV         byte ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x1c,0x02 
06B6    36 FF 36 0E 00            PUSH        word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0xe 
06BB    36 FF 36 1A 00            PUSH        word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x1a 
06C0    36 FF 36 18 00            PUSH        word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x18 
06C5    36 FF 36 12 00            PUSH        word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x12 
06CA    36 FF 36 10 00            PUSH        word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x10 
06CF    31 C0                     XOR         AX,AX 
06D1    50                        PUSH        AX 
06D2    51                        PUSH        CX 
06D3    B8 00 00                  MOV         AX,Table_DATA2 
06D6    50                        PUSH        AX 
06D7    B8 84 00                  MOV         AX,offset L$308 
06DA    50                        PUSH        AX 
06DB    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
06E0    83 C4 12                  ADD         SP,0x0012 
06E3    E9 04 FE                  JMP         L$39 
06E6                          L$59:
06E6    36 83 06 10 00 01         ADD         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x10,0x0001 
06EC    36 83 16 12 00 00         ADC         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x12,0x0000 
06F2    C5 3F                     LDS         DI,dword ptr [BX] 
06F4    8B 55 04                  MOV         DX,word ptr 0x4[DI] 
06F7    83 C2 08                  ADD         DX,0x0008 
06FA    8B 45 06                  MOV         AX,word ptr 0x6[DI] 
06FD    15 00 00                  ADC         AX,0x0000 
0700    36 01 16 14 00            ADD         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x14,DX 
0705    36 11 06 16 00            ADC         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x16,AX 
070A    36 FF 36 0E 00            PUSH        word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0xe 
070F    31 C0                     XOR         AX,AX 
0711    50                        PUSH        AX 
0712    51                        PUSH        CX 
0713    36 FF 36 1A 00            PUSH        word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x1a 
0718    36 FF 36 18 00            PUSH        word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x18 
071D    36 FF 36 12 00            PUSH        word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x12 
0722    36 FF 36 10 00            PUSH        word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x10 
0727    B8 00 00                  MOV         AX,Table_DATA2 
072A    50                        PUSH        AX 
072B    B8 C2 00                  MOV         AX,offset L$309 
072E    50                        PUSH        AX 
072F    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0734    83 C4 12                  ADD         SP,0x0012 
0737                          L$60:
0737    36 C5 1E 08 00            LDS         BX,dword ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x8 
073C    8B 07                     MOV         AX,word ptr [BX] 
073E    8B 7F 02                  MOV         DI,word ptr 0x2[BX] 
0741    36 A3 08 00               MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x8,AX 
0745    36 89 3E 0A 00            MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0xa,DI 
074A    36 C7 06 0C 00 00 00      MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0xc,0x0000 
0751    89 C2                     MOV         DX,AX 
0753    83 C2 08                  ADD         DX,0x0008 
0756                          L$61:
0756    31 C0                     XOR         AX,AX 
0758    36 01 0E 18 00            ADD         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x18,CX 
075D    36 11 06 1A 00            ADC         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x1a,AX 
0762    36 01 0E 0C 00            ADD         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0xc,CX 
0767    B1 04                     MOV         CL,0x04 
0769    89 D0                     MOV         AX,DX 
076B    D3 E8                     SHR         AX,CL 
076D    01 F8                     ADD         AX,DI 
076F    89 D3                     MOV         BX,DX 
0771    30 F7                     XOR         BH,DH 
0773    80 E3 0F                  AND         BL,0x0f 
0776                          L$62:
0776    8E 5E DE                  MOV         DS,word ptr -0x22[BP] 
0779    89 5C 2A                  MOV         word ptr 0x2a[SI],BX 
077C    89 44 2C                  MOV         word ptr 0x2c[SI],AX 
077F                          L$63:
077F    8E 5E DE                  MOV         DS,word ptr -0x22[BP] 
0782    8B 54 22                  MOV         DX,word ptr 0x22[SI] 
0785    8B 44 24                  MOV         AX,word ptr 0x24[SI] 
0788    85 C0                     TEST        AX,AX 
078A    75 47                     JNE         L$66 
078C    85 D2                     TEST        DX,DX 
078E    75 43                     JNE         L$66 
0790    B1 03                     MOV         CL,0x03 
0792    8B 44 16                  MOV         AX,word ptr 0x16[SI] 
0795    D3 E0                     SHL         AX,CL 
0797    89 C1                     MOV         CX,AX 
0799    36 8B 16 0E 00            MOV         DX,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0xe 
079E    89 D0                     MOV         AX,DX 
07A0    81 FA 00 04               CMP         DX,0x0400 
07A4    73 05                     JAE         L$64 
07A6    B8 00 04                  MOV         AX,0x0400 
07A9    EB 09                     JMP         L$65 
07AB                          L$64:
07AB    81 FA 00 40               CMP         DX,0x4000 
07AF    76 03                     JBE         L$65 
07B1    B8 00 40                  MOV         AX,0x4000 
07B4                          L$65:
07B4    2D 08 00                  SUB         AX,0x0008 
07B7    39 C1                     CMP         CX,AX 
07B9    76 43                     JBE         L$70 
07BB    36 C6 06 1C 00 01         MOV         byte ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x1c,0x01 
07C1    36 8B 16 0E 00            MOV         DX,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0xe 
07C6    89 D0                     MOV         AX,DX 
07C8    81 FA 00 04               CMP         DX,0x0400 
07CC    73 08                     JAE         L$67 
07CE    B8 00 04                  MOV         AX,0x0400 
07D1    EB 0C                     JMP         L$68 
07D3                          L$66:
07D3    E9 B5 02                  JMP         L$93 
07D6                          L$67:
07D6    81 FA 00 40               CMP         DX,0x4000 
07DA    76 03                     JBE         L$68 
07DC    B8 00 40                  MOV         AX,0x4000 
07DF                          L$68:
07DF    2D 08 00                  SUB         AX,0x0008 
07E2    50                        PUSH        AX 
07E3    31 C0                     XOR         AX,AX 
07E5    50                        PUSH        AX 
07E6    51                        PUSH        CX 
07E7    B8 00 00                  MOV         AX,Table_DATA2 
07EA    50                        PUSH        AX 
07EB    B8 00 00                  MOV         AX,offset L$305 
07EE    50                        PUSH        AX 
07EF    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
07F4    83 C4 0A                  ADD         SP,0x000a 
07F7                          L$69:
07F7    31 C0                     XOR         AX,AX 
07F9    31 DB                     XOR         BX,BX 
07FB    E9 84 02                  JMP         L$92 
07FE                          L$70:
07FE    36 8B 16 08 00            MOV         DX,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x8 
0803    36 A1 0A 00               MOV         AX,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0xa 
0807    85 C0                     TEST        AX,AX 
0809    75 50                     JNE         L$74 
080B    85 D2                     TEST        DX,DX 
080D    75 4C                     JNE         L$74 
080F    36 A1 0E 00               MOV         AX,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0xe 
0813    89 C7                     MOV         DI,AX 
0815    3D 00 04                  CMP         AX,0x0400 
0818    73 05                     JAE         L$71 
081A    BF 00 04                  MOV         DI,0x0400 
081D    EB 08                     JMP         L$72 
081F                          L$71:
081F    3D 00 40                  CMP         AX,0x4000 
0822    76 03                     JBE         L$72 
0824    BF 00 40                  MOV         DI,0x4000 
0827                          L$72:
0827    89 F8                     MOV         AX,DI 
0829    9A 00 00 00 00            CALL        void far * far operator new []( int unsigned ) 
082E    89 C3                     MOV         BX,AX 
0830    85 D2                     TEST        DX,DX 
0832    75 0A                     JNE         L$73 
0834    85 C0                     TEST        AX,AX 
0836    75 06                     JNE         L$73 
0838    31 C3                     XOR         BX,AX 
083A    31 FF                     XOR         DI,DI 
083C    EB 3B                     JMP         L$77 
083E                          L$73:
083E    89 46 F6                  MOV         word ptr -0xa[BP],AX 
0841    8E C2                     MOV         ES,DX 
0843    8E DA                     MOV         DS,DX 
0845    C7 07 00 00               MOV         word ptr [BX],0x0000 
0849    C7 47 02 00 00            MOV         word ptr 0x2[BX],0x0000 
084E    89 F8                     MOV         AX,DI 
0850    81 FF 00 04               CMP         DI,0x0400 
0854    73 08                     JAE         L$75 
0856    B8 00 04                  MOV         AX,0x0400 
0859    EB 0C                     JMP         L$76 
085B                          L$74:
085B    E9 A5 00                  JMP         L$80 
085E                          L$75:
085E    81 FF 00 40               CMP         DI,0x4000 
0862    76 03                     JBE         L$76 
0864    B8 00 40                  MOV         AX,0x4000 
0867                          L$76:
0867    2D 08 00                  SUB         AX,0x0008 
086A    8B 5E F6                  MOV         BX,word ptr -0xa[BP] 
086D    26 89 47 04               MOV         word ptr ES:0x4[BX],AX 
0871    26 C7 47 06 00 00         MOV         word ptr ES:0x6[BX],0x0000 
0877    8C C7                     MOV         DI,ES 
0879                          L$77:
0879    36 89 1E 04 00            MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x4,BX 
087E    36 89 3E 06 00            MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x6,DI 
0883    36 89 1E 08 00            MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x8,BX 
0888    36 89 3E 0A 00            MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0xa,DI 
088D    85 FF                     TEST        DI,DI 
088F    75 04                     JNE         L$78 
0891    85 DB                     TEST        BX,BX 
0893    74 3D                     JE          L$79 
0895                          L$78:
0895    B8 01 00                  MOV         AX,0x0001 
0898    36 A3 10 00               MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x10,AX 
089C    30 C0                     XOR         AL,AL 
089E    36 A3 12 00               MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x12,AX 
08A2    8E DF                     MOV         DS,DI 
08A4    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
08A7    05 08 00                  ADD         AX,0x0008 
08AA    8B 57 06                  MOV         DX,word ptr 0x6[BX] 
08AD    83 D2 00                  ADC         DX,0x0000 
08B0    36 A3 14 00               MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x14,AX 
08B4    36 89 16 16 00            MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x16,DX 
08B9    36 FF 36 0E 00            PUSH        word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0xe 
08BE    57                        PUSH        DI 
08BF    53                        PUSH        BX 
08C0    B8 00 00                  MOV         AX,Table_DATA2 
08C3    50                        PUSH        AX 
08C4    B8 2E 00                  MOV         AX,offset L$306 
08C7    50                        PUSH        AX 
08C8    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
08CD    83 C4 0A                  ADD         SP,0x000a 
08D0    EB 31                     JMP         L$80 
08D2                          L$79:
08D2    36 C6 06 1C 00 02         MOV         byte ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x1c,0x02 
08D8    36 FF 36 1A 00            PUSH        word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x1a 
08DD    36 FF 36 18 00            PUSH        word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x18 
08E2    36 FF 36 12 00            PUSH        word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x12 
08E7    36 FF 36 10 00            PUSH        word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x10 
08EC    31 C0                     XOR         AX,AX 
08EE    50                        PUSH        AX 
08EF    51                        PUSH        CX 
08F0    B8 00 00                  MOV         AX,Table_DATA2 
08F3    50                        PUSH        AX 
08F4    B8 4E 00                  MOV         AX,offset L$307 
08F7    50                        PUSH        AX 
08F8    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
08FD    83 C4 10                  ADD         SP,0x0010 
0900    E9 F4 FE                  JMP         L$69 
0903                          L$80:
0903    36 C5 1E 08 00            LDS         BX,dword ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x8 
0908    8D 47 08                  LEA         AX,0x8[BX] 
090B    8C DF                     MOV         DI,DS 
090D    36 8B 16 0C 00            MOV         DX,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0xc 
0912    01 C2                     ADD         DX,AX 
0914    36 A1 0C 00               MOV         AX,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0xc 
0918    01 C8                     ADD         AX,CX 
091A    83 7F 06 00               CMP         word ptr 0x6[BX],0x0000 
091E    75 5E                     JNE         L$84 
0920    3B 47 04                  CMP         AX,word ptr 0x4[BX] 
0923    76 59                     JBE         L$84 
0925    8B 17                     MOV         DX,word ptr [BX] 
0927    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
092A    85 C0                     TEST        AX,AX 
092C    75 53                     JNE         L$85 
092E    85 D2                     TEST        DX,DX 
0930    75 4F                     JNE         L$85 
0932    36 A1 0E 00               MOV         AX,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0xe 
0936    89 C7                     MOV         DI,AX 
0938    3D 00 04                  CMP         AX,0x0400 
093B    73 05                     JAE         L$81 
093D    BF 00 04                  MOV         DI,0x0400 
0940    EB 08                     JMP         L$82 
0942                          L$81:
0942    3D 00 40                  CMP         AX,0x4000 
0945    76 03                     JBE         L$82 
0947    BF 00 40                  MOV         DI,0x4000 
094A                          L$82:
094A    89 F8                     MOV         AX,DI 
094C    9A 00 00 00 00            CALL        void far * far operator new []( int unsigned ) 
0951    89 C3                     MOV         BX,AX 
0953    85 D2                     TEST        DX,DX 
0955    75 0A                     JNE         L$83 
0957    85 C0                     TEST        AX,AX 
0959    75 06                     JNE         L$83 
095B    31 FF                     XOR         DI,DI 
095D    31 C0                     XOR         AX,AX 
095F    EB 40                     JMP         L$88 
0961                          L$83:
0961    89 46 F8                  MOV         word ptr -0x8[BP],AX 
0964    8E C2                     MOV         ES,DX 
0966    8E DA                     MOV         DS,DX 
0968    C7 07 00 00               MOV         word ptr [BX],0x0000 
096C    C7 47 02 00 00            MOV         word ptr 0x2[BX],0x0000 
0971    89 F8                     MOV         AX,DI 
0973    81 FF 00 04               CMP         DI,0x0400 
0977    73 0B                     JAE         L$86 
0979    B8 00 04                  MOV         AX,0x0400 
097C    EB 0F                     JMP         L$87 
097E                          L$84:
097E    E9 E2 00                  JMP         L$91 
0981                          L$85:
0981    E9 C0 00                  JMP         L$90 
0984                          L$86:
0984    81 FF 00 40               CMP         DI,0x4000 
0988    76 03                     JBE         L$87 
098A    B8 00 40                  MOV         AX,0x4000 
098D                          L$87:
098D    2D 08 00                  SUB         AX,0x0008 
0990    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
0993    26 89 47 04               MOV         word ptr ES:0x4[BX],AX 
0997    26 C7 47 06 00 00         MOV         word ptr ES:0x6[BX],0x0000 
099D    89 DF                     MOV         DI,BX 
099F    8C C0                     MOV         AX,ES 
09A1                          L$88:
09A1    36 C5 1E 08 00            LDS         BX,dword ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x8 
09A6    89 3F                     MOV         word ptr [BX],DI 
09A8    89 47 02                  MOV         word ptr 0x2[BX],AX 
09AB    36 C5 1E 08 00            LDS         BX,dword ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x8 
09B0    8B 17                     MOV         DX,word ptr [BX] 
09B2    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
09B5    85 C0                     TEST        AX,AX 
09B7    75 3A                     JNE         L$89 
09B9    85 D2                     TEST        DX,DX 
09BB    75 36                     JNE         L$89 
09BD    36 C6 06 1C 00 02         MOV         byte ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x1c,0x02 
09C3    36 FF 36 0E 00            PUSH        word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0xe 
09C8    36 FF 36 1A 00            PUSH        word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x1a 
09CD    36 FF 36 18 00            PUSH        word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x18 
09D2    36 FF 36 12 00            PUSH        word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x12 
09D7    36 FF 36 10 00            PUSH        word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x10 
09DC    31 C0                     XOR         AX,AX 
09DE    50                        PUSH        AX 
09DF    51                        PUSH        CX 
09E0    B8 00 00                  MOV         AX,Table_DATA2 
09E3    50                        PUSH        AX 
09E4    B8 84 00                  MOV         AX,offset L$308 
09E7    50                        PUSH        AX 
09E8    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
09ED    83 C4 12                  ADD         SP,0x0012 
09F0    E9 04 FE                  JMP         L$69 
09F3                          L$89:
09F3    36 83 06 10 00 01         ADD         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x10,0x0001 
09F9    36 83 16 12 00 00         ADC         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x12,0x0000 
09FF    C5 3F                     LDS         DI,dword ptr [BX] 
0A01    8B 45 04                  MOV         AX,word ptr 0x4[DI] 
0A04    05 08 00                  ADD         AX,0x0008 
0A07    8B 55 06                  MOV         DX,word ptr 0x6[DI] 
0A0A    83 D2 00                  ADC         DX,0x0000 
0A0D    36 01 06 14 00            ADD         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x14,AX 
0A12    36 11 16 16 00            ADC         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x16,DX 
0A17    36 FF 36 0E 00            PUSH        word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0xe 
0A1C    31 C0                     XOR         AX,AX 
0A1E    50                        PUSH        AX 
0A1F    51                        PUSH        CX 
0A20    36 FF 36 1A 00            PUSH        word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x1a 
0A25    36 FF 36 18 00            PUSH        word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x18 
0A2A    36 FF 36 12 00            PUSH        word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x12 
0A2F    36 FF 36 10 00            PUSH        word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x10 
0A34    B8 00 00                  MOV         AX,Table_DATA2 
0A37    50                        PUSH        AX 
0A38    B8 C2 00                  MOV         AX,offset L$309 
0A3B    50                        PUSH        AX 
0A3C    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0A41    83 C4 12                  ADD         SP,0x0012 
0A44                          L$90:
0A44    36 C5 1E 08 00            LDS         BX,dword ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x8 
0A49    8B 07                     MOV         AX,word ptr [BX] 
0A4B    8B 7F 02                  MOV         DI,word ptr 0x2[BX] 
0A4E    36 A3 08 00               MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x8,AX 
0A52    36 89 3E 0A 00            MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0xa,DI 
0A57    36 C7 06 0C 00 00 00      MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0xc,0x0000 
0A5E    89 C2                     MOV         DX,AX 
0A60    83 C2 08                  ADD         DX,0x0008 
0A63                          L$91:
0A63    31 C0                     XOR         AX,AX 
0A65    36 01 0E 18 00            ADD         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x18,CX 
0A6A    36 11 06 1A 00            ADC         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x1a,AX 
0A6F    36 01 0E 0C 00            ADD         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0xc,CX 
0A74    B1 04                     MOV         CL,0x04 
0A76    89 D3                     MOV         BX,DX 
0A78    D3 EB                     SHR         BX,CL 
0A7A    01 FB                     ADD         BX,DI 
0A7C    89 D0                     MOV         AX,DX 
0A7E    30 F4                     XOR         AH,DH 
0A80    24 0F                     AND         AL,0x0f 
0A82                          L$92:
0A82    8E 5E DE                  MOV         DS,word ptr -0x22[BP] 
0A85    89 44 22                  MOV         word ptr 0x22[SI],AX 
0A88    89 5C 24                  MOV         word ptr 0x24[SI],BX 
0A8B                          L$93:
0A8B    8E 5E DE                  MOV         DS,word ptr -0x22[BP] 
0A8E    8B 44 2A                  MOV         AX,word ptr 0x2a[SI] 
0A91    8B 54 2C                  MOV         DX,word ptr 0x2c[SI] 
0A94    85 D2                     TEST        DX,DX 
0A96    75 04                     JNE         L$94 
0A98    85 C0                     TEST        AX,AX 
0A9A    74 0E                     JE          L$95 
0A9C                          L$94:
0A9C    8B 54 22                  MOV         DX,word ptr 0x22[SI] 
0A9F    8B 44 24                  MOV         AX,word ptr 0x24[SI] 
0AA2    85 C0                     TEST        AX,AX 
0AA4    75 2A                     JNE         L$97 
0AA6    85 D2                     TEST        DX,DX 
0AA8    75 26                     JNE         L$97 
0AAA                          L$95:
0AAA    8E 5E DE                  MOV         DS,word ptr -0x22[BP] 
0AAD    C6 44 14 02               MOV         byte ptr 0x14[SI],0x02 
0AB1    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
0AB4    C7 47 07 00 00            MOV         word ptr 0x7[BX],0x0000 
0AB9    C7 47 09 00 00            MOV         word ptr 0x9[BX],0x0000 
0ABE    8E 5E 90                  MOV         DS,word ptr -0x70[BP] 
0AC1    8B 5E 92                  MOV         BX,word ptr -0x6e[BP] 
0AC4    83 7F 2A 00               CMP         word ptr 0x2a[BX],0x0000 
0AC8    7E 03                     JLE         L$96 
0ACA    FF 4F 2A                  DEC         word ptr 0x2a[BX] 
0ACD                          L$96:
0ACD    E9 B8 0A                  JMP         L$228 
0AD0                          L$97:
0AD0    31 C9                     XOR         CX,CX 
0AD2    EB 15                     JMP         L$99 
0AD4                          L$98:
0AD4    89 CB                     MOV         BX,CX 
0AD6    D1 E3                     SHL         BX,0x01 
0AD8    D1 E3                     SHL         BX,0x01 
0ADA    C5 44 2A                  LDS         AX,dword ptr 0x2a[SI] 
0ADD    01 C3                     ADD         BX,AX 
0ADF    C7 07 00 00               MOV         word ptr [BX],0x0000 
0AE3    C7 47 02 00 00            MOV         word ptr 0x2[BX],0x0000 
0AE8    41                        INC         CX 
0AE9                          L$99:
0AE9    8E 5E DE                  MOV         DS,word ptr -0x22[BP] 
0AEC    8B 44 18                  MOV         AX,word ptr 0x18[SI] 
0AEF    F7 6C 16                  IMUL        word ptr 0x16[SI] 
0AF2    39 C1                     CMP         CX,AX 
0AF4    7C DE                     JL          L$98 
0AF6    C7 46 B4 00 00            MOV         word ptr -0x4c[BP],0x0000 
0AFB    8B 5C 26                  MOV         BX,word ptr 0x26[SI] 
0AFE    89 5E 94                  MOV         word ptr -0x6c[BP],BX 
0B01    8B 44 28                  MOV         AX,word ptr 0x28[SI] 
0B04    89 46 9E                  MOV         word ptr -0x62[BP],AX 
0B07    EB 18                     JMP         L$101 
0B09                          L$100:
0B09    8E 5E 9E                  MOV         DS,word ptr -0x62[BP] 
0B0C    8B 5E 94                  MOV         BX,word ptr -0x6c[BP] 
0B0F    8B 5F 18                  MOV         BX,word ptr 0x18[BX] 
0B12    8B 7E 94                  MOV         DI,word ptr -0x6c[BP] 
0B15    8B 45 1A                  MOV         AX,word ptr 0x1a[DI] 
0B18    89 5E 94                  MOV         word ptr -0x6c[BP],BX 
0B1B    89 46 9E                  MOV         word ptr -0x62[BP],AX 
0B1E    FF 46 B4                  INC         word ptr -0x4c[BP] 
0B21                          L$101:
0B21    83 7E 9E 00               CMP         word ptr -0x62[BP],0x0000 
0B25    75 06                     JNE         L$102 
0B27    83 7E 94 00               CMP         word ptr -0x6c[BP],0x0000 
0B2B    74 63                     JE          L$107 
0B2D                          L$102:
0B2D    31 C9                     XOR         CX,CX 
0B2F    8E 5E 9E                  MOV         DS,word ptr -0x62[BP] 
0B32    8B 5E 94                  MOV         BX,word ptr -0x6c[BP] 
0B35    8B 5F 1C                  MOV         BX,word ptr 0x1c[BX] 
0B38    8B 7E 94                  MOV         DI,word ptr -0x6c[BP] 
0B3B    8B 45 1E                  MOV         AX,word ptr 0x1e[DI] 
0B3E    89 46 CE                  MOV         word ptr -0x32[BP],AX 
0B41    EB 17                     JMP         L$104 
0B43                          L$103:
0B43    89 4F 16                  MOV         word ptr 0x16[BX],CX 
0B46    8B 46 B4                  MOV         AX,word ptr -0x4c[BP] 
0B49    89 47 18                  MOV         word ptr 0x18[BX],AX 
0B4C    03 4F 1A                  ADD         CX,word ptr 0x1a[BX] 
0B4F    8B 47 20                  MOV         AX,word ptr 0x20[BX] 
0B52    8B 57 22                  MOV         DX,word ptr 0x22[BX] 
0B55    89 C3                     MOV         BX,AX 
0B57    89 56 CE                  MOV         word ptr -0x32[BP],DX 
0B5A                          L$104:
0B5A    83 7E CE 00               CMP         word ptr -0x32[BP],0x0000 
0B5E    75 04                     JNE         L$105 
0B60    85 DB                     TEST        BX,BX 
0B62    74 A5                     JE          L$100 
0B64                          L$105:
0B64    8B 46 B4                  MOV         AX,word ptr -0x4c[BP] 
0B67    8E 5E DE                  MOV         DS,word ptr -0x22[BP] 
0B6A    F7 6C 16                  IMUL        word ptr 0x16[SI] 
0B6D    01 C8                     ADD         AX,CX 
0B6F    D1 E0                     SHL         AX,0x01 
0B71    D1 E0                     SHL         AX,0x01 
0B73    C5 7C 2A                  LDS         DI,dword ptr 0x2a[SI] 
0B76    01 C7                     ADD         DI,AX 
0B78    8B 15                     MOV         DX,word ptr [DI] 
0B7A    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
0B7D    85 C0                     TEST        AX,AX 
0B7F    75 04                     JNE         L$106 
0B81    85 D2                     TEST        DX,DX 
0B83    74 0D                     JE          L$108 
0B85                          L$106:
0B85    8E 5E DE                  MOV         DS,word ptr -0x22[BP] 
0B88    3B 4C 16                  CMP         CX,word ptr 0x16[SI] 
0B8B    7D 05                     JGE         L$108 
0B8D    41                        INC         CX 
0B8E    EB D4                     JMP         L$105 
0B90                          L$107:
0B90    EB 5A                     JMP         L$114 
0B92                          L$108:
0B92    8E 5E DE                  MOV         DS,word ptr -0x22[BP] 
0B95    3B 4C 16                  CMP         CX,word ptr 0x16[SI] 
0B98    75 03                     JNE         L$109 
0B9A    E9 6C FF                  JMP         L$100 
0B9D                          L$109:
0B9D    C7 46 C0 00 00            MOV         word ptr -0x40[BP],0x0000 
0BA2    EB 33                     JMP         L$112 
0BA4                          L$110:
0BA4    8B 46 B4                  MOV         AX,word ptr -0x4c[BP] 
0BA7    03 46 C0                  ADD         AX,word ptr -0x40[BP] 
0BAA    8E 5E DE                  MOV         DS,word ptr -0x22[BP] 
0BAD    F7 6C 16                  IMUL        word ptr 0x16[SI] 
0BB0    01 C8                     ADD         AX,CX 
0BB2    03 46 96                  ADD         AX,word ptr -0x6a[BP] 
0BB5    D1 E0                     SHL         AX,0x01 
0BB7    D1 E0                     SHL         AX,0x01 
0BB9    C5 7C 2A                  LDS         DI,dword ptr 0x2a[SI] 
0BBC    01 C7                     ADD         DI,AX 
0BBE    89 1D                     MOV         word ptr [DI],BX 
0BC0    8B 46 CE                  MOV         AX,word ptr -0x32[BP] 
0BC3    89 45 02                  MOV         word ptr 0x2[DI],AX 
0BC6    FF 46 96                  INC         word ptr -0x6a[BP] 
0BC9                          L$111:
0BC9    8B 46 96                  MOV         AX,word ptr -0x6a[BP] 
0BCC    8E 5E CE                  MOV         DS,word ptr -0x32[BP] 
0BCF    3B 47 1A                  CMP         AX,word ptr 0x1a[BX] 
0BD2    7C D0                     JL          L$110 
0BD4    FF 46 C0                  INC         word ptr -0x40[BP] 
0BD7                          L$112:
0BD7    8B 46 C0                  MOV         AX,word ptr -0x40[BP] 
0BDA    8E 5E CE                  MOV         DS,word ptr -0x32[BP] 
0BDD    3B 47 1C                  CMP         AX,word ptr 0x1c[BX] 
0BE0    7C 03                     JL          L$113 
0BE2    E9 5E FF                  JMP         L$103 
0BE5                          L$113:
0BE5    C7 46 96 00 00            MOV         word ptr -0x6a[BP],0x0000 
0BEA    EB DD                     JMP         L$111 
0BEC                          L$114:
0BEC    31 C0                     XOR         AX,AX 
0BEE    B1 03                     MOV         CL,0x03 
0BF0    EB 1D                     JMP         L$116 
0BF2                          L$115:
0BF2    89 C3                     MOV         BX,AX 
0BF4    D3 E3                     SHL         BX,CL 
0BF6    C5 54 22                  LDS         DX,dword ptr 0x22[SI] 
0BF9    01 D3                     ADD         BX,DX 
0BFB    C7 07 00 00               MOV         word ptr [BX],0x0000 
0BFF    C7 47 02 00 00            MOV         word ptr 0x2[BX],0x0000 
0C04    C7 47 04 00 00            MOV         word ptr 0x4[BX],0x0000 
0C09    C7 47 06 00 00            MOV         word ptr 0x6[BX],0x0000 
0C0E    40                        INC         AX 
0C0F                          L$116:
0C0F    8E 5E DE                  MOV         DS,word ptr -0x22[BP] 
0C12    3B 44 16                  CMP         AX,word ptr 0x16[SI] 
0C15    7C DB                     JL          L$115 
0C17    8B 4C 16                  MOV         CX,word ptr 0x16[SI] 
0C1A    EB 06                     JMP         L$118 
0C1C                          L$117:
0C1C    8E 5E DE                  MOV         DS,word ptr -0x22[BP] 
0C1F    FF 4C 16                  DEC         word ptr 0x16[SI] 
0C22                          L$118:
0C22    49                        DEC         CX 
0C23    85 C9                     TEST        CX,CX 
0C25    7C 60                     JL          L$125 
0C27    30 C0                     XOR         AL,AL 
0C29    8E 5E DE                  MOV         DS,word ptr -0x22[BP] 
0C2C    8B 5C 26                  MOV         BX,word ptr 0x26[SI] 
0C2F    8B 54 28                  MOV         DX,word ptr 0x28[SI] 
0C32    89 56 B0                  MOV         word ptr -0x50[BP],DX 
0C35    EB 0B                     JMP         L$120 
0C37                          L$119:
0C37    8E 5E B0                  MOV         DS,word ptr -0x50[BP] 
0C3A    C5 57 18                  LDS         DX,dword ptr 0x18[BX] 
0C3D    89 D3                     MOV         BX,DX 
0C3F    8C 5E B0                  MOV         word ptr -0x50[BP],DS 
0C42                          L$120:
0C42    83 7E B0 00               CMP         word ptr -0x50[BP],0x0000 
0C46    75 04                     JNE         L$121 
0C48    85 DB                     TEST        BX,BX 
0C4A    74 3D                     JE          L$126 
0C4C                          L$121:
0C4C    84 C0                     TEST        AL,AL 
0C4E    75 39                     JNE         L$126 
0C50    8E 5E B0                  MOV         DS,word ptr -0x50[BP] 
0C53    8B 7F 1C                  MOV         DI,word ptr 0x1c[BX] 
0C56    8B 57 1E                  MOV         DX,word ptr 0x1e[BX] 
0C59    EB 0F                     JMP         L$123 
0C5B                          L$122:
0C5B    8E 5E D0                  MOV         DS,word ptr -0x30[BP] 
0C5E    8B 55 20                  MOV         DX,word ptr 0x20[DI] 
0C61    89 56 E2                  MOV         word ptr -0x1e[BP],DX 
0C64    8B 55 22                  MOV         DX,word ptr 0x22[DI] 
0C67    8B 7E E2                  MOV         DI,word ptr -0x1e[BP] 
0C6A                          L$123:
0C6A    89 56 D0                  MOV         word ptr -0x30[BP],DX 
0C6D    83 7E D0 00               CMP         word ptr -0x30[BP],0x0000 
0C71    75 04                     JNE         L$124 
0C73    85 FF                     TEST        DI,DI 
0C75    74 C0                     JE          L$119 
0C77                          L$124:
0C77    84 C0                     TEST        AL,AL 
0C79    75 BC                     JNE         L$119 
0C7B    8E 5E D0                  MOV         DS,word ptr -0x30[BP] 
0C7E    3B 4D 16                  CMP         CX,word ptr 0x16[DI] 
0C81    75 D8                     JNE         L$122 
0C83    B0 01                     MOV         AL,0x01 
0C85    EB D4                     JMP         L$122 
0C87                          L$125:
0C87    EB 04                     JMP         L$127 
0C89                          L$126:
0C89    84 C0                     TEST        AL,AL 
0C8B    74 8F                     JE          L$117 
0C8D                          L$127:
0C8D    8E 5E 90                  MOV         DS,word ptr -0x70[BP] 
0C90    8B 5E 92                  MOV         BX,word ptr -0x6e[BP] 
0C93    83 C3 2C                  ADD         BX,0x002c 
0C96    C5 3F                     LDS         DI,dword ptr [BX] 
0C98    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
0C9B    2B 05                     SUB         AX,word ptr [DI] 
0C9D    89 46 B2                  MOV         word ptr -0x4e[BP],AX 
0CA0    8E 5E DE                  MOV         DS,word ptr -0x22[BP] 
0CA3    8D 5C 32                  LEA         BX,0x32[SI] 
0CA6    83 3F 00                  CMP         word ptr [BX],0x0000 
0CA9    74 11                     JE          L$128 
0CAB    8B 5C 32                  MOV         BX,word ptr 0x32[SI] 
0CAE    8B 46 92                  MOV         AX,word ptr -0x6e[BP] 
0CB1    8B 56 90                  MOV         DX,word ptr -0x70[BP] 
0CB4    9A 00 00 00 00            CALL        int far Layout::CalculateWidth( ExplicitDimension ) 
0CB9    89 46 B2                  MOV         word ptr -0x4e[BP],AX 
0CBC                          L$128:
0CBC    C7 46 B8 00 00            MOV         word ptr -0x48[BP],0x0000 
0CC1    EB 09                     JMP         L$130 
0CC3                          L$129:
0CC3    FF 46 B8                  INC         word ptr -0x48[BP] 
0CC6    83 7E B8 02               CMP         word ptr -0x48[BP],0x0002 
0CCA    7D 3D                     JGE         L$134 
0CCC                          L$130:
0CCC    8E 5E DE                  MOV         DS,word ptr -0x22[BP] 
0CCF    8B 5C 26                  MOV         BX,word ptr 0x26[SI] 
0CD2    89 5E BA                  MOV         word ptr -0x46[BP],BX 
0CD5    8B 44 28                  MOV         AX,word ptr 0x28[SI] 
0CD8    89 46 BC                  MOV         word ptr -0x44[BP],AX 
0CDB    EB 12                     JMP         L$132 
0CDD                          L$131:
0CDD    C5 5E BA                  LDS         BX,dword ptr -0x46[BP] 
0CE0    8B 5F 18                  MOV         BX,word ptr 0x18[BX] 
0CE3    8B 7E BA                  MOV         DI,word ptr -0x46[BP] 
0CE6    8B 7D 1A                  MOV         DI,word ptr 0x1a[DI] 
0CE9    89 5E BA                  MOV         word ptr -0x46[BP],BX 
0CEC    89 7E BC                  MOV         word ptr -0x44[BP],DI 
0CEF                          L$132:
0CEF    83 7E BC 00               CMP         word ptr -0x44[BP],0x0000 
0CF3    75 06                     JNE         L$133 
0CF5    83 7E BA 00               CMP         word ptr -0x46[BP],0x0000 
0CF9    74 C8                     JE          L$129 
0CFB                          L$133:
0CFB    C5 5E BA                  LDS         BX,dword ptr -0x46[BP] 
0CFE    8B 7F 1C                  MOV         DI,word ptr 0x1c[BX] 
0D01    8B 47 1E                  MOV         AX,word ptr 0x1e[BX] 
0D04    89 46 BE                  MOV         word ptr -0x42[BP],AX 
0D07    EB 11                     JMP         L$136 
0D09                          L$134:
0D09    E9 38 02                  JMP         L$163 
0D0C                          L$135:
0D0C    8E 5E BE                  MOV         DS,word ptr -0x42[BP] 
0D0F    8B 45 20                  MOV         AX,word ptr 0x20[DI] 
0D12    8B 55 22                  MOV         DX,word ptr 0x22[DI] 
0D15    89 C7                     MOV         DI,AX 
0D17    89 56 BE                  MOV         word ptr -0x42[BP],DX 
0D1A                          L$136:
0D1A    83 7E BE 00               CMP         word ptr -0x42[BP],0x0000 
0D1E    75 04                     JNE         L$137 
0D20    85 FF                     TEST        DI,DI 
0D22    74 B9                     JE          L$131 
0D24                          L$137:
0D24    83 7E B8 00               CMP         word ptr -0x48[BP],0x0000 
0D28    75 09                     JNE         L$138 
0D2A    8E 5E BE                  MOV         DS,word ptr -0x42[BP] 
0D2D    83 7D 1A 01               CMP         word ptr 0x1a[DI],0x0001 
0D31    7F D9                     JG          L$135 
0D33                          L$138:
0D33    83 7E B8 01               CMP         word ptr -0x48[BP],0x0001 
0D37    75 09                     JNE         L$139 
0D39    8E 5E BE                  MOV         DS,word ptr -0x42[BP] 
0D3C    83 7D 1A 01               CMP         word ptr 0x1a[DI],0x0001 
0D40    74 CA                     JE          L$135 
0D42                          L$139:
0D42    8E 5E DE                  MOV         DS,word ptr -0x22[BP] 
0D45    8B 44 1C                  MOV         AX,word ptr 0x1c[SI] 
0D48    D1 E0                     SHL         AX,0x01 
0D4A    8E 5E BE                  MOV         DS,word ptr -0x42[BP] 
0D4D    8B 55 07                  MOV         DX,word ptr 0x7[DI] 
0D50    01 C2                     ADD         DX,AX 
0D52    89 56 9A                  MOV         word ptr -0x66[BP],DX 
0D55    31 C0                     XOR         AX,AX 
0D57    89 46 D2                  MOV         word ptr -0x2e[BP],AX 
0D5A    89 46 AA                  MOV         word ptr -0x56[BP],AX 
0D5D    8D 5D 24                  LEA         BX,0x24[DI] 
0D60    83 3F 00                  CMP         word ptr [BX],0x0000 
0D63    74 51                     JE          L$143 
0D65    8D 5D 24                  LEA         BX,0x24[DI] 
0D68    83 3F 00                  CMP         word ptr [BX],0x0000 
0D6B    7D 10                     JGE         L$141 
0D6D    8D 5D 24                  LEA         BX,0x24[DI] 
0D70    8B 07                     MOV         AX,word ptr [BX] 
0D72    85 C0                     TEST        AX,AX 
0D74    7D 02                     JGE         L$140 
0D76    F7 D8                     NEG         AX 
0D78                          L$140:
0D78    89 46 AA                  MOV         word ptr -0x56[BP],AX 
0D7B    EB 39                     JMP         L$143 
0D7D                          L$141:
0D7D    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
0D82    C5 47 10                  LDS         AX,dword ptr 0x10[BX] 
0D85    89 C3                     MOV         BX,AX 
0D87    8B 47 0E                  MOV         AX,word ptr 0xe[BX] 
0D8A    99                        CWD         
0D8B    89 C1                     MOV         CX,AX 
0D8D    89 56 EA                  MOV         word ptr -0x16[BP],DX 
0D90    8E 5E BE                  MOV         DS,word ptr -0x42[BP] 
0D93    8D 5D 24                  LEA         BX,0x24[DI] 
0D96    8B 07                     MOV         AX,word ptr [BX] 
0D98    85 C0                     TEST        AX,AX 
0D9A    7D 02                     JGE         L$142 
0D9C    F7 D8                     NEG         AX 
0D9E                          L$142:
0D9E    99                        CWD         
0D9F    89 CB                     MOV         BX,CX 
0DA1    8B 4E EA                  MOV         CX,word ptr -0x16[BP] 
0DA4    9A 00 00 00 00            CALL        __I4M 
0DA9    BB 64 00                  MOV         BX,0x0064 
0DAC    31 C9                     XOR         CX,CX 
0DAE    9A 00 00 00 00            CALL        __I4D 
0DB3    89 46 D2                  MOV         word ptr -0x2e[BP],AX 
0DB6                          L$143:
0DB6    8B 46 9A                  MOV         AX,word ptr -0x66[BP] 
0DB9    3B 46 B2                  CMP         AX,word ptr -0x4e[BP] 
0DBC    7E 06                     JLE         L$144 
0DBE    8B 46 B2                  MOV         AX,word ptr -0x4e[BP] 
0DC1    89 46 9A                  MOV         word ptr -0x66[BP],AX 
0DC4                          L$144:
0DC4    8B 46 D2                  MOV         AX,word ptr -0x2e[BP] 
0DC7    3B 46 B2                  CMP         AX,word ptr -0x4e[BP] 
0DCA    7E 06                     JLE         L$145 
0DCC    8B 46 B2                  MOV         AX,word ptr -0x4e[BP] 
0DCF    89 46 D2                  MOV         word ptr -0x2e[BP],AX 
0DD2                          L$145:
0DD2    83 7E B8 00               CMP         word ptr -0x48[BP],0x0000 
0DD6    75 63                     JNE         L$150 
0DD8    B1 03                     MOV         CL,0x03 
0DDA    8E 5E BE                  MOV         DS,word ptr -0x42[BP] 
0DDD    8B 45 16                  MOV         AX,word ptr 0x16[DI] 
0DE0    D3 E0                     SHL         AX,CL 
0DE2    8E 5E DE                  MOV         DS,word ptr -0x22[BP] 
0DE5    C5 5C 22                  LDS         BX,dword ptr 0x22[SI] 
0DE8    01 C3                     ADD         BX,AX 
0DEA    8B 07                     MOV         AX,word ptr [BX] 
0DEC    3B 46 9A                  CMP         AX,word ptr -0x66[BP] 
0DEF    7D 05                     JGE         L$146 
0DF1    8B 46 9A                  MOV         AX,word ptr -0x66[BP] 
0DF4    89 07                     MOV         word ptr [BX],AX 
0DF6                          L$146:
0DF6    B1 03                     MOV         CL,0x03 
0DF8    8E 5E BE                  MOV         DS,word ptr -0x42[BP] 
0DFB    8B 45 16                  MOV         AX,word ptr 0x16[DI] 
0DFE    D3 E0                     SHL         AX,CL 
0E00    8E 5E DE                  MOV         DS,word ptr -0x22[BP] 
0E03    C5 5C 22                  LDS         BX,dword ptr 0x22[SI] 
0E06    01 C3                     ADD         BX,AX 
0E08    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
0E0B    3B 46 AA                  CMP         AX,word ptr -0x56[BP] 
0E0E    7D 06                     JGE         L$147 
0E10    8B 46 AA                  MOV         AX,word ptr -0x56[BP] 
0E13    89 47 06                  MOV         word ptr 0x6[BX],AX 
0E16                          L$147:
0E16    B1 03                     MOV         CL,0x03 
0E18    8E 5E BE                  MOV         DS,word ptr -0x42[BP] 
0E1B    8B 5D 16                  MOV         BX,word ptr 0x16[DI] 
0E1E    D3 E3                     SHL         BX,CL 
0E20    8E 5E DE                  MOV         DS,word ptr -0x22[BP] 
0E23    C5 44 22                  LDS         AX,dword ptr 0x22[SI] 
0E26    01 C3                     ADD         BX,AX 
0E28    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
0E2B    3B 46 D2                  CMP         AX,word ptr -0x2e[BP] 
0E2E    7C 03                     JL          L$149 
0E30                          L$148:
0E30    E9 D9 FE                  JMP         L$135 
0E33                          L$149:
0E33    8B 46 D2                  MOV         AX,word ptr -0x2e[BP] 
0E36    89 47 04                  MOV         word ptr 0x4[BX],AX 
0E39    EB F5                     JMP         L$148 
0E3B                          L$150:
0E3B    8E 5E BE                  MOV         DS,word ptr -0x42[BP] 
0E3E    8B 55 1A                  MOV         DX,word ptr 0x1a[DI] 
0E41    4A                        DEC         DX 
0E42    8E 5E DE                  MOV         DS,word ptr -0x22[BP] 
0E45    8B 44 1A                  MOV         AX,word ptr 0x1a[SI] 
0E48    F7 EA                     IMUL        DX 
0E4A    89 46 D4                  MOV         word ptr -0x2c[BP],AX 
0E4D    31 C0                     XOR         AX,AX 
0E4F    89 46 A4                  MOV         word ptr -0x5c[BP],AX 
0E52    89 46 C2                  MOV         word ptr -0x3e[BP],AX 
0E55    B1 03                     MOV         CL,0x03 
0E57    EB 21                     JMP         L$152 
0E59                          L$151:
0E59    8B 5D 16                  MOV         BX,word ptr 0x16[DI] 
0E5C    01 C3                     ADD         BX,AX 
0E5E    D3 E3                     SHL         BX,CL 
0E60    8E 5E DE                  MOV         DS,word ptr -0x22[BP] 
0E63    C5 54 22                  LDS         DX,dword ptr 0x22[SI] 
0E66    01 D3                     ADD         BX,DX 
0E68    8B 17                     MOV         DX,word ptr [BX] 
0E6A    01 56 D4                  ADD         word ptr -0x2c[BP],DX 
0E6D    8B 57 06                  MOV         DX,word ptr 0x6[BX] 
0E70    01 56 A4                  ADD         word ptr -0x5c[BP],DX 
0E73    8B 57 04                  MOV         DX,word ptr 0x4[BX] 
0E76    01 56 C2                  ADD         word ptr -0x3e[BP],DX 
0E79    40                        INC         AX 
0E7A                          L$152:
0E7A    8E 5E BE                  MOV         DS,word ptr -0x42[BP] 
0E7D    3B 45 1A                  CMP         AX,word ptr 0x1a[DI] 
0E80    7C D7                     JL          L$151 
0E82    8B 46 D4                  MOV         AX,word ptr -0x2c[BP] 
0E85    3B 46 9A                  CMP         AX,word ptr -0x66[BP] 
0E88    7D 37                     JGE         L$155 
0E8A    C7 46 9C 00 00            MOV         word ptr -0x64[BP],0x0000 
0E8F    B1 03                     MOV         CL,0x03 
0E91    8E 46 BE                  MOV         ES,word ptr -0x42[BP] 
0E94    EB 20                     JMP         L$154 
0E96                          L$153:
0E96    8B 45 16                  MOV         AX,word ptr 0x16[DI] 
0E99    03 46 9C                  ADD         AX,word ptr -0x64[BP] 
0E9C    D3 E0                     SHL         AX,CL 
0E9E    8E 5E DE                  MOV         DS,word ptr -0x22[BP] 
0EA1    C5 5C 22                  LDS         BX,dword ptr 0x22[SI] 
0EA4    01 C3                     ADD         BX,AX 
0EA6    8B 46 9A                  MOV         AX,word ptr -0x66[BP] 
0EA9    2B 46 D4                  SUB         AX,word ptr -0x2c[BP] 
0EAC    99                        CWD         
0EAD    26 F7 7D 1A               IDIV        word ptr ES:0x1a[DI] 
0EB1    01 07                     ADD         word ptr [BX],AX 
0EB3    FF 46 9C                  INC         word ptr -0x64[BP] 
0EB6                          L$154:
0EB6    8B 46 9C                  MOV         AX,word ptr -0x64[BP] 
0EB9    8E 5E BE                  MOV         DS,word ptr -0x42[BP] 
0EBC    3B 45 1A                  CMP         AX,word ptr 0x1a[DI] 
0EBF    7C D5                     JL          L$153 
0EC1                          L$155:
0EC1    8B 46 A4                  MOV         AX,word ptr -0x5c[BP] 
0EC4    3B 46 AA                  CMP         AX,word ptr -0x56[BP] 
0EC7    7D 37                     JGE         L$158 
0EC9    C7 46 AC 00 00            MOV         word ptr -0x54[BP],0x0000 
0ECE    B1 03                     MOV         CL,0x03 
0ED0    8E 46 BE                  MOV         ES,word ptr -0x42[BP] 
0ED3    EB 20                     JMP         L$157 
0ED5                          L$156:
0ED5    8B 5D 16                  MOV         BX,word ptr 0x16[DI] 
0ED8    01 C3                     ADD         BX,AX 
0EDA    D3 E3                     SHL         BX,CL 
0EDC    8E 5E DE                  MOV         DS,word ptr -0x22[BP] 
0EDF    C5 44 22                  LDS         AX,dword ptr 0x22[SI] 
0EE2    01 C3                     ADD         BX,AX 
0EE4    8B 46 AA                  MOV         AX,word ptr -0x56[BP] 
0EE7    2B 46 A4                  SUB         AX,word ptr -0x5c[BP] 
0EEA    99                        CWD         
0EEB    26 F7 7D 1A               IDIV        word ptr ES:0x1a[DI] 
0EEF    01 47 06                  ADD         word ptr 0x6[BX],AX 
0EF2    FF 46 AC                  INC         word ptr -0x54[BP] 
0EF5                          L$157:
0EF5    8B 46 AC                  MOV         AX,word ptr -0x54[BP] 
0EF8    8E 5E BE                  MOV         DS,word ptr -0x42[BP] 
0EFB    3B 45 1A                  CMP         AX,word ptr 0x1a[DI] 
0EFE    7C D5                     JL          L$156 
0F00                          L$158:
0F00    8B 46 C2                  MOV         AX,word ptr -0x3e[BP] 
0F03    3B 46 D2                  CMP         AX,word ptr -0x2e[BP] 
0F06    7C 03                     JL          L$160 
0F08                          L$159:
0F08    E9 01 FE                  JMP         L$135 
0F0B                          L$160:
0F0B    C7 46 D6 00 00            MOV         word ptr -0x2a[BP],0x0000 
0F10    B1 03                     MOV         CL,0x03 
0F12    8E 46 BE                  MOV         ES,word ptr -0x42[BP] 
0F15    EB 20                     JMP         L$162 
0F17                          L$161:
0F17    8B 5D 16                  MOV         BX,word ptr 0x16[DI] 
0F1A    01 C3                     ADD         BX,AX 
0F1C    D3 E3                     SHL         BX,CL 
0F1E    8E 5E DE                  MOV         DS,word ptr -0x22[BP] 
0F21    C5 54 22                  LDS         DX,dword ptr 0x22[SI] 
0F24    01 D3                     ADD         BX,DX 
0F26    8B 46 D2                  MOV         AX,word ptr -0x2e[BP] 
0F29    2B 46 C2                  SUB         AX,word ptr -0x3e[BP] 
0F2C    99                        CWD         
0F2D    26 F7 7D 1A               IDIV        word ptr ES:0x1a[DI] 
0F31    01 47 04                  ADD         word ptr 0x4[BX],AX 
0F34    FF 46 D6                  INC         word ptr -0x2a[BP] 
0F37                          L$162:
0F37    8B 46 D6                  MOV         AX,word ptr -0x2a[BP] 
0F3A    8E 5E BE                  MOV         DS,word ptr -0x42[BP] 
0F3D    3B 45 1A                  CMP         AX,word ptr 0x1a[DI] 
0F40    7C D5                     JL          L$161 
0F42    EB C4                     JMP         L$159 
0F44                          L$163:
0F44    8E 5E DE                  MOV         DS,word ptr -0x22[BP] 
0F47    C7 44 20 00 00            MOV         word ptr 0x20[SI],0x0000 
0F4C    8B 44 16                  MOV         AX,word ptr 0x16[SI] 
0F4F    40                        INC         AX 
0F50    F7 6C 1A                  IMUL        word ptr 0x1a[SI] 
0F53    89 46 FC                  MOV         word ptr -0x4[BP],AX 
0F56    8D 5C 32                  LEA         BX,0x32[SI] 
0F59    8B 07                     MOV         AX,word ptr [BX] 
0F5B    85 C0                     TEST        AX,AX 
0F5D    75 69                     JNE         L$170 
0F5F    89 46 98                  MOV         word ptr -0x68[BP],AX 
0F62    8E 5E 90                  MOV         DS,word ptr -0x70[BP] 
0F65    8B 7E 92                  MOV         DI,word ptr -0x6e[BP] 
0F68    83 C7 2C                  ADD         DI,0x002c 
0F6B    C5 1D                     LDS         BX,dword ptr [DI] 
0F6D    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
0F70    2B 07                     SUB         AX,word ptr [BX] 
0F72    2B 46 FC                  SUB         AX,word ptr -0x4[BP] 
0F75    89 46 EC                  MOV         word ptr -0x14[BP],AX 
0F78    31 C0                     XOR         AX,AX 
0F7A    EB 20                     JMP         L$166 
0F7C                          L$164:
0F7C    83 7F 06 00               CMP         word ptr 0x6[BX],0x0000 
0F80    74 3B                     JE          L$168 
0F82    C7 47 02 00 00            MOV         word ptr 0x2[BX],0x0000 
0F87                          L$165:
0F87    B1 03                     MOV         CL,0x03 
0F89    89 C3                     MOV         BX,AX 
0F8B    D3 E3                     SHL         BX,CL 
0F8D    8E 5E DE                  MOV         DS,word ptr -0x22[BP] 
0F90    C5 54 22                  LDS         DX,dword ptr 0x22[SI] 
0F93    01 D3                     ADD         BX,DX 
0F95    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
0F98    01 56 98                  ADD         word ptr -0x68[BP],DX 
0F9B    40                        INC         AX 
0F9C                          L$166:
0F9C    8E 5E DE                  MOV         DS,word ptr -0x22[BP] 
0F9F    3B 44 16                  CMP         AX,word ptr 0x16[SI] 
0FA2    7D 1D                     JGE         L$169 
0FA4    B1 03                     MOV         CL,0x03 
0FA6    89 C3                     MOV         BX,AX 
0FA8    D3 E3                     SHL         BX,CL 
0FAA    C5 4C 22                  LDS         CX,dword ptr 0x22[SI] 
0FAD    01 CB                     ADD         BX,CX 
0FAF    83 7F 04 00               CMP         word ptr 0x4[BX],0x0000 
0FB3    74 C7                     JE          L$164 
0FB5    8B 57 04                  MOV         DX,word ptr 0x4[BX] 
0FB8                          L$167:
0FB8    89 57 02                  MOV         word ptr 0x2[BX],DX 
0FBB    EB CA                     JMP         L$165 
0FBD                          L$168:
0FBD    8B 17                     MOV         DX,word ptr [BX] 
0FBF    EB F7                     JMP         L$167 
0FC1                          L$169:
0FC1    C7 46 FA 00 00            MOV         word ptr -0x6[BP],0x0000 
0FC6    EB 06                     JMP         L$172 
0FC8                          L$170:
0FC8    E9 C6 00                  JMP         L$183 
0FCB                          L$171:
0FCB    FF 46 FA                  INC         word ptr -0x6[BP] 
0FCE                          L$172:
0FCE    8E 5E DE                  MOV         DS,word ptr -0x22[BP] 
0FD1    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
0FD4    3B 44 16                  CMP         AX,word ptr 0x16[SI] 
0FD7    7D 09                     JGE         L$173 
0FD9    30 ED                     XOR         CH,CH 
0FDB    C7 46 D8 00 00            MOV         word ptr -0x28[BP],0x0000 
0FE0    EB 44                     JMP         L$177 
0FE2                          L$173:
0FE2    E9 95 00                  JMP         L$182 
0FE5                          L$174:
0FE5    8B 46 98                  MOV         AX,word ptr -0x68[BP] 
0FE8    99                        CWD         
0FE9    89 C3                     MOV         BX,AX 
0FEB    89 D1                     MOV         CX,DX 
0FED    8B 46 E6                  MOV         AX,word ptr -0x1a[BP] 
0FF0    8B 56 DA                  MOV         DX,word ptr -0x26[BP] 
0FF3    9A 00 00 00 00            CALL        __I4M 
0FF8    BB 64 00                  MOV         BX,0x0064 
0FFB    2B 5E E6                  SUB         BX,word ptr -0x1a[BP] 
0FFE    B9 00 00                  MOV         CX,0x0000 
1001    1B 4E DA                  SBB         CX,word ptr -0x26[BP] 
1004    9A 00 00 00 00            CALL        __I4D 
1009                          L$175:
1009    89 45 02                  MOV         word ptr 0x2[DI],AX 
100C    B1 03                     MOV         CL,0x03 
100E    8B 5E D8                  MOV         BX,word ptr -0x28[BP] 
1011    D3 E3                     SHL         BX,CL 
1013    8E 5E DE                  MOV         DS,word ptr -0x22[BP] 
1016    C5 44 22                  LDS         AX,dword ptr 0x22[SI] 
1019    01 C3                     ADD         BX,AX 
101B    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
101E    01 46 98                  ADD         word ptr -0x68[BP],AX 
1021    B5 01                     MOV         CH,0x01 
1023                          L$176:
1023    FF 46 D8                  INC         word ptr -0x28[BP] 
1026                          L$177:
1026    8B 46 D8                  MOV         AX,word ptr -0x28[BP] 
1029    8E 5E DE                  MOV         DS,word ptr -0x22[BP] 
102C    3B 44 16                  CMP         AX,word ptr 0x16[SI] 
102F    7D 42                     JGE         L$181 
1031    B1 03                     MOV         CL,0x03 
1033    89 C3                     MOV         BX,AX 
1035    D3 E3                     SHL         BX,CL 
1037    C5 7C 22                  LDS         DI,dword ptr 0x22[SI] 
103A    01 DF                     ADD         DI,BX 
103C    8B 45 06                  MOV         AX,word ptr 0x6[DI] 
103F    85 C0                     TEST        AX,AX 
1041    74 E0                     JE          L$176 
1043    F7 6E 98                  IMUL        word ptr -0x68[BP] 
1046    99                        CWD         
1047    BB 64 00                  MOV         BX,0x0064 
104A    F7 FB                     IDIV        BX 
104C    3B 45 02                  CMP         AX,word ptr 0x2[DI] 
104F    74 D2                     JE          L$176 
1051    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
1054    29 46 98                  SUB         word ptr -0x68[BP],AX 
1057    8B 45 06                  MOV         AX,word ptr 0x6[DI] 
105A    99                        CWD         
105B    89 46 E6                  MOV         word ptr -0x1a[BP],AX 
105E    89 56 DA                  MOV         word ptr -0x26[BP],DX 
1061    85 D2                     TEST        DX,DX 
1063    7F 09                     JG          L$180 
1065    74 03                     JE          L$179 
1067                          L$178:
1067    E9 7B FF                  JMP         L$174 
106A                          L$179:
106A    39 D8                     CMP         AX,BX 
106C    72 F9                     JB          L$178 
106E                          L$180:
106E    8B 46 98                  MOV         AX,word ptr -0x68[BP] 
1071    EB 96                     JMP         L$175 
1073                          L$181:
1073    84 ED                     TEST        CH,CH 
1075    74 03                     JE          L$182 
1077    E9 51 FF                  JMP         L$171 
107A                          L$182:
107A    8B 46 98                  MOV         AX,word ptr -0x68[BP] 
107D    3B 46 EC                  CMP         AX,word ptr -0x14[BP] 
1080    7F 0F                     JG          L$183 
1082    8E 5E DE                  MOV         DS,word ptr -0x22[BP] 
1085    03 46 FC                  ADD         AX,word ptr -0x4[BP] 
1088    89 44 20                  MOV         word ptr 0x20[SI],AX 
108B    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
108E    89 47 07                  MOV         word ptr 0x7[BX],AX 
1091                          L$183:
1091    8E 5E DE                  MOV         DS,word ptr -0x22[BP] 
1094    8D 5C 32                  LEA         BX,0x32[SI] 
1097    83 3F 00                  CMP         word ptr [BX],0x0000 
109A    75 06                     JNE         L$184 
109C    83 7C 20 00               CMP         word ptr 0x20[SI],0x0000 
10A0    75 6C                     JNE         L$188 
10A2                          L$184:
10A2    8E 5E DE                  MOV         DS,word ptr -0x22[BP] 
10A5    8D 5C 32                  LEA         BX,0x32[SI] 
10A8    83 3F 00                  CMP         word ptr [BX],0x0000 
10AB    74 10                     JE          L$185 
10AD    8B 5C 32                  MOV         BX,word ptr 0x32[SI] 
10B0    8B 46 92                  MOV         AX,word ptr -0x6e[BP] 
10B3    8B 56 90                  MOV         DX,word ptr -0x70[BP] 
10B6    9A 00 00 00 00            CALL        int far Layout::CalculateWidth( ExplicitDimension ) 
10BB    EB 10                     JMP         L$186 
10BD                          L$185:
10BD    8E 5E 90                  MOV         DS,word ptr -0x70[BP] 
10C0    8B 7E 92                  MOV         DI,word ptr -0x6e[BP] 
10C3    83 C7 2C                  ADD         DI,0x002c 
10C6    C5 1D                     LDS         BX,dword ptr [DI] 
10C8    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
10CB    2B 07                     SUB         AX,word ptr [BX] 
10CD                          L$186:
10CD    8E 5E DE                  MOV         DS,word ptr -0x22[BP] 
10D0    89 44 20                  MOV         word ptr 0x20[SI],AX 
10D3    8E 5E DE                  MOV         DS,word ptr -0x22[BP] 
10D6    8B 44 20                  MOV         AX,word ptr 0x20[SI] 
10D9    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
10DC    89 47 07                  MOV         word ptr 0x7[BX],AX 
10DF    2B 46 FC                  SUB         AX,word ptr -0x4[BP] 
10E2    89 46 A0                  MOV         word ptr -0x60[BP],AX 
10E5    89 46 A2                  MOV         word ptr -0x5e[BP],AX 
10E8    31 C0                     XOR         AX,AX 
10EA    89 46 DC                  MOV         word ptr -0x24[BP],AX 
10ED    89 46 A6                  MOV         word ptr -0x5a[BP],AX 
10F0    8E 5E DE                  MOV         DS,word ptr -0x22[BP] 
10F3    8B 44 16                  MOV         AX,word ptr 0x16[SI] 
10F6    85 C0                     TEST        AX,AX 
10F8    74 0A                     JE          L$187 
10FA    89 C3                     MOV         BX,AX 
10FC    D1 E3                     SHL         BX,0x01 
10FE    8B 44 20                  MOV         AX,word ptr 0x20[SI] 
1101    99                        CWD         
1102    F7 FB                     IDIV        BX 
1104                          L$187:
1104    89 46 F0                  MOV         word ptr -0x10[BP],AX 
1107    C7 46 A8 00 00            MOV         word ptr -0x58[BP],0x0000 
110C    EB 06                     JMP         L$190 
110E                          L$188:
110E    E9 A8 01                  JMP         L$206 
1111                          L$189:
1111    FF 46 A8                  INC         word ptr -0x58[BP] 
1114                          L$190:
1114    8B 46 A8                  MOV         AX,word ptr -0x58[BP] 
1117    8E 5E DE                  MOV         DS,word ptr -0x22[BP] 
111A    3B 44 16                  CMP         AX,word ptr 0x16[SI] 
111D    7D 5C                     JGE         L$193 
111F    B1 03                     MOV         CL,0x03 
1121    89 C3                     MOV         BX,AX 
1123    D3 E3                     SHL         BX,CL 
1125    C5 44 22                  LDS         AX,dword ptr 0x22[SI] 
1128    01 C3                     ADD         BX,AX 
112A    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
112D    85 C0                     TEST        AX,AX 
112F    74 03                     JE          L$191 
1131    89 47 02                  MOV         word ptr 0x2[BX],AX 
1134                          L$191:
1134    B1 03                     MOV         CL,0x03 
1136    8B 5E A8                  MOV         BX,word ptr -0x58[BP] 
1139    D3 E3                     SHL         BX,CL 
113B    8E 5E DE                  MOV         DS,word ptr -0x22[BP] 
113E    C5 7C 22                  LDS         DI,dword ptr 0x22[SI] 
1141    01 DF                     ADD         DI,BX 
1143    8B 45 06                  MOV         AX,word ptr 0x6[DI] 
1146    85 C0                     TEST        AX,AX 
1148    74 16                     JE          L$192 
114A    F7 6E A0                  IMUL        word ptr -0x60[BP] 
114D    99                        CWD         
114E    BB 64 00                  MOV         BX,0x0064 
1151    31 C9                     XOR         CX,CX 
1153    9A 00 00 00 00            CALL        __I4D 
1158    3B 45 02                  CMP         AX,word ptr 0x2[DI] 
115B    7E 03                     JLE         L$192 
115D    89 45 02                  MOV         word ptr 0x2[DI],AX 
1160                          L$192:
1160    B1 03                     MOV         CL,0x03 
1162    8B 5E A8                  MOV         BX,word ptr -0x58[BP] 
1165    D3 E3                     SHL         BX,CL 
1167    8E 5E DE                  MOV         DS,word ptr -0x22[BP] 
116A    C5 44 22                  LDS         AX,dword ptr 0x22[SI] 
116D    01 C3                     ADD         BX,AX 
116F    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
1172    85 C0                     TEST        AX,AX 
1174    74 07                     JE          L$194 
1176    29 46 A2                  SUB         word ptr -0x5e[BP],AX 
1179    EB 96                     JMP         L$189 
117B                          L$193:
117B    EB 11                     JMP         L$195 
117D                          L$194:
117D    8B 07                     MOV         AX,word ptr [BX] 
117F    01 46 DC                  ADD         word ptr -0x24[BP],AX 
1182    85 C0                     TEST        AX,AX 
1184    74 8B                     JE          L$189 
1186    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
1189    01 46 A6                  ADD         word ptr -0x5a[BP],AX 
118C    EB 83                     JMP         L$189 
118E                          L$195:
118E    C7 46 C4 00 00            MOV         word ptr -0x3c[BP],0x0000 
1193    8B 46 A2                  MOV         AX,word ptr -0x5e[BP] 
1196    3B 46 A6                  CMP         AX,word ptr -0x5a[BP] 
1199    7D 59                     JGE         L$199 
119B    8B 46 A0                  MOV         AX,word ptr -0x60[BP] 
119E    2B 46 A6                  SUB         AX,word ptr -0x5a[BP] 
11A1    89 46 EE                  MOV         word ptr -0x12[BP],AX 
11A4    8B 46 A0                  MOV         AX,word ptr -0x60[BP] 
11A7    2B 46 A2                  SUB         AX,word ptr -0x5e[BP] 
11AA    89 46 E8                  MOV         word ptr -0x18[BP],AX 
11AD    C7 46 AE 00 00            MOV         word ptr -0x52[BP],0x0000 
11B2    EB 18                     JMP         L$197 
11B4                          L$196:
11B4    B1 03                     MOV         CL,0x03 
11B6    8B 5E AE                  MOV         BX,word ptr -0x52[BP] 
11B9    D3 E3                     SHL         BX,CL 
11BB    8E 5E DE                  MOV         DS,word ptr -0x22[BP] 
11BE    C5 54 22                  LDS         DX,dword ptr 0x22[SI] 
11C1    01 D3                     ADD         BX,DX 
11C3    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
11C6    01 46 C4                  ADD         word ptr -0x3c[BP],AX 
11C9    FF 46 AE                  INC         word ptr -0x52[BP] 
11CC                          L$197:
11CC    8B 46 AE                  MOV         AX,word ptr -0x52[BP] 
11CF    8E 5E DE                  MOV         DS,word ptr -0x22[BP] 
11D2    3B 44 16                  CMP         AX,word ptr 0x16[SI] 
11D5    7D 4E                     JGE         L$202 
11D7    B1 03                     MOV         CL,0x03 
11D9    D3 E0                     SHL         AX,CL 
11DB    C5 7C 22                  LDS         DI,dword ptr 0x22[SI] 
11DE    01 C7                     ADD         DI,AX 
11E0    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
11E3    85 C0                     TEST        AX,AX 
11E5    75 0F                     JNE         L$200 
11E7    83 3D 00                  CMP         word ptr [DI],0x0000 
11EA    74 C8                     JE          L$196 
11EC    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
11EF                          L$198:
11EF    89 45 02                  MOV         word ptr 0x2[DI],AX 
11F2    EB C0                     JMP         L$196 
11F4                          L$199:
11F4    EB 2B                     JMP         L$201 
11F6                          L$200:
11F6    99                        CWD         
11F7    89 C3                     MOV         BX,AX 
11F9    89 D1                     MOV         CX,DX 
11FB    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
11FE    99                        CWD         
11FF    9A 00 00 00 00            CALL        __I4M 
1204    89 C3                     MOV         BX,AX 
1206    89 56 E0                  MOV         word ptr -0x20[BP],DX 
1209    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
120C    99                        CWD         
120D    89 46 E2                  MOV         word ptr -0x1e[BP],AX 
1210    89 D1                     MOV         CX,DX 
1212    89 D8                     MOV         AX,BX 
1214    8B 56 E0                  MOV         DX,word ptr -0x20[BP] 
1217    8B 5E E2                  MOV         BX,word ptr -0x1e[BP] 
121A    9A 00 00 00 00            CALL        __I4D 
121F    EB CE                     JMP         L$198 
1221                          L$201:
1221    31 FF                     XOR         DI,DI 
1223    EB 17                     JMP         L$204 
1225                          L$202:
1225    EB 6C                     JMP         L$205 
1227                          L$203:
1227    B1 03                     MOV         CL,0x03 
1229    89 FB                     MOV         BX,DI 
122B    D3 E3                     SHL         BX,CL 
122D    8E 5E DE                  MOV         DS,word ptr -0x22[BP] 
1230    C5 54 22                  LDS         DX,dword ptr 0x22[SI] 
1233    01 D3                     ADD         BX,DX 
1235    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
1238    01 46 C4                  ADD         word ptr -0x3c[BP],AX 
123B    47                        INC         DI 
123C                          L$204:
123C    8E 5E DE                  MOV         DS,word ptr -0x22[BP] 
123F    3B 7C 16                  CMP         DI,word ptr 0x16[SI] 
1242    7D 4F                     JGE         L$205 
1244    B1 03                     MOV         CL,0x03 
1246    89 F8                     MOV         AX,DI 
1248    D3 E0                     SHL         AX,CL 
124A    C5 54 22                  LDS         DX,dword ptr 0x22[SI] 
124D    01 C2                     ADD         DX,AX 
124F    89 56 F2                  MOV         word ptr -0xe[BP],DX 
1252    89 D3                     MOV         BX,DX 
1254    83 7F 02 00               CMP         word ptr 0x2[BX],0x0000 
1258    75 CD                     JNE         L$203 
125A    83 7E DC 00               CMP         word ptr -0x24[BP],0x0000 
125E    74 C7                     JE          L$203 
1260    8B 07                     MOV         AX,word ptr [BX] 
1262    99                        CWD         
1263    89 C3                     MOV         BX,AX 
1265    89 D1                     MOV         CX,DX 
1267    8B 46 A2                  MOV         AX,word ptr -0x5e[BP] 
126A    99                        CWD         
126B    9A 00 00 00 00            CALL        __I4M 
1270    89 C1                     MOV         CX,AX 
1272    89 56 E2                  MOV         word ptr -0x1e[BP],DX 
1275    8B 46 DC                  MOV         AX,word ptr -0x24[BP] 
1278    99                        CWD         
1279    89 C3                     MOV         BX,AX 
127B    89 56 E0                  MOV         word ptr -0x20[BP],DX 
127E    89 C8                     MOV         AX,CX 
1280    8B 56 E2                  MOV         DX,word ptr -0x1e[BP] 
1283    8B 4E E0                  MOV         CX,word ptr -0x20[BP] 
1286    9A 00 00 00 00            CALL        __I4D 
128B    8B 5E F2                  MOV         BX,word ptr -0xe[BP] 
128E    89 47 02                  MOV         word ptr 0x2[BX],AX 
1291    EB 94                     JMP         L$203 
1293                          L$205:
1293    8B 46 C4                  MOV         AX,word ptr -0x3c[BP] 
1296    3B 46 A0                  CMP         AX,word ptr -0x60[BP] 
1299    7D 1E                     JGE         L$206 
129B    8E 5E DE                  MOV         DS,word ptr -0x22[BP] 
129E    8B 44 16                  MOV         AX,word ptr 0x16[SI] 
12A1    85 C0                     TEST        AX,AX 
12A3    7E 14                     JLE         L$206 
12A5    89 C3                     MOV         BX,AX 
12A7    B1 03                     MOV         CL,0x03 
12A9    D3 E3                     SHL         BX,CL 
12AB    C5 54 22                  LDS         DX,dword ptr 0x22[SI] 
12AE    01 D3                     ADD         BX,DX 
12B0    8B 46 A0                  MOV         AX,word ptr -0x60[BP] 
12B3    2B 46 C4                  SUB         AX,word ptr -0x3c[BP] 
12B6    01 47 FA                  ADD         word ptr -0x6[BX],AX 
12B9                          L$206:
12B9    8B 46 90                  MOV         AX,word ptr -0x70[BP] 
12BC    89 46 E4                  MOV         word ptr -0x1c[BP],AX 
12BF    8B 5E 92                  MOV         BX,word ptr -0x6e[BP] 
12C2    83 C3 14                  ADD         BX,0x0014 
12C5    8E D8                     MOV         DS,AX 
12C7    C5 0F                     LDS         CX,dword ptr [BX] 
12C9    89 CF                     MOV         DI,CX 
12CB    8B 55 04                  MOV         DX,word ptr 0x4[DI] 
12CE    8B 45 06                  MOV         AX,word ptr 0x6[DI] 
12D1    85 C0                     TEST        AX,AX 
12D3    75 04                     JNE         L$207 
12D5    85 D2                     TEST        DX,DX 
12D7    74 29                     JE          L$208 
12D9                          L$207:
12D9    89 56 E0                  MOV         word ptr -0x20[BP],DX 
12DC    8E C0                     MOV         ES,AX 
12DE    8B 05                     MOV         AX,word ptr [DI] 
12E0    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
12E3    8B 7E E0                  MOV         DI,word ptr -0x20[BP] 
12E6    26 89 05                  MOV         word ptr ES:[DI],AX 
12E9    26 89 55 02               MOV         word ptr ES:0x2[DI],DX 
12ED    8E 5E E4                  MOV         DS,word ptr -0x1c[BP] 
12F0    C5 3F                     LDS         DI,dword ptr [BX] 
12F2    8B 45 04                  MOV         AX,word ptr 0x4[DI] 
12F5    8B 55 06                  MOV         DX,word ptr 0x6[DI] 
12F8    8E 5E E4                  MOV         DS,word ptr -0x1c[BP] 
12FB    89 07                     MOV         word ptr [BX],AX 
12FD    89 57 02                  MOV         word ptr 0x2[BX],DX 
1300    EB 62                     JMP         L$210 
1302                          L$208:
1302    8E 5E E4                  MOV         DS,word ptr -0x1c[BP] 
1305    8B 47 10                  MOV         AX,word ptr 0x10[BX] 
1308    8B 57 12                  MOV         DX,word ptr 0x12[BX] 
130B    9A 00 00 00 00            CALL        Stack<Coord far >::Entry far * far Allocator::Alloc<Stack<Coord far >::Entry far >() 
1310    89 C1                     MOV         CX,AX 
1312    89 56 C6                  MOV         word ptr -0x3a[BP],DX 
1315    85 D2                     TEST        DX,DX 
1317    75 04                     JNE         L$209 
1319    85 C0                     TEST        AX,AX 
131B    74 47                     JE          L$210 
131D                          L$209:
131D    8E 5E E4                  MOV         DS,word ptr -0x1c[BP] 
1320    C5 3F                     LDS         DI,dword ptr [BX] 
1322    89 45 04                  MOV         word ptr 0x4[DI],AX 
1325    89 55 06                  MOV         word ptr 0x6[DI],DX 
1328    8E 5E E4                  MOV         DS,word ptr -0x1c[BP] 
132B    8B 07                     MOV         AX,word ptr [BX] 
132D    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
1330    8E 5E C6                  MOV         DS,word ptr -0x3a[BP] 
1333    89 CF                     MOV         DI,CX 
1335    89 45 08                  MOV         word ptr 0x8[DI],AX 
1338    89 55 0A                  MOV         word ptr 0xa[DI],DX 
133B    C7 45 04 00 00            MOV         word ptr 0x4[DI],0x0000 
1340    C7 45 06 00 00            MOV         word ptr 0x6[DI],0x0000 
1345    8E 5E E4                  MOV         DS,word ptr -0x1c[BP] 
1348    C5 3F                     LDS         DI,dword ptr [BX] 
134A    8B 05                     MOV         AX,word ptr [DI] 
134C    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
134F    8E 5E C6                  MOV         DS,word ptr -0x3a[BP] 
1352    89 CF                     MOV         DI,CX 
1354    89 05                     MOV         word ptr [DI],AX 
1356    89 55 02                  MOV         word ptr 0x2[DI],DX 
1359    8E 5E E4                  MOV         DS,word ptr -0x1c[BP] 
135C    89 0F                     MOV         word ptr [BX],CX 
135E    8B 46 C6                  MOV         AX,word ptr -0x3a[BP] 
1361    89 47 02                  MOV         word ptr 0x2[BX],AX 
1364                          L$210:
1364    8B 46 90                  MOV         AX,word ptr -0x70[BP] 
1367    89 46 C8                  MOV         word ptr -0x38[BP],AX 
136A    8B 5E 92                  MOV         BX,word ptr -0x6e[BP] 
136D    83 C3 2C                  ADD         BX,0x002c 
1370    8E D8                     MOV         DS,AX 
1372    C5 0F                     LDS         CX,dword ptr [BX] 
1374    89 CF                     MOV         DI,CX 
1376    8B 55 04                  MOV         DX,word ptr 0x4[DI] 
1379    8B 45 06                  MOV         AX,word ptr 0x6[DI] 
137C    85 C0                     TEST        AX,AX 
137E    75 04                     JNE         L$211 
1380    85 D2                     TEST        DX,DX 
1382    74 29                     JE          L$212 
1384                          L$211:
1384    89 56 E0                  MOV         word ptr -0x20[BP],DX 
1387    8E C0                     MOV         ES,AX 
1389    8B 05                     MOV         AX,word ptr [DI] 
138B    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
138E    8B 7E E0                  MOV         DI,word ptr -0x20[BP] 
1391    26 89 05                  MOV         word ptr ES:[DI],AX 
1394    26 89 55 02               MOV         word ptr ES:0x2[DI],DX 
1398    8E 5E C8                  MOV         DS,word ptr -0x38[BP] 
139B    C5 3F                     LDS         DI,dword ptr [BX] 
139D    8B 45 04                  MOV         AX,word ptr 0x4[DI] 
13A0    8B 55 06                  MOV         DX,word ptr 0x6[DI] 
13A3    8E 5E C8                  MOV         DS,word ptr -0x38[BP] 
13A6    89 07                     MOV         word ptr [BX],AX 
13A8    89 57 02                  MOV         word ptr 0x2[BX],DX 
13AB    EB 62                     JMP         L$214 
13AD                          L$212:
13AD    8E 5E C8                  MOV         DS,word ptr -0x38[BP] 
13B0    8B 47 10                  MOV         AX,word ptr 0x10[BX] 
13B3    8B 57 12                  MOV         DX,word ptr 0x12[BX] 
13B6    9A 00 00 00 00            CALL        Stack<LayoutParams far >::Entry far * far Allocator::Alloc<Stack<LayoutParams far >::Entry far >() 
13BB    89 C1                     MOV         CX,AX 
13BD    89 56 CA                  MOV         word ptr -0x36[BP],DX 
13C0    85 D2                     TEST        DX,DX 
13C2    75 04                     JNE         L$213 
13C4    85 C0                     TEST        AX,AX 
13C6    74 47                     JE          L$214 
13C8                          L$213:
13C8    8E 5E C8                  MOV         DS,word ptr -0x38[BP] 
13CB    C5 3F                     LDS         DI,dword ptr [BX] 
13CD    89 45 04                  MOV         word ptr 0x4[DI],AX 
13D0    89 55 06                  MOV         word ptr 0x6[DI],DX 
13D3    8E 5E C8                  MOV         DS,word ptr -0x38[BP] 
13D6    8B 07                     MOV         AX,word ptr [BX] 
13D8    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
13DB    8E 5E CA                  MOV         DS,word ptr -0x36[BP] 
13DE    89 CF                     MOV         DI,CX 
13E0    89 45 08                  MOV         word ptr 0x8[DI],AX 
13E3    89 55 0A                  MOV         word ptr 0xa[DI],DX 
13E6    C7 45 04 00 00            MOV         word ptr 0x4[DI],0x0000 
13EB    C7 45 06 00 00            MOV         word ptr 0x6[DI],0x0000 
13F0    8E 5E C8                  MOV         DS,word ptr -0x38[BP] 
13F3    C5 3F                     LDS         DI,dword ptr [BX] 
13F5    8B 05                     MOV         AX,word ptr [DI] 
13F7    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
13FA    8E 5E CA                  MOV         DS,word ptr -0x36[BP] 
13FD    89 CF                     MOV         DI,CX 
13FF    89 05                     MOV         word ptr [DI],AX 
1401    89 55 02                  MOV         word ptr 0x2[DI],DX 
1404    8E 5E C8                  MOV         DS,word ptr -0x38[BP] 
1407    89 0F                     MOV         word ptr [BX],CX 
1409    8B 46 CA                  MOV         AX,word ptr -0x36[BP] 
140C    89 47 02                  MOV         word ptr 0x2[BX],AX 
140F                          L$214:
140F    8E 5E 90                  MOV         DS,word ptr -0x70[BP] 
1412    8B 5E 92                  MOV         BX,word ptr -0x6e[BP] 
1415    83 C3 2C                  ADD         BX,0x002c 
1418    C4 3F                     LES         DI,dword ptr [BX] 
141A    8B 5E 92                  MOV         BX,word ptr -0x6e[BP] 
141D    83 C3 14                  ADD         BX,0x0014 
1420    C5 07                     LDS         AX,dword ptr [BX] 
1422    26 8B 5D 02               MOV         BX,word ptr ES:0x2[DI] 
1426    89 C7                     MOV         DI,AX 
1428    2B 1D                     SUB         BX,word ptr [DI] 
142A    8E 5E DE                  MOV         DS,word ptr -0x22[BP] 
142D    3B 5C 20                  CMP         BX,word ptr 0x20[SI] 
1430    7E 31                     JLE         L$215 
1432    C7 46 CC 00 00            MOV         word ptr -0x34[BP],0x0000 
1437    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
143A    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
143D    9A 00 00 00 00            CALL        ElementStyle const far & far Node::GetStyle() 
1442    89 C7                     MOV         DI,AX 
1444    8E DA                     MOV         DS,DX 
1446    8A 45 03                  MOV         AL,byte ptr 0x3[DI] 
1449    34 80                     XOR         AL,0x80 
144B    04 80                     ADD         AL,0x80 
144D    3C 01                     CMP         AL,0x01 
144F    75 14                     JNE         L$216 
1451    8E 5E DE                  MOV         DS,word ptr -0x22[BP] 
1454    89 D8                     MOV         AX,BX 
1456    2B 44 20                  SUB         AX,word ptr 0x20[SI] 
1459    99                        CWD         
145A    2B C2                     SUB         AX,DX 
145C    D1 F8                     SAR         AX,0x01 
145E    89 46 CC                  MOV         word ptr -0x34[BP],AX 
1461    EB 25                     JMP         L$217 
1463                          L$215:
1463    EB 52                     JMP         L$218 
1465                          L$216:
1465    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
1468    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
146B    9A 00 00 00 00            CALL        ElementStyle const far & far Node::GetStyle() 
1470    89 C7                     MOV         DI,AX 
1472    8E DA                     MOV         DS,DX 
1474    8A 45 03                  MOV         AL,byte ptr 0x3[DI] 
1477    34 80                     XOR         AL,0x80 
1479    04 80                     ADD         AL,0x80 
147B    3C 02                     CMP         AL,0x02 
147D    75 09                     JNE         L$217 
147F    8E 5E DE                  MOV         DS,word ptr -0x22[BP] 
1482    2B 5C 20                  SUB         BX,word ptr 0x20[SI] 
1485    89 5E CC                  MOV         word ptr -0x34[BP],BX 
1488                          L$217:
1488    8B 46 CC                  MOV         AX,word ptr -0x34[BP] 
148B    85 C0                     TEST        AX,AX 
148D    74 28                     JE          L$218 
148F    31 C9                     XOR         CX,CX 
1491    89 C3                     MOV         BX,AX 
1493    8B 46 92                  MOV         AX,word ptr -0x6e[BP] 
1496    8B 56 90                  MOV         DX,word ptr -0x70[BP] 
1499    9A 00 00 00 00            CALL        void far Layout::PadHorizontal( int, int ) 
149E    8E 5E 90                  MOV         DS,word ptr -0x70[BP] 
14A1    8B 5E 92                  MOV         BX,word ptr -0x6e[BP] 
14A4    83 C3 14                  ADD         BX,0x0014 
14A7    C5 3F                     LDS         DI,dword ptr [BX] 
14A9    8B 05                     MOV         AX,word ptr [DI] 
14AB    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
14AE    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
14B1    89 47 03                  MOV         word ptr 0x3[BX],AX 
14B4    89 57 05                  MOV         word ptr 0x5[BX],DX 
14B7                          L$218:
14B7    8E 5E DE                  MOV         DS,word ptr -0x22[BP] 
14BA    C6 44 14 01               MOV         byte ptr 0x14[SI],0x01 
14BE    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
14C1    8B 4E 0C                  MOV         CX,word ptr 0xc[BP] 
14C4    8B 46 92                  MOV         AX,word ptr -0x6e[BP] 
14C7    8B 56 90                  MOV         DX,word ptr -0x70[BP] 
14CA    9A 00 00 00 00            CALL        void far Layout::RecalculateLayoutForNode( Node far * ) 
14CF    8E 5E 90                  MOV         DS,word ptr -0x70[BP] 
14D2    8B 7E 92                  MOV         DI,word ptr -0x6e[BP] 
14D5    83 C7 2C                  ADD         DI,0x002c 
14D8    C4 1D                     LES         BX,dword ptr [DI] 
14DA    26 8B 57 08               MOV         DX,word ptr ES:0x8[BX] 
14DE    26 8B 47 0A               MOV         AX,word ptr ES:0xa[BX] 
14E2    85 C0                     TEST        AX,AX 
14E4    75 04                     JNE         L$219 
14E6    85 D2                     TEST        DX,DX 
14E8    74 0B                     JE          L$220 
14EA                          L$219:
14EA    89 D0                     MOV         AX,DX 
14EC    26 8B 57 0A               MOV         DX,word ptr ES:0xa[BX] 
14F0    89 05                     MOV         word ptr [DI],AX 
14F2    89 55 02                  MOV         word ptr 0x2[DI],DX 
14F5                          L$220:
14F5    8E 5E 90                  MOV         DS,word ptr -0x70[BP] 
14F8    8B 5E 92                  MOV         BX,word ptr -0x6e[BP] 
14FB    83 C3 14                  ADD         BX,0x0014 
14FE    C4 3F                     LES         DI,dword ptr [BX] 
1500    26 8B 55 08               MOV         DX,word ptr ES:0x8[DI] 
1504    26 8B 45 0A               MOV         AX,word ptr ES:0xa[DI] 
1508    85 C0                     TEST        AX,AX 
150A    75 04                     JNE         L$221 
150C    85 D2                     TEST        DX,DX 
150E    74 0B                     JE          L$222 
1510                          L$221:
1510    89 D0                     MOV         AX,DX 
1512    26 8B 55 0A               MOV         DX,word ptr ES:0xa[DI] 
1516    89 07                     MOV         word ptr [BX],AX 
1518    89 57 02                  MOV         word ptr 0x2[BX],DX 
151B                          L$222:
151B    8E 5E DE                  MOV         DS,word ptr -0x22[BP] 
151E    C6 44 14 02               MOV         byte ptr 0x14[SI],0x02 
1522                          L$223:
1522    8E 5E DE                  MOV         DS,word ptr -0x22[BP] 
1525    8B 5C 26                  MOV         BX,word ptr 0x26[SI] 
1528    8B 4C 28                  MOV         CX,word ptr 0x28[SI] 
152B    8B 7E 0A                  MOV         DI,word ptr 0xa[BP] 
152E    EB 0A                     JMP         L$225 
1530                          L$224:
1530    8E D9                     MOV         DS,CX 
1532    8B 57 18                  MOV         DX,word ptr 0x18[BX] 
1535    8B 4F 1A                  MOV         CX,word ptr 0x1a[BX] 
1538    89 D3                     MOV         BX,DX 
153A                          L$225:
153A    85 C9                     TEST        CX,CX 
153C    75 04                     JNE         L$226 
153E    85 DB                     TEST        BX,BX 
1540    74 2C                     JE          L$227 
1542                          L$226:
1542    8E D9                     MOV         DS,CX 
1544    8B 47 18                  MOV         AX,word ptr 0x18[BX] 
1547    8B 57 1A                  MOV         DX,word ptr 0x1a[BX] 
154A    85 D2                     TEST        DX,DX 
154C    75 E2                     JNE         L$224 
154E    85 C0                     TEST        AX,AX 
1550    75 DE                     JNE         L$224 
1552    8B 57 05                  MOV         DX,word ptr 0x5[BX] 
1555    03 57 09                  ADD         DX,word ptr 0x9[BX] 
1558    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
155B    2B 55 05                  SUB         DX,word ptr 0x5[DI] 
155E    8E 5E DE                  MOV         DS,word ptr -0x22[BP] 
1561    8B 44 1A                  MOV         AX,word ptr 0x1a[SI] 
1564    01 C2                     ADD         DX,AX 
1566    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
1569    89 55 09                  MOV         word ptr 0x9[DI],DX 
156C    EB C2                     JMP         L$224 
156E                          L$227:
156E    8E 5E 90                  MOV         DS,word ptr -0x70[BP] 
1571    8B 5E 92                  MOV         BX,word ptr -0x6e[BP] 
1574    FF 4F 2A                  DEC         word ptr 0x2a[BX] 
1577    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
157A    8B 5F 09                  MOV         BX,word ptr 0x9[BX] 
157D    8B 46 92                  MOV         AX,word ptr -0x6e[BP] 
1580    8B 56 90                  MOV         DX,word ptr -0x70[BP] 
1583    9A 00 00 00 00            CALL        void far Layout::PadVertical( int ) 
1588                          L$228:
1588    8B 46 92                  MOV         AX,word ptr -0x6e[BP] 
158B    8B 56 90                  MOV         DX,word ptr -0x70[BP] 
158E    9A 00 00 00 00            CALL        void far Layout::BreakNewLine() 
1593    E9 38 EC                  JMP         L$9 

Routine Size: 4604 bytes,    Routine Base: Table_TEXT + 039A

1596                          TableRowNode::Data far * far TableRowNode::Construct( Allocator far & ):
1596    EA 00 00 00 00            JMP         TableRowNode::Data far * far Allocator::Alloc<TableRowNode::Data far >() 

Routine Size: 5 bytes,    Routine Base: Table_TEXT + 1596

159B                          void far TableRowNode::BeginLayoutContext( Layout far &, Node far * ):
159B    56                        PUSH        SI 
159C    57                        PUSH        DI 
159D    55                        PUSH        BP 
159E    89 E5                     MOV         BP,SP 
15A0    83 EC 08                  SUB         SP,0x0008 
15A3    53                        PUSH        BX 
15A4    8B 76 0A                  MOV         SI,word ptr 0xa[BP] 
15A7    89 76 F8                  MOV         word ptr -0x8[BP],SI 
15AA    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
15AD    89 46 FA                  MOV         word ptr -0x6[BP],AX 
15B0    89 D8                     MOV         AX,BX 
15B2    89 CA                     MOV         DX,CX 
15B4    9A 00 00 00 00            CALL        void far Layout::BreakNewLine() 
15B9    BB 0D 00                  MOV         BX,0x000d 
15BC    89 F0                     MOV         AX,SI 
15BE    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
15C1    9A 00 00 00 00            CALL        TableNode::Data far * far Node::FindParentDataOfType<TableNode::Data far >( Node::Type ) 
15C6    89 C3                     MOV         BX,AX 
15C8    89 C7                     MOV         DI,AX 
15CA    8E DA                     MOV         DS,DX 
15CC    85 D2                     TEST        DX,DX 
15CE    75 04                     JNE         L$229 
15D0    85 C0                     TEST        AX,AX 
15D2    74 33                     JE          L$231 
15D4                          L$229:
15D4    80 7F 14 00               CMP         byte ptr 0x14[BX],0x00 
15D8    75 2F                     JNE         L$232 
15DA    8B 57 2A                  MOV         DX,word ptr 0x2a[BX] 
15DD    8B 47 2C                  MOV         AX,word ptr 0x2c[BX] 
15E0    85 C0                     TEST        AX,AX 
15E2    75 60                     JNE         L$237 
15E4    85 D2                     TEST        DX,DX 
15E6    75 5C                     JNE         L$237 
15E8    8B 57 26                  MOV         DX,word ptr 0x26[BX] 
15EB    8B 47 28                  MOV         AX,word ptr 0x28[BX] 
15EE    85 C0                     TEST        AX,AX 
15F0    75 0F                     JNE         L$230 
15F2    85 D2                     TEST        DX,DX 
15F4    75 0B                     JNE         L$230 
15F6    89 77 26                  MOV         word ptr 0x26[BX],SI 
15F9    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
15FC    89 47 28                  MOV         word ptr 0x28[BX],AX 
15FF    EB 36                     JMP         L$236 
1601                          L$230:
1601    89 D6                     MOV         SI,DX 
1603    89 C3                     MOV         BX,AX 
1605    EB 08                     JMP         L$234 
1607                          L$231:
1607    EB 64                     JMP         L$239 
1609                          L$232:
1609    EB 3B                     JMP         L$238 
160B                          L$233:
160B    89 C3                     MOV         BX,AX 
160D    89 D6                     MOV         SI,DX 
160F                          L$234:
160F    85 DB                     TEST        BX,BX 
1611    75 04                     JNE         L$235 
1613    85 F6                     TEST        SI,SI 
1615    74 20                     JE          L$236 
1617                          L$235:
1617    8E C3                     MOV         ES,BX 
1619    26 8B 54 18               MOV         DX,word ptr ES:0x18[SI] 
161D    26 8B 44 1A               MOV         AX,word ptr ES:0x1a[SI] 
1621    85 C0                     TEST        AX,AX 
1623    75 E6                     JNE         L$233 
1625    85 D2                     TEST        DX,DX 
1627    75 E2                     JNE         L$233 
1629    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
162C    26 89 44 18               MOV         word ptr ES:0x18[SI],AX 
1630    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
1633    26 89 44 1A               MOV         word ptr ES:0x1a[SI],AX 
1637                          L$236:
1637    8B 45 18                  MOV         AX,word ptr 0x18[DI] 
163A    C4 5E F8                  LES         BX,dword ptr -0x8[BP] 
163D    26 89 47 14               MOV         word ptr ES:0x14[BX],AX 
1641    FF 45 18                  INC         word ptr 0x18[DI] 
1644                          L$237:
1644    EB 27                     JMP         L$239 
1646                          L$238:
1646    8E C1                     MOV         ES,CX 
1648    8B 7E F6                  MOV         DI,word ptr -0xa[BP] 
164B    83 C7 14                  ADD         DI,0x0014 
164E    26 C4 05                  LES         AX,dword ptr ES:[DI] 
1651    89 C7                     MOV         DI,AX 
1653    26 8B 15                  MOV         DX,word ptr ES:[DI] 
1656    26 8B 45 02               MOV         AX,word ptr ES:0x2[DI] 
165A    8E 46 0C                  MOV         ES,word ptr 0xc[BP] 
165D    26 89 54 03               MOV         word ptr ES:0x3[SI],DX 
1661    26 89 44 05               MOV         word ptr ES:0x5[SI],AX 
1665    8B 47 20                  MOV         AX,word ptr 0x20[BX] 
1668    06                        PUSH        ES 
1669    1F                        POP         DS 
166A    89 44 07                  MOV         word ptr 0x7[SI],AX 
166D                          L$239:
166D    8B 5E F6                  MOV         BX,word ptr -0xa[BP] 
1670    83 C3 14                  ADD         BX,0x0014 
1673    8E D9                     MOV         DS,CX 
1675    C5 37                     LDS         SI,dword ptr [BX] 
1677    8B 54 04                  MOV         DX,word ptr 0x4[SI] 
167A    8B 44 06                  MOV         AX,word ptr 0x6[SI] 
167D    85 C0                     TEST        AX,AX 
167F    75 04                     JNE         L$240 
1681    85 D2                     TEST        DX,DX 
1683    74 23                     JE          L$241 
1685                          L$240:
1685    89 D7                     MOV         DI,DX 
1687    8E C0                     MOV         ES,AX 
1689    8B 04                     MOV         AX,word ptr [SI] 
168B    8B 54 02                  MOV         DX,word ptr 0x2[SI] 
168E    26 89 05                  MOV         word ptr ES:[DI],AX 
1691    26 89 55 02               MOV         word ptr ES:0x2[DI],DX 
1695    8E D9                     MOV         DS,CX 
1697    C5 37                     LDS         SI,dword ptr [BX] 
1699    8B 44 04                  MOV         AX,word ptr 0x4[SI] 
169C    8B 54 06                  MOV         DX,word ptr 0x6[SI] 
169F    8E D9                     MOV         DS,CX 
16A1    89 07                     MOV         word ptr [BX],AX 
16A3    89 57 02                  MOV         word ptr 0x2[BX],DX 
16A6    EB 59                     JMP         L$243 
16A8                          L$241:
16A8    8E D9                     MOV         DS,CX 
16AA    8B 47 10                  MOV         AX,word ptr 0x10[BX] 
16AD    8B 57 12                  MOV         DX,word ptr 0x12[BX] 
16B0    9A 00 00 00 00            CALL        Stack<Coord far >::Entry far * far Allocator::Alloc<Stack<Coord far >::Entry far >() 
16B5    89 C6                     MOV         SI,AX 
16B7    89 56 FE                  MOV         word ptr -0x2[BP],DX 
16BA    85 D2                     TEST        DX,DX 
16BC    75 04                     JNE         L$242 
16BE    85 C0                     TEST        AX,AX 
16C0    74 3F                     JE          L$243 
16C2                          L$242:
16C2    8E D9                     MOV         DS,CX 
16C4    C5 3F                     LDS         DI,dword ptr [BX] 
16C6    89 45 04                  MOV         word ptr 0x4[DI],AX 
16C9    89 55 06                  MOV         word ptr 0x6[DI],DX 
16CC    8E D9                     MOV         DS,CX 
16CE    8B 07                     MOV         AX,word ptr [BX] 
16D0    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
16D3    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
16D6    89 44 08                  MOV         word ptr 0x8[SI],AX 
16D9    89 54 0A                  MOV         word ptr 0xa[SI],DX 
16DC    C7 44 04 00 00            MOV         word ptr 0x4[SI],0x0000 
16E1    C7 44 06 00 00            MOV         word ptr 0x6[SI],0x0000 
16E6    8E D9                     MOV         DS,CX 
16E8    C5 3F                     LDS         DI,dword ptr [BX] 
16EA    8B 05                     MOV         AX,word ptr [DI] 
16EC    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
16EF    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
16F2    89 04                     MOV         word ptr [SI],AX 
16F4    89 54 02                  MOV         word ptr 0x2[SI],DX 
16F7    8E D9                     MOV         DS,CX 
16F9    89 37                     MOV         word ptr [BX],SI 
16FB    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
16FE    89 47 02                  MOV         word ptr 0x2[BX],AX 
1701                          L$243:
1701    8B 5E F6                  MOV         BX,word ptr -0xa[BP] 
1704    83 C3 2C                  ADD         BX,0x002c 
1707    8E D9                     MOV         DS,CX 
1709    C5 37                     LDS         SI,dword ptr [BX] 
170B    8B 54 04                  MOV         DX,word ptr 0x4[SI] 
170E    8B 44 06                  MOV         AX,word ptr 0x6[SI] 
1711    85 C0                     TEST        AX,AX 
1713    75 04                     JNE         L$244 
1715    85 D2                     TEST        DX,DX 
1717    74 24                     JE          L$245 
1719                          L$244:
1719    89 D7                     MOV         DI,DX 
171B    8E C0                     MOV         ES,AX 
171D    8B 14                     MOV         DX,word ptr [SI] 
171F    8B 44 02                  MOV         AX,word ptr 0x2[SI] 
1722    26 89 15                  MOV         word ptr ES:[DI],DX 
1725    26 89 45 02               MOV         word ptr ES:0x2[DI],AX 
1729    8E D9                     MOV         DS,CX 
172B    C5 37                     LDS         SI,dword ptr [BX] 
172D    8B 44 04                  MOV         AX,word ptr 0x4[SI] 
1730    8B 54 06                  MOV         DX,word ptr 0x6[SI] 
1733    8E D9                     MOV         DS,CX 
1735    89 07                     MOV         word ptr [BX],AX 
1737    89 57 02                  MOV         word ptr 0x2[BX],DX 
173A    E9 91 EA                  JMP         L$9 
173D                          L$245:
173D    8E D9                     MOV         DS,CX 
173F    8B 47 10                  MOV         AX,word ptr 0x10[BX] 
1742    8B 57 12                  MOV         DX,word ptr 0x12[BX] 
1745    9A 00 00 00 00            CALL        Stack<LayoutParams far >::Entry far * far Allocator::Alloc<Stack<LayoutParams far >::Entry far >() 
174A    89 C6                     MOV         SI,AX 
174C    89 56 FC                  MOV         word ptr -0x4[BP],DX 
174F    85 D2                     TEST        DX,DX 
1751    75 07                     JNE         L$247 
1753    85 C0                     TEST        AX,AX 
1755    75 03                     JNE         L$247 
1757                          L$246:
1757    E9 74 EA                  JMP         L$9 
175A                          L$247:
175A    8E D9                     MOV         DS,CX 
175C    C5 3F                     LDS         DI,dword ptr [BX] 
175E    89 45 04                  MOV         word ptr 0x4[DI],AX 
1761    89 55 06                  MOV         word ptr 0x6[DI],DX 
1764    8E D9                     MOV         DS,CX 
1766    8B 07                     MOV         AX,word ptr [BX] 
1768    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
176B    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
176E    89 44 08                  MOV         word ptr 0x8[SI],AX 
1771    89 54 0A                  MOV         word ptr 0xa[SI],DX 
1774    C7 44 04 00 00            MOV         word ptr 0x4[SI],0x0000 
1779    C7 44 06 00 00            MOV         word ptr 0x6[SI],0x0000 
177E    8E D9                     MOV         DS,CX 
1780    C5 3F                     LDS         DI,dword ptr [BX] 
1782    8B 15                     MOV         DX,word ptr [DI] 
1784    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
1787    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
178A    89 14                     MOV         word ptr [SI],DX 
178C    89 44 02                  MOV         word ptr 0x2[SI],AX 
178F    8E D9                     MOV         DS,CX 
1791    89 37                     MOV         word ptr [BX],SI 
1793    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
1796    89 47 02                  MOV         word ptr 0x2[BX],AX 
1799    EB BC                     JMP         L$246 

Routine Size: 512 bytes,    Routine Base: Table_TEXT + 159B

179B                          void far TableRowNode::EndLayoutContext( Layout far &, Node far * ):
179B    56                        PUSH        SI 
179C    57                        PUSH        DI 
179D    55                        PUSH        BP 
179E    89 E5                     MOV         BP,SP 
17A0    83 EC 12                  SUB         SP,0x0012 
17A3    53                        PUSH        BX 
17A4    8B 76 0A                  MOV         SI,word ptr 0xa[BP] 
17A7    89 F7                     MOV         DI,SI 
17A9    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
17AC    89 46 FA                  MOV         word ptr -0x6[BP],AX 
17AF    BB 0D 00                  MOV         BX,0x000d 
17B2    89 F0                     MOV         AX,SI 
17B4    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
17B7    9A 00 00 00 00            CALL        TableNode::Data far * far Node::FindParentDataOfType<TableNode::Data far >( Node::Type ) 
17BC    89 46 F0                  MOV         word ptr -0x10[BP],AX 
17BF    89 56 F2                  MOV         word ptr -0xe[BP],DX 
17C2    85 D2                     TEST        DX,DX 
17C4    75 04                     JNE         L$248 
17C6    85 C0                     TEST        AX,AX 
17C8    74 8D                     JE          L$246 
17CA                          L$248:
17CA    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
17CD    89 CA                     MOV         DX,CX 
17CF    9A 00 00 00 00            CALL        void far Layout::BreakNewLine() 
17D4    8E D9                     MOV         DS,CX 
17D6    8B 5E EC                  MOV         BX,word ptr -0x14[BP] 
17D9    83 C3 2C                  ADD         BX,0x002c 
17DC    89 5E F8                  MOV         word ptr -0x8[BP],BX 
17DF    8B 1F                     MOV         BX,word ptr [BX] 
17E1    89 5E FC                  MOV         word ptr -0x4[BP],BX 
17E4    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
17E7    8E 47 02                  MOV         ES,word ptr 0x2[BX] 
17EA    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
17ED    26 8B 57 08               MOV         DX,word ptr ES:0x8[BX] 
17F1    26 8B 47 0A               MOV         AX,word ptr ES:0xa[BX] 
17F5    85 C0                     TEST        AX,AX 
17F7    75 04                     JNE         L$249 
17F9    85 D2                     TEST        DX,DX 
17FB    74 08                     JE          L$250 
17FD                          L$249:
17FD    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
1800    89 17                     MOV         word ptr [BX],DX 
1802    89 47 02                  MOV         word ptr 0x2[BX],AX 
1805                          L$250:
1805    8E C1                     MOV         ES,CX 
1807    8B 5E EC                  MOV         BX,word ptr -0x14[BP] 
180A    83 C3 14                  ADD         BX,0x0014 
180D    89 5E F6                  MOV         word ptr -0xa[BP],BX 
1810    26 8B 1F                  MOV         BX,word ptr ES:[BX] 
1813    89 5E F4                  MOV         word ptr -0xc[BP],BX 
1816    8B 5E F6                  MOV         BX,word ptr -0xa[BP] 
1819    26 8E 5F 02               MOV         DS,word ptr ES:0x2[BX] 
181D    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
1820    8B 57 08                  MOV         DX,word ptr 0x8[BX] 
1823    8B 47 0A                  MOV         AX,word ptr 0xa[BX] 
1826    85 C0                     TEST        AX,AX 
1828    75 04                     JNE         L$251 
182A    85 D2                     TEST        DX,DX 
182C    74 0A                     JE          L$252 
182E                          L$251:
182E    8B 5E F6                  MOV         BX,word ptr -0xa[BP] 
1831    26 89 17                  MOV         word ptr ES:[BX],DX 
1834    26 89 47 02               MOV         word ptr ES:0x2[BX],AX 
1838                          L$252:
1838    C5 5E F0                  LDS         BX,dword ptr -0x10[BP] 
183B    80 7F 14 00               CMP         byte ptr 0x14[BX],0x00 
183F    75 03                     JNE         L$253 
1841    E9 8A E9                  JMP         L$9 
1844                          L$253:
1844    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
1847    C7 44 09 00 00            MOV         word ptr 0x9[SI],0x0000 
184C    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
184F    8B 5D 1C                  MOV         BX,word ptr 0x1c[DI] 
1852    8B 45 1E                  MOV         AX,word ptr 0x1e[DI] 
1855    89 46 FE                  MOV         word ptr -0x2[BP],AX 
1858    EB 0E                     JMP         L$255 
185A                          L$254:
185A    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
185D    8B 47 20                  MOV         AX,word ptr 0x20[BX] 
1860    8B 57 22                  MOV         DX,word ptr 0x22[BX] 
1863    89 C3                     MOV         BX,AX 
1865    89 56 FE                  MOV         word ptr -0x2[BP],DX 
1868                          L$255:
1868    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
186B    85 C0                     TEST        AX,AX 
186D    75 04                     JNE         L$256 
186F    85 DB                     TEST        BX,BX 
1871    74 26                     JE          L$257 
1873                          L$256:
1873    8E D8                     MOV         DS,AX 
1875    8B 47 05                  MOV         AX,word ptr 0x5[BX] 
1878    03 47 09                  ADD         AX,word ptr 0x9[BX] 
187B    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
187E    8B 54 05                  MOV         DX,word ptr 0x5[SI] 
1881    89 56 EE                  MOV         word ptr -0x12[BP],DX 
1884    8B 54 09                  MOV         DX,word ptr 0x9[SI] 
1887    01 56 EE                  ADD         word ptr -0x12[BP],DX 
188A    3B 46 EE                  CMP         AX,word ptr -0x12[BP] 
188D    7E CB                     JLE         L$254 
188F    8B 54 05                  MOV         DX,word ptr 0x5[SI] 
1892    29 D0                     SUB         AX,DX 
1894    89 44 09                  MOV         word ptr 0x9[SI],AX 
1897    EB C1                     JMP         L$254 
1899                          L$257:
1899    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
189C    8B 5D 1C                  MOV         BX,word ptr 0x1c[DI] 
189F    8B 7D 1E                  MOV         DI,word ptr 0x1e[DI] 
18A2    EB 13                     JMP         L$259 
18A4                          L$258:
18A4    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
18A7    8B 44 09                  MOV         AX,word ptr 0x9[SI] 
18AA    8E DF                     MOV         DS,DI 
18AC    89 47 09                  MOV         word ptr 0x9[BX],AX 
18AF    8B 47 20                  MOV         AX,word ptr 0x20[BX] 
18B2    8B 7F 22                  MOV         DI,word ptr 0x22[BX] 
18B5    89 C3                     MOV         BX,AX 
18B7                          L$259:
18B7    85 FF                     TEST        DI,DI 
18B9    75 E9                     JNE         L$258 
18BB    85 DB                     TEST        BX,BX 
18BD    75 E5                     JNE         L$258 
18BF    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
18C2    8B 5C 09                  MOV         BX,word ptr 0x9[SI] 
18C5    C5 76 F0                  LDS         SI,dword ptr -0x10[BP] 
18C8    03 5C 1A                  ADD         BX,word ptr 0x1a[SI] 
18CB    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
18CE    89 CA                     MOV         DX,CX 
18D0    E9 C0 EA                  JMP         L$21 

Routine Size: 312 bytes,    Routine Base: Table_TEXT + 179B

18D3                          void far TableRowNode::ApplyStyle( Node far * ):
18D3    56                        PUSH        SI 
18D4    57                        PUSH        DI 
18D5    55                        PUSH        BP 
18D6    89 E5                     MOV         BP,SP 
18D8    83 EC 06                  SUB         SP,0x0006 
18DB    53                        PUSH        BX 
18DC    51                        PUSH        CX 
18DD    89 D8                     MOV         AX,BX 
18DF    89 CA                     MOV         DX,CX 
18E1    9A 00 00 00 00            CALL        ElementStyle const far & far Node::GetStyle() 
18E6    16                        PUSH        SS 
18E7    07                        POP         ES 
18E8    8D 7E FA                  LEA         DI,-0x6[BP] 
18EB    8E DA                     MOV         DS,DX 
18ED    89 C6                     MOV         SI,AX 
18EF    A5                        MOVSW       
18F0    A5                        MOVSW       
18F1    A4                        MOVSB       
18F2    80 66 FD 00               AND         byte ptr -0x3[BP],0x00 
18F6                          L$260:
18F6    8C D1                     MOV         CX,SS 
18F8    8D 5E FA                  LEA         BX,-0x6[BP] 
18FB    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
18FE    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
1901    9A 00 00 00 00            CALL        void far Node::SetStyle( ElementStyle const far & ) 
1906    89 EC                     MOV         SP,BP 
1908    5D                        POP         BP 
1909    5F                        POP         DI 
190A    5E                        POP         SI 
190B    CB                        RETF        

Routine Size: 57 bytes,    Routine Base: Table_TEXT + 18D3

190C                          TableCellNode::Data far * far TableCellNode::Construct( Allocator far &, bool ):
190C    84 DB                     TEST        BL,BL 
190E    74 02                     JE          L$261 
1910    B3 01                     MOV         BL,0x01 
1912                          L$261:
1912    30 FF                     XOR         BH,BH 
1914    EA 00 00 00 00            JMP         TableCellNode::Data far * far Allocator::Alloc<TableCellNode::Data far,bool far >( bool ) 

Routine Size: 13 bytes,    Routine Base: Table_TEXT + 190C

1919                          void far TableCellNode::ApplyStyle( Node far * ):
1919    56                        PUSH        SI 
191A    57                        PUSH        DI 
191B    55                        PUSH        BP 
191C    89 E5                     MOV         BP,SP 
191E    83 EC 06                  SUB         SP,0x0006 
1921    53                        PUSH        BX 
1922    51                        PUSH        CX 
1923    89 D8                     MOV         AX,BX 
1925    89 CA                     MOV         DX,CX 
1927    9A 00 00 00 00            CALL        ElementStyle const far & far Node::GetStyle() 
192C    16                        PUSH        SS 
192D    07                        POP         ES 
192E    8D 7E FA                  LEA         DI,-0x6[BP] 
1931    8E DA                     MOV         DS,DX 
1933    89 C6                     MOV         SI,AX 
1935    A5                        MOVSW       
1936    A5                        MOVSW       
1937    A4                        MOVSB       
1938    8A 46 FD                  MOV         AL,byte ptr -0x3[BP] 
193B    24 00                     AND         AL,0x00 
193D    8E D9                     MOV         DS,CX 
193F    80 7F 14 00               CMP         byte ptr 0x14[BX],0x00 
1943    74 0F                     JE          L$262 
1945    0C 01                     OR          AL,0x01 
1947    88 46 FD                  MOV         byte ptr -0x3[BP],AL 
194A    80 66 FA 00               AND         byte ptr -0x6[BP],0x00 
194E    80 4E FA 01               OR          byte ptr -0x6[BP],0x01 
1952    EB A2                     JMP         L$260 
1954                          L$262:
1954    88 46 FD                  MOV         byte ptr -0x3[BP],AL 
1957    EB 9D                     JMP         L$260 

Routine Size: 64 bytes,    Routine Base: Table_TEXT + 1919

1959                          void far TableCellNode::BeginLayoutContext( Layout far &, Node far * ):
1959    56                        PUSH        SI 
195A    57                        PUSH        DI 
195B    55                        PUSH        BP 
195C    89 E5                     MOV         BP,SP 
195E    83 EC 16                  SUB         SP,0x0016 
1961    53                        PUSH        BX 
1962    51                        PUSH        CX 
1963    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
1966    89 5E EC                  MOV         word ptr -0x14[BP],BX 
1969    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
196C    89 46 EE                  MOV         word ptr -0x12[BP],AX 
196F    BB 0D 00                  MOV         BX,0x000d 
1972    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
1975    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
1978    9A 00 00 00 00            CALL        TableNode::Data far * far Node::FindParentDataOfType<TableNode::Data far >( Node::Type ) 
197D    89 C6                     MOV         SI,AX 
197F    89 56 FA                  MOV         word ptr -0x6[BP],DX 
1982    BB 0E 00                  MOV         BX,0x000e 
1985    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
1988    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
198B    9A 00 00 00 00            CALL        TableRowNode::Data far * far Node::FindParentDataOfType<TableRowNode::Data far >( Node::Type ) 
1990    89 C1                     MOV         CX,AX 
1992    89 56 F8                  MOV         word ptr -0x8[BP],DX 
1995    8B 46 E6                  MOV         AX,word ptr -0x1a[BP] 
1998    89 46 FE                  MOV         word ptr -0x2[BP],AX 
199B    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
199E    83 C3 2C                  ADD         BX,0x002c 
19A1    8E D8                     MOV         DS,AX 
19A3    8B 07                     MOV         AX,word ptr [BX] 
19A5    8E 5F 02                  MOV         DS,word ptr 0x2[BX] 
19A8    89 C7                     MOV         DI,AX 
19AA    8B 45 04                  MOV         AX,word ptr 0x4[DI] 
19AD    8B 55 06                  MOV         DX,word ptr 0x6[DI] 
19B0    85 D2                     TEST        DX,DX 
19B2    75 04                     JNE         L$263 
19B4    85 C0                     TEST        AX,AX 
19B6    74 29                     JE          L$264 
19B8                          L$263:
19B8    89 46 EA                  MOV         word ptr -0x16[BP],AX 
19BB    8E C2                     MOV         ES,DX 
19BD    8B 05                     MOV         AX,word ptr [DI] 
19BF    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
19C2    8B 7E EA                  MOV         DI,word ptr -0x16[BP] 
19C5    26 89 05                  MOV         word ptr ES:[DI],AX 
19C8    26 89 55 02               MOV         word ptr ES:0x2[DI],DX 
19CC    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
19CF    C5 3F                     LDS         DI,dword ptr [BX] 
19D1    8B 45 04                  MOV         AX,word ptr 0x4[DI] 
19D4    8B 55 06                  MOV         DX,word ptr 0x6[DI] 
19D7    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
19DA    89 07                     MOV         word ptr [BX],AX 
19DC    89 57 02                  MOV         word ptr 0x2[BX],DX 
19DF    EB 5F                     JMP         L$266 
19E1                          L$264:
19E1    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
19E4    8B 47 10                  MOV         AX,word ptr 0x10[BX] 
19E7    8B 57 12                  MOV         DX,word ptr 0x12[BX] 
19EA    9A 00 00 00 00            CALL        Stack<LayoutParams far >::Entry far * far Allocator::Alloc<Stack<LayoutParams far >::Entry far >() 
19EF    89 46 F2                  MOV         word ptr -0xe[BP],AX 
19F2    89 56 F4                  MOV         word ptr -0xc[BP],DX 
19F5    85 D2                     TEST        DX,DX 
19F7    75 04                     JNE         L$265 
19F9    85 C0                     TEST        AX,AX 
19FB    74 43                     JE          L$266 
19FD                          L$265:
19FD    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1A00    C5 3F                     LDS         DI,dword ptr [BX] 
1A02    89 45 04                  MOV         word ptr 0x4[DI],AX 
1A05    89 55 06                  MOV         word ptr 0x6[DI],DX 
1A08    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1A0B    8B 17                     MOV         DX,word ptr [BX] 
1A0D    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
1A10    C5 7E F2                  LDS         DI,dword ptr -0xe[BP] 
1A13    89 55 08                  MOV         word ptr 0x8[DI],DX 
1A16    89 45 0A                  MOV         word ptr 0xa[DI],AX 
1A19    C7 45 04 00 00            MOV         word ptr 0x4[DI],0x0000 
1A1E    C7 45 06 00 00            MOV         word ptr 0x6[DI],0x0000 
1A23    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1A26    C5 3F                     LDS         DI,dword ptr [BX] 
1A28    8B 05                     MOV         AX,word ptr [DI] 
1A2A    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
1A2D    C5 7E F2                  LDS         DI,dword ptr -0xe[BP] 
1A30    89 05                     MOV         word ptr [DI],AX 
1A32    89 55 02                  MOV         word ptr 0x2[DI],DX 
1A35    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1A38    89 3F                     MOV         word ptr [BX],DI 
1A3A    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
1A3D    89 47 02                  MOV         word ptr 0x2[BX],AX 
1A40                          L$266:
1A40    83 7E FA 00               CMP         word ptr -0x6[BP],0x0000 
1A44    75 04                     JNE         L$267 
1A46    85 F6                     TEST        SI,SI 
1A48    74 4B                     JE          L$270 
1A4A                          L$267:
1A4A    83 7E F8 00               CMP         word ptr -0x8[BP],0x0000 
1A4E    75 04                     JNE         L$268 
1A50    85 C9                     TEST        CX,CX 
1A52    74 41                     JE          L$270 
1A54                          L$268:
1A54    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
1A57    80 7C 14 00               CMP         byte ptr 0x14[SI],0x00 
1A5B    75 3B                     JNE         L$271 
1A5D    8B 54 2A                  MOV         DX,word ptr 0x2a[SI] 
1A60    8B 44 2C                  MOV         AX,word ptr 0x2c[SI] 
1A63    85 C0                     TEST        AX,AX 
1A65    75 2E                     JNE         L$270 
1A67    85 D2                     TEST        DX,DX 
1A69    75 2A                     JNE         L$270 
1A6B    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
1A6E    89 CB                     MOV         BX,CX 
1A70    8B 57 1C                  MOV         DX,word ptr 0x1c[BX] 
1A73    8B 47 1E                  MOV         AX,word ptr 0x1e[BX] 
1A76    85 C0                     TEST        AX,AX 
1A78    75 12                     JNE         L$269 
1A7A    85 D2                     TEST        DX,DX 
1A7C    75 0E                     JNE         L$269 
1A7E    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
1A81    89 47 1C                  MOV         word ptr 0x1c[BX],AX 
1A84    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
1A87    89 47 1E                  MOV         word ptr 0x1e[BX],AX 
1A8A    EB 3A                     JMP         L$275 
1A8C                          L$269:
1A8C    89 D3                     MOV         BX,DX 
1A8E    89 CF                     MOV         DI,CX 
1A90    8B 45 1E                  MOV         AX,word ptr 0x1e[DI] 
1A93    EB 07                     JMP         L$273 
1A95                          L$270:
1A95    E9 E8 00                  JMP         L$280 
1A98                          L$271:
1A98    EB 52                     JMP         L$276 
1A9A                          L$272:
1A9A    89 D3                     MOV         BX,DX 
1A9C                          L$273:
1A9C    89 46 F0                  MOV         word ptr -0x10[BP],AX 
1A9F    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
1AA2    85 C0                     TEST        AX,AX 
1AA4    75 04                     JNE         L$274 
1AA6    85 DB                     TEST        BX,BX 
1AA8    74 1C                     JE          L$275 
1AAA                          L$274:
1AAA    8E D8                     MOV         DS,AX 
1AAC    8B 57 20                  MOV         DX,word ptr 0x20[BX] 
1AAF    8B 47 22                  MOV         AX,word ptr 0x22[BX] 
1AB2    85 C0                     TEST        AX,AX 
1AB4    75 E4                     JNE         L$272 
1AB6    85 D2                     TEST        DX,DX 
1AB8    75 E0                     JNE         L$272 
1ABA    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
1ABD    89 47 20                  MOV         word ptr 0x20[BX],AX 
1AC0    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
1AC3    89 47 22                  MOV         word ptr 0x22[BX],AX 
1AC6                          L$275:
1AC6    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
1AC9    89 CB                     MOV         BX,CX 
1ACB    8B 47 14                  MOV         AX,word ptr 0x14[BX] 
1ACE    C5 5E EC                  LDS         BX,dword ptr -0x14[BP] 
1AD1    89 47 18                  MOV         word ptr 0x18[BX],AX 
1AD4    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
1AD7    89 CB                     MOV         BX,CX 
1AD9    8B 47 16                  MOV         AX,word ptr 0x16[BX] 
1ADC    C5 5E EC                  LDS         BX,dword ptr -0x14[BP] 
1ADF    89 47 16                  MOV         word ptr 0x16[BX],AX 
1AE2    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
1AE5    89 CB                     MOV         BX,CX 
1AE7    FF 47 16                  INC         word ptr 0x16[BX] 
1AEA    EB A9                     JMP         L$270 
1AEC                          L$276:
1AEC    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
1AEF    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
1AF2    83 C3 14                  ADD         BX,0x0014 
1AF5    C5 3F                     LDS         DI,dword ptr [BX] 
1AF7    8B 05                     MOV         AX,word ptr [DI] 
1AF9    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
1AFC    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
1AFF    89 47 03                  MOV         word ptr 0x3[BX],AX 
1B02    89 57 05                  MOV         word ptr 0x5[BX],DX 
1B05    B1 03                     MOV         CL,0x03 
1B07    C5 5E EC                  LDS         BX,dword ptr -0x14[BP] 
1B0A    8B 5F 16                  MOV         BX,word ptr 0x16[BX] 
1B0D    D3 E3                     SHL         BX,CL 
1B0F    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
1B12    C5 54 22                  LDS         DX,dword ptr 0x22[SI] 
1B15    01 D3                     ADD         BX,DX 
1B17    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
1B1A    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
1B1D    89 47 07                  MOV         word ptr 0x7[BX],AX 
1B20    B8 01 00                  MOV         AX,0x0001 
1B23    8B 7E 0A                  MOV         DI,word ptr 0xa[BP] 
1B26    EB 24                     JMP         L$278 
1B28                          L$277:
1B28    8E 5E EE                  MOV         DS,word ptr -0x12[BP] 
1B2B    8B 5F 16                  MOV         BX,word ptr 0x16[BX] 
1B2E    01 C3                     ADD         BX,AX 
1B30    B1 03                     MOV         CL,0x03 
1B32    D3 E3                     SHL         BX,CL 
1B34    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
1B37    C5 4C 22                  LDS         CX,dword ptr 0x22[SI] 
1B3A    01 CB                     ADD         BX,CX 
1B3C    8B 5F 02                  MOV         BX,word ptr 0x2[BX] 
1B3F    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
1B42    03 5C 1A                  ADD         BX,word ptr 0x1a[SI] 
1B45    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
1B48    01 5D 07                  ADD         word ptr 0x7[DI],BX 
1B4B    40                        INC         AX 
1B4C                          L$278:
1B4C    C5 5E EC                  LDS         BX,dword ptr -0x14[BP] 
1B4F    3B 47 1A                  CMP         AX,word ptr 0x1a[BX] 
1B52    7D 08                     JGE         L$279 
1B54    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
1B57    3B 44 16                  CMP         AX,word ptr 0x16[SI] 
1B5A    7C CC                     JL          L$277 
1B5C                          L$279:
1B5C    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
1B5F    8B 5F 07                  MOV         BX,word ptr 0x7[BX] 
1B62    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
1B65    8B 56 E6                  MOV         DX,word ptr -0x1a[BP] 
1B68    9A 00 00 00 00            CALL        void far Layout::RestrictHorizontal( int ) 
1B6D    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
1B70    8B 5C 1C                  MOV         BX,word ptr 0x1c[SI] 
1B73    89 D9                     MOV         CX,BX 
1B75    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
1B78    8B 56 E6                  MOV         DX,word ptr -0x1a[BP] 
1B7B    9A 00 00 00 00            CALL        void far Layout::PadHorizontal( int, int ) 
1B80                          L$280:
1B80    8B 46 E6                  MOV         AX,word ptr -0x1a[BP] 
1B83    89 46 FC                  MOV         word ptr -0x4[BP],AX 
1B86    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
1B89    83 C3 14                  ADD         BX,0x0014 
1B8C    8E D8                     MOV         DS,AX 
1B8E    C5 0F                     LDS         CX,dword ptr [BX] 
1B90    89 CF                     MOV         DI,CX 
1B92    8B 45 04                  MOV         AX,word ptr 0x4[DI] 
1B95    8B 55 06                  MOV         DX,word ptr 0x6[DI] 
1B98    85 D2                     TEST        DX,DX 
1B9A    75 04                     JNE         L$281 
1B9C    85 C0                     TEST        AX,AX 
1B9E    74 26                     JE          L$282 
1BA0                          L$281:
1BA0    89 46 EA                  MOV         word ptr -0x16[BP],AX 
1BA3    8E C2                     MOV         ES,DX 
1BA5    8B 05                     MOV         AX,word ptr [DI] 
1BA7    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
1BAA    8B 7E EA                  MOV         DI,word ptr -0x16[BP] 
1BAD    26 89 05                  MOV         word ptr ES:[DI],AX 
1BB0    26 89 55 02               MOV         word ptr ES:0x2[DI],DX 
1BB4    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
1BB7    C5 3F                     LDS         DI,dword ptr [BX] 
1BB9    8B 55 04                  MOV         DX,word ptr 0x4[DI] 
1BBC    8B 45 06                  MOV         AX,word ptr 0x6[DI] 
1BBF    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
1BC2    89 17                     MOV         word ptr [BX],DX 
1BC4    EB 5F                     JMP         L$284 
1BC6                          L$282:
1BC6    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
1BC9    8B 47 10                  MOV         AX,word ptr 0x10[BX] 
1BCC    8B 57 12                  MOV         DX,word ptr 0x12[BX] 
1BCF    9A 00 00 00 00            CALL        Stack<Coord far >::Entry far * far Allocator::Alloc<Stack<Coord far >::Entry far >() 
1BD4    89 C1                     MOV         CX,AX 
1BD6    89 56 F6                  MOV         word ptr -0xa[BP],DX 
1BD9    85 D2                     TEST        DX,DX 
1BDB    75 04                     JNE         L$283 
1BDD    85 C0                     TEST        AX,AX 
1BDF    74 47                     JE          L$285 
1BE1                          L$283:
1BE1    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
1BE4    C5 3F                     LDS         DI,dword ptr [BX] 
1BE6    89 45 04                  MOV         word ptr 0x4[DI],AX 
1BE9    89 55 06                  MOV         word ptr 0x6[DI],DX 
1BEC    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
1BEF    8B 07                     MOV         AX,word ptr [BX] 
1BF1    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
1BF4    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
1BF7    89 CF                     MOV         DI,CX 
1BF9    89 45 08                  MOV         word ptr 0x8[DI],AX 
1BFC    89 55 0A                  MOV         word ptr 0xa[DI],DX 
1BFF    C7 45 04 00 00            MOV         word ptr 0x4[DI],0x0000 
1C04    C7 45 06 00 00            MOV         word ptr 0x6[DI],0x0000 
1C09    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
1C0C    C5 3F                     LDS         DI,dword ptr [BX] 
1C0E    8B 15                     MOV         DX,word ptr [DI] 
1C10    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
1C13    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
1C16    89 CF                     MOV         DI,CX 
1C18    89 15                     MOV         word ptr [DI],DX 
1C1A    89 45 02                  MOV         word ptr 0x2[DI],AX 
1C1D    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
1C20    89 0F                     MOV         word ptr [BX],CX 
1C22    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
1C25                          L$284:
1C25    89 47 02                  MOV         word ptr 0x2[BX],AX 
1C28                          L$285:
1C28    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
1C2B    85 C0                     TEST        AX,AX 
1C2D    75 07                     JNE         L$286 
1C2F    85 F6                     TEST        SI,SI 
1C31    75 03                     JNE         L$286 
1C33    E9 98 E5                  JMP         L$9 
1C36                          L$286:
1C36    8E D8                     MOV         DS,AX 
1C38    8B 5C 1C                  MOV         BX,word ptr 0x1c[SI] 
1C3B    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
1C3E    8B 56 E6                  MOV         DX,word ptr -0x1a[BP] 
1C41    E9 4F E7                  JMP         L$21 

Routine Size: 747 bytes,    Routine Base: Table_TEXT + 1959

1C44                          void far TableCellNode::EndLayoutContext( Layout far &, Node far * ):
1C44    56                        PUSH        SI 
1C45    57                        PUSH        DI 
1C46    55                        PUSH        BP 
1C47    89 E5                     MOV         BP,SP 
1C49    83 EC 0E                  SUB         SP,0x000e 
1C4C    53                        PUSH        BX 
1C4D    51                        PUSH        CX 
1C4E    8B 76 0A                  MOV         SI,word ptr 0xa[BP] 
1C51    BB 0D 00                  MOV         BX,0x000d 
1C54    89 F0                     MOV         AX,SI 
1C56    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
1C59    9A 00 00 00 00            CALL        TableNode::Data far * far Node::FindParentDataOfType<TableNode::Data far >( Node::Type ) 
1C5E    89 C7                     MOV         DI,AX 
1C60    89 56 FE                  MOV         word ptr -0x2[BP],DX 
1C63    89 46 FA                  MOV         word ptr -0x6[BP],AX 
1C66    89 56 FC                  MOV         word ptr -0x4[BP],DX 
1C69    BB 0E 00                  MOV         BX,0x000e 
1C6C    89 F0                     MOV         AX,SI 
1C6E    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
1C71    9A 00 00 00 00            CALL        TableRowNode::Data far * far Node::FindParentDataOfType<TableRowNode::Data far >( Node::Type ) 
1C76    83 7E FE 00               CMP         word ptr -0x2[BP],0x0000 
1C7A    75 04                     JNE         L$287 
1C7C    85 FF                     TEST        DI,DI 
1C7E    74 3A                     JE          L$288 
1C80                          L$287:
1C80    8C D1                     MOV         CX,SS 
1C82    8D 5E F2                  LEA         BX,-0xe[BP] 
1C85    89 F0                     MOV         AX,SI 
1C87    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
1C8A    9A 00 00 00 00            CALL        void far Node::CalculateEncapsulatingRect( Rect far & ) 
1C8F    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
1C92    03 46 F8                  ADD         AX,word ptr -0x8[BP] 
1C95    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1C98    8B 5D 1C                  MOV         BX,word ptr 0x1c[DI] 
1C9B    01 C3                     ADD         BX,AX 
1C9D    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
1CA0    8B 44 05                  MOV         AX,word ptr 0x5[SI] 
1CA3    29 C3                     SUB         BX,AX 
1CA5    89 5C 09                  MOV         word ptr 0x9[SI],BX 
1CA8    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1CAB    80 7D 14 00               CMP         byte ptr 0x14[DI],0x00 
1CAF    75 09                     JNE         L$288 
1CB1    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
1CB4    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
1CB7    89 44 07                  MOV         word ptr 0x7[SI],AX 
1CBA                          L$288:
1CBA    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
1CBD    8B 56 EE                  MOV         DX,word ptr -0x12[BP] 
1CC0    9A 00 00 00 00            CALL        void far Layout::BreakNewLine() 
1CC5    8E 5E EE                  MOV         DS,word ptr -0x12[BP] 
1CC8    8B 7E F0                  MOV         DI,word ptr -0x10[BP] 
1CCB    83 C7 14                  ADD         DI,0x0014 
1CCE    C4 1D                     LES         BX,dword ptr [DI] 
1CD0    26 8B 4F 08               MOV         CX,word ptr ES:0x8[BX] 
1CD4    26 8B 47 0A               MOV         AX,word ptr ES:0xa[BX] 
1CD8    85 C0                     TEST        AX,AX 
1CDA    75 04                     JNE         L$289 
1CDC    85 C9                     TEST        CX,CX 
1CDE    74 05                     JE          L$290 
1CE0                          L$289:
1CE0    89 0D                     MOV         word ptr [DI],CX 
1CE2    89 45 02                  MOV         word ptr 0x2[DI],AX 
1CE5                          L$290:
1CE5    8E 46 EE                  MOV         ES,word ptr -0x12[BP] 
1CE8    8B 5E F0                  MOV         BX,word ptr -0x10[BP] 
1CEB    83 C3 2C                  ADD         BX,0x002c 
1CEE    26 C5 3F                  LDS         DI,dword ptr ES:[BX] 
1CF1    8B 45 08                  MOV         AX,word ptr 0x8[DI] 
1CF4    8B 4D 0A                  MOV         CX,word ptr 0xa[DI] 
1CF7    85 C9                     TEST        CX,CX 
1CF9    75 04                     JNE         L$291 
1CFB    85 C0                     TEST        AX,AX 
1CFD    74 07                     JE          L$292 
1CFF                          L$291:
1CFF    26 89 07                  MOV         word ptr ES:[BX],AX 
1D02    26 89 4F 02               MOV         word ptr ES:0x2[BX],CX 
1D06                          L$292:
1D06    83 7E FC 00               CMP         word ptr -0x4[BP],0x0000 
1D0A    75 09                     JNE         L$294 
1D0C    83 7E FA 00               CMP         word ptr -0x6[BP],0x0000 
1D10    75 03                     JNE         L$294 
1D12                          L$293:
1D12    E9 B9 E4                  JMP         L$9 
1D15                          L$294:
1D15    C5 5E FA                  LDS         BX,dword ptr -0x6[BP] 
1D18    80 7F 14 00               CMP         byte ptr 0x14[BX],0x00 
1D1C    74 F4                     JE          L$293 
1D1E    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
1D21    8B 5C 07                  MOV         BX,word ptr 0x7[SI] 
1D24    C5 76 FA                  LDS         SI,dword ptr -0x6[BP] 
1D27    03 5C 1A                  ADD         BX,word ptr 0x1a[SI] 
1D2A    31 C9                     XOR         CX,CX 
1D2C    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
1D2F    8B 56 EE                  MOV         DX,word ptr -0x12[BP] 
1D32    9A 00 00 00 00            CALL        void far Layout::PadHorizontal( int, int ) 
1D37    EB D9                     JMP         L$293 

Routine Size: 245 bytes,    Routine Base: Table_TEXT + 1C44

1D39                          void far TableCellNode::Draw( DrawContext far &, Node far * ):
1D39    56                        PUSH        SI 
1D3A    57                        PUSH        DI 
1D3B    55                        PUSH        BP 
1D3C    89 E5                     MOV         BP,SP 
1D3E    83 EC 20                  SUB         SP,0x0020 
1D41    89 DE                     MOV         SI,BX 
1D43    89 4E FC                  MOV         word ptr -0x4[BP],CX 
1D46    8B 7E 0A                  MOV         DI,word ptr 0xa[BP] 
1D49    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
1D4E    8A 4F 09                  MOV         CL,byte ptr 0x9[BX] 
1D51    BB 0D 00                  MOV         BX,0x000d 
1D54    89 F8                     MOV         AX,DI 
1D56    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
1D59    9A 00 00 00 00            CALL        TableNode::Data far * far Node::FindParentDataOfType<TableNode::Data far >( Node::Type ) 
1D5E    89 46 F4                  MOV         word ptr -0xc[BP],AX 
1D61    89 56 F0                  MOV         word ptr -0x10[BP],DX 
1D64    89 46 E4                  MOV         word ptr -0x1c[BP],AX 
1D67    89 56 E6                  MOV         word ptr -0x1a[BP],DX 
1D6A    BB 0E 00                  MOV         BX,0x000e 
1D6D    89 F8                     MOV         AX,DI 
1D6F    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
1D72    9A 00 00 00 00            CALL        Node far * far Node::FindParentOfType( Node::Type ) 
1D77    89 7E E8                  MOV         word ptr -0x18[BP],DI 
1D7A    8B 5E 0C                  MOV         BX,word ptr 0xc[BP] 
1D7D    89 5E F8                  MOV         word ptr -0x8[BP],BX 
1D80    83 7E F0 00               CMP         word ptr -0x10[BP],0x0000 
1D84    75 06                     JNE         L$295 
1D86    83 7E F4 00               CMP         word ptr -0xc[BP],0x0000 
1D8A    74 86                     JE          L$293 
1D8C                          L$295:
1D8C    8E 5E F0                  MOV         DS,word ptr -0x10[BP] 
1D8F    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
1D92    80 7F 14 00               CMP         byte ptr 0x14[BX],0x00 
1D96    75 03                     JNE         L$297 
1D98                          L$296:
1D98    E9 33 E4                  JMP         L$9 
1D9B                          L$297:
1D9B    85 D2                     TEST        DX,DX 
1D9D    75 04                     JNE         L$298 
1D9F    85 C0                     TEST        AX,AX 
1DA1    74 F5                     JE          L$296 
1DA3                          L$298:
1DA3    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
1DA6    8B 45 03                  MOV         AX,word ptr 0x3[DI] 
1DA9    89 46 FA                  MOV         word ptr -0x6[BP],AX 
1DAC    8B 45 05                  MOV         AX,word ptr 0x5[DI] 
1DAF    89 46 F2                  MOV         word ptr -0xe[BP],AX 
1DB2    8B 45 07                  MOV         AX,word ptr 0x7[DI] 
1DB5    89 46 F6                  MOV         word ptr -0xa[BP],AX 
1DB8    8B 45 09                  MOV         AX,word ptr 0x9[DI] 
1DBB    89 46 EA                  MOV         word ptr -0x16[BP],AX 
1DBE    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
1DC1    C5 1C                     LDS         BX,dword ptr [SI] 
1DC3    80 7F 08 00               CMP         byte ptr 0x8[BX],0x00 
1DC7    74 1B                     JE          L$299 
1DC9    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
1DCC    8A 45 1E                  MOV         AL,byte ptr 0x1e[DI] 
1DCF    3C FF                     CMP         AL,0xff 
1DD1    74 11                     JE          L$299 
1DD3    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
1DD6    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
1DD9    3A 47 2E                  CMP         AL,byte ptr 0x2e[BX] 
1DDC    74 06                     JE          L$299 
1DDE    C6 46 FE 01               MOV         byte ptr -0x2[BP],0x01 
1DE2    EB 04                     JMP         L$300 
1DE4                          L$299:
1DE4    C6 46 FE 00               MOV         byte ptr -0x2[BP],0x00 
1DE8                          L$300:
1DE8    C5 5E E4                  LDS         BX,dword ptr -0x1c[BP] 
1DEB    80 7F 1E 00               CMP         byte ptr 0x1e[BX],0x00 
1DEF    75 03                     JNE         L$301 
1DF1    E9 0E 01                  JMP         L$304 
1DF4                          L$301:
1DF4    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
1DF7    C5 3C                     LDS         DI,dword ptr [SI] 
1DF9    8B 5D 0A                  MOV         BX,word ptr 0xa[DI] 
1DFC    89 5E E0                  MOV         word ptr -0x20[BP],BX 
1DFF    8E 45 0C                  MOV         ES,word ptr 0xc[DI] 
1E02    88 4E E2                  MOV         byte ptr -0x1e[BP],CL 
1E05    C6 46 E3 00               MOV         byte ptr -0x1d[BP],0x00 
1E09    FF 76 E2                  PUSH        word ptr -0x1e[BP] 
1E0C    FF 76 F6                  PUSH        word ptr -0xa[BP] 
1E0F    FF 76 F2                  PUSH        word ptr -0xe[BP] 
1E12    FF 76 FA                  PUSH        word ptr -0x6[BP] 
1E15    89 F3                     MOV         BX,SI 
1E17    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
1E1A    89 F8                     MOV         AX,DI 
1E1C    8C DA                     MOV         DX,DS 
1E1E    8B 7E E0                  MOV         DI,word ptr -0x20[BP] 
1E21    26 FF 5D 04               CALL        dword ptr ES:0x4[DI] 
1E25    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
1E28    C5 3C                     LDS         DI,dword ptr [SI] 
1E2A    8B 5D 0A                  MOV         BX,word ptr 0xa[DI] 
1E2D    89 5E E0                  MOV         word ptr -0x20[BP],BX 
1E30    8E 45 0C                  MOV         ES,word ptr 0xc[DI] 
1E33    FF 76 E2                  PUSH        word ptr -0x1e[BP] 
1E36    FF 76 F6                  PUSH        word ptr -0xa[BP] 
1E39    8B 46 F2                  MOV         AX,word ptr -0xe[BP] 
1E3C    03 46 EA                  ADD         AX,word ptr -0x16[BP] 
1E3F    48                        DEC         AX 
1E40    50                        PUSH        AX 
1E41    FF 76 FA                  PUSH        word ptr -0x6[BP] 
1E44    89 F3                     MOV         BX,SI 
1E46    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
1E49    89 F8                     MOV         AX,DI 
1E4B    8C DA                     MOV         DX,DS 
1E4D    8B 7E E0                  MOV         DI,word ptr -0x20[BP] 
1E50    26 FF 5D 04               CALL        dword ptr ES:0x4[DI] 
1E54    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
1E57    C5 3C                     LDS         DI,dword ptr [SI] 
1E59    8B 5D 0A                  MOV         BX,word ptr 0xa[DI] 
1E5C    89 5E E0                  MOV         word ptr -0x20[BP],BX 
1E5F    8E 45 0C                  MOV         ES,word ptr 0xc[DI] 
1E62    FF 76 E2                  PUSH        word ptr -0x1e[BP] 
1E65    8B 46 EA                  MOV         AX,word ptr -0x16[BP] 
1E68    48                        DEC         AX 
1E69    48                        DEC         AX 
1E6A    89 46 EC                  MOV         word ptr -0x14[BP],AX 
1E6D    50                        PUSH        AX 
1E6E    8B 46 F2                  MOV         AX,word ptr -0xe[BP] 
1E71    40                        INC         AX 
1E72    89 46 EE                  MOV         word ptr -0x12[BP],AX 
1E75    50                        PUSH        AX 
1E76    FF 76 FA                  PUSH        word ptr -0x6[BP] 
1E79    89 F3                     MOV         BX,SI 
1E7B    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
1E7E    89 F8                     MOV         AX,DI 
1E80    8C DA                     MOV         DX,DS 
1E82    8B 7E E0                  MOV         DI,word ptr -0x20[BP] 
1E85    26 FF 5D 08               CALL        dword ptr ES:0x8[DI] 
1E89    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
1E8C    C5 3C                     LDS         DI,dword ptr [SI] 
1E8E    8B 5D 0A                  MOV         BX,word ptr 0xa[DI] 
1E91    89 5E E0                  MOV         word ptr -0x20[BP],BX 
1E94    8E 45 0C                  MOV         ES,word ptr 0xc[DI] 
1E97    FF 76 E2                  PUSH        word ptr -0x1e[BP] 
1E9A    FF 76 EC                  PUSH        word ptr -0x14[BP] 
1E9D    FF 76 EE                  PUSH        word ptr -0x12[BP] 
1EA0    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
1EA3    03 46 F6                  ADD         AX,word ptr -0xa[BP] 
1EA6    48                        DEC         AX 
1EA7    50                        PUSH        AX 
1EA8    89 F3                     MOV         BX,SI 
1EAA    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
1EAD    89 F8                     MOV         AX,DI 
1EAF    8C DA                     MOV         DX,DS 
1EB1    8B 7E E0                  MOV         DI,word ptr -0x20[BP] 
1EB4    26 FF 5D 08               CALL        dword ptr ES:0x8[DI] 
1EB8    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
1EBC    75 03                     JNE         L$303 
1EBE                          L$302:
1EBE    E9 0D E3                  JMP         L$9 
1EC1                          L$303:
1EC1    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
1EC4    C5 3C                     LDS         DI,dword ptr [SI] 
1EC6    8B 5D 0A                  MOV         BX,word ptr 0xa[DI] 
1EC9    89 5E E2                  MOV         word ptr -0x1e[BP],BX 
1ECC    8B 45 0C                  MOV         AX,word ptr 0xc[DI] 
1ECF    89 46 E0                  MOV         word ptr -0x20[BP],AX 
1ED2    8E 46 F8                  MOV         ES,word ptr -0x8[BP] 
1ED5    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
1ED8    26 8A 47 1E               MOV         AL,byte ptr ES:0x1e[BX] 
1EDC    30 E4                     XOR         AH,AH 
1EDE    50                        PUSH        AX 
1EDF    FF 76 EC                  PUSH        word ptr -0x14[BP] 
1EE2    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
1EE5    48                        DEC         AX 
1EE6    48                        DEC         AX 
1EE7    50                        PUSH        AX 
1EE8    FF 76 EE                  PUSH        word ptr -0x12[BP] 
1EEB    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
1EEE    40                        INC         AX 
1EEF    50                        PUSH        AX 
1EF0    89 F3                     MOV         BX,SI 
1EF2    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
1EF5    89 F8                     MOV         AX,DI 
1EF7    8C DA                     MOV         DX,DS 
1EF9    8E 5E E0                  MOV         DS,word ptr -0x20[BP] 
1EFC    8B 76 E2                  MOV         SI,word ptr -0x1e[BP] 
1EFF    E9 C9 E2                  JMP         L$8 
1F02                          L$304:
1F02    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
1F05    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
1F08    80 7F 1E FF               CMP         byte ptr 0x1e[BX],0xff 
1F0C    74 B0                     JE          L$302 
1F0E    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
1F11    C5 3C                     LDS         DI,dword ptr [SI] 
1F13    80 7D 08 00               CMP         byte ptr 0x8[DI],0x00 
1F17    74 A5                     JE          L$302 
1F19    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
1F1D    74 9F                     JE          L$302 
1F1F    8B 5D 0A                  MOV         BX,word ptr 0xa[DI] 
1F22    89 5E E0                  MOV         word ptr -0x20[BP],BX 
1F25    8B 45 0C                  MOV         AX,word ptr 0xc[DI] 
1F28    89 46 E2                  MOV         word ptr -0x1e[BP],AX 
1F2B    8E 46 F8                  MOV         ES,word ptr -0x8[BP] 
1F2E    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
1F31    26 8A 57 1E               MOV         DL,byte ptr ES:0x1e[BX] 
1F35    30 F6                     XOR         DH,DH 
1F37    52                        PUSH        DX 
1F38    FF 76 EA                  PUSH        word ptr -0x16[BP] 
1F3B    FF 76 F6                  PUSH        word ptr -0xa[BP] 
1F3E    FF 76 F2                  PUSH        word ptr -0xe[BP] 
1F41    FF 76 FA                  PUSH        word ptr -0x6[BP] 
1F44    89 F3                     MOV         BX,SI 
1F46    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
1F49    89 F8                     MOV         AX,DI 
1F4B    8C DA                     MOV         DX,DS 
1F4D    C5 76 E0                  LDS         SI,dword ptr -0x20[BP] 
1F50    E9 78 E2                  JMP         L$8 

Routine Size: 538 bytes,    Routine Base: Table_TEXT + 1D39

No disassembly errors

List of external references

SYMBOL
-------
__I4D			0DAF 1005 1154 121B 1287 
__I4M			0DA5 0FF4 1200 126C 
ElementStyle const far & far Node::GetStyle()
			143E 146C 18E2 1928 
int far Layout::CalculateWidth( ExplicitDimension )
			0CB5 10B7 
LinearAllocator far MemoryManager::pageAllocator
			048F 04B1 04B7 04F4 04F8 0504 056F 0574 0579 057E 058D 0593 05A5 05AA 05AF 05C8 05CE 05D3 05D8 05DD 05F9 0603 0609 0627 0697 06A1 06B3 06B9 06BE 06C3 06C8 06CD 06E9 06EF 0703 0708 070D 0716 071B 0720 0725 073A 0743 0748 074D 075B 0760 0765 079C 07BE 07C4 0801 0805 0811 087C 0881 0886 088B 089A 08A0 08B2 08B7 08BC 08D5 08DB 08E0 08E5 08EA 0906 0910 0916 0934 09A4 09AE 09C0 09C6 09CB 09D0 09D5 09DA 09F6 09FC 0A10 0A15 0A1A 0A23 0A28 0A2D 0A32 0A47 0A50 0A55 0A5A 0A68 0A6D 0A72 
Node far * far Node::FindParentOfType( Node::Type )
			1D73 
Stack<Coord far >::Entry far * far Allocator::Alloc<Stack<Coord far >::Entry far >()
			023D 130C 16B1 1BD0 
Stack<LayoutParams far >::Entry far * far Allocator::Alloc<Stack<LayoutParams far >::Entry far >()
			02D4 13B7 1746 19EB 
TableCellNode::Data far * far Allocator::Alloc<TableCellNode::Data far,bool far >( bool )
			1915 
TableNode::Data far * far Allocator::Alloc<TableNode::Data far >()
			0002 
TableNode::Data far * far Node::FindParentDataOfType<TableNode::Data far >( Node::Type )
			15C2 17B8 1979 1C5A 1D5A 
TableRowNode::Data far * far Allocator::Alloc<TableRowNode::Data far >()
			1597 
TableRowNode::Data far * far Node::FindParentDataOfType<TableRowNode::Data far >( Node::Type )
			198C 1C72 
VideoDriver far * far Platform::video
			007E 0D80 1D4C 
void far * far operator new []( int unsigned )
			051D 0640 082A 094D 
void far Layout::BreakNewLine()
			01F2 158F 15B5 17D0 1CC1 
void far Layout::PadHorizontal( int, int )
			037B 149A 1B7C 1D33 
void far Layout::PadVertical( int )
			0394 1584 
void far Layout::RecalculateLayoutForNode( Node far * )
			14CB 
void far Layout::RestrictHorizontal( int )
			1B69 
void far MemoryDebugLog( char const far *, ... )
			04E3 05BC 05EC 06DC 0730 07F0 08C9 08F9 09E9 0A3D 
void far Node::CalculateEncapsulatingRect( Rect far & )
			1C8B 
void far Node::SetStyle( ElementStyle const far & )
			1902 

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 BYTE USE16 00000000 bytes

Segment: _DATA BYTE USE16 00000000 bytes

Segment: _BSS BYTE USE16 00000000 bytes

BSS Size: 0 bytes

Segment: Table_DATA1 PARA USE16 00000000 bytes

Segment: Table_DATA2 BYTE USE16 000000FE bytes
0000                          L$305:
0000    4C 49 4E 41 4C 4C 4F 43 20 66 61 69 6C 2D 74 6F LINALLOC fail-to
0010    6F 2D 6C 61 72 67 65 20 73 69 7A 65 3D 25 6C 75 o-large size=%lu
0020    20 63 68 75 6E 6B 44 61 74 61 3D 25 75 00        chunkData=%u.
002E                          L$306:
002E    4C 49 4E 41 4C 4C 4F 43 20 69 6E 69 74 20 66 69 LINALLOC init fi
003E    72 73 74 3D 25 70 20 63 68 75 6E 6B 3D 25 75 00 rst=%p chunk=%u.
004E                          L$307:
004E    4C 49 4E 41 4C 4C 4F 43 20 66 61 69 6C 2D 6E 6F LINALLOC fail-no
005E    2D 63 75 72 72 65 6E 74 20 73 69 7A 65 3D 25 6C -current size=%l
006E    75 20 63 68 75 6E 6B 73 3D 25 6C 64 20 75 73 65 u chunks=%ld use
007E    64 3D 25 6C 64 00                               d=%ld.
0084                          L$308:
0084    4C 49 4E 41 4C 4C 4F 43 20 66 61 69 6C 2D 6E 65 LINALLOC fail-ne
0094    77 2D 63 68 75 6E 6B 20 73 69 7A 65 3D 25 6C 75 w-chunk size=%lu
00A4    20 63 68 75 6E 6B 73 3D 25 6C 64 20 75 73 65 64  chunks=%ld used
00B4    3D 25 6C 64 20 63 68 75 6E 6B 3D 25 75 00       =%ld chunk=%u.
00C2                          L$309:
00C2    4C 49 4E 41 4C 4C 4F 43 20 6E 65 77 2D 63 68 75 LINALLOC new-chu
00D2    6E 6B 20 63 68 75 6E 6B 73 3D 25 6C 64 20 75 73 nk chunks=%ld us
00E2    65 64 3D 25 6C 64 20 72 65 71 75 65 73 74 3D 25 ed=%ld request=%
00F2    6C 75 20 63 68 75 6E 6B 3D 25 75 00             lu chunk=%u.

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
0012    75 04                     JNE         L$310 
0014    85 C0                     TEST        AX,AX 
0016    74 6F                     JE          L$312 
0018                          L$310:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 34 00                  MOV         AX,0x0034 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    85 D2                     TEST        DX,DX 
0026    75 04                     JNE         L$311 
0028    85 C0                     TEST        AX,AX 
002A    74 5F                     JE          L$313 
002C                          L$311:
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
0085    EB 04                     JMP         L$313 
0087                          L$312:
0087    31 C0                     XOR         AX,AX 
0089    31 D2                     XOR         DX,DX 
008B                          L$313:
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
0012    75 04                     JNE         L$314 
0014    85 C0                     TEST        AX,AX 
0016    74 40                     JE          L$316 
0018                          L$314:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 20 00                  MOV         AX,0x0020 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    85 D2                     TEST        DX,DX 
0026    75 04                     JNE         L$315 
0028    85 C0                     TEST        AX,AX 
002A    74 30                     JE          L$317 
002C                          L$315:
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
0056    EB 04                     JMP         L$317 
0058                          L$316:
0058    31 C0                     XOR         AX,AX 
005A    31 D2                     XOR         DX,DX 
005C                          L$317:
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
0018    75 04                     JNE         L$318 
001A    85 C0                     TEST        AX,AX 
001C    74 3C                     JE          L$322 
001E                          L$318:
001E    89 C3                     MOV         BX,AX 
0020    89 D1                     MOV         CX,DX 
0022    B8 26 00                  MOV         AX,0x0026 
0025    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
002A    89 C6                     MOV         SI,AX 
002C    89 D7                     MOV         DI,DX 
002E    85 D2                     TEST        DX,DX 
0030    75 04                     JNE         L$319 
0032    85 C0                     TEST        AX,AX 
0034    74 5F                     JE          L$326 
0036                          L$319:
0036    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
003A    74 04                     JE          L$320 
003C    B1 01                     MOV         CL,0x01 
003E    EB 02                     JMP         L$321 
0040                          L$320:
0040    30 C9                     XOR         CL,CL 
0042                          L$321:
0042    BB 0F 00                  MOV         BX,0x000f 
0045    89 F0                     MOV         AX,SI 
0047    89 FA                     MOV         DX,DI 
0049    9A 00 00 00 00            CALL        far Node::Node( Node::Type ) 
004E    89 C3                     MOV         BX,AX 
0050    8E DA                     MOV         DS,DX 
0052    84 C9                     TEST        CL,CL 
0054    74 06                     JE          L$323 
0056    B0 01                     MOV         AL,0x01 
0058    EB 04                     JMP         L$324 
005A                          L$322:
005A    EB 35                     JMP         L$325 
005C                          L$323:
005C    30 C0                     XOR         AL,AL 
005E                          L$324:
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
008F    EB 04                     JMP         L$326 
0091                          L$325:
0091    31 C0                     XOR         AX,AX 
0093    31 D2                     XOR         DX,DX 
0095                          L$326:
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
0011    75 08                     JNE         L$327 
0013    85 C0                     TEST        AX,AX 
0015    75 04                     JNE         L$327 
0017    31 C0                     XOR         AX,AX 
0019    31 D2                     XOR         DX,DX 
001B                          L$327:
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
0011    75 08                     JNE         L$328 
0013    85 C0                     TEST        AX,AX 
0015    75 04                     JNE         L$328 
0017    31 C0                     XOR         AX,AX 
0019    31 D2                     XOR         DX,DX 
001B                          L$328:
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
0012    75 04                     JNE         L$329 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$330 
0018                          L$329:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$331 
0026                          L$330:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$331:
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
0012    75 04                     JNE         L$332 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$333 
0018                          L$332:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$334 
0026                          L$333:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$334:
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
			Table_TEXT		0000190C
TableNode::Data far * far TableNode::Construct( Allocator far & )
			Table_TEXT		00000000
TableRowNode::Data far * far TableRowNode::Construct( Allocator far & )
			Table_TEXT		00001596
void far TableCellNode::ApplyStyle( Node far * )
			Table_TEXT		00001919
void far TableCellNode::BeginLayoutContext( Layout far &, Node far * )
			Table_TEXT		00001959
void far TableCellNode::Draw( DrawContext far &, Node far * )
			Table_TEXT		00001D39
void far TableCellNode::EndLayoutContext( Layout far &, Node far * )
			Table_TEXT		00001C44
void far TableNode::BeginLayoutContext( Layout far &, Node far * )
			Table_TEXT		000001D6
void far TableNode::Draw( DrawContext far &, Node far * )
			Table_TEXT		00000024
void far TableNode::EndLayoutContext( Layout far &, Node far * )
			Table_TEXT		0000039A
void far TableRowNode::ApplyStyle( Node far * )
			Table_TEXT		000018D3
void far TableRowNode::BeginLayoutContext( Layout far &, Node far * )
			Table_TEXT		0000159B
void far TableRowNode::EndLayoutContext( Layout far &, Node far * )
			Table_TEXT		0000179B
