Module: F:\DOS\MICROWEB\dev\src\Nodes\Table.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: Table_TEXT BYTE USE16 0000209B bytes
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
03AA    89 46 D6                  MOV         word ptr -0x2a[BP],AX 
03AD    8E D9                     MOV         DS,CX 
03AF    83 C3 2C                  ADD         BX,0x002c 
03B2    C4 3F                     LES         DI,dword ptr [BX] 
03B4    26 8B 55 08               MOV         DX,word ptr ES:0x8[DI] 
03B8    26 8B 45 0A               MOV         AX,word ptr ES:0xa[DI] 
03BC    85 C0                     TEST        AX,AX 
03BE    75 04                     JNE         L$22 
03C0    85 D2                     TEST        DX,DX 
03C2    74 0B                     JE          L$23 
03C4                          L$22:
03C4    89 D0                     MOV         AX,DX 
03C6    26 8B 55 0A               MOV         DX,word ptr ES:0xa[DI] 
03CA    89 07                     MOV         word ptr [BX],AX 
03CC    89 57 02                  MOV         word ptr 0x2[BX],DX 
03CF                          L$23:
03CF    8E 5E 88                  MOV         DS,word ptr -0x78[BP] 
03D2    8B 7E 8A                  MOV         DI,word ptr -0x76[BP] 
03D5    83 C7 14                  ADD         DI,0x0014 
03D8    C4 1D                     LES         BX,dword ptr [DI] 
03DA    26 8B 57 08               MOV         DX,word ptr ES:0x8[BX] 
03DE    26 8B 47 0A               MOV         AX,word ptr ES:0xa[BX] 
03E2    85 C0                     TEST        AX,AX 
03E4    75 04                     JNE         L$24 
03E6    85 D2                     TEST        DX,DX 
03E8    74 0B                     JE          L$25 
03EA                          L$24:
03EA    89 D0                     MOV         AX,DX 
03EC    26 8B 57 0A               MOV         DX,word ptr ES:0xa[BX] 
03F0    89 05                     MOV         word ptr [DI],AX 
03F2    89 55 02                  MOV         word ptr 0x2[DI],DX 
03F5                          L$25:
03F5    8E 5E D6                  MOV         DS,word ptr -0x2a[BP] 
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
041D    89 46 C2                  MOV         word ptr -0x3e[BP],AX 
0420    EB 34                     JMP         L$30 
0422                          L$26:
0422    E9 45 12                  JMP         L$246 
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
043A    8E 5E D6                  MOV         DS,word ptr -0x2a[BP] 
043D    FF 44 18                  INC         word ptr 0x18[SI] 
0440    3B 44 16                  CMP         AX,word ptr 0x16[SI] 
0443    7E 03                     JLE         L$29 
0445    89 44 16                  MOV         word ptr 0x16[SI],AX 
0448                          L$29:
0448    8E 5E C2                  MOV         DS,word ptr -0x3e[BP] 
044B    8B 47 18                  MOV         AX,word ptr 0x18[BX] 
044E    8B 7F 1A                  MOV         DI,word ptr 0x1a[BX] 
0451    89 C3                     MOV         BX,AX 
0453    89 7E C2                  MOV         word ptr -0x3e[BP],DI 
0456                          L$30:
0456    83 7E C2 00               CMP         word ptr -0x3e[BP],0x0000 
045A    75 04                     JNE         L$31 
045C    85 DB                     TEST        BX,BX 
045E    74 10                     JE          L$33 
0460                          L$31:
0460    31 C0                     XOR         AX,AX 
0462    8E 5E C2                  MOV         DS,word ptr -0x3e[BP] 
0465    8B 7F 1C                  MOV         DI,word ptr 0x1c[BX] 
0468    8B 4F 1E                  MOV         CX,word ptr 0x1e[BX] 
046B    EB C5                     JMP         L$28 
046D                          L$32:
046D    E9 91 07                  JMP         L$116 
0470                          L$33:
0470    8E 5E D6                  MOV         DS,word ptr -0x2a[BP] 
0473    8B 54 2A                  MOV         DX,word ptr 0x2a[SI] 
0476    8B 44 2C                  MOV         AX,word ptr 0x2c[SI] 
0479    85 C0                     TEST        AX,AX 
047B    75 4A                     JNE         L$36 
047D    85 D2                     TEST        DX,DX 
047F    75 46                     JNE         L$36 
0481    8B 44 18                  MOV         AX,word ptr 0x18[SI] 
0484    D1 E0                     SHL         AX,0x01 
0486    D1 E0                     SHL         AX,0x01 
0488    F7 64 16                  MUL         word ptr 0x16[SI] 
048B    89 C1                     MOV         CX,AX 
048D    36 8B 16 0E 00            MOV         DX,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0xe 
0492    89 D0                     MOV         AX,DX 
0494    81 FA 00 04               CMP         DX,0x0400 
0498    73 05                     JAE         L$34 
049A    B8 00 04                  MOV         AX,0x0400 
049D    EB 09                     JMP         L$35 
049F                          L$34:
049F    81 FA 00 40               CMP         DX,0x4000 
04A3    76 03                     JBE         L$35 
04A5    B8 00 40                  MOV         AX,0x4000 
04A8                          L$35:
04A8    2D 08 00                  SUB         AX,0x0008 
04AB    39 C1                     CMP         CX,AX 
04AD    76 43                     JBE         L$40 
04AF    36 C6 06 1C 00 01         MOV         byte ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x1c,0x01 
04B5    36 8B 16 0E 00            MOV         DX,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0xe 
04BA    89 D0                     MOV         AX,DX 
04BC    81 FA 00 04               CMP         DX,0x0400 
04C0    73 08                     JAE         L$37 
04C2    B8 00 04                  MOV         AX,0x0400 
04C5    EB 0C                     JMP         L$38 
04C7                          L$36:
04C7    E9 B5 02                  JMP         L$63 
04CA                          L$37:
04CA    81 FA 00 40               CMP         DX,0x4000 
04CE    76 03                     JBE         L$38 
04D0    B8 00 40                  MOV         AX,0x4000 
04D3                          L$38:
04D3    2D 08 00                  SUB         AX,0x0008 
04D6    50                        PUSH        AX 
04D7    31 C0                     XOR         AX,AX 
04D9    50                        PUSH        AX 
04DA    51                        PUSH        CX 
04DB    B8 00 00                  MOV         AX,Table_DATA2 
04DE    50                        PUSH        AX 
04DF    B8 00 00                  MOV         AX,offset L$328 
04E2    50                        PUSH        AX 
04E3    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
04E8    83 C4 0A                  ADD         SP,0x000a 
04EB                          L$39:
04EB    31 C0                     XOR         AX,AX 
04ED    31 DB                     XOR         BX,BX 
04EF    E9 84 02                  JMP         L$62 
04F2                          L$40:
04F2    36 8B 16 08 00            MOV         DX,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x8 
04F7    36 A1 0A 00               MOV         AX,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0xa 
04FB    85 C0                     TEST        AX,AX 
04FD    75 50                     JNE         L$44 
04FF    85 D2                     TEST        DX,DX 
0501    75 4C                     JNE         L$44 
0503    36 A1 0E 00               MOV         AX,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0xe 
0507    89 C7                     MOV         DI,AX 
0509    3D 00 04                  CMP         AX,0x0400 
050C    73 05                     JAE         L$41 
050E    BF 00 04                  MOV         DI,0x0400 
0511    EB 08                     JMP         L$42 
0513                          L$41:
0513    3D 00 40                  CMP         AX,0x4000 
0516    76 03                     JBE         L$42 
0518    BF 00 40                  MOV         DI,0x4000 
051B                          L$42:
051B    89 F8                     MOV         AX,DI 
051D    9A 00 00 00 00            CALL        void far * far operator new []( int unsigned ) 
0522    89 C3                     MOV         BX,AX 
0524    85 D2                     TEST        DX,DX 
0526    75 0A                     JNE         L$43 
0528    85 C0                     TEST        AX,AX 
052A    75 06                     JNE         L$43 
052C    31 C3                     XOR         BX,AX 
052E    31 FF                     XOR         DI,DI 
0530    EB 3B                     JMP         L$47 
0532                          L$43:
0532    89 46 EA                  MOV         word ptr -0x16[BP],AX 
0535    8E C2                     MOV         ES,DX 
0537    8E DA                     MOV         DS,DX 
0539    C7 07 00 00               MOV         word ptr [BX],0x0000 
053D    C7 47 02 00 00            MOV         word ptr 0x2[BX],0x0000 
0542    89 F8                     MOV         AX,DI 
0544    81 FF 00 04               CMP         DI,0x0400 
0548    73 08                     JAE         L$45 
054A    B8 00 04                  MOV         AX,0x0400 
054D    EB 0C                     JMP         L$46 
054F                          L$44:
054F    E9 A5 00                  JMP         L$50 
0552                          L$45:
0552    81 FF 00 40               CMP         DI,0x4000 
0556    76 03                     JBE         L$46 
0558    B8 00 40                  MOV         AX,0x4000 
055B                          L$46:
055B    2D 08 00                  SUB         AX,0x0008 
055E    8B 5E EA                  MOV         BX,word ptr -0x16[BP] 
0561    26 89 47 04               MOV         word ptr ES:0x4[BX],AX 
0565    26 C7 47 06 00 00         MOV         word ptr ES:0x6[BX],0x0000 
056B    8C C7                     MOV         DI,ES 
056D                          L$47:
056D    36 89 1E 04 00            MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x4,BX 
0572    36 89 3E 06 00            MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x6,DI 
0577    36 89 1E 08 00            MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x8,BX 
057C    36 89 3E 0A 00            MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0xa,DI 
0581    85 FF                     TEST        DI,DI 
0583    75 04                     JNE         L$48 
0585    85 DB                     TEST        BX,BX 
0587    74 3D                     JE          L$49 
0589                          L$48:
0589    B8 01 00                  MOV         AX,0x0001 
058C    36 A3 10 00               MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x10,AX 
0590    30 C0                     XOR         AL,AL 
0592    36 A3 12 00               MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x12,AX 
0596    8E DF                     MOV         DS,DI 
0598    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
059B    05 08 00                  ADD         AX,0x0008 
059E    8B 57 06                  MOV         DX,word ptr 0x6[BX] 
05A1    83 D2 00                  ADC         DX,0x0000 
05A4    36 A3 14 00               MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x14,AX 
05A8    36 89 16 16 00            MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x16,DX 
05AD    36 FF 36 0E 00            PUSH        word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0xe 
05B2    57                        PUSH        DI 
05B3    53                        PUSH        BX 
05B4    B8 00 00                  MOV         AX,Table_DATA2 
05B7    50                        PUSH        AX 
05B8    B8 2E 00                  MOV         AX,offset L$329 
05BB    50                        PUSH        AX 
05BC    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
05C1    83 C4 0A                  ADD         SP,0x000a 
05C4    EB 31                     JMP         L$50 
05C6                          L$49:
05C6    36 C6 06 1C 00 02         MOV         byte ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x1c,0x02 
05CC    36 FF 36 1A 00            PUSH        word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x1a 
05D1    36 FF 36 18 00            PUSH        word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x18 
05D6    36 FF 36 12 00            PUSH        word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x12 
05DB    36 FF 36 10 00            PUSH        word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x10 
05E0    31 C0                     XOR         AX,AX 
05E2    50                        PUSH        AX 
05E3    51                        PUSH        CX 
05E4    B8 00 00                  MOV         AX,Table_DATA2 
05E7    50                        PUSH        AX 
05E8    B8 4E 00                  MOV         AX,offset L$330 
05EB    50                        PUSH        AX 
05EC    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
05F1    83 C4 10                  ADD         SP,0x0010 
05F4    E9 F4 FE                  JMP         L$39 
05F7                          L$50:
05F7    36 C5 1E 08 00            LDS         BX,dword ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x8 
05FC    8D 47 08                  LEA         AX,0x8[BX] 
05FF    8C DF                     MOV         DI,DS 
0601    36 8B 16 0C 00            MOV         DX,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0xc 
0606    01 C2                     ADD         DX,AX 
0608    36 A1 0C 00               MOV         AX,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0xc 
060C    01 C8                     ADD         AX,CX 
060E    83 7F 06 00               CMP         word ptr 0x6[BX],0x0000 
0612    75 5E                     JNE         L$54 
0614    3B 47 04                  CMP         AX,word ptr 0x4[BX] 
0617    76 59                     JBE         L$54 
0619    8B 17                     MOV         DX,word ptr [BX] 
061B    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
061E    85 C0                     TEST        AX,AX 
0620    75 53                     JNE         L$55 
0622    85 D2                     TEST        DX,DX 
0624    75 4F                     JNE         L$55 
0626    36 A1 0E 00               MOV         AX,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0xe 
062A    89 C7                     MOV         DI,AX 
062C    3D 00 04                  CMP         AX,0x0400 
062F    73 05                     JAE         L$51 
0631    BF 00 04                  MOV         DI,0x0400 
0634    EB 08                     JMP         L$52 
0636                          L$51:
0636    3D 00 40                  CMP         AX,0x4000 
0639    76 03                     JBE         L$52 
063B    BF 00 40                  MOV         DI,0x4000 
063E                          L$52:
063E    89 F8                     MOV         AX,DI 
0640    9A 00 00 00 00            CALL        void far * far operator new []( int unsigned ) 
0645    89 C3                     MOV         BX,AX 
0647    85 D2                     TEST        DX,DX 
0649    75 0A                     JNE         L$53 
064B    85 C0                     TEST        AX,AX 
064D    75 06                     JNE         L$53 
064F    31 C0                     XOR         AX,AX 
0651    31 D2                     XOR         DX,DX 
0653    EB 40                     JMP         L$58 
0655                          L$53:
0655    89 46 E8                  MOV         word ptr -0x18[BP],AX 
0658    8E C2                     MOV         ES,DX 
065A    8E DA                     MOV         DS,DX 
065C    C7 07 00 00               MOV         word ptr [BX],0x0000 
0660    C7 47 02 00 00            MOV         word ptr 0x2[BX],0x0000 
0665    89 F8                     MOV         AX,DI 
0667    81 FF 00 04               CMP         DI,0x0400 
066B    73 0B                     JAE         L$56 
066D    B8 00 04                  MOV         AX,0x0400 
0670    EB 0F                     JMP         L$57 
0672                          L$54:
0672    E9 E2 00                  JMP         L$61 
0675                          L$55:
0675    E9 C0 00                  JMP         L$60 
0678                          L$56:
0678    81 FF 00 40               CMP         DI,0x4000 
067C    76 03                     JBE         L$57 
067E    B8 00 40                  MOV         AX,0x4000 
0681                          L$57:
0681    2D 08 00                  SUB         AX,0x0008 
0684    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
0687    26 89 47 04               MOV         word ptr ES:0x4[BX],AX 
068B    26 C7 47 06 00 00         MOV         word ptr ES:0x6[BX],0x0000 
0691    89 D8                     MOV         AX,BX 
0693    8C C2                     MOV         DX,ES 
0695                          L$58:
0695    36 C5 1E 08 00            LDS         BX,dword ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x8 
069A    89 07                     MOV         word ptr [BX],AX 
069C    89 57 02                  MOV         word ptr 0x2[BX],DX 
069F    36 C5 1E 08 00            LDS         BX,dword ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x8 
06A4    8B 17                     MOV         DX,word ptr [BX] 
06A6    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
06A9    85 C0                     TEST        AX,AX 
06AB    75 3A                     JNE         L$59 
06AD    85 D2                     TEST        DX,DX 
06AF    75 36                     JNE         L$59 
06B1    36 C6 06 1C 00 02         MOV         byte ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x1c,0x02 
06B7    36 FF 36 0E 00            PUSH        word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0xe 
06BC    36 FF 36 1A 00            PUSH        word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x1a 
06C1    36 FF 36 18 00            PUSH        word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x18 
06C6    36 FF 36 12 00            PUSH        word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x12 
06CB    36 FF 36 10 00            PUSH        word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x10 
06D0    31 C0                     XOR         AX,AX 
06D2    50                        PUSH        AX 
06D3    51                        PUSH        CX 
06D4    B8 00 00                  MOV         AX,Table_DATA2 
06D7    50                        PUSH        AX 
06D8    B8 84 00                  MOV         AX,offset L$331 
06DB    50                        PUSH        AX 
06DC    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
06E1    83 C4 12                  ADD         SP,0x0012 
06E4    E9 04 FE                  JMP         L$39 
06E7                          L$59:
06E7    36 83 06 10 00 01         ADD         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x10,0x0001 
06ED    36 83 16 12 00 00         ADC         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x12,0x0000 
06F3    C5 3F                     LDS         DI,dword ptr [BX] 
06F5    8B 55 04                  MOV         DX,word ptr 0x4[DI] 
06F8    83 C2 08                  ADD         DX,0x0008 
06FB    8B 45 06                  MOV         AX,word ptr 0x6[DI] 
06FE    15 00 00                  ADC         AX,0x0000 
0701    36 01 16 14 00            ADD         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x14,DX 
0706    36 11 06 16 00            ADC         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x16,AX 
070B    36 FF 36 0E 00            PUSH        word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0xe 
0710    31 C0                     XOR         AX,AX 
0712    50                        PUSH        AX 
0713    51                        PUSH        CX 
0714    36 FF 36 1A 00            PUSH        word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x1a 
0719    36 FF 36 18 00            PUSH        word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x18 
071E    36 FF 36 12 00            PUSH        word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x12 
0723    36 FF 36 10 00            PUSH        word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x10 
0728    B8 00 00                  MOV         AX,Table_DATA2 
072B    50                        PUSH        AX 
072C    B8 C2 00                  MOV         AX,offset L$332 
072F    50                        PUSH        AX 
0730    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0735    83 C4 12                  ADD         SP,0x0012 
0738                          L$60:
0738    36 C5 1E 08 00            LDS         BX,dword ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x8 
073D    8B 07                     MOV         AX,word ptr [BX] 
073F    8B 7F 02                  MOV         DI,word ptr 0x2[BX] 
0742    36 A3 08 00               MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x8,AX 
0746    36 89 3E 0A 00            MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0xa,DI 
074B    36 C7 06 0C 00 00 00      MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0xc,0x0000 
0752    89 C2                     MOV         DX,AX 
0754    83 C2 08                  ADD         DX,0x0008 
0757                          L$61:
0757    31 C0                     XOR         AX,AX 
0759    36 01 0E 18 00            ADD         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x18,CX 
075E    36 11 06 1A 00            ADC         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x1a,AX 
0763    36 01 0E 0C 00            ADD         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0xc,CX 
0768    B1 04                     MOV         CL,0x04 
076A    89 D3                     MOV         BX,DX 
076C    D3 EB                     SHR         BX,CL 
076E    01 FB                     ADD         BX,DI 
0770    89 D0                     MOV         AX,DX 
0772    30 F4                     XOR         AH,DH 
0774    24 0F                     AND         AL,0x0f 
0776                          L$62:
0776    8E 5E D6                  MOV         DS,word ptr -0x2a[BP] 
0779    89 44 2A                  MOV         word ptr 0x2a[SI],AX 
077C    89 5C 2C                  MOV         word ptr 0x2c[SI],BX 
077F                          L$63:
077F    8E 5E D6                  MOV         DS,word ptr -0x2a[BP] 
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
07D3    E9 B6 02                  JMP         L$93 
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
07EB    B8 00 00                  MOV         AX,offset L$328 
07EE    50                        PUSH        AX 
07EF    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
07F4    83 C4 0A                  ADD         SP,0x000a 
07F7                          L$69:
07F7    31 DB                     XOR         BX,BX 
07F9    31 C0                     XOR         AX,AX 
07FB    E9 85 02                  JMP         L$92 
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
083E    89 46 FE                  MOV         word ptr -0x2[BP],AX 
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
086A    8B 5E FE                  MOV         BX,word ptr -0x2[BP] 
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
08C4    B8 2E 00                  MOV         AX,offset L$329 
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
08F4    B8 4E 00                  MOV         AX,offset L$330 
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
0925    8B 07                     MOV         AX,word ptr [BX] 
0927    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
092A    85 D2                     TEST        DX,DX 
092C    75 53                     JNE         L$85 
092E    85 C0                     TEST        AX,AX 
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
0961    89 46 EE                  MOV         word ptr -0x12[BP],AX 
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
0990    8B 5E EE                  MOV         BX,word ptr -0x12[BP] 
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
09E4    B8 84 00                  MOV         AX,offset L$331 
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
0A38    B8 C2 00                  MOV         AX,offset L$332 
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
0A76    89 D0                     MOV         AX,DX 
0A78    D3 E8                     SHR         AX,CL 
0A7A    01 F8                     ADD         AX,DI 
0A7C    89 D3                     MOV         BX,DX 
0A7E    30 F7                     XOR         BH,DH 
0A80    80 E3 0F                  AND         BL,0x0f 
0A83                          L$92:
0A83    8E 5E D6                  MOV         DS,word ptr -0x2a[BP] 
0A86    89 5C 22                  MOV         word ptr 0x22[SI],BX 
0A89    89 44 24                  MOV         word ptr 0x24[SI],AX 
0A8C                          L$93:
0A8C    8E 5E D6                  MOV         DS,word ptr -0x2a[BP] 
0A8F    8B 44 2A                  MOV         AX,word ptr 0x2a[SI] 
0A92    8B 54 2C                  MOV         DX,word ptr 0x2c[SI] 
0A95    85 D2                     TEST        DX,DX 
0A97    75 04                     JNE         L$94 
0A99    85 C0                     TEST        AX,AX 
0A9B    74 0E                     JE          L$95 
0A9D                          L$94:
0A9D    8B 54 22                  MOV         DX,word ptr 0x22[SI] 
0AA0    8B 44 24                  MOV         AX,word ptr 0x24[SI] 
0AA3    85 C0                     TEST        AX,AX 
0AA5    75 2A                     JNE         L$97 
0AA7    85 D2                     TEST        DX,DX 
0AA9    75 26                     JNE         L$97 
0AAB                          L$95:
0AAB    8E 5E D6                  MOV         DS,word ptr -0x2a[BP] 
0AAE    C6 44 14 02               MOV         byte ptr 0x14[SI],0x02 
0AB2    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
0AB5    C7 47 07 00 00            MOV         word ptr 0x7[BX],0x0000 
0ABA    C7 47 09 00 00            MOV         word ptr 0x9[BX],0x0000 
0ABF    8E 5E 88                  MOV         DS,word ptr -0x78[BP] 
0AC2    8B 5E 8A                  MOV         BX,word ptr -0x76[BP] 
0AC5    83 7F 2A 00               CMP         word ptr 0x2a[BX],0x0000 
0AC9    7E 03                     JLE         L$96 
0ACB    FF 4F 2A                  DEC         word ptr 0x2a[BX] 
0ACE                          L$96:
0ACE    E9 FF 0B                  JMP         L$251 
0AD1                          L$97:
0AD1    31 C9                     XOR         CX,CX 
0AD3    EB 15                     JMP         L$99 
0AD5                          L$98:
0AD5    89 CB                     MOV         BX,CX 
0AD7    D1 E3                     SHL         BX,0x01 
0AD9    D1 E3                     SHL         BX,0x01 
0ADB    C5 44 2A                  LDS         AX,dword ptr 0x2a[SI] 
0ADE    01 C3                     ADD         BX,AX 
0AE0    C7 07 00 00               MOV         word ptr [BX],0x0000 
0AE4    C7 47 02 00 00            MOV         word ptr 0x2[BX],0x0000 
0AE9    41                        INC         CX 
0AEA                          L$99:
0AEA    8E 5E D6                  MOV         DS,word ptr -0x2a[BP] 
0AED    8B 44 18                  MOV         AX,word ptr 0x18[SI] 
0AF0    F7 6C 16                  IMUL        word ptr 0x16[SI] 
0AF3    39 C1                     CMP         CX,AX 
0AF5    7C DE                     JL          L$98 
0AF7    C7 46 A0 00 00            MOV         word ptr -0x60[BP],0x0000 
0AFC    8B 5C 26                  MOV         BX,word ptr 0x26[SI] 
0AFF    89 5E D2                  MOV         word ptr -0x2e[BP],BX 
0B02    8B 44 28                  MOV         AX,word ptr 0x28[SI] 
0B05    89 46 B8                  MOV         word ptr -0x48[BP],AX 
0B08    EB 18                     JMP         L$101 
0B0A                          L$100:
0B0A    8E 5E B8                  MOV         DS,word ptr -0x48[BP] 
0B0D    8B 5E D2                  MOV         BX,word ptr -0x2e[BP] 
0B10    8B 5F 18                  MOV         BX,word ptr 0x18[BX] 
0B13    8B 7E D2                  MOV         DI,word ptr -0x2e[BP] 
0B16    8B 45 1A                  MOV         AX,word ptr 0x1a[DI] 
0B19    89 5E D2                  MOV         word ptr -0x2e[BP],BX 
0B1C    89 46 B8                  MOV         word ptr -0x48[BP],AX 
0B1F    FF 46 A0                  INC         word ptr -0x60[BP] 
0B22                          L$101:
0B22    83 7E B8 00               CMP         word ptr -0x48[BP],0x0000 
0B26    75 06                     JNE         L$102 
0B28    83 7E D2 00               CMP         word ptr -0x2e[BP],0x0000 
0B2C    74 62                     JE          L$107 
0B2E                          L$102:
0B2E    31 C9                     XOR         CX,CX 
0B30    8E 5E B8                  MOV         DS,word ptr -0x48[BP] 
0B33    8B 5E D2                  MOV         BX,word ptr -0x2e[BP] 
0B36    8B 5F 1C                  MOV         BX,word ptr 0x1c[BX] 
0B39    8B 7E D2                  MOV         DI,word ptr -0x2e[BP] 
0B3C    8B 45 1E                  MOV         AX,word ptr 0x1e[DI] 
0B3F    EB 17                     JMP         L$104 
0B41                          L$103:
0B41    8E 5E A4                  MOV         DS,word ptr -0x5c[BP] 
0B44    89 4F 16                  MOV         word ptr 0x16[BX],CX 
0B47    8B 46 A0                  MOV         AX,word ptr -0x60[BP] 
0B4A    89 47 18                  MOV         word ptr 0x18[BX],AX 
0B4D    03 4F 1A                  ADD         CX,word ptr 0x1a[BX] 
0B50    8B 57 20                  MOV         DX,word ptr 0x20[BX] 
0B53    8B 47 22                  MOV         AX,word ptr 0x22[BX] 
0B56    89 D3                     MOV         BX,DX 
0B58                          L$104:
0B58    89 46 A4                  MOV         word ptr -0x5c[BP],AX 
0B5B    83 7E A4 00               CMP         word ptr -0x5c[BP],0x0000 
0B5F    75 04                     JNE         L$105 
0B61    85 DB                     TEST        BX,BX 
0B63    74 A5                     JE          L$100 
0B65                          L$105:
0B65    8E 5E D6                  MOV         DS,word ptr -0x2a[BP] 
0B68    3B 4C 16                  CMP         CX,word ptr 0x16[SI] 
0B6B    7D 25                     JGE         L$108 
0B6D    8B 46 A0                  MOV         AX,word ptr -0x60[BP] 
0B70    F7 6C 16                  IMUL        word ptr 0x16[SI] 
0B73    89 C2                     MOV         DX,AX 
0B75    01 CA                     ADD         DX,CX 
0B77    D1 E2                     SHL         DX,0x01 
0B79    D1 E2                     SHL         DX,0x01 
0B7B    C5 7C 2A                  LDS         DI,dword ptr 0x2a[SI] 
0B7E    01 D7                     ADD         DI,DX 
0B80    8B 05                     MOV         AX,word ptr [DI] 
0B82    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0B85    85 D2                     TEST        DX,DX 
0B87    75 04                     JNE         L$106 
0B89    85 C0                     TEST        AX,AX 
0B8B    74 05                     JE          L$108 
0B8D                          L$106:
0B8D    41                        INC         CX 
0B8E    EB D5                     JMP         L$105 
0B90                          L$107:
0B90    EB 6F                     JMP         L$116 
0B92                          L$108:
0B92    8E 5E D6                  MOV         DS,word ptr -0x2a[BP] 
0B95    3B 4C 16                  CMP         CX,word ptr 0x16[SI] 
0B98    75 03                     JNE         L$109 
0B9A    E9 6D FF                  JMP         L$100 
0B9D                          L$109:
0B9D    C7 46 98 00 00            MOV         word ptr -0x68[BP],0x0000 
0BA2    EB 3A                     JMP         L$113 
0BA4                          L$110:
0BA4    8B 46 A0                  MOV         AX,word ptr -0x60[BP] 
0BA7    03 46 98                  ADD         AX,word ptr -0x68[BP] 
0BAA    F7 6C 16                  IMUL        word ptr 0x16[SI] 
0BAD    01 C8                     ADD         AX,CX 
0BAF    03 46 9E                  ADD         AX,word ptr -0x62[BP] 
0BB2    D1 E0                     SHL         AX,0x01 
0BB4    D1 E0                     SHL         AX,0x01 
0BB6    C5 7C 2A                  LDS         DI,dword ptr 0x2a[SI] 
0BB9    01 C7                     ADD         DI,AX 
0BBB    89 1D                     MOV         word ptr [DI],BX 
0BBD    8B 46 A4                  MOV         AX,word ptr -0x5c[BP] 
0BC0    89 45 02                  MOV         word ptr 0x2[DI],AX 
0BC3    FF 46 9E                  INC         word ptr -0x62[BP] 
0BC6                          L$111:
0BC6    8B 46 9E                  MOV         AX,word ptr -0x62[BP] 
0BC9    8E 5E A4                  MOV         DS,word ptr -0x5c[BP] 
0BCC    3B 47 1A                  CMP         AX,word ptr 0x1a[BX] 
0BCF    7D 0A                     JGE         L$112 
0BD1    01 C8                     ADD         AX,CX 
0BD3    8E 5E D6                  MOV         DS,word ptr -0x2a[BP] 
0BD6    3B 44 16                  CMP         AX,word ptr 0x16[SI] 
0BD9    7C C9                     JL          L$110 
0BDB                          L$112:
0BDB    FF 46 98                  INC         word ptr -0x68[BP] 
0BDE                          L$113:
0BDE    8B 46 98                  MOV         AX,word ptr -0x68[BP] 
0BE1    8E 5E A4                  MOV         DS,word ptr -0x5c[BP] 
0BE4    3B 47 1C                  CMP         AX,word ptr 0x1c[BX] 
0BE7    7C 03                     JL          L$115 
0BE9                          L$114:
0BE9    E9 55 FF                  JMP         L$103 
0BEC                          L$115:
0BEC    8B 46 A0                  MOV         AX,word ptr -0x60[BP] 
0BEF    03 46 98                  ADD         AX,word ptr -0x68[BP] 
0BF2    8E 5E D6                  MOV         DS,word ptr -0x2a[BP] 
0BF5    3B 44 18                  CMP         AX,word ptr 0x18[SI] 
0BF8    7D EF                     JGE         L$114 
0BFA    C7 46 9E 00 00            MOV         word ptr -0x62[BP],0x0000 
0BFF    EB C5                     JMP         L$111 
0C01                          L$116:
0C01    31 C0                     XOR         AX,AX 
0C03    B1 03                     MOV         CL,0x03 
0C05    EB 1D                     JMP         L$118 
0C07                          L$117:
0C07    89 C3                     MOV         BX,AX 
0C09    D3 E3                     SHL         BX,CL 
0C0B    C5 54 22                  LDS         DX,dword ptr 0x22[SI] 
0C0E    01 D3                     ADD         BX,DX 
0C10    C7 07 00 00               MOV         word ptr [BX],0x0000 
0C14    C7 47 02 00 00            MOV         word ptr 0x2[BX],0x0000 
0C19    C7 47 04 00 00            MOV         word ptr 0x4[BX],0x0000 
0C1E    C7 47 06 00 00            MOV         word ptr 0x6[BX],0x0000 
0C23    40                        INC         AX 
0C24                          L$118:
0C24    8E 5E D6                  MOV         DS,word ptr -0x2a[BP] 
0C27    3B 44 16                  CMP         AX,word ptr 0x16[SI] 
0C2A    7C DB                     JL          L$117 
0C2C    8B 4C 16                  MOV         CX,word ptr 0x16[SI] 
0C2F    EB 06                     JMP         L$120 
0C31                          L$119:
0C31    8E 5E D6                  MOV         DS,word ptr -0x2a[BP] 
0C34    FF 4C 16                  DEC         word ptr 0x16[SI] 
0C37                          L$120:
0C37    49                        DEC         CX 
0C38    85 C9                     TEST        CX,CX 
0C3A    7C 60                     JL          L$127 
0C3C    30 C0                     XOR         AL,AL 
0C3E    8E 5E D6                  MOV         DS,word ptr -0x2a[BP] 
0C41    8B 5C 26                  MOV         BX,word ptr 0x26[SI] 
0C44    8B 54 28                  MOV         DX,word ptr 0x28[SI] 
0C47    89 56 C4                  MOV         word ptr -0x3c[BP],DX 
0C4A    EB 0B                     JMP         L$122 
0C4C                          L$121:
0C4C    8E 5E C4                  MOV         DS,word ptr -0x3c[BP] 
0C4F    C5 57 18                  LDS         DX,dword ptr 0x18[BX] 
0C52    89 D3                     MOV         BX,DX 
0C54    8C 5E C4                  MOV         word ptr -0x3c[BP],DS 
0C57                          L$122:
0C57    83 7E C4 00               CMP         word ptr -0x3c[BP],0x0000 
0C5B    75 04                     JNE         L$123 
0C5D    85 DB                     TEST        BX,BX 
0C5F    74 3D                     JE          L$128 
0C61                          L$123:
0C61    84 C0                     TEST        AL,AL 
0C63    75 39                     JNE         L$128 
0C65    8E 5E C4                  MOV         DS,word ptr -0x3c[BP] 
0C68    8B 7F 1C                  MOV         DI,word ptr 0x1c[BX] 
0C6B    8B 57 1E                  MOV         DX,word ptr 0x1e[BX] 
0C6E    EB 0F                     JMP         L$125 
0C70                          L$124:
0C70    8E 5E 9C                  MOV         DS,word ptr -0x64[BP] 
0C73    8B 55 20                  MOV         DX,word ptr 0x20[DI] 
0C76    89 56 D8                  MOV         word ptr -0x28[BP],DX 
0C79    8B 55 22                  MOV         DX,word ptr 0x22[DI] 
0C7C    8B 7E D8                  MOV         DI,word ptr -0x28[BP] 
0C7F                          L$125:
0C7F    89 56 9C                  MOV         word ptr -0x64[BP],DX 
0C82    83 7E 9C 00               CMP         word ptr -0x64[BP],0x0000 
0C86    75 04                     JNE         L$126 
0C88    85 FF                     TEST        DI,DI 
0C8A    74 C0                     JE          L$121 
0C8C                          L$126:
0C8C    84 C0                     TEST        AL,AL 
0C8E    75 BC                     JNE         L$121 
0C90    8E 5E 9C                  MOV         DS,word ptr -0x64[BP] 
0C93    3B 4D 16                  CMP         CX,word ptr 0x16[DI] 
0C96    75 D8                     JNE         L$124 
0C98    B0 01                     MOV         AL,0x01 
0C9A    EB D4                     JMP         L$124 
0C9C                          L$127:
0C9C    EB 04                     JMP         L$129 
0C9E                          L$128:
0C9E    84 C0                     TEST        AL,AL 
0CA0    74 8F                     JE          L$119 
0CA2                          L$129:
0CA2    8E 5E 88                  MOV         DS,word ptr -0x78[BP] 
0CA5    8B 7E 8A                  MOV         DI,word ptr -0x76[BP] 
0CA8    83 C7 2C                  ADD         DI,0x002c 
0CAB    C5 1D                     LDS         BX,dword ptr [DI] 
0CAD    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
0CB0    2B 07                     SUB         AX,word ptr [BX] 
0CB2    89 46 C0                  MOV         word ptr -0x40[BP],AX 
0CB5    8E 5E D6                  MOV         DS,word ptr -0x2a[BP] 
0CB8    8D 5C 32                  LEA         BX,0x32[SI] 
0CBB    83 3F 00                  CMP         word ptr [BX],0x0000 
0CBE    74 11                     JE          L$130 
0CC0    8B 5C 32                  MOV         BX,word ptr 0x32[SI] 
0CC3    8B 46 8A                  MOV         AX,word ptr -0x76[BP] 
0CC6    8B 56 88                  MOV         DX,word ptr -0x78[BP] 
0CC9    9A 00 00 00 00            CALL        int far Layout::CalculateWidth( ExplicitDimension ) 
0CCE    89 46 C0                  MOV         word ptr -0x40[BP],AX 
0CD1                          L$130:
0CD1    C7 46 C6 00 00            MOV         word ptr -0x3a[BP],0x0000 
0CD6    EB 09                     JMP         L$132 
0CD8                          L$131:
0CD8    FF 46 C6                  INC         word ptr -0x3a[BP] 
0CDB    83 7E C6 02               CMP         word ptr -0x3a[BP],0x0002 
0CDF    7D 40                     JGE         L$136 
0CE1                          L$132:
0CE1    8E 5E D6                  MOV         DS,word ptr -0x2a[BP] 
0CE4    8B 5C 26                  MOV         BX,word ptr 0x26[SI] 
0CE7    89 5E 8E                  MOV         word ptr -0x72[BP],BX 
0CEA    8B 44 28                  MOV         AX,word ptr 0x28[SI] 
0CED    EB 12                     JMP         L$134 
0CEF                          L$133:
0CEF    8E 5E C8                  MOV         DS,word ptr -0x38[BP] 
0CF2    8B 5E 8E                  MOV         BX,word ptr -0x72[BP] 
0CF5    8B 5F 18                  MOV         BX,word ptr 0x18[BX] 
0CF8    8B 7E 8E                  MOV         DI,word ptr -0x72[BP] 
0CFB    8B 45 1A                  MOV         AX,word ptr 0x1a[DI] 
0CFE    89 5E 8E                  MOV         word ptr -0x72[BP],BX 
0D01                          L$134:
0D01    89 46 C8                  MOV         word ptr -0x38[BP],AX 
0D04    83 7E C8 00               CMP         word ptr -0x38[BP],0x0000 
0D08    75 06                     JNE         L$135 
0D0A    83 7E 8E 00               CMP         word ptr -0x72[BP],0x0000 
0D0E    74 C8                     JE          L$131 
0D10                          L$135:
0D10    8E 5E C8                  MOV         DS,word ptr -0x38[BP] 
0D13    8B 5E 8E                  MOV         BX,word ptr -0x72[BP] 
0D16    8B 7F 1C                  MOV         DI,word ptr 0x1c[BX] 
0D19    8B 47 1E                  MOV         AX,word ptr 0x1e[BX] 
0D1C    89 46 94                  MOV         word ptr -0x6c[BP],AX 
0D1F    EB 11                     JMP         L$138 
0D21                          L$136:
0D21    E9 36 02                  JMP         L$165 
0D24                          L$137:
0D24    8E 5E 94                  MOV         DS,word ptr -0x6c[BP] 
0D27    8B 45 20                  MOV         AX,word ptr 0x20[DI] 
0D2A    8B 55 22                  MOV         DX,word ptr 0x22[DI] 
0D2D    89 C7                     MOV         DI,AX 
0D2F    89 56 94                  MOV         word ptr -0x6c[BP],DX 
0D32                          L$138:
0D32    83 7E 94 00               CMP         word ptr -0x6c[BP],0x0000 
0D36    75 04                     JNE         L$139 
0D38    85 FF                     TEST        DI,DI 
0D3A    74 B3                     JE          L$133 
0D3C                          L$139:
0D3C    83 7E C6 00               CMP         word ptr -0x3a[BP],0x0000 
0D40    75 09                     JNE         L$140 
0D42    8E 5E 94                  MOV         DS,word ptr -0x6c[BP] 
0D45    83 7D 1A 01               CMP         word ptr 0x1a[DI],0x0001 
0D49    7F D9                     JG          L$137 
0D4B                          L$140:
0D4B    83 7E C6 01               CMP         word ptr -0x3a[BP],0x0001 
0D4F    75 09                     JNE         L$141 
0D51    8E 5E 94                  MOV         DS,word ptr -0x6c[BP] 
0D54    83 7D 1A 01               CMP         word ptr 0x1a[DI],0x0001 
0D58    74 CA                     JE          L$137 
0D5A                          L$141:
0D5A    8E 5E D6                  MOV         DS,word ptr -0x2a[BP] 
0D5D    8B 44 1C                  MOV         AX,word ptr 0x1c[SI] 
0D60    D1 E0                     SHL         AX,0x01 
0D62    8E 5E 94                  MOV         DS,word ptr -0x6c[BP] 
0D65    8B 55 07                  MOV         DX,word ptr 0x7[DI] 
0D68    01 C2                     ADD         DX,AX 
0D6A    89 56 CA                  MOV         word ptr -0x36[BP],DX 
0D6D    31 C0                     XOR         AX,AX 
0D6F    89 46 AA                  MOV         word ptr -0x56[BP],AX 
0D72    89 46 96                  MOV         word ptr -0x6a[BP],AX 
0D75    8D 5D 24                  LEA         BX,0x24[DI] 
0D78    83 3F 00                  CMP         word ptr [BX],0x0000 
0D7B    74 4F                     JE          L$145 
0D7D    8D 5D 24                  LEA         BX,0x24[DI] 
0D80    83 3F 00                  CMP         word ptr [BX],0x0000 
0D83    7D 10                     JGE         L$143 
0D85    8D 5D 24                  LEA         BX,0x24[DI] 
0D88    8B 07                     MOV         AX,word ptr [BX] 
0D8A    85 C0                     TEST        AX,AX 
0D8C    7D 02                     JGE         L$142 
0D8E    F7 D8                     NEG         AX 
0D90                          L$142:
0D90    89 46 96                  MOV         word ptr -0x6a[BP],AX 
0D93    EB 37                     JMP         L$145 
0D95                          L$143:
0D95    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
0D9A    C5 47 10                  LDS         AX,dword ptr 0x10[BX] 
0D9D    89 C3                     MOV         BX,AX 
0D9F    8B 47 0E                  MOV         AX,word ptr 0xe[BX] 
0DA2    99                        CWD         
0DA3    89 46 E0                  MOV         word ptr -0x20[BP],AX 
0DA6    89 D1                     MOV         CX,DX 
0DA8    8E 5E 94                  MOV         DS,word ptr -0x6c[BP] 
0DAB    8D 5D 24                  LEA         BX,0x24[DI] 
0DAE    8B 07                     MOV         AX,word ptr [BX] 
0DB0    85 C0                     TEST        AX,AX 
0DB2    7D 02                     JGE         L$144 
0DB4    F7 D8                     NEG         AX 
0DB6                          L$144:
0DB6    99                        CWD         
0DB7    8B 5E E0                  MOV         BX,word ptr -0x20[BP] 
0DBA    9A 00 00 00 00            CALL        __I4M 
0DBF    BB 64 00                  MOV         BX,0x0064 
0DC2    31 C9                     XOR         CX,CX 
0DC4    9A 00 00 00 00            CALL        __I4D 
0DC9    89 46 AA                  MOV         word ptr -0x56[BP],AX 
0DCC                          L$145:
0DCC    8B 46 CA                  MOV         AX,word ptr -0x36[BP] 
0DCF    3B 46 C0                  CMP         AX,word ptr -0x40[BP] 
0DD2    7E 06                     JLE         L$146 
0DD4    8B 46 C0                  MOV         AX,word ptr -0x40[BP] 
0DD7    89 46 CA                  MOV         word ptr -0x36[BP],AX 
0DDA                          L$146:
0DDA    8B 46 AA                  MOV         AX,word ptr -0x56[BP] 
0DDD    3B 46 C0                  CMP         AX,word ptr -0x40[BP] 
0DE0    7E 06                     JLE         L$147 
0DE2    8B 46 C0                  MOV         AX,word ptr -0x40[BP] 
0DE5    89 46 AA                  MOV         word ptr -0x56[BP],AX 
0DE8                          L$147:
0DE8    83 7E C6 00               CMP         word ptr -0x3a[BP],0x0000 
0DEC    75 63                     JNE         L$152 
0DEE    B1 03                     MOV         CL,0x03 
0DF0    8E 5E 94                  MOV         DS,word ptr -0x6c[BP] 
0DF3    8B 5D 16                  MOV         BX,word ptr 0x16[DI] 
0DF6    D3 E3                     SHL         BX,CL 
0DF8    8E 5E D6                  MOV         DS,word ptr -0x2a[BP] 
0DFB    C5 44 22                  LDS         AX,dword ptr 0x22[SI] 
0DFE    01 C3                     ADD         BX,AX 
0E00    8B 07                     MOV         AX,word ptr [BX] 
0E02    3B 46 CA                  CMP         AX,word ptr -0x36[BP] 
0E05    7D 05                     JGE         L$148 
0E07    8B 46 CA                  MOV         AX,word ptr -0x36[BP] 
0E0A    89 07                     MOV         word ptr [BX],AX 
0E0C                          L$148:
0E0C    B1 03                     MOV         CL,0x03 
0E0E    8E 5E 94                  MOV         DS,word ptr -0x6c[BP] 
0E11    8B 5D 16                  MOV         BX,word ptr 0x16[DI] 
0E14    D3 E3                     SHL         BX,CL 
0E16    8E 5E D6                  MOV         DS,word ptr -0x2a[BP] 
0E19    C5 44 22                  LDS         AX,dword ptr 0x22[SI] 
0E1C    01 C3                     ADD         BX,AX 
0E1E    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
0E21    3B 46 96                  CMP         AX,word ptr -0x6a[BP] 
0E24    7D 06                     JGE         L$149 
0E26    8B 46 96                  MOV         AX,word ptr -0x6a[BP] 
0E29    89 47 06                  MOV         word ptr 0x6[BX],AX 
0E2C                          L$149:
0E2C    B1 03                     MOV         CL,0x03 
0E2E    8E 5E 94                  MOV         DS,word ptr -0x6c[BP] 
0E31    8B 45 16                  MOV         AX,word ptr 0x16[DI] 
0E34    D3 E0                     SHL         AX,CL 
0E36    8E 5E D6                  MOV         DS,word ptr -0x2a[BP] 
0E39    C5 5C 22                  LDS         BX,dword ptr 0x22[SI] 
0E3C    01 C3                     ADD         BX,AX 
0E3E    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
0E41    3B 46 AA                  CMP         AX,word ptr -0x56[BP] 
0E44    7C 03                     JL          L$151 
0E46                          L$150:
0E46    E9 DB FE                  JMP         L$137 
0E49                          L$151:
0E49    8B 46 AA                  MOV         AX,word ptr -0x56[BP] 
0E4C    89 47 04                  MOV         word ptr 0x4[BX],AX 
0E4F    EB F5                     JMP         L$150 
0E51                          L$152:
0E51    8E 5E 94                  MOV         DS,word ptr -0x6c[BP] 
0E54    8B 55 1A                  MOV         DX,word ptr 0x1a[DI] 
0E57    4A                        DEC         DX 
0E58    8E 5E D6                  MOV         DS,word ptr -0x2a[BP] 
0E5B    8B 44 1A                  MOV         AX,word ptr 0x1a[SI] 
0E5E    F7 EA                     IMUL        DX 
0E60    89 46 CC                  MOV         word ptr -0x34[BP],AX 
0E63    31 C0                     XOR         AX,AX 
0E65    89 46 DA                  MOV         word ptr -0x26[BP],AX 
0E68    89 46 B6                  MOV         word ptr -0x4a[BP],AX 
0E6B    B1 03                     MOV         CL,0x03 
0E6D    EB 21                     JMP         L$154 
0E6F                          L$153:
0E6F    8B 5D 16                  MOV         BX,word ptr 0x16[DI] 
0E72    01 C3                     ADD         BX,AX 
0E74    D3 E3                     SHL         BX,CL 
0E76    8E 5E D6                  MOV         DS,word ptr -0x2a[BP] 
0E79    C5 54 22                  LDS         DX,dword ptr 0x22[SI] 
0E7C    01 D3                     ADD         BX,DX 
0E7E    8B 17                     MOV         DX,word ptr [BX] 
0E80    01 56 CC                  ADD         word ptr -0x34[BP],DX 
0E83    8B 57 06                  MOV         DX,word ptr 0x6[BX] 
0E86    01 56 DA                  ADD         word ptr -0x26[BP],DX 
0E89    8B 57 04                  MOV         DX,word ptr 0x4[BX] 
0E8C    01 56 B6                  ADD         word ptr -0x4a[BP],DX 
0E8F    40                        INC         AX 
0E90                          L$154:
0E90    8E 5E 94                  MOV         DS,word ptr -0x6c[BP] 
0E93    3B 45 1A                  CMP         AX,word ptr 0x1a[DI] 
0E96    7C D7                     JL          L$153 
0E98    8B 46 CC                  MOV         AX,word ptr -0x34[BP] 
0E9B    3B 46 CA                  CMP         AX,word ptr -0x36[BP] 
0E9E    7D 36                     JGE         L$157 
0EA0    C7 46 A2 00 00            MOV         word ptr -0x5e[BP],0x0000 
0EA5    B1 03                     MOV         CL,0x03 
0EA7    8E 46 94                  MOV         ES,word ptr -0x6c[BP] 
0EAA    EB 1F                     JMP         L$156 
0EAC                          L$155:
0EAC    8B 5D 16                  MOV         BX,word ptr 0x16[DI] 
0EAF    01 C3                     ADD         BX,AX 
0EB1    D3 E3                     SHL         BX,CL 
0EB3    8E 5E D6                  MOV         DS,word ptr -0x2a[BP] 
0EB6    C5 44 22                  LDS         AX,dword ptr 0x22[SI] 
0EB9    01 C3                     ADD         BX,AX 
0EBB    8B 46 CA                  MOV         AX,word ptr -0x36[BP] 
0EBE    2B 46 CC                  SUB         AX,word ptr -0x34[BP] 
0EC1    99                        CWD         
0EC2    26 F7 7D 1A               IDIV        word ptr ES:0x1a[DI] 
0EC6    01 07                     ADD         word ptr [BX],AX 
0EC8    FF 46 A2                  INC         word ptr -0x5e[BP] 
0ECB                          L$156:
0ECB    8B 46 A2                  MOV         AX,word ptr -0x5e[BP] 
0ECE    8E 5E 94                  MOV         DS,word ptr -0x6c[BP] 
0ED1    3B 45 1A                  CMP         AX,word ptr 0x1a[DI] 
0ED4    7C D6                     JL          L$155 
0ED6                          L$157:
0ED6    8B 46 DA                  MOV         AX,word ptr -0x26[BP] 
0ED9    3B 46 96                  CMP         AX,word ptr -0x6a[BP] 
0EDC    7D 38                     JGE         L$160 
0EDE    C7 46 90 00 00            MOV         word ptr -0x70[BP],0x0000 
0EE3    B1 03                     MOV         CL,0x03 
0EE5    8E 46 94                  MOV         ES,word ptr -0x6c[BP] 
0EE8    EB 21                     JMP         L$159 
0EEA                          L$158:
0EEA    8B 45 16                  MOV         AX,word ptr 0x16[DI] 
0EED    03 46 90                  ADD         AX,word ptr -0x70[BP] 
0EF0    D3 E0                     SHL         AX,CL 
0EF2    8E 5E D6                  MOV         DS,word ptr -0x2a[BP] 
0EF5    C5 5C 22                  LDS         BX,dword ptr 0x22[SI] 
0EF8    01 C3                     ADD         BX,AX 
0EFA    8B 46 96                  MOV         AX,word ptr -0x6a[BP] 
0EFD    2B 46 DA                  SUB         AX,word ptr -0x26[BP] 
0F00    99                        CWD         
0F01    26 F7 7D 1A               IDIV        word ptr ES:0x1a[DI] 
0F05    01 47 06                  ADD         word ptr 0x6[BX],AX 
0F08    FF 46 90                  INC         word ptr -0x70[BP] 
0F0B                          L$159:
0F0B    8B 46 90                  MOV         AX,word ptr -0x70[BP] 
0F0E    8E 5E 94                  MOV         DS,word ptr -0x6c[BP] 
0F11    3B 45 1A                  CMP         AX,word ptr 0x1a[DI] 
0F14    7C D4                     JL          L$158 
0F16                          L$160:
0F16    8B 46 B6                  MOV         AX,word ptr -0x4a[BP] 
0F19    3B 46 AA                  CMP         AX,word ptr -0x56[BP] 
0F1C    7C 03                     JL          L$162 
0F1E                          L$161:
0F1E    E9 03 FE                  JMP         L$137 
0F21                          L$162:
0F21    C7 46 8C 00 00            MOV         word ptr -0x74[BP],0x0000 
0F26    B1 03                     MOV         CL,0x03 
0F28    8E 46 94                  MOV         ES,word ptr -0x6c[BP] 
0F2B    EB 20                     JMP         L$164 
0F2D                          L$163:
0F2D    8B 5D 16                  MOV         BX,word ptr 0x16[DI] 
0F30    01 C3                     ADD         BX,AX 
0F32    D3 E3                     SHL         BX,CL 
0F34    8E 5E D6                  MOV         DS,word ptr -0x2a[BP] 
0F37    C5 54 22                  LDS         DX,dword ptr 0x22[SI] 
0F3A    01 D3                     ADD         BX,DX 
0F3C    8B 46 AA                  MOV         AX,word ptr -0x56[BP] 
0F3F    2B 46 B6                  SUB         AX,word ptr -0x4a[BP] 
0F42    99                        CWD         
0F43    26 F7 7D 1A               IDIV        word ptr ES:0x1a[DI] 
0F47    01 47 04                  ADD         word ptr 0x4[BX],AX 
0F4A    FF 46 8C                  INC         word ptr -0x74[BP] 
0F4D                          L$164:
0F4D    8B 46 8C                  MOV         AX,word ptr -0x74[BP] 
0F50    8E 5E 94                  MOV         DS,word ptr -0x6c[BP] 
0F53    3B 45 1A                  CMP         AX,word ptr 0x1a[DI] 
0F56    7C D5                     JL          L$163 
0F58    EB C4                     JMP         L$161 
0F5A                          L$165:
0F5A    8E 5E D6                  MOV         DS,word ptr -0x2a[BP] 
0F5D    C7 44 20 00 00            MOV         word ptr 0x20[SI],0x0000 
0F62    8B 44 16                  MOV         AX,word ptr 0x16[SI] 
0F65    40                        INC         AX 
0F66    F7 6C 1A                  IMUL        word ptr 0x1a[SI] 
0F69    89 46 F6                  MOV         word ptr -0xa[BP],AX 
0F6C    8D 5C 32                  LEA         BX,0x32[SI] 
0F6F    8B 07                     MOV         AX,word ptr [BX] 
0F71    85 C0                     TEST        AX,AX 
0F73    75 6B                     JNE         L$172 
0F75    89 46 92                  MOV         word ptr -0x6e[BP],AX 
0F78    8E 5E 88                  MOV         DS,word ptr -0x78[BP] 
0F7B    8B 5E 8A                  MOV         BX,word ptr -0x76[BP] 
0F7E    83 C3 2C                  ADD         BX,0x002c 
0F81    C5 3F                     LDS         DI,dword ptr [BX] 
0F83    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
0F86    2B 05                     SUB         AX,word ptr [DI] 
0F88    2B 46 F6                  SUB         AX,word ptr -0xa[BP] 
0F8B    89 46 E4                  MOV         word ptr -0x1c[BP],AX 
0F8E    85 C0                     TEST        AX,AX 
0F90    7D 05                     JGE         L$166 
0F92    C7 46 E4 00 00            MOV         word ptr -0x1c[BP],0x0000 
0F97                          L$166:
0F97    31 C0                     XOR         AX,AX 
0F99    EB 20                     JMP         L$169 
0F9B                          L$167:
0F9B    83 7F 06 00               CMP         word ptr 0x6[BX],0x0000 
0F9F    74 3B                     JE          L$171 
0FA1    C7 47 02 00 00            MOV         word ptr 0x2[BX],0x0000 
0FA6                          L$168:
0FA6    B1 03                     MOV         CL,0x03 
0FA8    89 C2                     MOV         DX,AX 
0FAA    D3 E2                     SHL         DX,CL 
0FAC    8E 5E D6                  MOV         DS,word ptr -0x2a[BP] 
0FAF    C5 5C 22                  LDS         BX,dword ptr 0x22[SI] 
0FB2    01 D3                     ADD         BX,DX 
0FB4    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
0FB7    01 56 92                  ADD         word ptr -0x6e[BP],DX 
0FBA    40                        INC         AX 
0FBB                          L$169:
0FBB    8E 5E D6                  MOV         DS,word ptr -0x2a[BP] 
0FBE    3B 44 16                  CMP         AX,word ptr 0x16[SI] 
0FC1    7D 20                     JGE         L$173 
0FC3    B1 03                     MOV         CL,0x03 
0FC5    89 C3                     MOV         BX,AX 
0FC7    D3 E3                     SHL         BX,CL 
0FC9    C5 4C 22                  LDS         CX,dword ptr 0x22[SI] 
0FCC    01 CB                     ADD         BX,CX 
0FCE    83 7F 04 00               CMP         word ptr 0x4[BX],0x0000 
0FD2    74 C7                     JE          L$167 
0FD4    8B 57 04                  MOV         DX,word ptr 0x4[BX] 
0FD7                          L$170:
0FD7    89 57 02                  MOV         word ptr 0x2[BX],DX 
0FDA    EB CA                     JMP         L$168 
0FDC                          L$171:
0FDC    8B 17                     MOV         DX,word ptr [BX] 
0FDE    EB F7                     JMP         L$170 
0FE0                          L$172:
0FE0    E9 CD 00                  JMP         L$186 
0FE3                          L$173:
0FE3    C7 46 FC 00 00            MOV         word ptr -0x4[BP],0x0000 
0FE8    EB 03                     JMP         L$175 
0FEA                          L$174:
0FEA    FF 46 FC                  INC         word ptr -0x4[BP] 
0FED                          L$175:
0FED    8E 5E D6                  MOV         DS,word ptr -0x2a[BP] 
0FF0    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
0FF3    3B 44 16                  CMP         AX,word ptr 0x16[SI] 
0FF6    7D 09                     JGE         L$176 
0FF8    30 ED                     XOR         CH,CH 
0FFA    C7 46 A8 00 00            MOV         word ptr -0x58[BP],0x0000 
0FFF    EB 44                     JMP         L$180 
1001                          L$176:
1001    E9 95 00                  JMP         L$185 
1004                          L$177:
1004    8B 46 92                  MOV         AX,word ptr -0x6e[BP] 
1007    99                        CWD         
1008    89 C3                     MOV         BX,AX 
100A    89 D1                     MOV         CX,DX 
100C    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
100F    8B 56 D0                  MOV         DX,word ptr -0x30[BP] 
1012    9A 00 00 00 00            CALL        __I4M 
1017    BB 64 00                  MOV         BX,0x0064 
101A    2B 5E EC                  SUB         BX,word ptr -0x14[BP] 
101D    B9 00 00                  MOV         CX,0x0000 
1020    1B 4E D0                  SBB         CX,word ptr -0x30[BP] 
1023    9A 00 00 00 00            CALL        __I4D 
1028                          L$178:
1028    89 45 02                  MOV         word ptr 0x2[DI],AX 
102B    B1 03                     MOV         CL,0x03 
102D    8B 56 A8                  MOV         DX,word ptr -0x58[BP] 
1030    D3 E2                     SHL         DX,CL 
1032    8E 5E D6                  MOV         DS,word ptr -0x2a[BP] 
1035    C5 5C 22                  LDS         BX,dword ptr 0x22[SI] 
1038    01 D3                     ADD         BX,DX 
103A    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
103D    01 46 92                  ADD         word ptr -0x6e[BP],AX 
1040    B5 01                     MOV         CH,0x01 
1042                          L$179:
1042    FF 46 A8                  INC         word ptr -0x58[BP] 
1045                          L$180:
1045    8B 46 A8                  MOV         AX,word ptr -0x58[BP] 
1048    8E 5E D6                  MOV         DS,word ptr -0x2a[BP] 
104B    3B 44 16                  CMP         AX,word ptr 0x16[SI] 
104E    7D 42                     JGE         L$184 
1050    B1 03                     MOV         CL,0x03 
1052    89 C3                     MOV         BX,AX 
1054    D3 E3                     SHL         BX,CL 
1056    C5 7C 22                  LDS         DI,dword ptr 0x22[SI] 
1059    01 DF                     ADD         DI,BX 
105B    8B 45 06                  MOV         AX,word ptr 0x6[DI] 
105E    85 C0                     TEST        AX,AX 
1060    74 E0                     JE          L$179 
1062    F7 6E 92                  IMUL        word ptr -0x6e[BP] 
1065    99                        CWD         
1066    BB 64 00                  MOV         BX,0x0064 
1069    F7 FB                     IDIV        BX 
106B    3B 45 02                  CMP         AX,word ptr 0x2[DI] 
106E    74 D2                     JE          L$179 
1070    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
1073    29 46 92                  SUB         word ptr -0x6e[BP],AX 
1076    8B 45 06                  MOV         AX,word ptr 0x6[DI] 
1079    99                        CWD         
107A    89 46 EC                  MOV         word ptr -0x14[BP],AX 
107D    89 56 D0                  MOV         word ptr -0x30[BP],DX 
1080    85 D2                     TEST        DX,DX 
1082    7F 09                     JG          L$183 
1084    74 03                     JE          L$182 
1086                          L$181:
1086    E9 7B FF                  JMP         L$177 
1089                          L$182:
1089    39 D8                     CMP         AX,BX 
108B    72 F9                     JB          L$181 
108D                          L$183:
108D    8B 46 92                  MOV         AX,word ptr -0x6e[BP] 
1090    EB 96                     JMP         L$178 
1092                          L$184:
1092    84 ED                     TEST        CH,CH 
1094    74 03                     JE          L$185 
1096    E9 51 FF                  JMP         L$174 
1099                          L$185:
1099    8B 46 92                  MOV         AX,word ptr -0x6e[BP] 
109C    3B 46 E4                  CMP         AX,word ptr -0x1c[BP] 
109F    7F 0F                     JG          L$186 
10A1    8E 5E D6                  MOV         DS,word ptr -0x2a[BP] 
10A4    03 46 F6                  ADD         AX,word ptr -0xa[BP] 
10A7    89 44 20                  MOV         word ptr 0x20[SI],AX 
10AA    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
10AD    89 47 07                  MOV         word ptr 0x7[BX],AX 
10B0                          L$186:
10B0    8E 5E D6                  MOV         DS,word ptr -0x2a[BP] 
10B3    8D 5C 32                  LEA         BX,0x32[SI] 
10B6    83 3F 00                  CMP         word ptr [BX],0x0000 
10B9    75 06                     JNE         L$187 
10BB    83 7C 20 00               CMP         word ptr 0x20[SI],0x0000 
10BF    75 1B                     JNE         L$188 
10C1                          L$187:
10C1    8E 5E D6                  MOV         DS,word ptr -0x2a[BP] 
10C4    8D 5C 32                  LEA         BX,0x32[SI] 
10C7    83 3F 00                  CMP         word ptr [BX],0x0000 
10CA    74 13                     JE          L$189 
10CC    8B 5C 32                  MOV         BX,word ptr 0x32[SI] 
10CF    8B 46 8A                  MOV         AX,word ptr -0x76[BP] 
10D2    8B 56 88                  MOV         DX,word ptr -0x78[BP] 
10D5    9A 00 00 00 00            CALL        int far Layout::CalculateWidth( ExplicitDimension ) 
10DA    EB 13                     JMP         L$190 
10DC                          L$188:
10DC    E9 2C 03                  JMP         L$229 
10DF                          L$189:
10DF    8E 5E 88                  MOV         DS,word ptr -0x78[BP] 
10E2    8B 5E 8A                  MOV         BX,word ptr -0x76[BP] 
10E5    83 C3 2C                  ADD         BX,0x002c 
10E8    C5 3F                     LDS         DI,dword ptr [BX] 
10EA    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
10ED    2B 05                     SUB         AX,word ptr [DI] 
10EF                          L$190:
10EF    8E 5E D6                  MOV         DS,word ptr -0x2a[BP] 
10F2    89 44 20                  MOV         word ptr 0x20[SI],AX 
10F5    8E 5E D6                  MOV         DS,word ptr -0x2a[BP] 
10F8    8B 44 20                  MOV         AX,word ptr 0x20[SI] 
10FB    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
10FE    89 47 07                  MOV         word ptr 0x7[BX],AX 
1101    2B 46 F6                  SUB         AX,word ptr -0xa[BP] 
1104    89 46 B0                  MOV         word ptr -0x50[BP],AX 
1107    89 C7                     MOV         DI,AX 
1109    31 C0                     XOR         AX,AX 
110B    89 46 9A                  MOV         word ptr -0x66[BP],AX 
110E    89 46 DC                  MOV         word ptr -0x24[BP],AX 
1111    8E 5E D6                  MOV         DS,word ptr -0x2a[BP] 
1114    8B 44 16                  MOV         AX,word ptr 0x16[SI] 
1117    85 C0                     TEST        AX,AX 
1119    74 0A                     JE          L$191 
111B    89 C3                     MOV         BX,AX 
111D    D1 E3                     SHL         BX,0x01 
111F    8B 44 20                  MOV         AX,word ptr 0x20[SI] 
1122    99                        CWD         
1123    F7 FB                     IDIV        BX 
1125                          L$191:
1125    89 46 E2                  MOV         word ptr -0x1e[BP],AX 
1128    83 7E B0 00               CMP         word ptr -0x50[BP],0x0000 
112C    7D 07                     JGE         L$192 
112E    C7 46 B0 00 00            MOV         word ptr -0x50[BP],0x0000 
1133    31 FF                     XOR         DI,DI 
1135                          L$192:
1135    31 C0                     XOR         AX,AX 
1137    89 46 B2                  MOV         word ptr -0x4e[BP],AX 
113A    89 46 E6                  MOV         word ptr -0x1a[BP],AX 
113D    EB 3F                     JMP         L$198 
113F                          L$193:
113F    C7 47 02 00 00            MOV         word ptr 0x2[BX],0x0000 
1144                          L$194:
1144    B1 03                     MOV         CL,0x03 
1146    89 C3                     MOV         BX,AX 
1148    D3 E3                     SHL         BX,CL 
114A    8E 5E D6                  MOV         DS,word ptr -0x2a[BP] 
114D    C5 4C 22                  LDS         CX,dword ptr 0x22[SI] 
1150    01 CB                     ADD         BX,CX 
1152    83 7F 02 00               CMP         word ptr 0x2[BX],0x0000 
1156    74 05                     JE          L$195 
1158    2B 7F 02                  SUB         DI,word ptr 0x2[BX] 
115B    EB 20                     JMP         L$197 
115D                          L$195:
115D    83 7F 06 00               CMP         word ptr 0x6[BX],0x0000 
1161    74 0B                     JE          L$196 
1163    8B 57 06                  MOV         DX,word ptr 0x6[BX] 
1166    01 56 B2                  ADD         word ptr -0x4e[BP],DX 
1169    FF 46 E6                  INC         word ptr -0x1a[BP] 
116C    EB 0F                     JMP         L$197 
116E                          L$196:
116E    8B 17                     MOV         DX,word ptr [BX] 
1170    01 56 9A                  ADD         word ptr -0x66[BP],DX 
1173    85 D2                     TEST        DX,DX 
1175    74 06                     JE          L$197 
1177    8B 56 E2                  MOV         DX,word ptr -0x1e[BP] 
117A    01 56 DC                  ADD         word ptr -0x24[BP],DX 
117D                          L$197:
117D    40                        INC         AX 
117E                          L$198:
117E    8E 5E D6                  MOV         DS,word ptr -0x2a[BP] 
1181    3B 44 16                  CMP         AX,word ptr 0x16[SI] 
1184    7D 19                     JGE         L$199 
1186    B1 03                     MOV         CL,0x03 
1188    89 C3                     MOV         BX,AX 
118A    D3 E3                     SHL         BX,CL 
118C    C5 54 22                  LDS         DX,dword ptr 0x22[SI] 
118F    01 D3                     ADD         BX,DX 
1191    83 7F 04 00               CMP         word ptr 0x4[BX],0x0000 
1195    74 A8                     JE          L$193 
1197    8B 57 04                  MOV         DX,word ptr 0x4[BX] 
119A    89 57 02                  MOV         word ptr 0x2[BX],DX 
119D    EB A5                     JMP         L$194 
119F                          L$199:
119F    85 FF                     TEST        DI,DI 
11A1    7D 02                     JGE         L$200 
11A3    31 FF                     XOR         DI,DI 
11A5                          L$200:
11A5    83 7E E6 00               CMP         word ptr -0x1a[BP],0x0000 
11A9    74 11                     JE          L$201 
11AB    85 FF                     TEST        DI,DI 
11AD    7E 0D                     JLE         L$201 
11AF    89 7E F8                  MOV         word ptr -0x8[BP],DI 
11B2    31 C0                     XOR         AX,AX 
11B4    89 46 FA                  MOV         word ptr -0x6[BP],AX 
11B7    89 46 D4                  MOV         word ptr -0x2c[BP],AX 
11BA    EB 52                     JMP         L$206 
11BC                          L$201:
11BC    E9 A7 00                  JMP         L$208 
11BF                          L$202:
11BF    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
11C2    99                        CWD         
11C3    89 C3                     MOV         BX,AX 
11C5    89 D1                     MOV         CX,DX 
11C7    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
11CA    99                        CWD         
11CB    9A 00 00 00 00            CALL        __I4M 
11D0    BB 64 00                  MOV         BX,0x0064 
11D3    31 C9                     XOR         CX,CX 
11D5                          L$203:
11D5    9A 00 00 00 00            CALL        __I4D 
11DA    B1 03                     MOV         CL,0x03 
11DC    8B 56 D4                  MOV         DX,word ptr -0x2c[BP] 
11DF    D3 E2                     SHL         DX,CL 
11E1    8E 5E D6                  MOV         DS,word ptr -0x2a[BP] 
11E4    C5 5C 22                  LDS         BX,dword ptr 0x22[SI] 
11E7    01 D3                     ADD         BX,DX 
11E9    3B 07                     CMP         AX,word ptr [BX] 
11EB    7D 09                     JGE         L$204 
11ED    8B 17                     MOV         DX,word ptr [BX] 
11EF    3B 56 F8                  CMP         DX,word ptr -0x8[BP] 
11F2    7D 02                     JGE         L$204 
11F4    89 D0                     MOV         AX,DX 
11F6                          L$204:
11F6    B1 03                     MOV         CL,0x03 
11F8    8B 5E D4                  MOV         BX,word ptr -0x2c[BP] 
11FB    D3 E3                     SHL         BX,CL 
11FD    8E 5E D6                  MOV         DS,word ptr -0x2a[BP] 
1200    C5 4C 22                  LDS         CX,dword ptr 0x22[SI] 
1203    01 CB                     ADD         BX,CX 
1205    89 47 02                  MOV         word ptr 0x2[BX],AX 
1208    01 46 FA                  ADD         word ptr -0x6[BP],AX 
120B                          L$205:
120B    FF 46 D4                  INC         word ptr -0x2c[BP] 
120E                          L$206:
120E    C5 46 D4                  LDS         AX,dword ptr -0x2c[BP] 
1211    3B 44 16                  CMP         AX,word ptr 0x16[SI] 
1214    7D 47                     JGE         L$207 
1216    B1 03                     MOV         CL,0x03 
1218    89 C2                     MOV         DX,AX 
121A    D3 E2                     SHL         DX,CL 
121C    C5 5C 22                  LDS         BX,dword ptr 0x22[SI] 
121F    01 D3                     ADD         BX,DX 
1221    83 7F 06 00               CMP         word ptr 0x6[BX],0x0000 
1225    74 E4                     JE          L$205 
1227    83 7F 02 00               CMP         word ptr 0x2[BX],0x0000 
122B    75 DE                     JNE         L$205 
122D    83 7E B2 64               CMP         word ptr -0x4e[BP],0x0064 
1231    7C 8C                     JL          L$202 
1233    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
1236    99                        CWD         
1237    89 C3                     MOV         BX,AX 
1239    89 D1                     MOV         CX,DX 
123B    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
123E    99                        CWD         
123F    9A 00 00 00 00            CALL        __I4M 
1244    89 C3                     MOV         BX,AX 
1246    89 56 D8                  MOV         word ptr -0x28[BP],DX 
1249    8B 46 B2                  MOV         AX,word ptr -0x4e[BP] 
124C    99                        CWD         
124D    89 46 AE                  MOV         word ptr -0x52[BP],AX 
1250    89 D1                     MOV         CX,DX 
1252    89 D8                     MOV         AX,BX 
1254    8B 56 D8                  MOV         DX,word ptr -0x28[BP] 
1257    8B 5E AE                  MOV         BX,word ptr -0x52[BP] 
125A    E9 78 FF                  JMP         L$203 
125D                          L$207:
125D    2B 7E FA                  SUB         DI,word ptr -0x6[BP] 
1260    85 FF                     TEST        DI,DI 
1262    7D 02                     JGE         L$208 
1264    31 FF                     XOR         DI,DI 
1266                          L$208:
1266    C7 46 B4 00 00            MOV         word ptr -0x4c[BP],0x0000 
126B    3B 7E DC                  CMP         DI,word ptr -0x24[BP] 
126E    7D 2E                     JGE         L$211 
1270    8B 46 B0                  MOV         AX,word ptr -0x50[BP] 
1273    2B 46 DC                  SUB         AX,word ptr -0x24[BP] 
1276    89 46 F0                  MOV         word ptr -0x10[BP],AX 
1279    8B 46 B0                  MOV         AX,word ptr -0x50[BP] 
127C    29 F8                     SUB         AX,DI 
127E    89 46 F2                  MOV         word ptr -0xe[BP],AX 
1281    83 7E F0 00               CMP         word ptr -0x10[BP],0x0000 
1285    7D 05                     JGE         L$209 
1287    C7 46 F0 00 00            MOV         word ptr -0x10[BP],0x0000 
128C                          L$209:
128C    83 7E F2 00               CMP         word ptr -0xe[BP],0x0000 
1290    7F 05                     JG          L$210 
1292    C7 46 F2 01 00            MOV         word ptr -0xe[BP],0x0001 
1297                          L$210:
1297    C7 46 A6 00 00            MOV         word ptr -0x5a[BP],0x0000 
129C    EB 1A                     JMP         L$213 
129E                          L$211:
129E    EB 6D                     JMP         L$216 
12A0                          L$212:
12A0    B1 03                     MOV         CL,0x03 
12A2    8B 5E A6                  MOV         BX,word ptr -0x5a[BP] 
12A5    D3 E3                     SHL         BX,CL 
12A7    8E 5E D6                  MOV         DS,word ptr -0x2a[BP] 
12AA    C5 54 22                  LDS         DX,dword ptr 0x22[SI] 
12AD    01 D3                     ADD         BX,DX 
12AF    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
12B2    01 46 B4                  ADD         word ptr -0x4c[BP],AX 
12B5    FF 46 A6                  INC         word ptr -0x5a[BP] 
12B8                          L$213:
12B8    8B 46 A6                  MOV         AX,word ptr -0x5a[BP] 
12BB    8E 5E D6                  MOV         DS,word ptr -0x2a[BP] 
12BE    3B 44 16                  CMP         AX,word ptr 0x16[SI] 
12C1    7D 51                     JGE         L$217 
12C3    B1 03                     MOV         CL,0x03 
12C5    D3 E0                     SHL         AX,CL 
12C7    C5 7C 22                  LDS         DI,dword ptr 0x22[SI] 
12CA    01 C7                     ADD         DI,AX 
12CC    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
12CF    85 C0                     TEST        AX,AX 
12D1    75 0D                     JNE         L$215 
12D3    83 3D 00                  CMP         word ptr [DI],0x0000 
12D6    74 C8                     JE          L$212 
12D8    8B 46 E2                  MOV         AX,word ptr -0x1e[BP] 
12DB                          L$214:
12DB    89 45 02                  MOV         word ptr 0x2[DI],AX 
12DE    EB C0                     JMP         L$212 
12E0                          L$215:
12E0    99                        CWD         
12E1    89 C3                     MOV         BX,AX 
12E3    89 D1                     MOV         CX,DX 
12E5    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
12E8    99                        CWD         
12E9    9A 00 00 00 00            CALL        __I4M 
12EE    89 C1                     MOV         CX,AX 
12F0    89 D3                     MOV         BX,DX 
12F2    8B 46 F2                  MOV         AX,word ptr -0xe[BP] 
12F5    99                        CWD         
12F6    89 46 D8                  MOV         word ptr -0x28[BP],AX 
12F9    89 56 AE                  MOV         word ptr -0x52[BP],DX 
12FC    89 C8                     MOV         AX,CX 
12FE    89 DA                     MOV         DX,BX 
1300    8B 5E D8                  MOV         BX,word ptr -0x28[BP] 
1303    8B 4E AE                  MOV         CX,word ptr -0x52[BP] 
1306    9A 00 00 00 00            CALL        __I4D 
130B    EB CE                     JMP         L$214 
130D                          L$216:
130D    C7 46 AC 00 00            MOV         word ptr -0x54[BP],0x0000 
1312    EB 1A                     JMP         L$219 
1314                          L$217:
1314    EB 71                     JMP         L$220 
1316                          L$218:
1316    B1 03                     MOV         CL,0x03 
1318    8B 5E AC                  MOV         BX,word ptr -0x54[BP] 
131B    D3 E3                     SHL         BX,CL 
131D    8E 5E D6                  MOV         DS,word ptr -0x2a[BP] 
1320    C5 54 22                  LDS         DX,dword ptr 0x22[SI] 
1323    01 D3                     ADD         BX,DX 
1325    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
1328    01 46 B4                  ADD         word ptr -0x4c[BP],AX 
132B    FF 46 AC                  INC         word ptr -0x54[BP] 
132E                          L$219:
132E    8B 46 AC                  MOV         AX,word ptr -0x54[BP] 
1331    8E 5E D6                  MOV         DS,word ptr -0x2a[BP] 
1334    3B 44 16                  CMP         AX,word ptr 0x16[SI] 
1337    7D 4E                     JGE         L$220 
1339    B1 03                     MOV         CL,0x03 
133B    D3 E0                     SHL         AX,CL 
133D    C5 54 22                  LDS         DX,dword ptr 0x22[SI] 
1340    01 C2                     ADD         DX,AX 
1342    89 56 F4                  MOV         word ptr -0xc[BP],DX 
1345    89 D3                     MOV         BX,DX 
1347    83 7F 02 00               CMP         word ptr 0x2[BX],0x0000 
134B    75 C9                     JNE         L$218 
134D    83 7E 9A 00               CMP         word ptr -0x66[BP],0x0000 
1351    74 C3                     JE          L$218 
1353    8B 07                     MOV         AX,word ptr [BX] 
1355    99                        CWD         
1356    89 C3                     MOV         BX,AX 
1358    89 D1                     MOV         CX,DX 
135A    89 F8                     MOV         AX,DI 
135C    99                        CWD         
135D    9A 00 00 00 00            CALL        __I4M 
1362    89 46 AE                  MOV         word ptr -0x52[BP],AX 
1365    89 D3                     MOV         BX,DX 
1367    8B 46 9A                  MOV         AX,word ptr -0x66[BP] 
136A    99                        CWD         
136B    89 C1                     MOV         CX,AX 
136D    89 56 D8                  MOV         word ptr -0x28[BP],DX 
1370    8B 46 AE                  MOV         AX,word ptr -0x52[BP] 
1373    89 DA                     MOV         DX,BX 
1375    89 CB                     MOV         BX,CX 
1377    8B 4E D8                  MOV         CX,word ptr -0x28[BP] 
137A    9A 00 00 00 00            CALL        __I4D 
137F    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
1382    89 47 02                  MOV         word ptr 0x2[BX],AX 
1385    EB 8F                     JMP         L$218 
1387                          L$220:
1387    8B 46 B4                  MOV         AX,word ptr -0x4c[BP] 
138A    3B 46 B0                  CMP         AX,word ptr -0x50[BP] 
138D    7D 44                     JGE         L$224 
138F    8E 5E D6                  MOV         DS,word ptr -0x2a[BP] 
1392    83 7C 16 00               CMP         word ptr 0x16[SI],0x0000 
1396    7E 3B                     JLE         L$224 
1398    8B 46 B0                  MOV         AX,word ptr -0x50[BP] 
139B    2B 46 B4                  SUB         AX,word ptr -0x4c[BP] 
139E    89 46 DE                  MOV         word ptr -0x22[BP],AX 
13A1    BB FF FF                  MOV         BX,0xffff 
13A4    31 C0                     XOR         AX,AX 
13A6    B1 03                     MOV         CL,0x03 
13A8    EB 01                     JMP         L$222 
13AA                          L$221:
13AA    40                        INC         AX 
13AB                          L$222:
13AB    8E 5E D6                  MOV         DS,word ptr -0x2a[BP] 
13AE    3B 44 16                  CMP         AX,word ptr 0x16[SI] 
13B1    7D 11                     JGE         L$223 
13B3    89 C2                     MOV         DX,AX 
13B5    D3 E2                     SHL         DX,CL 
13B7    C5 7C 22                  LDS         DI,dword ptr 0x22[SI] 
13BA    01 D7                     ADD         DI,DX 
13BC    83 7D 06 00               CMP         word ptr 0x6[DI],0x0000 
13C0    74 E8                     JE          L$221 
13C2    89 C3                     MOV         BX,AX 
13C4                          L$223:
13C4    85 DB                     TEST        BX,BX 
13C6    7D 26                     JGE         L$227 
13C8    8E 5E D6                  MOV         DS,word ptr -0x2a[BP] 
13CB    8B 44 16                  MOV         AX,word ptr 0x16[SI] 
13CE    48                        DEC         AX 
13CF    B1 03                     MOV         CL,0x03 
13D1    EB 03                     JMP         L$226 
13D3                          L$224:
13D3    EB 36                     JMP         L$229 
13D5                          L$225:
13D5    48                        DEC         AX 
13D6                          L$226:
13D6    85 C0                     TEST        AX,AX 
13D8    7C 14                     JL          L$227 
13DA    89 C2                     MOV         DX,AX 
13DC    D3 E2                     SHL         DX,CL 
13DE    8E 5E D6                  MOV         DS,word ptr -0x2a[BP] 
13E1    C5 7C 22                  LDS         DI,dword ptr 0x22[SI] 
13E4    01 D7                     ADD         DI,DX 
13E6    83 7D 04 00               CMP         word ptr 0x4[DI],0x0000 
13EA    75 E9                     JNE         L$225 
13EC    89 C3                     MOV         BX,AX 
13EE                          L$227:
13EE    85 DB                     TEST        BX,BX 
13F0    7D 07                     JGE         L$228 
13F2    8E 5E D6                  MOV         DS,word ptr -0x2a[BP] 
13F5    8B 5C 16                  MOV         BX,word ptr 0x16[SI] 
13F8    4B                        DEC         BX 
13F9                          L$228:
13F9    B1 03                     MOV         CL,0x03 
13FB    D3 E3                     SHL         BX,CL 
13FD    8E 5E D6                  MOV         DS,word ptr -0x2a[BP] 
1400    C5 54 22                  LDS         DX,dword ptr 0x22[SI] 
1403    01 D3                     ADD         BX,DX 
1405    8B 46 DE                  MOV         AX,word ptr -0x22[BP] 
1408    01 47 02                  ADD         word ptr 0x2[BX],AX 
140B                          L$229:
140B    8B 46 88                  MOV         AX,word ptr -0x78[BP] 
140E    89 46 BA                  MOV         word ptr -0x46[BP],AX 
1411    8B 5E 8A                  MOV         BX,word ptr -0x76[BP] 
1414    83 C3 14                  ADD         BX,0x0014 
1417    8E D8                     MOV         DS,AX 
1419    C5 0F                     LDS         CX,dword ptr [BX] 
141B    89 CF                     MOV         DI,CX 
141D    8B 55 04                  MOV         DX,word ptr 0x4[DI] 
1420    8B 45 06                  MOV         AX,word ptr 0x6[DI] 
1423    85 C0                     TEST        AX,AX 
1425    75 04                     JNE         L$230 
1427    85 D2                     TEST        DX,DX 
1429    74 29                     JE          L$231 
142B                          L$230:
142B    89 56 D8                  MOV         word ptr -0x28[BP],DX 
142E    8E C0                     MOV         ES,AX 
1430    8B 05                     MOV         AX,word ptr [DI] 
1432    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
1435    8B 7E D8                  MOV         DI,word ptr -0x28[BP] 
1438    26 89 05                  MOV         word ptr ES:[DI],AX 
143B    26 89 55 02               MOV         word ptr ES:0x2[DI],DX 
143F    8E 5E BA                  MOV         DS,word ptr -0x46[BP] 
1442    C5 3F                     LDS         DI,dword ptr [BX] 
1444    8B 45 04                  MOV         AX,word ptr 0x4[DI] 
1447    8B 55 06                  MOV         DX,word ptr 0x6[DI] 
144A    8E 5E BA                  MOV         DS,word ptr -0x46[BP] 
144D    89 07                     MOV         word ptr [BX],AX 
144F    89 57 02                  MOV         word ptr 0x2[BX],DX 
1452    EB 62                     JMP         L$233 
1454                          L$231:
1454    8E 5E BA                  MOV         DS,word ptr -0x46[BP] 
1457    8B 47 10                  MOV         AX,word ptr 0x10[BX] 
145A    8B 57 12                  MOV         DX,word ptr 0x12[BX] 
145D    9A 00 00 00 00            CALL        Stack<Coord far >::Entry far * far Allocator::Alloc<Stack<Coord far >::Entry far >() 
1462    89 C1                     MOV         CX,AX 
1464    89 56 BC                  MOV         word ptr -0x44[BP],DX 
1467    85 D2                     TEST        DX,DX 
1469    75 04                     JNE         L$232 
146B    85 C0                     TEST        AX,AX 
146D    74 47                     JE          L$233 
146F                          L$232:
146F    8E 5E BA                  MOV         DS,word ptr -0x46[BP] 
1472    C5 3F                     LDS         DI,dword ptr [BX] 
1474    89 45 04                  MOV         word ptr 0x4[DI],AX 
1477    89 55 06                  MOV         word ptr 0x6[DI],DX 
147A    8E 5E BA                  MOV         DS,word ptr -0x46[BP] 
147D    8B 07                     MOV         AX,word ptr [BX] 
147F    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
1482    8E 5E BC                  MOV         DS,word ptr -0x44[BP] 
1485    89 CF                     MOV         DI,CX 
1487    89 45 08                  MOV         word ptr 0x8[DI],AX 
148A    89 55 0A                  MOV         word ptr 0xa[DI],DX 
148D    C7 45 04 00 00            MOV         word ptr 0x4[DI],0x0000 
1492    C7 45 06 00 00            MOV         word ptr 0x6[DI],0x0000 
1497    8E 5E BA                  MOV         DS,word ptr -0x46[BP] 
149A    C5 3F                     LDS         DI,dword ptr [BX] 
149C    8B 05                     MOV         AX,word ptr [DI] 
149E    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
14A1    8E 5E BC                  MOV         DS,word ptr -0x44[BP] 
14A4    89 CF                     MOV         DI,CX 
14A6    89 05                     MOV         word ptr [DI],AX 
14A8    89 55 02                  MOV         word ptr 0x2[DI],DX 
14AB    8E 5E BA                  MOV         DS,word ptr -0x46[BP] 
14AE    89 0F                     MOV         word ptr [BX],CX 
14B0    8B 46 BC                  MOV         AX,word ptr -0x44[BP] 
14B3    89 47 02                  MOV         word ptr 0x2[BX],AX 
14B6                          L$233:
14B6    8B 46 88                  MOV         AX,word ptr -0x78[BP] 
14B9    89 46 BE                  MOV         word ptr -0x42[BP],AX 
14BC    8B 5E 8A                  MOV         BX,word ptr -0x76[BP] 
14BF    83 C3 2C                  ADD         BX,0x002c 
14C2    8E D8                     MOV         DS,AX 
14C4    C5 0F                     LDS         CX,dword ptr [BX] 
14C6    89 CF                     MOV         DI,CX 
14C8    8B 55 04                  MOV         DX,word ptr 0x4[DI] 
14CB    8B 45 06                  MOV         AX,word ptr 0x6[DI] 
14CE    85 C0                     TEST        AX,AX 
14D0    75 04                     JNE         L$234 
14D2    85 D2                     TEST        DX,DX 
14D4    74 29                     JE          L$235 
14D6                          L$234:
14D6    89 56 D8                  MOV         word ptr -0x28[BP],DX 
14D9    8E C0                     MOV         ES,AX 
14DB    8B 05                     MOV         AX,word ptr [DI] 
14DD    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
14E0    8B 7E D8                  MOV         DI,word ptr -0x28[BP] 
14E3    26 89 05                  MOV         word ptr ES:[DI],AX 
14E6    26 89 55 02               MOV         word ptr ES:0x2[DI],DX 
14EA    8E 5E BE                  MOV         DS,word ptr -0x42[BP] 
14ED    C5 3F                     LDS         DI,dword ptr [BX] 
14EF    8B 45 04                  MOV         AX,word ptr 0x4[DI] 
14F2    8B 55 06                  MOV         DX,word ptr 0x6[DI] 
14F5    8E 5E BE                  MOV         DS,word ptr -0x42[BP] 
14F8    89 07                     MOV         word ptr [BX],AX 
14FA    89 57 02                  MOV         word ptr 0x2[BX],DX 
14FD    EB 62                     JMP         L$237 
14FF                          L$235:
14FF    8E 5E BE                  MOV         DS,word ptr -0x42[BP] 
1502    8B 47 10                  MOV         AX,word ptr 0x10[BX] 
1505    8B 57 12                  MOV         DX,word ptr 0x12[BX] 
1508    9A 00 00 00 00            CALL        Stack<LayoutParams far >::Entry far * far Allocator::Alloc<Stack<LayoutParams far >::Entry far >() 
150D    89 C1                     MOV         CX,AX 
150F    89 56 CE                  MOV         word ptr -0x32[BP],DX 
1512    85 D2                     TEST        DX,DX 
1514    75 04                     JNE         L$236 
1516    85 C0                     TEST        AX,AX 
1518    74 47                     JE          L$237 
151A                          L$236:
151A    8E 5E BE                  MOV         DS,word ptr -0x42[BP] 
151D    C5 3F                     LDS         DI,dword ptr [BX] 
151F    89 45 04                  MOV         word ptr 0x4[DI],AX 
1522    89 55 06                  MOV         word ptr 0x6[DI],DX 
1525    8E 5E BE                  MOV         DS,word ptr -0x42[BP] 
1528    8B 07                     MOV         AX,word ptr [BX] 
152A    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
152D    8E 5E CE                  MOV         DS,word ptr -0x32[BP] 
1530    89 CF                     MOV         DI,CX 
1532    89 45 08                  MOV         word ptr 0x8[DI],AX 
1535    89 55 0A                  MOV         word ptr 0xa[DI],DX 
1538    C7 45 04 00 00            MOV         word ptr 0x4[DI],0x0000 
153D    C7 45 06 00 00            MOV         word ptr 0x6[DI],0x0000 
1542    8E 5E BE                  MOV         DS,word ptr -0x42[BP] 
1545    C5 3F                     LDS         DI,dword ptr [BX] 
1547    8B 05                     MOV         AX,word ptr [DI] 
1549    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
154C    8E 5E CE                  MOV         DS,word ptr -0x32[BP] 
154F    89 CF                     MOV         DI,CX 
1551    89 05                     MOV         word ptr [DI],AX 
1553    89 55 02                  MOV         word ptr 0x2[DI],DX 
1556    8E 5E BE                  MOV         DS,word ptr -0x42[BP] 
1559    89 0F                     MOV         word ptr [BX],CX 
155B    8B 46 CE                  MOV         AX,word ptr -0x32[BP] 
155E    89 47 02                  MOV         word ptr 0x2[BX],AX 
1561                          L$237:
1561    8E 5E 88                  MOV         DS,word ptr -0x78[BP] 
1564    8B 5E 8A                  MOV         BX,word ptr -0x76[BP] 
1567    83 C3 2C                  ADD         BX,0x002c 
156A    C4 07                     LES         AX,dword ptr [BX] 
156C    8B 5E 8A                  MOV         BX,word ptr -0x76[BP] 
156F    83 C3 14                  ADD         BX,0x0014 
1572    C5 3F                     LDS         DI,dword ptr [BX] 
1574    89 C3                     MOV         BX,AX 
1576    26 8B 4F 02               MOV         CX,word ptr ES:0x2[BX] 
157A    2B 0D                     SUB         CX,word ptr [DI] 
157C    8E 5E D6                  MOV         DS,word ptr -0x2a[BP] 
157F    3B 4C 20                  CMP         CX,word ptr 0x20[SI] 
1582    7E 2D                     JLE         L$238 
1584    31 C3                     XOR         BX,AX 
1586    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
1589    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
158C    9A 00 00 00 00            CALL        ElementStyle const far & far Node::GetStyle() 
1591    89 C7                     MOV         DI,AX 
1593    8E DA                     MOV         DS,DX 
1595    8A 45 03                  MOV         AL,byte ptr 0x3[DI] 
1598    34 80                     XOR         AL,0x80 
159A    04 80                     ADD         AL,0x80 
159C    3C 01                     CMP         AL,0x01 
159E    75 13                     JNE         L$239 
15A0    8E 5E D6                  MOV         DS,word ptr -0x2a[BP] 
15A3    89 C8                     MOV         AX,CX 
15A5    2B 44 20                  SUB         AX,word ptr 0x20[SI] 
15A8    99                        CWD         
15A9    2B C2                     SUB         AX,DX 
15AB    D1 F8                     SAR         AX,0x01 
15AD    89 C3                     MOV         BX,AX 
15AF    EB 24                     JMP         L$240 
15B1                          L$238:
15B1    EB 4C                     JMP         L$241 
15B3                          L$239:
15B3    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
15B6    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
15B9    9A 00 00 00 00            CALL        ElementStyle const far & far Node::GetStyle() 
15BE    89 C7                     MOV         DI,AX 
15C0    8E DA                     MOV         DS,DX 
15C2    8A 45 03                  MOV         AL,byte ptr 0x3[DI] 
15C5    34 80                     XOR         AL,0x80 
15C7    04 80                     ADD         AL,0x80 
15C9    3C 02                     CMP         AL,0x02 
15CB    75 08                     JNE         L$240 
15CD    8E 5E D6                  MOV         DS,word ptr -0x2a[BP] 
15D0    89 CB                     MOV         BX,CX 
15D2    2B 5C 20                  SUB         BX,word ptr 0x20[SI] 
15D5                          L$240:
15D5    85 DB                     TEST        BX,BX 
15D7    74 26                     JE          L$241 
15D9    31 C9                     XOR         CX,CX 
15DB    8B 46 8A                  MOV         AX,word ptr -0x76[BP] 
15DE    8B 56 88                  MOV         DX,word ptr -0x78[BP] 
15E1    9A 00 00 00 00            CALL        void far Layout::PadHorizontal( int, int ) 
15E6    8E 5E 88                  MOV         DS,word ptr -0x78[BP] 
15E9    8B 5E 8A                  MOV         BX,word ptr -0x76[BP] 
15EC    83 C3 14                  ADD         BX,0x0014 
15EF    C5 3F                     LDS         DI,dword ptr [BX] 
15F1    8B 05                     MOV         AX,word ptr [DI] 
15F3    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
15F6    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
15F9    89 47 03                  MOV         word ptr 0x3[BX],AX 
15FC    89 57 05                  MOV         word ptr 0x5[BX],DX 
15FF                          L$241:
15FF    8E 5E D6                  MOV         DS,word ptr -0x2a[BP] 
1602    C6 44 14 01               MOV         byte ptr 0x14[SI],0x01 
1606    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
1609    8B 4E 0C                  MOV         CX,word ptr 0xc[BP] 
160C    8B 46 8A                  MOV         AX,word ptr -0x76[BP] 
160F    8B 56 88                  MOV         DX,word ptr -0x78[BP] 
1612    9A 00 00 00 00            CALL        void far Layout::RecalculateLayoutForNode( Node far * ) 
1617    8E 46 88                  MOV         ES,word ptr -0x78[BP] 
161A    8B 5E 8A                  MOV         BX,word ptr -0x76[BP] 
161D    83 C3 2C                  ADD         BX,0x002c 
1620    26 C5 3F                  LDS         DI,dword ptr ES:[BX] 
1623    8B 55 08                  MOV         DX,word ptr 0x8[DI] 
1626    8B 45 0A                  MOV         AX,word ptr 0xa[DI] 
1629    85 C0                     TEST        AX,AX 
162B    75 04                     JNE         L$242 
162D    85 D2                     TEST        DX,DX 
162F    74 0C                     JE          L$243 
1631                          L$242:
1631    89 D0                     MOV         AX,DX 
1633    8B 55 0A                  MOV         DX,word ptr 0xa[DI] 
1636    26 89 07                  MOV         word ptr ES:[BX],AX 
1639    26 89 57 02               MOV         word ptr ES:0x2[BX],DX 
163D                          L$243:
163D    8E 46 88                  MOV         ES,word ptr -0x78[BP] 
1640    8B 5E 8A                  MOV         BX,word ptr -0x76[BP] 
1643    83 C3 14                  ADD         BX,0x0014 
1646    26 C5 3F                  LDS         DI,dword ptr ES:[BX] 
1649    8B 55 08                  MOV         DX,word ptr 0x8[DI] 
164C    8B 45 0A                  MOV         AX,word ptr 0xa[DI] 
164F    85 C0                     TEST        AX,AX 
1651    75 04                     JNE         L$244 
1653    85 D2                     TEST        DX,DX 
1655    74 0C                     JE          L$245 
1657                          L$244:
1657    89 D0                     MOV         AX,DX 
1659    8B 55 0A                  MOV         DX,word ptr 0xa[DI] 
165C    26 89 07                  MOV         word ptr ES:[BX],AX 
165F    26 89 57 02               MOV         word ptr ES:0x2[BX],DX 
1663                          L$245:
1663    8E 5E D6                  MOV         DS,word ptr -0x2a[BP] 
1666    C6 44 14 02               MOV         byte ptr 0x14[SI],0x02 
166A                          L$246:
166A    8E 5E D6                  MOV         DS,word ptr -0x2a[BP] 
166D    8B 5C 26                  MOV         BX,word ptr 0x26[SI] 
1670    8B 4C 28                  MOV         CX,word ptr 0x28[SI] 
1673    8B 7E 0A                  MOV         DI,word ptr 0xa[BP] 
1676    EB 0A                     JMP         L$248 
1678                          L$247:
1678    8E D9                     MOV         DS,CX 
167A    8B 47 18                  MOV         AX,word ptr 0x18[BX] 
167D    8B 4F 1A                  MOV         CX,word ptr 0x1a[BX] 
1680    89 C3                     MOV         BX,AX 
1682                          L$248:
1682    85 C9                     TEST        CX,CX 
1684    75 04                     JNE         L$249 
1686    85 DB                     TEST        BX,BX 
1688    74 2C                     JE          L$250 
168A                          L$249:
168A    8E D9                     MOV         DS,CX 
168C    8B 47 18                  MOV         AX,word ptr 0x18[BX] 
168F    8B 57 1A                  MOV         DX,word ptr 0x1a[BX] 
1692    85 D2                     TEST        DX,DX 
1694    75 E2                     JNE         L$247 
1696    85 C0                     TEST        AX,AX 
1698    75 DE                     JNE         L$247 
169A    8B 47 05                  MOV         AX,word ptr 0x5[BX] 
169D    03 47 09                  ADD         AX,word ptr 0x9[BX] 
16A0    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
16A3    2B 45 05                  SUB         AX,word ptr 0x5[DI] 
16A6    8E 5E D6                  MOV         DS,word ptr -0x2a[BP] 
16A9    8B 54 1A                  MOV         DX,word ptr 0x1a[SI] 
16AC    01 D0                     ADD         AX,DX 
16AE    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
16B1    89 45 09                  MOV         word ptr 0x9[DI],AX 
16B4    EB C2                     JMP         L$247 
16B6                          L$250:
16B6    8E 5E 88                  MOV         DS,word ptr -0x78[BP] 
16B9    8B 5E 8A                  MOV         BX,word ptr -0x76[BP] 
16BC    FF 4F 2A                  DEC         word ptr 0x2a[BX] 
16BF    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
16C2    8B 5F 09                  MOV         BX,word ptr 0x9[BX] 
16C5    8B 46 8A                  MOV         AX,word ptr -0x76[BP] 
16C8    8B 56 88                  MOV         DX,word ptr -0x78[BP] 
16CB    9A 00 00 00 00            CALL        void far Layout::PadVertical( int ) 
16D0                          L$251:
16D0    8B 46 8A                  MOV         AX,word ptr -0x76[BP] 
16D3    8B 56 88                  MOV         DX,word ptr -0x78[BP] 
16D6    9A 00 00 00 00            CALL        void far Layout::BreakNewLine() 
16DB    E9 F0 EA                  JMP         L$9 

Routine Size: 4932 bytes,    Routine Base: Table_TEXT + 039A

16DE                          TableRowNode::Data far * far TableRowNode::Construct( Allocator far & ):
16DE    EA 00 00 00 00            JMP         TableRowNode::Data far * far Allocator::Alloc<TableRowNode::Data far >() 

Routine Size: 5 bytes,    Routine Base: Table_TEXT + 16DE

16E3                          void far TableRowNode::BeginLayoutContext( Layout far &, Node far * ):
16E3    56                        PUSH        SI 
16E4    57                        PUSH        DI 
16E5    55                        PUSH        BP 
16E6    89 E5                     MOV         BP,SP 
16E8    83 EC 08                  SUB         SP,0x0008 
16EB    53                        PUSH        BX 
16EC    8B 76 0A                  MOV         SI,word ptr 0xa[BP] 
16EF    89 76 F8                  MOV         word ptr -0x8[BP],SI 
16F2    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
16F5    89 46 FA                  MOV         word ptr -0x6[BP],AX 
16F8    89 D8                     MOV         AX,BX 
16FA    89 CA                     MOV         DX,CX 
16FC    9A 00 00 00 00            CALL        void far Layout::BreakNewLine() 
1701    BB 0D 00                  MOV         BX,0x000d 
1704    89 F0                     MOV         AX,SI 
1706    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
1709    9A 00 00 00 00            CALL        TableNode::Data far * far Node::FindParentDataOfType<TableNode::Data far >( Node::Type ) 
170E    89 C3                     MOV         BX,AX 
1710    89 C7                     MOV         DI,AX 
1712    8E DA                     MOV         DS,DX 
1714    85 D2                     TEST        DX,DX 
1716    75 04                     JNE         L$252 
1718    85 C0                     TEST        AX,AX 
171A    74 33                     JE          L$254 
171C                          L$252:
171C    80 7F 14 00               CMP         byte ptr 0x14[BX],0x00 
1720    75 2F                     JNE         L$255 
1722    8B 57 2A                  MOV         DX,word ptr 0x2a[BX] 
1725    8B 47 2C                  MOV         AX,word ptr 0x2c[BX] 
1728    85 C0                     TEST        AX,AX 
172A    75 60                     JNE         L$260 
172C    85 D2                     TEST        DX,DX 
172E    75 5C                     JNE         L$260 
1730    8B 57 26                  MOV         DX,word ptr 0x26[BX] 
1733    8B 47 28                  MOV         AX,word ptr 0x28[BX] 
1736    85 C0                     TEST        AX,AX 
1738    75 0F                     JNE         L$253 
173A    85 D2                     TEST        DX,DX 
173C    75 0B                     JNE         L$253 
173E    89 77 26                  MOV         word ptr 0x26[BX],SI 
1741    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
1744    89 47 28                  MOV         word ptr 0x28[BX],AX 
1747    EB 36                     JMP         L$259 
1749                          L$253:
1749    89 D6                     MOV         SI,DX 
174B    89 C3                     MOV         BX,AX 
174D    EB 08                     JMP         L$257 
174F                          L$254:
174F    EB 64                     JMP         L$262 
1751                          L$255:
1751    EB 3B                     JMP         L$261 
1753                          L$256:
1753    89 C3                     MOV         BX,AX 
1755    89 D6                     MOV         SI,DX 
1757                          L$257:
1757    85 DB                     TEST        BX,BX 
1759    75 04                     JNE         L$258 
175B    85 F6                     TEST        SI,SI 
175D    74 20                     JE          L$259 
175F                          L$258:
175F    8E C3                     MOV         ES,BX 
1761    26 8B 54 18               MOV         DX,word ptr ES:0x18[SI] 
1765    26 8B 44 1A               MOV         AX,word ptr ES:0x1a[SI] 
1769    85 C0                     TEST        AX,AX 
176B    75 E6                     JNE         L$256 
176D    85 D2                     TEST        DX,DX 
176F    75 E2                     JNE         L$256 
1771    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
1774    26 89 44 18               MOV         word ptr ES:0x18[SI],AX 
1778    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
177B    26 89 44 1A               MOV         word ptr ES:0x1a[SI],AX 
177F                          L$259:
177F    8B 45 18                  MOV         AX,word ptr 0x18[DI] 
1782    C4 5E F8                  LES         BX,dword ptr -0x8[BP] 
1785    26 89 47 14               MOV         word ptr ES:0x14[BX],AX 
1789    FF 45 18                  INC         word ptr 0x18[DI] 
178C                          L$260:
178C    EB 27                     JMP         L$262 
178E                          L$261:
178E    8E C1                     MOV         ES,CX 
1790    8B 7E F6                  MOV         DI,word ptr -0xa[BP] 
1793    83 C7 14                  ADD         DI,0x0014 
1796    26 C4 05                  LES         AX,dword ptr ES:[DI] 
1799    89 C7                     MOV         DI,AX 
179B    26 8B 15                  MOV         DX,word ptr ES:[DI] 
179E    26 8B 45 02               MOV         AX,word ptr ES:0x2[DI] 
17A2    8E 46 0C                  MOV         ES,word ptr 0xc[BP] 
17A5    26 89 54 03               MOV         word ptr ES:0x3[SI],DX 
17A9    26 89 44 05               MOV         word ptr ES:0x5[SI],AX 
17AD    8B 47 20                  MOV         AX,word ptr 0x20[BX] 
17B0    06                        PUSH        ES 
17B1    1F                        POP         DS 
17B2    89 44 07                  MOV         word ptr 0x7[SI],AX 
17B5                          L$262:
17B5    8B 5E F6                  MOV         BX,word ptr -0xa[BP] 
17B8    83 C3 14                  ADD         BX,0x0014 
17BB    8E D9                     MOV         DS,CX 
17BD    C5 37                     LDS         SI,dword ptr [BX] 
17BF    8B 54 04                  MOV         DX,word ptr 0x4[SI] 
17C2    8B 44 06                  MOV         AX,word ptr 0x6[SI] 
17C5    85 C0                     TEST        AX,AX 
17C7    75 04                     JNE         L$263 
17C9    85 D2                     TEST        DX,DX 
17CB    74 23                     JE          L$264 
17CD                          L$263:
17CD    89 D7                     MOV         DI,DX 
17CF    8E C0                     MOV         ES,AX 
17D1    8B 04                     MOV         AX,word ptr [SI] 
17D3    8B 54 02                  MOV         DX,word ptr 0x2[SI] 
17D6    26 89 05                  MOV         word ptr ES:[DI],AX 
17D9    26 89 55 02               MOV         word ptr ES:0x2[DI],DX 
17DD    8E D9                     MOV         DS,CX 
17DF    C5 37                     LDS         SI,dword ptr [BX] 
17E1    8B 44 04                  MOV         AX,word ptr 0x4[SI] 
17E4    8B 54 06                  MOV         DX,word ptr 0x6[SI] 
17E7    8E D9                     MOV         DS,CX 
17E9    89 07                     MOV         word ptr [BX],AX 
17EB    89 57 02                  MOV         word ptr 0x2[BX],DX 
17EE    EB 59                     JMP         L$266 
17F0                          L$264:
17F0    8E D9                     MOV         DS,CX 
17F2    8B 47 10                  MOV         AX,word ptr 0x10[BX] 
17F5    8B 57 12                  MOV         DX,word ptr 0x12[BX] 
17F8    9A 00 00 00 00            CALL        Stack<Coord far >::Entry far * far Allocator::Alloc<Stack<Coord far >::Entry far >() 
17FD    89 C6                     MOV         SI,AX 
17FF    89 56 FE                  MOV         word ptr -0x2[BP],DX 
1802    85 D2                     TEST        DX,DX 
1804    75 04                     JNE         L$265 
1806    85 C0                     TEST        AX,AX 
1808    74 3F                     JE          L$266 
180A                          L$265:
180A    8E D9                     MOV         DS,CX 
180C    C5 3F                     LDS         DI,dword ptr [BX] 
180E    89 45 04                  MOV         word ptr 0x4[DI],AX 
1811    89 55 06                  MOV         word ptr 0x6[DI],DX 
1814    8E D9                     MOV         DS,CX 
1816    8B 07                     MOV         AX,word ptr [BX] 
1818    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
181B    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
181E    89 44 08                  MOV         word ptr 0x8[SI],AX 
1821    89 54 0A                  MOV         word ptr 0xa[SI],DX 
1824    C7 44 04 00 00            MOV         word ptr 0x4[SI],0x0000 
1829    C7 44 06 00 00            MOV         word ptr 0x6[SI],0x0000 
182E    8E D9                     MOV         DS,CX 
1830    C5 3F                     LDS         DI,dword ptr [BX] 
1832    8B 05                     MOV         AX,word ptr [DI] 
1834    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
1837    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
183A    89 04                     MOV         word ptr [SI],AX 
183C    89 54 02                  MOV         word ptr 0x2[SI],DX 
183F    8E D9                     MOV         DS,CX 
1841    89 37                     MOV         word ptr [BX],SI 
1843    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
1846    89 47 02                  MOV         word ptr 0x2[BX],AX 
1849                          L$266:
1849    8B 5E F6                  MOV         BX,word ptr -0xa[BP] 
184C    83 C3 2C                  ADD         BX,0x002c 
184F    8E D9                     MOV         DS,CX 
1851    C5 37                     LDS         SI,dword ptr [BX] 
1853    8B 54 04                  MOV         DX,word ptr 0x4[SI] 
1856    8B 44 06                  MOV         AX,word ptr 0x6[SI] 
1859    85 C0                     TEST        AX,AX 
185B    75 04                     JNE         L$267 
185D    85 D2                     TEST        DX,DX 
185F    74 24                     JE          L$268 
1861                          L$267:
1861    89 D7                     MOV         DI,DX 
1863    8E C0                     MOV         ES,AX 
1865    8B 14                     MOV         DX,word ptr [SI] 
1867    8B 44 02                  MOV         AX,word ptr 0x2[SI] 
186A    26 89 15                  MOV         word ptr ES:[DI],DX 
186D    26 89 45 02               MOV         word ptr ES:0x2[DI],AX 
1871    8E D9                     MOV         DS,CX 
1873    C5 37                     LDS         SI,dword ptr [BX] 
1875    8B 44 04                  MOV         AX,word ptr 0x4[SI] 
1878    8B 54 06                  MOV         DX,word ptr 0x6[SI] 
187B    8E D9                     MOV         DS,CX 
187D    89 07                     MOV         word ptr [BX],AX 
187F    89 57 02                  MOV         word ptr 0x2[BX],DX 
1882    E9 49 E9                  JMP         L$9 
1885                          L$268:
1885    8E D9                     MOV         DS,CX 
1887    8B 47 10                  MOV         AX,word ptr 0x10[BX] 
188A    8B 57 12                  MOV         DX,word ptr 0x12[BX] 
188D    9A 00 00 00 00            CALL        Stack<LayoutParams far >::Entry far * far Allocator::Alloc<Stack<LayoutParams far >::Entry far >() 
1892    89 C6                     MOV         SI,AX 
1894    89 56 FC                  MOV         word ptr -0x4[BP],DX 
1897    85 D2                     TEST        DX,DX 
1899    75 07                     JNE         L$270 
189B    85 C0                     TEST        AX,AX 
189D    75 03                     JNE         L$270 
189F                          L$269:
189F    E9 2C E9                  JMP         L$9 
18A2                          L$270:
18A2    8E D9                     MOV         DS,CX 
18A4    C5 3F                     LDS         DI,dword ptr [BX] 
18A6    89 45 04                  MOV         word ptr 0x4[DI],AX 
18A9    89 55 06                  MOV         word ptr 0x6[DI],DX 
18AC    8E D9                     MOV         DS,CX 
18AE    8B 07                     MOV         AX,word ptr [BX] 
18B0    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
18B3    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
18B6    89 44 08                  MOV         word ptr 0x8[SI],AX 
18B9    89 54 0A                  MOV         word ptr 0xa[SI],DX 
18BC    C7 44 04 00 00            MOV         word ptr 0x4[SI],0x0000 
18C1    C7 44 06 00 00            MOV         word ptr 0x6[SI],0x0000 
18C6    8E D9                     MOV         DS,CX 
18C8    C5 3F                     LDS         DI,dword ptr [BX] 
18CA    8B 15                     MOV         DX,word ptr [DI] 
18CC    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
18CF    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
18D2    89 14                     MOV         word ptr [SI],DX 
18D4    89 44 02                  MOV         word ptr 0x2[SI],AX 
18D7    8E D9                     MOV         DS,CX 
18D9    89 37                     MOV         word ptr [BX],SI 
18DB    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
18DE    89 47 02                  MOV         word ptr 0x2[BX],AX 
18E1    EB BC                     JMP         L$269 

Routine Size: 512 bytes,    Routine Base: Table_TEXT + 16E3

18E3                          void far TableRowNode::EndLayoutContext( Layout far &, Node far * ):
18E3    56                        PUSH        SI 
18E4    57                        PUSH        DI 
18E5    55                        PUSH        BP 
18E6    89 E5                     MOV         BP,SP 
18E8    83 EC 12                  SUB         SP,0x0012 
18EB    53                        PUSH        BX 
18EC    8B 76 0A                  MOV         SI,word ptr 0xa[BP] 
18EF    89 F7                     MOV         DI,SI 
18F1    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
18F4    89 46 FA                  MOV         word ptr -0x6[BP],AX 
18F7    BB 0D 00                  MOV         BX,0x000d 
18FA    89 F0                     MOV         AX,SI 
18FC    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
18FF    9A 00 00 00 00            CALL        TableNode::Data far * far Node::FindParentDataOfType<TableNode::Data far >( Node::Type ) 
1904    89 46 F0                  MOV         word ptr -0x10[BP],AX 
1907    89 56 F2                  MOV         word ptr -0xe[BP],DX 
190A    85 D2                     TEST        DX,DX 
190C    75 04                     JNE         L$271 
190E    85 C0                     TEST        AX,AX 
1910    74 8D                     JE          L$269 
1912                          L$271:
1912    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
1915    89 CA                     MOV         DX,CX 
1917    9A 00 00 00 00            CALL        void far Layout::BreakNewLine() 
191C    8E D9                     MOV         DS,CX 
191E    8B 5E EC                  MOV         BX,word ptr -0x14[BP] 
1921    83 C3 2C                  ADD         BX,0x002c 
1924    89 5E F8                  MOV         word ptr -0x8[BP],BX 
1927    8B 1F                     MOV         BX,word ptr [BX] 
1929    89 5E FC                  MOV         word ptr -0x4[BP],BX 
192C    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
192F    8E 47 02                  MOV         ES,word ptr 0x2[BX] 
1932    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
1935    26 8B 57 08               MOV         DX,word ptr ES:0x8[BX] 
1939    26 8B 47 0A               MOV         AX,word ptr ES:0xa[BX] 
193D    85 C0                     TEST        AX,AX 
193F    75 04                     JNE         L$272 
1941    85 D2                     TEST        DX,DX 
1943    74 08                     JE          L$273 
1945                          L$272:
1945    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
1948    89 17                     MOV         word ptr [BX],DX 
194A    89 47 02                  MOV         word ptr 0x2[BX],AX 
194D                          L$273:
194D    8E C1                     MOV         ES,CX 
194F    8B 5E EC                  MOV         BX,word ptr -0x14[BP] 
1952    83 C3 14                  ADD         BX,0x0014 
1955    89 5E F6                  MOV         word ptr -0xa[BP],BX 
1958    26 8B 1F                  MOV         BX,word ptr ES:[BX] 
195B    89 5E F4                  MOV         word ptr -0xc[BP],BX 
195E    8B 5E F6                  MOV         BX,word ptr -0xa[BP] 
1961    26 8E 5F 02               MOV         DS,word ptr ES:0x2[BX] 
1965    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
1968    8B 57 08                  MOV         DX,word ptr 0x8[BX] 
196B    8B 47 0A                  MOV         AX,word ptr 0xa[BX] 
196E    85 C0                     TEST        AX,AX 
1970    75 04                     JNE         L$274 
1972    85 D2                     TEST        DX,DX 
1974    74 0A                     JE          L$275 
1976                          L$274:
1976    8B 5E F6                  MOV         BX,word ptr -0xa[BP] 
1979    26 89 17                  MOV         word ptr ES:[BX],DX 
197C    26 89 47 02               MOV         word ptr ES:0x2[BX],AX 
1980                          L$275:
1980    C5 5E F0                  LDS         BX,dword ptr -0x10[BP] 
1983    80 7F 14 00               CMP         byte ptr 0x14[BX],0x00 
1987    75 03                     JNE         L$276 
1989    E9 42 E8                  JMP         L$9 
198C                          L$276:
198C    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
198F    C7 44 09 00 00            MOV         word ptr 0x9[SI],0x0000 
1994    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
1997    8B 5D 1C                  MOV         BX,word ptr 0x1c[DI] 
199A    8B 45 1E                  MOV         AX,word ptr 0x1e[DI] 
199D    89 46 FE                  MOV         word ptr -0x2[BP],AX 
19A0    EB 0E                     JMP         L$278 
19A2                          L$277:
19A2    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
19A5    8B 47 20                  MOV         AX,word ptr 0x20[BX] 
19A8    8B 57 22                  MOV         DX,word ptr 0x22[BX] 
19AB    89 C3                     MOV         BX,AX 
19AD    89 56 FE                  MOV         word ptr -0x2[BP],DX 
19B0                          L$278:
19B0    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
19B3    85 C0                     TEST        AX,AX 
19B5    75 04                     JNE         L$279 
19B7    85 DB                     TEST        BX,BX 
19B9    74 26                     JE          L$280 
19BB                          L$279:
19BB    8E D8                     MOV         DS,AX 
19BD    8B 47 05                  MOV         AX,word ptr 0x5[BX] 
19C0    03 47 09                  ADD         AX,word ptr 0x9[BX] 
19C3    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
19C6    8B 54 05                  MOV         DX,word ptr 0x5[SI] 
19C9    89 56 EE                  MOV         word ptr -0x12[BP],DX 
19CC    8B 54 09                  MOV         DX,word ptr 0x9[SI] 
19CF    01 56 EE                  ADD         word ptr -0x12[BP],DX 
19D2    3B 46 EE                  CMP         AX,word ptr -0x12[BP] 
19D5    7E CB                     JLE         L$277 
19D7    8B 54 05                  MOV         DX,word ptr 0x5[SI] 
19DA    29 D0                     SUB         AX,DX 
19DC    89 44 09                  MOV         word ptr 0x9[SI],AX 
19DF    EB C1                     JMP         L$277 
19E1                          L$280:
19E1    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
19E4    8B 5D 1C                  MOV         BX,word ptr 0x1c[DI] 
19E7    8B 7D 1E                  MOV         DI,word ptr 0x1e[DI] 
19EA    EB 13                     JMP         L$282 
19EC                          L$281:
19EC    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
19EF    8B 44 09                  MOV         AX,word ptr 0x9[SI] 
19F2    8E DF                     MOV         DS,DI 
19F4    89 47 09                  MOV         word ptr 0x9[BX],AX 
19F7    8B 47 20                  MOV         AX,word ptr 0x20[BX] 
19FA    8B 7F 22                  MOV         DI,word ptr 0x22[BX] 
19FD    89 C3                     MOV         BX,AX 
19FF                          L$282:
19FF    85 FF                     TEST        DI,DI 
1A01    75 E9                     JNE         L$281 
1A03    85 DB                     TEST        BX,BX 
1A05    75 E5                     JNE         L$281 
1A07    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
1A0A    8B 5C 09                  MOV         BX,word ptr 0x9[SI] 
1A0D    C5 76 F0                  LDS         SI,dword ptr -0x10[BP] 
1A10    03 5C 1A                  ADD         BX,word ptr 0x1a[SI] 
1A13    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
1A16    89 CA                     MOV         DX,CX 
1A18    E9 78 E9                  JMP         L$21 

Routine Size: 312 bytes,    Routine Base: Table_TEXT + 18E3

1A1B                          void far TableRowNode::ApplyStyle( Node far * ):
1A1B    56                        PUSH        SI 
1A1C    57                        PUSH        DI 
1A1D    55                        PUSH        BP 
1A1E    89 E5                     MOV         BP,SP 
1A20    83 EC 06                  SUB         SP,0x0006 
1A23    53                        PUSH        BX 
1A24    51                        PUSH        CX 
1A25    89 D8                     MOV         AX,BX 
1A27    89 CA                     MOV         DX,CX 
1A29    9A 00 00 00 00            CALL        ElementStyle const far & far Node::GetStyle() 
1A2E    16                        PUSH        SS 
1A2F    07                        POP         ES 
1A30    8D 7E FA                  LEA         DI,-0x6[BP] 
1A33    8E DA                     MOV         DS,DX 
1A35    89 C6                     MOV         SI,AX 
1A37    A5                        MOVSW       
1A38    A5                        MOVSW       
1A39    A4                        MOVSB       
1A3A    80 66 FD 00               AND         byte ptr -0x3[BP],0x00 
1A3E                          L$283:
1A3E    8C D1                     MOV         CX,SS 
1A40    8D 5E FA                  LEA         BX,-0x6[BP] 
1A43    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
1A46    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
1A49    9A 00 00 00 00            CALL        void far Node::SetStyle( ElementStyle const far & ) 
1A4E    89 EC                     MOV         SP,BP 
1A50    5D                        POP         BP 
1A51    5F                        POP         DI 
1A52    5E                        POP         SI 
1A53    CB                        RETF        

Routine Size: 57 bytes,    Routine Base: Table_TEXT + 1A1B

1A54                          TableCellNode::Data far * far TableCellNode::Construct( Allocator far &, bool ):
1A54    84 DB                     TEST        BL,BL 
1A56    74 02                     JE          L$284 
1A58    B3 01                     MOV         BL,0x01 
1A5A                          L$284:
1A5A    30 FF                     XOR         BH,BH 
1A5C    EA 00 00 00 00            JMP         TableCellNode::Data far * far Allocator::Alloc<TableCellNode::Data far,bool far >( bool ) 

Routine Size: 13 bytes,    Routine Base: Table_TEXT + 1A54

1A61                          void far TableCellNode::ApplyStyle( Node far * ):
1A61    56                        PUSH        SI 
1A62    57                        PUSH        DI 
1A63    55                        PUSH        BP 
1A64    89 E5                     MOV         BP,SP 
1A66    83 EC 06                  SUB         SP,0x0006 
1A69    53                        PUSH        BX 
1A6A    51                        PUSH        CX 
1A6B    89 D8                     MOV         AX,BX 
1A6D    89 CA                     MOV         DX,CX 
1A6F    9A 00 00 00 00            CALL        ElementStyle const far & far Node::GetStyle() 
1A74    16                        PUSH        SS 
1A75    07                        POP         ES 
1A76    8D 7E FA                  LEA         DI,-0x6[BP] 
1A79    8E DA                     MOV         DS,DX 
1A7B    89 C6                     MOV         SI,AX 
1A7D    A5                        MOVSW       
1A7E    A5                        MOVSW       
1A7F    A4                        MOVSB       
1A80    8A 46 FD                  MOV         AL,byte ptr -0x3[BP] 
1A83    24 00                     AND         AL,0x00 
1A85    8E D9                     MOV         DS,CX 
1A87    80 7F 14 00               CMP         byte ptr 0x14[BX],0x00 
1A8B    74 0F                     JE          L$285 
1A8D    0C 01                     OR          AL,0x01 
1A8F    88 46 FD                  MOV         byte ptr -0x3[BP],AL 
1A92    80 66 FA 00               AND         byte ptr -0x6[BP],0x00 
1A96    80 4E FA 01               OR          byte ptr -0x6[BP],0x01 
1A9A    EB A2                     JMP         L$283 
1A9C                          L$285:
1A9C    88 46 FD                  MOV         byte ptr -0x3[BP],AL 
1A9F    EB 9D                     JMP         L$283 

Routine Size: 64 bytes,    Routine Base: Table_TEXT + 1A61

1AA1                          void far TableCellNode::BeginLayoutContext( Layout far &, Node far * ):
1AA1    56                        PUSH        SI 
1AA2    57                        PUSH        DI 
1AA3    55                        PUSH        BP 
1AA4    89 E5                     MOV         BP,SP 
1AA6    83 EC 16                  SUB         SP,0x0016 
1AA9    53                        PUSH        BX 
1AAA    51                        PUSH        CX 
1AAB    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
1AAE    89 5E EC                  MOV         word ptr -0x14[BP],BX 
1AB1    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
1AB4    89 46 EE                  MOV         word ptr -0x12[BP],AX 
1AB7    BB 0D 00                  MOV         BX,0x000d 
1ABA    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
1ABD    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
1AC0    9A 00 00 00 00            CALL        TableNode::Data far * far Node::FindParentDataOfType<TableNode::Data far >( Node::Type ) 
1AC5    89 C6                     MOV         SI,AX 
1AC7    89 56 FA                  MOV         word ptr -0x6[BP],DX 
1ACA    BB 0E 00                  MOV         BX,0x000e 
1ACD    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
1AD0    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
1AD3    9A 00 00 00 00            CALL        TableRowNode::Data far * far Node::FindParentDataOfType<TableRowNode::Data far >( Node::Type ) 
1AD8    89 C1                     MOV         CX,AX 
1ADA    89 56 F8                  MOV         word ptr -0x8[BP],DX 
1ADD    8B 46 E6                  MOV         AX,word ptr -0x1a[BP] 
1AE0    89 46 FE                  MOV         word ptr -0x2[BP],AX 
1AE3    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
1AE6    83 C3 2C                  ADD         BX,0x002c 
1AE9    8E D8                     MOV         DS,AX 
1AEB    8B 07                     MOV         AX,word ptr [BX] 
1AED    8E 5F 02                  MOV         DS,word ptr 0x2[BX] 
1AF0    89 C7                     MOV         DI,AX 
1AF2    8B 45 04                  MOV         AX,word ptr 0x4[DI] 
1AF5    8B 55 06                  MOV         DX,word ptr 0x6[DI] 
1AF8    85 D2                     TEST        DX,DX 
1AFA    75 04                     JNE         L$286 
1AFC    85 C0                     TEST        AX,AX 
1AFE    74 29                     JE          L$287 
1B00                          L$286:
1B00    89 46 EA                  MOV         word ptr -0x16[BP],AX 
1B03    8E C2                     MOV         ES,DX 
1B05    8B 05                     MOV         AX,word ptr [DI] 
1B07    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
1B0A    8B 7E EA                  MOV         DI,word ptr -0x16[BP] 
1B0D    26 89 05                  MOV         word ptr ES:[DI],AX 
1B10    26 89 55 02               MOV         word ptr ES:0x2[DI],DX 
1B14    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1B17    C5 3F                     LDS         DI,dword ptr [BX] 
1B19    8B 45 04                  MOV         AX,word ptr 0x4[DI] 
1B1C    8B 55 06                  MOV         DX,word ptr 0x6[DI] 
1B1F    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1B22    89 07                     MOV         word ptr [BX],AX 
1B24    89 57 02                  MOV         word ptr 0x2[BX],DX 
1B27    EB 5F                     JMP         L$289 
1B29                          L$287:
1B29    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1B2C    8B 47 10                  MOV         AX,word ptr 0x10[BX] 
1B2F    8B 57 12                  MOV         DX,word ptr 0x12[BX] 
1B32    9A 00 00 00 00            CALL        Stack<LayoutParams far >::Entry far * far Allocator::Alloc<Stack<LayoutParams far >::Entry far >() 
1B37    89 46 F2                  MOV         word ptr -0xe[BP],AX 
1B3A    89 56 F4                  MOV         word ptr -0xc[BP],DX 
1B3D    85 D2                     TEST        DX,DX 
1B3F    75 04                     JNE         L$288 
1B41    85 C0                     TEST        AX,AX 
1B43    74 43                     JE          L$289 
1B45                          L$288:
1B45    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1B48    C5 3F                     LDS         DI,dword ptr [BX] 
1B4A    89 45 04                  MOV         word ptr 0x4[DI],AX 
1B4D    89 55 06                  MOV         word ptr 0x6[DI],DX 
1B50    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1B53    8B 17                     MOV         DX,word ptr [BX] 
1B55    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
1B58    C5 7E F2                  LDS         DI,dword ptr -0xe[BP] 
1B5B    89 55 08                  MOV         word ptr 0x8[DI],DX 
1B5E    89 45 0A                  MOV         word ptr 0xa[DI],AX 
1B61    C7 45 04 00 00            MOV         word ptr 0x4[DI],0x0000 
1B66    C7 45 06 00 00            MOV         word ptr 0x6[DI],0x0000 
1B6B    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1B6E    C5 3F                     LDS         DI,dword ptr [BX] 
1B70    8B 05                     MOV         AX,word ptr [DI] 
1B72    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
1B75    C5 7E F2                  LDS         DI,dword ptr -0xe[BP] 
1B78    89 05                     MOV         word ptr [DI],AX 
1B7A    89 55 02                  MOV         word ptr 0x2[DI],DX 
1B7D    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1B80    89 3F                     MOV         word ptr [BX],DI 
1B82    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
1B85    89 47 02                  MOV         word ptr 0x2[BX],AX 
1B88                          L$289:
1B88    83 7E FA 00               CMP         word ptr -0x6[BP],0x0000 
1B8C    75 04                     JNE         L$290 
1B8E    85 F6                     TEST        SI,SI 
1B90    74 4B                     JE          L$293 
1B92                          L$290:
1B92    83 7E F8 00               CMP         word ptr -0x8[BP],0x0000 
1B96    75 04                     JNE         L$291 
1B98    85 C9                     TEST        CX,CX 
1B9A    74 41                     JE          L$293 
1B9C                          L$291:
1B9C    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
1B9F    80 7C 14 00               CMP         byte ptr 0x14[SI],0x00 
1BA3    75 3B                     JNE         L$294 
1BA5    8B 54 2A                  MOV         DX,word ptr 0x2a[SI] 
1BA8    8B 44 2C                  MOV         AX,word ptr 0x2c[SI] 
1BAB    85 C0                     TEST        AX,AX 
1BAD    75 2E                     JNE         L$293 
1BAF    85 D2                     TEST        DX,DX 
1BB1    75 2A                     JNE         L$293 
1BB3    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
1BB6    89 CB                     MOV         BX,CX 
1BB8    8B 57 1C                  MOV         DX,word ptr 0x1c[BX] 
1BBB    8B 47 1E                  MOV         AX,word ptr 0x1e[BX] 
1BBE    85 C0                     TEST        AX,AX 
1BC0    75 12                     JNE         L$292 
1BC2    85 D2                     TEST        DX,DX 
1BC4    75 0E                     JNE         L$292 
1BC6    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
1BC9    89 47 1C                  MOV         word ptr 0x1c[BX],AX 
1BCC    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
1BCF    89 47 1E                  MOV         word ptr 0x1e[BX],AX 
1BD2    EB 3A                     JMP         L$298 
1BD4                          L$292:
1BD4    89 D3                     MOV         BX,DX 
1BD6    89 CF                     MOV         DI,CX 
1BD8    8B 45 1E                  MOV         AX,word ptr 0x1e[DI] 
1BDB    EB 07                     JMP         L$296 
1BDD                          L$293:
1BDD    E9 E8 00                  JMP         L$303 
1BE0                          L$294:
1BE0    EB 52                     JMP         L$299 
1BE2                          L$295:
1BE2    89 D3                     MOV         BX,DX 
1BE4                          L$296:
1BE4    89 46 F0                  MOV         word ptr -0x10[BP],AX 
1BE7    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
1BEA    85 C0                     TEST        AX,AX 
1BEC    75 04                     JNE         L$297 
1BEE    85 DB                     TEST        BX,BX 
1BF0    74 1C                     JE          L$298 
1BF2                          L$297:
1BF2    8E D8                     MOV         DS,AX 
1BF4    8B 57 20                  MOV         DX,word ptr 0x20[BX] 
1BF7    8B 47 22                  MOV         AX,word ptr 0x22[BX] 
1BFA    85 C0                     TEST        AX,AX 
1BFC    75 E4                     JNE         L$295 
1BFE    85 D2                     TEST        DX,DX 
1C00    75 E0                     JNE         L$295 
1C02    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
1C05    89 47 20                  MOV         word ptr 0x20[BX],AX 
1C08    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
1C0B    89 47 22                  MOV         word ptr 0x22[BX],AX 
1C0E                          L$298:
1C0E    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
1C11    89 CB                     MOV         BX,CX 
1C13    8B 47 14                  MOV         AX,word ptr 0x14[BX] 
1C16    C5 5E EC                  LDS         BX,dword ptr -0x14[BP] 
1C19    89 47 18                  MOV         word ptr 0x18[BX],AX 
1C1C    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
1C1F    89 CB                     MOV         BX,CX 
1C21    8B 47 16                  MOV         AX,word ptr 0x16[BX] 
1C24    C5 5E EC                  LDS         BX,dword ptr -0x14[BP] 
1C27    89 47 16                  MOV         word ptr 0x16[BX],AX 
1C2A    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
1C2D    89 CB                     MOV         BX,CX 
1C2F    FF 47 16                  INC         word ptr 0x16[BX] 
1C32    EB A9                     JMP         L$293 
1C34                          L$299:
1C34    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
1C37    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
1C3A    83 C3 14                  ADD         BX,0x0014 
1C3D    C5 3F                     LDS         DI,dword ptr [BX] 
1C3F    8B 05                     MOV         AX,word ptr [DI] 
1C41    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
1C44    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
1C47    89 47 03                  MOV         word ptr 0x3[BX],AX 
1C4A    89 57 05                  MOV         word ptr 0x5[BX],DX 
1C4D    B1 03                     MOV         CL,0x03 
1C4F    C5 5E EC                  LDS         BX,dword ptr -0x14[BP] 
1C52    8B 5F 16                  MOV         BX,word ptr 0x16[BX] 
1C55    D3 E3                     SHL         BX,CL 
1C57    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
1C5A    C5 54 22                  LDS         DX,dword ptr 0x22[SI] 
1C5D    01 D3                     ADD         BX,DX 
1C5F    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
1C62    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
1C65    89 47 07                  MOV         word ptr 0x7[BX],AX 
1C68    B8 01 00                  MOV         AX,0x0001 
1C6B    8B 7E 0A                  MOV         DI,word ptr 0xa[BP] 
1C6E    EB 24                     JMP         L$301 
1C70                          L$300:
1C70    8E 5E EE                  MOV         DS,word ptr -0x12[BP] 
1C73    8B 5F 16                  MOV         BX,word ptr 0x16[BX] 
1C76    01 C3                     ADD         BX,AX 
1C78    B1 03                     MOV         CL,0x03 
1C7A    D3 E3                     SHL         BX,CL 
1C7C    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
1C7F    C5 4C 22                  LDS         CX,dword ptr 0x22[SI] 
1C82    01 CB                     ADD         BX,CX 
1C84    8B 5F 02                  MOV         BX,word ptr 0x2[BX] 
1C87    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
1C8A    03 5C 1A                  ADD         BX,word ptr 0x1a[SI] 
1C8D    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
1C90    01 5D 07                  ADD         word ptr 0x7[DI],BX 
1C93    40                        INC         AX 
1C94                          L$301:
1C94    C5 5E EC                  LDS         BX,dword ptr -0x14[BP] 
1C97    3B 47 1A                  CMP         AX,word ptr 0x1a[BX] 
1C9A    7D 08                     JGE         L$302 
1C9C    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
1C9F    3B 44 16                  CMP         AX,word ptr 0x16[SI] 
1CA2    7C CC                     JL          L$300 
1CA4                          L$302:
1CA4    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
1CA7    8B 5F 07                  MOV         BX,word ptr 0x7[BX] 
1CAA    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
1CAD    8B 56 E6                  MOV         DX,word ptr -0x1a[BP] 
1CB0    9A 00 00 00 00            CALL        void far Layout::RestrictHorizontal( int ) 
1CB5    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
1CB8    8B 5C 1C                  MOV         BX,word ptr 0x1c[SI] 
1CBB    89 D9                     MOV         CX,BX 
1CBD    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
1CC0    8B 56 E6                  MOV         DX,word ptr -0x1a[BP] 
1CC3    9A 00 00 00 00            CALL        void far Layout::PadHorizontal( int, int ) 
1CC8                          L$303:
1CC8    8B 46 E6                  MOV         AX,word ptr -0x1a[BP] 
1CCB    89 46 FC                  MOV         word ptr -0x4[BP],AX 
1CCE    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
1CD1    83 C3 14                  ADD         BX,0x0014 
1CD4    8E D8                     MOV         DS,AX 
1CD6    C5 0F                     LDS         CX,dword ptr [BX] 
1CD8    89 CF                     MOV         DI,CX 
1CDA    8B 45 04                  MOV         AX,word ptr 0x4[DI] 
1CDD    8B 55 06                  MOV         DX,word ptr 0x6[DI] 
1CE0    85 D2                     TEST        DX,DX 
1CE2    75 04                     JNE         L$304 
1CE4    85 C0                     TEST        AX,AX 
1CE6    74 26                     JE          L$305 
1CE8                          L$304:
1CE8    89 46 EA                  MOV         word ptr -0x16[BP],AX 
1CEB    8E C2                     MOV         ES,DX 
1CED    8B 05                     MOV         AX,word ptr [DI] 
1CEF    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
1CF2    8B 7E EA                  MOV         DI,word ptr -0x16[BP] 
1CF5    26 89 05                  MOV         word ptr ES:[DI],AX 
1CF8    26 89 55 02               MOV         word ptr ES:0x2[DI],DX 
1CFC    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
1CFF    C5 3F                     LDS         DI,dword ptr [BX] 
1D01    8B 55 04                  MOV         DX,word ptr 0x4[DI] 
1D04    8B 45 06                  MOV         AX,word ptr 0x6[DI] 
1D07    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
1D0A    89 17                     MOV         word ptr [BX],DX 
1D0C    EB 5F                     JMP         L$307 
1D0E                          L$305:
1D0E    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
1D11    8B 47 10                  MOV         AX,word ptr 0x10[BX] 
1D14    8B 57 12                  MOV         DX,word ptr 0x12[BX] 
1D17    9A 00 00 00 00            CALL        Stack<Coord far >::Entry far * far Allocator::Alloc<Stack<Coord far >::Entry far >() 
1D1C    89 C1                     MOV         CX,AX 
1D1E    89 56 F6                  MOV         word ptr -0xa[BP],DX 
1D21    85 D2                     TEST        DX,DX 
1D23    75 04                     JNE         L$306 
1D25    85 C0                     TEST        AX,AX 
1D27    74 47                     JE          L$308 
1D29                          L$306:
1D29    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
1D2C    C5 3F                     LDS         DI,dword ptr [BX] 
1D2E    89 45 04                  MOV         word ptr 0x4[DI],AX 
1D31    89 55 06                  MOV         word ptr 0x6[DI],DX 
1D34    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
1D37    8B 07                     MOV         AX,word ptr [BX] 
1D39    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
1D3C    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
1D3F    89 CF                     MOV         DI,CX 
1D41    89 45 08                  MOV         word ptr 0x8[DI],AX 
1D44    89 55 0A                  MOV         word ptr 0xa[DI],DX 
1D47    C7 45 04 00 00            MOV         word ptr 0x4[DI],0x0000 
1D4C    C7 45 06 00 00            MOV         word ptr 0x6[DI],0x0000 
1D51    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
1D54    C5 3F                     LDS         DI,dword ptr [BX] 
1D56    8B 15                     MOV         DX,word ptr [DI] 
1D58    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
1D5B    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
1D5E    89 CF                     MOV         DI,CX 
1D60    89 15                     MOV         word ptr [DI],DX 
1D62    89 45 02                  MOV         word ptr 0x2[DI],AX 
1D65    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
1D68    89 0F                     MOV         word ptr [BX],CX 
1D6A    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
1D6D                          L$307:
1D6D    89 47 02                  MOV         word ptr 0x2[BX],AX 
1D70                          L$308:
1D70    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
1D73    85 C0                     TEST        AX,AX 
1D75    75 07                     JNE         L$309 
1D77    85 F6                     TEST        SI,SI 
1D79    75 03                     JNE         L$309 
1D7B    E9 50 E4                  JMP         L$9 
1D7E                          L$309:
1D7E    8E D8                     MOV         DS,AX 
1D80    8B 5C 1C                  MOV         BX,word ptr 0x1c[SI] 
1D83    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
1D86    8B 56 E6                  MOV         DX,word ptr -0x1a[BP] 
1D89    E9 07 E6                  JMP         L$21 

Routine Size: 747 bytes,    Routine Base: Table_TEXT + 1AA1

1D8C                          void far TableCellNode::EndLayoutContext( Layout far &, Node far * ):
1D8C    56                        PUSH        SI 
1D8D    57                        PUSH        DI 
1D8E    55                        PUSH        BP 
1D8F    89 E5                     MOV         BP,SP 
1D91    83 EC 0E                  SUB         SP,0x000e 
1D94    53                        PUSH        BX 
1D95    51                        PUSH        CX 
1D96    8B 76 0A                  MOV         SI,word ptr 0xa[BP] 
1D99    BB 0D 00                  MOV         BX,0x000d 
1D9C    89 F0                     MOV         AX,SI 
1D9E    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
1DA1    9A 00 00 00 00            CALL        TableNode::Data far * far Node::FindParentDataOfType<TableNode::Data far >( Node::Type ) 
1DA6    89 C7                     MOV         DI,AX 
1DA8    89 56 FE                  MOV         word ptr -0x2[BP],DX 
1DAB    89 46 FA                  MOV         word ptr -0x6[BP],AX 
1DAE    89 56 FC                  MOV         word ptr -0x4[BP],DX 
1DB1    BB 0E 00                  MOV         BX,0x000e 
1DB4    89 F0                     MOV         AX,SI 
1DB6    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
1DB9    9A 00 00 00 00            CALL        TableRowNode::Data far * far Node::FindParentDataOfType<TableRowNode::Data far >( Node::Type ) 
1DBE    83 7E FE 00               CMP         word ptr -0x2[BP],0x0000 
1DC2    75 04                     JNE         L$310 
1DC4    85 FF                     TEST        DI,DI 
1DC6    74 3A                     JE          L$311 
1DC8                          L$310:
1DC8    8C D1                     MOV         CX,SS 
1DCA    8D 5E F2                  LEA         BX,-0xe[BP] 
1DCD    89 F0                     MOV         AX,SI 
1DCF    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
1DD2    9A 00 00 00 00            CALL        void far Node::CalculateEncapsulatingRect( Rect far & ) 
1DD7    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
1DDA    03 46 F8                  ADD         AX,word ptr -0x8[BP] 
1DDD    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1DE0    8B 5D 1C                  MOV         BX,word ptr 0x1c[DI] 
1DE3    01 C3                     ADD         BX,AX 
1DE5    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
1DE8    8B 44 05                  MOV         AX,word ptr 0x5[SI] 
1DEB    29 C3                     SUB         BX,AX 
1DED    89 5C 09                  MOV         word ptr 0x9[SI],BX 
1DF0    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1DF3    80 7D 14 00               CMP         byte ptr 0x14[DI],0x00 
1DF7    75 09                     JNE         L$311 
1DF9    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
1DFC    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
1DFF    89 44 07                  MOV         word ptr 0x7[SI],AX 
1E02                          L$311:
1E02    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
1E05    8B 56 EE                  MOV         DX,word ptr -0x12[BP] 
1E08    9A 00 00 00 00            CALL        void far Layout::BreakNewLine() 
1E0D    8E 5E EE                  MOV         DS,word ptr -0x12[BP] 
1E10    8B 7E F0                  MOV         DI,word ptr -0x10[BP] 
1E13    83 C7 14                  ADD         DI,0x0014 
1E16    C4 1D                     LES         BX,dword ptr [DI] 
1E18    26 8B 4F 08               MOV         CX,word ptr ES:0x8[BX] 
1E1C    26 8B 47 0A               MOV         AX,word ptr ES:0xa[BX] 
1E20    85 C0                     TEST        AX,AX 
1E22    75 04                     JNE         L$312 
1E24    85 C9                     TEST        CX,CX 
1E26    74 05                     JE          L$313 
1E28                          L$312:
1E28    89 0D                     MOV         word ptr [DI],CX 
1E2A    89 45 02                  MOV         word ptr 0x2[DI],AX 
1E2D                          L$313:
1E2D    8E 46 EE                  MOV         ES,word ptr -0x12[BP] 
1E30    8B 5E F0                  MOV         BX,word ptr -0x10[BP] 
1E33    83 C3 2C                  ADD         BX,0x002c 
1E36    26 C5 3F                  LDS         DI,dword ptr ES:[BX] 
1E39    8B 45 08                  MOV         AX,word ptr 0x8[DI] 
1E3C    8B 4D 0A                  MOV         CX,word ptr 0xa[DI] 
1E3F    85 C9                     TEST        CX,CX 
1E41    75 04                     JNE         L$314 
1E43    85 C0                     TEST        AX,AX 
1E45    74 07                     JE          L$315 
1E47                          L$314:
1E47    26 89 07                  MOV         word ptr ES:[BX],AX 
1E4A    26 89 4F 02               MOV         word ptr ES:0x2[BX],CX 
1E4E                          L$315:
1E4E    83 7E FC 00               CMP         word ptr -0x4[BP],0x0000 
1E52    75 09                     JNE         L$317 
1E54    83 7E FA 00               CMP         word ptr -0x6[BP],0x0000 
1E58    75 03                     JNE         L$317 
1E5A                          L$316:
1E5A    E9 71 E3                  JMP         L$9 
1E5D                          L$317:
1E5D    C5 5E FA                  LDS         BX,dword ptr -0x6[BP] 
1E60    80 7F 14 00               CMP         byte ptr 0x14[BX],0x00 
1E64    74 F4                     JE          L$316 
1E66    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
1E69    8B 5C 07                  MOV         BX,word ptr 0x7[SI] 
1E6C    C5 76 FA                  LDS         SI,dword ptr -0x6[BP] 
1E6F    03 5C 1A                  ADD         BX,word ptr 0x1a[SI] 
1E72    31 C9                     XOR         CX,CX 
1E74    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
1E77    8B 56 EE                  MOV         DX,word ptr -0x12[BP] 
1E7A    9A 00 00 00 00            CALL        void far Layout::PadHorizontal( int, int ) 
1E7F    EB D9                     JMP         L$316 

Routine Size: 245 bytes,    Routine Base: Table_TEXT + 1D8C

1E81                          void far TableCellNode::Draw( DrawContext far &, Node far * ):
1E81    56                        PUSH        SI 
1E82    57                        PUSH        DI 
1E83    55                        PUSH        BP 
1E84    89 E5                     MOV         BP,SP 
1E86    83 EC 20                  SUB         SP,0x0020 
1E89    89 DE                     MOV         SI,BX 
1E8B    89 4E FC                  MOV         word ptr -0x4[BP],CX 
1E8E    8B 7E 0A                  MOV         DI,word ptr 0xa[BP] 
1E91    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
1E96    8A 4F 09                  MOV         CL,byte ptr 0x9[BX] 
1E99    BB 0D 00                  MOV         BX,0x000d 
1E9C    89 F8                     MOV         AX,DI 
1E9E    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
1EA1    9A 00 00 00 00            CALL        TableNode::Data far * far Node::FindParentDataOfType<TableNode::Data far >( Node::Type ) 
1EA6    89 46 F4                  MOV         word ptr -0xc[BP],AX 
1EA9    89 56 F0                  MOV         word ptr -0x10[BP],DX 
1EAC    89 46 E4                  MOV         word ptr -0x1c[BP],AX 
1EAF    89 56 E6                  MOV         word ptr -0x1a[BP],DX 
1EB2    BB 0E 00                  MOV         BX,0x000e 
1EB5    89 F8                     MOV         AX,DI 
1EB7    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
1EBA    9A 00 00 00 00            CALL        Node far * far Node::FindParentOfType( Node::Type ) 
1EBF    89 7E E8                  MOV         word ptr -0x18[BP],DI 
1EC2    8B 5E 0C                  MOV         BX,word ptr 0xc[BP] 
1EC5    89 5E F8                  MOV         word ptr -0x8[BP],BX 
1EC8    83 7E F0 00               CMP         word ptr -0x10[BP],0x0000 
1ECC    75 06                     JNE         L$318 
1ECE    83 7E F4 00               CMP         word ptr -0xc[BP],0x0000 
1ED2    74 86                     JE          L$316 
1ED4                          L$318:
1ED4    8E 5E F0                  MOV         DS,word ptr -0x10[BP] 
1ED7    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
1EDA    80 7F 14 00               CMP         byte ptr 0x14[BX],0x00 
1EDE    75 03                     JNE         L$320 
1EE0                          L$319:
1EE0    E9 EB E2                  JMP         L$9 
1EE3                          L$320:
1EE3    85 D2                     TEST        DX,DX 
1EE5    75 04                     JNE         L$321 
1EE7    85 C0                     TEST        AX,AX 
1EE9    74 F5                     JE          L$319 
1EEB                          L$321:
1EEB    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
1EEE    8B 45 03                  MOV         AX,word ptr 0x3[DI] 
1EF1    89 46 FA                  MOV         word ptr -0x6[BP],AX 
1EF4    8B 45 05                  MOV         AX,word ptr 0x5[DI] 
1EF7    89 46 F2                  MOV         word ptr -0xe[BP],AX 
1EFA    8B 45 07                  MOV         AX,word ptr 0x7[DI] 
1EFD    89 46 F6                  MOV         word ptr -0xa[BP],AX 
1F00    8B 45 09                  MOV         AX,word ptr 0x9[DI] 
1F03    89 46 EA                  MOV         word ptr -0x16[BP],AX 
1F06    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
1F09    C5 1C                     LDS         BX,dword ptr [SI] 
1F0B    80 7F 08 00               CMP         byte ptr 0x8[BX],0x00 
1F0F    74 1B                     JE          L$322 
1F11    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
1F14    8A 45 1E                  MOV         AL,byte ptr 0x1e[DI] 
1F17    3C FF                     CMP         AL,0xff 
1F19    74 11                     JE          L$322 
1F1B    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
1F1E    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
1F21    3A 47 2E                  CMP         AL,byte ptr 0x2e[BX] 
1F24    74 06                     JE          L$322 
1F26    C6 46 FE 01               MOV         byte ptr -0x2[BP],0x01 
1F2A    EB 04                     JMP         L$323 
1F2C                          L$322:
1F2C    C6 46 FE 00               MOV         byte ptr -0x2[BP],0x00 
1F30                          L$323:
1F30    C5 5E E4                  LDS         BX,dword ptr -0x1c[BP] 
1F33    80 7F 1E 00               CMP         byte ptr 0x1e[BX],0x00 
1F37    75 03                     JNE         L$324 
1F39    E9 0E 01                  JMP         L$327 
1F3C                          L$324:
1F3C    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
1F3F    C5 3C                     LDS         DI,dword ptr [SI] 
1F41    8B 5D 0A                  MOV         BX,word ptr 0xa[DI] 
1F44    89 5E E0                  MOV         word ptr -0x20[BP],BX 
1F47    8E 45 0C                  MOV         ES,word ptr 0xc[DI] 
1F4A    88 4E E2                  MOV         byte ptr -0x1e[BP],CL 
1F4D    C6 46 E3 00               MOV         byte ptr -0x1d[BP],0x00 
1F51    FF 76 E2                  PUSH        word ptr -0x1e[BP] 
1F54    FF 76 F6                  PUSH        word ptr -0xa[BP] 
1F57    FF 76 F2                  PUSH        word ptr -0xe[BP] 
1F5A    FF 76 FA                  PUSH        word ptr -0x6[BP] 
1F5D    89 F3                     MOV         BX,SI 
1F5F    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
1F62    89 F8                     MOV         AX,DI 
1F64    8C DA                     MOV         DX,DS 
1F66    8B 7E E0                  MOV         DI,word ptr -0x20[BP] 
1F69    26 FF 5D 04               CALL        dword ptr ES:0x4[DI] 
1F6D    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
1F70    C5 3C                     LDS         DI,dword ptr [SI] 
1F72    8B 5D 0A                  MOV         BX,word ptr 0xa[DI] 
1F75    89 5E E0                  MOV         word ptr -0x20[BP],BX 
1F78    8E 45 0C                  MOV         ES,word ptr 0xc[DI] 
1F7B    FF 76 E2                  PUSH        word ptr -0x1e[BP] 
1F7E    FF 76 F6                  PUSH        word ptr -0xa[BP] 
1F81    8B 46 F2                  MOV         AX,word ptr -0xe[BP] 
1F84    03 46 EA                  ADD         AX,word ptr -0x16[BP] 
1F87    48                        DEC         AX 
1F88    50                        PUSH        AX 
1F89    FF 76 FA                  PUSH        word ptr -0x6[BP] 
1F8C    89 F3                     MOV         BX,SI 
1F8E    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
1F91    89 F8                     MOV         AX,DI 
1F93    8C DA                     MOV         DX,DS 
1F95    8B 7E E0                  MOV         DI,word ptr -0x20[BP] 
1F98    26 FF 5D 04               CALL        dword ptr ES:0x4[DI] 
1F9C    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
1F9F    C5 3C                     LDS         DI,dword ptr [SI] 
1FA1    8B 5D 0A                  MOV         BX,word ptr 0xa[DI] 
1FA4    89 5E E0                  MOV         word ptr -0x20[BP],BX 
1FA7    8E 45 0C                  MOV         ES,word ptr 0xc[DI] 
1FAA    FF 76 E2                  PUSH        word ptr -0x1e[BP] 
1FAD    8B 46 EA                  MOV         AX,word ptr -0x16[BP] 
1FB0    48                        DEC         AX 
1FB1    48                        DEC         AX 
1FB2    89 46 EC                  MOV         word ptr -0x14[BP],AX 
1FB5    50                        PUSH        AX 
1FB6    8B 46 F2                  MOV         AX,word ptr -0xe[BP] 
1FB9    40                        INC         AX 
1FBA    89 46 EE                  MOV         word ptr -0x12[BP],AX 
1FBD    50                        PUSH        AX 
1FBE    FF 76 FA                  PUSH        word ptr -0x6[BP] 
1FC1    89 F3                     MOV         BX,SI 
1FC3    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
1FC6    89 F8                     MOV         AX,DI 
1FC8    8C DA                     MOV         DX,DS 
1FCA    8B 7E E0                  MOV         DI,word ptr -0x20[BP] 
1FCD    26 FF 5D 08               CALL        dword ptr ES:0x8[DI] 
1FD1    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
1FD4    C5 3C                     LDS         DI,dword ptr [SI] 
1FD6    8B 5D 0A                  MOV         BX,word ptr 0xa[DI] 
1FD9    89 5E E0                  MOV         word ptr -0x20[BP],BX 
1FDC    8E 45 0C                  MOV         ES,word ptr 0xc[DI] 
1FDF    FF 76 E2                  PUSH        word ptr -0x1e[BP] 
1FE2    FF 76 EC                  PUSH        word ptr -0x14[BP] 
1FE5    FF 76 EE                  PUSH        word ptr -0x12[BP] 
1FE8    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
1FEB    03 46 F6                  ADD         AX,word ptr -0xa[BP] 
1FEE    48                        DEC         AX 
1FEF    50                        PUSH        AX 
1FF0    89 F3                     MOV         BX,SI 
1FF2    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
1FF5    89 F8                     MOV         AX,DI 
1FF7    8C DA                     MOV         DX,DS 
1FF9    8B 7E E0                  MOV         DI,word ptr -0x20[BP] 
1FFC    26 FF 5D 08               CALL        dword ptr ES:0x8[DI] 
2000    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
2004    75 03                     JNE         L$326 
2006                          L$325:
2006    E9 C5 E1                  JMP         L$9 
2009                          L$326:
2009    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
200C    C5 3C                     LDS         DI,dword ptr [SI] 
200E    8B 5D 0A                  MOV         BX,word ptr 0xa[DI] 
2011    89 5E E2                  MOV         word ptr -0x1e[BP],BX 
2014    8B 45 0C                  MOV         AX,word ptr 0xc[DI] 
2017    89 46 E0                  MOV         word ptr -0x20[BP],AX 
201A    8E 46 F8                  MOV         ES,word ptr -0x8[BP] 
201D    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
2020    26 8A 47 1E               MOV         AL,byte ptr ES:0x1e[BX] 
2024    30 E4                     XOR         AH,AH 
2026    50                        PUSH        AX 
2027    FF 76 EC                  PUSH        word ptr -0x14[BP] 
202A    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
202D    48                        DEC         AX 
202E    48                        DEC         AX 
202F    50                        PUSH        AX 
2030    FF 76 EE                  PUSH        word ptr -0x12[BP] 
2033    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
2036    40                        INC         AX 
2037    50                        PUSH        AX 
2038    89 F3                     MOV         BX,SI 
203A    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
203D    89 F8                     MOV         AX,DI 
203F    8C DA                     MOV         DX,DS 
2041    8E 5E E0                  MOV         DS,word ptr -0x20[BP] 
2044    8B 76 E2                  MOV         SI,word ptr -0x1e[BP] 
2047    E9 81 E1                  JMP         L$8 
204A                          L$327:
204A    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
204D    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
2050    80 7F 1E FF               CMP         byte ptr 0x1e[BX],0xff 
2054    74 B0                     JE          L$325 
2056    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
2059    C5 3C                     LDS         DI,dword ptr [SI] 
205B    80 7D 08 00               CMP         byte ptr 0x8[DI],0x00 
205F    74 A5                     JE          L$325 
2061    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
2065    74 9F                     JE          L$325 
2067    8B 5D 0A                  MOV         BX,word ptr 0xa[DI] 
206A    89 5E E0                  MOV         word ptr -0x20[BP],BX 
206D    8B 45 0C                  MOV         AX,word ptr 0xc[DI] 
2070    89 46 E2                  MOV         word ptr -0x1e[BP],AX 
2073    8E 46 F8                  MOV         ES,word ptr -0x8[BP] 
2076    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
2079    26 8A 57 1E               MOV         DL,byte ptr ES:0x1e[BX] 
207D    30 F6                     XOR         DH,DH 
207F    52                        PUSH        DX 
2080    FF 76 EA                  PUSH        word ptr -0x16[BP] 
2083    FF 76 F6                  PUSH        word ptr -0xa[BP] 
2086    FF 76 F2                  PUSH        word ptr -0xe[BP] 
2089    FF 76 FA                  PUSH        word ptr -0x6[BP] 
208C    89 F3                     MOV         BX,SI 
208E    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
2091    89 F8                     MOV         AX,DI 
2093    8C DA                     MOV         DX,DS 
2095    C5 76 E0                  LDS         SI,dword ptr -0x20[BP] 
2098    E9 30 E1                  JMP         L$8 

Routine Size: 538 bytes,    Routine Base: Table_TEXT + 1E81

No disassembly errors

List of external references

SYMBOL
-------
__I4D			0DC5 1024 11D6 1307 137B 
__I4M			0DBB 1013 11CC 1240 12EA 135E 
ElementStyle const far & far Node::GetStyle()
			158D 15BA 1A2A 1A70 
int far Layout::CalculateWidth( ExplicitDimension )
			0CCA 10D6 
LinearAllocator far MemoryManager::pageAllocator
			0490 04B2 04B8 04F5 04F9 0505 0570 0575 057A 057F 058E 0594 05A6 05AB 05B0 05C9 05CF 05D4 05D9 05DE 05FA 0604 060A 0628 0698 06A2 06B4 06BA 06BF 06C4 06C9 06CE 06EA 06F0 0704 0709 070E 0717 071C 0721 0726 073B 0744 0749 074E 075C 0761 0766 079C 07BE 07C4 0801 0805 0811 087C 0881 0886 088B 089A 08A0 08B2 08B7 08BC 08D5 08DB 08E0 08E5 08EA 0906 0910 0916 0934 09A4 09AE 09C0 09C6 09CB 09D0 09D5 09DA 09F6 09FC 0A10 0A15 0A1A 0A23 0A28 0A2D 0A32 0A47 0A50 0A55 0A5A 0A68 0A6D 0A72 
Node far * far Node::FindParentOfType( Node::Type )
			1EBB 
Stack<Coord far >::Entry far * far Allocator::Alloc<Stack<Coord far >::Entry far >()
			023D 145E 17F9 1D18 
Stack<LayoutParams far >::Entry far * far Allocator::Alloc<Stack<LayoutParams far >::Entry far >()
			02D4 1509 188E 1B33 
TableCellNode::Data far * far Allocator::Alloc<TableCellNode::Data far,bool far >( bool )
			1A5D 
TableNode::Data far * far Allocator::Alloc<TableNode::Data far >()
			0002 
TableNode::Data far * far Node::FindParentDataOfType<TableNode::Data far >( Node::Type )
			170A 1900 1AC1 1DA2 1EA2 
TableRowNode::Data far * far Allocator::Alloc<TableRowNode::Data far >()
			16DF 
TableRowNode::Data far * far Node::FindParentDataOfType<TableRowNode::Data far >( Node::Type )
			1AD4 1DBA 
VideoDriver far * far Platform::video
			007E 0D98 1E94 
void far * far operator new []( int unsigned )
			051E 0641 082A 094D 
void far Layout::BreakNewLine()
			01F2 16D7 16FD 1918 1E09 
void far Layout::PadHorizontal( int, int )
			037B 15E2 1CC4 1E7B 
void far Layout::PadVertical( int )
			0394 16CC 
void far Layout::RecalculateLayoutForNode( Node far * )
			1613 
void far Layout::RestrictHorizontal( int )
			1CB1 
void far MemoryDebugLog( char const far *, ... )
			04E4 05BD 05ED 06DD 0731 07F0 08C9 08F9 09E9 0A3D 
void far Node::CalculateEncapsulatingRect( Rect far & )
			1DD3 
void far Node::SetStyle( ElementStyle const far & )
			1A4A 

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 BYTE USE16 00000000 bytes

Segment: _DATA BYTE USE16 00000000 bytes

Segment: _BSS BYTE USE16 00000000 bytes

BSS Size: 0 bytes

Segment: Table_DATA1 PARA USE16 00000000 bytes

Segment: Table_DATA2 BYTE USE16 000000FE bytes
0000                          L$328:
0000    4C 49 4E 41 4C 4C 4F 43 20 66 61 69 6C 2D 74 6F LINALLOC fail-to
0010    6F 2D 6C 61 72 67 65 20 73 69 7A 65 3D 25 6C 75 o-large size=%lu
0020    20 63 68 75 6E 6B 44 61 74 61 3D 25 75 00        chunkData=%u.
002E                          L$329:
002E    4C 49 4E 41 4C 4C 4F 43 20 69 6E 69 74 20 66 69 LINALLOC init fi
003E    72 73 74 3D 25 70 20 63 68 75 6E 6B 3D 25 75 00 rst=%p chunk=%u.
004E                          L$330:
004E    4C 49 4E 41 4C 4C 4F 43 20 66 61 69 6C 2D 6E 6F LINALLOC fail-no
005E    2D 63 75 72 72 65 6E 74 20 73 69 7A 65 3D 25 6C -current size=%l
006E    75 20 63 68 75 6E 6B 73 3D 25 6C 64 20 75 73 65 u chunks=%ld use
007E    64 3D 25 6C 64 00                               d=%ld.
0084                          L$331:
0084    4C 49 4E 41 4C 4C 4F 43 20 66 61 69 6C 2D 6E 65 LINALLOC fail-ne
0094    77 2D 63 68 75 6E 6B 20 73 69 7A 65 3D 25 6C 75 w-chunk size=%lu
00A4    20 63 68 75 6E 6B 73 3D 25 6C 64 20 75 73 65 64  chunks=%ld used
00B4    3D 25 6C 64 20 63 68 75 6E 6B 3D 25 75 00       =%ld chunk=%u.
00C2                          L$332:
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
0012    75 04                     JNE         L$333 
0014    85 C0                     TEST        AX,AX 
0016    74 6F                     JE          L$335 
0018                          L$333:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 34 00                  MOV         AX,0x0034 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    85 D2                     TEST        DX,DX 
0026    75 04                     JNE         L$334 
0028    85 C0                     TEST        AX,AX 
002A    74 5F                     JE          L$336 
002C                          L$334:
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
0085    EB 04                     JMP         L$336 
0087                          L$335:
0087    31 C0                     XOR         AX,AX 
0089    31 D2                     XOR         DX,DX 
008B                          L$336:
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
0012    75 04                     JNE         L$337 
0014    85 C0                     TEST        AX,AX 
0016    74 40                     JE          L$339 
0018                          L$337:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 20 00                  MOV         AX,0x0020 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    85 D2                     TEST        DX,DX 
0026    75 04                     JNE         L$338 
0028    85 C0                     TEST        AX,AX 
002A    74 30                     JE          L$340 
002C                          L$338:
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
0056    EB 04                     JMP         L$340 
0058                          L$339:
0058    31 C0                     XOR         AX,AX 
005A    31 D2                     XOR         DX,DX 
005C                          L$340:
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
0018    75 04                     JNE         L$341 
001A    85 C0                     TEST        AX,AX 
001C    74 3C                     JE          L$345 
001E                          L$341:
001E    89 C3                     MOV         BX,AX 
0020    89 D1                     MOV         CX,DX 
0022    B8 26 00                  MOV         AX,0x0026 
0025    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
002A    89 C6                     MOV         SI,AX 
002C    89 D7                     MOV         DI,DX 
002E    85 D2                     TEST        DX,DX 
0030    75 04                     JNE         L$342 
0032    85 C0                     TEST        AX,AX 
0034    74 5F                     JE          L$349 
0036                          L$342:
0036    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
003A    74 04                     JE          L$343 
003C    B1 01                     MOV         CL,0x01 
003E    EB 02                     JMP         L$344 
0040                          L$343:
0040    30 C9                     XOR         CL,CL 
0042                          L$344:
0042    BB 0F 00                  MOV         BX,0x000f 
0045    89 F0                     MOV         AX,SI 
0047    89 FA                     MOV         DX,DI 
0049    9A 00 00 00 00            CALL        far Node::Node( Node::Type ) 
004E    89 C3                     MOV         BX,AX 
0050    8E DA                     MOV         DS,DX 
0052    84 C9                     TEST        CL,CL 
0054    74 06                     JE          L$346 
0056    B0 01                     MOV         AL,0x01 
0058    EB 04                     JMP         L$347 
005A                          L$345:
005A    EB 35                     JMP         L$348 
005C                          L$346:
005C    30 C0                     XOR         AL,AL 
005E                          L$347:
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
008F    EB 04                     JMP         L$349 
0091                          L$348:
0091    31 C0                     XOR         AX,AX 
0093    31 D2                     XOR         DX,DX 
0095                          L$349:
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
0011    75 08                     JNE         L$350 
0013    85 C0                     TEST        AX,AX 
0015    75 04                     JNE         L$350 
0017    31 C0                     XOR         AX,AX 
0019    31 D2                     XOR         DX,DX 
001B                          L$350:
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
0011    75 08                     JNE         L$351 
0013    85 C0                     TEST        AX,AX 
0015    75 04                     JNE         L$351 
0017    31 C0                     XOR         AX,AX 
0019    31 D2                     XOR         DX,DX 
001B                          L$351:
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
0012    75 04                     JNE         L$352 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$353 
0018                          L$352:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$354 
0026                          L$353:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$354:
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
0012    75 04                     JNE         L$355 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$356 
0018                          L$355:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$357 
0026                          L$356:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$357:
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
			Table_TEXT		00001A54
TableNode::Data far * far TableNode::Construct( Allocator far & )
			Table_TEXT		00000000
TableRowNode::Data far * far TableRowNode::Construct( Allocator far & )
			Table_TEXT		000016DE
void far TableCellNode::ApplyStyle( Node far * )
			Table_TEXT		00001A61
void far TableCellNode::BeginLayoutContext( Layout far &, Node far * )
			Table_TEXT		00001AA1
void far TableCellNode::Draw( DrawContext far &, Node far * )
			Table_TEXT		00001E81
void far TableCellNode::EndLayoutContext( Layout far &, Node far * )
			Table_TEXT		00001D8C
void far TableNode::BeginLayoutContext( Layout far &, Node far * )
			Table_TEXT		000001D6
void far TableNode::Draw( DrawContext far &, Node far * )
			Table_TEXT		00000024
void far TableNode::EndLayoutContext( Layout far &, Node far * )
			Table_TEXT		0000039A
void far TableRowNode::ApplyStyle( Node far * )
			Table_TEXT		00001A1B
void far TableRowNode::BeginLayoutContext( Layout far &, Node far * )
			Table_TEXT		000016E3
void far TableRowNode::EndLayoutContext( Layout far &, Node far * )
			Table_TEXT		000018E3
