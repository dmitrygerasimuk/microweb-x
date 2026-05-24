Module: F:\DOS\MICROWEB\dev\lib\inflate\inflate.c
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: inflate_TEXT BYTE USE16 00000664 bytes
0000                          deflate_rev_word_:
0000    53                        PUSH        BX 
0001    51                        PUSH        CX 
0002    56                        PUSH        SI 
0003    89 C6                     MOV         SI,AX 
0005    88 D0                     MOV         AL,DL 
0007    31 D2                     XOR         DX,DX 
0009    BB 01 00                  MOV         BX,0x0001 
000C    30 E4                     XOR         AH,AH 
000E    29 D8                     SUB         AX,BX 
0010    88 C1                     MOV         CL,AL 
0012    89 D8                     MOV         AX,BX 
0014    D3 E0                     SHL         AX,CL 
0016                          L$1:
0016    85 C0                     TEST        AX,AX 
0018    76 0C                     JBE         L$3 
001A    85 C6                     TEST        SI,AX 
001C    74 02                     JE          L$2 
001E    09 DA                     OR          DX,BX 
0020                          L$2:
0020    D1 E3                     SHL         BX,0x01 
0022    D1 E8                     SHR         AX,0x01 
0024    EB F0                     JMP         L$1 
0026                          L$3:
0026    89 D0                     MOV         AX,DX 
0028    5E                        POP         SI 
0029    59                        POP         CX 
002A    5B                        POP         BX 
002B    C3                        RET         
002C                          deflate_bitmask_:
002C    51                        PUSH        CX 
002D    88 C1                     MOV         CL,AL 
002F    B8 01 00                  MOV         AX,0x0001 
0032    D3 E0                     SHL         AX,CL 
0034    48                        DEC         AX 
0035    59                        POP         CX 
0036    C3                        RET         
0037                          deflate_get_word_:
0037    53                        PUSH        BX 
0038    51                        PUSH        CX 
0039    52                        PUSH        DX 
003A    56                        PUSH        SI 
003B    57                        PUSH        DI 
003C    55                        PUSH        BP 
003D    89 E5                     MOV         BP,SP 
003F    50                        PUSH        AX 
0040    36 C5 1E 00 00            LDS         BX,dword ptr SS:_deflate_input_now 
0045    8A 07                     MOV         AL,byte ptr [BX] 
0047    30 E4                     XOR         AH,AH 
0049    36 8A 16 00 00            MOV         DL,byte ptr SS:_deflate_bit_offset 
004E    30 F6                     XOR         DH,DH 
0050    89 D1                     MOV         CX,DX 
0052    89 C7                     MOV         DI,AX 
0054    D3 FF                     SAR         DI,CL 
0056    8A 47 01                  MOV         AL,byte ptr 0x1[BX] 
0059    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
005C    88 66 FF                  MOV         byte ptr -0x1[BP],AH 
005F    88 D0                     MOV         AL,DL 
0061    B9 08 00                  MOV         CX,0x0008 
0064    29 D1                     SUB         CX,DX 
0066    8B 76 FE                  MOV         SI,word ptr -0x2[BP] 
0069    D3 E6                     SHL         SI,CL 
006B    09 FE                     OR          SI,DI 
006D    84 D2                     TEST        DL,DL 
006F    74 1B                     JE          L$4 
0071    8A 57 02                  MOV         DL,byte ptr 0x2[BX] 
0074    E8 00 00                  CALL        deflate_bitmask_ 
0077    20 C2                     AND         DL,AL 
0079    36 A0 00 00               MOV         AL,byte ptr SS:_deflate_bit_offset 
007D    30 E4                     XOR         AH,AH 
007F    BB 10 00                  MOV         BX,0x0010 
0082    29 C3                     SUB         BX,AX 
0084    88 D9                     MOV         CL,BL 
0086    89 D0                     MOV         AX,DX 
0088    D3 E0                     SHL         AX,CL 
008A    09 C6                     OR          SI,AX 
008C                          L$4:
008C    89 F0                     MOV         AX,SI 
008E                          L$5:
008E    89 EC                     MOV         SP,BP 
0090    5D                        POP         BP 
0091    5F                        POP         DI 
0092                          L$6:
0092    5E                        POP         SI 
0093    5A                        POP         DX 
0094    59                        POP         CX 
0095    5B                        POP         BX 
0096    C3                        RET         
0097                          deflate_get_bits_:
0097    53                        PUSH        BX 
0098    52                        PUSH        DX 
0099    55                        PUSH        BP 
009A    31 ED                     XOR         BP,BP 
009C    88 C2                     MOV         DL,AL 
009E    E8 00 00                  CALL        deflate_get_word_ 
00A1    89 C3                     MOV         BX,AX 
00A3    00 96 00 00               ADD         byte ptr _deflate_bit_offset[BP],DL 
00A7                          L$7:
00A7    80 BE 00 00 08            CMP         byte ptr _deflate_bit_offset[BP],0x08 
00AC    72 0B                     JB          L$8 
00AE    FF 86 00 00               INC         word ptr _deflate_input_now[BP] 
00B2    80 AE 00 00 08            SUB         byte ptr _deflate_bit_offset[BP],0x08 
00B7    EB EE                     JMP         L$7 
00B9                          L$8:
00B9    88 D0                     MOV         AL,DL 
00BB    30 E4                     XOR         AH,AH 
00BD    E8 00 00                  CALL        deflate_bitmask_ 
00C0    21 D8                     AND         AX,BX 
00C2    5D                        POP         BP 
00C3    5A                        POP         DX 
00C4    5B                        POP         BX 
00C5    C3                        RET         
00C6                          deflate_build_alphabet_:
00C6    51                        PUSH        CX 
00C7    56                        PUSH        SI 
00C8    57                        PUSH        DI 
00C9    55                        PUSH        BP 
00CA    89 E5                     MOV         BP,SP 
00CC    83 EC 06                  SUB         SP,0x0006 
00CF    89 C6                     MOV         SI,AX 
00D1    8E DA                     MOV         DS,DX 
00D3    89 5E FC                  MOV         word ptr -0x4[BP],BX 
00D6    31 FF                     XOR         DI,DI 
00D8    31 D2                     XOR         DX,DX 
00DA    31 C0                     XOR         AX,AX 
00DC    C4 5E 0A                  LES         BX,dword ptr 0xa[BP] 
00DF                          L$9:
00DF    26 C6 07 00               MOV         byte ptr ES:[BX],0x00 
00E3    43                        INC         BX 
00E4    40                        INC         AX 
00E5    3D 10 00                  CMP         AX,0x0010 
00E8    72 F5                     JB          L$9 
00EA    C7 46 FE 00 00            MOV         word ptr -0x2[BP],0x0000 
00EF    89 F3                     MOV         BX,SI 
00F1    8E 46 0C                  MOV         ES,word ptr 0xc[BP] 
00F4                          L$10:
00F4    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
00F7    3B 46 FC                  CMP         AX,word ptr -0x4[BP] 
00FA    73 20                     JAE         L$13 
00FC    8A 07                     MOV         AL,byte ptr [BX] 
00FE    84 C0                     TEST        AL,AL 
0100    74 0A                     JE          L$11 
0102    30 E4                     XOR         AH,AH 
0104    8B 76 0A                  MOV         SI,word ptr 0xa[BP] 
0107    01 C6                     ADD         SI,AX 
0109    26 FE 04                  INC         byte ptr ES:[SI] 
010C                          L$11:
010C    8A 07                     MOV         AL,byte ptr [BX] 
010E    30 E4                     XOR         AH,AH 
0110    39 D0                     CMP         AX,DX 
0112    76 02                     JBE         L$12 
0114    89 C2                     MOV         DX,AX 
0116                          L$12:
0116    43                        INC         BX 
0117    FF 46 FE                  INC         word ptr -0x2[BP] 
011A    EB D8                     JMP         L$10 
011C                          L$13:
011C    B8 01 00                  MOV         AX,0x0001 
011F    8B 5E 0E                  MOV         BX,word ptr 0xe[BP] 
0122    43                        INC         BX 
0123    43                        INC         BX 
0124    8E 46 10                  MOV         ES,word ptr 0x10[BP] 
0127    8B 76 0A                  MOV         SI,word ptr 0xa[BP] 
012A    01 C6                     ADD         SI,AX 
012C    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
012F                          L$14:
012F    39 D0                     CMP         AX,DX 
0131    77 18                     JA          L$15 
0133    8A 4C FF                  MOV         CL,byte ptr -0x1[SI] 
0136    88 4E FA                  MOV         byte ptr -0x6[BP],CL 
0139    C6 46 FB 00               MOV         byte ptr -0x5[BP],0x00 
013D    03 7E FA                  ADD         DI,word ptr -0x6[BP] 
0140    D1 E7                     SHL         DI,0x01 
0142    26 89 3F                  MOV         word ptr ES:[BX],DI 
0145    43                        INC         BX 
0146    43                        INC         BX 
0147    46                        INC         SI 
0148    40                        INC         AX 
0149    EB E4                     JMP         L$14 
014B                          L$15:
014B    89 EC                     MOV         SP,BP 
014D    5D                        POP         BP 
014E    5F                        POP         DI 
014F    5E                        POP         SI 
0150    59                        POP         CX 
0151    C2 08 00                  RET         0x0008 
0154                          deflate_huff_:
0154    51                        PUSH        CX 
0155    56                        PUSH        SI 
0156    57                        PUSH        DI 
0157    55                        PUSH        BP 
0158    89 E5                     MOV         BP,SP 
015A    50                        PUSH        AX 
015B    50                        PUSH        AX 
015C    50                        PUSH        AX 
015D    52                        PUSH        DX 
015E    53                        PUSH        BX 
015F    E8 00 00                  CALL        deflate_get_word_ 
0162    89 46 FE                  MOV         word ptr -0x2[BP],AX 
0165    B3 01                     MOV         BL,0x01 
0167    EB 07                     JMP         L$17 
0169                          L$16:
0169    FE C3                     INC         BL 
016B    80 FB 10                  CMP         BL,0x10 
016E    73 4C                     JAE         L$19 
0170                          L$17:
0170    88 D9                     MOV         CL,BL 
0172    30 ED                     XOR         CH,CH 
0174    89 CA                     MOV         DX,CX 
0176    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
0179    E8 00 00                  CALL        deflate_rev_word_ 
017C    89 46 FC                  MOV         word ptr -0x4[BP],AX 
017F    C5 7E 0A                  LDS         DI,dword ptr 0xa[BP] 
0182    01 CF                     ADD         DI,CX 
0184    80 3D 00                  CMP         byte ptr [DI],0x00 
0187    74 E0                     JE          L$16 
0189    89 CA                     MOV         DX,CX 
018B    D1 E2                     SHL         DX,0x01 
018D    C4 76 0E                  LES         SI,dword ptr 0xe[BP] 
0190    01 D6                     ADD         SI,DX 
0192    26 3B 04                  CMP         AX,word ptr ES:[SI] 
0195    72 D2                     JB          L$16 
0197    8A 15                     MOV         DL,byte ptr [DI] 
0199    30 F6                     XOR         DH,DH 
019B    26 03 14                  ADD         DX,word ptr ES:[SI] 
019E    39 D0                     CMP         AX,DX 
01A0    73 C7                     JAE         L$16 
01A2    36 00 1E 00 00            ADD         byte ptr SS:_deflate_bit_offset,BL 
01A7                          L$18:
01A7    36 80 3E 00 00 08         CMP         byte ptr SS:_deflate_bit_offset,0x08 
01AD    72 0F                     JB          L$20 
01AF    36 FF 06 00 00            INC         word ptr SS:_deflate_input_now 
01B4    36 80 2E 00 00 08         SUB         byte ptr SS:_deflate_bit_offset,0x08 
01BA    EB EB                     JMP         L$18 
01BC                          L$19:
01BC    EB 2E                     JMP         L$25 
01BE                          L$20:
01BE    8A 76 FC                  MOV         DH,byte ptr -0x4[BP] 
01C1    88 D8                     MOV         AL,BL 
01C3    30 E4                     XOR         AH,AH 
01C5    D1 E0                     SHL         AX,0x01 
01C7    C5 76 0E                  LDS         SI,dword ptr 0xe[BP] 
01CA    01 C6                     ADD         SI,AX 
01CC    8A 14                     MOV         DL,byte ptr [SI] 
01CE    31 C0                     XOR         AX,AX 
01D0    8B 76 FA                  MOV         SI,word ptr -0x6[BP] 
01D3    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
01D6                          L$21:
01D6    3B 46 F6                  CMP         AX,word ptr -0xa[BP] 
01D9    73 8E                     JAE         L$16 
01DB    3A 1C                     CMP         BL,byte ptr [SI] 
01DD    75 09                     JNE         L$24 
01DF    38 F2                     CMP         DL,DH 
01E1    75 03                     JNE         L$23 
01E3                          L$22:
01E3    E9 65 FF                  JMP         L$15 
01E6                          L$23:
01E6    FE C2                     INC         DL 
01E8                          L$24:
01E8    46                        INC         SI 
01E9    40                        INC         AX 
01EA    EB EA                     JMP         L$21 
01EC                          L$25:
01EC    B8 FF FF                  MOV         AX,0xffff 
01EF    EB F2                     JMP         L$22 
01F1                          deflate_huffman_:
01F1    51                        PUSH        CX 
01F2    56                        PUSH        SI 
01F3    57                        PUSH        DI 
01F4    55                        PUSH        BP 
01F5    89 E5                     MOV         BP,SP 
01F7    83 EC 06                  SUB         SP,0x0006 
01FA    89 C6                     MOV         SI,AX 
01FC    89 56 FA                  MOV         word ptr -0x6[BP],DX 
01FF    89 5E FE                  MOV         word ptr -0x2[BP],BX 
0202                          L$26:
0202    16                        PUSH        SS 
0203    B8 00 00                  MOV         AX,offset _deflate_next_code_ll 
0206    50                        PUSH        AX 
0207    16                        PUSH        SS 
0208    B8 00 00                  MOV         AX,offset _deflate_bl_count_ll 
020B    50                        PUSH        AX 
020C    8B 5E FE                  MOV         BX,word ptr -0x2[BP] 
020F    89 F0                     MOV         AX,SI 
0211    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
0214    E8 00 00                  CALL        deflate_huff_ 
0217    89 C3                     MOV         BX,AX 
0219    89 C2                     MOV         DX,AX 
021B    3D 00 01                  CMP         AX,0x0100 
021E    73 31                     JAE         L$29 
0220    36 8B 1E 00 00            MOV         BX,word ptr SS:_deflate_output_now 
0225    36 A1 02 00               MOV         AX,word ptr SS:_deflate_output_now+0x2 
0229    36 8B 3E 00 00            MOV         DI,word ptr SS:_deflate_output_end 
022E    36 8B 0E 02 00            MOV         CX,word ptr SS:_deflate_output_end+0x2 
0233    39 C8                     CMP         AX,CX 
0235    75 09                     JNE         L$28 
0237    39 FB                     CMP         BX,DI 
0239    75 05                     JNE         L$28 
023B                          L$27:
023B    B0 FA                     MOV         AL,0xfa 
023D    E9 BA 00                  JMP         L$37 
0240                          L$28:
0240    8E D8                     MOV         DS,AX 
0242    88 17                     MOV         byte ptr [BX],DL 
0244    36 FF 06 00 00            INC         word ptr SS:_deflate_output_now 
0249    36 FF 06 00 00            INC         word ptr SS:_deflate_output_count 
024E    E9 96 00                  JMP         L$35 
0251                          L$29:
0251    74 07                     JE          L$30 
0253    3D FF FF                  CMP         AX,0xffff 
0256    75 05                     JNE         L$31 
0258    B0 F7                     MOV         AL,0xf7 
025A                          L$30:
025A    E9 9D 00                  JMP         L$37 
025D                          L$31:
025D    89 C7                     MOV         DI,AX 
025F    D1 E7                     SHL         DI,0x01 
0261    36 8B 8D FE FD            MOV         CX,word ptr SS:_deflate_length_offsets-0x202[DI] 
0266    36 8A 87 FF FE            MOV         AL,byte ptr SS:_deflate_length_bits-0x101[BX] 
026B    84 C0                     TEST        AL,AL 
026D    74 07                     JE          L$32 
026F    30 E4                     XOR         AH,AH 
0271    E8 00 00                  CALL        deflate_get_bits_ 
0274    01 C1                     ADD         CX,AX 
0276                          L$32:
0276    16                        PUSH        SS 
0277    B8 00 00                  MOV         AX,offset _deflate_next_code_d 
027A    50                        PUSH        AX 
027B    16                        PUSH        SS 
027C    B8 00 00                  MOV         AX,offset _deflate_bl_count_d 
027F    50                        PUSH        AX 
0280    8A 5E 0E                  MOV         BL,byte ptr 0xe[BP] 
0283    30 FF                     XOR         BH,BH 
0285    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
0288    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
028B    E8 00 00                  CALL        deflate_huff_ 
028E    89 C3                     MOV         BX,AX 
0290    89 C7                     MOV         DI,AX 
0292    D1 E7                     SHL         DI,0x01 
0294    36 8B 95 00 00            MOV         DX,word ptr SS:_deflate_distance_offsets[DI] 
0299    36 8A 87 00 00            MOV         AL,byte ptr SS:_deflate_distance_bits[BX] 
029E    84 C0                     TEST        AL,AL 
02A0    74 07                     JE          L$33 
02A2    30 E4                     XOR         AH,AH 
02A4    E8 00 00                  CALL        deflate_get_bits_ 
02A7    01 C2                     ADD         DX,AX 
02A9                          L$33:
02A9    49                        DEC         CX 
02AA    83 F9 FF                  CMP         CX,0xffff 
02AD    74 38                     JE          L$35 
02AF    36 8B 1E 00 00            MOV         BX,word ptr SS:_deflate_output_now 
02B4    36 A1 02 00               MOV         AX,word ptr SS:_deflate_output_now+0x2 
02B8    36 8B 3E 00 00            MOV         DI,word ptr SS:_deflate_output_end 
02BD    89 7E FC                  MOV         word ptr -0x4[BP],DI 
02C0    36 8B 3E 02 00            MOV         DI,word ptr SS:_deflate_output_end+0x2 
02C5    39 F8                     CMP         AX,DI 
02C7    75 08                     JNE         L$34 
02C9    3B 5E FC                  CMP         BX,word ptr -0x4[BP] 
02CC    75 03                     JNE         L$34 
02CE    E9 6A FF                  JMP         L$27 
02D1                          L$34:
02D1    8E D8                     MOV         DS,AX 
02D3    89 DF                     MOV         DI,BX 
02D5    29 D7                     SUB         DI,DX 
02D7    8A 05                     MOV         AL,byte ptr [DI] 
02D9    88 07                     MOV         byte ptr [BX],AL 
02DB    36 FF 06 00 00            INC         word ptr SS:_deflate_output_now 
02E0    36 FF 06 00 00            INC         word ptr SS:_deflate_output_count 
02E5    EB C2                     JMP         L$33 
02E7                          L$35:
02E7    36 A1 00 00               MOV         AX,word ptr SS:_deflate_input_end 
02EB    05 FC FF                  ADD         AX,0xfffc 
02EE    36 3B 06 00 00            CMP         AX,word ptr SS:_deflate_input_now 
02F3    76 03                     JBE         L$36 
02F5    E9 0A FF                  JMP         L$26 
02F8                          L$36:
02F8    B0 FF                     MOV         AL,0xff 
02FA                          L$37:
02FA    89 EC                     MOV         SP,BP 
02FC    5D                        POP         BP 
02FD    5F                        POP         DI 
02FE    5E                        POP         SI 
02FF    59                        POP         CX 
0300    C2 06 00                  RET         0x0006 
0303                          deflate_uncompressed_:
0303    53                        PUSH        BX 
0304    51                        PUSH        CX 
0305    52                        PUSH        DX 
0306    56                        PUSH        SI 
0307    55                        PUSH        BP 
0308    89 E5                     MOV         BP,SP 
030A    50                        PUSH        AX 
030B    57                        PUSH        DI 
030C    89 EF                     MOV         DI,BP 
030E    F7 DF                     NEG         DI 
0310    80 BB 00 00 00            CMP         byte ptr _deflate_bit_offset[BP+DI],0x00 
0315    74 09                     JE          L$38 
0317    C6 83 00 00 00            MOV         byte ptr _deflate_bit_offset[BP+DI],0x00 
031C    FF 83 00 00               INC         word ptr _deflate_input_now[BP+DI] 
0320                          L$38:
0320    C5 9B 00 00               LDS         BX,dword ptr _deflate_input_now[BP+DI] 
0324    8A 67 01                  MOV         AH,byte ptr 0x1[BX] 
0327    8A 07                     MOV         AL,byte ptr [BX] 
0329    8A 77 03                  MOV         DH,byte ptr 0x3[BX] 
032C    30 D2                     XOR         DL,DL 
032E    8A 4F 02                  MOV         CL,byte ptr 0x2[BX] 
0331    88 4E FE                  MOV         byte ptr -0x2[BP],CL 
0334    88 56 FF                  MOV         byte ptr -0x1[BP],DL 
0337    03 56 FE                  ADD         DX,word ptr -0x2[BP] 
033A    85 D0                     TEST        AX,DX 
033C    74 04                     JE          L$39 
033E    B0 F8                     MOV         AL,0xf8 
0340    EB 4F                     JMP         L$44 
0342                          L$39:
0342    83 C3 04                  ADD         BX,0x0004 
0345    89 9B 00 00               MOV         word ptr _deflate_input_now[BP+DI],BX 
0349    89 DA                     MOV         DX,BX 
034B    01 C2                     ADD         DX,AX 
034D    3B 93 00 00               CMP         DX,word ptr _deflate_input_end[BP+DI] 
0351    76 04                     JBE         L$40 
0353    B0 FF                     MOV         AL,0xff 
0355    EB 3A                     JMP         L$44 
0357                          L$40:
0357    8B 93 00 00               MOV         DX,word ptr _deflate_output_now[BP+DI] 
035B    01 C2                     ADD         DX,AX 
035D    3B 93 00 00               CMP         DX,word ptr _deflate_output_end[BP+DI] 
0361    76 04                     JBE         L$41 
0363    B0 FA                     MOV         AL,0xfa 
0365    EB 2A                     JMP         L$44 
0367                          L$41:
0367    31 D2                     XOR         DX,DX 
0369                          L$42:
0369    39 C2                     CMP         DX,AX 
036B    73 22                     JAE         L$43 
036D    C4 9B 00 00               LES         BX,dword ptr _deflate_input_now[BP+DI] 
0371    C5 B3 00 00               LDS         SI,dword ptr _deflate_output_now[BP+DI] 
0375    8D 4F 01                  LEA         CX,0x1[BX] 
0378    89 8B 00 00               MOV         word ptr _deflate_input_now[BP+DI],CX 
037C    8D 4C 01                  LEA         CX,0x1[SI] 
037F    89 8B 00 00               MOV         word ptr _deflate_output_now[BP+DI],CX 
0383    26 8A 1F                  MOV         BL,byte ptr ES:[BX] 
0386    88 1C                     MOV         byte ptr [SI],BL 
0388    FF 83 00 00               INC         word ptr _deflate_output_count[BP+DI] 
038C    42                        INC         DX 
038D    EB DA                     JMP         L$42 
038F                          L$43:
038F    30 C0                     XOR         AL,AL 
0391                          L$44:
0391    5F                        POP         DI 
0392    89 EC                     MOV         SP,BP 
0394    5D                        POP         BP 
0395    E9 FA FC                  JMP         L$6 
0398                          deflate_static_huffman_:
0398    53                        PUSH        BX 
0399    52                        PUSH        DX 
039A    31 DB                     XOR         BX,BX 
039C                          L$45:
039C    36 C6 87 00 00 08         MOV         byte ptr SS:_deflate_lld_lengths[BX],0x08 
03A2    43                        INC         BX 
03A3    81 FB 8F 00               CMP         BX,0x008f 
03A7    76 F3                     JBE         L$45 
03A9    BB 90 00                  MOV         BX,0x0090 
03AC                          L$46:
03AC    36 C6 87 00 00 09         MOV         byte ptr SS:_deflate_lld_lengths[BX],0x09 
03B2    43                        INC         BX 
03B3    81 FB FF 00               CMP         BX,0x00ff 
03B7    76 F3                     JBE         L$46 
03B9    BB 00 01                  MOV         BX,0x0100 
03BC                          L$47:
03BC    36 C6 87 00 00 07         MOV         byte ptr SS:_deflate_lld_lengths[BX],0x07 
03C2    43                        INC         BX 
03C3    81 FB 17 01               CMP         BX,0x0117 
03C7    76 F3                     JBE         L$47 
03C9    BB 18 01                  MOV         BX,0x0118 
03CC                          L$48:
03CC    36 C6 87 00 00 08         MOV         byte ptr SS:_deflate_lld_lengths[BX],0x08 
03D2    43                        INC         BX 
03D3    81 FB 1F 01               CMP         BX,0x011f 
03D7    76 F3                     JBE         L$48 
03D9    BB 20 01                  MOV         BX,0x0120 
03DC                          L$49:
03DC    36 C6 87 00 00 05         MOV         byte ptr SS:_deflate_lld_lengths[BX],0x05 
03E2    43                        INC         BX 
03E3    81 FB 3D 01               CMP         BX,0x013d 
03E7    76 F3                     JBE         L$49 
03E9    16                        PUSH        SS 
03EA    B8 00 00                  MOV         AX,offset _deflate_next_code_ll 
03ED    50                        PUSH        AX 
03EE    16                        PUSH        SS 
03EF    B8 00 00                  MOV         AX,offset _deflate_bl_count_ll 
03F2    50                        PUSH        AX 
03F3    BB 20 01                  MOV         BX,0x0120 
03F6    B8 00 00                  MOV         AX,offset _deflate_lld_lengths 
03F9    8C D2                     MOV         DX,SS 
03FB    E8 00 00                  CALL        deflate_build_alphabet_ 
03FE    16                        PUSH        SS 
03FF    B8 00 00                  MOV         AX,offset _deflate_next_code_d 
0402    50                        PUSH        AX 
0403    16                        PUSH        SS 
0404    B8 00 00                  MOV         AX,offset _deflate_bl_count_d 
0407    50                        PUSH        AX 
0408    BB 1D 00                  MOV         BX,0x001d 
040B    B8 20 01                  MOV         AX,offset _deflate_lld_lengths+0x120 
040E    8C D2                     MOV         DX,SS 
0410    E8 00 00                  CALL        deflate_build_alphabet_ 
0413    B8 1D 00                  MOV         AX,0x001d 
0416    50                        PUSH        AX 
0417    16                        PUSH        SS 
0418    B8 20 01                  MOV         AX,offset _deflate_lld_lengths+0x120 
041B    50                        PUSH        AX 
041C    BB 20 01                  MOV         BX,0x0120 
041F    B8 00 00                  MOV         AX,offset _deflate_lld_lengths 
0422    8C D2                     MOV         DX,SS 
0424    E8 00 00                  CALL        deflate_huffman_ 
0427    5A                        POP         DX 
0428    5B                        POP         BX 
0429    C3                        RET         
042A                          deflate_dynamic_huffman_:
042A    53                        PUSH        BX 
042B    51                        PUSH        CX 
042C    52                        PUSH        DX 
042D    56                        PUSH        SI 
042E    57                        PUSH        DI 
042F    55                        PUSH        BP 
0430    89 E5                     MOV         BP,SP 
0432    50                        PUSH        AX 
0433    50                        PUSH        AX 
0434    B8 05 00                  MOV         AX,0x0005 
0437    E8 00 00                  CALL        deflate_get_bits_ 
043A    89 C1                     MOV         CX,AX 
043C    81 C1 01 01               ADD         CX,0x0101 
0440    B8 05 00                  MOV         AX,0x0005 
0443    E8 00 00                  CALL        deflate_get_bits_ 
0446    FE C0                     INC         AL 
0448    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
044B    B8 04 00                  MOV         AX,0x0004 
044E    E8 00 00                  CALL        deflate_get_bits_ 
0451    88 C6                     MOV         DH,AL 
0453    80 C6 04                  ADD         DH,0x04 
0456    30 D2                     XOR         DL,DL 
0458                          L$50:
0458    38 F2                     CMP         DL,DH 
045A    73 18                     JAE         L$51 
045C    B8 03 00                  MOV         AX,0x0003 
045F    E8 00 00                  CALL        deflate_get_bits_ 
0462    88 D3                     MOV         BL,DL 
0464    30 FF                     XOR         BH,BH 
0466    36 8A 9F 00 00            MOV         BL,byte ptr SS:_deflate_hclen_index[BX] 
046B    36 88 87 00 00            MOV         byte ptr SS:_deflate_hc_lengths[BX],AL 
0470    FE C2                     INC         DL 
0472    EB E4                     JMP         L$50 
0474                          L$51:
0474    88 F0                     MOV         AL,DH 
0476                          L$52:
0476    3C 13                     CMP         AL,0x13 
0478    73 12                     JAE         L$53 
047A    88 C3                     MOV         BL,AL 
047C    30 FF                     XOR         BH,BH 
047E    36 8A 9F 00 00            MOV         BL,byte ptr SS:_deflate_hclen_index[BX] 
0483    36 88 BF 00 00            MOV         byte ptr SS:_deflate_hc_lengths[BX],BH 
0488    FE C0                     INC         AL 
048A    EB EA                     JMP         L$52 
048C                          L$53:
048C    16                        PUSH        SS 
048D    B8 00 00                  MOV         AX,offset _deflate_next_code_ll 
0490    50                        PUSH        AX 
0491    16                        PUSH        SS 
0492    B8 00 00                  MOV         AX,offset _deflate_bl_count_ll 
0495    50                        PUSH        AX 
0496    BB 13 00                  MOV         BX,0x0013 
0499    B8 00 00                  MOV         AX,offset _deflate_hc_lengths 
049C    8C D2                     MOV         DX,SS 
049E    E8 00 00                  CALL        deflate_build_alphabet_ 
04A1    31 F6                     XOR         SI,SI 
04A3                          L$54:
04A3    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
04A6    88 46 FC                  MOV         byte ptr -0x4[BP],AL 
04A9    C6 46 FD 00               MOV         byte ptr -0x3[BP],0x00 
04AD    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
04B0    01 C8                     ADD         AX,CX 
04B2    39 C6                     CMP         SI,AX 
04B4    73 59                     JAE         L$58 
04B6    16                        PUSH        SS 
04B7    B8 00 00                  MOV         AX,offset _deflate_next_code_ll 
04BA    50                        PUSH        AX 
04BB    16                        PUSH        SS 
04BC    B8 00 00                  MOV         AX,offset _deflate_bl_count_ll 
04BF    50                        PUSH        AX 
04C0    BB 13 00                  MOV         BX,0x0013 
04C3    B8 00 00                  MOV         AX,offset _deflate_hc_lengths 
04C6    8C D2                     MOV         DX,SS 
04C8    E8 00 00                  CALL        deflate_huff_ 
04CB    3C 10                     CMP         AL,0x10 
04CD    75 20                     JNE         L$56 
04CF    B8 02 00                  MOV         AX,0x0002 
04D2    E8 00 00                  CALL        deflate_get_bits_ 
04D5    88 C2                     MOV         DL,AL 
04D7    80 C2 03                  ADD         DL,0x03 
04DA    30 C0                     XOR         AL,AL 
04DC                          L$55:
04DC    38 D0                     CMP         AL,DL 
04DE    73 C3                     JAE         L$54 
04E0    36 8A A4 FF FF            MOV         AH,byte ptr SS:_deflate_lld_lengths-0x1[SI] 
04E5    36 88 A4 00 00            MOV         byte ptr SS:_deflate_lld_lengths[SI],AH 
04EA    46                        INC         SI 
04EB    FE C0                     INC         AL 
04ED    EB ED                     JMP         L$55 
04EF                          L$56:
04EF    3C 11                     CMP         AL,0x11 
04F1    75 1E                     JNE         L$59 
04F3    B8 03 00                  MOV         AX,0x0003 
04F6    E8 00 00                  CALL        deflate_get_bits_ 
04F9    88 C4                     MOV         AH,AL 
04FB    80 C4 03                  ADD         AH,0x03 
04FE    30 C0                     XOR         AL,AL 
0500                          L$57:
0500    38 E0                     CMP         AL,AH 
0502    73 9F                     JAE         L$54 
0504    36 C6 84 00 00 00         MOV         byte ptr SS:_deflate_lld_lengths[SI],0x00 
050A    46                        INC         SI 
050B    FE C0                     INC         AL 
050D    EB F1                     JMP         L$57 
050F                          L$58:
050F    EB 2B                     JMP         L$64 
0511                          L$59:
0511    3C 12                     CMP         AL,0x12 
0513    75 1F                     JNE         L$63 
0515    B8 07 00                  MOV         AX,0x0007 
0518    E8 00 00                  CALL        deflate_get_bits_ 
051B    88 C4                     MOV         AH,AL 
051D    80 C4 0B                  ADD         AH,0x0b 
0520    30 C0                     XOR         AL,AL 
0522                          L$60:
0522    38 E0                     CMP         AL,AH 
0524    72 03                     JB          L$62 
0526                          L$61:
0526    E9 7A FF                  JMP         L$54 
0529                          L$62:
0529    36 C6 84 00 00 00         MOV         byte ptr SS:_deflate_lld_lengths[SI],0x00 
052F    46                        INC         SI 
0530    FE C0                     INC         AL 
0532    EB EE                     JMP         L$60 
0534                          L$63:
0534    36 88 84 00 00            MOV         byte ptr SS:_deflate_lld_lengths[SI],AL 
0539    46                        INC         SI 
053A    EB EA                     JMP         L$61 
053C                          L$64:
053C    16                        PUSH        SS 
053D    B8 00 00                  MOV         AX,offset _deflate_next_code_ll 
0540    50                        PUSH        AX 
0541    16                        PUSH        SS 
0542    B8 00 00                  MOV         AX,offset _deflate_bl_count_ll 
0545    50                        PUSH        AX 
0546    89 CB                     MOV         BX,CX 
0548    B8 00 00                  MOV         AX,offset _deflate_lld_lengths 
054B    8C D2                     MOV         DX,SS 
054D    E8 00 00                  CALL        deflate_build_alphabet_ 
0550    16                        PUSH        SS 
0551    B8 00 00                  MOV         AX,offset _deflate_next_code_d 
0554    50                        PUSH        AX 
0555    16                        PUSH        SS 
0556    B8 00 00                  MOV         AX,offset _deflate_bl_count_d 
0559    50                        PUSH        AX 
055A    BF 00 00                  MOV         DI,offset _deflate_lld_lengths 
055D    01 CF                     ADD         DI,CX 
055F    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
0562    89 F8                     MOV         AX,DI 
0564    8C D2                     MOV         DX,SS 
0566    E8 00 00                  CALL        deflate_build_alphabet_ 
0569    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
056C    30 E4                     XOR         AH,AH 
056E    50                        PUSH        AX 
056F    16                        PUSH        SS 
0570    57                        PUSH        DI 
0571    89 CB                     MOV         BX,CX 
0573    B8 00 00                  MOV         AX,offset _deflate_lld_lengths 
0576    8C D2                     MOV         DX,SS 
0578    E8 00 00                  CALL        deflate_huffman_ 
057B    E9 10 FB                  JMP         L$5 

Routine Size: 1406 bytes,    Routine Base: inflate_TEXT + 0000

057E                          inflate_:
057E    55                        PUSH        BP 
057F    89 E5                     MOV         BP,SP 
0581    36 A3 00 00               MOV         word ptr SS:_deflate_input_now,AX 
0585    36 89 16 02 00            MOV         word ptr SS:_deflate_input_now+0x2,DX 
058A    36 89 16 02 00            MOV         word ptr SS:_deflate_input_end+0x2,DX 
058F    01 D8                     ADD         AX,BX 
0591    36 A3 00 00               MOV         word ptr SS:_deflate_input_end,AX 
0595    36 C6 06 00 00 00         MOV         byte ptr SS:_deflate_bit_offset,0x00 
059B    8B 46 06                  MOV         AX,word ptr 0x6[BP] 
059E    36 A3 00 00               MOV         word ptr SS:_deflate_output_now,AX 
05A2    8B 46 08                  MOV         AX,word ptr 0x8[BP] 
05A5    36 A3 02 00               MOV         word ptr SS:_deflate_output_now+0x2,AX 
05A9    36 A3 02 00               MOV         word ptr SS:_deflate_output_end+0x2,AX 
05AD    8B 46 06                  MOV         AX,word ptr 0x6[BP] 
05B0    03 46 0A                  ADD         AX,word ptr 0xa[BP] 
05B3    36 A3 00 00               MOV         word ptr SS:_deflate_output_end,AX 
05B7    31 C0                     XOR         AX,AX 
05B9    36 A3 00 00               MOV         word ptr SS:_deflate_output_count,AX 
05BD                          L$65:
05BD    B8 03 00                  MOV         AX,0x0003 
05C0    E8 00 00                  CALL        deflate_get_bits_ 
05C3    88 C2                     MOV         DL,AL 
05C5    80 E2 01                  AND         DL,0x01 
05C8    D0 E8                     SHR         AL,0x01 
05CA    3C 02                     CMP         AL,0x02 
05CC    74 12                     JE          L$67 
05CE    3C 01                     CMP         AL,0x01 
05D0    74 09                     JE          L$66 
05D2    84 C0                     TEST        AL,AL 
05D4    75 0F                     JNE         L$68 
05D6    E8 00 00                  CALL        deflate_uncompressed_ 
05D9    EB 12                     JMP         L$69 
05DB                          L$66:
05DB    E8 00 00                  CALL        deflate_static_huffman_ 
05DE    EB 0D                     JMP         L$69 
05E0                          L$67:
05E0    E8 00 00                  CALL        deflate_dynamic_huffman_ 
05E3    EB 08                     JMP         L$69 
05E5                          L$68:
05E5    B8 FC FF                  MOV         AX,0xfffc 
05E8    BA FF FF                  MOV         DX,0xffff 
05EB    EB 12                     JMP         L$71 
05ED                          L$69:
05ED    84 C0                     TEST        AL,AL 
05EF    7D 04                     JGE         L$70 
05F1    98                        CBW         
05F2    99                        CWD         
05F3    EB 0A                     JMP         L$71 
05F5                          L$70:
05F5    84 D2                     TEST        DL,DL 
05F7    74 C4                     JE          L$65 
05F9    36 A1 00 00               MOV         AX,word ptr SS:_deflate_output_count 
05FD    31 D2                     XOR         DX,DX 
05FF                          L$71:
05FF    5D                        POP         BP 
0600    CA 06 00                  RETF        0x0006 

Routine Size: 133 bytes,    Routine Base: inflate_TEXT + 057E

0603                          inflate_zlib_:
0603    51                        PUSH        CX 
0604    56                        PUSH        SI 
0605    55                        PUSH        BP 
0606    89 E5                     MOV         BP,SP 
0608    89 C6                     MOV         SI,AX 
060A    8E DA                     MOV         DS,DX 
060C    83 FB 04                  CMP         BX,0x0004 
060F    73 07                     JAE         L$72 
0611    B8 FF FF                  MOV         AX,0xffff 
0614    89 C2                     MOV         DX,AX 
0616    EB 46                     JMP         L$77 
0618                          L$72:
0618    8A 24                     MOV         AH,byte ptr [SI] 
061A    80 E4 0F                  AND         AH,0x0f 
061D    8A 44 01                  MOV         AL,byte ptr 0x1[SI] 
0620    80 FC 08                  CMP         AH,0x08 
0623    74 08                     JE          L$74 
0625    B8 FE FF                  MOV         AX,0xfffe 
0628                          L$73:
0628    BA FF FF                  MOV         DX,0xffff 
062B    EB 31                     JMP         L$77 
062D                          L$74:
062D    A8 20                     TEST        AL,0x20 
062F    74 05                     JE          L$75 
0631    B8 FD FF                  MOV         AX,0xfffd 
0634    EB F2                     JMP         L$73 
0636                          L$75:
0636    8A 24                     MOV         AH,byte ptr [SI] 
0638    30 D2                     XOR         DL,DL 
063A    30 F6                     XOR         DH,DH 
063C    B9 1F 00                  MOV         CX,0x001f 
063F    F7 F1                     DIV         CX 
0641    85 D2                     TEST        DX,DX 
0643    74 05                     JE          L$76 
0645    B8 F9 FF                  MOV         AX,0xfff9 
0648    EB DE                     JMP         L$73 
064A                          L$76:
064A    FF 76 0E                  PUSH        word ptr 0xe[BP] 
064D    FF 76 0C                  PUSH        word ptr 0xc[BP] 
0650    FF 76 0A                  PUSH        word ptr 0xa[BP] 
0653    4B                        DEC         BX 
0654    4B                        DEC         BX 
0655    8D 44 02                  LEA         AX,0x2[SI] 
0658    8C DA                     MOV         DX,DS 
065A    0E                        PUSH        CS 
065B    E8 00 00                  CALL        inflate_ 
065E                          L$77:
065E    5D                        POP         BP 
065F    5E                        POP         SI 
0660    59                        POP         CX 
0661    CA 06 00                  RETF        0x0006 

Routine Size: 97 bytes,    Routine Base: inflate_TEXT + 0603

No disassembly errors

List of external references

SYMBOL
-------
_deflate_bit_offset	004C 007B 00A5 00A9 00B4 01A5 01AA 01B7 0312 0319 0598 
_deflate_bl_count_d	027D 0405 0557 
_deflate_bl_count_ll	0209 03F0 0493 04BD 0543 
_deflate_distance_bits	029C 
_deflate_distance_offsets
			0297 
_deflate_hc_lengths	046E 0486 049A 04C4 
_deflate_hclen_index	0469 0481 
_deflate_input_end	02E9 034F 058D 0593 
_deflate_input_now	0043 00B0 01B2 02F1 031E 0322 0347 036F 037A 0583 0588 
_deflate_length_bits	0269 
_deflate_length_offsets	0264 
_deflate_lld_lengths	039F 03AF 03BF 03CF 03DF 03F7 040C 0419 0420 04E3 04E8 0507 052C 0537 0549 055B 0574 
_deflate_next_code_d	0278 0400 0552 
_deflate_next_code_ll	0204 03EB 048E 04B8 053E 
_deflate_output_count	024C 02E3 038A 05BB 05FB 
_deflate_output_end	022C 0231 02BB 02C3 035F 05AB 05B5 
_deflate_output_now	0223 0227 0247 02B2 02B6 02DE 0359 0373 0381 05A0 05A7 
deflate_bitmask_	0075 00BE 
deflate_build_alphabet_	03FC 0411 049F 054E 0567 
deflate_dynamic_huffman_05E1 
deflate_get_bits_	0272 02A5 0438 0444 044F 0460 04D3 04F7 0519 05C1 
deflate_get_word_	009F 0160 
deflate_huff_		0215 028C 04C9 
deflate_huffman_	0425 0579 
deflate_rev_word_	017A 
deflate_static_huffman_	05DC 
deflate_uncompressed_	05D7 
inflate_		065C 

Segment: CONST WORD USE16 00000000 bytes

Segment: CONST2 WORD USE16 000000C4 bytes
0000                          _deflate_length_offsets:
0000    03 00 04 00 05 00 06 00 07 00 08 00 09 00 0A 00 ................
0010    0B 00 0D 00 0F 00 11 00 13 00 17 00 1B 00 1F 00 ................
0020    23 00 2B 00 33 00 3B 00 43 00 53 00 63 00 73 00 #.+.3.;.C.S.c.s.
0030    83 00 A3 00 C3 00 E3 00 02 01                   ..........
003A                          _deflate_length_bits:
003A    00 00 00 00 00 00 00 00 01 01 01 01 02 02 02 02 ................
004A    03 03 03 03 04 04 04 04 05 05 05 05 00          .............
0057                          _deflate_distance_offsets:
0057    01 00 02 00 03 00 04 00 05 00 07 00 09 00 0D 00 ................
0067    11 00 19 00 21 00 31 00 41 00 61 00 81 00 C1 00 ....!.1.A.a.....
0077    01 01 81 01 01 02 01 03 01 04 01 06 01 08 01 0C ................
0087    01 10 01 18 01 20 01 30 01 40 01 60             ..... .0.@.`
0093                          _deflate_distance_bits:
0093    00 00 00 00 01 01 02 02 03 03 04 04 05 05 06 06 ................
00A3    07 07 08 08 09 09 0A 0A 0B 0B 0C 0C 0D 0D       ..............
00B1                          _deflate_hclen_index:
00B1    10 11 12 00 08 07 09 06 0A 05 0B 04 0C 03 0D 02 ................
00C1    0E 01 0F                                        ...

Segment: _DATA WORD USE16 00000001 bytes
0000                          _deflate_bit_offset:
0000    00                                              .

Segment: _BSS WORD USE16 000001C3 bytes
0000                          _deflate_next_code_ll:
0020                          _deflate_next_code_d:
0040                          _deflate_bl_count_d:
0050                          _deflate_bl_count_ll:
0060                          _deflate_output_end:
0064                          _deflate_input_now:
0068                          _deflate_output_now:
006C                          _deflate_input_end:
0070                          _deflate_lld_lengths:
01AE                          _deflate_output_count:
01B0                          _deflate_hc_lengths:

BSS Size: 451 bytes

List of public symbols

SYMBOL			SECTION			OFFSET
--------------------------------------------------------
_deflate_bit_offset	_DATA			00000000
_deflate_bl_count_d	_BSS			00000040
_deflate_bl_count_ll	_BSS			00000050
_deflate_distance_bits	CONST2			00000093
_deflate_distance_offsets
			CONST2			00000057
_deflate_hc_lengths	_BSS			000001B0
_deflate_hclen_index	CONST2			000000B1
_deflate_input_end	_BSS			0000006C
_deflate_input_now	_BSS			00000064
_deflate_length_bits	CONST2			0000003A
_deflate_length_offsets	CONST2			00000000
_deflate_lld_lengths	_BSS			00000070
_deflate_next_code_d	_BSS			00000020
_deflate_next_code_ll	_BSS			00000000
_deflate_output_count	_BSS			000001AE
_deflate_output_end	_BSS			00000060
_deflate_output_now	_BSS			00000068
inflate_		inflate_TEXT		0000057E
inflate_zlib_		inflate_TEXT		00000603
