Module: F:\DOS\MICROWEB\dev\lib\inflate\inflate.c
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: inflate_TEXT BYTE USE16 0000070B bytes
0000                          deflate_reverse16_:
0000    53                        PUSH        BX 
0001    52                        PUSH        DX 
0002    89 C3                     MOV         BX,AX 
0004    30 E7                     XOR         BH,AH 
0006    36 8A 9F 00 00            MOV         BL,byte ptr SS:_deflate_rev8[BX] 
000B    88 DE                     MOV         DH,BL 
000D    88 E0                     MOV         AL,AH 
000F    30 E4                     XOR         AH,AH 
0011    89 C3                     MOV         BX,AX 
0013    36 8A 87 00 00            MOV         AL,byte ptr SS:_deflate_rev8[BX] 
0018    88 F4                     MOV         AH,DH 
001A    5A                        POP         DX 
001B    5B                        POP         BX 
001C    C3                        RET         
001D                          deflate_bitmask_:
001D    51                        PUSH        CX 
001E    88 C1                     MOV         CL,AL 
0020    B8 01 00                  MOV         AX,0x0001 
0023    D3 E0                     SHL         AX,CL 
0025    48                        DEC         AX 
0026    59                        POP         CX 
0027    C3                        RET         
0028                          deflate_get_word_:
0028    53                        PUSH        BX 
0029    51                        PUSH        CX 
002A    52                        PUSH        DX 
002B    56                        PUSH        SI 
002C    57                        PUSH        DI 
002D    55                        PUSH        BP 
002E    89 E5                     MOV         BP,SP 
0030    50                        PUSH        AX 
0031    36 C5 1E 00 00            LDS         BX,dword ptr SS:_deflate_input_now 
0036    8A 07                     MOV         AL,byte ptr [BX] 
0038    30 E4                     XOR         AH,AH 
003A    36 8A 16 00 00            MOV         DL,byte ptr SS:_deflate_bit_offset 
003F    30 F6                     XOR         DH,DH 
0041    89 D1                     MOV         CX,DX 
0043    89 C7                     MOV         DI,AX 
0045    D3 FF                     SAR         DI,CL 
0047    8A 47 01                  MOV         AL,byte ptr 0x1[BX] 
004A    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
004D    88 66 FF                  MOV         byte ptr -0x1[BP],AH 
0050    88 D0                     MOV         AL,DL 
0052    B9 08 00                  MOV         CX,0x0008 
0055    29 D1                     SUB         CX,DX 
0057    8B 76 FE                  MOV         SI,word ptr -0x2[BP] 
005A    D3 E6                     SHL         SI,CL 
005C    09 FE                     OR          SI,DI 
005E    84 D2                     TEST        DL,DL 
0060    74 1B                     JE          L$1 
0062    8A 57 02                  MOV         DL,byte ptr 0x2[BX] 
0065    E8 00 00                  CALL        deflate_bitmask_ 
0068    20 C2                     AND         DL,AL 
006A    36 A0 00 00               MOV         AL,byte ptr SS:_deflate_bit_offset 
006E    30 E4                     XOR         AH,AH 
0070    BB 10 00                  MOV         BX,0x0010 
0073    29 C3                     SUB         BX,AX 
0075    88 D9                     MOV         CL,BL 
0077    89 D0                     MOV         AX,DX 
0079    D3 E0                     SHL         AX,CL 
007B    09 C6                     OR          SI,AX 
007D                          L$1:
007D    89 F0                     MOV         AX,SI 
007F                          L$2:
007F    89 EC                     MOV         SP,BP 
0081    5D                        POP         BP 
0082    5F                        POP         DI 
0083                          L$3:
0083    5E                        POP         SI 
0084                          L$4:
0084    5A                        POP         DX 
0085    59                        POP         CX 
0086    5B                        POP         BX 
0087    C3                        RET         
0088                          deflate_get_bits_:
0088    53                        PUSH        BX 
0089    52                        PUSH        DX 
008A    55                        PUSH        BP 
008B    31 ED                     XOR         BP,BP 
008D    88 C2                     MOV         DL,AL 
008F    E8 00 00                  CALL        deflate_get_word_ 
0092    89 C3                     MOV         BX,AX 
0094    00 96 00 00               ADD         byte ptr _deflate_bit_offset[BP],DL 
0098                          L$5:
0098    80 BE 00 00 08            CMP         byte ptr _deflate_bit_offset[BP],0x08 
009D    72 0B                     JB          L$6 
009F    FF 86 00 00               INC         word ptr _deflate_input_now[BP] 
00A3    80 AE 00 00 08            SUB         byte ptr _deflate_bit_offset[BP],0x08 
00A8    EB EE                     JMP         L$5 
00AA                          L$6:
00AA    88 D0                     MOV         AL,DL 
00AC    30 E4                     XOR         AH,AH 
00AE    E8 00 00                  CALL        deflate_bitmask_ 
00B1    21 D8                     AND         AX,BX 
00B3    5D                        POP         BP 
00B4    5A                        POP         DX 
00B5    5B                        POP         BX 
00B6    C3                        RET         
00B7                          deflate_build_alphabet_:
00B7    51                        PUSH        CX 
00B8    56                        PUSH        SI 
00B9    57                        PUSH        DI 
00BA    55                        PUSH        BP 
00BB    89 E5                     MOV         BP,SP 
00BD    83 EC 16                  SUB         SP,0x0016 
00C0    50                        PUSH        AX 
00C1    8E DA                     MOV         DS,DX 
00C3    89 DF                     MOV         DI,BX 
00C5    31 C0                     XOR         AX,AX 
00C7    89 46 FE                  MOV         word ptr -0x2[BP],AX 
00CA    31 C9                     XOR         CX,CX 
00CC    8B 5E 0E                  MOV         BX,word ptr 0xe[BP] 
00CF    8B 56 10                  MOV         DX,word ptr 0x10[BP] 
00D2    89 56 F2                  MOV         word ptr -0xe[BP],DX 
00D5    8B 76 0A                  MOV         SI,word ptr 0xa[BP] 
00D8    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
00DB    89 56 F0                  MOV         word ptr -0x10[BP],DX 
00DE                          L$7:
00DE    8E 46 F0                  MOV         ES,word ptr -0x10[BP] 
00E1    26 C6 04 00               MOV         byte ptr ES:[SI],0x00 
00E5    8E 46 F2                  MOV         ES,word ptr -0xe[BP] 
00E8    26 C7 07 00 00            MOV         word ptr ES:[BX],0x0000 
00ED    43                        INC         BX 
00EE    43                        INC         BX 
00EF    46                        INC         SI 
00F0    40                        INC         AX 
00F1    3D 10 00                  CMP         AX,0x0010 
00F4    72 E8                     JB          L$7 
00F6    C7 46 FA 00 00            MOV         word ptr -0x6[BP],0x0000 
00FB    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
00FE    8C 5E F6                  MOV         word ptr -0xa[BP],DS 
0101                          L$8:
0101    3B 7E FA                  CMP         DI,word ptr -0x6[BP] 
0104    76 28                     JBE         L$11 
0106    8E 46 F6                  MOV         ES,word ptr -0xa[BP] 
0109    26 8A 07                  MOV         AL,byte ptr ES:[BX] 
010C    84 C0                     TEST        AL,AL 
010E    74 0A                     JE          L$9 
0110    30 E4                     XOR         AH,AH 
0112    C4 76 0A                  LES         SI,dword ptr 0xa[BP] 
0115    01 C6                     ADD         SI,AX 
0117    26 FE 04                  INC         byte ptr ES:[SI] 
011A                          L$9:
011A    8E 46 F6                  MOV         ES,word ptr -0xa[BP] 
011D    26 8A 07                  MOV         AL,byte ptr ES:[BX] 
0120    30 E4                     XOR         AH,AH 
0122    39 C8                     CMP         AX,CX 
0124    76 02                     JBE         L$10 
0126    89 C1                     MOV         CX,AX 
0128                          L$10:
0128    43                        INC         BX 
0129    FF 46 FA                  INC         word ptr -0x6[BP] 
012C    EB D3                     JMP         L$8 
012E                          L$11:
012E    B8 01 00                  MOV         AX,0x0001 
0131    8B 76 0E                  MOV         SI,word ptr 0xe[BP] 
0134    46                        INC         SI 
0135    46                        INC         SI 
0136    8B 56 10                  MOV         DX,word ptr 0x10[BP] 
0139    89 56 F4                  MOV         word ptr -0xc[BP],DX 
013C    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
013F    01 C3                     ADD         BX,AX 
0141    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
0144    89 56 EE                  MOV         word ptr -0x12[BP],DX 
0147                          L$12:
0147    39 C8                     CMP         AX,CX 
0149    77 25                     JA          L$13 
014B    8E 46 EE                  MOV         ES,word ptr -0x12[BP] 
014E    26 8A 57 FF               MOV         DL,byte ptr ES:-0x1[BX] 
0152    88 56 EA                  MOV         byte ptr -0x16[BP],DL 
0155    C6 46 EB 00               MOV         byte ptr -0x15[BP],0x00 
0159    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
015C    03 56 EA                  ADD         DX,word ptr -0x16[BP] 
015F    D1 E2                     SHL         DX,0x01 
0161    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0164    8E 46 F4                  MOV         ES,word ptr -0xc[BP] 
0167    26 89 14                  MOV         word ptr ES:[SI],DX 
016A    46                        INC         SI 
016B    46                        INC         SI 
016C    43                        INC         BX 
016D    40                        INC         AX 
016E    EB D7                     JMP         L$12 
0170                          L$13:
0170    C7 46 FC 00 00            MOV         word ptr -0x4[BP],0x0000 
0175    B2 01                     MOV         DL,0x01 
0177                          L$14:
0177    88 D0                     MOV         AL,DL 
0179    30 E4                     XOR         AH,AH 
017B    39 C8                     CMP         AX,CX 
017D    77 3A                     JA          L$18 
017F    30 D0                     XOR         AL,DL 
0181    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
0184    8C 5E EC                  MOV         word ptr -0x14[BP],DS 
0187    8B 76 FC                  MOV         SI,word ptr -0x4[BP] 
018A    D1 E6                     SHL         SI,0x01 
018C    89 76 F8                  MOV         word ptr -0x8[BP],SI 
018F                          L$15:
018F    39 F8                     CMP         AX,DI 
0191    73 22                     JAE         L$17 
0193    8E 46 EC                  MOV         ES,word ptr -0x14[BP] 
0196    26 3A 17                  CMP         DL,byte ptr ES:[BX] 
0199    75 16                     JNE         L$16 
019B    8B 76 F8                  MOV         SI,word ptr -0x8[BP] 
019E    89 76 EA                  MOV         word ptr -0x16[BP],SI 
01A1    83 46 F8 02               ADD         word ptr -0x8[BP],0x0002 
01A5    FF 46 FC                  INC         word ptr -0x4[BP] 
01A8    C4 76 12                  LES         SI,dword ptr 0x12[BP] 
01AB    03 76 EA                  ADD         SI,word ptr -0x16[BP] 
01AE    26 89 04                  MOV         word ptr ES:[SI],AX 
01B1                          L$16:
01B1    43                        INC         BX 
01B2    40                        INC         AX 
01B3    EB DA                     JMP         L$15 
01B5                          L$17:
01B5    FE C2                     INC         DL 
01B7    EB BE                     JMP         L$14 
01B9                          L$18:
01B9    89 EC                     MOV         SP,BP 
01BB    5D                        POP         BP 
01BC    5F                        POP         DI 
01BD    5E                        POP         SI 
01BE    59                        POP         CX 
01BF    C2 0C 00                  RET         0x000c 
01C2                          deflate_huff_:
01C2    56                        PUSH        SI 
01C3    55                        PUSH        BP 
01C4    89 E5                     MOV         BP,SP 
01C6    83 EC 06                  SUB         SP,0x0006 
01C9    50                        PUSH        AX 
01CA    52                        PUSH        DX 
01CB    53                        PUSH        BX 
01CC    57                        PUSH        DI 
01CD    89 EF                     MOV         DI,BP 
01CF    F7 DF                     NEG         DI 
01D1    89 CA                     MOV         DX,CX 
01D3    E8 00 00                  CALL        deflate_get_word_ 
01D6    E8 00 00                  CALL        deflate_reverse16_ 
01D9    89 46 FE                  MOV         word ptr -0x2[BP],AX 
01DC    C7 46 FC 00 00            MOV         word ptr -0x4[BP],0x0000 
01E1    B0 01                     MOV         AL,0x01 
01E3    8E C2                     MOV         ES,DX 
01E5    EB 16                     JMP         L$20 
01E7                          L$19:
01E7    88 C3                     MOV         BL,AL 
01E9    30 FF                     XOR         BH,BH 
01EB    8E DA                     MOV         DS,DX 
01ED    03 5E F4                  ADD         BX,word ptr -0xc[BP] 
01F0    8A 1F                     MOV         BL,byte ptr [BX] 
01F2    30 FF                     XOR         BH,BH 
01F4    01 5E FC                  ADD         word ptr -0x4[BP],BX 
01F7    FE C0                     INC         AL 
01F9    3C 10                     CMP         AL,0x10 
01FB    73 6C                     JAE         L$23 
01FD                          L$20:
01FD    88 C3                     MOV         BL,AL 
01FF    30 FF                     XOR         BH,BH 
0201    B9 10 00                  MOV         CX,0x0010 
0204    29 D9                     SUB         CX,BX 
0206    8B 76 FE                  MOV         SI,word ptr -0x2[BP] 
0209    D3 EE                     SHR         SI,CL 
020B    89 F1                     MOV         CX,SI 
020D    8B 76 F4                  MOV         SI,word ptr -0xc[BP] 
0210    01 DE                     ADD         SI,BX 
0212    26 80 3C 00               CMP         byte ptr ES:[SI],0x00 
0216    74 CF                     JE          L$19 
0218    D1 E3                     SHL         BX,0x01 
021A    8E 5E 08                  MOV         DS,word ptr 0x8[BP] 
021D    03 5E 06                  ADD         BX,word ptr 0x6[BP] 
0220    3B 0F                     CMP         CX,word ptr [BX] 
0222    72 C3                     JB          L$19 
0224    26 8A 24                  MOV         AH,byte ptr ES:[SI] 
0227    88 66 FA                  MOV         byte ptr -0x6[BP],AH 
022A    C6 46 FB 00               MOV         byte ptr -0x5[BP],0x00 
022E    8B 1F                     MOV         BX,word ptr [BX] 
0230    03 5E FA                  ADD         BX,word ptr -0x6[BP] 
0233    39 D9                     CMP         CX,BX 
0235    73 B0                     JAE         L$19 
0237    00 83 00 00               ADD         byte ptr _deflate_bit_offset[BP+DI],AL 
023B                          L$21:
023B    80 BB 00 00 08            CMP         byte ptr _deflate_bit_offset[BP+DI],0x08 
0240    72 0B                     JB          L$22 
0242    FF 83 00 00               INC         word ptr _deflate_input_now[BP+DI] 
0246    80 AB 00 00 08            SUB         byte ptr _deflate_bit_offset[BP+DI],0x08 
024B    EB EE                     JMP         L$21 
024D                          L$22:
024D    30 E4                     XOR         AH,AH 
024F    D1 E0                     SHL         AX,0x01 
0251    C5 5E 06                  LDS         BX,dword ptr 0x6[BP] 
0254    01 C3                     ADD         BX,AX 
0256    2B 0F                     SUB         CX,word ptr [BX] 
0258    89 CB                     MOV         BX,CX 
025A    03 5E FC                  ADD         BX,word ptr -0x4[BP] 
025D    D1 E3                     SHL         BX,0x01 
025F    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
0262    03 5E F8                  ADD         BX,word ptr -0x8[BP] 
0265    8B 07                     MOV         AX,word ptr [BX] 
0267    EB 03                     JMP         L$24 
0269                          L$23:
0269    B8 FF FF                  MOV         AX,0xffff 
026C                          L$24:
026C    5F                        POP         DI 
026D    89 EC                     MOV         SP,BP 
026F    5D                        POP         BP 
0270    5E                        POP         SI 
0271    C2 04 00                  RET         0x0004 
0274                          deflate_huffman_:
0274    56                        PUSH        SI 
0275    57                        PUSH        DI 
0276    55                        PUSH        BP 
0277    89 E5                     MOV         BP,SP 
0279    50                        PUSH        AX 
027A    52                        PUSH        DX 
027B    53                        PUSH        BX 
027C    51                        PUSH        CX 
027D                          L$25:
027D    16                        PUSH        SS 
027E    B8 00 00                  MOV         AX,offset _deflate_next_code_ll 
0281    50                        PUSH        AX 
0282    BB 00 00                  MOV         BX,offset _deflate_bl_count_ll 
0285    8C D1                     MOV         CX,SS 
0287    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
028A    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
028D    E8 00 00                  CALL        deflate_huff_ 
0290    89 C3                     MOV         BX,AX 
0292    89 C2                     MOV         DX,AX 
0294    3D 00 01                  CMP         AX,0x0100 
0297    73 31                     JAE         L$28 
0299    36 8B 1E 00 00            MOV         BX,word ptr SS:_deflate_output_now 
029E    36 A1 02 00               MOV         AX,word ptr SS:_deflate_output_now+0x2 
02A2    36 8B 0E 00 00            MOV         CX,word ptr SS:_deflate_output_end 
02A7    36 8B 36 02 00            MOV         SI,word ptr SS:_deflate_output_end+0x2 
02AC    39 F0                     CMP         AX,SI 
02AE    75 09                     JNE         L$27 
02B0    39 CB                     CMP         BX,CX 
02B2    75 05                     JNE         L$27 
02B4                          L$26:
02B4    B0 FA                     MOV         AL,0xfa 
02B6    E9 BB 00                  JMP         L$37 
02B9                          L$27:
02B9    8E D8                     MOV         DS,AX 
02BB    88 17                     MOV         byte ptr [BX],DL 
02BD    36 FF 06 00 00            INC         word ptr SS:_deflate_output_now 
02C2    36 FF 06 00 00            INC         word ptr SS:_deflate_output_count 
02C7    E9 97 00                  JMP         L$35 
02CA                          L$28:
02CA    74 07                     JE          L$30 
02CC    3D FF FF                  CMP         AX,0xffff 
02CF    75 05                     JNE         L$31 
02D1                          L$29:
02D1    B0 F7                     MOV         AL,0xf7 
02D3                          L$30:
02D3    E9 9E 00                  JMP         L$37 
02D6                          L$31:
02D6    3D 1D 01                  CMP         AX,0x011d 
02D9    77 F6                     JA          L$29 
02DB    89 C6                     MOV         SI,AX 
02DD    D1 E6                     SHL         SI,0x01 
02DF    36 8B B4 FE FD            MOV         SI,word ptr SS:_deflate_length_offsets-0x202[SI] 
02E4    36 8A 87 FF FE            MOV         AL,byte ptr SS:_deflate_length_bits-0x101[BX] 
02E9    84 C0                     TEST        AL,AL 
02EB    74 07                     JE          L$32 
02ED    30 E4                     XOR         AH,AH 
02EF    E8 00 00                  CALL        deflate_get_bits_ 
02F2    01 C6                     ADD         SI,AX 
02F4                          L$32:
02F4    16                        PUSH        SS 
02F5    B8 00 00                  MOV         AX,offset _deflate_next_code_d 
02F8    50                        PUSH        AX 
02F9    BB 00 00                  MOV         BX,offset _deflate_bl_count_d 
02FC    8C D1                     MOV         CX,SS 
02FE    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
0301    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
0304    E8 00 00                  CALL        deflate_huff_ 
0307    89 C3                     MOV         BX,AX 
0309    3D 1E 00                  CMP         AX,0x001e 
030C    73 C3                     JAE         L$29 
030E    89 C7                     MOV         DI,AX 
0310    D1 E7                     SHL         DI,0x01 
0312    36 8B 95 00 00            MOV         DX,word ptr SS:_deflate_distance_offsets[DI] 
0317    36 8A 87 00 00            MOV         AL,byte ptr SS:_deflate_distance_bits[BX] 
031C    84 C0                     TEST        AL,AL 
031E    74 07                     JE          L$33 
0320    30 E4                     XOR         AH,AH 
0322    E8 00 00                  CALL        deflate_get_bits_ 
0325    01 C2                     ADD         DX,AX 
0327                          L$33:
0327    4E                        DEC         SI 
0328    83 FE FF                  CMP         SI,0xffff 
032B    74 34                     JE          L$35 
032D    36 8B 1E 00 00            MOV         BX,word ptr SS:_deflate_output_now 
0332    36 A1 02 00               MOV         AX,word ptr SS:_deflate_output_now+0x2 
0336    36 8B 3E 00 00            MOV         DI,word ptr SS:_deflate_output_end 
033B    36 8B 0E 02 00            MOV         CX,word ptr SS:_deflate_output_end+0x2 
0340    39 C8                     CMP         AX,CX 
0342    75 07                     JNE         L$34 
0344    39 FB                     CMP         BX,DI 
0346    75 03                     JNE         L$34 
0348    E9 69 FF                  JMP         L$26 
034B                          L$34:
034B    89 DF                     MOV         DI,BX 
034D    29 D7                     SUB         DI,DX 
034F    8E D8                     MOV         DS,AX 
0351    8A 05                     MOV         AL,byte ptr [DI] 
0353    88 07                     MOV         byte ptr [BX],AL 
0355    36 FF 06 00 00            INC         word ptr SS:_deflate_output_now 
035A    36 FF 06 00 00            INC         word ptr SS:_deflate_output_count 
035F    EB C6                     JMP         L$33 
0361                          L$35:
0361    36 A1 00 00               MOV         AX,word ptr SS:_deflate_input_end 
0365    05 FC FF                  ADD         AX,0xfffc 
0368    36 3B 06 00 00            CMP         AX,word ptr SS:_deflate_input_now 
036D    76 03                     JBE         L$36 
036F    E9 0B FF                  JMP         L$25 
0372                          L$36:
0372    B0 FF                     MOV         AL,0xff 
0374                          L$37:
0374    89 EC                     MOV         SP,BP 
0376    5D                        POP         BP 
0377    5F                        POP         DI 
0378    5E                        POP         SI 
0379    C3                        RET         
037A                          deflate_uncompressed_:
037A    53                        PUSH        BX 
037B    51                        PUSH        CX 
037C    52                        PUSH        DX 
037D    56                        PUSH        SI 
037E    55                        PUSH        BP 
037F    31 ED                     XOR         BP,BP 
0381    80 BE 00 00 00            CMP         byte ptr _deflate_bit_offset[BP],0x00 
0386    74 09                     JE          L$38 
0388    C6 86 00 00 00            MOV         byte ptr _deflate_bit_offset[BP],0x00 
038D    FF 86 00 00               INC         word ptr _deflate_input_now[BP] 
0391                          L$38:
0391    C5 9E 00 00               LDS         BX,dword ptr _deflate_input_now[BP] 
0395    8A 67 01                  MOV         AH,byte ptr 0x1[BX] 
0398    8A 07                     MOV         AL,byte ptr [BX] 
039A    8A 77 03                  MOV         DH,byte ptr 0x3[BX] 
039D    8A 57 02                  MOV         DL,byte ptr 0x2[BX] 
03A0    31 C2                     XOR         DX,AX 
03A2    83 FA FF                  CMP         DX,0xffff 
03A5    74 04                     JE          L$39 
03A7    B0 F8                     MOV         AL,0xf8 
03A9    EB 4F                     JMP         L$44 
03AB                          L$39:
03AB    83 C3 04                  ADD         BX,0x0004 
03AE    89 9E 00 00               MOV         word ptr _deflate_input_now[BP],BX 
03B2    89 DA                     MOV         DX,BX 
03B4    01 C2                     ADD         DX,AX 
03B6    3B 96 00 00               CMP         DX,word ptr _deflate_input_end[BP] 
03BA    76 04                     JBE         L$40 
03BC    B0 FF                     MOV         AL,0xff 
03BE    EB 3A                     JMP         L$44 
03C0                          L$40:
03C0    8B 96 00 00               MOV         DX,word ptr _deflate_output_now[BP] 
03C4    01 C2                     ADD         DX,AX 
03C6    3B 96 00 00               CMP         DX,word ptr _deflate_output_end[BP] 
03CA    76 04                     JBE         L$41 
03CC    B0 FA                     MOV         AL,0xfa 
03CE    EB 2A                     JMP         L$44 
03D0                          L$41:
03D0    31 D2                     XOR         DX,DX 
03D2                          L$42:
03D2    39 C2                     CMP         DX,AX 
03D4    73 22                     JAE         L$43 
03D6    C5 9E 00 00               LDS         BX,dword ptr _deflate_input_now[BP] 
03DA    C4 B6 00 00               LES         SI,dword ptr _deflate_output_now[BP] 
03DE    8D 4F 01                  LEA         CX,0x1[BX] 
03E1    89 8E 00 00               MOV         word ptr _deflate_input_now[BP],CX 
03E5    8D 4C 01                  LEA         CX,0x1[SI] 
03E8    89 8E 00 00               MOV         word ptr _deflate_output_now[BP],CX 
03EC    8A 1F                     MOV         BL,byte ptr [BX] 
03EE    26 88 1C                  MOV         byte ptr ES:[SI],BL 
03F1    FF 86 00 00               INC         word ptr _deflate_output_count[BP] 
03F5    42                        INC         DX 
03F6    EB DA                     JMP         L$42 
03F8                          L$43:
03F8    30 C0                     XOR         AL,AL 
03FA                          L$44:
03FA    5D                        POP         BP 
03FB    E9 85 FC                  JMP         L$3 
03FE                          deflate_static_huffman_:
03FE    53                        PUSH        BX 
03FF    51                        PUSH        CX 
0400    52                        PUSH        DX 
0401    31 DB                     XOR         BX,BX 
0403                          L$45:
0403    36 C6 87 00 00 08         MOV         byte ptr SS:_deflate_lld_lengths[BX],0x08 
0409    43                        INC         BX 
040A    81 FB 8F 00               CMP         BX,0x008f 
040E    76 F3                     JBE         L$45 
0410    BB 90 00                  MOV         BX,0x0090 
0413                          L$46:
0413    36 C6 87 00 00 09         MOV         byte ptr SS:_deflate_lld_lengths[BX],0x09 
0419    43                        INC         BX 
041A    81 FB FF 00               CMP         BX,0x00ff 
041E    76 F3                     JBE         L$46 
0420    BB 00 01                  MOV         BX,0x0100 
0423                          L$47:
0423    36 C6 87 00 00 07         MOV         byte ptr SS:_deflate_lld_lengths[BX],0x07 
0429    43                        INC         BX 
042A    81 FB 17 01               CMP         BX,0x0117 
042E    76 F3                     JBE         L$47 
0430    BB 18 01                  MOV         BX,0x0118 
0433                          L$48:
0433    36 C6 87 00 00 08         MOV         byte ptr SS:_deflate_lld_lengths[BX],0x08 
0439    43                        INC         BX 
043A    81 FB 1F 01               CMP         BX,0x011f 
043E    76 F3                     JBE         L$48 
0440    BB 20 01                  MOV         BX,0x0120 
0443                          L$49:
0443    36 C6 87 00 00 05         MOV         byte ptr SS:_deflate_lld_lengths[BX],0x05 
0449    43                        INC         BX 
044A    81 FB 3D 01               CMP         BX,0x013d 
044E    76 F3                     JBE         L$49 
0450    16                        PUSH        SS 
0451    B8 00 00                  MOV         AX,offset _deflate_ll_codes 
0454    50                        PUSH        AX 
0455    16                        PUSH        SS 
0456    B8 00 00                  MOV         AX,offset _deflate_next_code_ll 
0459    50                        PUSH        AX 
045A    16                        PUSH        SS 
045B    B8 00 00                  MOV         AX,offset _deflate_bl_count_ll 
045E    50                        PUSH        AX 
045F    BB 20 01                  MOV         BX,0x0120 
0462    B8 00 00                  MOV         AX,offset _deflate_lld_lengths 
0465    8C D2                     MOV         DX,SS 
0467    E8 00 00                  CALL        deflate_build_alphabet_ 
046A    16                        PUSH        SS 
046B    B8 00 00                  MOV         AX,offset _deflate_d_codes 
046E    50                        PUSH        AX 
046F    16                        PUSH        SS 
0470    B8 00 00                  MOV         AX,offset _deflate_next_code_d 
0473    50                        PUSH        AX 
0474    16                        PUSH        SS 
0475    B8 00 00                  MOV         AX,offset _deflate_bl_count_d 
0478    50                        PUSH        AX 
0479    BB 1D 00                  MOV         BX,0x001d 
047C    B8 20 01                  MOV         AX,offset _deflate_lld_lengths+0x120 
047F    8C D2                     MOV         DX,SS 
0481    E8 00 00                  CALL        deflate_build_alphabet_ 
0484    BB 00 00                  MOV         BX,offset _deflate_d_codes 
0487    8C D1                     MOV         CX,SS 
0489    B8 00 00                  MOV         AX,offset _deflate_ll_codes 
048C    8C D2                     MOV         DX,SS 
048E    E8 00 00                  CALL        deflate_huffman_ 
0491    E9 F0 FB                  JMP         L$4 
0494                          deflate_dynamic_huffman_:
0494    53                        PUSH        BX 
0495    51                        PUSH        CX 
0496    52                        PUSH        DX 
0497    56                        PUSH        SI 
0498    57                        PUSH        DI 
0499    55                        PUSH        BP 
049A    89 E5                     MOV         BP,SP 
049C    50                        PUSH        AX 
049D    50                        PUSH        AX 
049E    B8 05 00                  MOV         AX,0x0005 
04A1    E8 00 00                  CALL        deflate_get_bits_ 
04A4    89 C7                     MOV         DI,AX 
04A6    81 C7 01 01               ADD         DI,0x0101 
04AA    B8 05 00                  MOV         AX,0x0005 
04AD    E8 00 00                  CALL        deflate_get_bits_ 
04B0    FE C0                     INC         AL 
04B2    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
04B5    B8 04 00                  MOV         AX,0x0004 
04B8    E8 00 00                  CALL        deflate_get_bits_ 
04BB    88 C6                     MOV         DH,AL 
04BD    80 C6 04                  ADD         DH,0x04 
04C0    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
04C3    30 E4                     XOR         AH,AH 
04C5    89 FB                     MOV         BX,DI 
04C7    01 C3                     ADD         BX,AX 
04C9    89 5E FC                  MOV         word ptr -0x4[BP],BX 
04CC    30 D2                     XOR         DL,DL 
04CE                          L$50:
04CE    38 F2                     CMP         DL,DH 
04D0    73 18                     JAE         L$51 
04D2    B8 03 00                  MOV         AX,0x0003 
04D5    E8 00 00                  CALL        deflate_get_bits_ 
04D8    88 D3                     MOV         BL,DL 
04DA    30 FF                     XOR         BH,BH 
04DC    36 8A 9F 00 00            MOV         BL,byte ptr SS:_deflate_hclen_index[BX] 
04E1    36 88 87 00 00            MOV         byte ptr SS:_deflate_hc_lengths[BX],AL 
04E6    FE C2                     INC         DL 
04E8    EB E4                     JMP         L$50 
04EA                          L$51:
04EA    88 F0                     MOV         AL,DH 
04EC                          L$52:
04EC    3C 13                     CMP         AL,0x13 
04EE    73 12                     JAE         L$53 
04F0    88 C3                     MOV         BL,AL 
04F2    30 FF                     XOR         BH,BH 
04F4    36 8A 9F 00 00            MOV         BL,byte ptr SS:_deflate_hclen_index[BX] 
04F9    36 88 BF 00 00            MOV         byte ptr SS:_deflate_hc_lengths[BX],BH 
04FE    FE C0                     INC         AL 
0500    EB EA                     JMP         L$52 
0502                          L$53:
0502    16                        PUSH        SS 
0503    B8 00 00                  MOV         AX,offset _deflate_ll_codes 
0506    50                        PUSH        AX 
0507    16                        PUSH        SS 
0508    B8 00 00                  MOV         AX,offset _deflate_next_code_ll 
050B    50                        PUSH        AX 
050C    16                        PUSH        SS 
050D    B8 00 00                  MOV         AX,offset _deflate_bl_count_ll 
0510    50                        PUSH        AX 
0511    BB 13 00                  MOV         BX,0x0013 
0514    B8 00 00                  MOV         AX,offset _deflate_hc_lengths 
0517    8C D2                     MOV         DX,SS 
0519    E8 00 00                  CALL        deflate_build_alphabet_ 
051C    31 F6                     XOR         SI,SI 
051E                          L$54:
051E    3B 76 FC                  CMP         SI,word ptr -0x4[BP] 
0521    73 50                     JAE         L$58 
0523    16                        PUSH        SS 
0524    B8 00 00                  MOV         AX,offset _deflate_next_code_ll 
0527    50                        PUSH        AX 
0528    BB 00 00                  MOV         BX,offset _deflate_bl_count_ll 
052B    8C D1                     MOV         CX,SS 
052D    B8 00 00                  MOV         AX,offset _deflate_ll_codes 
0530    8C D2                     MOV         DX,SS 
0532    E8 00 00                  CALL        deflate_huff_ 
0535    89 C2                     MOV         DX,AX 
0537    3D FF FF                  CMP         AX,0xffff 
053A    75 05                     JNE         L$56 
053C                          L$55:
053C    B0 F7                     MOV         AL,0xf7 
053E    E9 3E FB                  JMP         L$2 
0541                          L$56:
0541    3D 10 00                  CMP         AX,0x0010 
0544    75 2F                     JNE         L$59 
0546    85 F6                     TEST        SI,SI 
0548    74 F2                     JE          L$55 
054A    B8 02 00                  MOV         AX,0x0002 
054D    E8 00 00                  CALL        deflate_get_bits_ 
0550    88 C4                     MOV         AH,AL 
0552    80 C4 03                  ADD         AH,0x03 
0555    88 E2                     MOV         DL,AH 
0557    01 F2                     ADD         DX,SI 
0559    3B 56 FC                  CMP         DX,word ptr -0x4[BP] 
055C    77 DE                     JA          L$55 
055E    30 C0                     XOR         AL,AL 
0560                          L$57:
0560    38 E0                     CMP         AL,AH 
0562    73 BA                     JAE         L$54 
0564    36 8A 94 FF FF            MOV         DL,byte ptr SS:_deflate_lld_lengths-0x1[SI] 
0569    36 88 94 00 00            MOV         byte ptr SS:_deflate_lld_lengths[SI],DL 
056E    46                        INC         SI 
056F    FE C0                     INC         AL 
0571    EB ED                     JMP         L$57 
0573                          L$58:
0573    EB 66                     JMP         L$67 
0575                          L$59:
0575    3D 11 00                  CMP         AX,0x0011 
0578    75 25                     JNE         L$61 
057A    B8 03 00                  MOV         AX,0x0003 
057D    E8 00 00                  CALL        deflate_get_bits_ 
0580    88 C4                     MOV         AH,AL 
0582    80 C4 03                  ADD         AH,0x03 
0585    88 E2                     MOV         DL,AH 
0587    01 F2                     ADD         DX,SI 
0589    3B 56 FC                  CMP         DX,word ptr -0x4[BP] 
058C    77 AE                     JA          L$55 
058E    30 C0                     XOR         AL,AL 
0590                          L$60:
0590    38 E0                     CMP         AL,AH 
0592    73 8A                     JAE         L$54 
0594    36 C6 84 00 00 00         MOV         byte ptr SS:_deflate_lld_lengths[SI],0x00 
059A    46                        INC         SI 
059B    FE C0                     INC         AL 
059D    EB F1                     JMP         L$60 
059F                          L$61:
059F    3D 12 00                  CMP         AX,0x0012 
05A2    75 27                     JNE         L$65 
05A4    B8 07 00                  MOV         AX,0x0007 
05A7    E8 00 00                  CALL        deflate_get_bits_ 
05AA    04 0B                     ADD         AL,0x0b 
05AC    88 C2                     MOV         DL,AL 
05AE    30 E4                     XOR         AH,AH 
05B0    01 F0                     ADD         AX,SI 
05B2    3B 46 FC                  CMP         AX,word ptr -0x4[BP] 
05B5    77 85                     JA          L$55 
05B7    30 C0                     XOR         AL,AL 
05B9                          L$62:
05B9    38 D0                     CMP         AL,DL 
05BB    72 03                     JB          L$64 
05BD                          L$63:
05BD    E9 5E FF                  JMP         L$54 
05C0                          L$64:
05C0    36 C6 84 00 00 00         MOV         byte ptr SS:_deflate_lld_lengths[SI],0x00 
05C6    46                        INC         SI 
05C7    FE C0                     INC         AL 
05C9    EB EE                     JMP         L$62 
05CB                          L$65:
05CB    3D 0F 00                  CMP         AX,0x000f 
05CE    76 03                     JBE         L$66 
05D0    E9 69 FF                  JMP         L$55 
05D3                          L$66:
05D3    36 88 84 00 00            MOV         byte ptr SS:_deflate_lld_lengths[SI],AL 
05D8    46                        INC         SI 
05D9    EB E2                     JMP         L$63 
05DB                          L$67:
05DB    16                        PUSH        SS 
05DC    B8 00 00                  MOV         AX,offset _deflate_ll_codes 
05DF    50                        PUSH        AX 
05E0    16                        PUSH        SS 
05E1    B8 00 00                  MOV         AX,offset _deflate_next_code_ll 
05E4    50                        PUSH        AX 
05E5    16                        PUSH        SS 
05E6    B8 00 00                  MOV         AX,offset _deflate_bl_count_ll 
05E9    50                        PUSH        AX 
05EA    89 FB                     MOV         BX,DI 
05EC    B8 00 00                  MOV         AX,offset _deflate_lld_lengths 
05EF    8C D2                     MOV         DX,SS 
05F1    E8 00 00                  CALL        deflate_build_alphabet_ 
05F4    16                        PUSH        SS 
05F5    B8 00 00                  MOV         AX,offset _deflate_d_codes 
05F8    50                        PUSH        AX 
05F9    16                        PUSH        SS 
05FA    B8 00 00                  MOV         AX,offset _deflate_next_code_d 
05FD    50                        PUSH        AX 
05FE    16                        PUSH        SS 
05FF    B8 00 00                  MOV         AX,offset _deflate_bl_count_d 
0602    50                        PUSH        AX 
0603    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
0606    30 E4                     XOR         AH,AH 
0608    8C D2                     MOV         DX,SS 
060A    81 C7 00 00               ADD         DI,offset _deflate_lld_lengths 
060E    89 C3                     MOV         BX,AX 
0610    89 F8                     MOV         AX,DI 
0612    E8 00 00                  CALL        deflate_build_alphabet_ 
0615    BB 00 00                  MOV         BX,offset _deflate_d_codes 
0618    8C D1                     MOV         CX,SS 
061A    B8 00 00                  MOV         AX,offset _deflate_ll_codes 
061D    8C D2                     MOV         DX,SS 
061F    E8 00 00                  CALL        deflate_huffman_ 
0622    E9 5A FA                  JMP         L$2 

Routine Size: 1573 bytes,    Routine Base: inflate_TEXT + 0000

0625                          inflate_:
0625    55                        PUSH        BP 
0626    89 E5                     MOV         BP,SP 
0628    36 A3 00 00               MOV         word ptr SS:_deflate_input_now,AX 
062C    36 89 16 02 00            MOV         word ptr SS:_deflate_input_now+0x2,DX 
0631    36 89 16 02 00            MOV         word ptr SS:_deflate_input_end+0x2,DX 
0636    01 D8                     ADD         AX,BX 
0638    36 A3 00 00               MOV         word ptr SS:_deflate_input_end,AX 
063C    36 C6 06 00 00 00         MOV         byte ptr SS:_deflate_bit_offset,0x00 
0642    8B 46 06                  MOV         AX,word ptr 0x6[BP] 
0645    36 A3 00 00               MOV         word ptr SS:_deflate_output_now,AX 
0649    8B 46 08                  MOV         AX,word ptr 0x8[BP] 
064C    36 A3 02 00               MOV         word ptr SS:_deflate_output_now+0x2,AX 
0650    36 A3 02 00               MOV         word ptr SS:_deflate_output_end+0x2,AX 
0654    8B 46 06                  MOV         AX,word ptr 0x6[BP] 
0657    03 46 0A                  ADD         AX,word ptr 0xa[BP] 
065A    36 A3 00 00               MOV         word ptr SS:_deflate_output_end,AX 
065E    31 C0                     XOR         AX,AX 
0660    36 A3 00 00               MOV         word ptr SS:_deflate_output_count,AX 
0664                          L$68:
0664    B8 03 00                  MOV         AX,0x0003 
0667    E8 00 00                  CALL        deflate_get_bits_ 
066A    88 C2                     MOV         DL,AL 
066C    80 E2 01                  AND         DL,0x01 
066F    D0 E8                     SHR         AL,0x01 
0671    3C 02                     CMP         AL,0x02 
0673    74 12                     JE          L$70 
0675    3C 01                     CMP         AL,0x01 
0677    74 09                     JE          L$69 
0679    84 C0                     TEST        AL,AL 
067B    75 0F                     JNE         L$71 
067D    E8 00 00                  CALL        deflate_uncompressed_ 
0680    EB 12                     JMP         L$72 
0682                          L$69:
0682    E8 00 00                  CALL        deflate_static_huffman_ 
0685    EB 0D                     JMP         L$72 
0687                          L$70:
0687    E8 00 00                  CALL        deflate_dynamic_huffman_ 
068A    EB 08                     JMP         L$72 
068C                          L$71:
068C    B8 FC FF                  MOV         AX,0xfffc 
068F    BA FF FF                  MOV         DX,0xffff 
0692    EB 12                     JMP         L$74 
0694                          L$72:
0694    84 C0                     TEST        AL,AL 
0696    7D 04                     JGE         L$73 
0698    98                        CBW         
0699    99                        CWD         
069A    EB 0A                     JMP         L$74 
069C                          L$73:
069C    84 D2                     TEST        DL,DL 
069E    74 C4                     JE          L$68 
06A0    36 A1 00 00               MOV         AX,word ptr SS:_deflate_output_count 
06A4    31 D2                     XOR         DX,DX 
06A6                          L$74:
06A6    5D                        POP         BP 
06A7    CA 06 00                  RETF        0x0006 

Routine Size: 133 bytes,    Routine Base: inflate_TEXT + 0625

06AA                          inflate_zlib_:
06AA    51                        PUSH        CX 
06AB    56                        PUSH        SI 
06AC    55                        PUSH        BP 
06AD    89 E5                     MOV         BP,SP 
06AF    89 C6                     MOV         SI,AX 
06B1    8E DA                     MOV         DS,DX 
06B3    83 FB 04                  CMP         BX,0x0004 
06B6    73 07                     JAE         L$75 
06B8    B8 FF FF                  MOV         AX,0xffff 
06BB    89 C2                     MOV         DX,AX 
06BD    EB 46                     JMP         L$80 
06BF                          L$75:
06BF    8A 24                     MOV         AH,byte ptr [SI] 
06C1    80 E4 0F                  AND         AH,0x0f 
06C4    8A 44 01                  MOV         AL,byte ptr 0x1[SI] 
06C7    80 FC 08                  CMP         AH,0x08 
06CA    74 08                     JE          L$77 
06CC    B8 FE FF                  MOV         AX,0xfffe 
06CF                          L$76:
06CF    BA FF FF                  MOV         DX,0xffff 
06D2    EB 31                     JMP         L$80 
06D4                          L$77:
06D4    A8 20                     TEST        AL,0x20 
06D6    74 05                     JE          L$78 
06D8    B8 FD FF                  MOV         AX,0xfffd 
06DB    EB F2                     JMP         L$76 
06DD                          L$78:
06DD    8A 24                     MOV         AH,byte ptr [SI] 
06DF    30 D2                     XOR         DL,DL 
06E1    30 F6                     XOR         DH,DH 
06E3    B9 1F 00                  MOV         CX,0x001f 
06E6    F7 F1                     DIV         CX 
06E8    85 D2                     TEST        DX,DX 
06EA    74 05                     JE          L$79 
06EC    B8 F9 FF                  MOV         AX,0xfff9 
06EF    EB DE                     JMP         L$76 
06F1                          L$79:
06F1    FF 76 0E                  PUSH        word ptr 0xe[BP] 
06F4    FF 76 0C                  PUSH        word ptr 0xc[BP] 
06F7    FF 76 0A                  PUSH        word ptr 0xa[BP] 
06FA    4B                        DEC         BX 
06FB    4B                        DEC         BX 
06FC    8D 44 02                  LEA         AX,0x2[SI] 
06FF    8C DA                     MOV         DX,DS 
0701    0E                        PUSH        CS 
0702    E8 00 00                  CALL        inflate_ 
0705                          L$80:
0705    5D                        POP         BP 
0706    5E                        POP         SI 
0707    59                        POP         CX 
0708    CA 06 00                  RETF        0x0006 

Routine Size: 97 bytes,    Routine Base: inflate_TEXT + 06AA

No disassembly errors

List of external references

SYMBOL
-------
_deflate_bit_offset	003D 006C 0096 009A 00A5 0239 023D 0248 0383 038A 063F 
_deflate_bl_count_d	02FA 0476 0600 
_deflate_bl_count_ll	0283 045C 050E 0529 05E7 
_deflate_d_codes	046C 0485 05F6 0616 
_deflate_distance_bits	031A 
_deflate_distance_offsets
			0315 
_deflate_hc_lengths	04E4 04FC 0515 
_deflate_hclen_index	04DF 04F7 
_deflate_input_end	0363 03B8 0634 063A 
_deflate_input_now	0034 00A1 0244 036B 038F 0393 03B0 03D8 03E3 062A 062F 
_deflate_length_bits	02E7 
_deflate_length_offsets	02E2 
_deflate_ll_codes	0452 048A 0504 052E 05DD 061B 
_deflate_lld_lengths	0406 0416 0426 0436 0446 0463 047D 0567 056C 0597 05C3 05D6 05ED 060C 
_deflate_next_code_d	02F6 0471 05FB 
_deflate_next_code_ll	027F 0457 0509 0525 05E2 
_deflate_output_count	02C5 035D 03F3 0662 06A2 
_deflate_output_end	02A5 02AA 0339 033E 03C8 0652 065C 
_deflate_output_now	029C 02A0 02C0 0330 0334 0358 03C2 03DC 03EA 0647 064E 
_deflate_rev8		0009 0016 
deflate_bitmask_	0066 00AF 
deflate_build_alphabet_	0468 0482 051A 05F2 0613 
deflate_dynamic_huffman_0688 
deflate_get_bits_	02F0 0323 04A2 04AE 04B9 04D6 054E 057E 05A8 0668 
deflate_get_word_	0090 01D4 
deflate_huff_		028E 0305 0533 
deflate_huffman_	048F 0620 
deflate_reverse16_	01D7 
deflate_static_huffman_	0683 
deflate_uncompressed_	067E 
inflate_		0703 

Segment: CONST WORD USE16 00000000 bytes

Segment: CONST2 WORD USE16 000001C4 bytes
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
00C4                          _deflate_rev8:
00C4    00 80 40 C0 20 A0 60 E0 10 90 50 D0 30 B0 70 F0 ..@. .`...P.0.p.
00D4    08 88 48 C8 28 A8 68 E8 18 98 58 D8 38 B8 78 F8 ..H.(.h...X.8.x.
00E4    04 84 44 C4 24 A4 64 E4 14 94 54 D4 34 B4 74 F4 ..D.$.d...T.4.t.
00F4    0C 8C 4C CC 2C AC 6C EC 1C 9C 5C DC 3C BC 7C FC ..L.,.l...\.<.|.
0104    02 82 42 C2 22 A2 62 E2 12 92 52 D2 32 B2 72 F2 ..B.".b...R.2.r.
0114    0A 8A 4A CA 2A AA 6A EA 1A 9A 5A DA 3A BA 7A FA ..J.*.j...Z.:.z.
0124    06 86 46 C6 26 A6 66 E6 16 96 56 D6 36 B6 76 F6 ..F.&.f...V.6.v.
0134    0E 8E 4E CE 2E AE 6E EE 1E 9E 5E DE 3E BE 7E FE ..N...n...^.>.~.
0144    01 81 41 C1 21 A1 61 E1 11 91 51 D1 31 B1 71 F1 ..A.!.a...Q.1.q.
0154    09 89 49 C9 29 A9 69 E9 19 99 59 D9 39 B9 79 F9 ..I.).i...Y.9.y.
0164    05 85 45 C5 25 A5 65 E5 15 95 55 D5 35 B5 75 F5 ..E.%.e...U.5.u.
0174    0D 8D 4D CD 2D AD 6D ED 1D 9D 5D DD 3D BD 7D FD ..M.-.m...].=.}.
0184    03 83 43 C3 23 A3 63 E3 13 93 53 D3 33 B3 73 F3 ..C.#.c...S.3.s.
0194    0B 8B 4B CB 2B AB 6B EB 1B 9B 5B DB 3B BB 7B FB ..K.+.k...[.;.{.
01A4    07 87 47 C7 27 A7 67 E7 17 97 57 D7 37 B7 77 F7 ..G.'.g...W.7.w.
01B4    0F 8F 4F CF 2F AF 6F EF 1F 9F 5F DF 3F BF 7F FF ..O./.o..._.?...

Segment: _DATA WORD USE16 00000001 bytes
0000                          _deflate_bit_offset:
0000    00                                              .

Segment: _BSS WORD USE16 0000043F bytes
0000                          _deflate_bl_count_ll:
0010                          _deflate_next_code_ll:
0030                          _deflate_next_code_d:
0050                          _deflate_bl_count_d:
0060                          _deflate_ll_codes:
02A0                          _deflate_d_codes:
02DC                          _deflate_output_end:
02E0                          _deflate_input_now:
02E4                          _deflate_output_now:
02E8                          _deflate_input_end:
02EC                          _deflate_lld_lengths:
042A                          _deflate_output_count:
042C                          _deflate_hc_lengths:

BSS Size: 1087 bytes

List of public symbols

SYMBOL			SECTION			OFFSET
--------------------------------------------------------
_deflate_bit_offset	_DATA			00000000
_deflate_bl_count_d	_BSS			00000050
_deflate_bl_count_ll	_BSS			00000000
_deflate_d_codes	_BSS			000002A0
_deflate_distance_bits	CONST2			00000093
_deflate_distance_offsets
			CONST2			00000057
_deflate_hc_lengths	_BSS			0000042C
_deflate_hclen_index	CONST2			000000B1
_deflate_input_end	_BSS			000002E8
_deflate_input_now	_BSS			000002E0
_deflate_length_bits	CONST2			0000003A
_deflate_length_offsets	CONST2			00000000
_deflate_ll_codes	_BSS			00000060
_deflate_lld_lengths	_BSS			000002EC
_deflate_next_code_d	_BSS			00000030
_deflate_next_code_ll	_BSS			00000010
_deflate_output_count	_BSS			0000042A
_deflate_output_end	_BSS			000002DC
_deflate_output_now	_BSS			000002E4
inflate_		inflate_TEXT		00000625
inflate_zlib_		inflate_TEXT		000006AA
