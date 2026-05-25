Module: F:\DOS\MICROWEB\dev\lib\mTCP\TCPLIB\utils.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: utils_TEXT PARA USE16 00001378 bytes
0000                          char const far * far skipSpace( char const far * ):
0000    53                        PUSH        BX 
0001    89 C3                     MOV         BX,AX 
0003                          L$1:
0003    85 D2                     TEST        DX,DX 
0005    75 08                     JNE         L$3 
0007    85 DB                     TEST        BX,BX 
0009    75 04                     JNE         L$3 
000B                          L$2:
000B    89 D8                     MOV         AX,BX 
000D    5B                        POP         BX 
000E    C3                        RET         
000F                          L$3:
000F    8E DA                     MOV         DS,DX 
0011    8A 07                     MOV         AL,byte ptr [BX] 
0013    30 E4                     XOR         AH,AH 
0015    9A 00 00 00 00            CALL        isspace_ 
001A    85 C0                     TEST        AX,AX 
001C    74 ED                     JE          L$2 
001E    43                        INC         BX 
001F    EB E2                     JMP         L$1 
0021    FC                        CLD         
0022                          int far hexDigitValue( char ):
0022    3C 30                     CMP         AL,0x30 
0024    72 04                     JB          L$4 
0026    3C 39                     CMP         AL,0x39 
0028    76 16                     JBE         L$6 
002A                          L$4:
002A    3C 61                     CMP         AL,0x61 
002C    72 04                     JB          L$5 
002E    3C 66                     CMP         AL,0x66 
0030    76 14                     JBE         L$7 
0032                          L$5:
0032    3C 41                     CMP         AL,0x41 
0034    72 16                     JB          L$8 
0036    3C 46                     CMP         AL,0x46 
0038    77 12                     JA          L$8 
003A    30 E4                     XOR         AH,AH 
003C    2D 37 00                  SUB         AX,0x0037 
003F    C3                        RET         
0040                          L$6:
0040    30 E4                     XOR         AH,AH 
0042    2D 30 00                  SUB         AX,0x0030 
0045    C3                        RET         
0046                          L$7:
0046    30 E4                     XOR         AH,AH 
0048    2D 57 00                  SUB         AX,0x0057 
004B    C3                        RET         
004C                          L$8:
004C    B8 FF FF                  MOV         AX,0xffff 
004F    C3                        RET         
0050                          int far parseUnsignedDecimal( char const far *, long unsigned far *, char const far * far * ):
0050    56                        PUSH        SI 
0051    57                        PUSH        DI 
0052    55                        PUSH        BP 
0053    89 E5                     MOV         BP,SP 
0055    83 EC 0A                  SUB         SP,0x000a 
0058    89 C6                     MOV         SI,AX 
005A    89 56 FC                  MOV         word ptr -0x4[BP],DX 
005D    89 5E F8                  MOV         word ptr -0x8[BP],BX 
0060    89 4E FA                  MOV         word ptr -0x6[BP],CX 
0063    31 C9                     XOR         CX,CX 
0065    31 DB                     XOR         BX,BX 
0067    88 6E FE                  MOV         byte ptr -0x2[BP],CH 
006A    E8 00 00                  CALL        char const far * far skipSpace( char const far * ) 
006D    89 C6                     MOV         SI,AX 
006F    89 56 FC                  MOV         word ptr -0x4[BP],DX 
0072    85 D2                     TEST        DX,DX 
0074    75 04                     JNE         L$9 
0076    85 C0                     TEST        AX,AX 
0078    74 41                     JE          L$13 
007A                          L$9:
007A    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
007D    8A 04                     MOV         AL,byte ptr [SI] 
007F    30 E4                     XOR         AH,AH 
0081    9A 00 00 00 00            CALL        isdigit_ 
0086    85 C0                     TEST        AX,AX 
0088    75 35                     JNE         L$14 
008A    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
008D    84 C0                     TEST        AL,AL 
008F    74 22                     JE          L$12 
0091    C5 7E F8                  LDS         DI,dword ptr -0x8[BP] 
0094    89 0D                     MOV         word ptr [DI],CX 
0096    89 5D 02                  MOV         word ptr 0x2[DI],BX 
0099    83 7E 0A 00               CMP         word ptr 0xa[BP],0x0000 
009D    75 06                     JNE         L$10 
009F    83 7E 08 00               CMP         word ptr 0x8[BP],0x0000 
00A3    74 0B                     JE          L$11 
00A5                          L$10:
00A5    C5 5E 08                  LDS         BX,dword ptr 0x8[BP] 
00A8    89 37                     MOV         word ptr [BX],SI 
00AA    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
00AD    89 47 02                  MOV         word ptr 0x2[BX],AX 
00B0                          L$11:
00B0    B8 01 00                  MOV         AX,0x0001 
00B3                          L$12:
00B3    89 EC                     MOV         SP,BP 
00B5    5D                        POP         BP 
00B6    5F                        POP         DI 
00B7    5E                        POP         SI 
00B8    C2 04 00                  RET         0x0004 
00BB                          L$13:
00BB    31 C0                     XOR         AX,AX 
00BD    EB F4                     JMP         L$12 
00BF                          L$14:
00BF    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
00C2    8A 04                     MOV         AL,byte ptr [SI] 
00C4    30 E4                     XOR         AH,AH 
00C6    2D 30 00                  SUB         AX,0x0030 
00C9    99                        CWD         
00CA    89 C7                     MOV         DI,AX 
00CC    89 56 F6                  MOV         word ptr -0xa[BP],DX 
00CF    89 C8                     MOV         AX,CX 
00D1    89 DA                     MOV         DX,BX 
00D3    BB 0A 00                  MOV         BX,0x000a 
00D6    31 C9                     XOR         CX,CX 
00D8    9A 00 00 00 00            CALL        __U4M 
00DD    89 C1                     MOV         CX,AX 
00DF    01 F9                     ADD         CX,DI 
00E1    8B 5E F6                  MOV         BX,word ptr -0xa[BP] 
00E4    11 D3                     ADC         BX,DX 
00E6    46                        INC         SI 
00E7    FE 46 FE                  INC         byte ptr -0x2[BP] 
00EA    EB 8E                     JMP         L$9 
00EC                          int far parseUnsignedHex( char const far *, int unsigned far * ):
00EC    56                        PUSH        SI 
00ED    57                        PUSH        DI 
00EE    55                        PUSH        BP 
00EF    89 E5                     MOV         BP,SP 
00F1    83 EC 08                  SUB         SP,0x0008 
00F4    89 C6                     MOV         SI,AX 
00F6    89 56 FE                  MOV         word ptr -0x2[BP],DX 
00F9    89 5E F8                  MOV         word ptr -0x8[BP],BX 
00FC    89 4E FA                  MOV         word ptr -0x6[BP],CX 
00FF    C7 46 FC 00 00            MOV         word ptr -0x4[BP],0x0000 
0104    30 DB                     XOR         BL,BL 
0106    E8 00 00                  CALL        char const far * far skipSpace( char const far * ) 
0109    89 C7                     MOV         DI,AX 
010B    89 C6                     MOV         SI,AX 
010D    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0110    85 D2                     TEST        DX,DX 
0112    75 04                     JNE         L$15 
0114    85 C0                     TEST        AX,AX 
0116    74 26                     JE          L$18 
0118                          L$15:
0118    8E DA                     MOV         DS,DX 
011A    80 3D 30                  CMP         byte ptr [DI],0x30 
011D    74 27                     JE          L$19 
011F                          L$16:
011F    B1 04                     MOV         CL,0x04 
0121                          L$17:
0121    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0124    8A 04                     MOV         AL,byte ptr [SI] 
0126    30 E4                     XOR         AH,AH 
0128    E8 00 00                  CALL        int far hexDigitValue( char ) 
012B    85 C0                     TEST        AX,AX 
012D    7C 29                     JL          L$22 
012F    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
0132    D3 E2                     SHL         DX,CL 
0134    09 C2                     OR          DX,AX 
0136    89 56 FC                  MOV         word ptr -0x4[BP],DX 
0139    46                        INC         SI 
013A    FE C3                     INC         BL 
013C    EB E3                     JMP         L$17 
013E                          L$18:
013E    31 C0                     XOR         AX,AX 
0140    89 EC                     MOV         SP,BP 
0142    5D                        POP         BP 
0143    5F                        POP         DI 
0144    5E                        POP         SI 
0145    C3                        RET         
0146                          L$19:
0146    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
0149    3C 78                     CMP         AL,0x78 
014B    75 05                     JNE         L$21 
014D                          L$20:
014D    83 C6 02                  ADD         SI,0x0002 
0150    EB CD                     JMP         L$16 
0152                          L$21:
0152    3C 58                     CMP         AL,0x58 
0154    74 F7                     JE          L$20 
0156    EB C7                     JMP         L$16 
0158                          L$22:
0158    84 DB                     TEST        BL,BL 
015A    74 E2                     JE          L$18 
015C    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
015F    C5 5E F8                  LDS         BX,dword ptr -0x8[BP] 
0162    89 07                     MOV         word ptr [BX],AX 
0164    B8 01 00                  MOV         AX,0x0001 
0167    89 EC                     MOV         SP,BP 
0169    5D                        POP         BP 
016A    5F                        POP         DI 
016B    5E                        POP         SI 
016C    C3                        RET         
016D    FC                        CLD         
016E                          int far parseWord( char const far *, char far *, short unsigned ):
016E    56                        PUSH        SI 
016F    57                        PUSH        DI 
0170    55                        PUSH        BP 
0171    89 E5                     MOV         BP,SP 
0173    83 EC 04                  SUB         SP,0x0004 
0176    89 C6                     MOV         SI,AX 
0178    89 56 FC                  MOV         word ptr -0x4[BP],DX 
017B    89 5E FE                  MOV         word ptr -0x2[BP],BX 
017E    31 DB                     XOR         BX,BX 
0180    E8 00 00                  CALL        char const far * far skipSpace( char const far * ) 
0183    89 C7                     MOV         DI,AX 
0185    89 C6                     MOV         SI,AX 
0187    89 56 FC                  MOV         word ptr -0x4[BP],DX 
018A    85 D2                     TEST        DX,DX 
018C    75 04                     JNE         L$23 
018E    85 C0                     TEST        AX,AX 
0190    74 2F                     JE          L$27 
0192                          L$23:
0192    8E DA                     MOV         DS,DX 
0194    80 3D 00                  CMP         byte ptr [DI],0x00 
0197    74 28                     JE          L$27 
0199    83 7E 08 00               CMP         word ptr 0x8[BP],0x0000 
019D    74 22                     JE          L$27 
019F                          L$24:
019F    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
01A2    8A 04                     MOV         AL,byte ptr [SI] 
01A4    84 C0                     TEST        AL,AL 
01A6    75 1D                     JNE         L$28 
01A8                          L$25:
01A8    8E D9                     MOV         DS,CX 
01AA    8B 76 FE                  MOV         SI,word ptr -0x2[BP] 
01AD    01 DE                     ADD         SI,BX 
01AF    C6 04 00                  MOV         byte ptr [SI],0x00 
01B2    85 DB                     TEST        BX,BX 
01B4    74 0B                     JE          L$27 
01B6    B8 01 00                  MOV         AX,0x0001 
01B9                          L$26:
01B9    89 EC                     MOV         SP,BP 
01BB    5D                        POP         BP 
01BC    5F                        POP         DI 
01BD    5E                        POP         SI 
01BE    C2 02 00                  RET         0x0002 
01C1                          L$27:
01C1    31 C0                     XOR         AX,AX 
01C3    EB F4                     JMP         L$26 
01C5                          L$28:
01C5    30 E4                     XOR         AH,AH 
01C7    9A 00 00 00 00            CALL        isspace_ 
01CC    85 C0                     TEST        AX,AX 
01CE    75 D8                     JNE         L$25 
01D0    89 D8                     MOV         AX,BX 
01D2    40                        INC         AX 
01D3    3B 46 08                  CMP         AX,word ptr 0x8[BP] 
01D6    72 03                     JB          L$29 
01D8    46                        INC         SI 
01D9    EB C4                     JMP         L$24 
01DB                          L$29:
01DB    89 DA                     MOV         DX,BX 
01DD    89 C3                     MOV         BX,AX 
01DF    8E D9                     MOV         DS,CX 
01E1    8B 7E FE                  MOV         DI,word ptr -0x2[BP] 
01E4    01 D7                     ADD         DI,DX 
01E6    8E 46 FC                  MOV         ES,word ptr -0x4[BP] 
01E9    26 8A 04                  MOV         AL,byte ptr ES:[SI] 
01EC    88 05                     MOV         byte ptr [DI],AL 
01EE    46                        INC         SI 
01EF    EB AE                     JMP         L$24 
01F1    FC                        CLD         
01F2                          int far parseIpv4Address( char const far *, short unsigned far * ):
01F2    56                        PUSH        SI 
01F3    57                        PUSH        DI 
01F4    55                        PUSH        BP 
01F5    89 E5                     MOV         BP,SP 
01F7    83 EC 0A                  SUB         SP,0x000a 
01FA    89 DF                     MOV         DI,BX 
01FC    89 CE                     MOV         SI,CX 
01FE    C6 46 FE 00               MOV         byte ptr -0x2[BP],0x00 
0202    E8 00 00                  CALL        char const far * far skipSpace( char const far * ) 
0205    85 D2                     TEST        DX,DX 
0207    75 04                     JNE         L$30 
0209    85 C0                     TEST        AX,AX 
020B    74 0F                     JE          L$33 
020D                          L$30:
020D    80 7E FE 04               CMP         byte ptr -0x2[BP],0x04 
0211    72 0D                     JB          L$34 
0213                          L$31:
0213    B8 01 00                  MOV         AX,0x0001 
0216                          L$32:
0216    89 EC                     MOV         SP,BP 
0218    5D                        POP         BP 
0219    5F                        POP         DI 
021A    5E                        POP         SI 
021B    C3                        RET         
021C                          L$33:
021C    31 C0                     XOR         AX,AX 
021E    EB F6                     JMP         L$32 
0220                          L$34:
0220    8C D1                     MOV         CX,SS 
0222    8D 5E F6                  LEA         BX,-0xa[BP] 
0225    16                        PUSH        SS 
0226    53                        PUSH        BX 
0227    8D 5E FA                  LEA         BX,-0x6[BP] 
022A    E8 00 00                  CALL        int far parseUnsignedDecimal( char const far *, long unsigned far *, char const far * far * ) 
022D    85 C0                     TEST        AX,AX 
022F    74 EB                     JE          L$33 
0231    83 7E FC 00               CMP         word ptr -0x4[BP],0x0000 
0235    75 E5                     JNE         L$33 
0237    81 7E FA FF 00            CMP         word ptr -0x6[BP],0x00ff 
023C    77 DE                     JA          L$33 
023E    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
0241    30 E4                     XOR         AH,AH 
0243    D1 E0                     SHL         AX,0x01 
0245    FE 46 FE                  INC         byte ptr -0x2[BP] 
0248    8E DE                     MOV         DS,SI 
024A    89 FB                     MOV         BX,DI 
024C    01 C3                     ADD         BX,AX 
024E    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
0251    89 07                     MOV         word ptr [BX],AX 
0253    80 7E FE 04               CMP         byte ptr -0x2[BP],0x04 
0257    74 BA                     JE          L$31 
0259    C5 5E F6                  LDS         BX,dword ptr -0xa[BP] 
025C    80 3F 2E                  CMP         byte ptr [BX],0x2e 
025F    75 BB                     JNE         L$33 
0261    8C DA                     MOV         DX,DS 
0263    89 D8                     MOV         AX,BX 
0265    40                        INC         AX 
0266    EB A5                     JMP         L$30 
0268                          int far parseParenUnsignedLong( char const far *, long unsigned far * ):
0268    56                        PUSH        SI 
0269    57                        PUSH        DI 
026A    55                        PUSH        BP 
026B    89 E5                     MOV         BP,SP 
026D    83 EC 04                  SUB         SP,0x0004 
0270    89 DE                     MOV         SI,BX 
0272    E8 00 00                  CALL        char const far * far skipSpace( char const far * ) 
0275    89 C3                     MOV         BX,AX 
0277    89 D7                     MOV         DI,DX 
0279    85 D2                     TEST        DX,DX 
027B    75 04                     JNE         L$35 
027D    85 C0                     TEST        AX,AX 
027F    74 07                     JE          L$36 
0281                          L$35:
0281    8E DA                     MOV         DS,DX 
0283    80 3F 28                  CMP         byte ptr [BX],0x28 
0286    74 08                     JE          L$38 
0288                          L$36:
0288    31 C0                     XOR         AX,AX 
028A                          L$37:
028A    89 EC                     MOV         SP,BP 
028C    5D                        POP         BP 
028D    5F                        POP         DI 
028E    5E                        POP         SI 
028F    C3                        RET         
0290                          L$38:
0290    8D 56 FC                  LEA         DX,-0x4[BP] 
0293    16                        PUSH        SS 
0294    52                        PUSH        DX 
0295    40                        INC         AX 
0296    89 F3                     MOV         BX,SI 
0298    89 FA                     MOV         DX,DI 
029A    E8 00 00                  CALL        int far parseUnsignedDecimal( char const far *, long unsigned far *, char const far * far * ) 
029D    85 C0                     TEST        AX,AX 
029F    74 E9                     JE          L$37 
02A1    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
02A4    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
02A7    E8 00 00                  CALL        char const far * far skipSpace( char const far * ) 
02AA    89 C3                     MOV         BX,AX 
02AC    8E DA                     MOV         DS,DX 
02AE    89 46 FC                  MOV         word ptr -0x4[BP],AX 
02B1    89 56 FE                  MOV         word ptr -0x2[BP],DX 
02B4    80 3F 29                  CMP         byte ptr [BX],0x29 
02B7    75 CF                     JNE         L$36 
02B9    B8 01 00                  MOV         AX,0x0001 
02BC    89 EC                     MOV         SP,BP 
02BE    5D                        POP         BP 
02BF    5F                        POP         DI 
02C0    5E                        POP         SI 
02C1    C3                        RET         

Routine Size: 706 bytes,    Routine Base: utils_TEXT + 0000

02C2                          void far Utils::dumpBytes( __iobuf far *, char unsigned far *, int unsigned ):
02C2    56                        PUSH        SI 
02C3    57                        PUSH        DI 
02C4    55                        PUSH        BP 
02C5    89 E5                     MOV         BP,SP 
02C7    83 EC 02                  SUB         SP,0x0002 
02CA    50                        PUSH        AX 
02CB    52                        PUSH        DX 
02CC    53                        PUSH        BX 
02CD    51                        PUSH        CX 
02CE    36 C6 06 00 00 00         MOV         byte ptr SS:char far dumpBytesBuffer[],0x00 
02D4    B0 20                     MOV         AL,0x20 
02D6    36 A2 30 00               MOV         byte ptr SS:char far dumpBytesBuffer[]+0x30,AL 
02DA    36 A2 31 00               MOV         byte ptr SS:char far dumpBytesBuffer[]+0x31,AL 
02DE    31 DB                     XOR         BX,BX 
02E0    BE 32 00                  MOV         SI,0x0032 
02E3    89 5E FE                  MOV         word ptr -0x2[BP],BX 
02E6                          L$39:
02E6    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
02E9    3B 46 0A                  CMP         AX,word ptr 0xa[BP] 
02EC    73 63                     JAE         L$42 
02EE    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
02F1    8B 7E F8                  MOV         DI,word ptr -0x8[BP] 
02F4    01 C7                     ADD         DI,AX 
02F6    8A 05                     MOV         AL,byte ptr [DI] 
02F8    3C 1F                     CMP         AL,0x1f 
02FA    76 50                     JBE         L$41 
02FC    3C 7F                     CMP         AL,0x7f 
02FE    73 4C                     JAE         L$41 
0300    30 E4                     XOR         AH,AH 
0302                          L$40:
0302    36 88 84 00 00            MOV         byte ptr SS:char far dumpBytesBuffer[][SI],AL 
0307    46                        INC         SI 
0308    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
030B    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
030E    03 56 FE                  ADD         DX,word ptr -0x2[BP] 
0311    89 D7                     MOV         DI,DX 
0313    8A 05                     MOV         AL,byte ptr [DI] 
0315    30 E4                     XOR         AH,AH 
0317    B1 04                     MOV         CL,0x04 
0319    89 C7                     MOV         DI,AX 
031B    D3 FF                     SAR         DI,CL 
031D    36 8A 85 00 00            MOV         AL,byte ptr SS:char const far hexDigits[][DI] 
0322    36 88 87 00 00            MOV         byte ptr SS:char far dumpBytesBuffer[][BX],AL 
0327    43                        INC         BX 
0328    89 D7                     MOV         DI,DX 
032A    8A 05                     MOV         AL,byte ptr [DI] 
032C    24 0F                     AND         AL,0x0f 
032E    89 C7                     MOV         DI,AX 
0330    36 8A 85 00 00            MOV         AL,byte ptr SS:char const far hexDigits[][DI] 
0335    36 88 87 00 00            MOV         byte ptr SS:char far dumpBytesBuffer[][BX],AL 
033A    43                        INC         BX 
033B    36 C6 87 00 00 20         MOV         byte ptr SS:char far dumpBytesBuffer[][BX],0x20 
0341    43                        INC         BX 
0342    83 FE 42                  CMP         SI,0x0042 
0345    74 0C                     JE          L$43 
0347    FF 46 FE                  INC         word ptr -0x2[BP] 
034A    EB 9A                     JMP         L$39 
034C                          L$41:
034C    B8 2E 00                  MOV         AX,0x002e 
034F    EB B1                     JMP         L$40 
0351                          L$42:
0351    EB 27                     JMP         L$44 
0353                          L$43:
0353    36 C6 84 00 00 0A         MOV         byte ptr SS:char far dumpBytesBuffer[][SI],0x0a 
0359    46                        INC         SI 
035A    36 88 A4 00 00            MOV         byte ptr SS:char far dumpBytesBuffer[][SI],AH 
035F    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
0362    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
0365    B8 00 00                  MOV         AX,offset char far dumpBytesBuffer[] 
0368    8C D2                     MOV         DX,SS 
036A    9A 00 00 00 00            CALL        fputs_ 
036F    31 DB                     XOR         BX,BX 
0371    BE 32 00                  MOV         SI,0x0032 
0374    FF 46 FE                  INC         word ptr -0x2[BP] 
0377    E9 6C FF                  JMP         L$39 
037A                          L$44:
037A    85 DB                     TEST        BX,BX 
037C    74 3A                     JE          L$48 
037E                          L$45:
037E    83 FB 30                  CMP         BX,0x0030 
0381    7D 09                     JGE         L$46 
0383    36 C6 87 00 00 20         MOV         byte ptr SS:char far dumpBytesBuffer[][BX],0x20 
0389    43                        INC         BX 
038A    EB F2                     JMP         L$45 
038C                          L$46:
038C    B0 0A                     MOV         AL,0x0a 
038E    36 88 84 00 00            MOV         byte ptr SS:char far dumpBytesBuffer[][SI],AL 
0393    46                        INC         SI 
0394    36 88 84 00 00            MOV         byte ptr SS:char far dumpBytesBuffer[][SI],AL 
0399    46                        INC         SI 
039A    36 C6 84 00 00 00         MOV         byte ptr SS:char far dumpBytesBuffer[][SI],0x00 
03A0                          L$47:
03A0    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
03A3    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
03A6    B8 00 00                  MOV         AX,offset char far dumpBytesBuffer[] 
03A9    8C D2                     MOV         DX,SS 
03AB    9A 00 00 00 00            CALL        fputs_ 
03B0    89 EC                     MOV         SP,BP 
03B2    5D                        POP         BP 
03B3    5F                        POP         DI 
03B4    5E                        POP         SI 
03B5    CA 02 00                  RETF        0x0002 
03B8                          L$48:
03B8    36 C6 06 00 00 0A         MOV         byte ptr SS:char far dumpBytesBuffer[],0x0a 
03BE    36 88 3E 01 00            MOV         byte ptr SS:char far dumpBytesBuffer[]+0x1,BH 
03C3    EB DB                     JMP         L$47 
03C5    FC                        CLD         

Routine Size: 260 bytes,    Routine Base: utils_TEXT + 02C2

03C6                          bool far Utils::rtrim( char far * ):
03C6    53                        PUSH        BX 
03C7    51                        PUSH        CX 
03C8    89 C1                     MOV         CX,AX 
03CA    8E DA                     MOV         DS,DX 
03CC    89 C3                     MOV         BX,AX 
03CE                          L$49:
03CE    8A 07                     MOV         AL,byte ptr [BX] 
03D0    84 C0                     TEST        AL,AL 
03D2    74 03                     JE          L$50 
03D4    43                        INC         BX 
03D5    EB F7                     JMP         L$49 
03D7                          L$50:
03D7    4B                        DEC         BX 
03D8    39 CB                     CMP         BX,CX 
03DA    72 11                     JB          L$52 
03DC    80 3F 20                  CMP         byte ptr [BX],0x20 
03DF    74 05                     JE          L$51 
03E1    80 3F 09                  CMP         byte ptr [BX],0x09 
03E4    75 07                     JNE         L$52 
03E6                          L$51:
03E6    C6 07 00                  MOV         byte ptr [BX],0x00 
03E9    B0 01                     MOV         AL,0x01 
03EB    EB EA                     JMP         L$50 
03ED                          L$52:
03ED    59                        POP         CX 
03EE    5B                        POP         BX 
03EF    CB                        RETF        

Routine Size: 42 bytes,    Routine Base: utils_TEXT + 03C6

03F0                          int far Utils::getLine( __iobuf far *, bool, char far *, int, int ):
03F0    51                        PUSH        CX 
03F1    56                        PUSH        SI 
03F2    57                        PUSH        DI 
03F3    55                        PUSH        BP 
03F4    89 E5                     MOV         BP,SP 
03F6    83 EC 02                  SUB         SP,0x0002 
03F9    89 C6                     MOV         SI,AX 
03FB    89 D1                     MOV         CX,DX 
03FD    88 5E FE                  MOV         byte ptr -0x2[BP],BL 
0400    8B 7E 0C                  MOV         DI,word ptr 0xc[BP] 
0403    8B 5E 10                  MOV         BX,word ptr 0x10[BP] 
0406    8E 5E 0E                  MOV         DS,word ptr 0xe[BP] 
0409    C6 05 00                  MOV         byte ptr [DI],0x00 
040C    52                        PUSH        DX 
040D    50                        PUSH        AX 
040E    89 F8                     MOV         AX,DI 
0410    8C DA                     MOV         DX,DS 
0412    9A 00 00 00 00            CALL        fgets_ 
0417    85 D2                     TEST        DX,DX 
0419    75 04                     JNE         L$53 
041B    85 C0                     TEST        AX,AX 
041D    74 0D                     JE          L$55 
041F                          L$53:
041F    89 FB                     MOV         BX,DI 
0421    8E 5E 0E                  MOV         DS,word ptr 0xe[BP] 
0424                          L$54:
0424    80 3F 00                  CMP         byte ptr [BX],0x00 
0427    74 4B                     JE          L$59 
0429    43                        INC         BX 
042A    EB F8                     JMP         L$54 
042C                          L$55:
042C    89 F0                     MOV         AX,SI 
042E    89 CA                     MOV         DX,CX 
0430    9A 00 00 00 00            CALL        feof_ 
0435    85 C0                     TEST        AX,AX 
0437    74 0B                     JE          L$58 
0439                          L$56:
0439    31 C0                     XOR         AX,AX 
043B                          L$57:
043B    89 EC                     MOV         SP,BP 
043D    5D                        POP         BP 
043E    5F                        POP         DI 
043F    5E                        POP         SI 
0440    59                        POP         CX 
0441    CA 08 00                  RETF        0x0008 
0444                          L$58:
0444    9A 00 00 00 00            CALL        __get_errno_ptr_ 
0449    89 C3                     MOV         BX,AX 
044B    8E DA                     MOV         DS,DX 
044D    8B 07                     MOV         AX,word ptr [BX] 
044F    85 C0                     TEST        AX,AX 
0451    74 E6                     JE          L$56 
0453    9A 00 00 00 00            CALL        strerror_ 
0458    52                        PUSH        DX 
0459    50                        PUSH        AX 
045A    B8 00 00                  MOV         AX,utils_DATA1 
045D    50                        PUSH        AX 
045E    B8 00 00                  MOV         AX,offset L$204 
0461    50                        PUSH        AX 
0462    16                        PUSH        SS 
0463    B8 24 00                  MOV         AX,offset ___iob+0x24 
0466    50                        PUSH        AX 
0467    9A 00 00 00 00            CALL        fprintf_ 
046C    83 C4 0C                  ADD         SP,0x000c 
046F    B8 FF FF                  MOV         AX,0xffff 
0472    EB C7                     JMP         L$57 
0474                          L$59:
0474    4B                        DEC         BX 
0475    80 3F 0A                  CMP         byte ptr [BX],0x0a 
0478    75 14                     JNE         L$60 
047A    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
047E    74 B9                     JE          L$56 
0480    C6 07 00                  MOV         byte ptr [BX],0x00 
0483    31 C0                     XOR         AX,AX 
0485    89 EC                     MOV         SP,BP 
0487    5D                        POP         BP 
0488    5F                        POP         DI 
0489    5E                        POP         SI 
048A    59                        POP         CX 
048B    CA 08 00                  RETF        0x0008 
048E                          L$60:
048E    FF 76 12                  PUSH        word ptr 0x12[BP] 
0491    B8 00 00                  MOV         AX,utils_DATA1 
0494    50                        PUSH        AX 
0495    B8 22 00                  MOV         AX,offset L$205 
0498    50                        PUSH        AX 
0499    16                        PUSH        SS 
049A    B8 24 00                  MOV         AX,offset ___iob+0x24 
049D    50                        PUSH        AX 
049E    9A 00 00 00 00            CALL        fprintf_ 
04A3    83 C4 0A                  ADD         SP,0x000a 
04A6    B8 FF FF                  MOV         AX,0xffff 
04A9    89 EC                     MOV         SP,BP 
04AB    5D                        POP         BP 
04AC    5F                        POP         DI 
04AD    5E                        POP         SI 
04AE    59                        POP         CX 
04AF    CA 08 00                  RETF        0x0008 

Routine Size: 194 bytes,    Routine Base: utils_TEXT + 03F0

04B2                          char signed far Utils::parseEnv():
04B2    53                        PUSH        BX 
04B3    51                        PUSH        CX 
04B4    52                        PUSH        DX 
04B5    56                        PUSH        SI 
04B6    57                        PUSH        DI 
04B7    55                        PUSH        BP 
04B8    89 E5                     MOV         BP,SP 
04BA    83 EC 3A                  SUB         SP,0x003a 
04BD    B8 56 00                  MOV         AX,offset L$206 
04C0    BA 00 00                  MOV         DX,utils_DATA1 
04C3    9A 00 00 00 00            CALL        getenv_ 
04C8    36 A3 00 00               MOV         word ptr SS:char far * far Utils::CfgFilenamePtr,AX 
04CC    36 89 16 02 00            MOV         word ptr SS:char far * far Utils::CfgFilenamePtr+0x2,DX 
04D1    85 D2                     TEST        DX,DX 
04D3    75 07                     JNE         L$61 
04D5    85 C0                     TEST        AX,AX 
04D7    75 03                     JNE         L$61 
04D9    E9 8F 01                  JMP         L$81 
04DC                          L$61:
04DC    BB 80 00                  MOV         BX,offset L$208 
04DF    B9 00 00                  MOV         CX,utils_DATA1 
04E2    9A 00 00 00 00            CALL        fopen_ 
04E7    89 46 E6                  MOV         word ptr -0x1a[BP],AX 
04EA    89 56 E8                  MOV         word ptr -0x18[BP],DX 
04ED    85 D2                     TEST        DX,DX 
04EF    75 07                     JNE         L$62 
04F1    85 C0                     TEST        AX,AX 
04F3    75 03                     JNE         L$62 
04F5    E9 8F 01                  JMP         L$83 
04F8                          L$62:
04F8    31 C0                     XOR         AX,AX 
04FA    89 46 EA                  MOV         word ptr -0x16[BP],AX 
04FD    89 46 EC                  MOV         word ptr -0x14[BP],AX 
0500    89 46 EE                  MOV         word ptr -0x12[BP],AX 
0503    89 46 F2                  MOV         word ptr -0xe[BP],AX 
0506    C7 46 E4 10 0E            MOV         word ptr -0x1c[BP],0x0e10 
050B    89 46 F0                  MOV         word ptr -0x10[BP],AX 
050E    89 46 FA                  MOV         word ptr -0x6[BP],AX 
0511    31 F6                     XOR         SI,SI 
0513    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
0516    88 46 FC                  MOV         byte ptr -0x4[BP],AL 
0519    89 46 F4                  MOV         word ptr -0xc[BP],AX 
051C                          L$63:
051C    8B 46 E6                  MOV         AX,word ptr -0x1a[BP] 
051F    8B 56 E8                  MOV         DX,word ptr -0x18[BP] 
0522    9A 00 00 00 00            CALL        feof_ 
0527    85 C0                     TEST        AX,AX 
0529    75 36                     JNE         L$65 
052B    85 F6                     TEST        SI,SI 
052D    75 32                     JNE         L$65 
052F    83 7E FA 00               CMP         word ptr -0x6[BP],0x0000 
0533    75 2C                     JNE         L$65 
0535    FF 46 F4                  INC         word ptr -0xc[BP] 
0538    FF 76 F4                  PUSH        word ptr -0xc[BP] 
053B    B8 A0 00                  MOV         AX,0x00a0 
053E    50                        PUSH        AX 
053F    16                        PUSH        SS 
0540    B8 00 00                  MOV         AX,offset char far Utils::lineBuffer[] 
0543    50                        PUSH        AX 
0544    BB 01 00                  MOV         BX,0x0001 
0547    8B 46 E6                  MOV         AX,word ptr -0x1a[BP] 
054A    8B 56 E8                  MOV         DX,word ptr -0x18[BP] 
054D    0E                        PUSH        CS 
054E    E8 00 00                  CALL        int far Utils::getLine( __iobuf far *, bool, char far *, int, int ) 
0551    85 C0                     TEST        AX,AX 
0553    74 02                     JE          L$64 
0555    B0 01                     MOV         AL,0x01 
0557                          L$64:
0557    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
055A    84 C0                     TEST        AL,AL 
055C    75 03                     JNE         L$65 
055E    E9 6C 01                  JMP         L$86 
0561                          L$65:
0561    8B 46 E6                  MOV         AX,word ptr -0x1a[BP] 
0564    8B 56 E8                  MOV         DX,word ptr -0x18[BP] 
0567    9A 00 00 00 00            CALL        fclose_ 
056C    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
0570    74 03                     JE          L$66 
0572    E9 2E 01                  JMP         L$84 
0575                          L$66:
0575    80 7E FC 00               CMP         byte ptr -0x4[BP],0x00 
0579    74 15                     JE          L$67 
057B    B8 00 00                  MOV         AX,utils_DATA1 
057E    50                        PUSH        AX 
057F    B8 F9 00                  MOV         AX,offset L$213 
0582    50                        PUSH        AX 
0583    16                        PUSH        SS 
0584    B8 24 00                  MOV         AX,offset ___iob+0x24 
0587    50                        PUSH        AX 
0588    9A 00 00 00 00            CALL        fprintf_ 
058D    83 C4 08                  ADD         SP,0x0008 
0590                          L$67:
0590    85 F6                     TEST        SI,SI 
0592    74 03                     JE          L$69 
0594                          L$68:
0594    E9 2E 05                  JMP         L$121 
0597                          L$69:
0597    83 7E FA 00               CMP         word ptr -0x6[BP],0x0000 
059B    75 F7                     JNE         L$68 
059D    36 80 3E 00 00 00         CMP         byte ptr SS:char unsigned far Utils::packetInt,0x00 
05A3    75 07                     JNE         L$70 
05A5    C7 46 FA 00 00            MOV         word ptr -0x6[BP],offset char const far Parm_PacketInt[] 
05AA    8C D6                     MOV         SI,SS 
05AC                          L$70:
05AC    36 8B 16 00 00            MOV         DX,word ptr SS:char unsigned far MyIpAddr[] 
05B1    36 A1 02 00               MOV         AX,word ptr SS:char unsigned far MyIpAddr[]+0x2 
05B5    36 3B 06 02 00            CMP         AX,word ptr SS:char unsigned const far IpBroadcastNonRoutable[]+0x2 
05BA    75 0E                     JNE         L$71 
05BC    36 3B 16 00 00            CMP         DX,word ptr SS:char unsigned const far IpBroadcastNonRoutable[] 
05C1    75 07                     JNE         L$71 
05C3    C7 46 FA 00 00            MOV         word ptr -0x6[BP],offset char const far Parm_IpAddr[] 
05C8    8C D6                     MOV         SI,SS 
05CA                          L$71:
05CA    85 F6                     TEST        SI,SI 
05CC    74 03                     JE          L$73 
05CE                          L$72:
05CE    E9 18 05                  JMP         L$122 
05D1                          L$73:
05D1    83 7E FA 00               CMP         word ptr -0x6[BP],0x0000 
05D5    75 F7                     JNE         L$72 
05D7    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
05DA    0B 46 EA                  OR          AX,word ptr -0x16[BP] 
05DD    75 03                     JNE         L$74 
05DF    E9 60 00                  JMP         L$78 
05E2                          L$74:
05E2    8B 46 F2                  MOV         AX,word ptr -0xe[BP] 
05E5    0B 46 EE                  OR          AX,word ptr -0x12[BP] 
05E8    85 C0                     TEST        AX,AX 
05EA    76 56                     JBE         L$78 
05EC    8B 46 F2                  MOV         AX,word ptr -0xe[BP] 
05EF    3D E1 01                  CMP         AX,0x01e1 
05F2    72 09                     JB          L$75 
05F4    75 4C                     JNE         L$78 
05F6    81 7E EE 80 33            CMP         word ptr -0x12[BP],0x3380 
05FB    73 45                     JAE         L$78 
05FD                          L$75:
05FD    8C D2                     MOV         DX,SS 
05FF    8D 46 DE                  LEA         AX,-0x22[BP] 
0602    9A 00 00 00 00            CALL        time_ 
0607    8B 46 E0                  MOV         AX,word ptr -0x20[BP] 
060A    3D 79 47                  CMP         AX,0x4779 
060D    77 09                     JA          L$76 
060F    75 31                     JNE         L$78 
0611    81 7E DE 80 82            CMP         word ptr -0x22[BP],0x8280 
0616    76 2A                     JBE         L$78 
0618                          L$76:
0618    8B 56 EA                  MOV         DX,word ptr -0x16[BP] 
061B    03 56 EE                  ADD         DX,word ptr -0x12[BP] 
061E    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
0621    13 46 F2                  ADC         AX,word ptr -0xe[BP] 
0624    3B 46 E0                  CMP         AX,word ptr -0x20[BP] 
0627    72 5B                     JB          L$82 
0629    75 05                     JNE         L$77 
062B    3B 56 DE                  CMP         DX,word ptr -0x22[BP] 
062E    72 54                     JB          L$82 
0630                          L$77:
0630    2B 56 DE                  SUB         DX,word ptr -0x22[BP] 
0633    1B 46 E0                  SBB         AX,word ptr -0x20[BP] 
0636    3B 46 F0                  CMP         AX,word ptr -0x10[BP] 
0639    72 6C                     JB          L$85 
063B    75 05                     JNE         L$78 
063D    3B 56 E4                  CMP         DX,word ptr -0x1c[BP] 
0640    72 65                     JB          L$85 
0642                          L$78:
0642    36 80 3E 00 00 00         CMP         byte ptr SS:bool far Preferred_nameserver_set,0x00 
0648    74 12                     JE          L$79 
064A    36 A1 00 00               MOV         AX,word ptr SS:char unsigned far Preferred_nameserver[] 
064E    36 8B 16 02 00            MOV         DX,word ptr SS:char unsigned far Preferred_nameserver[]+0x2 
0653    36 A3 00 00               MOV         word ptr SS:char unsigned far Dns::NameServer[],AX 
0657    36 89 16 02 00            MOV         word ptr SS:char unsigned far Dns::NameServer[]+0x2,DX 
065C                          L$79:
065C    0E                        PUSH        CS 
065D    E8 00 00                  CALL        void far Utils::parseOptionalEnvVars() 
0660    30 C0                     XOR         AL,AL 
0662                          L$80:
0662    89 EC                     MOV         SP,BP 
0664    5D                        POP         BP 
0665    5F                        POP         DI 
0666    5E                        POP         SI 
0667    5A                        POP         DX 
0668    59                        POP         CX 
0669    5B                        POP         BX 
066A    CB                        RETF        
066B                          L$81:
066B    B8 00 00                  MOV         AX,utils_DATA1 
066E    50                        PUSH        AX 
066F    B8 5E 00                  MOV         AX,offset L$207 
0672    50                        PUSH        AX 
0673    16                        PUSH        SS 
0674    B8 24 00                  MOV         AX,offset ___iob+0x24 
0677    50                        PUSH        AX 
0678    9A 00 00 00 00            CALL        fprintf_ 
067D    83 C4 08                  ADD         SP,0x0008 
0680    B0 FF                     MOV         AL,0xff 
0682    EB DE                     JMP         L$80 
0684                          L$82:
0684    E9 86 04                  JMP         L$123 
0687                          L$83:
0687    36 FF 36 02 00            PUSH        word ptr SS:char far * far Utils::CfgFilenamePtr+0x2 
068C    36 FF 36 00 00            PUSH        word ptr SS:char far * far Utils::CfgFilenamePtr 
0691    16                        PUSH        SS 
0692    B8 00 00                  MOV         AX,offset char const far ConfigFileErrMsg[] 
0695    50                        PUSH        AX 
0696    16                        PUSH        SS 
0697    B8 24 00                  MOV         AX,offset ___iob+0x24 
069A    50                        PUSH        AX 
069B    9A 00 00 00 00            CALL        fprintf_ 
06A0    83 C4 0C                  ADD         SP,0x000c 
06A3                          L$84:
06A3    B0 FF                     MOV         AL,0xff 
06A5    EB BB                     JMP         L$80 
06A7                          L$85:
06A7    FF 76 F0                  PUSH        word ptr -0x10[BP] 
06AA    FF 76 E4                  PUSH        word ptr -0x1c[BP] 
06AD    B8 00 00                  MOV         AX,utils_DATA1 
06B0    50                        PUSH        AX 
06B1    B8 7E 01                  MOV         AX,offset L$217 
06B4    50                        PUSH        AX 
06B5    16                        PUSH        SS 
06B6    B8 24 00                  MOV         AX,offset ___iob+0x24 
06B9    50                        PUSH        AX 
06BA    9A 00 00 00 00            CALL        fprintf_ 
06BF    83 C4 0C                  ADD         SP,0x000c 
06C2    B0 FF                     MOV         AL,0xff 
06C4    89 EC                     MOV         SP,BP 
06C6    5D                        POP         BP 
06C7    5F                        POP         DI 
06C8    5E                        POP         SI 
06C9    5A                        POP         DX 
06CA    59                        POP         CX 
06CB    5B                        POP         BX 
06CC    CB                        RETF        
06CD                          L$86:
06CD    B8 00 00                  MOV         AX,offset char far Utils::lineBuffer[] 
06D0    8C D2                     MOV         DX,SS 
06D2    0E                        PUSH        CS 
06D3    E8 00 00                  CALL        bool far Utils::rtrim( char far * ) 
06D6    84 C0                     TEST        AL,AL 
06D8    74 1C                     JE          L$87 
06DA    FF 76 F4                  PUSH        word ptr -0xc[BP] 
06DD    B8 00 00                  MOV         AX,utils_DATA1 
06E0    50                        PUSH        AX 
06E1    B8 82 00                  MOV         AX,offset L$209 
06E4    50                        PUSH        AX 
06E5    16                        PUSH        SS 
06E6    B8 24 00                  MOV         AX,offset ___iob+0x24 
06E9    50                        PUSH        AX 
06EA    9A 00 00 00 00            CALL        fprintf_ 
06EF    83 C4 0A                  ADD         SP,0x000a 
06F2    C6 46 FC 01               MOV         byte ptr -0x4[BP],0x01 
06F6                          L$87:
06F6    B8 28 00                  MOV         AX,0x0028 
06F9    50                        PUSH        AX 
06FA    BB 00 00                  MOV         BX,offset char far Utils::parmName[] 
06FD    8C D1                     MOV         CX,SS 
06FF    B8 00 00                  MOV         AX,offset char far Utils::lineBuffer[] 
0702    8C D2                     MOV         DX,SS 
0704    0E                        PUSH        CS 
0705    E8 00 00                  CALL        char far * far Utils::getNextToken( char far *, char far *, short unsigned ) 
0708    89 C7                     MOV         DI,AX 
070A    89 56 F8                  MOV         word ptr -0x8[BP],DX 
070D    89 56 F6                  MOV         word ptr -0xa[BP],DX 
0710    36 80 3E 00 00 00         CMP         byte ptr SS:char far Utils::parmName[],0x00 
0716    75 03                     JNE         L$88 
0718    E9 01 FE                  JMP         L$63 
071B                          L$88:
071B    BB 00 00                  MOV         BX,offset char const far Parm_PacketInt[] 
071E    8C D1                     MOV         CX,SS 
0720    B8 00 00                  MOV         AX,offset char far Utils::parmName[] 
0723    8C D2                     MOV         DX,SS 
0725    9A 00 00 00 00            CALL        stricmp_ 
072A    85 C0                     TEST        AX,AX 
072C    75 2A                     JNE         L$91 
072E    8C D1                     MOV         CX,SS 
0730    8D 5E E2                  LEA         BX,-0x1e[BP] 
0733    89 F8                     MOV         AX,DI 
0735    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
0738    E8 00 00                  CALL        int far parseUnsignedHex( char const far *, int unsigned far * ) 
073B    85 C0                     TEST        AX,AX 
073D    75 0A                     JNE         L$90 
073F                          L$89:
073F    C7 46 FA 00 00            MOV         word ptr -0x6[BP],offset char const far Parm_PacketInt[] 
0744    8C D6                     MOV         SI,SS 
0746    E9 D3 FD                  JMP         L$63 
0749                          L$90:
0749    8B 46 E2                  MOV         AX,word ptr -0x1e[BP] 
074C    3D FF 00                  CMP         AX,0x00ff 
074F    77 EE                     JA          L$89 
0751    36 A2 00 00               MOV         byte ptr SS:char unsigned far Utils::packetInt,AL 
0755    E9 C4 FD                  JMP         L$63 
0758                          L$91:
0758    BB 00 00                  MOV         BX,offset char const far Parm_Hostname[] 
075B    8C D1                     MOV         CX,SS 
075D    B8 00 00                  MOV         AX,offset char far Utils::parmName[] 
0760    8C D2                     MOV         DX,SS 
0762    9A 00 00 00 00            CALL        stricmp_ 
0767    85 C0                     TEST        AX,AX 
0769    74 58                     JE          L$92 
076B    BB 00 00                  MOV         BX,offset char const far Parm_IpAddr[] 
076E    8C D1                     MOV         CX,SS 
0770    B8 00 00                  MOV         AX,offset char far Utils::parmName[] 
0773    8C D2                     MOV         DX,SS 
0775    9A 00 00 00 00            CALL        stricmp_ 
077A    85 C0                     TEST        AX,AX 
077C    75 72                     JNE         L$95 
077E    8C D1                     MOV         CX,SS 
0780    8D 5E C6                  LEA         BX,-0x3a[BP] 
0783    89 F8                     MOV         AX,DI 
0785    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
0788    E8 00 00                  CALL        int far parseIpv4Address( char const far *, short unsigned far * ) 
078B    85 C0                     TEST        AX,AX 
078D    74 57                     JE          L$94 
078F    8A 66 C6                  MOV         AH,byte ptr -0x3a[BP] 
0792    8A 76 C8                  MOV         DH,byte ptr -0x38[BP] 
0795    8A 56 CA                  MOV         DL,byte ptr -0x36[BP] 
0798    8A 46 CC                  MOV         AL,byte ptr -0x34[BP] 
079B    36 88 26 00 00            MOV         byte ptr SS:char unsigned far MyIpAddr[],AH 
07A0    36 88 36 01 00            MOV         byte ptr SS:char unsigned far MyIpAddr[]+0x1,DH 
07A5    36 88 16 02 00            MOV         byte ptr SS:char unsigned far MyIpAddr[]+0x2,DL 
07AA    36 A2 03 00               MOV         byte ptr SS:char unsigned far MyIpAddr[]+0x3,AL 
07AE    36 A1 00 00               MOV         AX,word ptr SS:char unsigned far MyIpAddr[] 
07B2    36 8B 16 02 00            MOV         DX,word ptr SS:char unsigned far MyIpAddr[]+0x2 
07B7    36 A3 00 00               MOV         word ptr SS:long unsigned far MyIpAddr_u,AX 
07BB    36 89 16 02 00            MOV         word ptr SS:long unsigned far MyIpAddr_u+0x2,DX 
07C0    E9 59 FD                  JMP         L$63 
07C3                          L$92:
07C3    B8 14 00                  MOV         AX,0x0014 
07C6    50                        PUSH        AX 
07C7    BB 00 00                  MOV         BX,offset char far MyHostname[] 
07CA    B9 00 00                  MOV         CX,seg char far MyHostname[] 
07CD    89 F8                     MOV         AX,DI 
07CF    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
07D2    E8 00 00                  CALL        int far parseWord( char const far *, char far *, short unsigned ) 
07D5    85 C0                     TEST        AX,AX 
07D7    74 03                     JE          L$93 
07D9    E9 40 FD                  JMP         L$63 
07DC                          L$93:
07DC    C7 46 FA 00 00            MOV         word ptr -0x6[BP],offset char const far Parm_Hostname[] 
07E1    8C D6                     MOV         SI,SS 
07E3    E9 36 FD                  JMP         L$63 
07E6                          L$94:
07E6    C7 46 FA 00 00            MOV         word ptr -0x6[BP],offset char const far Parm_IpAddr[] 
07EB    8C D6                     MOV         SI,SS 
07ED    E9 2C FD                  JMP         L$63 
07F0                          L$95:
07F0    BB 00 00                  MOV         BX,offset char const far Parm_Netmask[] 
07F3    8C D1                     MOV         CX,SS 
07F5    B8 00 00                  MOV         AX,offset char far Utils::parmName[] 
07F8    8C D2                     MOV         DX,SS 
07FA    9A 00 00 00 00            CALL        stricmp_ 
07FF    85 C0                     TEST        AX,AX 
0801    75 4F                     JNE         L$97 
0803    8C D1                     MOV         CX,SS 
0805    8D 5E C6                  LEA         BX,-0x3a[BP] 
0808    89 F8                     MOV         AX,DI 
080A    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
080D    E8 00 00                  CALL        int far parseIpv4Address( char const far *, short unsigned far * ) 
0810    85 C0                     TEST        AX,AX 
0812    74 34                     JE          L$96 
0814    8A 66 C6                  MOV         AH,byte ptr -0x3a[BP] 
0817    8A 56 C8                  MOV         DL,byte ptr -0x38[BP] 
081A    8A 46 CA                  MOV         AL,byte ptr -0x36[BP] 
081D    8A 76 CC                  MOV         DH,byte ptr -0x34[BP] 
0820    36 88 26 00 00            MOV         byte ptr SS:char unsigned far Netmask[],AH 
0825    36 88 16 01 00            MOV         byte ptr SS:char unsigned far Netmask[]+0x1,DL 
082A    36 A2 02 00               MOV         byte ptr SS:char unsigned far Netmask[]+0x2,AL 
082E    36 88 36 03 00            MOV         byte ptr SS:char unsigned far Netmask[]+0x3,DH 
0833    36 A1 00 00               MOV         AX,word ptr SS:char unsigned far Netmask[] 
0837    36 8B 16 02 00            MOV         DX,word ptr SS:char unsigned far Netmask[]+0x2 
083C    36 A3 00 00               MOV         word ptr SS:long unsigned far Netmask_u,AX 
0840    36 89 16 02 00            MOV         word ptr SS:long unsigned far Netmask_u+0x2,DX 
0845    E9 D4 FC                  JMP         L$63 
0848                          L$96:
0848    C7 46 FA 00 00            MOV         word ptr -0x6[BP],offset char const far Parm_Netmask[] 
084D    8C D6                     MOV         SI,SS 
084F    E9 CA FC                  JMP         L$63 
0852                          L$97:
0852    BB 00 00                  MOV         BX,offset char const far Parm_Gateway[] 
0855    8C D1                     MOV         CX,SS 
0857    B8 00 00                  MOV         AX,offset char far Utils::parmName[] 
085A    8C D2                     MOV         DX,SS 
085C    9A 00 00 00 00            CALL        stricmp_ 
0861    85 C0                     TEST        AX,AX 
0863    75 3A                     JNE         L$99 
0865    8C D1                     MOV         CX,SS 
0867    8D 5E C6                  LEA         BX,-0x3a[BP] 
086A    89 F8                     MOV         AX,DI 
086C    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
086F    E8 00 00                  CALL        int far parseIpv4Address( char const far *, short unsigned far * ) 
0872    85 C0                     TEST        AX,AX 
0874    74 1F                     JE          L$98 
0876    8A 46 C6                  MOV         AL,byte ptr -0x3a[BP] 
0879    36 A2 00 00               MOV         byte ptr SS:char unsigned far Gateway[],AL 
087D    8A 46 C8                  MOV         AL,byte ptr -0x38[BP] 
0880    36 A2 01 00               MOV         byte ptr SS:char unsigned far Gateway[]+0x1,AL 
0884    8A 46 CA                  MOV         AL,byte ptr -0x36[BP] 
0887    36 A2 02 00               MOV         byte ptr SS:char unsigned far Gateway[]+0x2,AL 
088B    8A 46 CC                  MOV         AL,byte ptr -0x34[BP] 
088E    36 A2 03 00               MOV         byte ptr SS:char unsigned far Gateway[]+0x3,AL 
0892    E9 87 FC                  JMP         L$63 
0895                          L$98:
0895    C7 46 FA 00 00            MOV         word ptr -0x6[BP],offset char const far Parm_Gateway[] 
089A    8C D6                     MOV         SI,SS 
089C    E9 7D FC                  JMP         L$63 
089F                          L$99:
089F    BB 00 00                  MOV         BX,offset char const far Parm_Nameserver[] 
08A2    8C D1                     MOV         CX,SS 
08A4    B8 00 00                  MOV         AX,offset char far Utils::parmName[] 
08A7    8C D2                     MOV         DX,SS 
08A9    9A 00 00 00 00            CALL        stricmp_ 
08AE    85 C0                     TEST        AX,AX 
08B0    75 3A                     JNE         L$101 
08B2    8C D1                     MOV         CX,SS 
08B4    8D 5E C6                  LEA         BX,-0x3a[BP] 
08B7    89 F8                     MOV         AX,DI 
08B9    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
08BC    E8 00 00                  CALL        int far parseIpv4Address( char const far *, short unsigned far * ) 
08BF    85 C0                     TEST        AX,AX 
08C1    74 1F                     JE          L$100 
08C3    8A 46 C6                  MOV         AL,byte ptr -0x3a[BP] 
08C6    36 A2 00 00               MOV         byte ptr SS:char unsigned far Dns::NameServer[],AL 
08CA    8A 46 C8                  MOV         AL,byte ptr -0x38[BP] 
08CD    36 A2 01 00               MOV         byte ptr SS:char unsigned far Dns::NameServer[]+0x1,AL 
08D1    8A 46 CA                  MOV         AL,byte ptr -0x36[BP] 
08D4    36 A2 02 00               MOV         byte ptr SS:char unsigned far Dns::NameServer[]+0x2,AL 
08D8    8A 46 CC                  MOV         AL,byte ptr -0x34[BP] 
08DB    36 A2 03 00               MOV         byte ptr SS:char unsigned far Dns::NameServer[]+0x3,AL 
08DF    E9 3A FC                  JMP         L$63 
08E2                          L$100:
08E2    C7 46 FA 00 00            MOV         word ptr -0x6[BP],offset char const far Parm_Nameserver[] 
08E7    8C D6                     MOV         SI,SS 
08E9    E9 30 FC                  JMP         L$63 
08EC                          L$101:
08EC    BB 00 00                  MOV         BX,offset char const far Parm_Nameserver_preferred[] 
08EF    8C D1                     MOV         CX,SS 
08F1    B8 00 00                  MOV         AX,offset char far Utils::parmName[] 
08F4    8C D2                     MOV         DX,SS 
08F6    9A 00 00 00 00            CALL        stricmp_ 
08FB    85 C0                     TEST        AX,AX 
08FD    75 40                     JNE         L$103 
08FF    8C D1                     MOV         CX,SS 
0901    8D 5E C6                  LEA         BX,-0x3a[BP] 
0904    89 F8                     MOV         AX,DI 
0906    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
0909    E8 00 00                  CALL        int far parseIpv4Address( char const far *, short unsigned far * ) 
090C    85 C0                     TEST        AX,AX 
090E    74 25                     JE          L$102 
0910    8A 46 C6                  MOV         AL,byte ptr -0x3a[BP] 
0913    36 A2 00 00               MOV         byte ptr SS:char unsigned far Preferred_nameserver[],AL 
0917    8A 46 C8                  MOV         AL,byte ptr -0x38[BP] 
091A    36 A2 01 00               MOV         byte ptr SS:char unsigned far Preferred_nameserver[]+0x1,AL 
091E    8A 46 CA                  MOV         AL,byte ptr -0x36[BP] 
0921    36 A2 02 00               MOV         byte ptr SS:char unsigned far Preferred_nameserver[]+0x2,AL 
0925    8A 46 CC                  MOV         AL,byte ptr -0x34[BP] 
0928    36 A2 03 00               MOV         byte ptr SS:char unsigned far Preferred_nameserver[]+0x3,AL 
092C    36 C6 06 00 00 01         MOV         byte ptr SS:bool far Preferred_nameserver_set,0x01 
0932    E9 E7 FB                  JMP         L$63 
0935                          L$102:
0935    C7 46 FA 00 00            MOV         word ptr -0x6[BP],offset char const far Parm_Nameserver_preferred[] 
093A    8C D6                     MOV         SI,SS 
093C    E9 DD FB                  JMP         L$63 
093F                          L$103:
093F    BB 00 00                  MOV         BX,offset char const far Parm_Domain[] 
0942    8C D1                     MOV         CX,SS 
0944    B8 00 00                  MOV         AX,offset char far Utils::parmName[] 
0947    8C D2                     MOV         DX,SS 
0949    9A 00 00 00 00            CALL        stricmp_ 
094E    85 C0                     TEST        AX,AX 
0950    74 5D                     JE          L$107 
0952    BB 00 00                  MOV         BX,offset char const far Parm_HostsFilename[] 
0955    8C D1                     MOV         CX,SS 
0957    B8 00 00                  MOV         AX,offset char far Utils::parmName[] 
095A    8C D2                     MOV         DX,SS 
095C    9A 00 00 00 00            CALL        stricmp_ 
0961    85 C0                     TEST        AX,AX 
0963    74 6F                     JE          L$111 
0965    BB 00 00                  MOV         BX,offset char const far Parm_Mtu[] 
0968    8C D1                     MOV         CX,SS 
096A    B8 00 00                  MOV         AX,offset char far Utils::parmName[] 
096D    8C D2                     MOV         DX,SS 
096F    9A 00 00 00 00            CALL        stricmp_ 
0974    85 C0                     TEST        AX,AX 
0976    75 5A                     JNE         L$110 
0978    50                        PUSH        AX 
0979    50                        PUSH        AX 
097A    8C D1                     MOV         CX,SS 
097C    8D 5E CE                  LEA         BX,-0x32[BP] 
097F    89 F8                     MOV         AX,DI 
0981    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
0984    E8 00 00                  CALL        int far parseUnsignedDecimal( char const far *, long unsigned far *, char const far * far * ) 
0987    85 C0                     TEST        AX,AX 
0989    74 06                     JE          L$104 
098B    83 7E D0 00               CMP         word ptr -0x30[BP],0x0000 
098F    74 63                     JE          L$112 
0991                          L$104:
0991    C7 46 FA 00 00            MOV         word ptr -0x6[BP],offset char const far Parm_Mtu[] 
0996    8C D6                     MOV         SI,SS 
0998    36 A1 00 00               MOV         AX,word ptr SS:short unsigned far MyMTU 
099C                          L$105:
099C    3D 2E 00                  CMP         AX,0x002e 
099F    73 58                     JAE         L$113 
09A1                          L$106:
09A1    C7 46 FA 00 00            MOV         word ptr -0x6[BP],offset char const far Parm_Mtu[] 
09A6    8C D6                     MOV         SI,SS 
09A8    36 A3 00 00               MOV         word ptr SS:short unsigned far MyMTU,AX 
09AC    E9 6D FB                  JMP         L$63 
09AF                          L$107:
09AF    B8 32 00                  MOV         AX,0x0032 
09B2    50                        PUSH        AX 
09B3    BB 00 00                  MOV         BX,offset char far Dns::Domain[] 
09B6    B9 00 00                  MOV         CX,seg char far Dns::Domain[] 
09B9    89 F8                     MOV         AX,DI 
09BB    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
09BE    E8 00 00                  CALL        int far parseWord( char const far *, char far *, short unsigned ) 
09C1    85 C0                     TEST        AX,AX 
09C3    74 03                     JE          L$109 
09C5                          L$108:
09C5    E9 54 FB                  JMP         L$63 
09C8                          L$109:
09C8    C7 46 FA 00 00            MOV         word ptr -0x6[BP],offset char const far Parm_Domain[] 
09CD    8C D6                     MOV         SI,SS 
09CF    E9 4A FB                  JMP         L$63 
09D2                          L$110:
09D2    EB 31                     JMP         L$114 
09D4                          L$111:
09D4    B8 4F 00                  MOV         AX,0x004f 
09D7    50                        PUSH        AX 
09D8    BB 00 00                  MOV         BX,offset char far Dns::HostsFilename[] 
09DB    B9 00 00                  MOV         CX,seg char far Dns::HostsFilename[] 
09DE    89 F8                     MOV         AX,DI 
09E0    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
09E3    E8 00 00                  CALL        int far parseWord( char const far *, char far *, short unsigned ) 
09E6    85 C0                     TEST        AX,AX 
09E8    75 DB                     JNE         L$108 
09EA    C7 46 FA 00 00            MOV         word ptr -0x6[BP],offset char const far Parm_HostsFilename[] 
09EF    8C D6                     MOV         SI,SS 
09F1    E9 28 FB                  JMP         L$63 
09F4                          L$112:
09F4    8B 46 CE                  MOV         AX,word ptr -0x32[BP] 
09F7    EB A3                     JMP         L$105 
09F9                          L$113:
09F9    3D DC 05                  CMP         AX,0x05dc 
09FC    77 A3                     JA          L$106 
09FE    36 A3 00 00               MOV         word ptr SS:short unsigned far MyMTU,AX 
0A02    E9 17 FB                  JMP         L$63 
0A05                          L$114:
0A05    BB CF 00                  MOV         BX,offset L$210 
0A08    B9 00 00                  MOV         CX,utils_DATA1 
0A0B    B8 00 00                  MOV         AX,offset char far Utils::parmName[] 
0A0E    8C D2                     MOV         DX,SS 
0A10    9A 00 00 00 00            CALL        stricmp_ 
0A15    85 C0                     TEST        AX,AX 
0A17    75 29                     JNE         L$116 
0A19    8C D1                     MOV         CX,SS 
0A1B    8D 5E D2                  LEA         BX,-0x2e[BP] 
0A1E    89 F8                     MOV         AX,DI 
0A20    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
0A23    E8 00 00                  CALL        int far parseParenUnsignedLong( char const far *, long unsigned far * ) 
0A26    85 C0                     TEST        AX,AX 
0A28    74 0F                     JE          L$115 
0A2A    8B 46 D2                  MOV         AX,word ptr -0x2e[BP] 
0A2D    89 46 EA                  MOV         word ptr -0x16[BP],AX 
0A30    8B 46 D4                  MOV         AX,word ptr -0x2c[BP] 
0A33    89 46 EC                  MOV         word ptr -0x14[BP],AX 
0A36    E9 E3 FA                  JMP         L$63 
0A39                          L$115:
0A39    89 46 EA                  MOV         word ptr -0x16[BP],AX 
0A3C    89 46 EC                  MOV         word ptr -0x14[BP],AX 
0A3F    E9 DA FA                  JMP         L$63 
0A42                          L$116:
0A42    BB D9 00                  MOV         BX,offset L$211 
0A45    B9 00 00                  MOV         CX,utils_DATA1 
0A48    B8 00 00                  MOV         AX,offset char far Utils::parmName[] 
0A4B    8C D2                     MOV         DX,SS 
0A4D    9A 00 00 00 00            CALL        stricmp_ 
0A52    85 C0                     TEST        AX,AX 
0A54    75 2B                     JNE         L$118 
0A56    50                        PUSH        AX 
0A57    50                        PUSH        AX 
0A58    8C D1                     MOV         CX,SS 
0A5A    8D 5E DA                  LEA         BX,-0x26[BP] 
0A5D    89 F8                     MOV         AX,DI 
0A5F    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
0A62    E8 00 00                  CALL        int far parseUnsignedDecimal( char const far *, long unsigned far *, char const far * far * ) 
0A65    85 C0                     TEST        AX,AX 
0A67    74 0F                     JE          L$117 
0A69    8B 46 DA                  MOV         AX,word ptr -0x26[BP] 
0A6C    89 46 EE                  MOV         word ptr -0x12[BP],AX 
0A6F    8B 46 DC                  MOV         AX,word ptr -0x24[BP] 
0A72    89 46 F2                  MOV         word ptr -0xe[BP],AX 
0A75    E9 A4 FA                  JMP         L$63 
0A78                          L$117:
0A78    89 46 EE                  MOV         word ptr -0x12[BP],AX 
0A7B    89 46 F2                  MOV         word ptr -0xe[BP],AX 
0A7E    E9 9B FA                  JMP         L$63 
0A81                          L$118:
0A81    BB E4 00                  MOV         BX,offset L$212 
0A84    B9 00 00                  MOV         CX,utils_DATA1 
0A87    B8 00 00                  MOV         AX,offset char far Utils::parmName[] 
0A8A    8C D2                     MOV         DX,SS 
0A8C    9A 00 00 00 00            CALL        stricmp_ 
0A91    85 C0                     TEST        AX,AX 
0A93    74 03                     JE          L$119 
0A95    E9 84 FA                  JMP         L$63 
0A98                          L$119:
0A98    50                        PUSH        AX 
0A99    50                        PUSH        AX 
0A9A    8C D1                     MOV         CX,SS 
0A9C    8D 5E D6                  LEA         BX,-0x2a[BP] 
0A9F    89 F8                     MOV         AX,DI 
0AA1    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
0AA4    E8 00 00                  CALL        int far parseUnsignedDecimal( char const far *, long unsigned far *, char const far * far * ) 
0AA7    85 C0                     TEST        AX,AX 
0AA9    74 0F                     JE          L$120 
0AAB    8B 46 D6                  MOV         AX,word ptr -0x2a[BP] 
0AAE    89 46 E4                  MOV         word ptr -0x1c[BP],AX 
0AB1    8B 46 D8                  MOV         AX,word ptr -0x28[BP] 
0AB4    89 46 F0                  MOV         word ptr -0x10[BP],AX 
0AB7    E9 62 FA                  JMP         L$63 
0ABA                          L$120:
0ABA    C7 46 E4 10 0E            MOV         word ptr -0x1c[BP],0x0e10 
0ABF    89 46 F0                  MOV         word ptr -0x10[BP],AX 
0AC2    E9 57 FA                  JMP         L$63 
0AC5                          L$121:
0AC5    56                        PUSH        SI 
0AC6    FF 76 FA                  PUSH        word ptr -0x6[BP] 
0AC9    B8 00 00                  MOV         AX,utils_DATA1 
0ACC    50                        PUSH        AX 
0ACD    B8 FB 00                  MOV         AX,offset L$214 
0AD0    50                        PUSH        AX 
0AD1    16                        PUSH        SS 
0AD2    B8 24 00                  MOV         AX,offset ___iob+0x24 
0AD5    50                        PUSH        AX 
0AD6    9A 00 00 00 00            CALL        fprintf_ 
0ADB    83 C4 0C                  ADD         SP,0x000c 
0ADE    B0 FF                     MOV         AL,0xff 
0AE0    89 EC                     MOV         SP,BP 
0AE2    5D                        POP         BP 
0AE3    5F                        POP         DI 
0AE4    5E                        POP         SI 
0AE5    5A                        POP         DX 
0AE6    59                        POP         CX 
0AE7    5B                        POP         BX 
0AE8    CB                        RETF        
0AE9                          L$122:
0AE9    56                        PUSH        SI 
0AEA    FF 76 FA                  PUSH        word ptr -0x6[BP] 
0AED    B8 00 00                  MOV         AX,utils_DATA1 
0AF0    50                        PUSH        AX 
0AF1    B8 31 01                  MOV         AX,offset L$215 
0AF4    50                        PUSH        AX 
0AF5    16                        PUSH        SS 
0AF6    B8 24 00                  MOV         AX,offset ___iob+0x24 
0AF9    50                        PUSH        AX 
0AFA    9A 00 00 00 00            CALL        fprintf_ 
0AFF    83 C4 0C                  ADD         SP,0x000c 
0B02    B0 FF                     MOV         AL,0xff 
0B04    89 EC                     MOV         SP,BP 
0B06    5D                        POP         BP 
0B07    5F                        POP         DI 
0B08    5E                        POP         SI 
0B09    5A                        POP         DX 
0B0A    59                        POP         CX 
0B0B    5B                        POP         BX 
0B0C    CB                        RETF        
0B0D                          L$123:
0B0D    B8 00 00                  MOV         AX,utils_DATA1 
0B10    50                        PUSH        AX 
0B11    B8 4A 01                  MOV         AX,offset L$216 
0B14    50                        PUSH        AX 
0B15    16                        PUSH        SS 
0B16    B8 24 00                  MOV         AX,offset ___iob+0x24 
0B19    50                        PUSH        AX 
0B1A    9A 00 00 00 00            CALL        fprintf_ 
0B1F    83 C4 08                  ADD         SP,0x0008 
0B22    B0 FF                     MOV         AL,0xff 
0B24    89 EC                     MOV         SP,BP 
0B26    5D                        POP         BP 
0B27    5F                        POP         DI 
0B28    5E                        POP         SI 
0B29    5A                        POP         DX 
0B2A    59                        POP         CX 
0B2B    5B                        POP         BX 
0B2C    CB                        RETF        
0B2D    FC                        CLD         

Routine Size: 1660 bytes,    Routine Base: utils_TEXT + 04B2

0B2E                          void far Utils::parseOptionalEnvVars():
0B2E    52                        PUSH        DX 
0B2F    B8 C7 01                  MOV         AX,offset L$218 
0B32    BA 00 00                  MOV         DX,utils_DATA1 
0B35    9A 00 00 00 00            CALL        getenv_ 
0B3A    85 D2                     TEST        DX,DX 
0B3C    75 06                     JNE         L$124 
0B3E    85 C0                     TEST        AX,AX 
0B40    75 02                     JNE         L$124 
0B42    5A                        POP         DX 
0B43    CB                        RETF        
0B44                          L$124:
0B44    9A 00 00 00 00            CALL        atoi_ 
0B49    36 A2 00 00               MOV         byte ptr SS:char unsigned far mTCP_sleepCallEnabled,AL 
0B4D    5A                        POP         DX 
0B4E    CB                        RETF        
0B4F    FC                        CLD         

Routine Size: 34 bytes,    Routine Base: utils_TEXT + 0B2E

0B50                          __iobuf far * far Utils::openCfgFile():
0B50    53                        PUSH        BX 
0B51    51                        PUSH        CX 
0B52    36 A1 00 00               MOV         AX,word ptr SS:char far * far Utils::CfgFilenamePtr 
0B56    36 8B 16 02 00            MOV         DX,word ptr SS:char far * far Utils::CfgFilenamePtr+0x2 
0B5B    BB D1 01                  MOV         BX,offset L$219 
0B5E    B9 00 00                  MOV         CX,utils_DATA1 
0B61    9A 00 00 00 00            CALL        fopen_ 
0B66    36 A3 00 00               MOV         word ptr SS:__iobuf far * far Utils::CfgFile,AX 
0B6A    36 89 16 02 00            MOV         word ptr SS:__iobuf far * far Utils::CfgFile+0x2,DX 
0B6F    85 D2                     TEST        DX,DX 
0B71    75 04                     JNE         L$125 
0B73    85 C0                     TEST        AX,AX 
0B75    74 0C                     JE          L$126 
0B77                          L$125:
0B77    36 A1 00 00               MOV         AX,word ptr SS:__iobuf far * far Utils::CfgFile 
0B7B    36 8B 16 02 00            MOV         DX,word ptr SS:__iobuf far * far Utils::CfgFile+0x2 
0B80    59                        POP         CX 
0B81    5B                        POP         BX 
0B82    CB                        RETF        
0B83                          L$126:
0B83    36 FF 36 02 00            PUSH        word ptr SS:char far * far Utils::CfgFilenamePtr+0x2 
0B88    36 FF 36 00 00            PUSH        word ptr SS:char far * far Utils::CfgFilenamePtr 
0B8D    16                        PUSH        SS 
0B8E    B8 00 00                  MOV         AX,offset char const far ConfigFileErrMsg[] 
0B91    50                        PUSH        AX 
0B92    16                        PUSH        SS 
0B93    B8 24 00                  MOV         AX,offset ___iob+0x24 
0B96    50                        PUSH        AX 
0B97    9A 00 00 00 00            CALL        fprintf_ 
0B9C    83 C4 0C                  ADD         SP,0x000c 
0B9F    36 A1 00 00               MOV         AX,word ptr SS:__iobuf far * far Utils::CfgFile 
0BA3    36 8B 16 02 00            MOV         DX,word ptr SS:__iobuf far * far Utils::CfgFile+0x2 
0BA8    59                        POP         CX 
0BA9    5B                        POP         BX 
0BAA    CB                        RETF        
0BAB    FC                        CLD         

Routine Size: 92 bytes,    Routine Base: utils_TEXT + 0B50

0BAC                          void far Utils::closeCfgFile():
0BAC    52                        PUSH        DX 
0BAD    36 A1 00 00               MOV         AX,word ptr SS:__iobuf far * far Utils::CfgFile 
0BB1    36 8B 16 02 00            MOV         DX,word ptr SS:__iobuf far * far Utils::CfgFile+0x2 
0BB6    9A 00 00 00 00            CALL        fclose_ 
0BBB    5A                        POP         DX 
0BBC    CB                        RETF        
0BBD    FC                        CLD         

Routine Size: 18 bytes,    Routine Base: utils_TEXT + 0BAC

0BBE                          char signed far Utils::getAppValue( char const far *, char far *, short unsigned ):
0BBE    56                        PUSH        SI 
0BBF    57                        PUSH        DI 
0BC0    55                        PUSH        BP 
0BC1    89 E5                     MOV         BP,SP 
0BC3    83 EC 02                  SUB         SP,0x0002 
0BC6    50                        PUSH        AX 
0BC7    52                        PUSH        DX 
0BC8    53                        PUSH        BX 
0BC9    51                        PUSH        CX 
0BCA    8E D9                     MOV         DS,CX 
0BCC    C6 07 00                  MOV         byte ptr [BX],0x00 
0BCF    31 C0                     XOR         AX,AX 
0BD1    50                        PUSH        AX 
0BD2    36 A1 00 00               MOV         AX,word ptr SS:__iobuf far * far Utils::CfgFile 
0BD6    36 8B 16 02 00            MOV         DX,word ptr SS:__iobuf far * far Utils::CfgFile+0x2 
0BDB    31 DB                     XOR         BX,BX 
0BDD    31 C9                     XOR         CX,CX 
0BDF    9A 00 00 00 00            CALL        fseek_ 
0BE4    85 C0                     TEST        AX,AX 
0BE6    75 1E                     JNE         L$130 
0BE8    31 FF                     XOR         DI,DI 
0BEA                          L$127:
0BEA    36 A1 00 00               MOV         AX,word ptr SS:__iobuf far * far Utils::CfgFile 
0BEE    36 8B 16 02 00            MOV         DX,word ptr SS:__iobuf far * far Utils::CfgFile+0x2 
0BF3    9A 00 00 00 00            CALL        feof_ 
0BF8    85 C0                     TEST        AX,AX 
0BFA    74 0E                     JE          L$131 
0BFC                          L$128:
0BFC    B0 01                     MOV         AL,0x01 
0BFE                          L$129:
0BFE    89 EC                     MOV         SP,BP 
0C00    5D                        POP         BP 
0C01    5F                        POP         DI 
0C02    5E                        POP         SI 
0C03    CA 02 00                  RETF        0x0002 
0C06                          L$130:
0C06    B0 FF                     MOV         AL,0xff 
0C08    EB F4                     JMP         L$129 
0C0A                          L$131:
0C0A    47                        INC         DI 
0C0B    57                        PUSH        DI 
0C0C    B8 A0 00                  MOV         AX,0x00a0 
0C0F    50                        PUSH        AX 
0C10    16                        PUSH        SS 
0C11    B8 00 00                  MOV         AX,offset char far Utils::lineBuffer[] 
0C14    50                        PUSH        AX 
0C15    36 A1 00 00               MOV         AX,word ptr SS:__iobuf far * far Utils::CfgFile 
0C19    36 8B 16 02 00            MOV         DX,word ptr SS:__iobuf far * far Utils::CfgFile+0x2 
0C1E    BB 01 00                  MOV         BX,0x0001 
0C21    0E                        PUSH        CS 
0C22    E8 00 00                  CALL        int far Utils::getLine( __iobuf far *, bool, char far *, int, int ) 
0C25    85 C0                     TEST        AX,AX 
0C27    75 D3                     JNE         L$128 
0C29    B8 00 00                  MOV         AX,offset char far Utils::lineBuffer[] 
0C2C    8C D2                     MOV         DX,SS 
0C2E    0E                        PUSH        CS 
0C2F    E8 00 00                  CALL        bool far Utils::rtrim( char far * ) 
0C32    B8 28 00                  MOV         AX,0x0028 
0C35    50                        PUSH        AX 
0C36    BB 00 00                  MOV         BX,offset char far Utils::parmName[] 
0C39    8C D1                     MOV         CX,SS 
0C3B    B8 00 00                  MOV         AX,offset char far Utils::lineBuffer[] 
0C3E    8C D2                     MOV         DX,SS 
0C40    0E                        PUSH        CS 
0C41    E8 00 00                  CALL        char far * far Utils::getNextToken( char far *, char far *, short unsigned ) 
0C44    89 C6                     MOV         SI,AX 
0C46    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0C49    85 D2                     TEST        DX,DX 
0C4B    75 04                     JNE         L$132 
0C4D    85 C0                     TEST        AX,AX 
0C4F    74 99                     JE          L$127 
0C51                          L$132:
0C51    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
0C54    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
0C57    B8 00 00                  MOV         AX,offset char far Utils::parmName[] 
0C5A    8C D2                     MOV         DX,SS 
0C5C    9A 00 00 00 00            CALL        stricmp_ 
0C61    85 C0                     TEST        AX,AX 
0C63    75 85                     JNE         L$127 
0C65                          L$133:
0C65    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0C68    8A 04                     MOV         AL,byte ptr [SI] 
0C6A    84 C0                     TEST        AL,AL 
0C6C    74 0E                     JE          L$134 
0C6E    30 E4                     XOR         AH,AH 
0C70    9A 00 00 00 00            CALL        isspace_ 
0C75    85 C0                     TEST        AX,AX 
0C77    74 03                     JE          L$134 
0C79    46                        INC         SI 
0C7A    EB E9                     JMP         L$133 
0C7C                          L$134:
0C7C    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
0C7F    48                        DEC         AX 
0C80    50                        PUSH        AX 
0C81    89 F3                     MOV         BX,SI 
0C83    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
0C86    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
0C89    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
0C8C    9A 00 00 00 00            CALL        strncpy_ 
0C91    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
0C94    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
0C97    03 5E 0A                  ADD         BX,word ptr 0xa[BP] 
0C9A    C6 47 FF 00               MOV         byte ptr -0x1[BX],0x00 
0C9E    30 C0                     XOR         AL,AL 
0CA0    89 EC                     MOV         SP,BP 
0CA2    5D                        POP         BP 
0CA3    5F                        POP         DI 
0CA4    5E                        POP         SI 
0CA5    CA 02 00                  RETF        0x0002 

Routine Size: 234 bytes,    Routine Base: utils_TEXT + 0BBE

0CA8                          char signed far Utils::initStack( char unsigned, char unsigned, void (far *)(), void (far *)()):
0CA8    56                        PUSH        SI 
0CA9    57                        PUSH        DI 
0CAA    55                        PUSH        BP 
0CAB    89 E5                     MOV         BP,SP 
0CAD    83 EC 0E                  SUB         SP,0x000e 
0CB0    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
0CB3    88 56 FC                  MOV         byte ptr -0x4[BP],DL 
0CB6    8B 7E 0A                  MOV         DI,word ptr 0xa[BP] 
0CB9    8B 76 0C                  MOV         SI,word ptr 0xc[BP] 
0CBC    31 C0                     XOR         AX,AX 
0CBE    31 D2                     XOR         DX,DX 
0CC0    9A 00 00 00 00            CALL        time_ 
0CC5    9A 00 00 00 00            CALL        srand_ 
0CCA    9A 00 00 00 00            CALL        char signed far Buffer_init() 
0CCF    84 C0                     TEST        AL,AL 
0CD1    74 03                     JE          L$135 
0CD3    E9 55 01                  JMP         L$150 
0CD6                          L$135:
0CD6    36 A0 00 00               MOV         AL,byte ptr SS:char unsigned far Utils::packetInt 
0CDA    30 E4                     XOR         AH,AH 
0CDC    9A 00 00 00 00            CALL        char signed far Packet_init( char unsigned ) 
0CE1    84 C0                     TEST        AL,AL 
0CE3    74 03                     JE          L$136 
0CE5    E9 6A 01                  JMP         L$153 
0CE8                          L$136:
0CE8    B8 1B 00                  MOV         AX,0x001b 
0CEB    9A 00 00 00 00            CALL        _dos_getvect_ 
0CF0    36 A3 00 00               MOV         word ptr SS:void (far * far Utils::oldCtrlBreakHandler)(),AX 
0CF4    36 89 16 02 00            MOV         word ptr SS:void (far * far Utils::oldCtrlBreakHandler)()+0x2,DX 
0CF9    B8 23 00                  MOV         AX,0x0023 
0CFC    9A 00 00 00 00            CALL        _dos_getvect_ 
0D01    36 A3 00 00               MOV         word ptr SS:void (far * far Utils::oldCtrlCHandler)(),AX 
0D05    36 89 16 02 00            MOV         word ptr SS:void (far * far Utils::oldCtrlCHandler)()+0x2,DX 
0D0A    B8 1B 00                  MOV         AX,0x001b 
0D0D    9A 00 00 00 00            CALL        _dos_setvect_ 
0D12    89 FB                     MOV         BX,DI 
0D14    89 F1                     MOV         CX,SI 
0D16    B8 23 00                  MOV         AX,0x0023 
0D19    9A 00 00 00 00            CALL        _dos_setvect_ 
0D1E    B8 00 00                  MOV         AX,offset char unsigned far MyEthAddr[] 
0D21    8C D2                     MOV         DX,SS 
0D23    9A 00 00 00 00            CALL        void far Packet_get_addr( char unsigned far * ) 
0D28    BB 00 00                  MOV         BX,offset void far Ip::process( char unsigned far *, short unsigned ) 
0D2B    B9 00 00                  MOV         CX,seg void far Ip::process( char unsigned far *, short unsigned ) 
0D2E    B8 00 08                  MOV         AX,0x0800 
0D31    9A 00 00 00 00            CALL        char signed far Packet_registerEtherType( short unsigned, void (far *)()) 
0D36    84 C0                     TEST        AL,AL 
0D38    74 03                     JE          L$138 
0D3A                          L$137:
0D3A    E9 21 01                  JMP         L$155 
0D3D                          L$138:
0D3D    BB 00 00                  MOV         BX,offset void far Arp::processArp( char unsigned far *, short unsigned ) 
0D40    B9 00 00                  MOV         CX,seg void far Arp::processArp( char unsigned far *, short unsigned ) 
0D43    B8 06 08                  MOV         AX,0x0806 
0D46    9A 00 00 00 00            CALL        char signed far Packet_registerEtherType( short unsigned, void (far *)()) 
0D4B    84 C0                     TEST        AL,AL 
0D4D    75 EB                     JNE         L$137 
0D4F    9A 00 00 00 00            CALL        void far Timer_start() 
0D54    9A 00 00 00 00            CALL        void far Arp::init() 
0D59    9A 00 00 00 00            CALL        int far Ip::initForReassembly() 
0D5E    85 C0                     TEST        AX,AX 
0D60    74 03                     JE          L$139 
0D62    E9 0D 01                  JMP         L$157 
0D65                          L$139:
0D65    9A 00 00 00 00            CALL        void far Icmp::init() 
0D6A    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
0D6D    30 E4                     XOR         AH,AH 
0D6F    9A 00 00 00 00            CALL        char signed far TcpSocketMgr::init( char unsigned ) 
0D74    84 C0                     TEST        AL,AL 
0D76    74 03                     JE          L$140 
0D78    E9 1F 01                  JMP         L$158 
0D7B                          L$140:
0D7B    8A 46 FC                  MOV         AL,byte ptr -0x4[BP] 
0D7E    30 E4                     XOR         AH,AH 
0D80    9A 00 00 00 00            CALL        char signed far TcpBuffer::init( char unsigned ) 
0D85    84 C0                     TEST        AL,AL 
0D87    74 03                     JE          L$141 
0D89    E9 36 01                  JMP         L$159 
0D8C                          L$141:
0D8C    9A 00 00 00 00            CALL        char signed far Dns::init() 
0D91    84 C0                     TEST        AL,AL 
0D93    74 03                     JE          L$142 
0D95    E9 52 01                  JMP         L$160 
0D98                          L$142:
0D98    BB BC 00                  MOV         BX,0x00bc 
0D9B    30 E4                     XOR         AH,AH 
0D9D    8E D8                     MOV         DS,AX 
0D9F    36 80 3E 00 00 00         CMP         byte ptr SS:char unsigned far mTCP_sleepCallEnabled,0x00 
0DA5    74 03                     JE          L$143 
0DA7    E9 68 01                  JMP         L$161 
0DAA                          L$143:
0DAA    9A 00 00 00 00            CALL        void far Buffer_startReceiving() 
0DAF    36 8B 36 00 00            MOV         SI,word ptr SS:long unsigned volatile far Timer_CurrentTicks 
0DB4    36 8B 3E 02 00            MOV         DI,word ptr SS:long unsigned volatile far Timer_CurrentTicks+0x2 
0DB9    89 76 F8                  MOV         word ptr -0x8[BP],SI 
0DBC    89 7E FA                  MOV         word ptr -0x6[BP],DI 
0DBF                          L$144:
0DBF    36 8B 1E 00 00            MOV         BX,word ptr SS:long unsigned volatile far Timer_CurrentTicks 
0DC4    2B 5E F8                  SUB         BX,word ptr -0x8[BP] 
0DC7    36 8B 0E 02 00            MOV         CX,word ptr SS:long unsigned volatile far Timer_CurrentTicks+0x2 
0DCC    1B 4E FA                  SBB         CX,word ptr -0x6[BP] 
0DCF    75 57                     JNE         L$149 
0DD1    83 FB 03                  CMP         BX,0x0003 
0DD4    73 52                     JAE         L$149 
0DD6    8C D1                     MOV         CX,SS 
0DD8    8D 5E F2                  LEA         BX,-0xe[BP] 
0DDB    B8 00 00                  MOV         AX,offset char unsigned far MyIpAddr[] 
0DDE    8C D2                     MOV         DX,SS 
0DE0    9A 00 00 00 00            CALL        char signed far Arp::resolve( char unsigned far *, char unsigned far * ) 
0DE5    84 C0                     TEST        AL,AL 
0DE7    74 66                     JE          L$152 
0DE9    36 A0 00 00               MOV         AL,byte ptr SS:char unsigned far Buffer_first 
0DED    36 3A 06 00 00            CMP         AL,byte ptr SS:char unsigned far Buffer_next 
0DF2    74 67                     JE          L$154 
0DF4    9A 00 00 00 00            CALL        void far Packet_process_internal() 
0DF9                          L$145:
0DF9    36 80 3E 00 00 00         CMP         byte ptr SS:char unsigned far Ip::fragsInReassembly,0x00 
0DFF    74 05                     JE          L$146 
0E01    9A 00 00 00 00            CALL        void far Ip::purgeOverdue() 
0E06                          L$146:
0E06    36 83 3E 00 00 00         CMP         word ptr SS:short unsigned far Arp::pendingEntries,0x0000 
0E0C    75 5D                     JNE         L$156 
0E0E                          L$147:
0E0E    36 3B 3E 02 00            CMP         DI,word ptr SS:long unsigned volatile far Timer_CurrentTicks+0x2 
0E13    75 07                     JNE         L$148 
0E15    36 3B 36 00 00            CMP         SI,word ptr SS:long unsigned volatile far Timer_CurrentTicks 
0E1A    74 F2                     JE          L$147 
0E1C                          L$148:
0E1C    36 8B 36 00 00            MOV         SI,word ptr SS:long unsigned volatile far Timer_CurrentTicks 
0E21    36 8B 3E 02 00            MOV         DI,word ptr SS:long unsigned volatile far Timer_CurrentTicks+0x2 
0E26    EB 97                     JMP         L$144 
0E28                          L$149:
0E28    E9 71 01                  JMP         L$168 
0E2B                          L$150:
0E2B    B8 00 00                  MOV         AX,utils_DATA1 
0E2E    50                        PUSH        AX 
0E2F    B8 D3 01                  MOV         AX,offset L$220 
0E32                          L$151:
0E32    50                        PUSH        AX 
0E33    16                        PUSH        SS 
0E34    B8 00 00                  MOV         AX,offset char const far InitErrorMsg[] 
0E37    50                        PUSH        AX 
0E38    16                        PUSH        SS 
0E39    B8 24 00                  MOV         AX,offset ___iob+0x24 
0E3C    50                        PUSH        AX 
0E3D    9A 00 00 00 00            CALL        fprintf_ 
0E42    83 C4 0C                  ADD         SP,0x000c 
0E45    B0 FF                     MOV         AL,0xff 
0E47    89 EC                     MOV         SP,BP 
0E49    5D                        POP         BP 
0E4A    5F                        POP         DI 
0E4B    5E                        POP         SI 
0E4C    CA 04 00                  RETF        0x0004 
0E4F                          L$152:
0E4F    E9 DC 00                  JMP         L$164 
0E52                          L$153:
0E52    B8 00 00                  MOV         AX,utils_DATA1 
0E55    50                        PUSH        AX 
0E56    B8 E2 01                  MOV         AX,offset L$221 
0E59    EB D7                     JMP         L$151 
0E5B                          L$154:
0E5B    E9 21 01                  JMP         L$165 
0E5E                          L$155:
0E5E    0E                        PUSH        CS 
0E5F    E8 00 00                  CALL        void far Utils::endStack() 
0E62    B8 00 00                  MOV         AX,utils_DATA1 
0E65    50                        PUSH        AX 
0E66    B8 F0 01                  MOV         AX,offset L$222 
0E69    EB C7                     JMP         L$151 
0E6B                          L$156:
0E6B    9A 00 00 00 00            CALL        void far Arp::driveArp2() 
0E70    EB 9C                     JMP         L$147 
0E72                          L$157:
0E72    B8 00 00                  MOV         AX,utils_DATA1 
0E75    50                        PUSH        AX 
0E76    B8 FB 01                  MOV         AX,offset L$223 
0E79    50                        PUSH        AX 
0E7A    16                        PUSH        SS 
0E7B    B8 00 00                  MOV         AX,offset char const far InitErrorMsg[] 
0E7E    50                        PUSH        AX 
0E7F    16                        PUSH        SS 
0E80    B8 24 00                  MOV         AX,offset ___iob+0x24 
0E83    50                        PUSH        AX 
0E84    9A 00 00 00 00            CALL        fprintf_ 
0E89    83 C4 0C                  ADD         SP,0x000c 
0E8C    0E                        PUSH        CS 
0E8D    E8 00 00                  CALL        void far Utils::endStack() 
0E90    B0 FF                     MOV         AL,0xff 
0E92    89 EC                     MOV         SP,BP 
0E94    5D                        POP         BP 
0E95    5F                        POP         DI 
0E96    5E                        POP         SI 
0E97    CA 04 00                  RETF        0x0004 
0E9A                          L$158:
0E9A    B8 00 00                  MOV         AX,utils_DATA1 
0E9D    50                        PUSH        AX 
0E9E    B8 11 02                  MOV         AX,offset L$224 
0EA1    50                        PUSH        AX 
0EA2    16                        PUSH        SS 
0EA3    B8 00 00                  MOV         AX,offset char const far InitErrorMsg[] 
0EA6    50                        PUSH        AX 
0EA7    16                        PUSH        SS 
0EA8    B8 24 00                  MOV         AX,offset ___iob+0x24 
0EAB    50                        PUSH        AX 
0EAC    9A 00 00 00 00            CALL        fprintf_ 
0EB1    83 C4 0C                  ADD         SP,0x000c 
0EB4    0E                        PUSH        CS 
0EB5    E8 00 00                  CALL        void far Utils::endStack() 
0EB8    B0 FF                     MOV         AL,0xff 
0EBA    89 EC                     MOV         SP,BP 
0EBC    5D                        POP         BP 
0EBD    5F                        POP         DI 
0EBE    5E                        POP         SI 
0EBF    CA 04 00                  RETF        0x0004 
0EC2                          L$159:
0EC2    B8 00 00                  MOV         AX,utils_DATA1 
0EC5    50                        PUSH        AX 
0EC6    B8 1D 02                  MOV         AX,offset L$225 
0EC9    50                        PUSH        AX 
0ECA    16                        PUSH        SS 
0ECB    B8 00 00                  MOV         AX,offset char const far InitErrorMsg[] 
0ECE    50                        PUSH        AX 
0ECF    16                        PUSH        SS 
0ED0    B8 24 00                  MOV         AX,offset ___iob+0x24 
0ED3    50                        PUSH        AX 
0ED4    9A 00 00 00 00            CALL        fprintf_ 
0ED9    83 C4 0C                  ADD         SP,0x000c 
0EDC    0E                        PUSH        CS 
0EDD    E8 00 00                  CALL        void far Utils::endStack() 
0EE0    B0 FF                     MOV         AL,0xff 
0EE2    89 EC                     MOV         SP,BP 
0EE4    5D                        POP         BP 
0EE5    5F                        POP         DI 
0EE6    5E                        POP         SI 
0EE7    CA 04 00                  RETF        0x0004 
0EEA                          L$160:
0EEA    B8 00 00                  MOV         AX,utils_DATA1 
0EED    50                        PUSH        AX 
0EEE    B8 29 02                  MOV         AX,offset L$226 
0EF1    50                        PUSH        AX 
0EF2    16                        PUSH        SS 
0EF3    B8 00 00                  MOV         AX,offset char const far InitErrorMsg[] 
0EF6    50                        PUSH        AX 
0EF7    16                        PUSH        SS 
0EF8    B8 24 00                  MOV         AX,offset ___iob+0x24 
0EFB    50                        PUSH        AX 
0EFC    9A 00 00 00 00            CALL        fprintf_ 
0F01    83 C4 0C                  ADD         SP,0x000c 
0F04    0E                        PUSH        CS 
0F05    E8 00 00                  CALL        void far Utils::endStack() 
0F08    B0 FF                     MOV         AL,0xff 
0F0A    89 EC                     MOV         SP,BP 
0F0C    5D                        POP         BP 
0F0D    5F                        POP         DI 
0F0E    5E                        POP         SI 
0F0F    CA 04 00                  RETF        0x0004 
0F12                          L$161:
0F12    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
0F15    0B 07                     OR          AX,word ptr [BX] 
0F17    75 03                     JNE         L$163 
0F19                          L$162:
0F19    E9 8E FE                  JMP         L$143 
0F1C                          L$163:
0F1C    B8 80 16                  MOV         AX,0x1680 
0F1F    CD 2F                     INT         0x2f 
0F21    84 C0                     TEST        AL,AL 
0F23    75 F4                     JNE         L$162 
0F25    36 C6 06 00 00 01         MOV         byte ptr SS:char unsigned far mTCP_releaseTimesliceEnabled,0x01 
0F2B    E9 7C FE                  JMP         L$143 
0F2E                          L$164:
0F2E    36 A0 03 00               MOV         AL,byte ptr SS:char unsigned far MyIpAddr[]+0x3 
0F32    30 E4                     XOR         AH,AH 
0F34    50                        PUSH        AX 
0F35    36 A0 02 00               MOV         AL,byte ptr SS:char unsigned far MyIpAddr[]+0x2 
0F39    50                        PUSH        AX 
0F3A    36 A0 01 00               MOV         AL,byte ptr SS:char unsigned far MyIpAddr[]+0x1 
0F3E    50                        PUSH        AX 
0F3F    36 A0 00 00               MOV         AL,byte ptr SS:char unsigned far MyIpAddr[] 
0F43    50                        PUSH        AX 
0F44    8A 46 F7                  MOV         AL,byte ptr -0x9[BP] 
0F47    50                        PUSH        AX 
0F48    8A 46 F6                  MOV         AL,byte ptr -0xa[BP] 
0F4B    50                        PUSH        AX 
0F4C    8A 46 F5                  MOV         AL,byte ptr -0xb[BP] 
0F4F    50                        PUSH        AX 
0F50    8A 46 F4                  MOV         AL,byte ptr -0xc[BP] 
0F53    50                        PUSH        AX 
0F54    8A 46 F3                  MOV         AL,byte ptr -0xd[BP] 
0F57    50                        PUSH        AX 
0F58    8A 46 F2                  MOV         AL,byte ptr -0xe[BP] 
0F5B    50                        PUSH        AX 
0F5C    B8 00 00                  MOV         AX,utils_DATA1 
0F5F    50                        PUSH        AX 
0F60    B8 2D 02                  MOV         AX,offset L$227 
0F63    50                        PUSH        AX 
0F64    16                        PUSH        SS 
0F65    B8 24 00                  MOV         AX,offset ___iob+0x24 
0F68    50                        PUSH        AX 
0F69    9A 00 00 00 00            CALL        fprintf_ 
0F6E    83 C4 1C                  ADD         SP,0x001c 
0F71    0E                        PUSH        CS 
0F72    E8 00 00                  CALL        void far Utils::endStack() 
0F75    B0 FF                     MOV         AL,0xff 
0F77    89 EC                     MOV         SP,BP 
0F79    5D                        POP         BP 
0F7A    5F                        POP         DI 
0F7B    5E                        POP         SI 
0F7C    CA 04 00                  RETF        0x0004 
0F7F                          L$165:
0F7F    36 80 3E 00 00 00         CMP         byte ptr SS:char unsigned far mTCP_sleepCallEnabled,0x00 
0F85    75 03                     JNE         L$167 
0F87                          L$166:
0F87    E9 6F FE                  JMP         L$145 
0F8A                          L$167:
0F8A    CD 28                     INT         0x28 
0F8C    36 80 3E 00 00 00         CMP         byte ptr SS:char unsigned far mTCP_releaseTimesliceEnabled,0x00 
0F92    74 F3                     JE          L$166 
0F94    B8 80 16                  MOV         AX,0x1680 
0F97    CD 2F                     INT         0x2f 
0F99    E9 5D FE                  JMP         L$145 
0F9C                          L$168:
0F9C    9A 00 00 00 00            CALL        void far Arp::clearPendingTable() 
0FA1    30 C0                     XOR         AL,AL 
0FA3    89 EC                     MOV         SP,BP 
0FA5    5D                        POP         BP 
0FA6    5F                        POP         DI 
0FA7    5E                        POP         SI 
0FA8    CA 04 00                  RETF        0x0004 
0FAB    FC                        CLD         

Routine Size: 772 bytes,    Routine Base: utils_TEXT + 0CA8

0FAC                          void far Utils::endStack():
0FAC    53                        PUSH        BX 
0FAD    51                        PUSH        CX 
0FAE    52                        PUSH        DX 
0FAF    9A 00 00 00 00            CALL        void far Buffer_stopReceiving() 
0FB4    9A 00 00 00 00            CALL        char signed far Packet_release_type() 
0FB9    9A 00 00 00 00            CALL        void far Dns::stop() 
0FBE    9A 00 00 00 00            CALL        void far TcpSocketMgr::stop() 
0FC3    9A 00 00 00 00            CALL        void far TcpBuffer::stop() 
0FC8    9A 00 00 00 00            CALL        void far Ip::reassemblyStop() 
0FCD    9A 00 00 00 00            CALL        void far Timer_stop() 
0FD2    36 8B 1E 00 00            MOV         BX,word ptr SS:void (far * far Utils::oldCtrlBreakHandler)() 
0FD7    36 8B 0E 02 00            MOV         CX,word ptr SS:void (far * far Utils::oldCtrlBreakHandler)()+0x2 
0FDC    B8 1B 00                  MOV         AX,0x001b 
0FDF    9A 00 00 00 00            CALL        _dos_setvect_ 
0FE4    36 8B 1E 00 00            MOV         BX,word ptr SS:void (far * far Utils::oldCtrlCHandler)() 
0FE9    36 8B 0E 02 00            MOV         CX,word ptr SS:void (far * far Utils::oldCtrlCHandler)()+0x2 
0FEE    B8 23 00                  MOV         AX,0x0023 
0FF1    9A 00 00 00 00            CALL        _dos_setvect_ 
0FF6    9A 00 00 00 00            CALL        void far Buffer_stop() 
0FFB    9A 00 00 00 00            CALL        _heapchk_ 
1000    85 C0                     TEST        AX,AX 
1002    75 0D                     JNE         L$170 
1004                          L$169:
1004    31 C0                     XOR         AX,AX 
1006    31 D2                     XOR         DX,DX 
1008    9A 00 00 00 00            CALL        fflush_ 
100D    5A                        POP         DX 
100E    59                        POP         CX 
100F    5B                        POP         BX 
1010    CB                        RETF        
1011                          L$170:
1011    B8 00 00                  MOV         AX,utils_DATA1 
1014    50                        PUSH        AX 
1015    B8 9F 02                  MOV         AX,offset L$228 
1018    50                        PUSH        AX 
1019    16                        PUSH        SS 
101A    B8 24 00                  MOV         AX,offset ___iob+0x24 
101D    50                        PUSH        AX 
101E    9A 00 00 00 00            CALL        fprintf_ 
1023    83 C4 08                  ADD         SP,0x0008 
1026    EB DC                     JMP         L$169 

Routine Size: 124 bytes,    Routine Base: utils_TEXT + 0FAC

1028                          void far Utils::dumpStats( __iobuf far * ):
1028    53                        PUSH        BX 
1029    51                        PUSH        CX 
102A    89 C3                     MOV         BX,AX 
102C    89 D1                     MOV         CX,DX 
102E    9A 00 00 00 00            CALL        void far Tcp::dumpStats( __iobuf far * ) 
1033    89 D8                     MOV         AX,BX 
1035    89 CA                     MOV         DX,CX 
1037    9A 00 00 00 00            CALL        void far Udp::dumpStats( __iobuf far * ) 
103C    89 D8                     MOV         AX,BX 
103E    89 CA                     MOV         DX,CX 
1040    9A 00 00 00 00            CALL        void far Ip::dumpStats( __iobuf far * ) 
1045    89 D8                     MOV         AX,BX 
1047    89 CA                     MOV         DX,CX 
1049    9A 00 00 00 00            CALL        void far Arp::dumpStats( __iobuf far * ) 
104E    89 D8                     MOV         AX,BX 
1050    89 CA                     MOV         DX,CX 
1052    9A 00 00 00 00            CALL        void far Packet_dumpStats( __iobuf far * ) 
1057    59                        POP         CX 
1058    5B                        POP         BX 
1059    CB                        RETF        

Routine Size: 50 bytes,    Routine Base: utils_TEXT + 1028

105A                          long unsigned far Utils::timeDiff( dostime_t, dostime_t ):
105A    56                        PUSH        SI 
105B    57                        PUSH        DI 
105C    55                        PUSH        BP 
105D    89 E5                     MOV         BP,SP 
105F    83 EC 06                  SUB         SP,0x0006 
1062    50                        PUSH        AX 
1063    52                        PUSH        DX 
1064    53                        PUSH        BX 
1065    51                        PUSH        CX 
1066    88 D0                     MOV         AL,DL 
1068    30 E4                     XOR         AH,AH 
106A    31 D2                     XOR         DX,DX 
106C    BB 64 00                  MOV         BX,0x0064 
106F    31 C9                     XOR         CX,CX 
1071    9A 00 00 00 00            CALL        __I4M 
1076    89 C3                     MOV         BX,AX 
1078    8A 46 F7                  MOV         AL,byte ptr -0x9[BP] 
107B    30 E4                     XOR         AH,AH 
107D    31 F6                     XOR         SI,SI 
107F    89 C7                     MOV         DI,AX 
1081    01 DF                     ADD         DI,BX 
1083    11 D6                     ADC         SI,DX 
1085    8A 46 F9                  MOV         AL,byte ptr -0x7[BP] 
1088    31 D2                     XOR         DX,DX 
108A    BB 70 17                  MOV         BX,0x1770 
108D    31 C9                     XOR         CX,CX 
108F    9A 00 00 00 00            CALL        __I4M 
1094    01 C7                     ADD         DI,AX 
1096    11 D6                     ADC         SI,DX 
1098    8A 46 F8                  MOV         AL,byte ptr -0x8[BP] 
109B    30 E4                     XOR         AH,AH 
109D    31 D2                     XOR         DX,DX 
109F    BB 40 7E                  MOV         BX,0x7e40 
10A2    B9 05 00                  MOV         CX,0x0005 
10A5    9A 00 00 00 00            CALL        __I4M 
10AA    01 C7                     ADD         DI,AX 
10AC    11 D6                     ADC         SI,DX 
10AE    8A 46 F2                  MOV         AL,byte ptr -0xe[BP] 
10B1    30 E4                     XOR         AH,AH 
10B3    31 D2                     XOR         DX,DX 
10B5    BB 64 00                  MOV         BX,0x0064 
10B8    31 C9                     XOR         CX,CX 
10BA    9A 00 00 00 00            CALL        __I4M 
10BF    89 C3                     MOV         BX,AX 
10C1    8A 46 F3                  MOV         AL,byte ptr -0xd[BP] 
10C4    30 E4                     XOR         AH,AH 
10C6    C7 46 FC 00 00            MOV         word ptr -0x4[BP],0x0000 
10CB    01 D8                     ADD         AX,BX 
10CD    89 46 FE                  MOV         word ptr -0x2[BP],AX 
10D0    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
10D3    11 D0                     ADC         AX,DX 
10D5    89 46 FA                  MOV         word ptr -0x6[BP],AX 
10D8    8A 46 F5                  MOV         AL,byte ptr -0xb[BP] 
10DB    30 E4                     XOR         AH,AH 
10DD    31 D2                     XOR         DX,DX 
10DF    BB 70 17                  MOV         BX,0x1770 
10E2    31 C9                     XOR         CX,CX 
10E4    9A 00 00 00 00            CALL        __I4M 
10E9    8B 5E FE                  MOV         BX,word ptr -0x2[BP] 
10EC    01 C3                     ADD         BX,AX 
10EE    89 5E FC                  MOV         word ptr -0x4[BP],BX 
10F1    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
10F4    11 D0                     ADC         AX,DX 
10F6    89 46 FE                  MOV         word ptr -0x2[BP],AX 
10F9    8A 46 F4                  MOV         AL,byte ptr -0xc[BP] 
10FC    30 E4                     XOR         AH,AH 
10FE    31 D2                     XOR         DX,DX 
1100    BB 40 7E                  MOV         BX,0x7e40 
1103    B9 05 00                  MOV         CX,0x0005 
1106    9A 00 00 00 00            CALL        __I4M 
110B    89 C3                     MOV         BX,AX 
110D    89 D0                     MOV         AX,DX 
110F    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
1112    01 DA                     ADD         DX,BX 
1114    13 46 FE                  ADC         AX,word ptr -0x2[BP] 
1117    39 F0                     CMP         AX,SI 
1119    72 06                     JB          L$171 
111B    75 1C                     JNE         L$172 
111D    39 FA                     CMP         DX,DI 
111F    73 18                     JAE         L$172 
1121                          L$171:
1121    81 C2 00 D6               ADD         DX,0xd600 
1125    89 C3                     MOV         BX,AX 
1127    81 D3 83 00               ADC         BX,0x0083 
112B    29 FA                     SUB         DX,DI 
112D    19 F3                     SBB         BX,SI 
112F    89 D0                     MOV         AX,DX 
1131    89 DA                     MOV         DX,BX 
1133    89 EC                     MOV         SP,BP 
1135    5D                        POP         BP 
1136    5F                        POP         DI 
1137    5E                        POP         SI 
1138    CB                        RETF        
1139                          L$172:
1139    29 FA                     SUB         DX,DI 
113B    89 C3                     MOV         BX,AX 
113D    19 F3                     SBB         BX,SI 
113F    89 D0                     MOV         AX,DX 
1141    89 DA                     MOV         DX,BX 
1143    89 EC                     MOV         SP,BP 
1145    5D                        POP         BP 
1146    5F                        POP         DI 
1147    5E                        POP         SI 
1148    CB                        RETF        
1149    FC                        CLD         
114A                          L$173:
114A    BF 11                                           DW	offset L$180
114C    31 12                                           DW	offset L$187
114E    8E 12                                           DW	offset L$193
1150    C7 12                                           DW	offset L$195

Routine Size: 248 bytes,    Routine Base: utils_TEXT + 105A

1152                          char far * far Utils::getNextToken( char far *, char far *, short unsigned ):
1152    56                        PUSH        SI 
1153    57                        PUSH        DI 
1154    55                        PUSH        BP 
1155    89 E5                     MOV         BP,SP 
1157    83 EC 0C                  SUB         SP,0x000c 
115A    50                        PUSH        AX 
115B    52                        PUSH        DX 
115C    89 DE                     MOV         SI,BX 
115E    89 4E FE                  MOV         word ptr -0x2[BP],CX 
1161    85 D2                     TEST        DX,DX 
1163    75 17                     JNE         L$176 
1165    85 C0                     TEST        AX,AX 
1167    75 13                     JNE         L$176 
1169    8E D9                     MOV         DS,CX 
116B                          L$174:
116B    C6 04 00                  MOV         byte ptr [SI],0x00 
116E                          L$175:
116E    31 C9                     XOR         CX,CX 
1170    31 D2                     XOR         DX,DX 
1172    89 C8                     MOV         AX,CX 
1174    89 EC                     MOV         SP,BP 
1176    5D                        POP         BP 
1177    5F                        POP         DI 
1178    5E                        POP         SI 
1179    CA 02 00                  RETF        0x0002 
117C                          L$176:
117C    9A 00 00 00 00            CALL        strlen_ 
1181    89 46 F6                  MOV         word ptr -0xa[BP],AX 
1184    31 DB                     XOR         BX,BX 
1186                          L$177:
1186    3B 5E F6                  CMP         BX,word ptr -0xa[BP] 
1189    7D 18                     JGE         L$178 
118B    8E 5E F0                  MOV         DS,word ptr -0x10[BP] 
118E    8B 7E F2                  MOV         DI,word ptr -0xe[BP] 
1191    01 DF                     ADD         DI,BX 
1193    8A 05                     MOV         AL,byte ptr [DI] 
1195    30 E4                     XOR         AH,AH 
1197    9A 00 00 00 00            CALL        isspace_ 
119C    85 C0                     TEST        AX,AX 
119E    74 03                     JE          L$178 
11A0    43                        INC         BX 
11A1    EB E3                     JMP         L$177 
11A3                          L$178:
11A3    3B 5E F6                  CMP         BX,word ptr -0xa[BP] 
11A6    74 30                     JE          L$181 
11A8    31 C9                     XOR         CX,CX 
11AA    31 D2                     XOR         DX,DX 
11AC                          L$179:
11AC    3B 5E F6                  CMP         BX,word ptr -0xa[BP] 
11AF    7D 3F                     JGE         L$183 
11B1    83 F9 03                  CMP         CX,0x0003 
11B4    77 51                     JA          L$184 
11B6    89 CF                     MOV         DI,CX 
11B8    D1 E7                     SHL         DI,0x01 
11BA    2E FF A5 4A 11            JMP         word ptr CS:L$173[DI] 
11BF                          L$180:
11BF    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
11C2    89 46 FC                  MOV         word ptr -0x4[BP],AX 
11C5    8B 7E F2                  MOV         DI,word ptr -0xe[BP] 
11C8    01 DF                     ADD         DI,BX 
11CA    8E D8                     MOV         DS,AX 
11CC    8A 05                     MOV         AL,byte ptr [DI] 
11CE    3C 22                     CMP         AL,0x22 
11D0    75 0B                     JNE         L$182 
11D2    B9 01 00                  MOV         CX,0x0001 
11D5    43                        INC         BX 
11D6    EB D4                     JMP         L$179 
11D8                          L$181:
11D8    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
11DB    EB 8E                     JMP         L$174 
11DD                          L$182:
11DD    88 46 F4                  MOV         byte ptr -0xc[BP],AL 
11E0    C6 46 F5 00               MOV         byte ptr -0xb[BP],0x00 
11E4    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
11E7    9A 00 00 00 00            CALL        isspace_ 
11EC    85 C0                     TEST        AX,AX 
11EE    74 19                     JE          L$185 
11F0                          L$183:
11F0    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
11F3    39 C2                     CMP         DX,AX 
11F5    73 65                     JAE         L$188 
11F7    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
11FA    01 D6                     ADD         SI,DX 
11FC    C6 04 00                  MOV         byte ptr [SI],0x00 
11FF    3B 5E F6                  CMP         BX,word ptr -0xa[BP] 
1202    75 5B                     JNE         L$189 
1204    E9 67 FF                  JMP         L$175 
1207                          L$184:
1207    EB 1F                     JMP         L$186 
1209                          L$185:
1209    3B 56 0A                  CMP         DX,word ptr 0xa[BP] 
120C    73 1A                     JAE         L$186 
120E    89 56 F4                  MOV         word ptr -0xc[BP],DX 
1211    42                        INC         DX 
1212    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1215    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
1218    01 F0                     ADD         AX,SI 
121A    89 46 F4                  MOV         word ptr -0xc[BP],AX 
121D    8E 46 FC                  MOV         ES,word ptr -0x4[BP] 
1220    26 8A 05                  MOV         AL,byte ptr ES:[DI] 
1223    8B 7E F4                  MOV         DI,word ptr -0xc[BP] 
1226    88 05                     MOV         byte ptr [DI],AL 
1228                          L$186:
1228    83 F9 04                  CMP         CX,0x0004 
122B    74 C3                     JE          L$183 
122D    43                        INC         BX 
122E    E9 7B FF                  JMP         L$179 
1231                          L$187:
1231    8E 5E F0                  MOV         DS,word ptr -0x10[BP] 
1234    8B 7E F2                  MOV         DI,word ptr -0xe[BP] 
1237    01 DF                     ADD         DI,BX 
1239    89 D0                     MOV         AX,DX 
123B    40                        INC         AX 
123C    89 46 F8                  MOV         word ptr -0x8[BP],AX 
123F    80 3D 22                  CMP         byte ptr [DI],0x22 
1242    75 1E                     JNE         L$190 
1244    31 C9                     XOR         CX,CX 
1246    3B 56 0A                  CMP         DX,word ptr 0xa[BP] 
1249    73 DD                     JAE         L$186 
124B    89 D0                     MOV         AX,DX 
124D    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
1250    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1253    89 F7                     MOV         DI,SI 
1255    01 C7                     ADD         DI,AX 
1257    C6 05 22                  MOV         byte ptr [DI],0x22 
125A    EB CC                     JMP         L$186 
125C                          L$188:
125C    E9 F6 00                  JMP         L$202 
125F                          L$189:
125F    E9 04 01                  JMP         L$203 
1262                          L$190:
1262    B9 02 00                  MOV         CX,0x0002 
1265    3B 56 0A                  CMP         DX,word ptr 0xa[BP] 
1268    73 BE                     JAE         L$186 
126A    89 56 F4                  MOV         word ptr -0xc[BP],DX 
126D    89 C2                     MOV         DX,AX 
126F    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
1272    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
1275    01 F0                     ADD         AX,SI 
1277    89 46 F4                  MOV         word ptr -0xc[BP],AX 
127A    8A 05                     MOV         AL,byte ptr [DI] 
127C    8B 7E F4                  MOV         DI,word ptr -0xc[BP] 
127F    26 88 05                  MOV         byte ptr ES:[DI],AL 
1282    83 F9 04                  CMP         CX,0x0004 
1285    75 03                     JNE         L$192 
1287                          L$191:
1287    E9 66 FF                  JMP         L$183 
128A                          L$192:
128A    43                        INC         BX 
128B    E9 1E FF                  JMP         L$179 
128E                          L$193:
128E    8E 5E F0                  MOV         DS,word ptr -0x10[BP] 
1291    8B 7E F2                  MOV         DI,word ptr -0xe[BP] 
1294    01 DF                     ADD         DI,BX 
1296    80 3D 22                  CMP         byte ptr [DI],0x22 
1299    75 07                     JNE         L$194 
129B    B9 03 00                  MOV         CX,0x0003 
129E    43                        INC         BX 
129F    E9 0A FF                  JMP         L$179 
12A2                          L$194:
12A2    3B 56 0A                  CMP         DX,word ptr 0xa[BP] 
12A5    73 81                     JAE         L$186 
12A7    89 56 F4                  MOV         word ptr -0xc[BP],DX 
12AA    42                        INC         DX 
12AB    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
12AE    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
12B1    01 F0                     ADD         AX,SI 
12B3    89 46 F4                  MOV         word ptr -0xc[BP],AX 
12B6    8A 05                     MOV         AL,byte ptr [DI] 
12B8    8B 7E F4                  MOV         DI,word ptr -0xc[BP] 
12BB    26 88 05                  MOV         byte ptr ES:[DI],AL 
12BE    83 F9 04                  CMP         CX,0x0004 
12C1    74 C4                     JE          L$191 
12C3    43                        INC         BX 
12C4    E9 E5 FE                  JMP         L$179 
12C7                          L$195:
12C7    8B 4E F0                  MOV         CX,word ptr -0x10[BP] 
12CA    8B 7E F2                  MOV         DI,word ptr -0xe[BP] 
12CD    01 DF                     ADD         DI,BX 
12CF    8E D9                     MOV         DS,CX 
12D1    8A 05                     MOV         AL,byte ptr [DI] 
12D3    30 E4                     XOR         AH,AH 
12D5    9A 00 00 00 00            CALL        isspace_ 
12DA    85 C0                     TEST        AX,AX 
12DC    75 A9                     JNE         L$191 
12DE    89 D0                     MOV         AX,DX 
12E0    40                        INC         AX 
12E1    89 46 FA                  MOV         word ptr -0x6[BP],AX 
12E4    8E D9                     MOV         DS,CX 
12E6    80 3D 22                  CMP         byte ptr [DI],0x22 
12E9    75 26                     JNE         L$200 
12EB    B9 02 00                  MOV         CX,0x0002 
12EE    3B 56 0A                  CMP         DX,word ptr 0xa[BP] 
12F1    72 03                     JB          L$197 
12F3                          L$196:
12F3    E9 32 FF                  JMP         L$186 
12F6                          L$197:
12F6    89 D0                     MOV         AX,DX 
12F8    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
12FB    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
12FE    89 F7                     MOV         DI,SI 
1300    01 C7                     ADD         DI,AX 
1302    C6 05 22                  MOV         byte ptr [DI],0x22 
1305    83 F9 04                  CMP         CX,0x0004 
1308    75 03                     JNE         L$199 
130A                          L$198:
130A    E9 E3 FE                  JMP         L$183 
130D                          L$199:
130D    43                        INC         BX 
130E    E9 9B FE                  JMP         L$179 
1311                          L$200:
1311    B9 02 00                  MOV         CX,0x0002 
1314    3B 56 0A                  CMP         DX,word ptr 0xa[BP] 
1317    73 0F                     JAE         L$201 
1319    89 D0                     MOV         AX,DX 
131B    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
131E    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1321    89 F7                     MOV         DI,SI 
1323    01 C7                     ADD         DI,AX 
1325    C6 05 22                  MOV         byte ptr [DI],0x22 
1328                          L$201:
1328    3B 56 0A                  CMP         DX,word ptr 0xa[BP] 
132B    73 C6                     JAE         L$196 
132D    8E 5E F0                  MOV         DS,word ptr -0x10[BP] 
1330    8B 7E F2                  MOV         DI,word ptr -0xe[BP] 
1333    01 DF                     ADD         DI,BX 
1335    89 56 F4                  MOV         word ptr -0xc[BP],DX 
1338    42                        INC         DX 
1339    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
133C    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
133F    01 F0                     ADD         AX,SI 
1341    89 46 F4                  MOV         word ptr -0xc[BP],AX 
1344    8A 05                     MOV         AL,byte ptr [DI] 
1346    8B 7E F4                  MOV         DI,word ptr -0xc[BP] 
1349    26 88 05                  MOV         byte ptr ES:[DI],AL 
134C    83 F9 04                  CMP         CX,0x0004 
134F    74 B9                     JE          L$198 
1351    43                        INC         BX 
1352    E9 57 FE                  JMP         L$179 
1355                          L$202:
1355    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1358    01 C6                     ADD         SI,AX 
135A    C6 44 FF 00               MOV         byte ptr -0x1[SI],0x00 
135E    3B 5E F6                  CMP         BX,word ptr -0xa[BP] 
1361    75 03                     JNE         L$203 
1363    E9 08 FE                  JMP         L$175 
1366                          L$203:
1366    8B 56 F0                  MOV         DX,word ptr -0x10[BP] 
1369    8B 4E F2                  MOV         CX,word ptr -0xe[BP] 
136C    01 D9                     ADD         CX,BX 
136E    89 C8                     MOV         AX,CX 
1370    89 EC                     MOV         SP,BP 
1372    5D                        POP         BP 
1373    5F                        POP         DI 
1374    5E                        POP         SI 
1375    CA 02 00                  RETF        0x0002 

Routine Size: 550 bytes,    Routine Base: utils_TEXT + 1152

No disassembly errors

List of external references

SYMBOL
-------
___iob			0464 049B 0585 0675 0698 06B7 06E7 0AD3 0AF7 0B17 0B94 0E3A 0E81 0EA9 0ED1 0EF9 0F66 101B 
__get_errno_ptr_	0445 
__I4M			1072 1090 10A6 10BB 10E5 1107 
__iobuf far * far Utils::CfgFile
			0B68 0B6D 0B79 0B7E 0BA1 0BA6 0BAF 0BB4 0BD4 0BD9 0BEC 0BF1 0C17 0C1C 
__U4M			00D9 
_dos_getvect_		0CEC 0CFD 
_dos_setvect_		0D0E 0D1A 0FE0 0FF2 
_heapchk_		0FFC 
atoi_			0B45 
bool far Preferred_nameserver_set
			0645 092F 
bool far Utils::rtrim( char far * )
			06D4 0C30 
char const far * far skipSpace( char const far * )
			006B 0107 0181 0203 0273 02A8 
char const far ConfigFileErrMsg[]
			0693 0B8F 
char const far hexDigits[]
			0320 0333 
char const far InitErrorMsg[]
			0E35 0E7C 0EA4 0ECC 0EF4 
char const far Parm_Domain[]
			0940 09CB 
char const far Parm_Gateway[]
			0853 0898 
char const far Parm_Hostname[]
			0759 07DF 
char const far Parm_HostsFilename[]
			0953 09ED 
char const far Parm_IpAddr[]
			05C6 076C 07E9 
char const far Parm_Mtu[]
			0966 0994 09A4 
char const far Parm_Nameserver[]
			08A0 08E5 
char const far Parm_Nameserver_preferred[]
			08ED 0938 
char const far Parm_Netmask[]
			07F1 084B 
char const far Parm_PacketInt[]
			05A8 071C 0742 
char far * far Utils::CfgFilenamePtr
			04CA 04CF 068A 068F 0B54 0B59 0B86 0B8B 
char far * far Utils::getNextToken( char far *, char far *, short unsigned )
			0706 0C42 
char far Dns::Domain[]	09B4 09B7 
char far Dns::HostsFilename[]
			09D9 09DC 
char far dumpBytesBuffer[]
			02D1 02D8 02DC 0305 0325 0338 033E 0356 035D 0366 0386 0391 0397 039D 03A7 03BB 03C1 
char far MyHostname[]	07C8 07CB 
char far Utils::lineBuffer[]
			0541 06CE 0700 0C12 0C2A 0C3C 
char far Utils::parmName[]
			06FB 0713 0721 075E 0771 07F6 0858 08A5 08F2 0945 0958 096B 0A0C 0A49 0A88 0C37 0C58 
char signed far Arp::resolve( char unsigned far *, char unsigned far * )
			0DE1 
char signed far Buffer_init()
			0CCB 
char signed far Dns::init()
			0D8D 
char signed far Packet_init( char unsigned )
			0CDD 
char signed far Packet_registerEtherType( short unsigned, void (far *)())
			0D32 0D47 
char signed far Packet_release_type()
			0FB5 
char signed far TcpBuffer::init( char unsigned )
			0D81 
char signed far TcpSocketMgr::init( char unsigned )
			0D70 
char unsigned const far IpBroadcastNonRoutable[]
			05B8 05BF 
char unsigned far Buffer_first
			0DEB 
char unsigned far Buffer_next
			0DF0 
char unsigned far Dns::NameServer[]
			0655 065A 08C8 08CF 08D6 08DD 
char unsigned far Gateway[]
			087B 0882 0889 0890 
char unsigned far Ip::fragsInReassembly
			0DFC 
char unsigned far mTCP_releaseTimesliceEnabled
			0F28 0F8F 
char unsigned far mTCP_sleepCallEnabled
			0B4B 0DA2 0F82 
char unsigned far MyEthAddr[]
			0D1F 
char unsigned far MyIpAddr[]
			05AF 05B3 079E 07A3 07A8 07AC 07B0 07B5 0DDC 0F30 0F37 0F3C 0F41 
char unsigned far Netmask[]
			0823 0828 082C 0831 0835 083A 
char unsigned far Preferred_nameserver[]
			064C 0651 0915 091C 0923 092A 
char unsigned far Utils::packetInt
			05A0 0753 0CD8 
fclose_			0568 0BB7 
feof_			0431 0523 0BF4 
fflush_			1009 
fgets_			0413 
fopen_			04E3 0B62 
fprintf_		0468 049F 0589 0679 069C 06BB 06EB 0AD7 0AFB 0B1B 0B98 0E3E 0E85 0EAD 0ED5 0EFD 0F6A 101F 
fputs_			036B 03AC 
fseek_			0BE0 
getenv_			04C4 0B36 
int far hexDigitValue( char )
			0129 
int far Ip::initForReassembly()
			0D5A 
int far parseIpv4Address( char const far *, short unsigned far * )
			0789 080E 0870 08BD 090A 
int far parseParenUnsignedLong( char const far *, long unsigned far * )
			0A24 
int far parseUnsignedDecimal( char const far *, long unsigned far *, char const far * far * )
			022B 029B 0985 0A63 0AA5 
int far parseUnsignedHex( char const far *, int unsigned far * )
			0739 
int far parseWord( char const far *, char far *, short unsigned )
			07D3 09BF 09E4 
int far Utils::getLine( __iobuf far *, bool, char far *, int, int )
			054F 0C23 
isdigit_		0082 
isspace_		0016 01C8 0C71 1198 11E8 12D6 
long unsigned far MyIpAddr_u
			07B9 07BE 
long unsigned far Netmask_u
			083E 0843 
long unsigned volatile far Timer_CurrentTicks
			0DB2 0DB7 0DC2 0DCA 0E11 0E18 0E1F 0E24 
short unsigned far Arp::pendingEntries
			0E09 
short unsigned far MyMTU099A 09AA 0A00 
srand_			0CC6 
strerror_		0454 
stricmp_		0726 0763 0776 07FB 085D 08AA 08F7 094A 095D 0970 0A11 0A4E 0A8D 0C5D 
strlen_			117D 
strncpy_		0C8D 
time_			0603 0CC1 
void (far * far Utils::oldCtrlBreakHandler)()
			0CF2 0CF7 0FD5 0FDA 
void (far * far Utils::oldCtrlCHandler)()
			0D03 0D08 0FE7 0FEC 
void far Arp::clearPendingTable()
			0F9D 
void far Arp::driveArp2()
			0E6C 
void far Arp::dumpStats( __iobuf far * )
			104A 
void far Arp::init()	0D55 
void far Arp::processArp( char unsigned far *, short unsigned )
			0D3E 0D41 
void far Buffer_startReceiving()
			0DAB 
void far Buffer_stop()	0FF7 
void far Buffer_stopReceiving()
			0FB0 
void far Dns::stop()	0FBA 
void far Icmp::init()	0D66 
void far Ip::dumpStats( __iobuf far * )
			1041 
void far Ip::process( char unsigned far *, short unsigned )
			0D29 0D2C 
void far Ip::purgeOverdue()
			0E02 
void far Ip::reassemblyStop()
			0FC9 
void far Packet_dumpStats( __iobuf far * )
			1053 
void far Packet_get_addr( char unsigned far * )
			0D24 
void far Packet_process_internal()
			0DF5 
void far Tcp::dumpStats( __iobuf far * )
			102F 
void far TcpBuffer::stop()
			0FC4 
void far TcpSocketMgr::stop()
			0FBF 
void far Timer_start()	0D50 
void far Timer_stop()	0FCE 
void far Udp::dumpStats( __iobuf far * )
			1038 
void far Utils::endStack()
			0E60 0E8E 0EB6 0EDE 0F06 0F73 
void far Utils::parseOptionalEnvVars()
			065E 

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 PARA USE16 00000101 bytes
0000                          char const far Parm_PacketInt[]:
0000    50 41 43 4B 45 54 49 4E 54 00 00 00 00 00 00 00 PACKETINT.......
0010                          char const far Parm_Hostname[]:
0010    48 4F 53 54 4E 41 4D 45 00 00 00 00 00 00 00 00 HOSTNAME........
0020                          char const far Parm_Hostname_Assigned[]:
0020    48 4F 53 54 4E 41 4D 45 5F 41 53 53 49 47 4E 45 HOSTNAME_ASSIGNE
0030    44 00 00 00 00 00 00 00                         D.......
0038                          char const far Parm_Domain[]:
0038    44 4F 4D 41 49 4E 00 00                         DOMAIN..
0040                          char const far Parm_IpAddr[]:
0040    49 50 41 44 44 52 00 00                         IPADDR..
0048                          char const far Parm_Gateway[]:
0048    47 41 54 45 57 41 59 00                         GATEWAY.
0050                          char const far Parm_Netmask[]:
0050    4E 45 54 4D 41 53 4B 00                         NETMASK.
0058                          char const far Parm_Nameserver[]:
0058    4E 41 4D 45 53 45 52 56 45 52 00 00 00 00 00 00 NAMESERVER......
0068                          char const far Parm_Nameserver_preferred[]:
0068    4E 41 4D 45 53 45 52 56 45 52 5F 50 52 45 46 45 NAMESERVER_PREFE
0078    52 52 45 44 00 00 00 00                         RRED....
0080                          char const far Parm_Mtu[]:
0080    4D 54 55 00 00 00 00 00                         MTU.....
0088                          char const far Parm_HostsFilename[]:
0088    48 4F 53 54 53 46 49 4C 45 00 00 00 00 00 00 00 HOSTSFILE.......
0098                          char const far Parm_DHCPLeaseRequest[]:
0098    44 48 43 50 5F 4C 45 41 53 45 5F 52 45 51 55 45 DHCP_LEASE_REQUE
00A8    53 54 5F 53 45 43 53 00                         ST_SECS.
00B0                          char const far ConfigFileErrMsg[]:
00B0    43 6F 6E 66 69 67 20 66 69 6C 65 20 27 25 73 27 Config file '%s'
00C0    20 6E 6F 74 20 66 6F 75 6E 64 0A 00 00 00 00 00  not found......
00D0                          char const far InitErrorMsg[]:
00D0    49 6E 69 74 3A 20 63 6F 75 6C 64 20 6E 6F 74 20 Init: could not 
00E0    73 65 74 75 70 20 25 73 0A 00 00 00 00 00 00 00 setup %s........
00F0                          char const far hexDigits[]:
00F0    30 31 32 33 34 35 36 37 38 39 41 42 43 44 45 46 0123456789ABCDEF
0100    00                                              .

Segment: _DATA BYTE USE16 00000001 bytes
0000                          char unsigned far mTCP_sleepCallEnabled:
0000    01                                              .

Segment: _BSS PARA USE16 0000012C bytes
0000                          char unsigned far mTCP_releaseTimesliceEnabled:
0004                          char unsigned far Preferred_nameserver[]:
0008                          bool far Preferred_nameserver_set:
0009                          char unsigned far Utils::packetInt:
000A                          __iobuf far * far Utils::CfgFile:
000E                          char far * far Utils::CfgFilenamePtr:
0012                          void (far * far Utils::oldCtrlBreakHandler)():
0016                          void (far * far Utils::oldCtrlCHandler)():
0020                          char far Utils::lineBuffer[]:
00C0                          char far Utils::parmName[]:
00E8                          char far dumpBytesBuffer[]:

BSS Size: 300 bytes

Segment: utils_DATA1 BYTE USE16 000002B8 bytes
0000                          L$204:
0000    6D 54 43 50 3A 20 43 6F 6E 66 69 67 20 66 69 6C mTCP: Config fil
0010    65 20 72 65 61 64 20 65 72 72 6F 72 3A 20 25 73 e read error: %s
0020    0A 00                                           ..
0022                          L$205:
0022    6D 54 43 50 3A 20 4C 69 6E 65 20 74 6F 6F 20 6C mTCP: Line too l
0032    6F 6E 67 20 61 74 20 6C 69 6E 65 20 25 75 20 6F ong at line %u o
0042    66 20 74 68 65 20 63 6F 6E 66 69 67 20 66 69 6C f the config fil
0052    65 2E 0A 00                                     e...
0056                          L$206:
0056    4D 54 43 50 43 46 47 00                         MTCPCFG.
005E                          L$207:
005E    4E 65 65 64 20 74 6F 20 73 65 74 20 4D 54 43 50 Need to set MTCP
006E    43 46 47 20 65 6E 76 20 76 61 72 69 61 62 6C 65 CFG env variable
007E    0A 00                                           ..
0080                          L$208:
0080    72 00                                           r.
0082                          L$209:
0082    6D 54 43 50 3A 20 57 61 72 6E 69 6E 67 20 2D 20 mTCP: Warning - 
0092    74 72 61 69 6C 69 6E 67 20 77 68 69 74 65 73 70 trailing whitesp
00A2    61 63 65 20 64 65 74 65 63 74 65 64 20 6F 6E 20 ace detected on 
00B2    6C 69 6E 65 20 25 75 20 6F 66 20 74 68 65 20 63 line %u of the c
00C2    6F 6E 66 69 67 20 66 69 6C 65 2E 0A 00          onfig file...
00CF                          L$210:
00CF    54 49 4D 45 53 54 41 4D 50 00                   TIMESTAMP.
00D9                          L$211:
00D9    4C 45 41 53 45 5F 54 49 4D 45 00                LEASE_TIME.
00E4                          L$212:
00E4    44 48 43 50 5F 4C 45 41 53 45 5F 54 48 52 45 53 DHCP_LEASE_THRES
00F4    48 4F 4C 44 00                                  HOLD.
00F9                          L$213:
00F9    0A 00                                           ..
00FB                          L$214:
00FB    6D 54 63 70 3A 20 27 25 73 27 20 69 73 20 74 68 mTcp: '%s' is th
010B    65 20 77 72 6F 6E 67 20 66 6F 72 6D 61 74 20 6F e wrong format o
011B    72 20 6E 6F 74 20 73 65 74 20 63 6F 72 72 65 63 r not set correc
012B    74 6C 79 2E 0A 00                               tly...
0131                          L$215:
0131    6D 54 43 50 3A 20 27 25 73 27 20 6D 75 73 74 20 mTCP: '%s' must 
0141    62 65 20 73 65 74 2E 0A 00                      be set...
014A                          L$216:
014A    59 6F 75 72 20 44 48 43 50 20 6C 65 61 73 65 20 Your DHCP lease 
015A    68 61 73 20 65 78 70 69 72 65 64 21 20 20 50 6C has expired!  Pl
016A    65 61 73 65 20 72 75 6E 20 44 48 43 50 2E 45 58 ease run DHCP.EX
017A    45 2E 0A 00                                     E...
017E                          L$217:
017E    59 6F 75 72 20 44 48 43 50 20 6C 65 61 73 65 20 Your DHCP lease 
018E    65 78 70 69 72 65 73 20 69 6E 20 6C 65 73 73 20 expires in less 
019E    74 68 61 6E 20 25 6C 75 20 73 65 63 6F 6E 64 73 than %lu seconds
01AE    21 20 20 50 6C 65 61 73 65 20 72 75 6E 20 44 48 !  Please run DH
01BE    43 50 2E 45 58 45 2E 0A 00                      CP.EXE...
01C7                          L$218:
01C7    4D 54 43 50 53 4C 45 45 50 00                   MTCPSLEEP.
01D1                          L$219:
01D1    72 00                                           r.
01D3                          L$220:
01D3    70 61 63 6B 65 74 20 62 75 66 66 65 72 73 00    packet buffers.
01E2                          L$221:
01E2    70 61 63 6B 65 74 20 64 72 69 76 65 72 00       packet driver.
01F0                          L$222:
01F0    45 74 68 65 72 54 79 70 65 73 00                EtherTypes.
01FB                          L$223:
01FB    49 50 20 72 65 61 73 73 65 6D 62 6C 79 20 62 75 IP reassembly bu
020B    66 66 65 72 73 00                               ffers.
0211                          L$224:
0211    54 43 50 20 73 6F 63 6B 65 74 73 00             TCP sockets.
021D                          L$225:
021D    54 43 50 20 62 75 66 66 65 72 73 00             TCP buffers.
0229                          L$226:
0229    44 4E 53 00                                     DNS.
022D                          L$227:
022D    49 6E 69 74 3A 20 49 50 20 61 64 64 72 65 73 73 Init: IP address
023D    20 63 6F 6E 66 6C 69 63 74 21 0A 41 20 6D 61 63  conflict!.A mac
024D    68 69 6E 65 20 77 69 74 68 20 4D 41 43 20 61 64 hine with MAC ad
025D    64 72 65 73 73 20 25 30 32 78 3A 25 30 32 78 3A dress %02x:%02x:
026D    25 30 32 78 3A 25 30 32 78 3A 25 30 32 78 3A 25 %02x:%02x:%02x:%
027D    30 32 78 20 69 73 20 61 6C 72 65 61 64 79 20 75 02x is already u
028D    73 69 6E 67 20 25 64 2E 25 64 2E 25 64 2E 25 64 sing %d.%d.%d.%d
029D    0A 00                                           ..
029F                          L$228:
029F    45 6E 64 3A 20 68 65 61 70 20 69 73 20 63 6F 72 End: heap is cor
02AF    72 75 70 74 65 64 21 0A 00                      rupted!..

List of public symbols

SYMBOL			SECTION			OFFSET
--------------------------------------------------------
__iobuf far * far Utils::CfgFile
			_BSS			0000000A
__iobuf far * far Utils::openCfgFile()
			utils_TEXT		00000B50
bool far Preferred_nameserver_set
			_BSS			00000008
bool far Utils::rtrim( char far * )
			utils_TEXT		000003C6
char const far Parm_DHCPLeaseRequest[]
			CONST2			00000098
char const far Parm_Domain[]
			CONST2			00000038
char const far Parm_Gateway[]
			CONST2			00000048
char const far Parm_Hostname[]
			CONST2			00000010
char const far Parm_Hostname_Assigned[]
			CONST2			00000020
char const far Parm_HostsFilename[]
			CONST2			00000088
char const far Parm_IpAddr[]
			CONST2			00000040
char const far Parm_Mtu[]
			CONST2			00000080
char const far Parm_Nameserver[]
			CONST2			00000058
char const far Parm_Nameserver_preferred[]
			CONST2			00000068
char const far Parm_Netmask[]
			CONST2			00000050
char const far Parm_PacketInt[]
			CONST2			00000000
char far * far Utils::CfgFilenamePtr
			_BSS			0000000E
char far * far Utils::getNextToken( char far *, char far *, short unsigned )
			utils_TEXT		00001152
char far Utils::lineBuffer[]
			_BSS			00000020
char far Utils::parmName[]
			_BSS			000000C0
char signed far Utils::getAppValue( char const far *, char far *, short unsigned )
			utils_TEXT		00000BBE
char signed far Utils::initStack( char unsigned, char unsigned, void (far *)(), void (far *)())
			utils_TEXT		00000CA8
char signed far Utils::parseEnv()
			utils_TEXT		000004B2
char unsigned far mTCP_releaseTimesliceEnabled
			_BSS			00000000
char unsigned far mTCP_sleepCallEnabled
			_DATA			00000000
char unsigned far Preferred_nameserver[]
			_BSS			00000004
char unsigned far Utils::packetInt
			_BSS			00000009
int far Utils::getLine( __iobuf far *, bool, char far *, int, int )
			utils_TEXT		000003F0
long unsigned far Utils::timeDiff( dostime_t, dostime_t )
			utils_TEXT		0000105A
void (far * far Utils::oldCtrlBreakHandler)()
			_BSS			00000012
void (far * far Utils::oldCtrlCHandler)()
			_BSS			00000016
void far Utils::closeCfgFile()
			utils_TEXT		00000BAC
void far Utils::dumpBytes( __iobuf far *, char unsigned far *, int unsigned )
			utils_TEXT		000002C2
void far Utils::dumpStats( __iobuf far * )
			utils_TEXT		00001028
void far Utils::endStack()
			utils_TEXT		00000FAC
void far Utils::parseOptionalEnvVars()
			utils_TEXT		00000B2E
