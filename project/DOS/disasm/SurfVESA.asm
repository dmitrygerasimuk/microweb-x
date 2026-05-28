Module: F:\DOS\MICROWEB\dev\src\DOS\SurfVESA.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: SurfVESA_TEXT BYTE USE16 000014E6 bytes
0000                          void far VESAMemsetFast( VESAPtr, char unsigned, short unsigned ):
0000    56                        PUSH        SI 
0001    57                        PUSH        DI 
0002    55                        PUSH        BP 
0003    89 E5                     MOV         BP,SP 
0005    83 EC 18                  SUB         SP,0x0018 
0008    89 46 E8                  MOV         word ptr -0x18[BP],AX 
000B    89 56 EA                  MOV         word ptr -0x16[BP],DX 
000E    88 5E FC                  MOV         byte ptr -0x4[BP],BL 
0011    89 4E F8                  MOV         word ptr -0x8[BP],CX 
0014                          L$1:
0014    83 7E F8 00               CMP         word ptr -0x8[BP],0x0000 
0018    74 6C                     JE          L$6 
001A    31 C0                     XOR         AX,AX 
001C    31 D2                     XOR         DX,DX 
001E    2B 56 E8                  SUB         DX,word ptr -0x18[BP] 
0021    BB 01 00                  MOV         BX,0x0001 
0024    19 C3                     SBB         BX,AX 
0026    85 DB                     TEST        BX,BX 
0028    77 07                     JA          L$2 
002A    75 0A                     JNE         L$3 
002C    3B 56 F8                  CMP         DX,word ptr -0x8[BP] 
002F    72 05                     JB          L$3 
0031                          L$2:
0031    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
0034    EB 02                     JMP         L$4 
0036                          L$3:
0036    89 D0                     MOV         AX,DX 
0038                          L$4:
0038    89 46 F6                  MOV         word ptr -0xa[BP],AX 
003B    85 C0                     TEST        AX,AX 
003D    75 49                     JNE         L$7 
003F    8D 5E E8                  LEA         BX,-0x18[BP] 
0042    89 5E F4                  MOV         word ptr -0xc[BP],BX 
0045    8C 56 EC                  MOV         word ptr -0x14[BP],SS 
0048    8A 46 FC                  MOV         AL,byte ptr -0x4[BP] 
004B    88 46 FA                  MOV         byte ptr -0x6[BP],AL 
004E    36 A1 00 00               MOV         AX,word ptr SS:short unsigned far CurrentVESABank 
0052    3B 46 EA                  CMP         AX,word ptr -0x16[BP] 
0055    74 10                     JE          L$5 
0057    8B 46 EA                  MOV         AX,word ptr -0x16[BP] 
005A    36 A3 00 00               MOV         word ptr SS:short unsigned far CurrentVESABank,AX 
005E    89 C2                     MOV         DX,AX 
0060    33 DB                     XOR         BX,BX 
0062    B8 05 4F                  MOV         AX,0x4f05 
0065    CD 10                     INT         0x10 
0067                          L$5:
0067    8E 5E EC                  MOV         DS,word ptr -0x14[BP] 
006A    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
006D    8B 1F                     MOV         BX,word ptr [BX] 
006F    B8 00 A0                  MOV         AX,0xa000 
0072    8E D8                     MOV         DS,AX 
0074    8A 46 FA                  MOV         AL,byte ptr -0x6[BP] 
0077    88 07                     MOV         byte ptr [BX],AL 
0079    83 46 E8 01               ADD         word ptr -0x18[BP],0x0001 
007D    83 56 EA 00               ADC         word ptr -0x16[BP],0x0000 
0081    FF 4E F8                  DEC         word ptr -0x8[BP] 
0084    EB 8E                     JMP         L$1 
0086                          L$6:
0086    EB 6B                     JMP         L$11 
0088                          L$7:
0088    89 46 F0                  MOV         word ptr -0x10[BP],AX 
008B    8A 46 FC                  MOV         AL,byte ptr -0x4[BP] 
008E    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
0091    8D 5E E8                  LEA         BX,-0x18[BP] 
0094    89 5E F2                  MOV         word ptr -0xe[BP],BX 
0097    8C 56 EE                  MOV         word ptr -0x12[BP],SS 
009A    36 A1 00 00               MOV         AX,word ptr SS:short unsigned far CurrentVESABank 
009E    3B 46 EA                  CMP         AX,word ptr -0x16[BP] 
00A1    74 10                     JE          L$8 
00A3    8B 46 EA                  MOV         AX,word ptr -0x16[BP] 
00A6    36 A3 00 00               MOV         word ptr SS:short unsigned far CurrentVESABank,AX 
00AA    89 C2                     MOV         DX,AX 
00AC    33 DB                     XOR         BX,BX 
00AE    B8 05 4F                  MOV         AX,0x4f05 
00B1    CD 10                     INT         0x10 
00B3                          L$8:
00B3    8E 5E EE                  MOV         DS,word ptr -0x12[BP] 
00B6    8B 5E F2                  MOV         BX,word ptr -0xe[BP] 
00B9    8B 3F                     MOV         DI,word ptr [BX] 
00BB    8B 4E F0                  MOV         CX,word ptr -0x10[BP] 
00BE    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
00C1    BA 00 A0                  MOV         DX,0xa000 
00C4    8E C2                     MOV         ES,DX 
00C6    8A E0                     MOV         AH,AL 
00C8    F7 C7 01 00               TEST        DI,0x0001 
00CC    74 08                     JE          L$9 
00CE    85 C9                     TEST        CX,CX 
00D0    74 10                     JE          L$10 
00D2    AA                        STOSB       
00D3    49                        DEC         CX 
00D4    74 0C                     JE          L$10 
00D6                          L$9:
00D6    8B D9                     MOV         BX,CX 
00D8    D1 E9                     SHR         CX,0x01 
00DA    F3 AB                     REP STOSW   
00DC    F6 C3 01                  TEST        BL,0x01 
00DF    74 01                     JE          L$10 
00E1    AA                        STOSB       
00E2                          L$10:
00E2    31 C0                     XOR         AX,AX 
00E4    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
00E7    01 56 E8                  ADD         word ptr -0x18[BP],DX 
00EA    11 46 EA                  ADC         word ptr -0x16[BP],AX 
00ED    29 56 F8                  SUB         word ptr -0x8[BP],DX 
00F0    E9 21 FF                  JMP         L$1 
00F3                          L$11:
00F3    89 EC                     MOV         SP,BP 
00F5    5D                        POP         BP 
00F6    5F                        POP         DI 
00F7    5E                        POP         SI 
00F8    C3                        RET         
00F9                          void far VESAMemcpyToFast( VESAPtr, char unsigned const far *, short unsigned ):
00F9    56                        PUSH        SI 
00FA    57                        PUSH        DI 
00FB    55                        PUSH        BP 
00FC    89 E5                     MOV         BP,SP 
00FE    83 EC 1A                  SUB         SP,0x001a 
0101    89 46 E6                  MOV         word ptr -0x1a[BP],AX 
0104    89 56 E8                  MOV         word ptr -0x18[BP],DX 
0107    89 5E FC                  MOV         word ptr -0x4[BP],BX 
010A    89 4E F8                  MOV         word ptr -0x8[BP],CX 
010D                          L$12:
010D    83 7E 08 00               CMP         word ptr 0x8[BP],0x0000 
0111    74 1C                     JE          L$14 
0113    31 C0                     XOR         AX,AX 
0115    31 DB                     XOR         BX,BX 
0117    2B 5E E6                  SUB         BX,word ptr -0x1a[BP] 
011A    BA 01 00                  MOV         DX,0x0001 
011D    19 C2                     SBB         DX,AX 
011F    85 D2                     TEST        DX,DX 
0121    77 07                     JA          L$13 
0123    75 0D                     JNE         L$15 
0125    3B 5E 08                  CMP         BX,word ptr 0x8[BP] 
0128    72 08                     JB          L$15 
012A                          L$13:
012A    8B 46 08                  MOV         AX,word ptr 0x8[BP] 
012D    EB 05                     JMP         L$16 
012F                          L$14:
012F    E9 D1 00                  JMP         L$22 
0132                          L$15:
0132    89 D8                     MOV         AX,BX 
0134                          L$16:
0134    89 46 FA                  MOV         word ptr -0x6[BP],AX 
0137    85 C0                     TEST        AX,AX 
0139    75 4F                     JNE         L$18 
013B    8D 5E E6                  LEA         BX,-0x1a[BP] 
013E    89 5E EC                  MOV         word ptr -0x14[BP],BX 
0141    8C 56 F0                  MOV         word ptr -0x10[BP],SS 
0144    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
0147    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
014A    8A 07                     MOV         AL,byte ptr [BX] 
014C    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
014F    36 A1 00 00               MOV         AX,word ptr SS:short unsigned far CurrentVESABank 
0153    3B 46 E8                  CMP         AX,word ptr -0x18[BP] 
0156    74 10                     JE          L$17 
0158    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
015B    36 A3 00 00               MOV         word ptr SS:short unsigned far CurrentVESABank,AX 
015F    89 C2                     MOV         DX,AX 
0161    33 DB                     XOR         BX,BX 
0163    B8 05 4F                  MOV         AX,0x4f05 
0166    CD 10                     INT         0x10 
0168                          L$17:
0168    8E 5E F0                  MOV         DS,word ptr -0x10[BP] 
016B    8B 5E EC                  MOV         BX,word ptr -0x14[BP] 
016E    8B 1F                     MOV         BX,word ptr [BX] 
0170    B8 00 A0                  MOV         AX,0xa000 
0173    8E D8                     MOV         DS,AX 
0175    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
0178    88 07                     MOV         byte ptr [BX],AL 
017A    83 46 E6 01               ADD         word ptr -0x1a[BP],0x0001 
017E    83 56 E8 00               ADC         word ptr -0x18[BP],0x0000 
0182    FF 46 FC                  INC         word ptr -0x4[BP] 
0185    FF 4E 08                  DEC         word ptr 0x8[BP] 
0188    EB 83                     JMP         L$12 
018A                          L$18:
018A    89 46 EA                  MOV         word ptr -0x16[BP],AX 
018D    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
0190    89 5E F2                  MOV         word ptr -0xe[BP],BX 
0193    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
0196    89 46 F6                  MOV         word ptr -0xa[BP],AX 
0199    8D 5E E6                  LEA         BX,-0x1a[BP] 
019C    89 5E F4                  MOV         word ptr -0xc[BP],BX 
019F    8C 56 EE                  MOV         word ptr -0x12[BP],SS 
01A2    36 A1 00 00               MOV         AX,word ptr SS:short unsigned far CurrentVESABank 
01A6    3B 46 E8                  CMP         AX,word ptr -0x18[BP] 
01A9    74 10                     JE          L$19 
01AB    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
01AE    36 A3 00 00               MOV         word ptr SS:short unsigned far CurrentVESABank,AX 
01B2    89 C2                     MOV         DX,AX 
01B4    33 DB                     XOR         BX,BX 
01B6    B8 05 4F                  MOV         AX,0x4f05 
01B9    CD 10                     INT         0x10 
01BB                          L$19:
01BB    8E 5E EE                  MOV         DS,word ptr -0x12[BP] 
01BE    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
01C1    8B 3F                     MOV         DI,word ptr [BX] 
01C3    8B 4E EA                  MOV         CX,word ptr -0x16[BP] 
01C6    8B 76 F2                  MOV         SI,word ptr -0xe[BP] 
01C9    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
01CC    B8 00 A0                  MOV         AX,0xa000 
01CF    8E C0                     MOV         ES,AX 
01D1    1E                        PUSH        DS 
01D2    8E DA                     MOV         DS,DX 
01D4    F7 C7 01 00               TEST        DI,0x0001 
01D8    74 08                     JE          L$20 
01DA    85 C9                     TEST        CX,CX 
01DC    74 10                     JE          L$21 
01DE    A4                        MOVSB       
01DF    49                        DEC         CX 
01E0    74 0C                     JE          L$21 
01E2                          L$20:
01E2    8B D9                     MOV         BX,CX 
01E4    D1 E9                     SHR         CX,0x01 
01E6    F3 A5                     REP MOVSW   
01E8    F6 C3 01                  TEST        BL,0x01 
01EB    74 01                     JE          L$21 
01ED    A4                        MOVSB       
01EE                          L$21:
01EE    1F                        POP         DS 
01EF    31 C0                     XOR         AX,AX 
01F1    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
01F4    01 56 E6                  ADD         word ptr -0x1a[BP],DX 
01F7    11 46 E8                  ADC         word ptr -0x18[BP],AX 
01FA    01 56 FC                  ADD         word ptr -0x4[BP],DX 
01FD    29 56 08                  SUB         word ptr 0x8[BP],DX 
0200    E9 0A FF                  JMP         L$12 
0203                          L$22:
0203    89 EC                     MOV         SP,BP 
0205    5D                        POP         BP 
0206    5F                        POP         DI 
0207    5E                        POP         SI 
0208    C2 02 00                  RET         0x0002 
020B                          void far VESAMemcpyFromFast( char unsigned far *, VESAPtr, short unsigned ):
020B    56                        PUSH        SI 
020C    57                        PUSH        DI 
020D    55                        PUSH        BP 
020E    89 E5                     MOV         BP,SP 
0210    83 EC 0E                  SUB         SP,0x000e 
0213    50                        PUSH        AX 
0214    52                        PUSH        DX 
0215    89 5E F2                  MOV         word ptr -0xe[BP],BX 
0218    89 4E F4                  MOV         word ptr -0xc[BP],CX 
021B                          L$23:
021B    83 7E 08 00               CMP         word ptr 0x8[BP],0x0000 
021F    74 E2                     JE          L$22 
0221    31 DB                     XOR         BX,BX 
0223    31 C0                     XOR         AX,AX 
0225    2B 46 F2                  SUB         AX,word ptr -0xe[BP] 
0228    BA 01 00                  MOV         DX,0x0001 
022B    19 DA                     SBB         DX,BX 
022D    85 D2                     TEST        DX,DX 
022F    77 07                     JA          L$24 
0231    75 08                     JNE         L$25 
0233    3B 46 08                  CMP         AX,word ptr 0x8[BP] 
0236    72 03                     JB          L$25 
0238                          L$24:
0238    8B 46 08                  MOV         AX,word ptr 0x8[BP] 
023B                          L$25:
023B    89 46 FE                  MOV         word ptr -0x2[BP],AX 
023E    85 C0                     TEST        AX,AX 
0240    75 46                     JNE         L$27 
0242    8D 5E F2                  LEA         BX,-0xe[BP] 
0245    89 5E FA                  MOV         word ptr -0x6[BP],BX 
0248    8C 56 FC                  MOV         word ptr -0x4[BP],SS 
024B    36 A1 00 00               MOV         AX,word ptr SS:short unsigned far CurrentVESABank 
024F    3B 46 F4                  CMP         AX,word ptr -0xc[BP] 
0252    74 10                     JE          L$26 
0254    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
0257    36 A3 00 00               MOV         word ptr SS:short unsigned far CurrentVESABank,AX 
025B    89 C2                     MOV         DX,AX 
025D    33 DB                     XOR         BX,BX 
025F    B8 05 4F                  MOV         AX,0x4f05 
0262    CD 10                     INT         0x10 
0264                          L$26:
0264    C5 5E FA                  LDS         BX,dword ptr -0x6[BP] 
0267    8B 1F                     MOV         BX,word ptr [BX] 
0269    B8 00 A0                  MOV         AX,0xa000 
026C    8E D8                     MOV         DS,AX 
026E    8A 07                     MOV         AL,byte ptr [BX] 
0270    8E 5E EE                  MOV         DS,word ptr -0x12[BP] 
0273    8B 5E F0                  MOV         BX,word ptr -0x10[BP] 
0276    88 07                     MOV         byte ptr [BX],AL 
0278    83 46 F2 01               ADD         word ptr -0xe[BP],0x0001 
027C    83 56 F4 00               ADC         word ptr -0xc[BP],0x0000 
0280    FF 46 F0                  INC         word ptr -0x10[BP] 
0283    FF 4E 08                  DEC         word ptr 0x8[BP] 
0286    EB 93                     JMP         L$23 
0288                          L$27:
0288    50                        PUSH        AX 
0289    8D 5E F2                  LEA         BX,-0xe[BP] 
028C    89 5E F6                  MOV         word ptr -0xa[BP],BX 
028F    8C 56 F8                  MOV         word ptr -0x8[BP],SS 
0292    36 A1 00 00               MOV         AX,word ptr SS:short unsigned far CurrentVESABank 
0296    3B 46 F4                  CMP         AX,word ptr -0xc[BP] 
0299    74 10                     JE          L$28 
029B    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
029E    36 A3 00 00               MOV         word ptr SS:short unsigned far CurrentVESABank,AX 
02A2    89 C2                     MOV         DX,AX 
02A4    33 DB                     XOR         BX,BX 
02A6    B8 05 4F                  MOV         AX,0x4f05 
02A9    CD 10                     INT         0x10 
02AB                          L$28:
02AB    C5 5E F6                  LDS         BX,dword ptr -0xa[BP] 
02AE    8B 1F                     MOV         BX,word ptr [BX] 
02B0    B9 00 A0                  MOV         CX,0xa000 
02B3    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
02B6    8B 56 EE                  MOV         DX,word ptr -0x12[BP] 
02B9    9A 00 00 00 00            CALL        memcpy_ 
02BE    31 C0                     XOR         AX,AX 
02C0    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
02C3    01 56 F2                  ADD         word ptr -0xe[BP],DX 
02C6    11 46 F4                  ADC         word ptr -0xc[BP],AX 
02C9    01 56 F0                  ADD         word ptr -0x10[BP],DX 
02CC    29 56 08                  SUB         word ptr 0x8[BP],DX 
02CF    E9 49 FF                  JMP         L$23 
02D2                          void far VESAInvertFast( VESAPtr, short unsigned ):
02D2    51                        PUSH        CX 
02D3    56                        PUSH        SI 
02D4    57                        PUSH        DI 
02D5    55                        PUSH        BP 
02D6    89 E5                     MOV         BP,SP 
02D8    83 EC 10                  SUB         SP,0x0010 
02DB    89 46 F0                  MOV         word ptr -0x10[BP],AX 
02DE    89 56 F2                  MOV         word ptr -0xe[BP],DX 
02E1    89 5E FE                  MOV         word ptr -0x2[BP],BX 
02E4                          L$29:
02E4    83 7E FE 00               CMP         word ptr -0x2[BP],0x0000 
02E8    74 5D                     JE          L$33 
02EA    31 DB                     XOR         BX,BX 
02EC    31 C0                     XOR         AX,AX 
02EE    2B 46 F0                  SUB         AX,word ptr -0x10[BP] 
02F1    BA 01 00                  MOV         DX,0x0001 
02F4    19 DA                     SBB         DX,BX 
02F6    85 D2                     TEST        DX,DX 
02F8    77 07                     JA          L$30 
02FA    75 08                     JNE         L$31 
02FC    3B 46 FE                  CMP         AX,word ptr -0x2[BP] 
02FF    72 03                     JB          L$31 
0301                          L$30:
0301    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
0304                          L$31:
0304    89 46 FC                  MOV         word ptr -0x4[BP],AX 
0307    85 C0                     TEST        AX,AX 
0309    75 3E                     JNE         L$34 
030B    8D 5E F0                  LEA         BX,-0x10[BP] 
030E    89 5E F6                  MOV         word ptr -0xa[BP],BX 
0311    8C 56 F8                  MOV         word ptr -0x8[BP],SS 
0314    36 A1 00 00               MOV         AX,word ptr SS:short unsigned far CurrentVESABank 
0318    3B 46 F2                  CMP         AX,word ptr -0xe[BP] 
031B    74 10                     JE          L$32 
031D    8B 46 F2                  MOV         AX,word ptr -0xe[BP] 
0320    36 A3 00 00               MOV         word ptr SS:short unsigned far CurrentVESABank,AX 
0324    89 C2                     MOV         DX,AX 
0326    33 DB                     XOR         BX,BX 
0328    B8 05 4F                  MOV         AX,0x4f05 
032B    CD 10                     INT         0x10 
032D                          L$32:
032D    C5 5E F6                  LDS         BX,dword ptr -0xa[BP] 
0330    8B 1F                     MOV         BX,word ptr [BX] 
0332    B8 00 A0                  MOV         AX,0xa000 
0335    8E D8                     MOV         DS,AX 
0337    80 37 FF                  XOR         byte ptr [BX],0xff 
033A    83 46 F0 01               ADD         word ptr -0x10[BP],0x0001 
033E    83 56 F2 00               ADC         word ptr -0xe[BP],0x0000 
0342    FF 4E FE                  DEC         word ptr -0x2[BP] 
0345    EB 9D                     JMP         L$29 
0347                          L$33:
0347    EB 51                     JMP         L$38 
0349                          L$34:
0349    8D 5E F0                  LEA         BX,-0x10[BP] 
034C    89 5E FA                  MOV         word ptr -0x6[BP],BX 
034F    8C 56 F4                  MOV         word ptr -0xc[BP],SS 
0352    36 A1 00 00               MOV         AX,word ptr SS:short unsigned far CurrentVESABank 
0356    3B 46 F2                  CMP         AX,word ptr -0xe[BP] 
0359    74 10                     JE          L$35 
035B    8B 46 F2                  MOV         AX,word ptr -0xe[BP] 
035E    36 A3 00 00               MOV         word ptr SS:short unsigned far CurrentVESABank,AX 
0362    89 C2                     MOV         DX,AX 
0364    33 DB                     XOR         BX,BX 
0366    B8 05 4F                  MOV         AX,0x4f05 
0369    CD 10                     INT         0x10 
036B                          L$35:
036B    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
036E    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
0371    8B 0F                     MOV         CX,word ptr [BX] 
0373    BA 00 A0                  MOV         DX,0xa000 
0376    31 C0                     XOR         AX,AX 
0378    8E DA                     MOV         DS,DX 
037A    EB 08                     JMP         L$37 
037C                          L$36:
037C    89 CB                     MOV         BX,CX 
037E    01 C3                     ADD         BX,AX 
0380    80 37 FF                  XOR         byte ptr [BX],0xff 
0383    40                        INC         AX 
0384                          L$37:
0384    3B 46 FC                  CMP         AX,word ptr -0x4[BP] 
0387    72 F3                     JB          L$36 
0389    31 C0                     XOR         AX,AX 
038B    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
038E    01 56 F0                  ADD         word ptr -0x10[BP],DX 
0391    11 46 F2                  ADC         word ptr -0xe[BP],AX 
0394    29 56 FE                  SUB         word ptr -0x2[BP],DX 
0397    E9 4A FF                  JMP         L$29 
039A                          L$38:
039A    89 EC                     MOV         SP,BP 
039C    5D                        POP         BP 
039D    5F                        POP         DI 
039E    5E                        POP         SI 
039F    59                        POP         CX 
03A0    C3                        RET         
03A1                          void far VESAMemcpyTransparent8Fast( VESAPtr, char unsigned const far *, short unsigned ):
03A1    56                        PUSH        SI 
03A2    57                        PUSH        DI 
03A3    55                        PUSH        BP 
03A4    89 E5                     MOV         BP,SP 
03A6    50                        PUSH        AX 
03A7    52                        PUSH        DX 
03A8    53                        PUSH        BX 
03A9    89 CF                     MOV         DI,CX 
03AB    31 F6                     XOR         SI,SI 
03AD                          L$39:
03AD    3B 76 08                  CMP         SI,word ptr 0x8[BP] 
03B0    72 03                     JB          L$40 
03B2    E9 4E FE                  JMP         L$22 
03B5                          L$40:
03B5    8E DF                     MOV         DS,DI 
03B7                          L$41:
03B7    3B 76 08                  CMP         SI,word ptr 0x8[BP] 
03BA    73 0D                     JAE         L$42 
03BC    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
03BF    01 F3                     ADD         BX,SI 
03C1    80 3F FF                  CMP         byte ptr [BX],0xff 
03C4    75 03                     JNE         L$42 
03C6    46                        INC         SI 
03C7    EB EE                     JMP         L$41 
03C9                          L$42:
03C9    89 F0                     MOV         AX,SI 
03CB    8E DF                     MOV         DS,DI 
03CD                          L$43:
03CD    3B 76 08                  CMP         SI,word ptr 0x8[BP] 
03D0    73 0D                     JAE         L$44 
03D2    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
03D5    01 F3                     ADD         BX,SI 
03D7    80 3F FF                  CMP         byte ptr [BX],0xff 
03DA    74 03                     JE          L$44 
03DC    46                        INC         SI 
03DD    EB EE                     JMP         L$43 
03DF                          L$44:
03DF    39 C6                     CMP         SI,AX 
03E1    76 CA                     JBE         L$39 
03E3    89 F2                     MOV         DX,SI 
03E5    29 C2                     SUB         DX,AX 
03E7    52                        PUSH        DX 
03E8    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
03EB    01 C3                     ADD         BX,AX 
03ED    31 D2                     XOR         DX,DX 
03EF    03 46 FE                  ADD         AX,word ptr -0x2[BP] 
03F2    13 56 FC                  ADC         DX,word ptr -0x4[BP] 
03F5    89 F9                     MOV         CX,DI 
03F7    E8 00 00                  CALL        void far VESAMemcpyToFast( VESAPtr, char unsigned const far *, short unsigned ) 
03FA    EB B1                     JMP         L$39 

Routine Size: 1020 bytes,    Routine Base: SurfVESA_TEXT + 0000

03FC                          far DrawSurface_8BPP_VESA::DrawSurface_8BPP_VESA( int, int ):
03FC    56                        PUSH        SI 
03FD    57                        PUSH        DI 
03FE    55                        PUSH        BP 
03FF    89 E5                     MOV         BP,SP 
0401    50                        PUSH        AX 
0402    50                        PUSH        AX 
0403    89 C6                     MOV         SI,AX 
0405    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0408    8E DA                     MOV         DS,DX 
040A    89 5C 04                  MOV         word ptr 0x4[SI],BX 
040D    89 4C 06                  MOV         word ptr 0x6[SI],CX 
0410    C7 44 0A 04 00            MOV         word ptr 0xa[SI],offset L$217 
0415    C7 44 0C 00 00            MOV         word ptr 0xc[SI],void (far * const far __vftbl[])() 
041A    C7 44 0A 04 00            MOV         word ptr 0xa[SI],offset L$218 
041F    C7 44 0C 00 00            MOV         word ptr 0xc[SI],void (far * const far __vftbl[])() 
0424    C7 04 00 00               MOV         word ptr [SI],0x0000 
0428    C7 44 02 00 00            MOV         word ptr 0x2[SI],0x0000 
042D    C6 44 08 05               MOV         byte ptr 0x8[SI],0x05 
0431    8B 44 06                  MOV         AX,word ptr 0x6[SI] 
0434    D1 E0                     SHL         AX,0x01 
0436    D1 E0                     SHL         AX,0x01 
0438    9A 00 00 00 00            CALL        void far * far operator new []( int unsigned ) 
043D    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0440    89 44 0E                  MOV         word ptr 0xe[SI],AX 
0443    89 54 10                  MOV         word ptr 0x10[SI],DX 
0446    8B 44 04                  MOV         AX,word ptr 0x4[SI] 
0449    9A 00 00 00 00            CALL        void far * far operator new []( int unsigned ) 
044E    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0451    89 44 12                  MOV         word ptr 0x12[SI],AX 
0454    89 54 14                  MOV         word ptr 0x14[SI],DX 
0457    C7 84 16 01 FF FF         MOV         word ptr 0x116[SI],0xffff 
045D    C7 46 FC 00 00            MOV         word ptr -0x4[BP],0x0000 
0462    31 FF                     XOR         DI,DI 
0464    31 C9                     XOR         CX,CX 
0466    EB 20                     JMP         L$46 
0468                          L$45:
0468    89 CB                     MOV         BX,CX 
046A    D1 E3                     SHL         BX,0x01 
046C    D1 E3                     SHL         BX,0x01 
046E    C5 44 0E                  LDS         AX,dword ptr 0xe[SI] 
0471    01 C3                     ADD         BX,AX 
0473    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
0476    89 07                     MOV         word ptr [BX],AX 
0478    89 7F 02                  MOV         word ptr 0x2[BX],DI 
047B    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
047E    8B 44 04                  MOV         AX,word ptr 0x4[SI] 
0481    99                        CWD         
0482    01 46 FC                  ADD         word ptr -0x4[BP],AX 
0485    11 D7                     ADC         DI,DX 
0487    41                        INC         CX 
0488                          L$46:
0488    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
048B    3B 4C 06                  CMP         CX,word ptr 0x6[SI] 
048E    7C D8                     JL          L$45 
0490    89 F0                     MOV         AX,SI 
0492    8C DA                     MOV         DX,DS 
0494    89 EC                     MOV         SP,BP 
0496    5D                        POP         BP 
0497    5F                        POP         DI 
0498    5E                        POP         SI 
0499    CB                        RETF        

Routine Size: 158 bytes,    Routine Base: SurfVESA_TEXT + 03FC

049A                          void far DrawSurface_8BPP_VESA::HLine( DrawContext far &, int, int, int, char unsigned ):
049A    56                        PUSH        SI 
049B    57                        PUSH        DI 
049C    55                        PUSH        BP 
049D    89 E5                     MOV         BP,SP 
049F    89 C6                     MOV         SI,AX 
04A1    8E C2                     MOV         ES,DX 
04A3    8E D9                     MOV         DS,CX 
04A5    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
04A8    8B 7E 0C                  MOV         DI,word ptr 0xc[BP] 
04AB    8B 4E 0E                  MOV         CX,word ptr 0xe[BP] 
04AE    03 47 0C                  ADD         AX,word ptr 0xc[BX] 
04B1    03 7F 0E                  ADD         DI,word ptr 0xe[BX] 
04B4    3B 7F 06                  CMP         DI,word ptr 0x6[BX] 
04B7    7C 45                     JL          L$49 
04B9    3B 7F 0A                  CMP         DI,word ptr 0xa[BX] 
04BC    7D 40                     JGE         L$49 
04BE    3B 47 04                  CMP         AX,word ptr 0x4[BX] 
04C1    7D 0A                     JGE         L$47 
04C3    8B 57 04                  MOV         DX,word ptr 0x4[BX] 
04C6    29 C2                     SUB         DX,AX 
04C8    29 D1                     SUB         CX,DX 
04CA    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
04CD                          L$47:
04CD    89 C2                     MOV         DX,AX 
04CF    01 CA                     ADD         DX,CX 
04D1    3B 57 08                  CMP         DX,word ptr 0x8[BX] 
04D4    7E 05                     JLE         L$48 
04D6    8B 4F 08                  MOV         CX,word ptr 0x8[BX] 
04D9    29 C1                     SUB         CX,AX 
04DB                          L$48:
04DB    85 C9                     TEST        CX,CX 
04DD    7E 1F                     JLE         L$49 
04DF    8A 56 10                  MOV         DL,byte ptr 0x10[BP] 
04E2    30 F6                     XOR         DH,DH 
04E4    89 FB                     MOV         BX,DI 
04E6    D1 E3                     SHL         BX,0x01 
04E8    D1 E3                     SHL         BX,0x01 
04EA    26 C5 7C 0E               LDS         DI,dword ptr ES:0xe[SI] 
04EE    01 FB                     ADD         BX,DI 
04F0    31 F6                     XOR         SI,SI 
04F2    03 07                     ADD         AX,word ptr [BX] 
04F4    13 77 02                  ADC         SI,word ptr 0x2[BX] 
04F7    89 D3                     MOV         BX,DX 
04F9    89 F2                     MOV         DX,SI 
04FB    E8 00 00                  CALL        void far VESAMemsetFast( VESAPtr, char unsigned, short unsigned ) 
04FE                          L$49:
04FE    5D                        POP         BP 
04FF    5F                        POP         DI 
0500    5E                        POP         SI 
0501    CA 08 00                  RETF        0x0008 

Routine Size: 106 bytes,    Routine Base: SurfVESA_TEXT + 049A

0504                          void far DrawSurface_8BPP_VESA::VLine( DrawContext far &, int, int, int, char unsigned ):
0504    56                        PUSH        SI 
0505    57                        PUSH        DI 
0506    55                        PUSH        BP 
0507    89 E5                     MOV         BP,SP 
0509    83 EC 06                  SUB         SP,0x0006 
050C    50                        PUSH        AX 
050D    52                        PUSH        DX 
050E    8E D9                     MOV         DS,CX 
0510    8B 56 0A                  MOV         DX,word ptr 0xa[BP] 
0513    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
0516    03 57 0C                  ADD         DX,word ptr 0xc[BX] 
0519    03 47 0E                  ADD         AX,word ptr 0xe[BX] 
051C    3B 57 08                  CMP         DX,word ptr 0x8[BX] 
051F    7C 03                     JL          L$51 
0521                          L$50:
0521    E9 9C 00                  JMP         L$56 
0524                          L$51:
0524    3B 57 04                  CMP         DX,word ptr 0x4[BX] 
0527    7C F8                     JL          L$50 
0529    3B 47 06                  CMP         AX,word ptr 0x6[BX] 
052C    7D 0B                     JGE         L$52 
052E    8B 4F 06                  MOV         CX,word ptr 0x6[BX] 
0531    29 C1                     SUB         CX,AX 
0533    29 4E 0E                  SUB         word ptr 0xe[BP],CX 
0536    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
0539                          L$52:
0539    3B 47 0A                  CMP         AX,word ptr 0xa[BX] 
053C    7D E3                     JGE         L$50 
053E    8B 4E 0E                  MOV         CX,word ptr 0xe[BP] 
0541    01 C1                     ADD         CX,AX 
0543    3B 4F 0A                  CMP         CX,word ptr 0xa[BX] 
0546    7E 08                     JLE         L$53 
0548    8B 5F 0A                  MOV         BX,word ptr 0xa[BX] 
054B    29 C3                     SUB         BX,AX 
054D    89 5E 0E                  MOV         word ptr 0xe[BP],BX 
0550                          L$53:
0550    83 7E 0E 00               CMP         word ptr 0xe[BP],0x0000 
0554    7E 6A                     JLE         L$56 
0556    D1 E0                     SHL         AX,0x01 
0558    D1 E0                     SHL         AX,0x01 
055A    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
055D    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
0560    8B 5F 0E                  MOV         BX,word ptr 0xe[BX] 
0563    8B 76 F8                  MOV         SI,word ptr -0x8[BP] 
0566    8E 5C 10                  MOV         DS,word ptr 0x10[SI] 
0569    01 C3                     ADD         BX,AX 
056B    31 C0                     XOR         AX,AX 
056D    03 17                     ADD         DX,word ptr [BX] 
056F    13 47 02                  ADC         AX,word ptr 0x2[BX] 
0572    89 56 FA                  MOV         word ptr -0x6[BP],DX 
0575    89 46 FC                  MOV         word ptr -0x4[BP],AX 
0578                          L$54:
0578    FF 4E 0E                  DEC         word ptr 0xe[BP] 
057B    83 7E 0E FF               CMP         word ptr 0xe[BP],0xffff 
057F    74 3F                     JE          L$56 
0581    8A 46 10                  MOV         AL,byte ptr 0x10[BP] 
0584    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
0587    36 A1 00 00               MOV         AX,word ptr SS:short unsigned far CurrentVESABank 
058B    3B 46 FC                  CMP         AX,word ptr -0x4[BP] 
058E    74 10                     JE          L$55 
0590    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
0593    36 A3 00 00               MOV         word ptr SS:short unsigned far CurrentVESABank,AX 
0597    89 C2                     MOV         DX,AX 
0599    33 DB                     XOR         BX,BX 
059B    B8 05 4F                  MOV         AX,0x4f05 
059E    CD 10                     INT         0x10 
05A0                          L$55:
05A0    B8 00 A0                  MOV         AX,0xa000 
05A3    8E D8                     MOV         DS,AX 
05A5    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
05A8    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
05AB    88 07                     MOV         byte ptr [BX],AL 
05AD    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
05B0    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
05B3    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
05B6    31 DB                     XOR         BX,BX 
05B8    01 46 FA                  ADD         word ptr -0x6[BP],AX 
05BB    11 5E FC                  ADC         word ptr -0x4[BP],BX 
05BE    EB B8                     JMP         L$54 
05C0                          L$56:
05C0    89 EC                     MOV         SP,BP 
05C2    E9 39 FF                  JMP         L$49 

Routine Size: 193 bytes,    Routine Base: SurfVESA_TEXT + 0504

05C5                          void far DrawSurface_8BPP_VESA::FillRect( DrawContext far &, int, int, int, int, char unsigned ):
05C5    56                        PUSH        SI 
05C6    57                        PUSH        DI 
05C7    55                        PUSH        BP 
05C8    89 E5                     MOV         BP,SP 
05CA    83 EC 06                  SUB         SP,0x0006 
05CD    89 C6                     MOV         SI,AX 
05CF    89 56 FE                  MOV         word ptr -0x2[BP],DX 
05D2    8E D9                     MOV         DS,CX 
05D4    8B 7E 0C                  MOV         DI,word ptr 0xc[BP] 
05D7    8B 47 0C                  MOV         AX,word ptr 0xc[BX] 
05DA    01 46 0A                  ADD         word ptr 0xa[BP],AX 
05DD    03 7F 0E                  ADD         DI,word ptr 0xe[BX] 
05E0    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
05E3    3B 47 04                  CMP         AX,word ptr 0x4[BX] 
05E6    7D 0F                     JGE         L$57 
05E8    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
05EB    2B 46 0A                  SUB         AX,word ptr 0xa[BP] 
05EE    29 46 0E                  SUB         word ptr 0xe[BP],AX 
05F1    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
05F4    89 46 0A                  MOV         word ptr 0xa[BP],AX 
05F7                          L$57:
05F7    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
05FA    39 C7                     CMP         DI,AX 
05FC    7D 08                     JGE         L$58 
05FE    29 F8                     SUB         AX,DI 
0600    29 46 10                  SUB         word ptr 0x10[BP],AX 
0603    8B 7F 06                  MOV         DI,word ptr 0x6[BX] 
0606                          L$58:
0606    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
0609    03 46 0E                  ADD         AX,word ptr 0xe[BP] 
060C    3B 47 08                  CMP         AX,word ptr 0x8[BX] 
060F    7E 09                     JLE         L$59 
0611    8B 47 08                  MOV         AX,word ptr 0x8[BX] 
0614    2B 46 0A                  SUB         AX,word ptr 0xa[BP] 
0617    89 46 0E                  MOV         word ptr 0xe[BP],AX 
061A                          L$59:
061A    8B 46 10                  MOV         AX,word ptr 0x10[BP] 
061D    01 F8                     ADD         AX,DI 
061F    3B 47 0A                  CMP         AX,word ptr 0xa[BX] 
0622    7E 08                     JLE         L$60 
0624    8B 47 0A                  MOV         AX,word ptr 0xa[BX] 
0627    29 F8                     SUB         AX,DI 
0629    89 46 10                  MOV         word ptr 0x10[BP],AX 
062C                          L$60:
062C    83 7E 0E 00               CMP         word ptr 0xe[BP],0x0000 
0630    7E 45                     JLE         L$62 
0632    83 7E 10 00               CMP         word ptr 0x10[BP],0x0000 
0636    7E 3F                     JLE         L$62 
0638                          L$61:
0638    83 7E 10 00               CMP         word ptr 0x10[BP],0x0000 
063C    74 39                     JE          L$62 
063E    8A 46 12                  MOV         AL,byte ptr 0x12[BP] 
0641    30 E4                     XOR         AH,AH 
0643    89 FA                     MOV         DX,DI 
0645    D1 E2                     SHL         DX,0x01 
0647    D1 E2                     SHL         DX,0x01 
0649    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
064C    C5 5C 0E                  LDS         BX,dword ptr 0xe[SI] 
064F    01 D3                     ADD         BX,DX 
0651    C7 46 FC 00 00            MOV         word ptr -0x4[BP],0x0000 
0656    8B 17                     MOV         DX,word ptr [BX] 
0658    03 56 0A                  ADD         DX,word ptr 0xa[BP] 
065B    8B 5F 02                  MOV         BX,word ptr 0x2[BX] 
065E    13 5E FC                  ADC         BX,word ptr -0x4[BP] 
0661    89 5E FA                  MOV         word ptr -0x6[BP],BX 
0664    8B 4E 0E                  MOV         CX,word ptr 0xe[BP] 
0667    89 C3                     MOV         BX,AX 
0669    89 D0                     MOV         AX,DX 
066B    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
066E    E8 00 00                  CALL        void far VESAMemsetFast( VESAPtr, char unsigned, short unsigned ) 
0671    FF 4E 10                  DEC         word ptr 0x10[BP] 
0674    47                        INC         DI 
0675    EB C1                     JMP         L$61 
0677                          L$62:
0677    89 EC                     MOV         SP,BP 
0679    5D                        POP         BP 
067A    5F                        POP         DI 
067B    5E                        POP         SI 
067C    CA 0A 00                  RETF        0x000a 

Routine Size: 186 bytes,    Routine Base: SurfVESA_TEXT + 05C5

067F                          void far DrawSurface_8BPP_VESA::DrawString( DrawContext far &, Font far *, char const far *, int, int, char unsigned, FontStyle::Type ):
067F    56                        PUSH        SI 
0680    57                        PUSH        DI 
0681    55                        PUSH        BP 
0682    89 E5                     MOV         BP,SP 
0684    83 EC 2C                  SUB         SP,0x002c 
0687    50                        PUSH        AX 
0688    52                        PUSH        DX 
0689    53                        PUSH        BX 
068A    51                        PUSH        CX 
068B    8E D9                     MOV         DS,CX 
068D    8B 47 0C                  MOV         AX,word ptr 0xc[BX] 
0690    01 46 12                  ADD         word ptr 0x12[BP],AX 
0693    8B 47 0E                  MOV         AX,word ptr 0xe[BX] 
0696    01 46 14                  ADD         word ptr 0x14[BP],AX 
0699    8B 46 12                  MOV         AX,word ptr 0x12[BP] 
069C    89 46 E2                  MOV         word ptr -0x1e[BP],AX 
069F    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
06A2    8A 87 60 04               MOV         AL,byte ptr 0x460[BX] 
06A6    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
06A9    8B 46 12                  MOV         AX,word ptr 0x12[BP] 
06AC    8E D9                     MOV         DS,CX 
06AE    8B 5E CE                  MOV         BX,word ptr -0x32[BP] 
06B1    3B 47 08                  CMP         AX,word ptr 0x8[BX] 
06B4    7D 66                     JGE         L$67 
06B6    8B 46 14                  MOV         AX,word ptr 0x14[BP] 
06B9    3B 47 0A                  CMP         AX,word ptr 0xa[BX] 
06BC    7D 5E                     JGE         L$67 
06BE    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
06C1    30 E4                     XOR         AH,AH 
06C3    03 46 14                  ADD         AX,word ptr 0x14[BP] 
06C6    3B 47 0A                  CMP         AX,word ptr 0xa[BX] 
06C9    7E 09                     JLE         L$63 
06CB    8A 47 0A                  MOV         AL,byte ptr 0xa[BX] 
06CE    2A 46 14                  SUB         AL,byte ptr 0x14[BP] 
06D1    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
06D4                          L$63:
06D4    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
06D7    30 E4                     XOR         AH,AH 
06D9    03 46 14                  ADD         AX,word ptr 0x14[BP] 
06DC    8E 5E CC                  MOV         DS,word ptr -0x34[BP] 
06DF    8B 5E CE                  MOV         BX,word ptr -0x32[BP] 
06E2    3B 47 06                  CMP         AX,word ptr 0x6[BX] 
06E5    7C 35                     JL          L$67 
06E7    C6 46 E8 00               MOV         byte ptr -0x18[BP],0x00 
06EB    8B 46 14                  MOV         AX,word ptr 0x14[BP] 
06EE    3B 47 06                  CMP         AX,word ptr 0x6[BX] 
06F1    7D 0E                     JGE         L$64 
06F3    8A 47 06                  MOV         AL,byte ptr 0x6[BX] 
06F6    2A 46 14                  SUB         AL,byte ptr 0x14[BP] 
06F9    88 46 E8                  MOV         byte ptr -0x18[BP],AL 
06FC    30 E4                     XOR         AH,AH 
06FE    01 46 14                  ADD         word ptr 0x14[BP],AX 
0701                          L$64:
0701    F6 46 18 01               TEST        byte ptr 0x18[BP],0x01 
0705    74 05                     JE          L$65 
0707    B8 01 00                  MOV         AX,0x0001 
070A    EB 02                     JMP         L$66 
070C                          L$65:
070C    31 C0                     XOR         AX,AX 
070E                          L$66:
070E    88 46 FC                  MOV         byte ptr -0x4[BP],AL 
0711    F6 46 18 02               TEST        byte ptr 0x18[BP],0x02 
0715    74 08                     JE          L$68 
0717    B8 01 00                  MOV         AX,0x0001 
071A    EB 05                     JMP         L$69 
071C                          L$67:
071C    E9 24 03                  JMP         L$109 
071F                          L$68:
071F    31 C0                     XOR         AX,AX 
0721                          L$69:
0721    88 46 EC                  MOV         byte ptr -0x14[BP],AL 
0724                          L$70:
0724    C5 5E 0E                  LDS         BX,dword ptr 0xe[BP] 
0727    8A 07                     MOV         AL,byte ptr [BX] 
0729    84 C0                     TEST        AL,AL 
072B    75 03                     JNE         L$71 
072D    E9 BA 02                  JMP         L$108 
0730                          L$71:
0730    FF 46 0E                  INC         word ptr 0xe[BP] 
0733    3C 20                     CMP         AL,0x20 
0735    72 ED                     JB          L$70 
0737    30 E4                     XOR         AH,AH 
0739    2D 20 00                  SUB         AX,0x0020 
073C    BA 05 00                  MOV         DX,0x0005 
073F    F7 EA                     IMUL        DX 
0741    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
0744    01 C3                     ADD         BX,AX 
0746    8A 07                     MOV         AL,byte ptr [BX] 
0748    88 46 F2                  MOV         byte ptr -0xe[BP],AL 
074B    8A 47 01                  MOV         AL,byte ptr 0x1[BX] 
074E    8A 67 02                  MOV         AH,byte ptr 0x2[BX] 
0751    88 66 FA                  MOV         byte ptr -0x6[BP],AH 
0754    8A 56 F2                  MOV         DL,byte ptr -0xe[BP] 
0757    30 F6                     XOR         DH,DH 
0759    83 C2 07                  ADD         DX,0x0007 
075C    B1 03                     MOV         CL,0x03 
075E    D3 FA                     SAR         DX,CL 
0760    88 56 F8                  MOV         byte ptr -0x8[BP],DL 
0763    8B 56 0A                  MOV         DX,word ptr 0xa[BP] 
0766    81 C2 61 04               ADD         DX,0x0461 
076A    8C 5E DA                  MOV         word ptr -0x26[BP],DS 
076D    8B 5F 03                  MOV         BX,word ptr 0x3[BX] 
0770    01 D3                     ADD         BX,DX 
0772    89 5E D4                  MOV         word ptr -0x2c[BP],BX 
0775    8B 56 14                  MOV         DX,word ptr 0x14[BP] 
0778    89 56 E4                  MOV         word ptr -0x1c[BP],DX 
077B    8A 56 FE                  MOV         DL,byte ptr -0x2[BP] 
077E    30 F6                     XOR         DH,DH 
0780    88 E3                     MOV         BL,AH 
0782    30 FF                     XOR         BH,BH 
0784    4A                        DEC         DX 
0785    39 D3                     CMP         BX,DX 
0787    7E 08                     JLE         L$72 
0789    8A 66 FE                  MOV         AH,byte ptr -0x2[BP] 
078C    FE CC                     DEC         AH 
078E    88 66 FA                  MOV         byte ptr -0x6[BP],AH 
0791                          L$72:
0791    3A 46 E8                  CMP         AL,byte ptr -0x18[BP] 
0794    76 10                     JBE         L$73 
0796    88 C2                     MOV         DL,AL 
0798    30 F6                     XOR         DH,DH 
079A    8A 5E E8                  MOV         BL,byte ptr -0x18[BP] 
079D    30 FF                     XOR         BH,BH 
079F    29 DA                     SUB         DX,BX 
07A1    01 56 E4                  ADD         word ptr -0x1c[BP],DX 
07A4    EB 1A                     JMP         L$74 
07A6                          L$73:
07A6    73 18                     JAE         L$74 
07A8    8A 56 E8                  MOV         DL,byte ptr -0x18[BP] 
07AB    30 F6                     XOR         DH,DH 
07AD    30 E4                     XOR         AH,AH 
07AF    29 C2                     SUB         DX,AX 
07B1    89 D0                     MOV         AX,DX 
07B3    8A 56 F8                  MOV         DL,byte ptr -0x8[BP] 
07B6    30 F6                     XOR         DH,DH 
07B8    F7 EA                     IMUL        DX 
07BA    01 46 D4                  ADD         word ptr -0x2c[BP],AX 
07BD    8A 46 E8                  MOV         AL,byte ptr -0x18[BP] 
07C0                          L$74:
07C0    80 7E F2 00               CMP         byte ptr -0xe[BP],0x00 
07C4    75 03                     JNE         L$75 
07C6    E9 5B FF                  JMP         L$70 
07C9                          L$75:
07C9    8A 66 FC                  MOV         AH,byte ptr -0x4[BP] 
07CC    00 66 F2                  ADD         byte ptr -0xe[BP],AH 
07CF    8A 56 F2                  MOV         DL,byte ptr -0xe[BP] 
07D2    30 F6                     XOR         DH,DH 
07D4    03 56 12                  ADD         DX,word ptr 0x12[BP] 
07D7    8E 5E CC                  MOV         DS,word ptr -0x34[BP] 
07DA    8B 5E CE                  MOV         BX,word ptr -0x32[BP] 
07DD    3B 57 08                  CMP         DX,word ptr 0x8[BX] 
07E0    7F 0B                     JG          L$76 
07E2    83 7E 12 00               CMP         word ptr 0x12[BP],0x0000 
07E6    7C 08                     JL          L$77 
07E8    88 46 F0                  MOV         byte ptr -0x10[BP],AL 
07EB    EB 14                     JMP         L$79 
07ED                          L$76:
07ED    E9 FA 01                  JMP         L$108 
07F0                          L$77:
07F0    E9 EC 01                  JMP         L$107 
07F3                          L$78:
07F3    8A 46 F8                  MOV         AL,byte ptr -0x8[BP] 
07F6    30 E4                     XOR         AH,AH 
07F8    01 46 D4                  ADD         word ptr -0x2c[BP],AX 
07FB    FF 46 E4                  INC         word ptr -0x1c[BP] 
07FE    FE 46 F0                  INC         byte ptr -0x10[BP] 
0801                          L$79:
0801    8A 46 F0                  MOV         AL,byte ptr -0x10[BP] 
0804    3A 46 FA                  CMP         AL,byte ptr -0x6[BP] 
0807    77 E7                     JA          L$77 
0809    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
080C    D1 E3                     SHL         BX,0x01 
080E    D1 E3                     SHL         BX,0x01 
0810    8E 5E D0                  MOV         DS,word ptr -0x30[BP] 
0813    8B 76 D2                  MOV         SI,word ptr -0x2e[BP] 
0816    C5 44 0E                  LDS         AX,dword ptr 0xe[SI] 
0819    01 C3                     ADD         BX,AX 
081B    31 C0                     XOR         AX,AX 
081D    8B 0F                     MOV         CX,word ptr [BX] 
081F    03 4E 12                  ADD         CX,word ptr 0x12[BP] 
0822    8B 5F 02                  MOV         BX,word ptr 0x2[BX] 
0825    11 C3                     ADC         BX,AX 
0827    89 4E DC                  MOV         word ptr -0x24[BP],CX 
082A    89 DA                     MOV         DX,BX 
082C    80 7E EC 00               CMP         byte ptr -0x14[BP],0x00 
0830    74 1B                     JE          L$80 
0832    C5 76 0A                  LDS         SI,dword ptr 0xa[BP] 
0835    8A 84 60 04               MOV         AL,byte ptr 0x460[SI] 
0839    89 C6                     MOV         SI,AX 
083B    D1 FE                     SAR         SI,0x01 
083D    8A 46 F0                  MOV         AL,byte ptr -0x10[BP] 
0840    39 F0                     CMP         AX,SI 
0842    7D 09                     JGE         L$80 
0844    83 C1 01                  ADD         CX,0x0001 
0847    89 4E DC                  MOV         word ptr -0x24[BP],CX 
084A    83 D2 00                  ADC         DX,0x0000 
084D                          L$80:
084D    8B 5E D4                  MOV         BX,word ptr -0x2c[BP] 
0850    89 5E D6                  MOV         word ptr -0x2a[BP],BX 
0853    8B 46 DA                  MOV         AX,word ptr -0x26[BP] 
0856    89 46 E0                  MOV         word ptr -0x20[BP],AX 
0859    8A 46 F8                  MOV         AL,byte ptr -0x8[BP] 
085C    30 E4                     XOR         AH,AH 
085E    B1 03                     MOV         CL,0x03 
0860    D3 E0                     SHL         AX,CL 
0862    31 DB                     XOR         BX,BX 
0864    31 C9                     XOR         CX,CX 
0866    29 C1                     SUB         CX,AX 
0868    B8 01 00                  MOV         AX,0x0001 
086B    19 D8                     SBB         AX,BX 
086D    85 C0                     TEST        AX,AX 
086F    77 07                     JA          L$81 
0871    75 29                     JNE         L$83 
0873    3B 4E DC                  CMP         CX,word ptr -0x24[BP] 
0876    72 24                     JB          L$83 
0878                          L$81:
0878    36 3B 16 00 00            CMP         DX,word ptr SS:short unsigned far CurrentVESABank 
087D    74 0C                     JE          L$82 
087F    36 89 16 00 00            MOV         word ptr SS:short unsigned far CurrentVESABank,DX 
0884    33 DB                     XOR         BX,BX 
0886    B8 05 4F                  MOV         AX,0x4f05 
0889    CD 10                     INT         0x10 
088B                          L$82:
088B    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
088E    B8 00 A0                  MOV         AX,0xa000 
0891    8E D8                     MOV         DS,AX 
0893    30 F6                     XOR         DH,DH 
0895    30 D2                     XOR         DL,DL 
0897    8E 46 E0                  MOV         ES,word ptr -0x20[BP] 
089A    EB 61                     JMP         L$95 
089C                          L$83:
089C    E9 8C 00                  JMP         L$98 
089F                          L$84:
089F    88 E6                     MOV         DH,AH 
08A1    30 E4                     XOR         AH,AH 
08A3    89 C1                     MOV         CX,AX 
08A5    D1 F9                     SAR         CX,0x01 
08A7                          L$85:
08A7    09 C8                     OR          AX,CX 
08A9                          L$86:
08A9    A8 80                     TEST        AL,0x80 
08AB    74 05                     JE          L$87 
08AD    8A 66 16                  MOV         AH,byte ptr 0x16[BP] 
08B0    88 27                     MOV         byte ptr [BX],AH 
08B2                          L$87:
08B2    A8 40                     TEST        AL,0x40 
08B4    74 06                     JE          L$88 
08B6    8A 66 16                  MOV         AH,byte ptr 0x16[BP] 
08B9    88 67 01                  MOV         byte ptr 0x1[BX],AH 
08BC                          L$88:
08BC    A8 20                     TEST        AL,0x20 
08BE    74 06                     JE          L$89 
08C0    8A 66 16                  MOV         AH,byte ptr 0x16[BP] 
08C3    88 67 02                  MOV         byte ptr 0x2[BX],AH 
08C6                          L$89:
08C6    A8 10                     TEST        AL,0x10 
08C8    74 06                     JE          L$90 
08CA    8A 66 16                  MOV         AH,byte ptr 0x16[BP] 
08CD    88 67 03                  MOV         byte ptr 0x3[BX],AH 
08D0                          L$90:
08D0    A8 08                     TEST        AL,0x08 
08D2    74 06                     JE          L$91 
08D4    8A 66 16                  MOV         AH,byte ptr 0x16[BP] 
08D7    88 67 04                  MOV         byte ptr 0x4[BX],AH 
08DA                          L$91:
08DA    A8 04                     TEST        AL,0x04 
08DC    74 06                     JE          L$92 
08DE    8A 66 16                  MOV         AH,byte ptr 0x16[BP] 
08E1    88 67 05                  MOV         byte ptr 0x5[BX],AH 
08E4                          L$92:
08E4    A8 02                     TEST        AL,0x02 
08E6    74 06                     JE          L$93 
08E8    8A 66 16                  MOV         AH,byte ptr 0x16[BP] 
08EB    88 67 06                  MOV         byte ptr 0x6[BX],AH 
08EE                          L$93:
08EE    A8 01                     TEST        AL,0x01 
08F0    74 06                     JE          L$94 
08F2    8A 46 16                  MOV         AL,byte ptr 0x16[BP] 
08F5    88 47 07                  MOV         byte ptr 0x7[BX],AL 
08F8                          L$94:
08F8    83 C3 08                  ADD         BX,0x0008 
08FB    FE C2                     INC         DL 
08FD                          L$95:
08FD    3A 56 F8                  CMP         DL,byte ptr -0x8[BP] 
0900    72 03                     JB          L$97 
0902                          L$96:
0902    E9 EE FE                  JMP         L$78 
0905                          L$97:
0905    8B 76 D6                  MOV         SI,word ptr -0x2a[BP] 
0908    26 8A 04                  MOV         AL,byte ptr ES:[SI] 
090B    FF 46 D6                  INC         word ptr -0x2a[BP] 
090E    80 7E FC 00               CMP         byte ptr -0x4[BP],0x00 
0912    74 95                     JE          L$86 
0914    88 C4                     MOV         AH,AL 
0916    80 E4 01                  AND         AH,0x01 
0919    84 F6                     TEST        DH,DH 
091B    74 82                     JE          L$84 
091D    88 E6                     MOV         DH,AH 
091F    30 E4                     XOR         AH,AH 
0921    89 C1                     MOV         CX,AX 
0923    D1 F9                     SAR         CX,0x01 
0925    80 C9 80                  OR          CL,0x80 
0928    E9 7C FF                  JMP         L$85 
092B                          L$98:
092B    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
092E    89 5E D8                  MOV         word ptr -0x28[BP],BX 
0931    89 56 DE                  MOV         word ptr -0x22[BP],DX 
0934    30 C0                     XOR         AL,AL 
0936    88 46 E6                  MOV         byte ptr -0x1a[BP],AL 
0939    88 46 EA                  MOV         byte ptr -0x16[BP],AL 
093C    EB 03                     JMP         L$100 
093E                          L$99:
093E    FE 46 EA                  INC         byte ptr -0x16[BP] 
0941                          L$100:
0941    8A 46 EA                  MOV         AL,byte ptr -0x16[BP] 
0944    3A 46 F8                  CMP         AL,byte ptr -0x8[BP] 
0947    73 B9                     JAE         L$96 
0949    8E 5E E0                  MOV         DS,word ptr -0x20[BP] 
094C    8B 5E D6                  MOV         BX,word ptr -0x2a[BP] 
094F    8A 07                     MOV         AL,byte ptr [BX] 
0951    88 46 EE                  MOV         byte ptr -0x12[BP],AL 
0954    FF 46 D6                  INC         word ptr -0x2a[BP] 
0957    80 7E FC 00               CMP         byte ptr -0x4[BP],0x00 
095B    74 2A                     JE          L$103 
095D    24 01                     AND         AL,0x01 
095F    80 7E E6 00               CMP         byte ptr -0x1a[BP],0x00 
0963    74 11                     JE          L$101 
0965    88 46 E6                  MOV         byte ptr -0x1a[BP],AL 
0968    8A 46 EE                  MOV         AL,byte ptr -0x12[BP] 
096B    30 E4                     XOR         AH,AH 
096D    89 C2                     MOV         DX,AX 
096F    D1 FA                     SAR         DX,0x01 
0971    80 CA 80                  OR          DL,0x80 
0974    EB 0C                     JMP         L$102 
0976                          L$101:
0976    88 46 E6                  MOV         byte ptr -0x1a[BP],AL 
0979    8A 46 EE                  MOV         AL,byte ptr -0x12[BP] 
097C    30 E4                     XOR         AH,AH 
097E    89 C2                     MOV         DX,AX 
0980    D1 FA                     SAR         DX,0x01 
0982                          L$102:
0982    09 D0                     OR          AX,DX 
0984    88 46 EE                  MOV         byte ptr -0x12[BP],AL 
0987                          L$103:
0987    C6 46 F6 00               MOV         byte ptr -0xa[BP],0x00 
098B    EB 11                     JMP         L$105 
098D                          L$104:
098D    83 46 D8 01               ADD         word ptr -0x28[BP],0x0001 
0991    83 56 DE 00               ADC         word ptr -0x22[BP],0x0000 
0995    FE 46 F6                  INC         byte ptr -0xa[BP] 
0998    80 7E F6 08               CMP         byte ptr -0xa[BP],0x08 
099C    73 A0                     JAE         L$99 
099E                          L$105:
099E    8A 46 F6                  MOV         AL,byte ptr -0xa[BP] 
09A1    30 E4                     XOR         AH,AH 
09A3    89 C1                     MOV         CX,AX 
09A5    BA 80 00                  MOV         DX,0x0080 
09A8    D3 FA                     SAR         DX,CL 
09AA    8A 46 EE                  MOV         AL,byte ptr -0x12[BP] 
09AD    85 D0                     TEST        AX,DX 
09AF    74 DC                     JE          L$104 
09B1    8A 46 16                  MOV         AL,byte ptr 0x16[BP] 
09B4    88 46 F4                  MOV         byte ptr -0xc[BP],AL 
09B7    36 A1 00 00               MOV         AX,word ptr SS:short unsigned far CurrentVESABank 
09BB    3B 46 DE                  CMP         AX,word ptr -0x22[BP] 
09BE    74 10                     JE          L$106 
09C0    8B 46 DE                  MOV         AX,word ptr -0x22[BP] 
09C3    36 A3 00 00               MOV         word ptr SS:short unsigned far CurrentVESABank,AX 
09C7    89 C2                     MOV         DX,AX 
09C9    33 DB                     XOR         BX,BX 
09CB    B8 05 4F                  MOV         AX,0x4f05 
09CE    CD 10                     INT         0x10 
09D0                          L$106:
09D0    B8 00 A0                  MOV         AX,0xa000 
09D3    8E D8                     MOV         DS,AX 
09D5    8A 46 F4                  MOV         AL,byte ptr -0xc[BP] 
09D8    8B 5E D8                  MOV         BX,word ptr -0x28[BP] 
09DB    88 07                     MOV         byte ptr [BX],AL 
09DD    EB AE                     JMP         L$104 
09DF                          L$107:
09DF    8A 46 F2                  MOV         AL,byte ptr -0xe[BP] 
09E2    30 E4                     XOR         AH,AH 
09E4    01 46 12                  ADD         word ptr 0x12[BP],AX 
09E7    E9 3A FD                  JMP         L$70 
09EA                          L$108:
09EA    F6 46 18 04               TEST        byte ptr 0x18[BP],0x04 
09EE    74 53                     JE          L$109 
09F0    8A 46 E8                  MOV         AL,byte ptr -0x18[BP] 
09F3    30 E4                     XOR         AH,AH 
09F5    8B 56 14                  MOV         DX,word ptr 0x14[BP] 
09F8    29 C2                     SUB         DX,AX 
09FA    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
09FD    8A 87 60 04               MOV         AL,byte ptr 0x460[BX] 
0A01    01 D0                     ADD         AX,DX 
0A03    48                        DEC         AX 
0A04    8E 5E CC                  MOV         DS,word ptr -0x34[BP] 
0A07    8B 5E CE                  MOV         BX,word ptr -0x32[BP] 
0A0A    3B 47 0A                  CMP         AX,word ptr 0xa[BX] 
0A0D    7D 34                     JGE         L$109 
0A0F    8E 5E D0                  MOV         DS,word ptr -0x30[BP] 
0A12    8B 5E D2                  MOV         BX,word ptr -0x2e[BP] 
0A15    C5 77 0A                  LDS         SI,dword ptr 0xa[BX] 
0A18    8A 56 16                  MOV         DL,byte ptr 0x16[BP] 
0A1B    30 F6                     XOR         DH,DH 
0A1D    52                        PUSH        DX 
0A1E    8B 56 12                  MOV         DX,word ptr 0x12[BP] 
0A21    2B 56 E2                  SUB         DX,word ptr -0x1e[BP] 
0A24    52                        PUSH        DX 
0A25    8E 46 CC                  MOV         ES,word ptr -0x34[BP] 
0A28    8B 5E CE                  MOV         BX,word ptr -0x32[BP] 
0A2B    26 2B 47 0E               SUB         AX,word ptr ES:0xe[BX] 
0A2F    50                        PUSH        AX 
0A30    8B 46 E2                  MOV         AX,word ptr -0x1e[BP] 
0A33    26 2B 47 0C               SUB         AX,word ptr ES:0xc[BX] 
0A37    50                        PUSH        AX 
0A38    8C C1                     MOV         CX,ES 
0A3A    8B 46 D2                  MOV         AX,word ptr -0x2e[BP] 
0A3D    8B 56 D0                  MOV         DX,word ptr -0x30[BP] 
0A40    FF 5C 04                  CALL        dword ptr 0x4[SI] 
0A43                          L$109:
0A43    89 EC                     MOV         SP,BP 
0A45    5D                        POP         BP 
0A46    5F                        POP         DI 
0A47    5E                        POP         SI 
0A48    CA 10 00                  RETF        0x0010 

Routine Size: 972 bytes,    Routine Base: SurfVESA_TEXT + 067F

0A4B                          void far DrawSurface_8BPP_VESA::BlitImage( DrawContext far &, Image far *, int, int ):
0A4B    56                        PUSH        SI 
0A4C    57                        PUSH        DI 
0A4D    55                        PUSH        BP 
0A4E    89 E5                     MOV         BP,SP 
0A50    83 EC 3C                  SUB         SP,0x003c 
0A53    50                        PUSH        AX 
0A54    52                        PUSH        DX 
0A55    8E D9                     MOV         DS,CX 
0A57    C4 76 0A                  LES         SI,dword ptr 0xa[BP] 
0A5A    83 C6 08                  ADD         SI,0x0008 
0A5D    26 8A 04                  MOV         AL,byte ptr ES:[SI] 
0A60    84 C0                     TEST        AL,AL 
0A62    77 03                     JA          L$111 
0A64                          L$110:
0A64    E9 59 FB                  JMP         L$56 
0A67                          L$111:
0A67    3C 04                     CMP         AL,0x04 
0A69    77 F9                     JA          L$110 
0A6B    8B 47 0C                  MOV         AX,word ptr 0xc[BX] 
0A6E    01 46 0E                  ADD         word ptr 0xe[BP],AX 
0A71    8B 47 0E                  MOV         AX,word ptr 0xe[BX] 
0A74    01 46 10                  ADD         word ptr 0x10[BP],AX 
0A77    8B 76 0A                  MOV         SI,word ptr 0xa[BP] 
0A7A    26 8B 14                  MOV         DX,word ptr ES:[SI] 
0A7D    26 8B 44 02               MOV         AX,word ptr ES:0x2[SI] 
0A81    C7 46 DC 00 00            MOV         word ptr -0x24[BP],0x0000 
0A86    C7 46 E4 00 00            MOV         word ptr -0x1c[BP],0x0000 
0A8B    89 56 F0                  MOV         word ptr -0x10[BP],DX 
0A8E    89 46 EE                  MOV         word ptr -0x12[BP],AX 
0A91    8B 46 0E                  MOV         AX,word ptr 0xe[BP] 
0A94    3B 47 04                  CMP         AX,word ptr 0x4[BX] 
0A97    7D 14                     JGE         L$112 
0A99    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
0A9C    2B 46 0E                  SUB         AX,word ptr 0xe[BP] 
0A9F    89 46 DC                  MOV         word ptr -0x24[BP],AX 
0AA2    29 C2                     SUB         DX,AX 
0AA4    89 56 F0                  MOV         word ptr -0x10[BP],DX 
0AA7    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
0AAA    89 46 0E                  MOV         word ptr 0xe[BP],AX 
0AAD                          L$112:
0AAD    8B 46 0E                  MOV         AX,word ptr 0xe[BP] 
0AB0    03 46 F0                  ADD         AX,word ptr -0x10[BP] 
0AB3    3B 47 08                  CMP         AX,word ptr 0x8[BX] 
0AB6    7E 09                     JLE         L$113 
0AB8    8B 47 08                  MOV         AX,word ptr 0x8[BX] 
0ABB    2B 46 0E                  SUB         AX,word ptr 0xe[BP] 
0ABE    89 46 F0                  MOV         word ptr -0x10[BP],AX 
0AC1                          L$113:
0AC1    8B 46 10                  MOV         AX,word ptr 0x10[BP] 
0AC4    3B 47 06                  CMP         AX,word ptr 0x6[BX] 
0AC7    7D 12                     JGE         L$114 
0AC9    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
0ACC    2B 46 10                  SUB         AX,word ptr 0x10[BP] 
0ACF    01 46 E4                  ADD         word ptr -0x1c[BP],AX 
0AD2    29 46 EE                  SUB         word ptr -0x12[BP],AX 
0AD5    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
0AD8    89 46 10                  MOV         word ptr 0x10[BP],AX 
0ADB                          L$114:
0ADB    8B 46 10                  MOV         AX,word ptr 0x10[BP] 
0ADE    03 46 EE                  ADD         AX,word ptr -0x12[BP] 
0AE1    3B 47 0A                  CMP         AX,word ptr 0xa[BX] 
0AE4    7E 09                     JLE         L$115 
0AE6    8B 47 0A                  MOV         AX,word ptr 0xa[BX] 
0AE9    2B 46 10                  SUB         AX,word ptr 0x10[BP] 
0AEC    89 46 EE                  MOV         word ptr -0x12[BP],AX 
0AEF                          L$115:
0AEF    83 7E F0 00               CMP         word ptr -0x10[BP],0x0000 
0AF3    7F 03                     JG          L$117 
0AF5                          L$116:
0AF5    E9 C8 FA                  JMP         L$56 
0AF8                          L$117:
0AF8    83 7E EE 00               CMP         word ptr -0x12[BP],0x0000 
0AFC    7E F7                     JLE         L$116 
0AFE    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
0B01    8A 47 06                  MOV         AL,byte ptr 0x6[BX] 
0B04    3C 08                     CMP         AL,0x08 
0B06    75 0E                     JNE         L$118 
0B08    8A 47 14                  MOV         AL,byte ptr 0x14[BX] 
0B0B    84 C0                     TEST        AL,AL 
0B0D    75 0A                     JNE         L$119 
0B0F    30 E4                     XOR         AH,AH 
0B11    89 46 E8                  MOV         word ptr -0x18[BP],AX 
0B14    EB 51                     JMP         L$121 
0B16                          L$118:
0B16    E9 40 01                  JMP         L$131 
0B19                          L$119:
0B19    E9 9A 00                  JMP         L$125 
0B1C                          L$120:
0B1C    B8 24 02                  MOV         AX,0x0224 
0B1F    50                        PUSH        AX 
0B20    BB 1B 00                  MOV         BX,offset L$212 
0B23    B9 00 00                  MOV         CX,SurfVESA_DATA2 
0B26    8C D2                     MOV         DX,SS 
0B28    8D 46 CC                  LEA         AX,-0x34[BP] 
0B2B    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
0B30    03 46 DC                  ADD         AX,word ptr -0x24[BP] 
0B33    8B 5E 10                  MOV         BX,word ptr 0x10[BP] 
0B36    03 5E E8                  ADD         BX,word ptr -0x18[BP] 
0B39    D1 E3                     SHL         BX,0x01 
0B3B    D1 E3                     SHL         BX,0x01 
0B3D    8E 5E C0                  MOV         DS,word ptr -0x40[BP] 
0B40    8B 76 C2                  MOV         SI,word ptr -0x3e[BP] 
0B43    C5 4C 0E                  LDS         CX,dword ptr 0xe[SI] 
0B46    01 CB                     ADD         BX,CX 
0B48    31 C9                     XOR         CX,CX 
0B4A    8B 37                     MOV         SI,word ptr [BX] 
0B4C    03 76 0E                  ADD         SI,word ptr 0xe[BP] 
0B4F    8B 5F 02                  MOV         BX,word ptr 0x2[BX] 
0B52    89 DF                     MOV         DI,BX 
0B54    11 CF                     ADC         DI,CX 
0B56    FF 76 F0                  PUSH        word ptr -0x10[BP] 
0B59    89 C3                     MOV         BX,AX 
0B5B    89 D1                     MOV         CX,DX 
0B5D    89 F0                     MOV         AX,SI 
0B5F    89 FA                     MOV         DX,DI 
0B61    E8 00 00                  CALL        void far VESAMemcpyToFast( VESAPtr, char unsigned const far *, short unsigned ) 
0B64    FF 46 E8                  INC         word ptr -0x18[BP] 
0B67                          L$121:
0B67    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
0B6A    3B 46 EE                  CMP         AX,word ptr -0x12[BP] 
0B6D    7D 86                     JGE         L$116 
0B6F    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
0B72    05 08 00                  ADD         AX,0x0008 
0B75    BA 1C 02                  MOV         DX,0x021c 
0B78    52                        PUSH        DX 
0B79    BB 00 00                  MOV         BX,offset L$211 
0B7C    B9 00 00                  MOV         CX,SurfVESA_DATA2 
0B7F    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
0B82    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
0B87    89 C1                     MOV         CX,AX 
0B89    8E DA                     MOV         DS,DX 
0B8B    8B 46 E4                  MOV         AX,word ptr -0x1c[BP] 
0B8E    03 46 E8                  ADD         AX,word ptr -0x18[BP] 
0B91    BA 07 00                  MOV         DX,0x0007 
0B94    F7 EA                     IMUL        DX 
0B96    89 C6                     MOV         SI,AX 
0B98    01 CE                     ADD         SI,CX 
0B9A    16                        PUSH        SS 
0B9B    07                        POP         ES 
0B9C    8D 7E CC                  LEA         DI,-0x34[BP] 
0B9F    A5                        MOVSW       
0BA0    A5                        MOVSW       
0BA1    A5                        MOVSW       
0BA2    A4                        MOVSB       
0BA3    8A 46 CC                  MOV         AL,byte ptr -0x34[BP] 
0BA6    84 C0                     TEST        AL,AL 
0BA8    77 03                     JA          L$123 
0BAA                          L$122:
0BAA    E9 13 FA                  JMP         L$56 
0BAD                          L$123:
0BAD    3C 04                     CMP         AL,0x04 
0BAF    77 03                     JA          L$124 
0BB1    E9 68 FF                  JMP         L$120 
0BB4                          L$124:
0BB4    EB F4                     JMP         L$122 
0BB6                          L$125:
0BB6    C7 46 E6 00 00            MOV         word ptr -0x1a[BP],0x0000 
0BBB    EB 4D                     JMP         L$127 
0BBD                          L$126:
0BBD    B8 37 02                  MOV         AX,0x0237 
0BC0    50                        PUSH        AX 
0BC1    BB 51 00                  MOV         BX,offset L$214 
0BC4    B9 00 00                  MOV         CX,SurfVESA_DATA2 
0BC7    8C D2                     MOV         DX,SS 
0BC9    8D 46 D4                  LEA         AX,-0x2c[BP] 
0BCC    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
0BD1    8B 4E DC                  MOV         CX,word ptr -0x24[BP] 
0BD4    01 C1                     ADD         CX,AX 
0BD6    8B 46 10                  MOV         AX,word ptr 0x10[BP] 
0BD9    03 46 E6                  ADD         AX,word ptr -0x1a[BP] 
0BDC    D1 E0                     SHL         AX,0x01 
0BDE    D1 E0                     SHL         AX,0x01 
0BE0    8E 5E C0                  MOV         DS,word ptr -0x40[BP] 
0BE3    8B 5E C2                  MOV         BX,word ptr -0x3e[BP] 
0BE6    8B 5F 0E                  MOV         BX,word ptr 0xe[BX] 
0BE9    8B 76 C2                  MOV         SI,word ptr -0x3e[BP] 
0BEC    8E 5C 10                  MOV         DS,word ptr 0x10[SI] 
0BEF    01 C3                     ADD         BX,AX 
0BF1    31 F6                     XOR         SI,SI 
0BF3    8B 07                     MOV         AX,word ptr [BX] 
0BF5    03 46 0E                  ADD         AX,word ptr 0xe[BP] 
0BF8    13 77 02                  ADC         SI,word ptr 0x2[BX] 
0BFB    FF 76 F0                  PUSH        word ptr -0x10[BP] 
0BFE    89 CB                     MOV         BX,CX 
0C00    89 D1                     MOV         CX,DX 
0C02    89 F2                     MOV         DX,SI 
0C04    E8 00 00                  CALL        void far VESAMemcpyTransparent8Fast( VESAPtr, char unsigned const far *, short unsigned ) 
0C07    FF 46 E6                  INC         word ptr -0x1a[BP] 
0C0A                          L$127:
0C0A    8B 46 E6                  MOV         AX,word ptr -0x1a[BP] 
0C0D    3B 46 EE                  CMP         AX,word ptr -0x12[BP] 
0C10    7D 98                     JGE         L$122 
0C12    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
0C15    05 08 00                  ADD         AX,0x0008 
0C18    BA 2F 02                  MOV         DX,0x022f 
0C1B    52                        PUSH        DX 
0C1C    BB 36 00                  MOV         BX,offset L$213 
0C1F    B9 00 00                  MOV         CX,SurfVESA_DATA2 
0C22    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
0C25    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
0C2A    89 C1                     MOV         CX,AX 
0C2C    8E DA                     MOV         DS,DX 
0C2E    8B 46 E4                  MOV         AX,word ptr -0x1c[BP] 
0C31    03 46 E6                  ADD         AX,word ptr -0x1a[BP] 
0C34    BA 07 00                  MOV         DX,0x0007 
0C37    F7 EA                     IMUL        DX 
0C39    89 C6                     MOV         SI,AX 
0C3B    01 CE                     ADD         SI,CX 
0C3D    16                        PUSH        SS 
0C3E    07                        POP         ES 
0C3F    8D 7E D4                  LEA         DI,-0x2c[BP] 
0C42    A5                        MOVSW       
0C43    A5                        MOVSW       
0C44    A5                        MOVSW       
0C45    A4                        MOVSB       
0C46    8A 46 D4                  MOV         AL,byte ptr -0x2c[BP] 
0C49    84 C0                     TEST        AL,AL 
0C4B    77 03                     JA          L$129 
0C4D                          L$128:
0C4D    E9 70 F9                  JMP         L$56 
0C50                          L$129:
0C50    3C 04                     CMP         AL,0x04 
0C52    77 03                     JA          L$130 
0C54    E9 66 FF                  JMP         L$126 
0C57                          L$130:
0C57    EB F4                     JMP         L$128 
0C59                          L$131:
0C59    3C 01                     CMP         AL,0x01 
0C5B    75 F0                     JNE         L$128 
0C5D    C7 46 E2 00 00            MOV         word ptr -0x1e[BP],0x0000 
0C62    EB 03                     JMP         L$133 
0C64                          L$132:
0C64    FF 46 E2                  INC         word ptr -0x1e[BP] 
0C67                          L$133:
0C67    8B 46 E2                  MOV         AX,word ptr -0x1e[BP] 
0C6A    3B 46 EE                  CMP         AX,word ptr -0x12[BP] 
0C6D    7D DE                     JGE         L$128 
0C6F    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
0C72    05 08 00                  ADD         AX,0x0008 
0C75    BA 43 02                  MOV         DX,0x0243 
0C78    52                        PUSH        DX 
0C79    BB 6C 00                  MOV         BX,offset L$215 
0C7C    B9 00 00                  MOV         CX,SurfVESA_DATA2 
0C7F    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
0C82    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
0C87    89 C1                     MOV         CX,AX 
0C89    8E DA                     MOV         DS,DX 
0C8B    8B 46 E4                  MOV         AX,word ptr -0x1c[BP] 
0C8E    03 46 E2                  ADD         AX,word ptr -0x1e[BP] 
0C91    BA 07 00                  MOV         DX,0x0007 
0C94    F7 EA                     IMUL        DX 
0C96    89 C6                     MOV         SI,AX 
0C98    01 CE                     ADD         SI,CX 
0C9A    16                        PUSH        SS 
0C9B    07                        POP         ES 
0C9C    8D 7E C4                  LEA         DI,-0x3c[BP] 
0C9F    A5                        MOVSW       
0CA0    A5                        MOVSW       
0CA1    A5                        MOVSW       
0CA2    A4                        MOVSB       
0CA3    8A 46 C4                  MOV         AL,byte ptr -0x3c[BP] 
0CA6    84 C0                     TEST        AL,AL 
0CA8    76 A3                     JBE         L$128 
0CAA    3C 04                     CMP         AL,0x04 
0CAC    77 9F                     JA          L$128 
0CAE    B8 4B 02                  MOV         AX,0x024b 
0CB1    50                        PUSH        AX 
0CB2    BB 87 00                  MOV         BX,offset L$216 
0CB5    B9 00 00                  MOV         CX,SurfVESA_DATA2 
0CB8    8C D2                     MOV         DX,SS 
0CBA    8D 46 C4                  LEA         AX,-0x3c[BP] 
0CBD    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
0CC2    B1 03                     MOV         CL,0x03 
0CC4    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
0CC7    D3 FB                     SAR         BX,CL 
0CC9    89 56 E0                  MOV         word ptr -0x20[BP],DX 
0CCC    01 D8                     ADD         AX,BX 
0CCE    89 46 F2                  MOV         word ptr -0xe[BP],AX 
0CD1    8B 4E DC                  MOV         CX,word ptr -0x24[BP] 
0CD4    80 E1 07                  AND         CL,0x07 
0CD7    B8 80 00                  MOV         AX,0x0080 
0CDA    D3 F8                     SAR         AX,CL 
0CDC    88 46 F4                  MOV         byte ptr -0xc[BP],AL 
0CDF    8B 46 10                  MOV         AX,word ptr 0x10[BP] 
0CE2    03 46 E2                  ADD         AX,word ptr -0x1e[BP] 
0CE5    D1 E0                     SHL         AX,0x01 
0CE7    D1 E0                     SHL         AX,0x01 
0CE9    8E 5E C0                  MOV         DS,word ptr -0x40[BP] 
0CEC    8B 5E C2                  MOV         BX,word ptr -0x3e[BP] 
0CEF    8B 5F 0E                  MOV         BX,word ptr 0xe[BX] 
0CF2    8B 76 C2                  MOV         SI,word ptr -0x3e[BP] 
0CF5    8E 5C 10                  MOV         DS,word ptr 0x10[SI] 
0CF8    01 C3                     ADD         BX,AX 
0CFA    31 C0                     XOR         AX,AX 
0CFC    8B 0F                     MOV         CX,word ptr [BX] 
0CFE    03 4E 0E                  ADD         CX,word ptr 0xe[BP] 
0D01    8B 5F 02                  MOV         BX,word ptr 0x2[BX] 
0D04    11 C3                     ADC         BX,AX 
0D06    89 4E EA                  MOV         word ptr -0x16[BP],CX 
0D09    89 5E EC                  MOV         word ptr -0x14[BP],BX 
0D0C    88 46 F8                  MOV         byte ptr -0x8[BP],AL 
0D0F    C6 46 FE 0F               MOV         byte ptr -0x2[BP],0x0f 
0D13    8E DA                     MOV         DS,DX 
0D15    8B 76 F2                  MOV         SI,word ptr -0xe[BP] 
0D18    8A 04                     MOV         AL,byte ptr [SI] 
0D1A    88 46 F6                  MOV         byte ptr -0xa[BP],AL 
0D1D    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
0D20    99                        CWD         
0D21    FF 46 F2                  INC         word ptr -0xe[BP] 
0D24    31 F6                     XOR         SI,SI 
0D26    29 C6                     SUB         SI,AX 
0D28    B8 01 00                  MOV         AX,0x0001 
0D2B    19 D0                     SBB         AX,DX 
0D2D    85 C0                     TEST        AX,AX 
0D2F    77 06                     JA          L$134 
0D31    75 63                     JNE         L$142 
0D33    39 F1                     CMP         CX,SI 
0D35    77 5F                     JA          L$142 
0D37                          L$134:
0D37    36 3B 1E 00 00            CMP         BX,word ptr SS:short unsigned far CurrentVESABank 
0D3C    74 0E                     JE          L$135 
0D3E    36 89 1E 00 00            MOV         word ptr SS:short unsigned far CurrentVESABank,BX 
0D43    89 DA                     MOV         DX,BX 
0D45    33 DB                     XOR         BX,BX 
0D47    B8 05 4F                  MOV         AX,0x4f05 
0D4A    CD 10                     INT         0x10 
0D4C                          L$135:
0D4C    8B 5E EA                  MOV         BX,word ptr -0x16[BP] 
0D4F    B8 00 A0                  MOV         AX,0xa000 
0D52    8E D8                     MOV         DS,AX 
0D54    30 E4                     XOR         AH,AH 
0D56    8E 46 E0                  MOV         ES,word ptr -0x20[BP] 
0D59    EB 20                     JMP         L$139 
0D5B                          L$136:
0D5B    8A 56 F8                  MOV         DL,byte ptr -0x8[BP] 
0D5E                          L$137:
0D5E    88 17                     MOV         byte ptr [BX],DL 
0D60    D0 6E F4                  SHR         byte ptr -0xc[BP],0x01 
0D63    43                        INC         BX 
0D64    80 7E F4 00               CMP         byte ptr -0xc[BP],0x00 
0D68    75 10                     JNE         L$138 
0D6A    C6 46 F4 80               MOV         byte ptr -0xc[BP],0x80 
0D6E    8B 76 F2                  MOV         SI,word ptr -0xe[BP] 
0D71    26 8A 14                  MOV         DL,byte ptr ES:[SI] 
0D74    88 56 F6                  MOV         byte ptr -0xa[BP],DL 
0D77    FF 46 F2                  INC         word ptr -0xe[BP] 
0D7A                          L$138:
0D7A    40                        INC         AX 
0D7B                          L$139:
0D7B    3B 46 F0                  CMP         AX,word ptr -0x10[BP] 
0D7E    7C 03                     JL          L$141 
0D80                          L$140:
0D80    E9 E1 FE                  JMP         L$132 
0D83                          L$141:
0D83    8A 4E F6                  MOV         CL,byte ptr -0xa[BP] 
0D86    30 ED                     XOR         CH,CH 
0D88    8A 56 F4                  MOV         DL,byte ptr -0xc[BP] 
0D8B    30 F6                     XOR         DH,DH 
0D8D    85 D1                     TEST        CX,DX 
0D8F    74 CA                     JE          L$136 
0D91    8A 56 FE                  MOV         DL,byte ptr -0x2[BP] 
0D94    EB C8                     JMP         L$137 
0D96                          L$142:
0D96    C7 46 DE 00 00            MOV         word ptr -0x22[BP],0x0000 
0D9B    EB 52                     JMP         L$147 
0D9D                          L$143:
0D9D    8A 46 F8                  MOV         AL,byte ptr -0x8[BP] 
0DA0    88 46 FA                  MOV         byte ptr -0x6[BP],AL 
0DA3    36 A1 00 00               MOV         AX,word ptr SS:short unsigned far CurrentVESABank 
0DA7    3B 46 EC                  CMP         AX,word ptr -0x14[BP] 
0DAA    74 10                     JE          L$144 
0DAC    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
0DAF    36 A3 00 00               MOV         word ptr SS:short unsigned far CurrentVESABank,AX 
0DB3    89 C2                     MOV         DX,AX 
0DB5    33 DB                     XOR         BX,BX 
0DB7    B8 05 4F                  MOV         AX,0x4f05 
0DBA    CD 10                     INT         0x10 
0DBC                          L$144:
0DBC    B8 00 A0                  MOV         AX,0xa000 
0DBF    8E D8                     MOV         DS,AX 
0DC1    8A 46 FA                  MOV         AL,byte ptr -0x6[BP] 
0DC4                          L$145:
0DC4    8B 5E EA                  MOV         BX,word ptr -0x16[BP] 
0DC7    88 07                     MOV         byte ptr [BX],AL 
0DC9    D0 6E F4                  SHR         byte ptr -0xc[BP],0x01 
0DCC    83 46 EA 01               ADD         word ptr -0x16[BP],0x0001 
0DD0    83 56 EC 00               ADC         word ptr -0x14[BP],0x0000 
0DD4    80 7E F4 00               CMP         byte ptr -0xc[BP],0x00 
0DD8    75 12                     JNE         L$146 
0DDA    C6 46 F4 80               MOV         byte ptr -0xc[BP],0x80 
0DDE    8E 5E E0                  MOV         DS,word ptr -0x20[BP] 
0DE1    8B 5E F2                  MOV         BX,word ptr -0xe[BP] 
0DE4    8A 07                     MOV         AL,byte ptr [BX] 
0DE6    88 46 F6                  MOV         byte ptr -0xa[BP],AL 
0DE9    FF 46 F2                  INC         word ptr -0xe[BP] 
0DEC                          L$146:
0DEC    FF 46 DE                  INC         word ptr -0x22[BP] 
0DEF                          L$147:
0DEF    8B 46 DE                  MOV         AX,word ptr -0x22[BP] 
0DF2    3B 46 F0                  CMP         AX,word ptr -0x10[BP] 
0DF5    7D 89                     JGE         L$140 
0DF7    8A 46 F6                  MOV         AL,byte ptr -0xa[BP] 
0DFA    30 E4                     XOR         AH,AH 
0DFC    8A 56 F4                  MOV         DL,byte ptr -0xc[BP] 
0DFF    30 F6                     XOR         DH,DH 
0E01    85 D0                     TEST        AX,DX 
0E03    74 98                     JE          L$143 
0E05    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
0E08    88 46 FC                  MOV         byte ptr -0x4[BP],AL 
0E0B    36 A1 00 00               MOV         AX,word ptr SS:short unsigned far CurrentVESABank 
0E0F    3B 46 EC                  CMP         AX,word ptr -0x14[BP] 
0E12    74 10                     JE          L$148 
0E14    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
0E17    36 A3 00 00               MOV         word ptr SS:short unsigned far CurrentVESABank,AX 
0E1B    89 C2                     MOV         DX,AX 
0E1D    33 DB                     XOR         BX,BX 
0E1F    B8 05 4F                  MOV         AX,0x4f05 
0E22    CD 10                     INT         0x10 
0E24                          L$148:
0E24    B8 00 A0                  MOV         AX,0xa000 
0E27    8E D8                     MOV         DS,AX 
0E29    8A 46 FC                  MOV         AL,byte ptr -0x4[BP] 
0E2C    EB 96                     JMP         L$145 

Routine Size: 995 bytes,    Routine Base: SurfVESA_TEXT + 0A4B

0E2E                          void far DrawSurface_8BPP_VESA::InvertRect( DrawContext far &, int, int, int, int ):
0E2E    56                        PUSH        SI 
0E2F    57                        PUSH        DI 
0E30    55                        PUSH        BP 
0E31    89 E5                     MOV         BP,SP 
0E33    83 EC 06                  SUB         SP,0x0006 
0E36    89 C6                     MOV         SI,AX 
0E38    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0E3B    8E D9                     MOV         DS,CX 
0E3D    8B 7E 0A                  MOV         DI,word ptr 0xa[BP] 
0E40    8B 4E 0C                  MOV         CX,word ptr 0xc[BP] 
0E43    03 7F 0C                  ADD         DI,word ptr 0xc[BX] 
0E46    03 4F 0E                  ADD         CX,word ptr 0xe[BX] 
0E49    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
0E4C    39 C7                     CMP         DI,AX 
0E4E    7D 08                     JGE         L$149 
0E50    29 F8                     SUB         AX,DI 
0E52    29 46 0E                  SUB         word ptr 0xe[BP],AX 
0E55    8B 7F 04                  MOV         DI,word ptr 0x4[BX] 
0E58                          L$149:
0E58    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
0E5B    39 C1                     CMP         CX,AX 
0E5D    7D 08                     JGE         L$150 
0E5F    29 C8                     SUB         AX,CX 
0E61    29 46 10                  SUB         word ptr 0x10[BP],AX 
0E64    8B 4F 06                  MOV         CX,word ptr 0x6[BX] 
0E67                          L$150:
0E67    8B 46 0E                  MOV         AX,word ptr 0xe[BP] 
0E6A    01 F8                     ADD         AX,DI 
0E6C    3B 47 08                  CMP         AX,word ptr 0x8[BX] 
0E6F    7E 08                     JLE         L$151 
0E71    8B 47 08                  MOV         AX,word ptr 0x8[BX] 
0E74    29 F8                     SUB         AX,DI 
0E76    89 46 0E                  MOV         word ptr 0xe[BP],AX 
0E79                          L$151:
0E79    8B 46 10                  MOV         AX,word ptr 0x10[BP] 
0E7C    01 C8                     ADD         AX,CX 
0E7E    3B 47 0A                  CMP         AX,word ptr 0xa[BX] 
0E81    7E 08                     JLE         L$152 
0E83    8B 47 0A                  MOV         AX,word ptr 0xa[BX] 
0E86    29 C8                     SUB         AX,CX 
0E88    89 46 10                  MOV         word ptr 0x10[BP],AX 
0E8B                          L$152:
0E8B    83 7E 0E 00               CMP         word ptr 0xe[BP],0x0000 
0E8F    7F 03                     JG          L$154 
0E91                          L$153:
0E91    E9 2C F7                  JMP         L$56 
0E94                          L$154:
0E94    83 7E 10 00               CMP         word ptr 0x10[BP],0x0000 
0E98    7E F7                     JLE         L$153 
0E9A                          L$155:
0E9A    83 7E 10 00               CMP         word ptr 0x10[BP],0x0000 
0E9E    74 F1                     JE          L$153 
0EA0    89 CB                     MOV         BX,CX 
0EA2    D1 E3                     SHL         BX,0x01 
0EA4    D1 E3                     SHL         BX,0x01 
0EA6    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0EA9    C5 44 0E                  LDS         AX,dword ptr 0xe[SI] 
0EAC    01 C3                     ADD         BX,AX 
0EAE    C7 46 FC 00 00            MOV         word ptr -0x4[BP],0x0000 
0EB3    8B 07                     MOV         AX,word ptr [BX] 
0EB5    01 F8                     ADD         AX,DI 
0EB7    8B 5F 02                  MOV         BX,word ptr 0x2[BX] 
0EBA    13 5E FC                  ADC         BX,word ptr -0x4[BP] 
0EBD    89 5E FA                  MOV         word ptr -0x6[BP],BX 
0EC0    8B 5E 0E                  MOV         BX,word ptr 0xe[BP] 
0EC3    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
0EC6    E8 00 00                  CALL        void far VESAInvertFast( VESAPtr, short unsigned ) 
0EC9    FF 4E 10                  DEC         word ptr 0x10[BP] 
0ECC    41                        INC         CX 
0ECD    EB CB                     JMP         L$155 

Routine Size: 161 bytes,    Routine Base: SurfVESA_TEXT + 0E2E

0ECF                          void far DrawSurface_8BPP_VESA::DrawScrollWidgetPart( char unsigned far *, int, int ):
0ECF    56                        PUSH        SI 
0ED0    55                        PUSH        BP 
0ED1    89 E5                     MOV         BP,SP 
0ED3    89 C6                     MOV         SI,AX 
0ED5    8E DA                     MOV         DS,DX 
0ED7    89 D8                     MOV         AX,BX 
0ED9    83 7E 0A 00               CMP         word ptr 0xa[BP],0x0000 
0EDD    7C 3A                     JL          L$156 
0EDF    8B 56 0A                  MOV         DX,word ptr 0xa[BP] 
0EE2    3B 54 06                  CMP         DX,word ptr 0x6[SI] 
0EE5    7D 32                     JGE         L$156 
0EE7    83 7E 08 00               CMP         word ptr 0x8[BP],0x0000 
0EEB    7C 2C                     JL          L$156 
0EED    8B 56 08                  MOV         DX,word ptr 0x8[BP] 
0EF0    83 C2 10                  ADD         DX,0x0010 
0EF3    3B 54 04                  CMP         DX,word ptr 0x4[SI] 
0EF6    7F 21                     JG          L$156 
0EF8    BA 10 00                  MOV         DX,0x0010 
0EFB    52                        PUSH        DX 
0EFC    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
0EFF    D1 E3                     SHL         BX,0x01 
0F01    D1 E3                     SHL         BX,0x01 
0F03    C5 54 0E                  LDS         DX,dword ptr 0xe[SI] 
0F06    01 D3                     ADD         BX,DX 
0F08    31 D2                     XOR         DX,DX 
0F0A    8B 37                     MOV         SI,word ptr [BX] 
0F0C    03 76 08                  ADD         SI,word ptr 0x8[BP] 
0F0F    13 57 02                  ADC         DX,word ptr 0x2[BX] 
0F12    89 C3                     MOV         BX,AX 
0F14    89 F0                     MOV         AX,SI 
0F16    E8 00 00                  CALL        void far VESAMemcpyToFast( VESAPtr, char unsigned const far *, short unsigned ) 
0F19                          L$156:
0F19    5D                        POP         BP 
0F1A                          L$157:
0F1A    5E                        POP         SI 
0F1B    CA 04 00                  RETF        0x0004 

Routine Size: 79 bytes,    Routine Base: SurfVESA_TEXT + 0ECF

0F1E                          void far DrawSurface_8BPP_VESA::VerticalScrollBar( DrawContext far &, int, int, int, int, int ):
0F1E    56                        PUSH        SI 
0F1F    57                        PUSH        DI 
0F20    55                        PUSH        BP 
0F21    89 E5                     MOV         BP,SP 
0F23    83 EC 0C                  SUB         SP,0x000c 
0F26    89 C6                     MOV         SI,AX 
0F28    89 D7                     MOV         DI,DX 
0F2A    8E D9                     MOV         DS,CX 
0F2C    8B 56 0E                  MOV         DX,word ptr 0xe[BP] 
0F2F    8B 46 12                  MOV         AX,word ptr 0x12[BP] 
0F32    8B 4F 0C                  MOV         CX,word ptr 0xc[BX] 
0F35    01 4E 0A                  ADD         word ptr 0xa[BP],CX 
0F38    8B 5F 0E                  MOV         BX,word ptr 0xe[BX] 
0F3B    01 5E 0C                  ADD         word ptr 0xc[BP],BX 
0F3E    85 D2                     TEST        DX,DX 
0F40    7F 03                     JG          L$158 
0F42    E9 32 F7                  JMP         L$62 
0F45                          L$158:
0F45    3D 0B 00                  CMP         AX,0x000b 
0F48    7D 03                     JGE         L$159 
0F4A    B8 0B 00                  MOV         AX,0x000b 
0F4D                          L$159:
0F4D    39 D0                     CMP         AX,DX 
0F4F    7E 02                     JLE         L$160 
0F51    89 D0                     MOV         AX,DX 
0F53                          L$160:
0F53    83 7E 10 00               CMP         word ptr 0x10[BP],0x0000 
0F57    7D 05                     JGE         L$161 
0F59    C7 46 10 00 00            MOV         word ptr 0x10[BP],0x0000 
0F5E                          L$161:
0F5E    89 D3                     MOV         BX,DX 
0F60    29 C3                     SUB         BX,AX 
0F62    3B 5E 10                  CMP         BX,word ptr 0x10[BP] 
0F65    7D 03                     JGE         L$162 
0F67    89 5E 10                  MOV         word ptr 0x10[BP],BX 
0F6A                          L$162:
0F6A    89 C3                     MOV         BX,AX 
0F6C    83 EB 0B                  SUB         BX,0x000b 
0F6F    89 D9                     MOV         CX,BX 
0F71    D1 F9                     SAR         CX,0x01 
0F73    89 4E FE                  MOV         word ptr -0x2[BP],CX 
0F76    29 CB                     SUB         BX,CX 
0F78    89 5E F8                  MOV         word ptr -0x8[BP],BX 
0F7B    2B 56 10                  SUB         DX,word ptr 0x10[BP] 
0F7E    29 C2                     SUB         DX,AX 
0F80    89 56 FA                  MOV         word ptr -0x6[BP],DX 
0F83                          L$163:
0F83    FF 4E 10                  DEC         word ptr 0x10[BP] 
0F86    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
0F89    40                        INC         AX 
0F8A    89 46 FC                  MOV         word ptr -0x4[BP],AX 
0F8D    83 7E 10 FF               CMP         word ptr 0x10[BP],0xffff 
0F91    74 18                     JE          L$164 
0F93    FF 76 0C                  PUSH        word ptr 0xc[BP] 
0F96    FF 76 0A                  PUSH        word ptr 0xa[BP] 
0F99    89 46 0C                  MOV         word ptr 0xc[BP],AX 
0F9C    BB 00 00                  MOV         BX,offset char unsigned far inner[] 
0F9F    8C D1                     MOV         CX,SS 
0FA1    89 F0                     MOV         AX,SI 
0FA3    89 FA                     MOV         DX,DI 
0FA5    0E                        PUSH        CS 
0FA6    E8 00 00                  CALL        void far DrawSurface_8BPP_VESA::DrawScrollWidgetPart( char unsigned far *, int, int ) 
0FA9    EB D8                     JMP         L$163 
0FAB                          L$164:
0FAB    FF 76 0C                  PUSH        word ptr 0xc[BP] 
0FAE    FF 76 0A                  PUSH        word ptr 0xa[BP] 
0FB1    BB 00 00                  MOV         BX,offset char unsigned far inner[] 
0FB4    8C D1                     MOV         CX,SS 
0FB6    89 F0                     MOV         AX,SI 
0FB8    89 FA                     MOV         DX,DI 
0FBA    0E                        PUSH        CS 
0FBB    E8 00 00                  CALL        void far DrawSurface_8BPP_VESA::DrawScrollWidgetPart( char unsigned far *, int, int ) 
0FBE    FF 76 FC                  PUSH        word ptr -0x4[BP] 
0FC1    FF 76 0A                  PUSH        word ptr 0xa[BP] 
0FC4    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
0FC7    40                        INC         AX 
0FC8    89 46 0C                  MOV         word ptr 0xc[BP],AX 
0FCB    BB 00 00                  MOV         BX,offset char unsigned far widgetEdge[] 
0FCE                          L$165:
0FCE    8C D1                     MOV         CX,SS 
0FD0    89 F0                     MOV         AX,SI 
0FD2    89 FA                     MOV         DX,DI 
0FD4    0E                        PUSH        CS 
0FD5    E8 00 00                  CALL        void far DrawSurface_8BPP_VESA::DrawScrollWidgetPart( char unsigned far *, int, int ) 
0FD8    FF 4E FE                  DEC         word ptr -0x2[BP] 
0FDB    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
0FDE    40                        INC         AX 
0FDF    89 46 F6                  MOV         word ptr -0xa[BP],AX 
0FE2    83 7E FE FF               CMP         word ptr -0x2[BP],0xffff 
0FE6    74 0E                     JE          L$166 
0FE8    FF 76 0C                  PUSH        word ptr 0xc[BP] 
0FEB    FF 76 0A                  PUSH        word ptr 0xa[BP] 
0FEE    89 46 0C                  MOV         word ptr 0xc[BP],AX 
0FF1    BB 00 00                  MOV         BX,offset char unsigned far widgetInner[] 
0FF4    EB D8                     JMP         L$165 
0FF6                          L$166:
0FF6    FF 76 0C                  PUSH        word ptr 0xc[BP] 
0FF9    FF 76 0A                  PUSH        word ptr 0xa[BP] 
0FFC    BB 00 00                  MOV         BX,offset char unsigned far widgetInner[] 
0FFF    8C D1                     MOV         CX,SS 
1001    89 F0                     MOV         AX,SI 
1003    89 FA                     MOV         DX,DI 
1005    0E                        PUSH        CS 
1006    E8 00 00                  CALL        void far DrawSurface_8BPP_VESA::DrawScrollWidgetPart( char unsigned far *, int, int ) 
1009    FF 76 F6                  PUSH        word ptr -0xa[BP] 
100C    FF 76 0A                  PUSH        word ptr 0xa[BP] 
100F    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
1012    40                        INC         AX 
1013    89 46 0C                  MOV         word ptr 0xc[BP],AX 
1016    BB 00 00                  MOV         BX,offset char unsigned far grab[] 
1019    8C D1                     MOV         CX,SS 
101B    89 F0                     MOV         AX,SI 
101D    89 FA                     MOV         DX,DI 
101F    0E                        PUSH        CS 
1020    E8 00 00                  CALL        void far DrawSurface_8BPP_VESA::DrawScrollWidgetPart( char unsigned far *, int, int ) 
1023    FF 76 0C                  PUSH        word ptr 0xc[BP] 
1026    FF 76 0A                  PUSH        word ptr 0xa[BP] 
1029    FF 46 0C                  INC         word ptr 0xc[BP] 
102C    BB 00 00                  MOV         BX,offset char unsigned far widgetInner[] 
102F    8C D1                     MOV         CX,SS 
1031    89 F0                     MOV         AX,SI 
1033    89 FA                     MOV         DX,DI 
1035    0E                        PUSH        CS 
1036    E8 00 00                  CALL        void far DrawSurface_8BPP_VESA::DrawScrollWidgetPart( char unsigned far *, int, int ) 
1039    FF 76 0C                  PUSH        word ptr 0xc[BP] 
103C    FF 76 0A                  PUSH        word ptr 0xa[BP] 
103F    FF 46 0C                  INC         word ptr 0xc[BP] 
1042    BB 00 00                  MOV         BX,offset char unsigned far grab[] 
1045    8C D1                     MOV         CX,SS 
1047    89 F0                     MOV         AX,SI 
1049    89 FA                     MOV         DX,DI 
104B    0E                        PUSH        CS 
104C    E8 00 00                  CALL        void far DrawSurface_8BPP_VESA::DrawScrollWidgetPart( char unsigned far *, int, int ) 
104F    FF 76 0C                  PUSH        word ptr 0xc[BP] 
1052    FF 76 0A                  PUSH        word ptr 0xa[BP] 
1055    FF 46 0C                  INC         word ptr 0xc[BP] 
1058    BB 00 00                  MOV         BX,offset char unsigned far widgetInner[] 
105B    8C D1                     MOV         CX,SS 
105D    89 F0                     MOV         AX,SI 
105F    89 FA                     MOV         DX,DI 
1061    0E                        PUSH        CS 
1062    E8 00 00                  CALL        void far DrawSurface_8BPP_VESA::DrawScrollWidgetPart( char unsigned far *, int, int ) 
1065    FF 76 0C                  PUSH        word ptr 0xc[BP] 
1068    FF 76 0A                  PUSH        word ptr 0xa[BP] 
106B    FF 46 0C                  INC         word ptr 0xc[BP] 
106E    BB 00 00                  MOV         BX,offset char unsigned far grab[] 
1071    8C D1                     MOV         CX,SS 
1073    89 F0                     MOV         AX,SI 
1075    89 FA                     MOV         DX,DI 
1077    0E                        PUSH        CS 
1078    E8 00 00                  CALL        void far DrawSurface_8BPP_VESA::DrawScrollWidgetPart( char unsigned far *, int, int ) 
107B    FF 76 0C                  PUSH        word ptr 0xc[BP] 
107E    FF 76 0A                  PUSH        word ptr 0xa[BP] 
1081    FF 46 0C                  INC         word ptr 0xc[BP] 
1084                          L$167:
1084    BB 00 00                  MOV         BX,offset char unsigned far widgetInner[] 
1087    8C D1                     MOV         CX,SS 
1089    89 F0                     MOV         AX,SI 
108B    89 FA                     MOV         DX,DI 
108D    0E                        PUSH        CS 
108E    E8 00 00                  CALL        void far DrawSurface_8BPP_VESA::DrawScrollWidgetPart( char unsigned far *, int, int ) 
1091    FF 4E F8                  DEC         word ptr -0x8[BP] 
1094    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
1097    40                        INC         AX 
1098    89 46 F4                  MOV         word ptr -0xc[BP],AX 
109B    83 7E F8 FF               CMP         word ptr -0x8[BP],0xffff 
109F    74 0B                     JE          L$168 
10A1    FF 76 0C                  PUSH        word ptr 0xc[BP] 
10A4    FF 76 0A                  PUSH        word ptr 0xa[BP] 
10A7    89 46 0C                  MOV         word ptr 0xc[BP],AX 
10AA    EB D8                     JMP         L$167 
10AC                          L$168:
10AC    FF 76 0C                  PUSH        word ptr 0xc[BP] 
10AF    FF 76 0A                  PUSH        word ptr 0xa[BP] 
10B2    BB 00 00                  MOV         BX,offset char unsigned far widgetEdge[] 
10B5    8C D1                     MOV         CX,SS 
10B7    89 F0                     MOV         AX,SI 
10B9    89 FA                     MOV         DX,DI 
10BB    0E                        PUSH        CS 
10BC    E8 00 00                  CALL        void far DrawSurface_8BPP_VESA::DrawScrollWidgetPart( char unsigned far *, int, int ) 
10BF    FF 76 F4                  PUSH        word ptr -0xc[BP] 
10C2    FF 76 0A                  PUSH        word ptr 0xa[BP] 
10C5    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
10C8    40                        INC         AX 
10C9    89 46 0C                  MOV         word ptr 0xc[BP],AX 
10CC                          L$169:
10CC    BB 00 00                  MOV         BX,offset char unsigned far inner[] 
10CF    8C D1                     MOV         CX,SS 
10D1    89 F0                     MOV         AX,SI 
10D3    89 FA                     MOV         DX,DI 
10D5    0E                        PUSH        CS 
10D6    E8 00 00                  CALL        void far DrawSurface_8BPP_VESA::DrawScrollWidgetPart( char unsigned far *, int, int ) 
10D9    FF 4E FA                  DEC         word ptr -0x6[BP] 
10DC    83 7E FA FF               CMP         word ptr -0x6[BP],0xffff 
10E0    75 03                     JNE         L$170 
10E2    E9 92 F5                  JMP         L$62 
10E5                          L$170:
10E5    FF 76 0C                  PUSH        word ptr 0xc[BP] 
10E8    FF 76 0A                  PUSH        word ptr 0xa[BP] 
10EB    FF 46 0C                  INC         word ptr 0xc[BP] 
10EE    EB DC                     JMP         L$169 

Routine Size: 466 bytes,    Routine Base: SurfVESA_TEXT + 0F1E

10F0                          void far DrawSurface_8BPP_VESA::Clear():
10F0    53                        PUSH        BX 
10F1    51                        PUSH        CX 
10F2    56                        PUSH        SI 
10F3    57                        PUSH        DI 
10F4    55                        PUSH        BP 
10F5    89 E5                     MOV         BP,SP 
10F7    83 EC 08                  SUB         SP,0x0008 
10FA    89 C6                     MOV         SI,AX 
10FC    89 56 FC                  MOV         word ptr -0x4[BP],DX 
10FF    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
1104    8A 47 08                  MOV         AL,byte ptr 0x8[BX] 
1107    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
110A    31 FF                     XOR         DI,DI 
110C    EB 2C                     JMP         L$172 
110E                          L$171:
110E    8B 44 04                  MOV         AX,word ptr 0x4[SI] 
1111    89 46 F8                  MOV         word ptr -0x8[BP],AX 
1114    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
1117    30 E4                     XOR         AH,AH 
1119    89 FB                     MOV         BX,DI 
111B    D1 E3                     SHL         BX,0x01 
111D    D1 E3                     SHL         BX,0x01 
111F    C5 54 0E                  LDS         DX,dword ptr 0xe[SI] 
1122    01 D3                     ADD         BX,DX 
1124    8B 17                     MOV         DX,word ptr [BX] 
1126    8B 5F 02                  MOV         BX,word ptr 0x2[BX] 
1129    89 5E FA                  MOV         word ptr -0x6[BP],BX 
112C    8B 4E F8                  MOV         CX,word ptr -0x8[BP] 
112F    89 C3                     MOV         BX,AX 
1131    89 D0                     MOV         AX,DX 
1133    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
1136    E8 00 00                  CALL        void far VESAMemsetFast( VESAPtr, char unsigned, short unsigned ) 
1139    47                        INC         DI 
113A                          L$172:
113A    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
113D    3B 7C 06                  CMP         DI,word ptr 0x6[SI] 
1140    7C CC                     JL          L$171 
1142                          L$173:
1142    89 EC                     MOV         SP,BP 
1144    5D                        POP         BP 
1145    5F                        POP         DI 
1146    5E                        POP         SI 
1147    59                        POP         CX 
1148    5B                        POP         BX 
1149    CB                        RETF        

Routine Size: 90 bytes,    Routine Base: SurfVESA_TEXT + 10F0

114A                          void far DrawSurface_8BPP_VESA::ScrollScreen( int, int, int, int ):
114A    56                        PUSH        SI 
114B    57                        PUSH        DI 
114C    55                        PUSH        BP 
114D    89 E5                     MOV         BP,SP 
114F    83 EC 12                  SUB         SP,0x0012 
1152    89 C6                     MOV         SI,AX 
1154    89 56 FE                  MOV         word ptr -0x2[BP],DX 
1157    89 5E FC                  MOV         word ptr -0x4[BP],BX 
115A    89 4E FA                  MOV         word ptr -0x6[BP],CX 
115D    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
1160    85 C0                     TEST        AX,AX 
1162    7E 5F                     JLE         L$176 
1164    89 DF                     MOV         DI,BX 
1166    EB 54                     JMP         L$175 
1168                          L$174:
1168    8B 5E 0C                  MOV         BX,word ptr 0xc[BP] 
116B    01 FB                     ADD         BX,DI 
116D    D1 E3                     SHL         BX,0x01 
116F    D1 E3                     SHL         BX,0x01 
1171    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1174    C5 44 0E                  LDS         AX,dword ptr 0xe[SI] 
1177    01 C3                     ADD         BX,AX 
1179    8B 0F                     MOV         CX,word ptr [BX] 
117B    89 4E F0                  MOV         word ptr -0x10[BP],CX 
117E    8B 4F 02                  MOV         CX,word ptr 0x2[BX] 
1181    89 FB                     MOV         BX,DI 
1183    D1 E3                     SHL         BX,0x01 
1185    D1 E3                     SHL         BX,0x01 
1187    01 C3                     ADD         BX,AX 
1189    8B 07                     MOV         AX,word ptr [BX] 
118B    89 46 F8                  MOV         word ptr -0x8[BP],AX 
118E    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
1191    89 46 EE                  MOV         word ptr -0x12[BP],AX 
1194    FF 76 0A                  PUSH        word ptr 0xa[BP] 
1197    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
119A    8B 44 12                  MOV         AX,word ptr 0x12[SI] 
119D    8B 54 14                  MOV         DX,word ptr 0x14[SI] 
11A0    8B 5E F0                  MOV         BX,word ptr -0x10[BP] 
11A3    E8 00 00                  CALL        void far VESAMemcpyFromFast( char unsigned far *, VESAPtr, short unsigned ) 
11A6    FF 76 0A                  PUSH        word ptr 0xa[BP] 
11A9    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
11AC    8B 5C 12                  MOV         BX,word ptr 0x12[SI] 
11AF    8B 4C 14                  MOV         CX,word ptr 0x14[SI] 
11B2    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
11B5    8B 56 EE                  MOV         DX,word ptr -0x12[BP] 
11B8    E8 00 00                  CALL        void far VESAMemcpyToFast( VESAPtr, char unsigned const far *, short unsigned ) 
11BB    47                        INC         DI 
11BC                          L$175:
11BC    3B 7E FA                  CMP         DI,word ptr -0x6[BP] 
11BF    7C A7                     JL          L$174 
11C1    EB 5F                     JMP         L$179 
11C3                          L$176:
11C3    7D 5D                     JGE         L$179 
11C5    89 CF                     MOV         DI,CX 
11C7    EB 53                     JMP         L$178 
11C9                          L$177:
11C9    8B 5E 0C                  MOV         BX,word ptr 0xc[BP] 
11CC    01 FB                     ADD         BX,DI 
11CE    D1 E3                     SHL         BX,0x01 
11D0    D1 E3                     SHL         BX,0x01 
11D2    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
11D5    C5 44 0E                  LDS         AX,dword ptr 0xe[SI] 
11D8    01 C3                     ADD         BX,AX 
11DA    8B 0F                     MOV         CX,word ptr [BX] 
11DC    89 4E F2                  MOV         word ptr -0xe[BP],CX 
11DF    8B 4F 02                  MOV         CX,word ptr 0x2[BX] 
11E2    89 FB                     MOV         BX,DI 
11E4    D1 E3                     SHL         BX,0x01 
11E6    D1 E3                     SHL         BX,0x01 
11E8    01 C3                     ADD         BX,AX 
11EA    8B 07                     MOV         AX,word ptr [BX] 
11EC    89 46 F4                  MOV         word ptr -0xc[BP],AX 
11EF    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
11F2    89 46 F6                  MOV         word ptr -0xa[BP],AX 
11F5    FF 76 0A                  PUSH        word ptr 0xa[BP] 
11F8    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
11FB    8B 44 12                  MOV         AX,word ptr 0x12[SI] 
11FE    8B 54 14                  MOV         DX,word ptr 0x14[SI] 
1201    8B 5E F2                  MOV         BX,word ptr -0xe[BP] 
1204    E8 00 00                  CALL        void far VESAMemcpyFromFast( char unsigned far *, VESAPtr, short unsigned ) 
1207    FF 76 0A                  PUSH        word ptr 0xa[BP] 
120A    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
120D    8B 5C 12                  MOV         BX,word ptr 0x12[SI] 
1210    8B 4C 14                  MOV         CX,word ptr 0x14[SI] 
1213    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
1216    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
1219    E8 00 00                  CALL        void far VESAMemcpyToFast( VESAPtr, char unsigned const far *, short unsigned ) 
121C                          L$178:
121C    4F                        DEC         DI 
121D    3B 7E FC                  CMP         DI,word ptr -0x4[BP] 
1220    7D A7                     JGE         L$177 
1222                          L$179:
1222    89 EC                     MOV         SP,BP 
1224    5D                        POP         BP 
1225    5F                        POP         DI 
1226    E9 F1 FC                  JMP         L$157 

Routine Size: 223 bytes,    Routine Base: SurfVESA_TEXT + 114A

1229                          void far DrawSurface_8BPP_VESA::DrawCursor( MouseCursorData far *, int, int ):
1229    56                        PUSH        SI 
122A    57                        PUSH        DI 
122B    55                        PUSH        BP 
122C    89 E5                     MOV         BP,SP 
122E    83 EC 22                  SUB         SP,0x0022 
1231    50                        PUSH        AX 
1232    52                        PUSH        DX 
1233    89 DE                     MOV         SI,BX 
1235    89 4E EE                  MOV         word ptr -0x12[BP],CX 
1238    8E DA                     MOV         DS,DX 
123A    89 C3                     MOV         BX,AX 
123C    8B 5F 0A                  MOV         BX,word ptr 0xa[BX] 
123F    89 C7                     MOV         DI,AX 
1241    8E 5D 0C                  MOV         DS,word ptr 0xc[DI] 
1244    FF 5F 28                  CALL        dword ptr 0x28[BX] 
1247    8E D9                     MOV         DS,CX 
1249    8B 44 40                  MOV         AX,word ptr 0x40[SI] 
124C    29 46 0A                  SUB         word ptr 0xa[BP],AX 
124F    8B 44 42                  MOV         AX,word ptr 0x42[SI] 
1252    29 46 0C                  SUB         word ptr 0xc[BP],AX 
1255    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
1258    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
125B    89 FB                     MOV         BX,DI 
125D    89 87 16 01               MOV         word ptr 0x116[BX],AX 
1261    85 C0                     TEST        AX,AX 
1263    7D 06                     JGE         L$180 
1265    C7 87 16 01 00 00         MOV         word ptr 0x116[BX],0x0000 
126B                          L$180:
126B    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
126E    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
1271    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
1274    2D 10 00                  SUB         AX,0x0010 
1277    3B 87 16 01               CMP         AX,word ptr 0x116[BX] 
127B    7D 04                     JGE         L$181 
127D    89 87 16 01               MOV         word ptr 0x116[BX],AX 
1281                          L$181:
1281    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
1284    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
1287    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
128A    89 87 18 01               MOV         word ptr 0x118[BX],AX 
128E    85 C0                     TEST        AX,AX 
1290    7D 06                     JGE         L$182 
1292    C7 87 18 01 00 00         MOV         word ptr 0x118[BX],0x0000 
1298                          L$182:
1298    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
129B    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
129E    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
12A1    2D 10 00                  SUB         AX,0x0010 
12A4    3B 87 18 01               CMP         AX,word ptr 0x118[BX] 
12A8    7D 04                     JGE         L$183 
12AA    89 87 18 01               MOV         word ptr 0x118[BX],AX 
12AE                          L$183:
12AE    8B 46 DA                  MOV         AX,word ptr -0x26[BP] 
12B1    89 46 DE                  MOV         word ptr -0x22[BP],AX 
12B4    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
12B7    83 C3 16                  ADD         BX,0x0016 
12BA    89 5E EC                  MOV         word ptr -0x14[BP],BX 
12BD    C7 46 F2 00 00            MOV         word ptr -0xe[BP],0x0000 
12C2    8B 7E DC                  MOV         DI,word ptr -0x24[BP] 
12C5                          L$184:
12C5    B8 10 00                  MOV         AX,0x0010 
12C8    50                        PUSH        AX 
12C9    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
12CC    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
12CF    8B 87 18 01               MOV         AX,word ptr 0x118[BX] 
12D3    03 46 F2                  ADD         AX,word ptr -0xe[BP] 
12D6    D1 E0                     SHL         AX,0x01 
12D8    D1 E0                     SHL         AX,0x01 
12DA    8B 5F 0E                  MOV         BX,word ptr 0xe[BX] 
12DD    8E 5D 10                  MOV         DS,word ptr 0x10[DI] 
12E0    01 C3                     ADD         BX,AX 
12E2    8E 46 DA                  MOV         ES,word ptr -0x26[BP] 
12E5    26 8B 85 16 01            MOV         AX,word ptr ES:0x116[DI] 
12EA    31 C9                     XOR         CX,CX 
12EC    03 07                     ADD         AX,word ptr [BX] 
12EE    13 4F 02                  ADC         CX,word ptr 0x2[BX] 
12F1    89 C3                     MOV         BX,AX 
12F3    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
12F6    8B 56 DE                  MOV         DX,word ptr -0x22[BP] 
12F9    E8 00 00                  CALL        void far VESAMemcpyFromFast( char unsigned far *, VESAPtr, short unsigned ) 
12FC    83 46 EC 10               ADD         word ptr -0x14[BP],0x0010 
1300    FF 46 F2                  INC         word ptr -0xe[BP] 
1303    83 7E F2 10               CMP         word ptr -0xe[BP],0x0010 
1307    7C BC                     JL          L$184 
1309    C7 46 EA 10 00            MOV         word ptr -0x16[BP],0x0010 
130E    89 76 F0                  MOV         word ptr -0x10[BP],SI 
1311    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
1314    89 46 E2                  MOV         word ptr -0x1e[BP],AX 
1317    C7 46 E6 00 00            MOV         word ptr -0x1a[BP],0x0000 
131C    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
131F    85 C0                     TEST        AX,AX 
1321    7D 0B                     JGE         L$185 
1323    89 46 E6                  MOV         word ptr -0x1a[BP],AX 
1326    F7 5E E6                  NEG         word ptr -0x1a[BP] 
1329    C7 46 0A 00 00            MOV         word ptr 0xa[BP],0x0000 
132E                          L$185:
132E    FF 4E EA                  DEC         word ptr -0x16[BP] 
1331    83 7E EA FF               CMP         word ptr -0x16[BP],0xffff 
1335    75 03                     JNE         L$187 
1337                          L$186:
1337    E9 E8 FE                  JMP         L$179 
133A                          L$187:
133A    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
133D    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
1340    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
1343    3B 47 06                  CMP         AX,word ptr 0x6[BX] 
1346    7D EF                     JGE         L$186 
1348    85 C0                     TEST        AX,AX 
134A    7C 6D                     JL          L$189 
134C    89 C3                     MOV         BX,AX 
134E    D1 E3                     SHL         BX,0x01 
1350    D1 E3                     SHL         BX,0x01 
1352    8B 76 DC                  MOV         SI,word ptr -0x24[BP] 
1355    C5 44 0E                  LDS         AX,dword ptr 0xe[SI] 
1358    01 C3                     ADD         BX,AX 
135A    31 D2                     XOR         DX,DX 
135C    8B 07                     MOV         AX,word ptr [BX] 
135E    03 46 0A                  ADD         AX,word ptr 0xa[BP] 
1361    13 57 02                  ADC         DX,word ptr 0x2[BX] 
1364    89 46 F4                  MOV         word ptr -0xc[BP],AX 
1367    89 56 F6                  MOV         word ptr -0xa[BP],DX 
136A    C7 46 FC 00 80            MOV         word ptr -0x4[BP],0x8000 
136F    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
1372    8B 5E F0                  MOV         BX,word ptr -0x10[BP] 
1375    8B 1F                     MOV         BX,word ptr [BX] 
1377    89 5E E4                  MOV         word ptr -0x1c[BP],BX 
137A    8B 5E F0                  MOV         BX,word ptr -0x10[BP] 
137D    8B 5F 20                  MOV         BX,word ptr 0x20[BX] 
1380    89 5E E0                  MOV         word ptr -0x20[BP],BX 
1383    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
1386    89 5E FA                  MOV         word ptr -0x6[BP],BX 
1389    8B 5E E6                  MOV         BX,word ptr -0x1a[BP] 
138C    89 5E F8                  MOV         word ptr -0x8[BP],BX 
138F    3D F0 FF                  CMP         AX,0xfff0 
1392    77 64                     JA          L$196 
1394    36 3B 16 00 00            CMP         DX,word ptr SS:short unsigned far CurrentVESABank 
1399    74 0C                     JE          L$188 
139B    36 89 16 00 00            MOV         word ptr SS:short unsigned far CurrentVESABank,DX 
13A0    33 DB                     XOR         BX,BX 
13A2    B8 05 4F                  MOV         AX,0x4f05 
13A5    CD 10                     INT         0x10 
13A7                          L$188:
13A7    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
13AA    B8 00 A0                  MOV         AX,0xa000 
13AD    8E D8                     MOV         DS,AX 
13AF    31 D2                     XOR         DX,DX 
13B1    8E 46 DA                  MOV         ES,word ptr -0x26[BP] 
13B4    8B 76 DC                  MOV         SI,word ptr -0x24[BP] 
13B7    EB 0C                     JMP         L$191 
13B9                          L$189:
13B9    E9 B7 00                  JMP         L$204 
13BC                          L$190:
13BC    D1 6E FC                  SHR         word ptr -0x4[BP],0x01 
13BF    42                        INC         DX 
13C0    83 FA 10                  CMP         DX,0x0010 
13C3    7D F4                     JGE         L$189 
13C5                          L$191:
13C5    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
13C8    26 3B 44 04               CMP         AX,word ptr ES:0x4[SI] 
13CC    7D EB                     JGE         L$189 
13CE    83 7E F8 00               CMP         word ptr -0x8[BP],0x0000 
13D2    74 05                     JE          L$192 
13D4    FF 4E F8                  DEC         word ptr -0x8[BP] 
13D7    EB E3                     JMP         L$190 
13D9                          L$192:
13D9    8B 46 E4                  MOV         AX,word ptr -0x1c[BP] 
13DC    85 46 FC                  TEST        word ptr -0x4[BP],AX 
13DF    75 11                     JNE         L$195 
13E1    8B 46 E0                  MOV         AX,word ptr -0x20[BP] 
13E4    85 46 FC                  TEST        word ptr -0x4[BP],AX 
13E7    74 05                     JE          L$193 
13E9    B8 0F 00                  MOV         AX,0x000f 
13EC    EB 02                     JMP         L$194 
13EE                          L$193:
13EE    31 C0                     XOR         AX,AX 
13F0                          L$194:
13F0    88 07                     MOV         byte ptr [BX],AL 
13F2                          L$195:
13F2    FF 46 FA                  INC         word ptr -0x6[BP] 
13F5    43                        INC         BX 
13F6    EB C4                     JMP         L$190 
13F8                          L$196:
13F8    C7 46 E8 00 00            MOV         word ptr -0x18[BP],0x0000 
13FD    EB 5B                     JMP         L$203 
13FF                          L$197:
13FF    85 C0                     TEST        AX,AX 
1401    7C 40                     JL          L$201 
1403    8B 46 E4                  MOV         AX,word ptr -0x1c[BP] 
1406    85 46 FC                  TEST        word ptr -0x4[BP],AX 
1409    75 38                     JNE         L$201 
140B    8B 46 E0                  MOV         AX,word ptr -0x20[BP] 
140E    85 46 FC                  TEST        word ptr -0x4[BP],AX 
1411    74 05                     JE          L$198 
1413    B8 0F 00                  MOV         AX,0x000f 
1416    EB 02                     JMP         L$199 
1418                          L$198:
1418    31 C0                     XOR         AX,AX 
141A                          L$199:
141A    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
141D    36 A1 00 00               MOV         AX,word ptr SS:short unsigned far CurrentVESABank 
1421    3B 46 F6                  CMP         AX,word ptr -0xa[BP] 
1424    74 10                     JE          L$200 
1426    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
1429    36 A3 00 00               MOV         word ptr SS:short unsigned far CurrentVESABank,AX 
142D    89 C2                     MOV         DX,AX 
142F    33 DB                     XOR         BX,BX 
1431    B8 05 4F                  MOV         AX,0x4f05 
1434    CD 10                     INT         0x10 
1436                          L$200:
1436    B8 00 A0                  MOV         AX,0xa000 
1439    8E D8                     MOV         DS,AX 
143B    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
143E    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
1441    88 07                     MOV         byte ptr [BX],AL 
1443                          L$201:
1443    FF 46 FA                  INC         word ptr -0x6[BP] 
1446    83 46 F4 01               ADD         word ptr -0xc[BP],0x0001 
144A    83 56 F6 00               ADC         word ptr -0xa[BP],0x0000 
144E                          L$202:
144E    D1 6E FC                  SHR         word ptr -0x4[BP],0x01 
1451    FF 46 E8                  INC         word ptr -0x18[BP] 
1454    83 7E E8 10               CMP         word ptr -0x18[BP],0x0010 
1458    7D 19                     JGE         L$204 
145A                          L$203:
145A    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
145D    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
1460    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
1463    3B 47 04                  CMP         AX,word ptr 0x4[BX] 
1466    7D 0B                     JGE         L$204 
1468    83 7E F8 00               CMP         word ptr -0x8[BP],0x0000 
146C    74 91                     JE          L$197 
146E    FF 4E F8                  DEC         word ptr -0x8[BP] 
1471    EB DB                     JMP         L$202 
1473                          L$204:
1473    83 46 F0 02               ADD         word ptr -0x10[BP],0x0002 
1477    FF 46 0C                  INC         word ptr 0xc[BP] 
147A    E9 B1 FE                  JMP         L$185 

Routine Size: 596 bytes,    Routine Base: SurfVESA_TEXT + 1229

147D                          void far DrawSurface_8BPP_VESA::HideCursor():
147D    53                        PUSH        BX 
147E    51                        PUSH        CX 
147F    56                        PUSH        SI 
1480    57                        PUSH        DI 
1481    55                        PUSH        BP 
1482    89 E5                     MOV         BP,SP 
1484    83 EC 06                  SUB         SP,0x0006 
1487    89 C6                     MOV         SI,AX 
1489    89 56 FE                  MOV         word ptr -0x2[BP],DX 
148C    8E DA                     MOV         DS,DX 
148E    83 BC 16 01 00            CMP         word ptr 0x116[SI],0x0000 
1493    7D 03                     JGE         L$206 
1495                          L$205:
1495    E9 AA FC                  JMP         L$173 
1498                          L$206:
1498    89 56 FC                  MOV         word ptr -0x4[BP],DX 
149B    05 16 00                  ADD         AX,0x0016 
149E    89 46 FA                  MOV         word ptr -0x6[BP],AX 
14A1    31 FF                     XOR         DI,DI 
14A3                          L$207:
14A3    B8 10 00                  MOV         AX,0x0010 
14A6    50                        PUSH        AX 
14A7    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
14AA    8B 84 18 01               MOV         AX,word ptr 0x118[SI] 
14AE    01 F8                     ADD         AX,DI 
14B0    D1 E0                     SHL         AX,0x01 
14B2    D1 E0                     SHL         AX,0x01 
14B4    C5 5C 0E                  LDS         BX,dword ptr 0xe[SI] 
14B7    01 C3                     ADD         BX,AX 
14B9    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
14BC    26 8B 84 16 01            MOV         AX,word ptr ES:0x116[SI] 
14C1    31 D2                     XOR         DX,DX 
14C3    03 07                     ADD         AX,word ptr [BX] 
14C5    13 57 02                  ADC         DX,word ptr 0x2[BX] 
14C8    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
14CB    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
14CE    E8 00 00                  CALL        void far VESAMemcpyToFast( VESAPtr, char unsigned const far *, short unsigned ) 
14D1    83 46 FA 10               ADD         word ptr -0x6[BP],0x0010 
14D5    47                        INC         DI 
14D6    83 FF 10                  CMP         DI,0x0010 
14D9    7C C8                     JL          L$207 
14DB    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
14DE    C7 84 16 01 FF FF         MOV         word ptr 0x116[SI],0xffff 
14E4    EB AF                     JMP         L$205 

Routine Size: 105 bytes,    Routine Base: SurfVESA_TEXT + 147D

No disassembly errors

List of external references

SYMBOL
-------
char unsigned far grab[]1017 1043 106F 
char unsigned far inner[]
			0F9D 0FB2 10CD 
char unsigned far widgetEdge[]
			0FCC 10B3 
char unsigned far widgetInner[]
			0FF2 0FFD 102D 1059 1085 
memcpy_			02BA 
short unsigned far CurrentVESABank
			0050 005C 009C 00A8 0151 015D 01A4 01B0 024D 0259 0294 02A0 0316 0322 0354 0360 0589 0595 087B 0882 09B9 09C5 0D3A 0D41 0DA5 0DB1 0E0D 0E19 1397 139E 141F 142B 
VideoDriver far * far Platform::video
			1102 
void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned )
			0B2C 0B83 0BCD 0C26 0C83 0CBE 
void far * far operator new []( int unsigned )
			0439 044A 
void far DrawSurface_8BPP_VESA::DrawScrollWidgetPart( char unsigned far *, int, int )
			0FA7 0FBC 0FD6 1007 1021 1037 104D 1063 1079 108F 10BD 10D7 
void far VESAInvertFast( VESAPtr, short unsigned )
			0EC7 
void far VESAMemcpyFromFast( char unsigned far *, VESAPtr, short unsigned )
			11A4 1205 12FA 
void far VESAMemcpyToFast( VESAPtr, char unsigned const far *, short unsigned )
			03F8 0B62 0F17 11B9 121A 14CF 
void far VESAMemcpyTransparent8Fast( VESAPtr, char unsigned const far *, short unsigned )
			0C05 
void far VESAMemsetFast( VESAPtr, char unsigned, short unsigned )
			04FC 066F 1137 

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
0000                          L$208:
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
0000                          L$209:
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
0000                          L$210:
0000                          void far DrawSurface::HideCursor():
0000    CB                        RETF        

Routine Size: 1 bytes,    Routine Base: W?HideCursor$:DrawSurface$f()v + 0000

No disassembly errors

List of external references

SYMBOL
-------

Segment: SurfVESA_DATA2 BYTE USE16 000000A2 bytes
0000                          L$211:
0000    2E 2E 5C 2E 2E 5C 73 72 63 5C 44 4F 53 5C 53 75 ..\..\src\DOS\Su
0010    72 66 56 45 53 41 2E 63 70 70 00                rfVESA.cpp.
001B                          L$212:
001B    2E 2E 5C 2E 2E 5C 73 72 63 5C 44 4F 53 5C 53 75 ..\..\src\DOS\Su
002B    72 66 56 45 53 41 2E 63 70 70 00                rfVESA.cpp.
0036                          L$213:
0036    2E 2E 5C 2E 2E 5C 73 72 63 5C 44 4F 53 5C 53 75 ..\..\src\DOS\Su
0046    72 66 56 45 53 41 2E 63 70 70 00                rfVESA.cpp.
0051                          L$214:
0051    2E 2E 5C 2E 2E 5C 73 72 63 5C 44 4F 53 5C 53 75 ..\..\src\DOS\Su
0061    72 66 56 45 53 41 2E 63 70 70 00                rfVESA.cpp.
006C                          L$215:
006C    2E 2E 5C 2E 2E 5C 73 72 63 5C 44 4F 53 5C 53 75 ..\..\src\DOS\Su
007C    72 66 56 45 53 41 2E 63 70 70 00                rfVESA.cpp.
0087                          L$216:
0087    2E 2E 5C 2E 2E 5C 73 72 63 5C 44 4F 53 5C 53 75 ..\..\src\DOS\Su
0097    72 66 56 45 53 41 2E 63 70 70 00                rfVESA.cpp.

Comdat: void (far * const far __vftbl[])() SEGMENT ANY 'SurfVESA_DATA1' 00000030 bytes
0000                          void (far * const far __vftbl[])():
0000    00 00 00 00                                     ....
0004                          L$217:
0004    00 00 00 00                                     DD	void far DrawSurface::Clear()
0008    00 00 00 00                                     DD	void far DrawSurface::HLine( DrawContext far &, int, int, int, char unsigned )
000C    00 00 00 00                                     DD	void far DrawSurface::VLine( DrawContext far &, int, int, int, char unsigned )
0010    00 00 00 00                                     DD	void far DrawSurface::FillRect( DrawContext far &, int, int, int, int, char unsigned )
0014    00 00 00 00                                     DD	void far DrawSurface::InvertRect( DrawContext far &, int, int, int, int )
0018    00 00 00 00                                     DD	void far DrawSurface::DrawString( DrawContext far &, Font far *, char const far *, int, int, char unsigned, FontStyle::Type )
001C    00 00 00 00                                     DD	void far DrawSurface::BlitImage( DrawContext far &, Image far *, int, int )
0020    00 00 00 00                                     DD	void far DrawSurface::VerticalScrollBar( DrawContext far &, int, int, int, int, int )
0024    00 00 00 00                                     DD	L$208
0028    00 00 00 00                                     DD	L$209
002C    00 00 00 00                                     DD	L$210

Comdat: void (far * const far __vftbl[])() SEGMENT ANY 'SurfVESA_DATA1' 00000030 bytes
0000                          void (far * const far __vftbl[])():
0000    00 00 00 00                                     ....
0004                          L$218:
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
			SurfVESA_TEXT		000003FC
short unsigned far CurrentVESABank
			_DATA			00000000
void far DrawSurface_8BPP_VESA::BlitImage( DrawContext far &, Image far *, int, int )
			SurfVESA_TEXT		00000A4B
void far DrawSurface_8BPP_VESA::Clear()
			SurfVESA_TEXT		000010F0
void far DrawSurface_8BPP_VESA::DrawCursor( MouseCursorData far *, int, int )
			SurfVESA_TEXT		00001229
void far DrawSurface_8BPP_VESA::DrawScrollWidgetPart( char unsigned far *, int, int )
			SurfVESA_TEXT		00000ECF
void far DrawSurface_8BPP_VESA::DrawString( DrawContext far &, Font far *, char const far *, int, int, char unsigned, FontStyle::Type )
			SurfVESA_TEXT		0000067F
void far DrawSurface_8BPP_VESA::FillRect( DrawContext far &, int, int, int, int, char unsigned )
			SurfVESA_TEXT		000005C5
void far DrawSurface_8BPP_VESA::HideCursor()
			SurfVESA_TEXT		0000147D
void far DrawSurface_8BPP_VESA::HLine( DrawContext far &, int, int, int, char unsigned )
			SurfVESA_TEXT		0000049A
void far DrawSurface_8BPP_VESA::InvertRect( DrawContext far &, int, int, int, int )
			SurfVESA_TEXT		00000E2E
void far DrawSurface_8BPP_VESA::ScrollScreen( int, int, int, int )
			SurfVESA_TEXT		0000114A
void far DrawSurface_8BPP_VESA::VerticalScrollBar( DrawContext far &, int, int, int, int, int )
			SurfVESA_TEXT		00000F1E
void far DrawSurface_8BPP_VESA::VLine( DrawContext far &, int, int, int, char unsigned )
			SurfVESA_TEXT		00000504
