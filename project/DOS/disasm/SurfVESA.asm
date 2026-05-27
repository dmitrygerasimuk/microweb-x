Module: F:\DOS\MICROWEB\dev\src\DOS\SurfVESA.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: SurfVESA_TEXT BYTE USE16 000014A7 bytes
0000                          void far VESAMemsetFast( VESAPtr, char unsigned, short unsigned ):
0000    56                        PUSH        SI 
0001    57                        PUSH        DI 
0002    55                        PUSH        BP 
0003    89 E5                     MOV         BP,SP 
0005    83 EC 18                  SUB         SP,0x0018 
0008    89 46 E8                  MOV         word ptr -0x18[BP],AX 
000B    89 56 EA                  MOV         word ptr -0x16[BP],DX 
000E    88 5E FE                  MOV         byte ptr -0x2[BP],BL 
0011    89 4E FA                  MOV         word ptr -0x6[BP],CX 
0014                          L$1:
0014    83 7E FA 00               CMP         word ptr -0x6[BP],0x0000 
0018    74 68                     JE          L$5 
001A    31 DB                     XOR         BX,BX 
001C    31 C0                     XOR         AX,AX 
001E    2B 46 E8                  SUB         AX,word ptr -0x18[BP] 
0021    BA 01 00                  MOV         DX,0x0001 
0024    19 DA                     SBB         DX,BX 
0026    85 D2                     TEST        DX,DX 
0028    77 07                     JA          L$2 
002A    75 08                     JNE         L$3 
002C    3B 46 FA                  CMP         AX,word ptr -0x6[BP] 
002F    72 03                     JB          L$3 
0031                          L$2:
0031    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
0034                          L$3:
0034    89 46 EC                  MOV         word ptr -0x14[BP],AX 
0037    85 C0                     TEST        AX,AX 
0039    75 49                     JNE         L$6 
003B    8D 5E E8                  LEA         BX,-0x18[BP] 
003E    89 5E F0                  MOV         word ptr -0x10[BP],BX 
0041    8C 56 F6                  MOV         word ptr -0xa[BP],SS 
0044    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
0047    88 46 FC                  MOV         byte ptr -0x4[BP],AL 
004A    36 A1 00 00               MOV         AX,word ptr SS:short unsigned far CurrentVESABank 
004E    3B 46 EA                  CMP         AX,word ptr -0x16[BP] 
0051    74 10                     JE          L$4 
0053    8B 46 EA                  MOV         AX,word ptr -0x16[BP] 
0056    36 A3 00 00               MOV         word ptr SS:short unsigned far CurrentVESABank,AX 
005A    89 C2                     MOV         DX,AX 
005C    33 DB                     XOR         BX,BX 
005E    B8 05 4F                  MOV         AX,0x4f05 
0061    CD 10                     INT         0x10 
0063                          L$4:
0063    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
0066    8B 5E F0                  MOV         BX,word ptr -0x10[BP] 
0069    8B 1F                     MOV         BX,word ptr [BX] 
006B    B8 00 A0                  MOV         AX,0xa000 
006E    8E D8                     MOV         DS,AX 
0070    8A 46 FC                  MOV         AL,byte ptr -0x4[BP] 
0073    88 07                     MOV         byte ptr [BX],AL 
0075    83 46 E8 01               ADD         word ptr -0x18[BP],0x0001 
0079    83 56 EA 00               ADC         word ptr -0x16[BP],0x0000 
007D    FF 4E FA                  DEC         word ptr -0x6[BP] 
0080    EB 92                     JMP         L$1 
0082                          L$5:
0082    EB 54                     JMP         L$8 
0084                          L$6:
0084    89 46 F2                  MOV         word ptr -0xe[BP],AX 
0087    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
008A    30 E4                     XOR         AH,AH 
008C    89 46 EE                  MOV         word ptr -0x12[BP],AX 
008F    8D 5E E8                  LEA         BX,-0x18[BP] 
0092    89 5E F4                  MOV         word ptr -0xc[BP],BX 
0095    8C 56 F8                  MOV         word ptr -0x8[BP],SS 
0098    36 A1 00 00               MOV         AX,word ptr SS:short unsigned far CurrentVESABank 
009C    3B 46 EA                  CMP         AX,word ptr -0x16[BP] 
009F    74 10                     JE          L$7 
00A1    8B 46 EA                  MOV         AX,word ptr -0x16[BP] 
00A4    36 A3 00 00               MOV         word ptr SS:short unsigned far CurrentVESABank,AX 
00A8    89 C2                     MOV         DX,AX 
00AA    33 DB                     XOR         BX,BX 
00AC    B8 05 4F                  MOV         AX,0x4f05 
00AF    CD 10                     INT         0x10 
00B1                          L$7:
00B1    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
00B4    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
00B7    8B 07                     MOV         AX,word ptr [BX] 
00B9    8B 4E F2                  MOV         CX,word ptr -0xe[BP] 
00BC    8B 5E EE                  MOV         BX,word ptr -0x12[BP] 
00BF    BA 00 A0                  MOV         DX,0xa000 
00C2    9A 00 00 00 00            CALL        memset_ 
00C7    31 C0                     XOR         AX,AX 
00C9    8B 56 EC                  MOV         DX,word ptr -0x14[BP] 
00CC    01 56 E8                  ADD         word ptr -0x18[BP],DX 
00CF    11 46 EA                  ADC         word ptr -0x16[BP],AX 
00D2    29 56 FA                  SUB         word ptr -0x6[BP],DX 
00D5    E9 3C FF                  JMP         L$1 
00D8                          L$8:
00D8    89 EC                     MOV         SP,BP 
00DA    5D                        POP         BP 
00DB    5F                        POP         DI 
00DC    5E                        POP         SI 
00DD    C3                        RET         
00DE                          void far VESAMemcpyToFast( VESAPtr, char unsigned const far *, short unsigned ):
00DE    56                        PUSH        SI 
00DF    57                        PUSH        DI 
00E0    55                        PUSH        BP 
00E1    89 E5                     MOV         BP,SP 
00E3    83 EC 18                  SUB         SP,0x0018 
00E6    89 46 E8                  MOV         word ptr -0x18[BP],AX 
00E9    89 56 EA                  MOV         word ptr -0x16[BP],DX 
00EC    89 5E FC                  MOV         word ptr -0x4[BP],BX 
00EF    89 4E F8                  MOV         word ptr -0x8[BP],CX 
00F2                          L$9:
00F2    83 7E 08 00               CMP         word ptr 0x8[BP],0x0000 
00F6    75 03                     JNE         L$10 
00F8    E9 C9 00                  JMP         L$16 
00FB                          L$10:
00FB    31 DB                     XOR         BX,BX 
00FD    31 C0                     XOR         AX,AX 
00FF    2B 46 E8                  SUB         AX,word ptr -0x18[BP] 
0102    BA 01 00                  MOV         DX,0x0001 
0105    19 DA                     SBB         DX,BX 
0107    85 D2                     TEST        DX,DX 
0109    77 07                     JA          L$11 
010B    75 08                     JNE         L$12 
010D    3B 46 08                  CMP         AX,word ptr 0x8[BP] 
0110    72 03                     JB          L$12 
0112                          L$11:
0112    8B 46 08                  MOV         AX,word ptr 0x8[BP] 
0115                          L$12:
0115    89 46 FA                  MOV         word ptr -0x6[BP],AX 
0118    85 C0                     TEST        AX,AX 
011A    75 4F                     JNE         L$14 
011C    8D 5E E8                  LEA         BX,-0x18[BP] 
011F    89 5E F0                  MOV         word ptr -0x10[BP],BX 
0122    8C 56 F4                  MOV         word ptr -0xc[BP],SS 
0125    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
0128    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
012B    8A 07                     MOV         AL,byte ptr [BX] 
012D    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
0130    36 A1 00 00               MOV         AX,word ptr SS:short unsigned far CurrentVESABank 
0134    3B 46 EA                  CMP         AX,word ptr -0x16[BP] 
0137    74 10                     JE          L$13 
0139    8B 46 EA                  MOV         AX,word ptr -0x16[BP] 
013C    36 A3 00 00               MOV         word ptr SS:short unsigned far CurrentVESABank,AX 
0140    89 C2                     MOV         DX,AX 
0142    33 DB                     XOR         BX,BX 
0144    B8 05 4F                  MOV         AX,0x4f05 
0147    CD 10                     INT         0x10 
0149                          L$13:
0149    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
014C    8B 5E F0                  MOV         BX,word ptr -0x10[BP] 
014F    8B 1F                     MOV         BX,word ptr [BX] 
0151    B8 00 A0                  MOV         AX,0xa000 
0154    8E D8                     MOV         DS,AX 
0156    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
0159    88 07                     MOV         byte ptr [BX],AL 
015B    83 46 E8 01               ADD         word ptr -0x18[BP],0x0001 
015F    83 56 EA 00               ADC         word ptr -0x16[BP],0x0000 
0163    FF 46 FC                  INC         word ptr -0x4[BP] 
0166    FF 4E 08                  DEC         word ptr 0x8[BP] 
0169    EB 87                     JMP         L$9 
016B                          L$14:
016B    50                        PUSH        AX 
016C    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
016F    89 5E EC                  MOV         word ptr -0x14[BP],BX 
0172    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
0175    89 46 F2                  MOV         word ptr -0xe[BP],AX 
0178    8D 5E E8                  LEA         BX,-0x18[BP] 
017B    89 5E F6                  MOV         word ptr -0xa[BP],BX 
017E    8C 56 EE                  MOV         word ptr -0x12[BP],SS 
0181    36 A1 00 00               MOV         AX,word ptr SS:short unsigned far CurrentVESABank 
0185    3B 46 EA                  CMP         AX,word ptr -0x16[BP] 
0188    74 10                     JE          L$15 
018A    8B 46 EA                  MOV         AX,word ptr -0x16[BP] 
018D    36 A3 00 00               MOV         word ptr SS:short unsigned far CurrentVESABank,AX 
0191    89 C2                     MOV         DX,AX 
0193    33 DB                     XOR         BX,BX 
0195    B8 05 4F                  MOV         AX,0x4f05 
0198    CD 10                     INT         0x10 
019A                          L$15:
019A    8E 5E EE                  MOV         DS,word ptr -0x12[BP] 
019D    8B 5E F6                  MOV         BX,word ptr -0xa[BP] 
01A0    8B 07                     MOV         AX,word ptr [BX] 
01A2    8B 5E EC                  MOV         BX,word ptr -0x14[BP] 
01A5    8B 4E F2                  MOV         CX,word ptr -0xe[BP] 
01A8    BA 00 A0                  MOV         DX,0xa000 
01AB    9A 00 00 00 00            CALL        memcpy_ 
01B0    31 C0                     XOR         AX,AX 
01B2    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
01B5    01 56 E8                  ADD         word ptr -0x18[BP],DX 
01B8    11 46 EA                  ADC         word ptr -0x16[BP],AX 
01BB    01 56 FC                  ADD         word ptr -0x4[BP],DX 
01BE    29 56 08                  SUB         word ptr 0x8[BP],DX 
01C1    E9 2E FF                  JMP         L$9 
01C4                          L$16:
01C4    89 EC                     MOV         SP,BP 
01C6    5D                        POP         BP 
01C7    5F                        POP         DI 
01C8    5E                        POP         SI 
01C9    C2 02 00                  RET         0x0002 
01CC                          void far VESAMemcpyFromFast( char unsigned far *, VESAPtr, short unsigned ):
01CC    56                        PUSH        SI 
01CD    57                        PUSH        DI 
01CE    55                        PUSH        BP 
01CF    89 E5                     MOV         BP,SP 
01D1    83 EC 0E                  SUB         SP,0x000e 
01D4    50                        PUSH        AX 
01D5    52                        PUSH        DX 
01D6    89 5E F2                  MOV         word ptr -0xe[BP],BX 
01D9    89 4E F4                  MOV         word ptr -0xc[BP],CX 
01DC                          L$17:
01DC    83 7E 08 00               CMP         word ptr 0x8[BP],0x0000 
01E0    74 E2                     JE          L$16 
01E2    31 DB                     XOR         BX,BX 
01E4    31 C0                     XOR         AX,AX 
01E6    2B 46 F2                  SUB         AX,word ptr -0xe[BP] 
01E9    BA 01 00                  MOV         DX,0x0001 
01EC    19 DA                     SBB         DX,BX 
01EE    85 D2                     TEST        DX,DX 
01F0    77 07                     JA          L$18 
01F2    75 08                     JNE         L$19 
01F4    3B 46 08                  CMP         AX,word ptr 0x8[BP] 
01F7    72 03                     JB          L$19 
01F9                          L$18:
01F9    8B 46 08                  MOV         AX,word ptr 0x8[BP] 
01FC                          L$19:
01FC    89 46 FE                  MOV         word ptr -0x2[BP],AX 
01FF    85 C0                     TEST        AX,AX 
0201    75 46                     JNE         L$21 
0203    8D 5E F2                  LEA         BX,-0xe[BP] 
0206    89 5E FA                  MOV         word ptr -0x6[BP],BX 
0209    8C 56 FC                  MOV         word ptr -0x4[BP],SS 
020C    36 A1 00 00               MOV         AX,word ptr SS:short unsigned far CurrentVESABank 
0210    3B 46 F4                  CMP         AX,word ptr -0xc[BP] 
0213    74 10                     JE          L$20 
0215    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
0218    36 A3 00 00               MOV         word ptr SS:short unsigned far CurrentVESABank,AX 
021C    89 C2                     MOV         DX,AX 
021E    33 DB                     XOR         BX,BX 
0220    B8 05 4F                  MOV         AX,0x4f05 
0223    CD 10                     INT         0x10 
0225                          L$20:
0225    C5 5E FA                  LDS         BX,dword ptr -0x6[BP] 
0228    8B 1F                     MOV         BX,word ptr [BX] 
022A    B8 00 A0                  MOV         AX,0xa000 
022D    8E D8                     MOV         DS,AX 
022F    8A 07                     MOV         AL,byte ptr [BX] 
0231    8E 5E EE                  MOV         DS,word ptr -0x12[BP] 
0234    8B 5E F0                  MOV         BX,word ptr -0x10[BP] 
0237    88 07                     MOV         byte ptr [BX],AL 
0239    83 46 F2 01               ADD         word ptr -0xe[BP],0x0001 
023D    83 56 F4 00               ADC         word ptr -0xc[BP],0x0000 
0241    FF 46 F0                  INC         word ptr -0x10[BP] 
0244    FF 4E 08                  DEC         word ptr 0x8[BP] 
0247    EB 93                     JMP         L$17 
0249                          L$21:
0249    50                        PUSH        AX 
024A    8D 5E F2                  LEA         BX,-0xe[BP] 
024D    89 5E F6                  MOV         word ptr -0xa[BP],BX 
0250    8C 56 F8                  MOV         word ptr -0x8[BP],SS 
0253    36 A1 00 00               MOV         AX,word ptr SS:short unsigned far CurrentVESABank 
0257    3B 46 F4                  CMP         AX,word ptr -0xc[BP] 
025A    74 10                     JE          L$22 
025C    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
025F    36 A3 00 00               MOV         word ptr SS:short unsigned far CurrentVESABank,AX 
0263    89 C2                     MOV         DX,AX 
0265    33 DB                     XOR         BX,BX 
0267    B8 05 4F                  MOV         AX,0x4f05 
026A    CD 10                     INT         0x10 
026C                          L$22:
026C    C5 5E F6                  LDS         BX,dword ptr -0xa[BP] 
026F    8B 1F                     MOV         BX,word ptr [BX] 
0271    B9 00 A0                  MOV         CX,0xa000 
0274    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
0277    8B 56 EE                  MOV         DX,word ptr -0x12[BP] 
027A    9A 00 00 00 00            CALL        memcpy_ 
027F    31 C0                     XOR         AX,AX 
0281    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0284    01 56 F2                  ADD         word ptr -0xe[BP],DX 
0287    11 46 F4                  ADC         word ptr -0xc[BP],AX 
028A    01 56 F0                  ADD         word ptr -0x10[BP],DX 
028D    29 56 08                  SUB         word ptr 0x8[BP],DX 
0290    E9 49 FF                  JMP         L$17 
0293                          void far VESAInvertFast( VESAPtr, short unsigned ):
0293    51                        PUSH        CX 
0294    56                        PUSH        SI 
0295    57                        PUSH        DI 
0296    55                        PUSH        BP 
0297    89 E5                     MOV         BP,SP 
0299    83 EC 10                  SUB         SP,0x0010 
029C    89 46 F0                  MOV         word ptr -0x10[BP],AX 
029F    89 56 F2                  MOV         word ptr -0xe[BP],DX 
02A2    89 5E FE                  MOV         word ptr -0x2[BP],BX 
02A5                          L$23:
02A5    83 7E FE 00               CMP         word ptr -0x2[BP],0x0000 
02A9    74 5D                     JE          L$27 
02AB    31 DB                     XOR         BX,BX 
02AD    31 C0                     XOR         AX,AX 
02AF    2B 46 F0                  SUB         AX,word ptr -0x10[BP] 
02B2    BA 01 00                  MOV         DX,0x0001 
02B5    19 DA                     SBB         DX,BX 
02B7    85 D2                     TEST        DX,DX 
02B9    77 07                     JA          L$24 
02BB    75 08                     JNE         L$25 
02BD    3B 46 FE                  CMP         AX,word ptr -0x2[BP] 
02C0    72 03                     JB          L$25 
02C2                          L$24:
02C2    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
02C5                          L$25:
02C5    89 46 FC                  MOV         word ptr -0x4[BP],AX 
02C8    85 C0                     TEST        AX,AX 
02CA    75 3E                     JNE         L$28 
02CC    8D 5E F0                  LEA         BX,-0x10[BP] 
02CF    89 5E F6                  MOV         word ptr -0xa[BP],BX 
02D2    8C 56 F8                  MOV         word ptr -0x8[BP],SS 
02D5    36 A1 00 00               MOV         AX,word ptr SS:short unsigned far CurrentVESABank 
02D9    3B 46 F2                  CMP         AX,word ptr -0xe[BP] 
02DC    74 10                     JE          L$26 
02DE    8B 46 F2                  MOV         AX,word ptr -0xe[BP] 
02E1    36 A3 00 00               MOV         word ptr SS:short unsigned far CurrentVESABank,AX 
02E5    89 C2                     MOV         DX,AX 
02E7    33 DB                     XOR         BX,BX 
02E9    B8 05 4F                  MOV         AX,0x4f05 
02EC    CD 10                     INT         0x10 
02EE                          L$26:
02EE    C5 5E F6                  LDS         BX,dword ptr -0xa[BP] 
02F1    8B 1F                     MOV         BX,word ptr [BX] 
02F3    B8 00 A0                  MOV         AX,0xa000 
02F6    8E D8                     MOV         DS,AX 
02F8    80 37 FF                  XOR         byte ptr [BX],0xff 
02FB    83 46 F0 01               ADD         word ptr -0x10[BP],0x0001 
02FF    83 56 F2 00               ADC         word ptr -0xe[BP],0x0000 
0303    FF 4E FE                  DEC         word ptr -0x2[BP] 
0306    EB 9D                     JMP         L$23 
0308                          L$27:
0308    EB 51                     JMP         L$32 
030A                          L$28:
030A    8D 5E F0                  LEA         BX,-0x10[BP] 
030D    89 5E FA                  MOV         word ptr -0x6[BP],BX 
0310    8C 56 F4                  MOV         word ptr -0xc[BP],SS 
0313    36 A1 00 00               MOV         AX,word ptr SS:short unsigned far CurrentVESABank 
0317    3B 46 F2                  CMP         AX,word ptr -0xe[BP] 
031A    74 10                     JE          L$29 
031C    8B 46 F2                  MOV         AX,word ptr -0xe[BP] 
031F    36 A3 00 00               MOV         word ptr SS:short unsigned far CurrentVESABank,AX 
0323    89 C2                     MOV         DX,AX 
0325    33 DB                     XOR         BX,BX 
0327    B8 05 4F                  MOV         AX,0x4f05 
032A    CD 10                     INT         0x10 
032C                          L$29:
032C    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
032F    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
0332    8B 0F                     MOV         CX,word ptr [BX] 
0334    BA 00 A0                  MOV         DX,0xa000 
0337    31 C0                     XOR         AX,AX 
0339    8E DA                     MOV         DS,DX 
033B    EB 08                     JMP         L$31 
033D                          L$30:
033D    89 CB                     MOV         BX,CX 
033F    01 C3                     ADD         BX,AX 
0341    80 37 FF                  XOR         byte ptr [BX],0xff 
0344    40                        INC         AX 
0345                          L$31:
0345    3B 46 FC                  CMP         AX,word ptr -0x4[BP] 
0348    72 F3                     JB          L$30 
034A    31 C0                     XOR         AX,AX 
034C    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
034F    01 56 F0                  ADD         word ptr -0x10[BP],DX 
0352    11 46 F2                  ADC         word ptr -0xe[BP],AX 
0355    29 56 FE                  SUB         word ptr -0x2[BP],DX 
0358    E9 4A FF                  JMP         L$23 
035B                          L$32:
035B    89 EC                     MOV         SP,BP 
035D    5D                        POP         BP 
035E    5F                        POP         DI 
035F    5E                        POP         SI 
0360    59                        POP         CX 
0361    C3                        RET         
0362                          void far VESAMemcpyTransparent8Fast( VESAPtr, char unsigned const far *, short unsigned ):
0362    56                        PUSH        SI 
0363    57                        PUSH        DI 
0364    55                        PUSH        BP 
0365    89 E5                     MOV         BP,SP 
0367    50                        PUSH        AX 
0368    52                        PUSH        DX 
0369    53                        PUSH        BX 
036A    89 CF                     MOV         DI,CX 
036C    31 F6                     XOR         SI,SI 
036E                          L$33:
036E    3B 76 08                  CMP         SI,word ptr 0x8[BP] 
0371    72 03                     JB          L$34 
0373    E9 4E FE                  JMP         L$16 
0376                          L$34:
0376    8E DF                     MOV         DS,DI 
0378                          L$35:
0378    3B 76 08                  CMP         SI,word ptr 0x8[BP] 
037B    73 0D                     JAE         L$36 
037D    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
0380    01 F3                     ADD         BX,SI 
0382    80 3F FF                  CMP         byte ptr [BX],0xff 
0385    75 03                     JNE         L$36 
0387    46                        INC         SI 
0388    EB EE                     JMP         L$35 
038A                          L$36:
038A    89 F0                     MOV         AX,SI 
038C    8E DF                     MOV         DS,DI 
038E                          L$37:
038E    3B 76 08                  CMP         SI,word ptr 0x8[BP] 
0391    73 0D                     JAE         L$38 
0393    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
0396    01 F3                     ADD         BX,SI 
0398    80 3F FF                  CMP         byte ptr [BX],0xff 
039B    74 03                     JE          L$38 
039D    46                        INC         SI 
039E    EB EE                     JMP         L$37 
03A0                          L$38:
03A0    39 C6                     CMP         SI,AX 
03A2    76 CA                     JBE         L$33 
03A4    89 F2                     MOV         DX,SI 
03A6    29 C2                     SUB         DX,AX 
03A8    52                        PUSH        DX 
03A9    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
03AC    01 C3                     ADD         BX,AX 
03AE    31 D2                     XOR         DX,DX 
03B0    03 46 FE                  ADD         AX,word ptr -0x2[BP] 
03B3    13 56 FC                  ADC         DX,word ptr -0x4[BP] 
03B6    89 F9                     MOV         CX,DI 
03B8    E8 00 00                  CALL        void far VESAMemcpyToFast( VESAPtr, char unsigned const far *, short unsigned ) 
03BB    EB B1                     JMP         L$33 

Routine Size: 957 bytes,    Routine Base: SurfVESA_TEXT + 0000

03BD                          far DrawSurface_8BPP_VESA::DrawSurface_8BPP_VESA( int, int ):
03BD    56                        PUSH        SI 
03BE    57                        PUSH        DI 
03BF    55                        PUSH        BP 
03C0    89 E5                     MOV         BP,SP 
03C2    50                        PUSH        AX 
03C3    50                        PUSH        AX 
03C4    89 C6                     MOV         SI,AX 
03C6    89 56 FE                  MOV         word ptr -0x2[BP],DX 
03C9    8E DA                     MOV         DS,DX 
03CB    89 5C 04                  MOV         word ptr 0x4[SI],BX 
03CE    89 4C 06                  MOV         word ptr 0x6[SI],CX 
03D1    C7 44 0A 04 00            MOV         word ptr 0xa[SI],offset L$211 
03D6    C7 44 0C 00 00            MOV         word ptr 0xc[SI],void (far * const far __vftbl[])() 
03DB    C7 44 0A 04 00            MOV         word ptr 0xa[SI],offset L$212 
03E0    C7 44 0C 00 00            MOV         word ptr 0xc[SI],void (far * const far __vftbl[])() 
03E5    C7 04 00 00               MOV         word ptr [SI],0x0000 
03E9    C7 44 02 00 00            MOV         word ptr 0x2[SI],0x0000 
03EE    C6 44 08 05               MOV         byte ptr 0x8[SI],0x05 
03F2    8B 44 06                  MOV         AX,word ptr 0x6[SI] 
03F5    D1 E0                     SHL         AX,0x01 
03F7    D1 E0                     SHL         AX,0x01 
03F9    9A 00 00 00 00            CALL        void far * far operator new []( int unsigned ) 
03FE    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0401    89 44 0E                  MOV         word ptr 0xe[SI],AX 
0404    89 54 10                  MOV         word ptr 0x10[SI],DX 
0407    8B 44 04                  MOV         AX,word ptr 0x4[SI] 
040A    9A 00 00 00 00            CALL        void far * far operator new []( int unsigned ) 
040F    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0412    89 44 12                  MOV         word ptr 0x12[SI],AX 
0415    89 54 14                  MOV         word ptr 0x14[SI],DX 
0418    C7 84 16 01 FF FF         MOV         word ptr 0x116[SI],0xffff 
041E    C7 46 FC 00 00            MOV         word ptr -0x4[BP],0x0000 
0423    31 FF                     XOR         DI,DI 
0425    31 C9                     XOR         CX,CX 
0427    EB 20                     JMP         L$40 
0429                          L$39:
0429    89 CB                     MOV         BX,CX 
042B    D1 E3                     SHL         BX,0x01 
042D    D1 E3                     SHL         BX,0x01 
042F    C5 44 0E                  LDS         AX,dword ptr 0xe[SI] 
0432    01 C3                     ADD         BX,AX 
0434    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
0437    89 07                     MOV         word ptr [BX],AX 
0439    89 7F 02                  MOV         word ptr 0x2[BX],DI 
043C    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
043F    8B 44 04                  MOV         AX,word ptr 0x4[SI] 
0442    99                        CWD         
0443    01 46 FC                  ADD         word ptr -0x4[BP],AX 
0446    11 D7                     ADC         DI,DX 
0448    41                        INC         CX 
0449                          L$40:
0449    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
044C    3B 4C 06                  CMP         CX,word ptr 0x6[SI] 
044F    7C D8                     JL          L$39 
0451    89 F0                     MOV         AX,SI 
0453    8C DA                     MOV         DX,DS 
0455    89 EC                     MOV         SP,BP 
0457    5D                        POP         BP 
0458    5F                        POP         DI 
0459    5E                        POP         SI 
045A    CB                        RETF        

Routine Size: 158 bytes,    Routine Base: SurfVESA_TEXT + 03BD

045B                          void far DrawSurface_8BPP_VESA::HLine( DrawContext far &, int, int, int, char unsigned ):
045B    56                        PUSH        SI 
045C    57                        PUSH        DI 
045D    55                        PUSH        BP 
045E    89 E5                     MOV         BP,SP 
0460    89 C6                     MOV         SI,AX 
0462    8E C2                     MOV         ES,DX 
0464    8E D9                     MOV         DS,CX 
0466    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
0469    8B 7E 0C                  MOV         DI,word ptr 0xc[BP] 
046C    8B 4E 0E                  MOV         CX,word ptr 0xe[BP] 
046F    03 47 0C                  ADD         AX,word ptr 0xc[BX] 
0472    03 7F 0E                  ADD         DI,word ptr 0xe[BX] 
0475    3B 7F 06                  CMP         DI,word ptr 0x6[BX] 
0478    7C 45                     JL          L$43 
047A    3B 7F 0A                  CMP         DI,word ptr 0xa[BX] 
047D    7D 40                     JGE         L$43 
047F    3B 47 04                  CMP         AX,word ptr 0x4[BX] 
0482    7D 0A                     JGE         L$41 
0484    8B 57 04                  MOV         DX,word ptr 0x4[BX] 
0487    29 C2                     SUB         DX,AX 
0489    29 D1                     SUB         CX,DX 
048B    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
048E                          L$41:
048E    89 C2                     MOV         DX,AX 
0490    01 CA                     ADD         DX,CX 
0492    3B 57 08                  CMP         DX,word ptr 0x8[BX] 
0495    7E 05                     JLE         L$42 
0497    8B 4F 08                  MOV         CX,word ptr 0x8[BX] 
049A    29 C1                     SUB         CX,AX 
049C                          L$42:
049C    85 C9                     TEST        CX,CX 
049E    7E 1F                     JLE         L$43 
04A0    8A 56 10                  MOV         DL,byte ptr 0x10[BP] 
04A3    30 F6                     XOR         DH,DH 
04A5    89 FB                     MOV         BX,DI 
04A7    D1 E3                     SHL         BX,0x01 
04A9    D1 E3                     SHL         BX,0x01 
04AB    26 C5 7C 0E               LDS         DI,dword ptr ES:0xe[SI] 
04AF    01 FB                     ADD         BX,DI 
04B1    31 F6                     XOR         SI,SI 
04B3    03 07                     ADD         AX,word ptr [BX] 
04B5    13 77 02                  ADC         SI,word ptr 0x2[BX] 
04B8    89 D3                     MOV         BX,DX 
04BA    89 F2                     MOV         DX,SI 
04BC    E8 00 00                  CALL        void far VESAMemsetFast( VESAPtr, char unsigned, short unsigned ) 
04BF                          L$43:
04BF    5D                        POP         BP 
04C0    5F                        POP         DI 
04C1    5E                        POP         SI 
04C2    CA 08 00                  RETF        0x0008 

Routine Size: 106 bytes,    Routine Base: SurfVESA_TEXT + 045B

04C5                          void far DrawSurface_8BPP_VESA::VLine( DrawContext far &, int, int, int, char unsigned ):
04C5    56                        PUSH        SI 
04C6    57                        PUSH        DI 
04C7    55                        PUSH        BP 
04C8    89 E5                     MOV         BP,SP 
04CA    83 EC 06                  SUB         SP,0x0006 
04CD    50                        PUSH        AX 
04CE    52                        PUSH        DX 
04CF    8E D9                     MOV         DS,CX 
04D1    8B 56 0A                  MOV         DX,word ptr 0xa[BP] 
04D4    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
04D7    03 57 0C                  ADD         DX,word ptr 0xc[BX] 
04DA    03 47 0E                  ADD         AX,word ptr 0xe[BX] 
04DD    3B 57 08                  CMP         DX,word ptr 0x8[BX] 
04E0    7C 03                     JL          L$45 
04E2                          L$44:
04E2    E9 9C 00                  JMP         L$50 
04E5                          L$45:
04E5    3B 57 04                  CMP         DX,word ptr 0x4[BX] 
04E8    7C F8                     JL          L$44 
04EA    3B 47 06                  CMP         AX,word ptr 0x6[BX] 
04ED    7D 0B                     JGE         L$46 
04EF    8B 4F 06                  MOV         CX,word ptr 0x6[BX] 
04F2    29 C1                     SUB         CX,AX 
04F4    29 4E 0E                  SUB         word ptr 0xe[BP],CX 
04F7    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
04FA                          L$46:
04FA    3B 47 0A                  CMP         AX,word ptr 0xa[BX] 
04FD    7D E3                     JGE         L$44 
04FF    8B 4E 0E                  MOV         CX,word ptr 0xe[BP] 
0502    01 C1                     ADD         CX,AX 
0504    3B 4F 0A                  CMP         CX,word ptr 0xa[BX] 
0507    7E 08                     JLE         L$47 
0509    8B 5F 0A                  MOV         BX,word ptr 0xa[BX] 
050C    29 C3                     SUB         BX,AX 
050E    89 5E 0E                  MOV         word ptr 0xe[BP],BX 
0511                          L$47:
0511    83 7E 0E 00               CMP         word ptr 0xe[BP],0x0000 
0515    7E 6A                     JLE         L$50 
0517    D1 E0                     SHL         AX,0x01 
0519    D1 E0                     SHL         AX,0x01 
051B    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
051E    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
0521    8B 5F 0E                  MOV         BX,word ptr 0xe[BX] 
0524    8B 76 F8                  MOV         SI,word ptr -0x8[BP] 
0527    8E 5C 10                  MOV         DS,word ptr 0x10[SI] 
052A    01 C3                     ADD         BX,AX 
052C    31 C0                     XOR         AX,AX 
052E    03 17                     ADD         DX,word ptr [BX] 
0530    13 47 02                  ADC         AX,word ptr 0x2[BX] 
0533    89 56 FA                  MOV         word ptr -0x6[BP],DX 
0536    89 46 FC                  MOV         word ptr -0x4[BP],AX 
0539                          L$48:
0539    FF 4E 0E                  DEC         word ptr 0xe[BP] 
053C    83 7E 0E FF               CMP         word ptr 0xe[BP],0xffff 
0540    74 3F                     JE          L$50 
0542    8A 46 10                  MOV         AL,byte ptr 0x10[BP] 
0545    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
0548    36 A1 00 00               MOV         AX,word ptr SS:short unsigned far CurrentVESABank 
054C    3B 46 FC                  CMP         AX,word ptr -0x4[BP] 
054F    74 10                     JE          L$49 
0551    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
0554    36 A3 00 00               MOV         word ptr SS:short unsigned far CurrentVESABank,AX 
0558    89 C2                     MOV         DX,AX 
055A    33 DB                     XOR         BX,BX 
055C    B8 05 4F                  MOV         AX,0x4f05 
055F    CD 10                     INT         0x10 
0561                          L$49:
0561    B8 00 A0                  MOV         AX,0xa000 
0564    8E D8                     MOV         DS,AX 
0566    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
0569    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
056C    88 07                     MOV         byte ptr [BX],AL 
056E    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
0571    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
0574    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
0577    31 DB                     XOR         BX,BX 
0579    01 46 FA                  ADD         word ptr -0x6[BP],AX 
057C    11 5E FC                  ADC         word ptr -0x4[BP],BX 
057F    EB B8                     JMP         L$48 
0581                          L$50:
0581    89 EC                     MOV         SP,BP 
0583    E9 39 FF                  JMP         L$43 

Routine Size: 193 bytes,    Routine Base: SurfVESA_TEXT + 04C5

0586                          void far DrawSurface_8BPP_VESA::FillRect( DrawContext far &, int, int, int, int, char unsigned ):
0586    56                        PUSH        SI 
0587    57                        PUSH        DI 
0588    55                        PUSH        BP 
0589    89 E5                     MOV         BP,SP 
058B    83 EC 06                  SUB         SP,0x0006 
058E    89 C6                     MOV         SI,AX 
0590    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0593    8E D9                     MOV         DS,CX 
0595    8B 7E 0C                  MOV         DI,word ptr 0xc[BP] 
0598    8B 47 0C                  MOV         AX,word ptr 0xc[BX] 
059B    01 46 0A                  ADD         word ptr 0xa[BP],AX 
059E    03 7F 0E                  ADD         DI,word ptr 0xe[BX] 
05A1    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
05A4    3B 47 04                  CMP         AX,word ptr 0x4[BX] 
05A7    7D 0F                     JGE         L$51 
05A9    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
05AC    2B 46 0A                  SUB         AX,word ptr 0xa[BP] 
05AF    29 46 0E                  SUB         word ptr 0xe[BP],AX 
05B2    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
05B5    89 46 0A                  MOV         word ptr 0xa[BP],AX 
05B8                          L$51:
05B8    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
05BB    39 C7                     CMP         DI,AX 
05BD    7D 08                     JGE         L$52 
05BF    29 F8                     SUB         AX,DI 
05C1    29 46 10                  SUB         word ptr 0x10[BP],AX 
05C4    8B 7F 06                  MOV         DI,word ptr 0x6[BX] 
05C7                          L$52:
05C7    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
05CA    03 46 0E                  ADD         AX,word ptr 0xe[BP] 
05CD    3B 47 08                  CMP         AX,word ptr 0x8[BX] 
05D0    7E 09                     JLE         L$53 
05D2    8B 47 08                  MOV         AX,word ptr 0x8[BX] 
05D5    2B 46 0A                  SUB         AX,word ptr 0xa[BP] 
05D8    89 46 0E                  MOV         word ptr 0xe[BP],AX 
05DB                          L$53:
05DB    8B 46 10                  MOV         AX,word ptr 0x10[BP] 
05DE    01 F8                     ADD         AX,DI 
05E0    3B 47 0A                  CMP         AX,word ptr 0xa[BX] 
05E3    7E 08                     JLE         L$54 
05E5    8B 47 0A                  MOV         AX,word ptr 0xa[BX] 
05E8    29 F8                     SUB         AX,DI 
05EA    89 46 10                  MOV         word ptr 0x10[BP],AX 
05ED                          L$54:
05ED    83 7E 0E 00               CMP         word ptr 0xe[BP],0x0000 
05F1    7E 45                     JLE         L$56 
05F3    83 7E 10 00               CMP         word ptr 0x10[BP],0x0000 
05F7    7E 3F                     JLE         L$56 
05F9                          L$55:
05F9    83 7E 10 00               CMP         word ptr 0x10[BP],0x0000 
05FD    74 39                     JE          L$56 
05FF    8A 46 12                  MOV         AL,byte ptr 0x12[BP] 
0602    30 E4                     XOR         AH,AH 
0604    89 FA                     MOV         DX,DI 
0606    D1 E2                     SHL         DX,0x01 
0608    D1 E2                     SHL         DX,0x01 
060A    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
060D    C5 5C 0E                  LDS         BX,dword ptr 0xe[SI] 
0610    01 D3                     ADD         BX,DX 
0612    C7 46 FC 00 00            MOV         word ptr -0x4[BP],0x0000 
0617    8B 17                     MOV         DX,word ptr [BX] 
0619    03 56 0A                  ADD         DX,word ptr 0xa[BP] 
061C    8B 5F 02                  MOV         BX,word ptr 0x2[BX] 
061F    13 5E FC                  ADC         BX,word ptr -0x4[BP] 
0622    89 5E FA                  MOV         word ptr -0x6[BP],BX 
0625    8B 4E 0E                  MOV         CX,word ptr 0xe[BP] 
0628    89 C3                     MOV         BX,AX 
062A    89 D0                     MOV         AX,DX 
062C    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
062F    E8 00 00                  CALL        void far VESAMemsetFast( VESAPtr, char unsigned, short unsigned ) 
0632    FF 4E 10                  DEC         word ptr 0x10[BP] 
0635    47                        INC         DI 
0636    EB C1                     JMP         L$55 
0638                          L$56:
0638    89 EC                     MOV         SP,BP 
063A    5D                        POP         BP 
063B    5F                        POP         DI 
063C    5E                        POP         SI 
063D    CA 0A 00                  RETF        0x000a 

Routine Size: 186 bytes,    Routine Base: SurfVESA_TEXT + 0586

0640                          void far DrawSurface_8BPP_VESA::DrawString( DrawContext far &, Font far *, char const far *, int, int, char unsigned, FontStyle::Type ):
0640    56                        PUSH        SI 
0641    57                        PUSH        DI 
0642    55                        PUSH        BP 
0643    89 E5                     MOV         BP,SP 
0645    83 EC 2C                  SUB         SP,0x002c 
0648    50                        PUSH        AX 
0649    52                        PUSH        DX 
064A    53                        PUSH        BX 
064B    51                        PUSH        CX 
064C    8E D9                     MOV         DS,CX 
064E    8B 47 0C                  MOV         AX,word ptr 0xc[BX] 
0651    01 46 12                  ADD         word ptr 0x12[BP],AX 
0654    8B 47 0E                  MOV         AX,word ptr 0xe[BX] 
0657    01 46 14                  ADD         word ptr 0x14[BP],AX 
065A    8B 46 12                  MOV         AX,word ptr 0x12[BP] 
065D    89 46 E2                  MOV         word ptr -0x1e[BP],AX 
0660    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
0663    8A 87 60 04               MOV         AL,byte ptr 0x460[BX] 
0667    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
066A    8B 46 12                  MOV         AX,word ptr 0x12[BP] 
066D    8E D9                     MOV         DS,CX 
066F    8B 5E CE                  MOV         BX,word ptr -0x32[BP] 
0672    3B 47 08                  CMP         AX,word ptr 0x8[BX] 
0675    7D 66                     JGE         L$61 
0677    8B 46 14                  MOV         AX,word ptr 0x14[BP] 
067A    3B 47 0A                  CMP         AX,word ptr 0xa[BX] 
067D    7D 5E                     JGE         L$61 
067F    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
0682    30 E4                     XOR         AH,AH 
0684    03 46 14                  ADD         AX,word ptr 0x14[BP] 
0687    3B 47 0A                  CMP         AX,word ptr 0xa[BX] 
068A    7E 09                     JLE         L$57 
068C    8A 47 0A                  MOV         AL,byte ptr 0xa[BX] 
068F    2A 46 14                  SUB         AL,byte ptr 0x14[BP] 
0692    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
0695                          L$57:
0695    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
0698    30 E4                     XOR         AH,AH 
069A    03 46 14                  ADD         AX,word ptr 0x14[BP] 
069D    8E 5E CC                  MOV         DS,word ptr -0x34[BP] 
06A0    8B 5E CE                  MOV         BX,word ptr -0x32[BP] 
06A3    3B 47 06                  CMP         AX,word ptr 0x6[BX] 
06A6    7C 35                     JL          L$61 
06A8    C6 46 E8 00               MOV         byte ptr -0x18[BP],0x00 
06AC    8B 46 14                  MOV         AX,word ptr 0x14[BP] 
06AF    3B 47 06                  CMP         AX,word ptr 0x6[BX] 
06B2    7D 0E                     JGE         L$58 
06B4    8A 47 06                  MOV         AL,byte ptr 0x6[BX] 
06B7    2A 46 14                  SUB         AL,byte ptr 0x14[BP] 
06BA    88 46 E8                  MOV         byte ptr -0x18[BP],AL 
06BD    30 E4                     XOR         AH,AH 
06BF    01 46 14                  ADD         word ptr 0x14[BP],AX 
06C2                          L$58:
06C2    F6 46 18 01               TEST        byte ptr 0x18[BP],0x01 
06C6    74 05                     JE          L$59 
06C8    B8 01 00                  MOV         AX,0x0001 
06CB    EB 02                     JMP         L$60 
06CD                          L$59:
06CD    31 C0                     XOR         AX,AX 
06CF                          L$60:
06CF    88 46 FC                  MOV         byte ptr -0x4[BP],AL 
06D2    F6 46 18 02               TEST        byte ptr 0x18[BP],0x02 
06D6    74 08                     JE          L$62 
06D8    B8 01 00                  MOV         AX,0x0001 
06DB    EB 05                     JMP         L$63 
06DD                          L$61:
06DD    E9 24 03                  JMP         L$103 
06E0                          L$62:
06E0    31 C0                     XOR         AX,AX 
06E2                          L$63:
06E2    88 46 EC                  MOV         byte ptr -0x14[BP],AL 
06E5                          L$64:
06E5    C5 5E 0E                  LDS         BX,dword ptr 0xe[BP] 
06E8    8A 07                     MOV         AL,byte ptr [BX] 
06EA    84 C0                     TEST        AL,AL 
06EC    75 03                     JNE         L$65 
06EE    E9 BA 02                  JMP         L$102 
06F1                          L$65:
06F1    FF 46 0E                  INC         word ptr 0xe[BP] 
06F4    3C 20                     CMP         AL,0x20 
06F6    72 ED                     JB          L$64 
06F8    30 E4                     XOR         AH,AH 
06FA    2D 20 00                  SUB         AX,0x0020 
06FD    BA 05 00                  MOV         DX,0x0005 
0700    F7 EA                     IMUL        DX 
0702    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
0705    01 C3                     ADD         BX,AX 
0707    8A 07                     MOV         AL,byte ptr [BX] 
0709    88 46 F2                  MOV         byte ptr -0xe[BP],AL 
070C    8A 47 01                  MOV         AL,byte ptr 0x1[BX] 
070F    8A 67 02                  MOV         AH,byte ptr 0x2[BX] 
0712    88 66 FA                  MOV         byte ptr -0x6[BP],AH 
0715    8A 56 F2                  MOV         DL,byte ptr -0xe[BP] 
0718    30 F6                     XOR         DH,DH 
071A    83 C2 07                  ADD         DX,0x0007 
071D    B1 03                     MOV         CL,0x03 
071F    D3 FA                     SAR         DX,CL 
0721    88 56 F8                  MOV         byte ptr -0x8[BP],DL 
0724    8B 56 0A                  MOV         DX,word ptr 0xa[BP] 
0727    81 C2 61 04               ADD         DX,0x0461 
072B    8C 5E DA                  MOV         word ptr -0x26[BP],DS 
072E    8B 5F 03                  MOV         BX,word ptr 0x3[BX] 
0731    01 D3                     ADD         BX,DX 
0733    89 5E D4                  MOV         word ptr -0x2c[BP],BX 
0736    8B 56 14                  MOV         DX,word ptr 0x14[BP] 
0739    89 56 E4                  MOV         word ptr -0x1c[BP],DX 
073C    8A 56 FE                  MOV         DL,byte ptr -0x2[BP] 
073F    30 F6                     XOR         DH,DH 
0741    88 E3                     MOV         BL,AH 
0743    30 FF                     XOR         BH,BH 
0745    4A                        DEC         DX 
0746    39 D3                     CMP         BX,DX 
0748    7E 08                     JLE         L$66 
074A    8A 66 FE                  MOV         AH,byte ptr -0x2[BP] 
074D    FE CC                     DEC         AH 
074F    88 66 FA                  MOV         byte ptr -0x6[BP],AH 
0752                          L$66:
0752    3A 46 E8                  CMP         AL,byte ptr -0x18[BP] 
0755    76 10                     JBE         L$67 
0757    88 C2                     MOV         DL,AL 
0759    30 F6                     XOR         DH,DH 
075B    8A 5E E8                  MOV         BL,byte ptr -0x18[BP] 
075E    30 FF                     XOR         BH,BH 
0760    29 DA                     SUB         DX,BX 
0762    01 56 E4                  ADD         word ptr -0x1c[BP],DX 
0765    EB 1A                     JMP         L$68 
0767                          L$67:
0767    73 18                     JAE         L$68 
0769    8A 56 E8                  MOV         DL,byte ptr -0x18[BP] 
076C    30 F6                     XOR         DH,DH 
076E    30 E4                     XOR         AH,AH 
0770    29 C2                     SUB         DX,AX 
0772    89 D0                     MOV         AX,DX 
0774    8A 56 F8                  MOV         DL,byte ptr -0x8[BP] 
0777    30 F6                     XOR         DH,DH 
0779    F7 EA                     IMUL        DX 
077B    01 46 D4                  ADD         word ptr -0x2c[BP],AX 
077E    8A 46 E8                  MOV         AL,byte ptr -0x18[BP] 
0781                          L$68:
0781    80 7E F2 00               CMP         byte ptr -0xe[BP],0x00 
0785    75 03                     JNE         L$69 
0787    E9 5B FF                  JMP         L$64 
078A                          L$69:
078A    8A 66 FC                  MOV         AH,byte ptr -0x4[BP] 
078D    00 66 F2                  ADD         byte ptr -0xe[BP],AH 
0790    8A 56 F2                  MOV         DL,byte ptr -0xe[BP] 
0793    30 F6                     XOR         DH,DH 
0795    03 56 12                  ADD         DX,word ptr 0x12[BP] 
0798    8E 5E CC                  MOV         DS,word ptr -0x34[BP] 
079B    8B 5E CE                  MOV         BX,word ptr -0x32[BP] 
079E    3B 57 08                  CMP         DX,word ptr 0x8[BX] 
07A1    7F 0B                     JG          L$70 
07A3    83 7E 12 00               CMP         word ptr 0x12[BP],0x0000 
07A7    7C 08                     JL          L$71 
07A9    88 46 F0                  MOV         byte ptr -0x10[BP],AL 
07AC    EB 14                     JMP         L$73 
07AE                          L$70:
07AE    E9 FA 01                  JMP         L$102 
07B1                          L$71:
07B1    E9 EC 01                  JMP         L$101 
07B4                          L$72:
07B4    8A 46 F8                  MOV         AL,byte ptr -0x8[BP] 
07B7    30 E4                     XOR         AH,AH 
07B9    01 46 D4                  ADD         word ptr -0x2c[BP],AX 
07BC    FF 46 E4                  INC         word ptr -0x1c[BP] 
07BF    FE 46 F0                  INC         byte ptr -0x10[BP] 
07C2                          L$73:
07C2    8A 46 F0                  MOV         AL,byte ptr -0x10[BP] 
07C5    3A 46 FA                  CMP         AL,byte ptr -0x6[BP] 
07C8    77 E7                     JA          L$71 
07CA    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
07CD    D1 E3                     SHL         BX,0x01 
07CF    D1 E3                     SHL         BX,0x01 
07D1    8E 5E D0                  MOV         DS,word ptr -0x30[BP] 
07D4    8B 76 D2                  MOV         SI,word ptr -0x2e[BP] 
07D7    C5 44 0E                  LDS         AX,dword ptr 0xe[SI] 
07DA    01 C3                     ADD         BX,AX 
07DC    31 C0                     XOR         AX,AX 
07DE    8B 0F                     MOV         CX,word ptr [BX] 
07E0    03 4E 12                  ADD         CX,word ptr 0x12[BP] 
07E3    8B 5F 02                  MOV         BX,word ptr 0x2[BX] 
07E6    11 C3                     ADC         BX,AX 
07E8    89 4E DC                  MOV         word ptr -0x24[BP],CX 
07EB    89 DA                     MOV         DX,BX 
07ED    80 7E EC 00               CMP         byte ptr -0x14[BP],0x00 
07F1    74 1B                     JE          L$74 
07F3    C5 76 0A                  LDS         SI,dword ptr 0xa[BP] 
07F6    8A 84 60 04               MOV         AL,byte ptr 0x460[SI] 
07FA    89 C6                     MOV         SI,AX 
07FC    D1 FE                     SAR         SI,0x01 
07FE    8A 46 F0                  MOV         AL,byte ptr -0x10[BP] 
0801    39 F0                     CMP         AX,SI 
0803    7D 09                     JGE         L$74 
0805    83 C1 01                  ADD         CX,0x0001 
0808    89 4E DC                  MOV         word ptr -0x24[BP],CX 
080B    83 D2 00                  ADC         DX,0x0000 
080E                          L$74:
080E    8B 5E D4                  MOV         BX,word ptr -0x2c[BP] 
0811    89 5E D6                  MOV         word ptr -0x2a[BP],BX 
0814    8B 46 DA                  MOV         AX,word ptr -0x26[BP] 
0817    89 46 E0                  MOV         word ptr -0x20[BP],AX 
081A    8A 46 F8                  MOV         AL,byte ptr -0x8[BP] 
081D    30 E4                     XOR         AH,AH 
081F    B1 03                     MOV         CL,0x03 
0821    D3 E0                     SHL         AX,CL 
0823    31 DB                     XOR         BX,BX 
0825    31 C9                     XOR         CX,CX 
0827    29 C1                     SUB         CX,AX 
0829    B8 01 00                  MOV         AX,0x0001 
082C    19 D8                     SBB         AX,BX 
082E    85 C0                     TEST        AX,AX 
0830    77 07                     JA          L$75 
0832    75 29                     JNE         L$77 
0834    3B 4E DC                  CMP         CX,word ptr -0x24[BP] 
0837    72 24                     JB          L$77 
0839                          L$75:
0839    36 3B 16 00 00            CMP         DX,word ptr SS:short unsigned far CurrentVESABank 
083E    74 0C                     JE          L$76 
0840    36 89 16 00 00            MOV         word ptr SS:short unsigned far CurrentVESABank,DX 
0845    33 DB                     XOR         BX,BX 
0847    B8 05 4F                  MOV         AX,0x4f05 
084A    CD 10                     INT         0x10 
084C                          L$76:
084C    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
084F    B8 00 A0                  MOV         AX,0xa000 
0852    8E D8                     MOV         DS,AX 
0854    30 F6                     XOR         DH,DH 
0856    30 D2                     XOR         DL,DL 
0858    8E 46 E0                  MOV         ES,word ptr -0x20[BP] 
085B    EB 61                     JMP         L$89 
085D                          L$77:
085D    E9 8C 00                  JMP         L$92 
0860                          L$78:
0860    88 E6                     MOV         DH,AH 
0862    30 E4                     XOR         AH,AH 
0864    89 C1                     MOV         CX,AX 
0866    D1 F9                     SAR         CX,0x01 
0868                          L$79:
0868    09 C8                     OR          AX,CX 
086A                          L$80:
086A    A8 80                     TEST        AL,0x80 
086C    74 05                     JE          L$81 
086E    8A 66 16                  MOV         AH,byte ptr 0x16[BP] 
0871    88 27                     MOV         byte ptr [BX],AH 
0873                          L$81:
0873    A8 40                     TEST        AL,0x40 
0875    74 06                     JE          L$82 
0877    8A 66 16                  MOV         AH,byte ptr 0x16[BP] 
087A    88 67 01                  MOV         byte ptr 0x1[BX],AH 
087D                          L$82:
087D    A8 20                     TEST        AL,0x20 
087F    74 06                     JE          L$83 
0881    8A 66 16                  MOV         AH,byte ptr 0x16[BP] 
0884    88 67 02                  MOV         byte ptr 0x2[BX],AH 
0887                          L$83:
0887    A8 10                     TEST        AL,0x10 
0889    74 06                     JE          L$84 
088B    8A 66 16                  MOV         AH,byte ptr 0x16[BP] 
088E    88 67 03                  MOV         byte ptr 0x3[BX],AH 
0891                          L$84:
0891    A8 08                     TEST        AL,0x08 
0893    74 06                     JE          L$85 
0895    8A 66 16                  MOV         AH,byte ptr 0x16[BP] 
0898    88 67 04                  MOV         byte ptr 0x4[BX],AH 
089B                          L$85:
089B    A8 04                     TEST        AL,0x04 
089D    74 06                     JE          L$86 
089F    8A 66 16                  MOV         AH,byte ptr 0x16[BP] 
08A2    88 67 05                  MOV         byte ptr 0x5[BX],AH 
08A5                          L$86:
08A5    A8 02                     TEST        AL,0x02 
08A7    74 06                     JE          L$87 
08A9    8A 66 16                  MOV         AH,byte ptr 0x16[BP] 
08AC    88 67 06                  MOV         byte ptr 0x6[BX],AH 
08AF                          L$87:
08AF    A8 01                     TEST        AL,0x01 
08B1    74 06                     JE          L$88 
08B3    8A 46 16                  MOV         AL,byte ptr 0x16[BP] 
08B6    88 47 07                  MOV         byte ptr 0x7[BX],AL 
08B9                          L$88:
08B9    83 C3 08                  ADD         BX,0x0008 
08BC    FE C2                     INC         DL 
08BE                          L$89:
08BE    3A 56 F8                  CMP         DL,byte ptr -0x8[BP] 
08C1    72 03                     JB          L$91 
08C3                          L$90:
08C3    E9 EE FE                  JMP         L$72 
08C6                          L$91:
08C6    8B 76 D6                  MOV         SI,word ptr -0x2a[BP] 
08C9    26 8A 04                  MOV         AL,byte ptr ES:[SI] 
08CC    FF 46 D6                  INC         word ptr -0x2a[BP] 
08CF    80 7E FC 00               CMP         byte ptr -0x4[BP],0x00 
08D3    74 95                     JE          L$80 
08D5    88 C4                     MOV         AH,AL 
08D7    80 E4 01                  AND         AH,0x01 
08DA    84 F6                     TEST        DH,DH 
08DC    74 82                     JE          L$78 
08DE    88 E6                     MOV         DH,AH 
08E0    30 E4                     XOR         AH,AH 
08E2    89 C1                     MOV         CX,AX 
08E4    D1 F9                     SAR         CX,0x01 
08E6    80 C9 80                  OR          CL,0x80 
08E9    E9 7C FF                  JMP         L$79 
08EC                          L$92:
08EC    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
08EF    89 5E D8                  MOV         word ptr -0x28[BP],BX 
08F2    89 56 DE                  MOV         word ptr -0x22[BP],DX 
08F5    30 C0                     XOR         AL,AL 
08F7    88 46 E6                  MOV         byte ptr -0x1a[BP],AL 
08FA    88 46 EA                  MOV         byte ptr -0x16[BP],AL 
08FD    EB 03                     JMP         L$94 
08FF                          L$93:
08FF    FE 46 EA                  INC         byte ptr -0x16[BP] 
0902                          L$94:
0902    8A 46 EA                  MOV         AL,byte ptr -0x16[BP] 
0905    3A 46 F8                  CMP         AL,byte ptr -0x8[BP] 
0908    73 B9                     JAE         L$90 
090A    8E 5E E0                  MOV         DS,word ptr -0x20[BP] 
090D    8B 5E D6                  MOV         BX,word ptr -0x2a[BP] 
0910    8A 07                     MOV         AL,byte ptr [BX] 
0912    88 46 EE                  MOV         byte ptr -0x12[BP],AL 
0915    FF 46 D6                  INC         word ptr -0x2a[BP] 
0918    80 7E FC 00               CMP         byte ptr -0x4[BP],0x00 
091C    74 2A                     JE          L$97 
091E    24 01                     AND         AL,0x01 
0920    80 7E E6 00               CMP         byte ptr -0x1a[BP],0x00 
0924    74 11                     JE          L$95 
0926    88 46 E6                  MOV         byte ptr -0x1a[BP],AL 
0929    8A 46 EE                  MOV         AL,byte ptr -0x12[BP] 
092C    30 E4                     XOR         AH,AH 
092E    89 C2                     MOV         DX,AX 
0930    D1 FA                     SAR         DX,0x01 
0932    80 CA 80                  OR          DL,0x80 
0935    EB 0C                     JMP         L$96 
0937                          L$95:
0937    88 46 E6                  MOV         byte ptr -0x1a[BP],AL 
093A    8A 46 EE                  MOV         AL,byte ptr -0x12[BP] 
093D    30 E4                     XOR         AH,AH 
093F    89 C2                     MOV         DX,AX 
0941    D1 FA                     SAR         DX,0x01 
0943                          L$96:
0943    09 D0                     OR          AX,DX 
0945    88 46 EE                  MOV         byte ptr -0x12[BP],AL 
0948                          L$97:
0948    C6 46 F6 00               MOV         byte ptr -0xa[BP],0x00 
094C    EB 11                     JMP         L$99 
094E                          L$98:
094E    83 46 D8 01               ADD         word ptr -0x28[BP],0x0001 
0952    83 56 DE 00               ADC         word ptr -0x22[BP],0x0000 
0956    FE 46 F6                  INC         byte ptr -0xa[BP] 
0959    80 7E F6 08               CMP         byte ptr -0xa[BP],0x08 
095D    73 A0                     JAE         L$93 
095F                          L$99:
095F    8A 46 F6                  MOV         AL,byte ptr -0xa[BP] 
0962    30 E4                     XOR         AH,AH 
0964    89 C1                     MOV         CX,AX 
0966    BA 80 00                  MOV         DX,0x0080 
0969    D3 FA                     SAR         DX,CL 
096B    8A 46 EE                  MOV         AL,byte ptr -0x12[BP] 
096E    85 D0                     TEST        AX,DX 
0970    74 DC                     JE          L$98 
0972    8A 46 16                  MOV         AL,byte ptr 0x16[BP] 
0975    88 46 F4                  MOV         byte ptr -0xc[BP],AL 
0978    36 A1 00 00               MOV         AX,word ptr SS:short unsigned far CurrentVESABank 
097C    3B 46 DE                  CMP         AX,word ptr -0x22[BP] 
097F    74 10                     JE          L$100 
0981    8B 46 DE                  MOV         AX,word ptr -0x22[BP] 
0984    36 A3 00 00               MOV         word ptr SS:short unsigned far CurrentVESABank,AX 
0988    89 C2                     MOV         DX,AX 
098A    33 DB                     XOR         BX,BX 
098C    B8 05 4F                  MOV         AX,0x4f05 
098F    CD 10                     INT         0x10 
0991                          L$100:
0991    B8 00 A0                  MOV         AX,0xa000 
0994    8E D8                     MOV         DS,AX 
0996    8A 46 F4                  MOV         AL,byte ptr -0xc[BP] 
0999    8B 5E D8                  MOV         BX,word ptr -0x28[BP] 
099C    88 07                     MOV         byte ptr [BX],AL 
099E    EB AE                     JMP         L$98 
09A0                          L$101:
09A0    8A 46 F2                  MOV         AL,byte ptr -0xe[BP] 
09A3    30 E4                     XOR         AH,AH 
09A5    01 46 12                  ADD         word ptr 0x12[BP],AX 
09A8    E9 3A FD                  JMP         L$64 
09AB                          L$102:
09AB    F6 46 18 04               TEST        byte ptr 0x18[BP],0x04 
09AF    74 53                     JE          L$103 
09B1    8A 46 E8                  MOV         AL,byte ptr -0x18[BP] 
09B4    30 E4                     XOR         AH,AH 
09B6    8B 56 14                  MOV         DX,word ptr 0x14[BP] 
09B9    29 C2                     SUB         DX,AX 
09BB    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
09BE    8A 87 60 04               MOV         AL,byte ptr 0x460[BX] 
09C2    01 D0                     ADD         AX,DX 
09C4    48                        DEC         AX 
09C5    8E 5E CC                  MOV         DS,word ptr -0x34[BP] 
09C8    8B 5E CE                  MOV         BX,word ptr -0x32[BP] 
09CB    3B 47 0A                  CMP         AX,word ptr 0xa[BX] 
09CE    7D 34                     JGE         L$103 
09D0    8E 5E D0                  MOV         DS,word ptr -0x30[BP] 
09D3    8B 5E D2                  MOV         BX,word ptr -0x2e[BP] 
09D6    C5 77 0A                  LDS         SI,dword ptr 0xa[BX] 
09D9    8A 56 16                  MOV         DL,byte ptr 0x16[BP] 
09DC    30 F6                     XOR         DH,DH 
09DE    52                        PUSH        DX 
09DF    8B 56 12                  MOV         DX,word ptr 0x12[BP] 
09E2    2B 56 E2                  SUB         DX,word ptr -0x1e[BP] 
09E5    52                        PUSH        DX 
09E6    8E 46 CC                  MOV         ES,word ptr -0x34[BP] 
09E9    8B 5E CE                  MOV         BX,word ptr -0x32[BP] 
09EC    26 2B 47 0E               SUB         AX,word ptr ES:0xe[BX] 
09F0    50                        PUSH        AX 
09F1    8B 46 E2                  MOV         AX,word ptr -0x1e[BP] 
09F4    26 2B 47 0C               SUB         AX,word ptr ES:0xc[BX] 
09F8    50                        PUSH        AX 
09F9    8C C1                     MOV         CX,ES 
09FB    8B 46 D2                  MOV         AX,word ptr -0x2e[BP] 
09FE    8B 56 D0                  MOV         DX,word ptr -0x30[BP] 
0A01    FF 5C 04                  CALL        dword ptr 0x4[SI] 
0A04                          L$103:
0A04    89 EC                     MOV         SP,BP 
0A06    5D                        POP         BP 
0A07    5F                        POP         DI 
0A08    5E                        POP         SI 
0A09    CA 10 00                  RETF        0x0010 

Routine Size: 972 bytes,    Routine Base: SurfVESA_TEXT + 0640

0A0C                          void far DrawSurface_8BPP_VESA::BlitImage( DrawContext far &, Image far *, int, int ):
0A0C    56                        PUSH        SI 
0A0D    57                        PUSH        DI 
0A0E    55                        PUSH        BP 
0A0F    89 E5                     MOV         BP,SP 
0A11    83 EC 3C                  SUB         SP,0x003c 
0A14    50                        PUSH        AX 
0A15    52                        PUSH        DX 
0A16    8E D9                     MOV         DS,CX 
0A18    C4 76 0A                  LES         SI,dword ptr 0xa[BP] 
0A1B    83 C6 08                  ADD         SI,0x0008 
0A1E    26 8A 04                  MOV         AL,byte ptr ES:[SI] 
0A21    84 C0                     TEST        AL,AL 
0A23    77 03                     JA          L$105 
0A25                          L$104:
0A25    E9 59 FB                  JMP         L$50 
0A28                          L$105:
0A28    3C 04                     CMP         AL,0x04 
0A2A    77 F9                     JA          L$104 
0A2C    8B 47 0C                  MOV         AX,word ptr 0xc[BX] 
0A2F    01 46 0E                  ADD         word ptr 0xe[BP],AX 
0A32    8B 47 0E                  MOV         AX,word ptr 0xe[BX] 
0A35    01 46 10                  ADD         word ptr 0x10[BP],AX 
0A38    8B 76 0A                  MOV         SI,word ptr 0xa[BP] 
0A3B    26 8B 14                  MOV         DX,word ptr ES:[SI] 
0A3E    26 8B 44 02               MOV         AX,word ptr ES:0x2[SI] 
0A42    C7 46 DC 00 00            MOV         word ptr -0x24[BP],0x0000 
0A47    C7 46 E4 00 00            MOV         word ptr -0x1c[BP],0x0000 
0A4C    89 56 F0                  MOV         word ptr -0x10[BP],DX 
0A4F    89 46 EE                  MOV         word ptr -0x12[BP],AX 
0A52    8B 46 0E                  MOV         AX,word ptr 0xe[BP] 
0A55    3B 47 04                  CMP         AX,word ptr 0x4[BX] 
0A58    7D 14                     JGE         L$106 
0A5A    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
0A5D    2B 46 0E                  SUB         AX,word ptr 0xe[BP] 
0A60    89 46 DC                  MOV         word ptr -0x24[BP],AX 
0A63    29 C2                     SUB         DX,AX 
0A65    89 56 F0                  MOV         word ptr -0x10[BP],DX 
0A68    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
0A6B    89 46 0E                  MOV         word ptr 0xe[BP],AX 
0A6E                          L$106:
0A6E    8B 46 0E                  MOV         AX,word ptr 0xe[BP] 
0A71    03 46 F0                  ADD         AX,word ptr -0x10[BP] 
0A74    3B 47 08                  CMP         AX,word ptr 0x8[BX] 
0A77    7E 09                     JLE         L$107 
0A79    8B 47 08                  MOV         AX,word ptr 0x8[BX] 
0A7C    2B 46 0E                  SUB         AX,word ptr 0xe[BP] 
0A7F    89 46 F0                  MOV         word ptr -0x10[BP],AX 
0A82                          L$107:
0A82    8B 46 10                  MOV         AX,word ptr 0x10[BP] 
0A85    3B 47 06                  CMP         AX,word ptr 0x6[BX] 
0A88    7D 12                     JGE         L$108 
0A8A    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
0A8D    2B 46 10                  SUB         AX,word ptr 0x10[BP] 
0A90    01 46 E4                  ADD         word ptr -0x1c[BP],AX 
0A93    29 46 EE                  SUB         word ptr -0x12[BP],AX 
0A96    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
0A99    89 46 10                  MOV         word ptr 0x10[BP],AX 
0A9C                          L$108:
0A9C    8B 46 10                  MOV         AX,word ptr 0x10[BP] 
0A9F    03 46 EE                  ADD         AX,word ptr -0x12[BP] 
0AA2    3B 47 0A                  CMP         AX,word ptr 0xa[BX] 
0AA5    7E 09                     JLE         L$109 
0AA7    8B 47 0A                  MOV         AX,word ptr 0xa[BX] 
0AAA    2B 46 10                  SUB         AX,word ptr 0x10[BP] 
0AAD    89 46 EE                  MOV         word ptr -0x12[BP],AX 
0AB0                          L$109:
0AB0    83 7E F0 00               CMP         word ptr -0x10[BP],0x0000 
0AB4    7F 03                     JG          L$111 
0AB6                          L$110:
0AB6    E9 C8 FA                  JMP         L$50 
0AB9                          L$111:
0AB9    83 7E EE 00               CMP         word ptr -0x12[BP],0x0000 
0ABD    7E F7                     JLE         L$110 
0ABF    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
0AC2    8A 47 06                  MOV         AL,byte ptr 0x6[BX] 
0AC5    3C 08                     CMP         AL,0x08 
0AC7    75 0E                     JNE         L$112 
0AC9    8A 47 14                  MOV         AL,byte ptr 0x14[BX] 
0ACC    84 C0                     TEST        AL,AL 
0ACE    75 0A                     JNE         L$113 
0AD0    30 E4                     XOR         AH,AH 
0AD2    89 46 E8                  MOV         word ptr -0x18[BP],AX 
0AD5    EB 51                     JMP         L$115 
0AD7                          L$112:
0AD7    E9 40 01                  JMP         L$125 
0ADA                          L$113:
0ADA    E9 9A 00                  JMP         L$119 
0ADD                          L$114:
0ADD    B8 EE 01                  MOV         AX,0x01ee 
0AE0    50                        PUSH        AX 
0AE1    BB 1B 00                  MOV         BX,offset L$206 
0AE4    B9 00 00                  MOV         CX,SurfVESA_DATA2 
0AE7    8C D2                     MOV         DX,SS 
0AE9    8D 46 CC                  LEA         AX,-0x34[BP] 
0AEC    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
0AF1    03 46 DC                  ADD         AX,word ptr -0x24[BP] 
0AF4    8B 5E 10                  MOV         BX,word ptr 0x10[BP] 
0AF7    03 5E E8                  ADD         BX,word ptr -0x18[BP] 
0AFA    D1 E3                     SHL         BX,0x01 
0AFC    D1 E3                     SHL         BX,0x01 
0AFE    8E 5E C0                  MOV         DS,word ptr -0x40[BP] 
0B01    8B 76 C2                  MOV         SI,word ptr -0x3e[BP] 
0B04    C5 4C 0E                  LDS         CX,dword ptr 0xe[SI] 
0B07    01 CB                     ADD         BX,CX 
0B09    31 C9                     XOR         CX,CX 
0B0B    8B 37                     MOV         SI,word ptr [BX] 
0B0D    03 76 0E                  ADD         SI,word ptr 0xe[BP] 
0B10    8B 5F 02                  MOV         BX,word ptr 0x2[BX] 
0B13    89 DF                     MOV         DI,BX 
0B15    11 CF                     ADC         DI,CX 
0B17    FF 76 F0                  PUSH        word ptr -0x10[BP] 
0B1A    89 C3                     MOV         BX,AX 
0B1C    89 D1                     MOV         CX,DX 
0B1E    89 F0                     MOV         AX,SI 
0B20    89 FA                     MOV         DX,DI 
0B22    E8 00 00                  CALL        void far VESAMemcpyToFast( VESAPtr, char unsigned const far *, short unsigned ) 
0B25    FF 46 E8                  INC         word ptr -0x18[BP] 
0B28                          L$115:
0B28    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
0B2B    3B 46 EE                  CMP         AX,word ptr -0x12[BP] 
0B2E    7D 86                     JGE         L$110 
0B30    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
0B33    05 08 00                  ADD         AX,0x0008 
0B36    BA E6 01                  MOV         DX,0x01e6 
0B39    52                        PUSH        DX 
0B3A    BB 00 00                  MOV         BX,offset L$205 
0B3D    B9 00 00                  MOV         CX,SurfVESA_DATA2 
0B40    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
0B43    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
0B48    89 C1                     MOV         CX,AX 
0B4A    8E DA                     MOV         DS,DX 
0B4C    8B 46 E4                  MOV         AX,word ptr -0x1c[BP] 
0B4F    03 46 E8                  ADD         AX,word ptr -0x18[BP] 
0B52    BA 07 00                  MOV         DX,0x0007 
0B55    F7 EA                     IMUL        DX 
0B57    89 C6                     MOV         SI,AX 
0B59    01 CE                     ADD         SI,CX 
0B5B    16                        PUSH        SS 
0B5C    07                        POP         ES 
0B5D    8D 7E CC                  LEA         DI,-0x34[BP] 
0B60    A5                        MOVSW       
0B61    A5                        MOVSW       
0B62    A5                        MOVSW       
0B63    A4                        MOVSB       
0B64    8A 46 CC                  MOV         AL,byte ptr -0x34[BP] 
0B67    84 C0                     TEST        AL,AL 
0B69    77 03                     JA          L$117 
0B6B                          L$116:
0B6B    E9 13 FA                  JMP         L$50 
0B6E                          L$117:
0B6E    3C 04                     CMP         AL,0x04 
0B70    77 03                     JA          L$118 
0B72    E9 68 FF                  JMP         L$114 
0B75                          L$118:
0B75    EB F4                     JMP         L$116 
0B77                          L$119:
0B77    C7 46 E6 00 00            MOV         word ptr -0x1a[BP],0x0000 
0B7C    EB 4D                     JMP         L$121 
0B7E                          L$120:
0B7E    B8 01 02                  MOV         AX,0x0201 
0B81    50                        PUSH        AX 
0B82    BB 51 00                  MOV         BX,offset L$208 
0B85    B9 00 00                  MOV         CX,SurfVESA_DATA2 
0B88    8C D2                     MOV         DX,SS 
0B8A    8D 46 D4                  LEA         AX,-0x2c[BP] 
0B8D    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
0B92    8B 4E DC                  MOV         CX,word ptr -0x24[BP] 
0B95    01 C1                     ADD         CX,AX 
0B97    8B 46 10                  MOV         AX,word ptr 0x10[BP] 
0B9A    03 46 E6                  ADD         AX,word ptr -0x1a[BP] 
0B9D    D1 E0                     SHL         AX,0x01 
0B9F    D1 E0                     SHL         AX,0x01 
0BA1    8E 5E C0                  MOV         DS,word ptr -0x40[BP] 
0BA4    8B 5E C2                  MOV         BX,word ptr -0x3e[BP] 
0BA7    8B 5F 0E                  MOV         BX,word ptr 0xe[BX] 
0BAA    8B 76 C2                  MOV         SI,word ptr -0x3e[BP] 
0BAD    8E 5C 10                  MOV         DS,word ptr 0x10[SI] 
0BB0    01 C3                     ADD         BX,AX 
0BB2    31 F6                     XOR         SI,SI 
0BB4    8B 07                     MOV         AX,word ptr [BX] 
0BB6    03 46 0E                  ADD         AX,word ptr 0xe[BP] 
0BB9    13 77 02                  ADC         SI,word ptr 0x2[BX] 
0BBC    FF 76 F0                  PUSH        word ptr -0x10[BP] 
0BBF    89 CB                     MOV         BX,CX 
0BC1    89 D1                     MOV         CX,DX 
0BC3    89 F2                     MOV         DX,SI 
0BC5    E8 00 00                  CALL        void far VESAMemcpyTransparent8Fast( VESAPtr, char unsigned const far *, short unsigned ) 
0BC8    FF 46 E6                  INC         word ptr -0x1a[BP] 
0BCB                          L$121:
0BCB    8B 46 E6                  MOV         AX,word ptr -0x1a[BP] 
0BCE    3B 46 EE                  CMP         AX,word ptr -0x12[BP] 
0BD1    7D 98                     JGE         L$116 
0BD3    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
0BD6    05 08 00                  ADD         AX,0x0008 
0BD9    BA F9 01                  MOV         DX,0x01f9 
0BDC    52                        PUSH        DX 
0BDD    BB 36 00                  MOV         BX,offset L$207 
0BE0    B9 00 00                  MOV         CX,SurfVESA_DATA2 
0BE3    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
0BE6    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
0BEB    89 C1                     MOV         CX,AX 
0BED    8E DA                     MOV         DS,DX 
0BEF    8B 46 E4                  MOV         AX,word ptr -0x1c[BP] 
0BF2    03 46 E6                  ADD         AX,word ptr -0x1a[BP] 
0BF5    BA 07 00                  MOV         DX,0x0007 
0BF8    F7 EA                     IMUL        DX 
0BFA    89 C6                     MOV         SI,AX 
0BFC    01 CE                     ADD         SI,CX 
0BFE    16                        PUSH        SS 
0BFF    07                        POP         ES 
0C00    8D 7E D4                  LEA         DI,-0x2c[BP] 
0C03    A5                        MOVSW       
0C04    A5                        MOVSW       
0C05    A5                        MOVSW       
0C06    A4                        MOVSB       
0C07    8A 46 D4                  MOV         AL,byte ptr -0x2c[BP] 
0C0A    84 C0                     TEST        AL,AL 
0C0C    77 03                     JA          L$123 
0C0E                          L$122:
0C0E    E9 70 F9                  JMP         L$50 
0C11                          L$123:
0C11    3C 04                     CMP         AL,0x04 
0C13    77 03                     JA          L$124 
0C15    E9 66 FF                  JMP         L$120 
0C18                          L$124:
0C18    EB F4                     JMP         L$122 
0C1A                          L$125:
0C1A    3C 01                     CMP         AL,0x01 
0C1C    75 F0                     JNE         L$122 
0C1E    C7 46 E2 00 00            MOV         word ptr -0x1e[BP],0x0000 
0C23    EB 03                     JMP         L$127 
0C25                          L$126:
0C25    FF 46 E2                  INC         word ptr -0x1e[BP] 
0C28                          L$127:
0C28    8B 46 E2                  MOV         AX,word ptr -0x1e[BP] 
0C2B    3B 46 EE                  CMP         AX,word ptr -0x12[BP] 
0C2E    7D DE                     JGE         L$122 
0C30    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
0C33    05 08 00                  ADD         AX,0x0008 
0C36    BA 0D 02                  MOV         DX,0x020d 
0C39    52                        PUSH        DX 
0C3A    BB 6C 00                  MOV         BX,offset L$209 
0C3D    B9 00 00                  MOV         CX,SurfVESA_DATA2 
0C40    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
0C43    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
0C48    89 C1                     MOV         CX,AX 
0C4A    8E DA                     MOV         DS,DX 
0C4C    8B 46 E4                  MOV         AX,word ptr -0x1c[BP] 
0C4F    03 46 E2                  ADD         AX,word ptr -0x1e[BP] 
0C52    BA 07 00                  MOV         DX,0x0007 
0C55    F7 EA                     IMUL        DX 
0C57    89 C6                     MOV         SI,AX 
0C59    01 CE                     ADD         SI,CX 
0C5B    16                        PUSH        SS 
0C5C    07                        POP         ES 
0C5D    8D 7E C4                  LEA         DI,-0x3c[BP] 
0C60    A5                        MOVSW       
0C61    A5                        MOVSW       
0C62    A5                        MOVSW       
0C63    A4                        MOVSB       
0C64    8A 46 C4                  MOV         AL,byte ptr -0x3c[BP] 
0C67    84 C0                     TEST        AL,AL 
0C69    76 A3                     JBE         L$122 
0C6B    3C 04                     CMP         AL,0x04 
0C6D    77 9F                     JA          L$122 
0C6F    B8 15 02                  MOV         AX,0x0215 
0C72    50                        PUSH        AX 
0C73    BB 87 00                  MOV         BX,offset L$210 
0C76    B9 00 00                  MOV         CX,SurfVESA_DATA2 
0C79    8C D2                     MOV         DX,SS 
0C7B    8D 46 C4                  LEA         AX,-0x3c[BP] 
0C7E    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
0C83    B1 03                     MOV         CL,0x03 
0C85    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
0C88    D3 FB                     SAR         BX,CL 
0C8A    89 56 E0                  MOV         word ptr -0x20[BP],DX 
0C8D    01 D8                     ADD         AX,BX 
0C8F    89 46 F2                  MOV         word ptr -0xe[BP],AX 
0C92    8B 4E DC                  MOV         CX,word ptr -0x24[BP] 
0C95    80 E1 07                  AND         CL,0x07 
0C98    B8 80 00                  MOV         AX,0x0080 
0C9B    D3 F8                     SAR         AX,CL 
0C9D    88 46 F4                  MOV         byte ptr -0xc[BP],AL 
0CA0    8B 46 10                  MOV         AX,word ptr 0x10[BP] 
0CA3    03 46 E2                  ADD         AX,word ptr -0x1e[BP] 
0CA6    D1 E0                     SHL         AX,0x01 
0CA8    D1 E0                     SHL         AX,0x01 
0CAA    8E 5E C0                  MOV         DS,word ptr -0x40[BP] 
0CAD    8B 5E C2                  MOV         BX,word ptr -0x3e[BP] 
0CB0    8B 5F 0E                  MOV         BX,word ptr 0xe[BX] 
0CB3    8B 76 C2                  MOV         SI,word ptr -0x3e[BP] 
0CB6    8E 5C 10                  MOV         DS,word ptr 0x10[SI] 
0CB9    01 C3                     ADD         BX,AX 
0CBB    31 C0                     XOR         AX,AX 
0CBD    8B 0F                     MOV         CX,word ptr [BX] 
0CBF    03 4E 0E                  ADD         CX,word ptr 0xe[BP] 
0CC2    8B 5F 02                  MOV         BX,word ptr 0x2[BX] 
0CC5    11 C3                     ADC         BX,AX 
0CC7    89 4E EA                  MOV         word ptr -0x16[BP],CX 
0CCA    89 5E EC                  MOV         word ptr -0x14[BP],BX 
0CCD    88 46 F8                  MOV         byte ptr -0x8[BP],AL 
0CD0    C6 46 FE 0F               MOV         byte ptr -0x2[BP],0x0f 
0CD4    8E DA                     MOV         DS,DX 
0CD6    8B 76 F2                  MOV         SI,word ptr -0xe[BP] 
0CD9    8A 04                     MOV         AL,byte ptr [SI] 
0CDB    88 46 F6                  MOV         byte ptr -0xa[BP],AL 
0CDE    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
0CE1    99                        CWD         
0CE2    FF 46 F2                  INC         word ptr -0xe[BP] 
0CE5    31 F6                     XOR         SI,SI 
0CE7    29 C6                     SUB         SI,AX 
0CE9    B8 01 00                  MOV         AX,0x0001 
0CEC    19 D0                     SBB         AX,DX 
0CEE    85 C0                     TEST        AX,AX 
0CF0    77 06                     JA          L$128 
0CF2    75 63                     JNE         L$136 
0CF4    39 F1                     CMP         CX,SI 
0CF6    77 5F                     JA          L$136 
0CF8                          L$128:
0CF8    36 3B 1E 00 00            CMP         BX,word ptr SS:short unsigned far CurrentVESABank 
0CFD    74 0E                     JE          L$129 
0CFF    36 89 1E 00 00            MOV         word ptr SS:short unsigned far CurrentVESABank,BX 
0D04    89 DA                     MOV         DX,BX 
0D06    33 DB                     XOR         BX,BX 
0D08    B8 05 4F                  MOV         AX,0x4f05 
0D0B    CD 10                     INT         0x10 
0D0D                          L$129:
0D0D    8B 5E EA                  MOV         BX,word ptr -0x16[BP] 
0D10    B8 00 A0                  MOV         AX,0xa000 
0D13    8E D8                     MOV         DS,AX 
0D15    30 E4                     XOR         AH,AH 
0D17    8E 46 E0                  MOV         ES,word ptr -0x20[BP] 
0D1A    EB 20                     JMP         L$133 
0D1C                          L$130:
0D1C    8A 56 F8                  MOV         DL,byte ptr -0x8[BP] 
0D1F                          L$131:
0D1F    88 17                     MOV         byte ptr [BX],DL 
0D21    D0 6E F4                  SHR         byte ptr -0xc[BP],0x01 
0D24    43                        INC         BX 
0D25    80 7E F4 00               CMP         byte ptr -0xc[BP],0x00 
0D29    75 10                     JNE         L$132 
0D2B    C6 46 F4 80               MOV         byte ptr -0xc[BP],0x80 
0D2F    8B 76 F2                  MOV         SI,word ptr -0xe[BP] 
0D32    26 8A 14                  MOV         DL,byte ptr ES:[SI] 
0D35    88 56 F6                  MOV         byte ptr -0xa[BP],DL 
0D38    FF 46 F2                  INC         word ptr -0xe[BP] 
0D3B                          L$132:
0D3B    40                        INC         AX 
0D3C                          L$133:
0D3C    3B 46 F0                  CMP         AX,word ptr -0x10[BP] 
0D3F    7C 03                     JL          L$135 
0D41                          L$134:
0D41    E9 E1 FE                  JMP         L$126 
0D44                          L$135:
0D44    8A 4E F6                  MOV         CL,byte ptr -0xa[BP] 
0D47    30 ED                     XOR         CH,CH 
0D49    8A 56 F4                  MOV         DL,byte ptr -0xc[BP] 
0D4C    30 F6                     XOR         DH,DH 
0D4E    85 D1                     TEST        CX,DX 
0D50    74 CA                     JE          L$130 
0D52    8A 56 FE                  MOV         DL,byte ptr -0x2[BP] 
0D55    EB C8                     JMP         L$131 
0D57                          L$136:
0D57    C7 46 DE 00 00            MOV         word ptr -0x22[BP],0x0000 
0D5C    EB 52                     JMP         L$141 
0D5E                          L$137:
0D5E    8A 46 F8                  MOV         AL,byte ptr -0x8[BP] 
0D61    88 46 FA                  MOV         byte ptr -0x6[BP],AL 
0D64    36 A1 00 00               MOV         AX,word ptr SS:short unsigned far CurrentVESABank 
0D68    3B 46 EC                  CMP         AX,word ptr -0x14[BP] 
0D6B    74 10                     JE          L$138 
0D6D    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
0D70    36 A3 00 00               MOV         word ptr SS:short unsigned far CurrentVESABank,AX 
0D74    89 C2                     MOV         DX,AX 
0D76    33 DB                     XOR         BX,BX 
0D78    B8 05 4F                  MOV         AX,0x4f05 
0D7B    CD 10                     INT         0x10 
0D7D                          L$138:
0D7D    B8 00 A0                  MOV         AX,0xa000 
0D80    8E D8                     MOV         DS,AX 
0D82    8A 46 FA                  MOV         AL,byte ptr -0x6[BP] 
0D85                          L$139:
0D85    8B 5E EA                  MOV         BX,word ptr -0x16[BP] 
0D88    88 07                     MOV         byte ptr [BX],AL 
0D8A    D0 6E F4                  SHR         byte ptr -0xc[BP],0x01 
0D8D    83 46 EA 01               ADD         word ptr -0x16[BP],0x0001 
0D91    83 56 EC 00               ADC         word ptr -0x14[BP],0x0000 
0D95    80 7E F4 00               CMP         byte ptr -0xc[BP],0x00 
0D99    75 12                     JNE         L$140 
0D9B    C6 46 F4 80               MOV         byte ptr -0xc[BP],0x80 
0D9F    8E 5E E0                  MOV         DS,word ptr -0x20[BP] 
0DA2    8B 5E F2                  MOV         BX,word ptr -0xe[BP] 
0DA5    8A 07                     MOV         AL,byte ptr [BX] 
0DA7    88 46 F6                  MOV         byte ptr -0xa[BP],AL 
0DAA    FF 46 F2                  INC         word ptr -0xe[BP] 
0DAD                          L$140:
0DAD    FF 46 DE                  INC         word ptr -0x22[BP] 
0DB0                          L$141:
0DB0    8B 46 DE                  MOV         AX,word ptr -0x22[BP] 
0DB3    3B 46 F0                  CMP         AX,word ptr -0x10[BP] 
0DB6    7D 89                     JGE         L$134 
0DB8    8A 46 F6                  MOV         AL,byte ptr -0xa[BP] 
0DBB    30 E4                     XOR         AH,AH 
0DBD    8A 56 F4                  MOV         DL,byte ptr -0xc[BP] 
0DC0    30 F6                     XOR         DH,DH 
0DC2    85 D0                     TEST        AX,DX 
0DC4    74 98                     JE          L$137 
0DC6    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
0DC9    88 46 FC                  MOV         byte ptr -0x4[BP],AL 
0DCC    36 A1 00 00               MOV         AX,word ptr SS:short unsigned far CurrentVESABank 
0DD0    3B 46 EC                  CMP         AX,word ptr -0x14[BP] 
0DD3    74 10                     JE          L$142 
0DD5    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
0DD8    36 A3 00 00               MOV         word ptr SS:short unsigned far CurrentVESABank,AX 
0DDC    89 C2                     MOV         DX,AX 
0DDE    33 DB                     XOR         BX,BX 
0DE0    B8 05 4F                  MOV         AX,0x4f05 
0DE3    CD 10                     INT         0x10 
0DE5                          L$142:
0DE5    B8 00 A0                  MOV         AX,0xa000 
0DE8    8E D8                     MOV         DS,AX 
0DEA    8A 46 FC                  MOV         AL,byte ptr -0x4[BP] 
0DED    EB 96                     JMP         L$139 

Routine Size: 995 bytes,    Routine Base: SurfVESA_TEXT + 0A0C

0DEF                          void far DrawSurface_8BPP_VESA::InvertRect( DrawContext far &, int, int, int, int ):
0DEF    56                        PUSH        SI 
0DF0    57                        PUSH        DI 
0DF1    55                        PUSH        BP 
0DF2    89 E5                     MOV         BP,SP 
0DF4    83 EC 06                  SUB         SP,0x0006 
0DF7    89 C6                     MOV         SI,AX 
0DF9    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0DFC    8E D9                     MOV         DS,CX 
0DFE    8B 7E 0A                  MOV         DI,word ptr 0xa[BP] 
0E01    8B 4E 0C                  MOV         CX,word ptr 0xc[BP] 
0E04    03 7F 0C                  ADD         DI,word ptr 0xc[BX] 
0E07    03 4F 0E                  ADD         CX,word ptr 0xe[BX] 
0E0A    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
0E0D    39 C7                     CMP         DI,AX 
0E0F    7D 08                     JGE         L$143 
0E11    29 F8                     SUB         AX,DI 
0E13    29 46 0E                  SUB         word ptr 0xe[BP],AX 
0E16    8B 7F 04                  MOV         DI,word ptr 0x4[BX] 
0E19                          L$143:
0E19    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
0E1C    39 C1                     CMP         CX,AX 
0E1E    7D 08                     JGE         L$144 
0E20    29 C8                     SUB         AX,CX 
0E22    29 46 10                  SUB         word ptr 0x10[BP],AX 
0E25    8B 4F 06                  MOV         CX,word ptr 0x6[BX] 
0E28                          L$144:
0E28    8B 46 0E                  MOV         AX,word ptr 0xe[BP] 
0E2B    01 F8                     ADD         AX,DI 
0E2D    3B 47 08                  CMP         AX,word ptr 0x8[BX] 
0E30    7E 08                     JLE         L$145 
0E32    8B 47 08                  MOV         AX,word ptr 0x8[BX] 
0E35    29 F8                     SUB         AX,DI 
0E37    89 46 0E                  MOV         word ptr 0xe[BP],AX 
0E3A                          L$145:
0E3A    8B 46 10                  MOV         AX,word ptr 0x10[BP] 
0E3D    01 C8                     ADD         AX,CX 
0E3F    3B 47 0A                  CMP         AX,word ptr 0xa[BX] 
0E42    7E 08                     JLE         L$146 
0E44    8B 47 0A                  MOV         AX,word ptr 0xa[BX] 
0E47    29 C8                     SUB         AX,CX 
0E49    89 46 10                  MOV         word ptr 0x10[BP],AX 
0E4C                          L$146:
0E4C    83 7E 0E 00               CMP         word ptr 0xe[BP],0x0000 
0E50    7F 03                     JG          L$148 
0E52                          L$147:
0E52    E9 2C F7                  JMP         L$50 
0E55                          L$148:
0E55    83 7E 10 00               CMP         word ptr 0x10[BP],0x0000 
0E59    7E F7                     JLE         L$147 
0E5B                          L$149:
0E5B    83 7E 10 00               CMP         word ptr 0x10[BP],0x0000 
0E5F    74 F1                     JE          L$147 
0E61    89 CB                     MOV         BX,CX 
0E63    D1 E3                     SHL         BX,0x01 
0E65    D1 E3                     SHL         BX,0x01 
0E67    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0E6A    C5 44 0E                  LDS         AX,dword ptr 0xe[SI] 
0E6D    01 C3                     ADD         BX,AX 
0E6F    C7 46 FC 00 00            MOV         word ptr -0x4[BP],0x0000 
0E74    8B 07                     MOV         AX,word ptr [BX] 
0E76    01 F8                     ADD         AX,DI 
0E78    8B 5F 02                  MOV         BX,word ptr 0x2[BX] 
0E7B    13 5E FC                  ADC         BX,word ptr -0x4[BP] 
0E7E    89 5E FA                  MOV         word ptr -0x6[BP],BX 
0E81    8B 5E 0E                  MOV         BX,word ptr 0xe[BP] 
0E84    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
0E87    E8 00 00                  CALL        void far VESAInvertFast( VESAPtr, short unsigned ) 
0E8A    FF 4E 10                  DEC         word ptr 0x10[BP] 
0E8D    41                        INC         CX 
0E8E    EB CB                     JMP         L$149 

Routine Size: 161 bytes,    Routine Base: SurfVESA_TEXT + 0DEF

0E90                          void far DrawSurface_8BPP_VESA::DrawScrollWidgetPart( char unsigned far *, int, int ):
0E90    56                        PUSH        SI 
0E91    55                        PUSH        BP 
0E92    89 E5                     MOV         BP,SP 
0E94    89 C6                     MOV         SI,AX 
0E96    8E DA                     MOV         DS,DX 
0E98    89 D8                     MOV         AX,BX 
0E9A    83 7E 0A 00               CMP         word ptr 0xa[BP],0x0000 
0E9E    7C 3A                     JL          L$150 
0EA0    8B 56 0A                  MOV         DX,word ptr 0xa[BP] 
0EA3    3B 54 06                  CMP         DX,word ptr 0x6[SI] 
0EA6    7D 32                     JGE         L$150 
0EA8    83 7E 08 00               CMP         word ptr 0x8[BP],0x0000 
0EAC    7C 2C                     JL          L$150 
0EAE    8B 56 08                  MOV         DX,word ptr 0x8[BP] 
0EB1    83 C2 10                  ADD         DX,0x0010 
0EB4    3B 54 04                  CMP         DX,word ptr 0x4[SI] 
0EB7    7F 21                     JG          L$150 
0EB9    BA 10 00                  MOV         DX,0x0010 
0EBC    52                        PUSH        DX 
0EBD    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
0EC0    D1 E3                     SHL         BX,0x01 
0EC2    D1 E3                     SHL         BX,0x01 
0EC4    C5 54 0E                  LDS         DX,dword ptr 0xe[SI] 
0EC7    01 D3                     ADD         BX,DX 
0EC9    31 D2                     XOR         DX,DX 
0ECB    8B 37                     MOV         SI,word ptr [BX] 
0ECD    03 76 08                  ADD         SI,word ptr 0x8[BP] 
0ED0    13 57 02                  ADC         DX,word ptr 0x2[BX] 
0ED3    89 C3                     MOV         BX,AX 
0ED5    89 F0                     MOV         AX,SI 
0ED7    E8 00 00                  CALL        void far VESAMemcpyToFast( VESAPtr, char unsigned const far *, short unsigned ) 
0EDA                          L$150:
0EDA    5D                        POP         BP 
0EDB                          L$151:
0EDB    5E                        POP         SI 
0EDC    CA 04 00                  RETF        0x0004 

Routine Size: 79 bytes,    Routine Base: SurfVESA_TEXT + 0E90

0EDF                          void far DrawSurface_8BPP_VESA::VerticalScrollBar( DrawContext far &, int, int, int, int, int ):
0EDF    56                        PUSH        SI 
0EE0    57                        PUSH        DI 
0EE1    55                        PUSH        BP 
0EE2    89 E5                     MOV         BP,SP 
0EE4    83 EC 0C                  SUB         SP,0x000c 
0EE7    89 C6                     MOV         SI,AX 
0EE9    89 D7                     MOV         DI,DX 
0EEB    8E D9                     MOV         DS,CX 
0EED    8B 56 0E                  MOV         DX,word ptr 0xe[BP] 
0EF0    8B 46 12                  MOV         AX,word ptr 0x12[BP] 
0EF3    8B 4F 0C                  MOV         CX,word ptr 0xc[BX] 
0EF6    01 4E 0A                  ADD         word ptr 0xa[BP],CX 
0EF9    8B 5F 0E                  MOV         BX,word ptr 0xe[BX] 
0EFC    01 5E 0C                  ADD         word ptr 0xc[BP],BX 
0EFF    85 D2                     TEST        DX,DX 
0F01    7F 03                     JG          L$152 
0F03    E9 32 F7                  JMP         L$56 
0F06                          L$152:
0F06    3D 0B 00                  CMP         AX,0x000b 
0F09    7D 03                     JGE         L$153 
0F0B    B8 0B 00                  MOV         AX,0x000b 
0F0E                          L$153:
0F0E    39 D0                     CMP         AX,DX 
0F10    7E 02                     JLE         L$154 
0F12    89 D0                     MOV         AX,DX 
0F14                          L$154:
0F14    83 7E 10 00               CMP         word ptr 0x10[BP],0x0000 
0F18    7D 05                     JGE         L$155 
0F1A    C7 46 10 00 00            MOV         word ptr 0x10[BP],0x0000 
0F1F                          L$155:
0F1F    89 D3                     MOV         BX,DX 
0F21    29 C3                     SUB         BX,AX 
0F23    3B 5E 10                  CMP         BX,word ptr 0x10[BP] 
0F26    7D 03                     JGE         L$156 
0F28    89 5E 10                  MOV         word ptr 0x10[BP],BX 
0F2B                          L$156:
0F2B    89 C3                     MOV         BX,AX 
0F2D    83 EB 0B                  SUB         BX,0x000b 
0F30    89 D9                     MOV         CX,BX 
0F32    D1 F9                     SAR         CX,0x01 
0F34    89 4E FE                  MOV         word ptr -0x2[BP],CX 
0F37    29 CB                     SUB         BX,CX 
0F39    89 5E F8                  MOV         word ptr -0x8[BP],BX 
0F3C    2B 56 10                  SUB         DX,word ptr 0x10[BP] 
0F3F    29 C2                     SUB         DX,AX 
0F41    89 56 FA                  MOV         word ptr -0x6[BP],DX 
0F44                          L$157:
0F44    FF 4E 10                  DEC         word ptr 0x10[BP] 
0F47    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
0F4A    40                        INC         AX 
0F4B    89 46 FC                  MOV         word ptr -0x4[BP],AX 
0F4E    83 7E 10 FF               CMP         word ptr 0x10[BP],0xffff 
0F52    74 18                     JE          L$158 
0F54    FF 76 0C                  PUSH        word ptr 0xc[BP] 
0F57    FF 76 0A                  PUSH        word ptr 0xa[BP] 
0F5A    89 46 0C                  MOV         word ptr 0xc[BP],AX 
0F5D    BB 00 00                  MOV         BX,offset char unsigned far inner[] 
0F60    8C D1                     MOV         CX,SS 
0F62    89 F0                     MOV         AX,SI 
0F64    89 FA                     MOV         DX,DI 
0F66    0E                        PUSH        CS 
0F67    E8 00 00                  CALL        void far DrawSurface_8BPP_VESA::DrawScrollWidgetPart( char unsigned far *, int, int ) 
0F6A    EB D8                     JMP         L$157 
0F6C                          L$158:
0F6C    FF 76 0C                  PUSH        word ptr 0xc[BP] 
0F6F    FF 76 0A                  PUSH        word ptr 0xa[BP] 
0F72    BB 00 00                  MOV         BX,offset char unsigned far inner[] 
0F75    8C D1                     MOV         CX,SS 
0F77    89 F0                     MOV         AX,SI 
0F79    89 FA                     MOV         DX,DI 
0F7B    0E                        PUSH        CS 
0F7C    E8 00 00                  CALL        void far DrawSurface_8BPP_VESA::DrawScrollWidgetPart( char unsigned far *, int, int ) 
0F7F    FF 76 FC                  PUSH        word ptr -0x4[BP] 
0F82    FF 76 0A                  PUSH        word ptr 0xa[BP] 
0F85    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
0F88    40                        INC         AX 
0F89    89 46 0C                  MOV         word ptr 0xc[BP],AX 
0F8C    BB 00 00                  MOV         BX,offset char unsigned far widgetEdge[] 
0F8F                          L$159:
0F8F    8C D1                     MOV         CX,SS 
0F91    89 F0                     MOV         AX,SI 
0F93    89 FA                     MOV         DX,DI 
0F95    0E                        PUSH        CS 
0F96    E8 00 00                  CALL        void far DrawSurface_8BPP_VESA::DrawScrollWidgetPart( char unsigned far *, int, int ) 
0F99    FF 4E FE                  DEC         word ptr -0x2[BP] 
0F9C    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
0F9F    40                        INC         AX 
0FA0    89 46 F6                  MOV         word ptr -0xa[BP],AX 
0FA3    83 7E FE FF               CMP         word ptr -0x2[BP],0xffff 
0FA7    74 0E                     JE          L$160 
0FA9    FF 76 0C                  PUSH        word ptr 0xc[BP] 
0FAC    FF 76 0A                  PUSH        word ptr 0xa[BP] 
0FAF    89 46 0C                  MOV         word ptr 0xc[BP],AX 
0FB2    BB 00 00                  MOV         BX,offset char unsigned far widgetInner[] 
0FB5    EB D8                     JMP         L$159 
0FB7                          L$160:
0FB7    FF 76 0C                  PUSH        word ptr 0xc[BP] 
0FBA    FF 76 0A                  PUSH        word ptr 0xa[BP] 
0FBD    BB 00 00                  MOV         BX,offset char unsigned far widgetInner[] 
0FC0    8C D1                     MOV         CX,SS 
0FC2    89 F0                     MOV         AX,SI 
0FC4    89 FA                     MOV         DX,DI 
0FC6    0E                        PUSH        CS 
0FC7    E8 00 00                  CALL        void far DrawSurface_8BPP_VESA::DrawScrollWidgetPart( char unsigned far *, int, int ) 
0FCA    FF 76 F6                  PUSH        word ptr -0xa[BP] 
0FCD    FF 76 0A                  PUSH        word ptr 0xa[BP] 
0FD0    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
0FD3    40                        INC         AX 
0FD4    89 46 0C                  MOV         word ptr 0xc[BP],AX 
0FD7    BB 00 00                  MOV         BX,offset char unsigned far grab[] 
0FDA    8C D1                     MOV         CX,SS 
0FDC    89 F0                     MOV         AX,SI 
0FDE    89 FA                     MOV         DX,DI 
0FE0    0E                        PUSH        CS 
0FE1    E8 00 00                  CALL        void far DrawSurface_8BPP_VESA::DrawScrollWidgetPart( char unsigned far *, int, int ) 
0FE4    FF 76 0C                  PUSH        word ptr 0xc[BP] 
0FE7    FF 76 0A                  PUSH        word ptr 0xa[BP] 
0FEA    FF 46 0C                  INC         word ptr 0xc[BP] 
0FED    BB 00 00                  MOV         BX,offset char unsigned far widgetInner[] 
0FF0    8C D1                     MOV         CX,SS 
0FF2    89 F0                     MOV         AX,SI 
0FF4    89 FA                     MOV         DX,DI 
0FF6    0E                        PUSH        CS 
0FF7    E8 00 00                  CALL        void far DrawSurface_8BPP_VESA::DrawScrollWidgetPart( char unsigned far *, int, int ) 
0FFA    FF 76 0C                  PUSH        word ptr 0xc[BP] 
0FFD    FF 76 0A                  PUSH        word ptr 0xa[BP] 
1000    FF 46 0C                  INC         word ptr 0xc[BP] 
1003    BB 00 00                  MOV         BX,offset char unsigned far grab[] 
1006    8C D1                     MOV         CX,SS 
1008    89 F0                     MOV         AX,SI 
100A    89 FA                     MOV         DX,DI 
100C    0E                        PUSH        CS 
100D    E8 00 00                  CALL        void far DrawSurface_8BPP_VESA::DrawScrollWidgetPart( char unsigned far *, int, int ) 
1010    FF 76 0C                  PUSH        word ptr 0xc[BP] 
1013    FF 76 0A                  PUSH        word ptr 0xa[BP] 
1016    FF 46 0C                  INC         word ptr 0xc[BP] 
1019    BB 00 00                  MOV         BX,offset char unsigned far widgetInner[] 
101C    8C D1                     MOV         CX,SS 
101E    89 F0                     MOV         AX,SI 
1020    89 FA                     MOV         DX,DI 
1022    0E                        PUSH        CS 
1023    E8 00 00                  CALL        void far DrawSurface_8BPP_VESA::DrawScrollWidgetPart( char unsigned far *, int, int ) 
1026    FF 76 0C                  PUSH        word ptr 0xc[BP] 
1029    FF 76 0A                  PUSH        word ptr 0xa[BP] 
102C    FF 46 0C                  INC         word ptr 0xc[BP] 
102F    BB 00 00                  MOV         BX,offset char unsigned far grab[] 
1032    8C D1                     MOV         CX,SS 
1034    89 F0                     MOV         AX,SI 
1036    89 FA                     MOV         DX,DI 
1038    0E                        PUSH        CS 
1039    E8 00 00                  CALL        void far DrawSurface_8BPP_VESA::DrawScrollWidgetPart( char unsigned far *, int, int ) 
103C    FF 76 0C                  PUSH        word ptr 0xc[BP] 
103F    FF 76 0A                  PUSH        word ptr 0xa[BP] 
1042    FF 46 0C                  INC         word ptr 0xc[BP] 
1045                          L$161:
1045    BB 00 00                  MOV         BX,offset char unsigned far widgetInner[] 
1048    8C D1                     MOV         CX,SS 
104A    89 F0                     MOV         AX,SI 
104C    89 FA                     MOV         DX,DI 
104E    0E                        PUSH        CS 
104F    E8 00 00                  CALL        void far DrawSurface_8BPP_VESA::DrawScrollWidgetPart( char unsigned far *, int, int ) 
1052    FF 4E F8                  DEC         word ptr -0x8[BP] 
1055    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
1058    40                        INC         AX 
1059    89 46 F4                  MOV         word ptr -0xc[BP],AX 
105C    83 7E F8 FF               CMP         word ptr -0x8[BP],0xffff 
1060    74 0B                     JE          L$162 
1062    FF 76 0C                  PUSH        word ptr 0xc[BP] 
1065    FF 76 0A                  PUSH        word ptr 0xa[BP] 
1068    89 46 0C                  MOV         word ptr 0xc[BP],AX 
106B    EB D8                     JMP         L$161 
106D                          L$162:
106D    FF 76 0C                  PUSH        word ptr 0xc[BP] 
1070    FF 76 0A                  PUSH        word ptr 0xa[BP] 
1073    BB 00 00                  MOV         BX,offset char unsigned far widgetEdge[] 
1076    8C D1                     MOV         CX,SS 
1078    89 F0                     MOV         AX,SI 
107A    89 FA                     MOV         DX,DI 
107C    0E                        PUSH        CS 
107D    E8 00 00                  CALL        void far DrawSurface_8BPP_VESA::DrawScrollWidgetPart( char unsigned far *, int, int ) 
1080    FF 76 F4                  PUSH        word ptr -0xc[BP] 
1083    FF 76 0A                  PUSH        word ptr 0xa[BP] 
1086    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
1089    40                        INC         AX 
108A    89 46 0C                  MOV         word ptr 0xc[BP],AX 
108D                          L$163:
108D    BB 00 00                  MOV         BX,offset char unsigned far inner[] 
1090    8C D1                     MOV         CX,SS 
1092    89 F0                     MOV         AX,SI 
1094    89 FA                     MOV         DX,DI 
1096    0E                        PUSH        CS 
1097    E8 00 00                  CALL        void far DrawSurface_8BPP_VESA::DrawScrollWidgetPart( char unsigned far *, int, int ) 
109A    FF 4E FA                  DEC         word ptr -0x6[BP] 
109D    83 7E FA FF               CMP         word ptr -0x6[BP],0xffff 
10A1    75 03                     JNE         L$164 
10A3    E9 92 F5                  JMP         L$56 
10A6                          L$164:
10A6    FF 76 0C                  PUSH        word ptr 0xc[BP] 
10A9    FF 76 0A                  PUSH        word ptr 0xa[BP] 
10AC    FF 46 0C                  INC         word ptr 0xc[BP] 
10AF    EB DC                     JMP         L$163 

Routine Size: 466 bytes,    Routine Base: SurfVESA_TEXT + 0EDF

10B1                          void far DrawSurface_8BPP_VESA::Clear():
10B1    53                        PUSH        BX 
10B2    51                        PUSH        CX 
10B3    56                        PUSH        SI 
10B4    57                        PUSH        DI 
10B5    55                        PUSH        BP 
10B6    89 E5                     MOV         BP,SP 
10B8    83 EC 08                  SUB         SP,0x0008 
10BB    89 C6                     MOV         SI,AX 
10BD    89 56 FC                  MOV         word ptr -0x4[BP],DX 
10C0    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
10C5    8A 47 08                  MOV         AL,byte ptr 0x8[BX] 
10C8    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
10CB    31 FF                     XOR         DI,DI 
10CD    EB 2C                     JMP         L$166 
10CF                          L$165:
10CF    8B 44 04                  MOV         AX,word ptr 0x4[SI] 
10D2    89 46 F8                  MOV         word ptr -0x8[BP],AX 
10D5    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
10D8    30 E4                     XOR         AH,AH 
10DA    89 FB                     MOV         BX,DI 
10DC    D1 E3                     SHL         BX,0x01 
10DE    D1 E3                     SHL         BX,0x01 
10E0    C5 54 0E                  LDS         DX,dword ptr 0xe[SI] 
10E3    01 D3                     ADD         BX,DX 
10E5    8B 17                     MOV         DX,word ptr [BX] 
10E7    8B 5F 02                  MOV         BX,word ptr 0x2[BX] 
10EA    89 5E FA                  MOV         word ptr -0x6[BP],BX 
10ED    8B 4E F8                  MOV         CX,word ptr -0x8[BP] 
10F0    89 C3                     MOV         BX,AX 
10F2    89 D0                     MOV         AX,DX 
10F4    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
10F7    E8 00 00                  CALL        void far VESAMemsetFast( VESAPtr, char unsigned, short unsigned ) 
10FA    47                        INC         DI 
10FB                          L$166:
10FB    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
10FE    3B 7C 06                  CMP         DI,word ptr 0x6[SI] 
1101    7C CC                     JL          L$165 
1103                          L$167:
1103    89 EC                     MOV         SP,BP 
1105    5D                        POP         BP 
1106    5F                        POP         DI 
1107    5E                        POP         SI 
1108    59                        POP         CX 
1109    5B                        POP         BX 
110A    CB                        RETF        

Routine Size: 90 bytes,    Routine Base: SurfVESA_TEXT + 10B1

110B                          void far DrawSurface_8BPP_VESA::ScrollScreen( int, int, int, int ):
110B    56                        PUSH        SI 
110C    57                        PUSH        DI 
110D    55                        PUSH        BP 
110E    89 E5                     MOV         BP,SP 
1110    83 EC 12                  SUB         SP,0x0012 
1113    89 C6                     MOV         SI,AX 
1115    89 56 FE                  MOV         word ptr -0x2[BP],DX 
1118    89 5E FC                  MOV         word ptr -0x4[BP],BX 
111B    89 4E FA                  MOV         word ptr -0x6[BP],CX 
111E    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
1121    85 C0                     TEST        AX,AX 
1123    7E 5F                     JLE         L$170 
1125    89 DF                     MOV         DI,BX 
1127    EB 54                     JMP         L$169 
1129                          L$168:
1129    8B 5E 0C                  MOV         BX,word ptr 0xc[BP] 
112C    01 FB                     ADD         BX,DI 
112E    D1 E3                     SHL         BX,0x01 
1130    D1 E3                     SHL         BX,0x01 
1132    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1135    C5 44 0E                  LDS         AX,dword ptr 0xe[SI] 
1138    01 C3                     ADD         BX,AX 
113A    8B 0F                     MOV         CX,word ptr [BX] 
113C    89 4E F0                  MOV         word ptr -0x10[BP],CX 
113F    8B 4F 02                  MOV         CX,word ptr 0x2[BX] 
1142    89 FB                     MOV         BX,DI 
1144    D1 E3                     SHL         BX,0x01 
1146    D1 E3                     SHL         BX,0x01 
1148    01 C3                     ADD         BX,AX 
114A    8B 07                     MOV         AX,word ptr [BX] 
114C    89 46 F8                  MOV         word ptr -0x8[BP],AX 
114F    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
1152    89 46 EE                  MOV         word ptr -0x12[BP],AX 
1155    FF 76 0A                  PUSH        word ptr 0xa[BP] 
1158    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
115B    8B 44 12                  MOV         AX,word ptr 0x12[SI] 
115E    8B 54 14                  MOV         DX,word ptr 0x14[SI] 
1161    8B 5E F0                  MOV         BX,word ptr -0x10[BP] 
1164    E8 00 00                  CALL        void far VESAMemcpyFromFast( char unsigned far *, VESAPtr, short unsigned ) 
1167    FF 76 0A                  PUSH        word ptr 0xa[BP] 
116A    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
116D    8B 5C 12                  MOV         BX,word ptr 0x12[SI] 
1170    8B 4C 14                  MOV         CX,word ptr 0x14[SI] 
1173    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
1176    8B 56 EE                  MOV         DX,word ptr -0x12[BP] 
1179    E8 00 00                  CALL        void far VESAMemcpyToFast( VESAPtr, char unsigned const far *, short unsigned ) 
117C    47                        INC         DI 
117D                          L$169:
117D    3B 7E FA                  CMP         DI,word ptr -0x6[BP] 
1180    7C A7                     JL          L$168 
1182    EB 5F                     JMP         L$173 
1184                          L$170:
1184    7D 5D                     JGE         L$173 
1186    89 CF                     MOV         DI,CX 
1188    EB 53                     JMP         L$172 
118A                          L$171:
118A    8B 5E 0C                  MOV         BX,word ptr 0xc[BP] 
118D    01 FB                     ADD         BX,DI 
118F    D1 E3                     SHL         BX,0x01 
1191    D1 E3                     SHL         BX,0x01 
1193    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1196    C5 44 0E                  LDS         AX,dword ptr 0xe[SI] 
1199    01 C3                     ADD         BX,AX 
119B    8B 0F                     MOV         CX,word ptr [BX] 
119D    89 4E F2                  MOV         word ptr -0xe[BP],CX 
11A0    8B 4F 02                  MOV         CX,word ptr 0x2[BX] 
11A3    89 FB                     MOV         BX,DI 
11A5    D1 E3                     SHL         BX,0x01 
11A7    D1 E3                     SHL         BX,0x01 
11A9    01 C3                     ADD         BX,AX 
11AB    8B 07                     MOV         AX,word ptr [BX] 
11AD    89 46 F4                  MOV         word ptr -0xc[BP],AX 
11B0    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
11B3    89 46 F6                  MOV         word ptr -0xa[BP],AX 
11B6    FF 76 0A                  PUSH        word ptr 0xa[BP] 
11B9    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
11BC    8B 44 12                  MOV         AX,word ptr 0x12[SI] 
11BF    8B 54 14                  MOV         DX,word ptr 0x14[SI] 
11C2    8B 5E F2                  MOV         BX,word ptr -0xe[BP] 
11C5    E8 00 00                  CALL        void far VESAMemcpyFromFast( char unsigned far *, VESAPtr, short unsigned ) 
11C8    FF 76 0A                  PUSH        word ptr 0xa[BP] 
11CB    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
11CE    8B 5C 12                  MOV         BX,word ptr 0x12[SI] 
11D1    8B 4C 14                  MOV         CX,word ptr 0x14[SI] 
11D4    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
11D7    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
11DA    E8 00 00                  CALL        void far VESAMemcpyToFast( VESAPtr, char unsigned const far *, short unsigned ) 
11DD                          L$172:
11DD    4F                        DEC         DI 
11DE    3B 7E FC                  CMP         DI,word ptr -0x4[BP] 
11E1    7D A7                     JGE         L$171 
11E3                          L$173:
11E3    89 EC                     MOV         SP,BP 
11E5    5D                        POP         BP 
11E6    5F                        POP         DI 
11E7    E9 F1 FC                  JMP         L$151 

Routine Size: 223 bytes,    Routine Base: SurfVESA_TEXT + 110B

11EA                          void far DrawSurface_8BPP_VESA::DrawCursor( MouseCursorData far *, int, int ):
11EA    56                        PUSH        SI 
11EB    57                        PUSH        DI 
11EC    55                        PUSH        BP 
11ED    89 E5                     MOV         BP,SP 
11EF    83 EC 22                  SUB         SP,0x0022 
11F2    50                        PUSH        AX 
11F3    52                        PUSH        DX 
11F4    89 DE                     MOV         SI,BX 
11F6    89 4E EE                  MOV         word ptr -0x12[BP],CX 
11F9    8E DA                     MOV         DS,DX 
11FB    89 C3                     MOV         BX,AX 
11FD    8B 5F 0A                  MOV         BX,word ptr 0xa[BX] 
1200    89 C7                     MOV         DI,AX 
1202    8E 5D 0C                  MOV         DS,word ptr 0xc[DI] 
1205    FF 5F 28                  CALL        dword ptr 0x28[BX] 
1208    8E D9                     MOV         DS,CX 
120A    8B 44 40                  MOV         AX,word ptr 0x40[SI] 
120D    29 46 0A                  SUB         word ptr 0xa[BP],AX 
1210    8B 44 42                  MOV         AX,word ptr 0x42[SI] 
1213    29 46 0C                  SUB         word ptr 0xc[BP],AX 
1216    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
1219    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
121C    89 FB                     MOV         BX,DI 
121E    89 87 16 01               MOV         word ptr 0x116[BX],AX 
1222    85 C0                     TEST        AX,AX 
1224    7D 06                     JGE         L$174 
1226    C7 87 16 01 00 00         MOV         word ptr 0x116[BX],0x0000 
122C                          L$174:
122C    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
122F    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
1232    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
1235    2D 10 00                  SUB         AX,0x0010 
1238    3B 87 16 01               CMP         AX,word ptr 0x116[BX] 
123C    7D 04                     JGE         L$175 
123E    89 87 16 01               MOV         word ptr 0x116[BX],AX 
1242                          L$175:
1242    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
1245    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
1248    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
124B    89 87 18 01               MOV         word ptr 0x118[BX],AX 
124F    85 C0                     TEST        AX,AX 
1251    7D 06                     JGE         L$176 
1253    C7 87 18 01 00 00         MOV         word ptr 0x118[BX],0x0000 
1259                          L$176:
1259    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
125C    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
125F    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
1262    2D 10 00                  SUB         AX,0x0010 
1265    3B 87 18 01               CMP         AX,word ptr 0x118[BX] 
1269    7D 04                     JGE         L$177 
126B    89 87 18 01               MOV         word ptr 0x118[BX],AX 
126F                          L$177:
126F    8B 46 DA                  MOV         AX,word ptr -0x26[BP] 
1272    89 46 DE                  MOV         word ptr -0x22[BP],AX 
1275    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
1278    83 C3 16                  ADD         BX,0x0016 
127B    89 5E EC                  MOV         word ptr -0x14[BP],BX 
127E    C7 46 F2 00 00            MOV         word ptr -0xe[BP],0x0000 
1283    8B 7E DC                  MOV         DI,word ptr -0x24[BP] 
1286                          L$178:
1286    B8 10 00                  MOV         AX,0x0010 
1289    50                        PUSH        AX 
128A    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
128D    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
1290    8B 87 18 01               MOV         AX,word ptr 0x118[BX] 
1294    03 46 F2                  ADD         AX,word ptr -0xe[BP] 
1297    D1 E0                     SHL         AX,0x01 
1299    D1 E0                     SHL         AX,0x01 
129B    8B 5F 0E                  MOV         BX,word ptr 0xe[BX] 
129E    8E 5D 10                  MOV         DS,word ptr 0x10[DI] 
12A1    01 C3                     ADD         BX,AX 
12A3    8E 46 DA                  MOV         ES,word ptr -0x26[BP] 
12A6    26 8B 85 16 01            MOV         AX,word ptr ES:0x116[DI] 
12AB    31 C9                     XOR         CX,CX 
12AD    03 07                     ADD         AX,word ptr [BX] 
12AF    13 4F 02                  ADC         CX,word ptr 0x2[BX] 
12B2    89 C3                     MOV         BX,AX 
12B4    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
12B7    8B 56 DE                  MOV         DX,word ptr -0x22[BP] 
12BA    E8 00 00                  CALL        void far VESAMemcpyFromFast( char unsigned far *, VESAPtr, short unsigned ) 
12BD    83 46 EC 10               ADD         word ptr -0x14[BP],0x0010 
12C1    FF 46 F2                  INC         word ptr -0xe[BP] 
12C4    83 7E F2 10               CMP         word ptr -0xe[BP],0x0010 
12C8    7C BC                     JL          L$178 
12CA    C7 46 EA 10 00            MOV         word ptr -0x16[BP],0x0010 
12CF    89 76 F0                  MOV         word ptr -0x10[BP],SI 
12D2    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
12D5    89 46 E2                  MOV         word ptr -0x1e[BP],AX 
12D8    C7 46 E6 00 00            MOV         word ptr -0x1a[BP],0x0000 
12DD    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
12E0    85 C0                     TEST        AX,AX 
12E2    7D 0B                     JGE         L$179 
12E4    89 46 E6                  MOV         word ptr -0x1a[BP],AX 
12E7    F7 5E E6                  NEG         word ptr -0x1a[BP] 
12EA    C7 46 0A 00 00            MOV         word ptr 0xa[BP],0x0000 
12EF                          L$179:
12EF    FF 4E EA                  DEC         word ptr -0x16[BP] 
12F2    83 7E EA FF               CMP         word ptr -0x16[BP],0xffff 
12F6    75 03                     JNE         L$181 
12F8                          L$180:
12F8    E9 E8 FE                  JMP         L$173 
12FB                          L$181:
12FB    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
12FE    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
1301    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
1304    3B 47 06                  CMP         AX,word ptr 0x6[BX] 
1307    7D EF                     JGE         L$180 
1309    85 C0                     TEST        AX,AX 
130B    7C 6D                     JL          L$183 
130D    89 C3                     MOV         BX,AX 
130F    D1 E3                     SHL         BX,0x01 
1311    D1 E3                     SHL         BX,0x01 
1313    8B 76 DC                  MOV         SI,word ptr -0x24[BP] 
1316    C5 44 0E                  LDS         AX,dword ptr 0xe[SI] 
1319    01 C3                     ADD         BX,AX 
131B    31 D2                     XOR         DX,DX 
131D    8B 07                     MOV         AX,word ptr [BX] 
131F    03 46 0A                  ADD         AX,word ptr 0xa[BP] 
1322    13 57 02                  ADC         DX,word ptr 0x2[BX] 
1325    89 46 F4                  MOV         word ptr -0xc[BP],AX 
1328    89 56 F6                  MOV         word ptr -0xa[BP],DX 
132B    C7 46 FC 00 80            MOV         word ptr -0x4[BP],0x8000 
1330    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
1333    8B 5E F0                  MOV         BX,word ptr -0x10[BP] 
1336    8B 1F                     MOV         BX,word ptr [BX] 
1338    89 5E E4                  MOV         word ptr -0x1c[BP],BX 
133B    8B 5E F0                  MOV         BX,word ptr -0x10[BP] 
133E    8B 5F 20                  MOV         BX,word ptr 0x20[BX] 
1341    89 5E E0                  MOV         word ptr -0x20[BP],BX 
1344    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
1347    89 5E FA                  MOV         word ptr -0x6[BP],BX 
134A    8B 5E E6                  MOV         BX,word ptr -0x1a[BP] 
134D    89 5E F8                  MOV         word ptr -0x8[BP],BX 
1350    3D F0 FF                  CMP         AX,0xfff0 
1353    77 64                     JA          L$190 
1355    36 3B 16 00 00            CMP         DX,word ptr SS:short unsigned far CurrentVESABank 
135A    74 0C                     JE          L$182 
135C    36 89 16 00 00            MOV         word ptr SS:short unsigned far CurrentVESABank,DX 
1361    33 DB                     XOR         BX,BX 
1363    B8 05 4F                  MOV         AX,0x4f05 
1366    CD 10                     INT         0x10 
1368                          L$182:
1368    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
136B    B8 00 A0                  MOV         AX,0xa000 
136E    8E D8                     MOV         DS,AX 
1370    31 D2                     XOR         DX,DX 
1372    8E 46 DA                  MOV         ES,word ptr -0x26[BP] 
1375    8B 76 DC                  MOV         SI,word ptr -0x24[BP] 
1378    EB 0C                     JMP         L$185 
137A                          L$183:
137A    E9 B7 00                  JMP         L$198 
137D                          L$184:
137D    D1 6E FC                  SHR         word ptr -0x4[BP],0x01 
1380    42                        INC         DX 
1381    83 FA 10                  CMP         DX,0x0010 
1384    7D F4                     JGE         L$183 
1386                          L$185:
1386    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
1389    26 3B 44 04               CMP         AX,word ptr ES:0x4[SI] 
138D    7D EB                     JGE         L$183 
138F    83 7E F8 00               CMP         word ptr -0x8[BP],0x0000 
1393    74 05                     JE          L$186 
1395    FF 4E F8                  DEC         word ptr -0x8[BP] 
1398    EB E3                     JMP         L$184 
139A                          L$186:
139A    8B 46 E4                  MOV         AX,word ptr -0x1c[BP] 
139D    85 46 FC                  TEST        word ptr -0x4[BP],AX 
13A0    75 11                     JNE         L$189 
13A2    8B 46 E0                  MOV         AX,word ptr -0x20[BP] 
13A5    85 46 FC                  TEST        word ptr -0x4[BP],AX 
13A8    74 05                     JE          L$187 
13AA    B8 0F 00                  MOV         AX,0x000f 
13AD    EB 02                     JMP         L$188 
13AF                          L$187:
13AF    31 C0                     XOR         AX,AX 
13B1                          L$188:
13B1    88 07                     MOV         byte ptr [BX],AL 
13B3                          L$189:
13B3    FF 46 FA                  INC         word ptr -0x6[BP] 
13B6    43                        INC         BX 
13B7    EB C4                     JMP         L$184 
13B9                          L$190:
13B9    C7 46 E8 00 00            MOV         word ptr -0x18[BP],0x0000 
13BE    EB 5B                     JMP         L$197 
13C0                          L$191:
13C0    85 C0                     TEST        AX,AX 
13C2    7C 40                     JL          L$195 
13C4    8B 46 E4                  MOV         AX,word ptr -0x1c[BP] 
13C7    85 46 FC                  TEST        word ptr -0x4[BP],AX 
13CA    75 38                     JNE         L$195 
13CC    8B 46 E0                  MOV         AX,word ptr -0x20[BP] 
13CF    85 46 FC                  TEST        word ptr -0x4[BP],AX 
13D2    74 05                     JE          L$192 
13D4    B8 0F 00                  MOV         AX,0x000f 
13D7    EB 02                     JMP         L$193 
13D9                          L$192:
13D9    31 C0                     XOR         AX,AX 
13DB                          L$193:
13DB    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
13DE    36 A1 00 00               MOV         AX,word ptr SS:short unsigned far CurrentVESABank 
13E2    3B 46 F6                  CMP         AX,word ptr -0xa[BP] 
13E5    74 10                     JE          L$194 
13E7    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
13EA    36 A3 00 00               MOV         word ptr SS:short unsigned far CurrentVESABank,AX 
13EE    89 C2                     MOV         DX,AX 
13F0    33 DB                     XOR         BX,BX 
13F2    B8 05 4F                  MOV         AX,0x4f05 
13F5    CD 10                     INT         0x10 
13F7                          L$194:
13F7    B8 00 A0                  MOV         AX,0xa000 
13FA    8E D8                     MOV         DS,AX 
13FC    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
13FF    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
1402    88 07                     MOV         byte ptr [BX],AL 
1404                          L$195:
1404    FF 46 FA                  INC         word ptr -0x6[BP] 
1407    83 46 F4 01               ADD         word ptr -0xc[BP],0x0001 
140B    83 56 F6 00               ADC         word ptr -0xa[BP],0x0000 
140F                          L$196:
140F    D1 6E FC                  SHR         word ptr -0x4[BP],0x01 
1412    FF 46 E8                  INC         word ptr -0x18[BP] 
1415    83 7E E8 10               CMP         word ptr -0x18[BP],0x0010 
1419    7D 19                     JGE         L$198 
141B                          L$197:
141B    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
141E    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
1421    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
1424    3B 47 04                  CMP         AX,word ptr 0x4[BX] 
1427    7D 0B                     JGE         L$198 
1429    83 7E F8 00               CMP         word ptr -0x8[BP],0x0000 
142D    74 91                     JE          L$191 
142F    FF 4E F8                  DEC         word ptr -0x8[BP] 
1432    EB DB                     JMP         L$196 
1434                          L$198:
1434    83 46 F0 02               ADD         word ptr -0x10[BP],0x0002 
1438    FF 46 0C                  INC         word ptr 0xc[BP] 
143B    E9 B1 FE                  JMP         L$179 

Routine Size: 596 bytes,    Routine Base: SurfVESA_TEXT + 11EA

143E                          void far DrawSurface_8BPP_VESA::HideCursor():
143E    53                        PUSH        BX 
143F    51                        PUSH        CX 
1440    56                        PUSH        SI 
1441    57                        PUSH        DI 
1442    55                        PUSH        BP 
1443    89 E5                     MOV         BP,SP 
1445    83 EC 06                  SUB         SP,0x0006 
1448    89 C6                     MOV         SI,AX 
144A    89 56 FE                  MOV         word ptr -0x2[BP],DX 
144D    8E DA                     MOV         DS,DX 
144F    83 BC 16 01 00            CMP         word ptr 0x116[SI],0x0000 
1454    7D 03                     JGE         L$200 
1456                          L$199:
1456    E9 AA FC                  JMP         L$167 
1459                          L$200:
1459    89 56 FC                  MOV         word ptr -0x4[BP],DX 
145C    05 16 00                  ADD         AX,0x0016 
145F    89 46 FA                  MOV         word ptr -0x6[BP],AX 
1462    31 FF                     XOR         DI,DI 
1464                          L$201:
1464    B8 10 00                  MOV         AX,0x0010 
1467    50                        PUSH        AX 
1468    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
146B    8B 84 18 01               MOV         AX,word ptr 0x118[SI] 
146F    01 F8                     ADD         AX,DI 
1471    D1 E0                     SHL         AX,0x01 
1473    D1 E0                     SHL         AX,0x01 
1475    C5 5C 0E                  LDS         BX,dword ptr 0xe[SI] 
1478    01 C3                     ADD         BX,AX 
147A    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
147D    26 8B 84 16 01            MOV         AX,word ptr ES:0x116[SI] 
1482    31 D2                     XOR         DX,DX 
1484    03 07                     ADD         AX,word ptr [BX] 
1486    13 57 02                  ADC         DX,word ptr 0x2[BX] 
1489    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
148C    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
148F    E8 00 00                  CALL        void far VESAMemcpyToFast( VESAPtr, char unsigned const far *, short unsigned ) 
1492    83 46 FA 10               ADD         word ptr -0x6[BP],0x0010 
1496    47                        INC         DI 
1497    83 FF 10                  CMP         DI,0x0010 
149A    7C C8                     JL          L$201 
149C    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
149F    C7 84 16 01 FF FF         MOV         word ptr 0x116[SI],0xffff 
14A5    EB AF                     JMP         L$199 

Routine Size: 105 bytes,    Routine Base: SurfVESA_TEXT + 143E

No disassembly errors

List of external references

SYMBOL
-------
char unsigned far grab[]0FD8 1004 1030 
char unsigned far inner[]
			0F5E 0F73 108E 
char unsigned far widgetEdge[]
			0F8D 1074 
char unsigned far widgetInner[]
			0FB3 0FBE 0FEE 101A 1046 
memcpy_			01AC 027B 
memset_			00C3 
short unsigned far CurrentVESABank
			004C 0058 009A 00A6 0132 013E 0183 018F 020E 021A 0255 0261 02D7 02E3 0315 0321 054A 0556 083C 0843 097A 0986 0CFB 0D02 0D66 0D72 0DCE 0DDA 1358 135F 13E0 13EC 
VideoDriver far * far Platform::video
			10C3 
void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned )
			0AED 0B44 0B8E 0BE7 0C44 0C7F 
void far * far operator new []( int unsigned )
			03FA 040B 
void far DrawSurface_8BPP_VESA::DrawScrollWidgetPart( char unsigned far *, int, int )
			0F68 0F7D 0F97 0FC8 0FE2 0FF8 100E 1024 103A 1050 107E 1098 
void far VESAInvertFast( VESAPtr, short unsigned )
			0E88 
void far VESAMemcpyFromFast( char unsigned far *, VESAPtr, short unsigned )
			1165 11C6 12BB 
void far VESAMemcpyToFast( VESAPtr, char unsigned const far *, short unsigned )
			03B9 0B23 0ED8 117A 11DB 1490 
void far VESAMemcpyTransparent8Fast( VESAPtr, char unsigned const far *, short unsigned )
			0BC6 
void far VESAMemsetFast( VESAPtr, char unsigned, short unsigned )
			04BD 0630 10F8 

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 BYTE USE16 00000000 bytes

Segment: _DATA PARA USE16 00000048 bytes
0000                          short unsigned far CurrentVESABank:
0000    FF FF 00 00 00 00 00 00                         ........
0008                          char unsigned far widgetEdge[]:
0008    00 0F 0F 00 00 00 00 00 00 00 00 00 00 0F 0F 00 ................
0018                          char unsigned far inner[]:
0018    00 0F 0F 0F 0F 0F 0F 0F 0F 0F 0F 0F 0F 0F 0F 00 ................
0028                          char unsigned far widgetInner[]:
0028    00 0F 00 0F 0F 0F 0F 0F 0F 0F 0F 0F 0F 00 0F 00 ................
0038                          char unsigned far grab[]:
0038    00 0F 00 0F 00 00 00 00 00 00 00 00 0F 00 0F 00 ................

Segment: _BSS PARA USE16 00000010 bytes
0000                          char unsigned far edge[]:

BSS Size: 16 bytes

Segment: SurfVESA_DATA1 WORD USE16 00000000 bytes

File contains no line numbers.
Comdat: void far DrawSurface::ScrollScreen( int, int, int, int ) SEGMENT ANY 'SurfVESA_TEXT' 00000007 bytes
0000                          L$202:
0000                          void far DrawSurface::ScrollScreen( int, int, int, int ):
0000    55                        PUSH        BP 
0001    89 E5                     MOV         BP,SP 
0003    5D                        POP         BP 
0004    CA 04 00                  RETF        0x0004 

Routine Size: 7 bytes,    Routine Base: W?ScrollScreen$:DrawSurface$f(iiii)v + 0000

No disassembly errors

List of external references

SYMBOL
-------

File contains no line numbers.
Comdat: void far DrawSurface::DrawCursor( MouseCursorData far *, int, int ) SEGMENT ANY 'SurfVESA_TEXT' 00000007 bytes
0000                          L$203:
0000                          void far DrawSurface::DrawCursor( MouseCursorData far *, int, int ):
0000    55                        PUSH        BP 
0001    89 E5                     MOV         BP,SP 
0003    5D                        POP         BP 
0004    CA 04 00                  RETF        0x0004 

Routine Size: 7 bytes,    Routine Base: W?DrawCursor$:DrawSurface$f(pf$MouseCursorData$$ii)v + 0000

No disassembly errors

List of external references

SYMBOL
-------

File contains no line numbers.
Comdat: void far DrawSurface::HideCursor() SEGMENT ANY 'SurfVESA_TEXT' 00000001 bytes
0000                          L$204:
0000                          void far DrawSurface::HideCursor():
0000    CB                        RETF        

Routine Size: 1 bytes,    Routine Base: W?HideCursor$:DrawSurface$f()v + 0000

No disassembly errors

List of external references

SYMBOL
-------

Segment: SurfVESA_DATA2 BYTE USE16 000000A2 bytes
0000                          L$205:
0000    2E 2E 5C 2E 2E 5C 73 72 63 5C 44 4F 53 5C 53 75 ..\..\src\DOS\Su
0010    72 66 56 45 53 41 2E 63 70 70 00                rfVESA.cpp.
001B                          L$206:
001B    2E 2E 5C 2E 2E 5C 73 72 63 5C 44 4F 53 5C 53 75 ..\..\src\DOS\Su
002B    72 66 56 45 53 41 2E 63 70 70 00                rfVESA.cpp.
0036                          L$207:
0036    2E 2E 5C 2E 2E 5C 73 72 63 5C 44 4F 53 5C 53 75 ..\..\src\DOS\Su
0046    72 66 56 45 53 41 2E 63 70 70 00                rfVESA.cpp.
0051                          L$208:
0051    2E 2E 5C 2E 2E 5C 73 72 63 5C 44 4F 53 5C 53 75 ..\..\src\DOS\Su
0061    72 66 56 45 53 41 2E 63 70 70 00                rfVESA.cpp.
006C                          L$209:
006C    2E 2E 5C 2E 2E 5C 73 72 63 5C 44 4F 53 5C 53 75 ..\..\src\DOS\Su
007C    72 66 56 45 53 41 2E 63 70 70 00                rfVESA.cpp.
0087                          L$210:
0087    2E 2E 5C 2E 2E 5C 73 72 63 5C 44 4F 53 5C 53 75 ..\..\src\DOS\Su
0097    72 66 56 45 53 41 2E 63 70 70 00                rfVESA.cpp.

Comdat: void (far * const far __vftbl[])() SEGMENT ANY 'SurfVESA_DATA1' 00000030 bytes
0000                          void (far * const far __vftbl[])():
0000    00 00 00 00                                     ....
0004                          L$211:
0004    00 00 00 00                                     DD	void far DrawSurface::Clear()
0008    00 00 00 00                                     DD	void far DrawSurface::HLine( DrawContext far &, int, int, int, char unsigned )
000C    00 00 00 00                                     DD	void far DrawSurface::VLine( DrawContext far &, int, int, int, char unsigned )
0010    00 00 00 00                                     DD	void far DrawSurface::FillRect( DrawContext far &, int, int, int, int, char unsigned )
0014    00 00 00 00                                     DD	void far DrawSurface::InvertRect( DrawContext far &, int, int, int, int )
0018    00 00 00 00                                     DD	void far DrawSurface::DrawString( DrawContext far &, Font far *, char const far *, int, int, char unsigned, FontStyle::Type )
001C    00 00 00 00                                     DD	void far DrawSurface::BlitImage( DrawContext far &, Image far *, int, int )
0020    00 00 00 00                                     DD	void far DrawSurface::VerticalScrollBar( DrawContext far &, int, int, int, int, int )
0024    00 00 00 00                                     DD	L$202
0028    00 00 00 00                                     DD	L$203
002C    00 00 00 00                                     DD	L$204

Comdat: void (far * const far __vftbl[])() SEGMENT ANY 'SurfVESA_DATA1' 00000030 bytes
0000                          void (far * const far __vftbl[])():
0000    00 00 00 00                                     ....
0004                          L$212:
0004    00 00 00 00                                     DD	void far DrawSurface_8BPP_VESA::Clear()
0008    00 00 00 00                                     DD	void far DrawSurface_8BPP_VESA::HLine( DrawContext far &, int, int, int, char unsigned )
000C    00 00 00 00                                     DD	void far DrawSurface_8BPP_VESA::VLine( DrawContext far &, int, int, int, char unsigned )
0010    00 00 00 00                                     DD	void far DrawSurface_8BPP_VESA::FillRect( DrawContext far &, int, int, int, int, char unsigned )
0014    00 00 00 00                                     DD	void far DrawSurface_8BPP_VESA::InvertRect( DrawContext far &, int, int, int, int )
0018    00 00 00 00                                     DD	void far DrawSurface_8BPP_VESA::DrawString( DrawContext far &, Font far *, char const far *, int, int, char unsigned, FontStyle::Type )
001C    00 00 00 00                                     DD	void far DrawSurface_8BPP_VESA::BlitImage( DrawContext far &, Image far *, int, int )
0020    00 00 00 00                                     DD	void far DrawSurface_8BPP_VESA::VerticalScrollBar( DrawContext far &, int, int, int, int, int )
0024    00 00 00 00                                     DD	void far DrawSurface_8BPP_VESA::ScrollScreen( int, int, int, int )
0028    00 00 00 00                                     DD	void far DrawSurface_8BPP_VESA::DrawCursor( MouseCursorData far *, int, int )
002C    00 00 00 00                                     DD	void far DrawSurface_8BPP_VESA::HideCursor()

List of public symbols

SYMBOL			SECTION			OFFSET
--------------------------------------------------------
far DrawSurface_8BPP_VESA::DrawSurface_8BPP_VESA( int, int )
			SurfVESA_TEXT		000003BD
short unsigned far CurrentVESABank
			_DATA			00000000
void far DrawSurface_8BPP_VESA::BlitImage( DrawContext far &, Image far *, int, int )
			SurfVESA_TEXT		00000A0C
void far DrawSurface_8BPP_VESA::Clear()
			SurfVESA_TEXT		000010B1
void far DrawSurface_8BPP_VESA::DrawCursor( MouseCursorData far *, int, int )
			SurfVESA_TEXT		000011EA
void far DrawSurface_8BPP_VESA::DrawScrollWidgetPart( char unsigned far *, int, int )
			SurfVESA_TEXT		00000E90
void far DrawSurface_8BPP_VESA::DrawString( DrawContext far &, Font far *, char const far *, int, int, char unsigned, FontStyle::Type )
			SurfVESA_TEXT		00000640
void far DrawSurface_8BPP_VESA::FillRect( DrawContext far &, int, int, int, int, char unsigned )
			SurfVESA_TEXT		00000586
void far DrawSurface_8BPP_VESA::HideCursor()
			SurfVESA_TEXT		0000143E
void far DrawSurface_8BPP_VESA::HLine( DrawContext far &, int, int, int, char unsigned )
			SurfVESA_TEXT		0000045B
void far DrawSurface_8BPP_VESA::InvertRect( DrawContext far &, int, int, int, int )
			SurfVESA_TEXT		00000DEF
void far DrawSurface_8BPP_VESA::ScrollScreen( int, int, int, int )
			SurfVESA_TEXT		0000110B
void far DrawSurface_8BPP_VESA::VerticalScrollBar( DrawContext far &, int, int, int, int, int )
			SurfVESA_TEXT		00000EDF
void far DrawSurface_8BPP_VESA::VLine( DrawContext far &, int, int, int, char unsigned )
			SurfVESA_TEXT		000004C5
