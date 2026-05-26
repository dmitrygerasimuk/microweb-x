Module: F:\DOS\MICROWEB\dev\src\Page.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: Page_TEXT BYTE USE16 0000116E bytes
0000                          char const far * far GetURLHostStart( char const far * ):
0000    53                        PUSH        BX 
0001    51                        PUSH        CX 
0002    56                        PUSH        SI 
0003    57                        PUSH        DI 
0004    89 C7                     MOV         DI,AX 
0006    89 D6                     MOV         SI,DX 
0008    BB 00 00                  MOV         BX,offset L$192 
000B    B9 00 00                  MOV         CX,Page_DATA2 
000E    9A 00 00 00 00            CALL        strstr_ 
0013    85 D2                     TEST        DX,DX 
0015    75 04                     JNE         L$1 
0017    85 C0                     TEST        AX,AX 
0019    74 05                     JE          L$2 
001B                          L$1:
001B    05 03 00                  ADD         AX,0x0003 
001E    EB 04                     JMP         L$3 
0020                          L$2:
0020    89 F8                     MOV         AX,DI 
0022    89 F2                     MOV         DX,SI 
0024                          L$3:
0024    5F                        POP         DI 
0025    5E                        POP         SI 
0026    59                        POP         CX 
0027    5B                        POP         BX 
0028    C3                        RET         
0029                          char const far * far GetURLHostEnd( char const far * ):
0029    53                        PUSH        BX 
002A    8E DA                     MOV         DS,DX 
002C    89 C3                     MOV         BX,AX 
002E                          L$4:
002E    8A 07                     MOV         AL,byte ptr [BX] 
0030    84 C0                     TEST        AL,AL 
0032    74 0F                     JE          L$5 
0034    3C 2F                     CMP         AL,0x2f 
0036    74 0B                     JE          L$5 
0038    3C 3F                     CMP         AL,0x3f 
003A    74 07                     JE          L$5 
003C    3C 23                     CMP         AL,0x23 
003E    74 03                     JE          L$5 
0040    43                        INC         BX 
0041    EB EB                     JMP         L$4 
0043                          L$5:
0043    89 D8                     MOV         AX,BX 
0045    8C DA                     MOV         DX,DS 
0047    5B                        POP         BX 
0048    C3                        RET         
0049                          bool far HostsMatch( char const far *, char const far * ):
0049    56                        PUSH        SI 
004A    57                        PUSH        DI 
004B    55                        PUSH        BP 
004C    89 E5                     MOV         BP,SP 
004E    83 EC 0A                  SUB         SP,0x000a 
0051    89 DF                     MOV         DI,BX 
0053    E8 00 00                  CALL        char const far * far GetURLHostStart( char const far * ) 
0056    89 C6                     MOV         SI,AX 
0058    89 56 F6                  MOV         word ptr -0xa[BP],DX 
005B    89 C3                     MOV         BX,AX 
005D    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0060    89 F8                     MOV         AX,DI 
0062    89 CA                     MOV         DX,CX 
0064    E8 00 00                  CALL        char const far * far GetURLHostStart( char const far * ) 
0067    89 C1                     MOV         CX,AX 
0069    89 56 F8                  MOV         word ptr -0x8[BP],DX 
006C    89 C7                     MOV         DI,AX 
006E    89 56 FC                  MOV         word ptr -0x4[BP],DX 
0071    89 F0                     MOV         AX,SI 
0073    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
0076    E8 00 00                  CALL        char const far * far GetURLHostEnd( char const far * ) 
0079    89 46 F6                  MOV         word ptr -0xa[BP],AX 
007C    89 46 FA                  MOV         word ptr -0x6[BP],AX 
007F    89 C8                     MOV         AX,CX 
0081    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
0084    E8 00 00                  CALL        char const far * far GetURLHostEnd( char const far * ) 
0087    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
008A    29 F2                     SUB         DX,SI 
008C    29 C8                     SUB         AX,CX 
008E    39 C2                     CMP         DX,AX 
0090                          L$6:
0090    74 04                     JE          L$7 
0092    30 C0                     XOR         AL,AL 
0094    EB 43                     JMP         L$13 
0096                          L$7:
0096    3B 5E FA                  CMP         BX,word ptr -0x6[BP] 
0099    73 3C                     JAE         L$12 
009B    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
009E    8A 07                     MOV         AL,byte ptr [BX] 
00A0    43                        INC         BX 
00A1    3C 41                     CMP         AL,0x41 
00A3    72 0D                     JB          L$8 
00A5    3C 5A                     CMP         AL,0x5a 
00A7    77 09                     JA          L$8 
00A9    30 E4                     XOR         AH,AH 
00AB    89 C2                     MOV         DX,AX 
00AD    83 C2 20                  ADD         DX,0x0020 
00B0    EB 04                     JMP         L$9 
00B2                          L$8:
00B2    30 E4                     XOR         AH,AH 
00B4    89 C2                     MOV         DX,AX 
00B6                          L$9:
00B6    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
00B9    8A 0D                     MOV         CL,byte ptr [DI] 
00BB    47                        INC         DI 
00BC    80 F9 41                  CMP         CL,0x41 
00BF    72 0E                     JB          L$10 
00C1    80 F9 5A                  CMP         CL,0x5a 
00C4    77 09                     JA          L$10 
00C6    30 ED                     XOR         CH,CH 
00C8    89 C8                     MOV         AX,CX 
00CA    05 20 00                  ADD         AX,0x0020 
00CD    EB 04                     JMP         L$11 
00CF                          L$10:
00CF    30 ED                     XOR         CH,CH 
00D1    89 C8                     MOV         AX,CX 
00D3                          L$11:
00D3    38 C2                     CMP         DL,AL 
00D5    EB B9                     JMP         L$6 
00D7                          L$12:
00D7    B0 01                     MOV         AL,0x01 
00D9                          L$13:
00D9    89 EC                     MOV         SP,BP 
00DB    5D                        POP         BP 
00DC    5F                        POP         DI 
00DD    5E                        POP         SI 
00DE    C3                        RET         
00DF                          bool far IsSameHostImage( Node far *, char const far * ):
00DF    56                        PUSH        SI 
00E0    57                        PUSH        DI 
00E1    55                        PUSH        BP 
00E2    89 E5                     MOV         BP,SP 
00E4    83 EC 4E                  SUB         SP,0x004e 
00E7    89 C7                     MOV         DI,AX 
00E9    89 5E E6                  MOV         word ptr -0x1a[BP],BX 
00EC    89 4E DC                  MOV         word ptr -0x24[BP],CX 
00EF    85 D2                     TEST        DX,DX 
00F1    75 04                     JNE         L$14 
00F3    85 C0                     TEST        AX,AX 
00F5    74 0F                     JE          L$15 
00F7                          L$14:
00F7    8E DA                     MOV         DS,DX 
00F9    8A 45 02                  MOV         AL,byte ptr 0x2[DI] 
00FC    24 7F                     AND         AL,0x7f 
00FE    34 C0                     XOR         AL,0xc0 
0100    04 40                     ADD         AL,0x40 
0102    3C 03                     CMP         AL,0x03 
0104    74 04                     JE          L$16 
0106                          L$15:
0106    30 C0                     XOR         AL,AL 
0108    EB CF                     JMP         L$13 
010A                          L$16:
010A    8B 55 2A                  MOV         DX,word ptr 0x2a[DI] 
010D    8B 45 2C                  MOV         AX,word ptr 0x2c[DI] 
0110    85 C0                     TEST        AX,AX 
0112    75 04                     JNE         L$17 
0114    85 D2                     TEST        DX,DX 
0116    74 EE                     JE          L$15 
0118                          L$17:
0118    89 5E CE                  MOV         word ptr -0x32[BP],BX 
011B    89 4E FC                  MOV         word ptr -0x4[BP],CX 
011E    89 D6                     MOV         SI,DX 
0120    89 46 D4                  MOV         word ptr -0x2c[BP],AX 
0123    36 F6 06 00 00 01         TEST        byte ptr SS:char unsigned far URL::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::__onceonly[],0x01 
0129    75 0C                     JNE         L$18 
012B    36 80 0E 00 00 01         OR          byte ptr SS:char unsigned far URL::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::__onceonly[],0x01 
0131    36 C6 06 00 00 00         MOV         byte ptr SS:GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result,0x00 
0137                          L$18:
0137    BB 04 00                  MOV         BX,offset L$193 
013A    B9 00 00                  MOV         CX,Page_DATA2 
013D    89 F0                     MOV         AX,SI 
013F    8B 56 D4                  MOV         DX,word ptr -0x2c[BP] 
0142    9A 00 00 00 00            CALL        strstr_ 
0147    89 C1                     MOV         CX,AX 
0149    85 D2                     TEST        DX,DX 
014B    75 04                     JNE         L$19 
014D    85 C0                     TEST        AX,AX 
014F    74 64                     JE          L$26 
0151                          L$19:
0151    BB 3F 00                  MOV         BX,0x003f 
0154    89 F0                     MOV         AX,SI 
0156    8B 56 D4                  MOV         DX,word ptr -0x2c[BP] 
0159    9A 00 00 00 00            CALL        strchr_ 
015E    85 D2                     TEST        DX,DX 
0160    75 04                     JNE         L$20 
0162    85 C0                     TEST        AX,AX 
0164    74 04                     JE          L$21 
0166                          L$20:
0166    39 C1                     CMP         CX,AX 
0168    73 4B                     JAE         L$26 
016A                          L$21:
016A    89 F3                     MOV         BX,SI 
016C    8B 4E D4                  MOV         CX,word ptr -0x2c[BP] 
016F    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0172    8C D2                     MOV         DX,SS 
0174    9A 00 00 00 00            CALL        strcpy_ 
0179    BF 00 00                  MOV         DI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
017C    16                        PUSH        SS 
017D    1F                        POP         DS 
017E    EB 01                     JMP         L$23 
0180                          L$22:
0180    47                        INC         DI 
0181                          L$23:
0181    8A 05                     MOV         AL,byte ptr [DI] 
0183    84 C0                     TEST        AL,AL 
0185    74 09                     JE          L$24 
0187    3C 5C                     CMP         AL,0x5c 
0189    75 F5                     JNE         L$22 
018B    C6 05 2F                  MOV         byte ptr [DI],0x2f 
018E    EB F0                     JMP         L$22 
0190                          L$24:
0190    BB 08 00                  MOV         BX,offset L$194 
0193    B9 00 00                  MOV         CX,Page_DATA2 
0196    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0199    8C D2                     MOV         DX,SS 
019B    9A 00 00 00 00            CALL        strstr_ 
01A0    85 D2                     TEST        DX,DX 
01A2    75 04                     JNE         L$25 
01A4    85 C0                     TEST        AX,AX 
01A6    74 10                     JE          L$27 
01A8                          L$25:
01A8    89 C3                     MOV         BX,AX 
01AA    43                        INC         BX 
01AB    43                        INC         BX 
01AC    89 D1                     MOV         CX,DX 
01AE    9A 00 00 00 00            CALL        strcpy_ 
01B3    EB DB                     JMP         L$24 
01B5                          L$26:
01B5    E9 54 01                  JMP         L$45 
01B8                          L$27:
01B8    BB 0C 00                  MOV         BX,offset L$195 
01BB    B9 00 00                  MOV         CX,Page_DATA2 
01BE    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
01C1    8C D2                     MOV         DX,SS 
01C3    9A 00 00 00 00            CALL        strstr_ 
01C8    89 46 D0                  MOV         word ptr -0x30[BP],AX 
01CB    89 D7                     MOV         DI,DX 
01CD    BB 11 00                  MOV         BX,offset L$196 
01D0    B9 00 00                  MOV         CX,Page_DATA2 
01D3    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
01D6    8C D2                     MOV         DX,SS 
01D8    9A 00 00 00 00            CALL        strstr_ 
01DD    89 C6                     MOV         SI,AX 
01DF    89 46 E2                  MOV         word ptr -0x1e[BP],AX 
01E2    85 D2                     TEST        DX,DX 
01E4    75 04                     JNE         L$28 
01E6    85 C0                     TEST        AX,AX 
01E8    74 06                     JE          L$29 
01EA                          L$28:
01EA    83 C6 03                  ADD         SI,0x0003 
01ED    89 76 E2                  MOV         word ptr -0x1e[BP],SI 
01F0                          L$29:
01F0    85 FF                     TEST        DI,DI 
01F2    75 06                     JNE         L$30 
01F4    83 7E D0 00               CMP         word ptr -0x30[BP],0x0000 
01F8    74 24                     JE          L$32 
01FA                          L$30:
01FA    8B 46 D0                  MOV         AX,word ptr -0x30[BP] 
01FD    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0200    76 1C                     JBE         L$32 
0202    89 7E EC                  MOV         word ptr -0x14[BP],DI 
0205    89 C6                     MOV         SI,AX 
0207    4E                        DEC         SI 
0208    8E 5E EC                  MOV         DS,word ptr -0x14[BP] 
020B                          L$31:
020B    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
020F    76 0F                     JBE         L$33 
0211    80 3C 2F                  CMP         byte ptr [SI],0x2f 
0214    74 0A                     JE          L$33 
0216    3B 76 E2                  CMP         SI,word ptr -0x1e[BP] 
0219    76 05                     JBE         L$33 
021B    4E                        DEC         SI 
021C    EB ED                     JMP         L$31 
021E                          L$32:
021E    EB 6A                     JMP         L$37 
0220                          L$33:
0220    8E 5E EC                  MOV         DS,word ptr -0x14[BP] 
0223    80 3C 2F                  CMP         byte ptr [SI],0x2f 
0226    75 06                     JNE         L$34 
0228    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
022C    77 33                     JA          L$36 
022E                          L$34:
022E    85 FF                     TEST        DI,DI 
0230    75 06                     JNE         L$35 
0232    83 7E D0 00               CMP         word ptr -0x30[BP],0x0000 
0236    74 52                     JE          L$37 
0238                          L$35:
0238    8B 5E D0                  MOV         BX,word ptr -0x30[BP] 
023B    83 C3 03                  ADD         BX,0x0003 
023E    89 F9                     MOV         CX,DI 
0240    8B 46 D0                  MOV         AX,word ptr -0x30[BP] 
0243    89 FA                     MOV         DX,DI 
0245    9A 00 00 00 00            CALL        strcpy_ 
024A    BB 1A 00                  MOV         BX,offset L$198 
024D    B9 00 00                  MOV         CX,Page_DATA2 
0250    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0253    8C D2                     MOV         DX,SS 
0255    9A 00 00 00 00            CALL        strstr_ 
025A    89 46 D0                  MOV         word ptr -0x30[BP],AX 
025D    89 D7                     MOV         DI,DX 
025F    EB CD                     JMP         L$34 
0261                          L$36:
0261    8B 5E D0                  MOV         BX,word ptr -0x30[BP] 
0264    83 C3 03                  ADD         BX,0x0003 
0267    89 F9                     MOV         CX,DI 
0269    89 F0                     MOV         AX,SI 
026B    8C DA                     MOV         DX,DS 
026D    9A 00 00 00 00            CALL        strcpy_ 
0272    BB 15 00                  MOV         BX,offset L$197 
0275    B9 00 00                  MOV         CX,Page_DATA2 
0278    89 F0                     MOV         AX,SI 
027A    8B 56 EC                  MOV         DX,word ptr -0x14[BP] 
027D    9A 00 00 00 00            CALL        strstr_ 
0282    89 46 D0                  MOV         word ptr -0x30[BP],AX 
0285    89 D7                     MOV         DI,DX 
0287    E9 66 FF                  JMP         L$29 
028A                          L$37:
028A    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
028D    8C 56 E8                  MOV         word ptr -0x18[BP],SS 
0290    16                        PUSH        SS 
0291    07                        POP         ES 
0292    EB 01                     JMP         L$39 
0294                          L$38:
0294    43                        INC         BX 
0295                          L$39:
0295    8E 5E E8                  MOV         DS,word ptr -0x18[BP] 
0298    80 3F 00                  CMP         byte ptr [BX],0x00 
029B    74 4B                     JE          L$43 
029D    89 D9                     MOV         CX,BX 
029F    8C D8                     MOV         AX,DS 
02A1    8C 5E CC                  MOV         word ptr -0x34[BP],DS 
02A4    8D 7E B8                  LEA         DI,-0x48[BP] 
02A7    16                        PUSH        SS 
02A8    1F                        POP         DS 
02A9    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
02AC    A5                        MOVSW       
02AD    A5                        MOVSW       
02AE    A4                        MOVSB       
02AF    8E D8                     MOV         DS,AX 
02B1    80 3F 26                  CMP         byte ptr [BX],0x26 
02B4    75 DE                     JNE         L$38 
02B6    31 F6                     XOR         SI,SI 
02B8    8E 5E CC                  MOV         DS,word ptr -0x34[BP] 
02BB    EB 0F                     JMP         L$42 
02BD                          L$40:
02BD    30 E4                     XOR         AH,AH 
02BF    89 C2                     MOV         DX,AX 
02C1                          L$41:
02C1    3A 52 B8                  CMP         DL,byte ptr -0x48[BP+SI] 
02C4    75 CE                     JNE         L$38 
02C6    46                        INC         SI 
02C7    83 FE 04                  CMP         SI,0x0004 
02CA    7D 1F                     JGE         L$44 
02CC                          L$42:
02CC    89 CF                     MOV         DI,CX 
02CE    01 F7                     ADD         DI,SI 
02D0    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
02D3    84 C0                     TEST        AL,AL 
02D5    74 BD                     JE          L$38 
02D7    3C 41                     CMP         AL,0x41 
02D9    72 E2                     JB          L$40 
02DB    3C 5A                     CMP         AL,0x5a 
02DD    77 DE                     JA          L$40 
02DF    30 E4                     XOR         AH,AH 
02E1    89 C2                     MOV         DX,AX 
02E3    83 C2 20                  ADD         DX,0x0020 
02E6    EB D9                     JMP         L$41 
02E8                          L$43:
02E8    E9 B0 06                  JMP         L$140 
02EB                          L$44:
02EB    8D 4F 05                  LEA         CX,0x5[BX] 
02EE    89 C8                     MOV         AX,CX 
02F0    8B 56 E8                  MOV         DX,word ptr -0x18[BP] 
02F3    9A 00 00 00 00            CALL        strlen_ 
02F8    40                        INC         AX 
02F9    50                        PUSH        AX 
02FA    8D 47 01                  LEA         AX,0x1[BX] 
02FD    89 CB                     MOV         BX,CX 
02FF    8B 4E E8                  MOV         CX,word ptr -0x18[BP] 
0302    89 CA                     MOV         DX,CX 
0304    9A 00 00 00 00            CALL        memmove_ 
0309    E9 7E FF                  JMP         L$37 
030C                          L$45:
030C    BB 1F 00                  MOV         BX,offset L$199 
030F    B9 00 00                  MOV         CX,Page_DATA2 
0312    89 F0                     MOV         AX,SI 
0314    8B 56 D4                  MOV         DX,word ptr -0x2c[BP] 
0317    9A 00 00 00 00            CALL        strstr_ 
031C    3B 56 D4                  CMP         DX,word ptr -0x2c[BP] 
031F    75 5F                     JNE         L$50 
0321    39 F0                     CMP         AX,SI 
0323    75 5B                     JNE         L$50 
0325    BB 22 00                  MOV         BX,offset L$200 
0328    B9 00 00                  MOV         CX,Page_DATA2 
032B    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
032E    8C D2                     MOV         DX,SS 
0330    9A 00 00 00 00            CALL        strcpy_ 
0335    89 F3                     MOV         BX,SI 
0337    8B 4E D4                  MOV         CX,word ptr -0x2c[BP] 
033A    B8 05 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result+0x5 
033D    8C D2                     MOV         DX,SS 
033F    9A 00 00 00 00            CALL        strcpy_ 
0344    BF 00 00                  MOV         DI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0347    16                        PUSH        SS 
0348    1F                        POP         DS 
0349    EB 01                     JMP         L$47 
034B                          L$46:
034B    47                        INC         DI 
034C                          L$47:
034C    8A 05                     MOV         AL,byte ptr [DI] 
034E    84 C0                     TEST        AL,AL 
0350    74 09                     JE          L$48 
0352    3C 5C                     CMP         AL,0x5c 
0354    75 F5                     JNE         L$46 
0356    C6 05 2F                  MOV         byte ptr [DI],0x2f 
0359    EB F0                     JMP         L$46 
035B                          L$48:
035B    BB 08 00                  MOV         BX,offset L$194 
035E    B9 00 00                  MOV         CX,Page_DATA2 
0361    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0364    8C D2                     MOV         DX,SS 
0366    9A 00 00 00 00            CALL        strstr_ 
036B    85 D2                     TEST        DX,DX 
036D    75 04                     JNE         L$49 
036F    85 C0                     TEST        AX,AX 
0371    74 10                     JE          L$51 
0373                          L$49:
0373    89 C3                     MOV         BX,AX 
0375    43                        INC         BX 
0376    43                        INC         BX 
0377    89 D1                     MOV         CX,DX 
0379    9A 00 00 00 00            CALL        strcpy_ 
037E    EB DB                     JMP         L$48 
0380                          L$50:
0380    E9 51 01                  JMP         L$69 
0383                          L$51:
0383    BB 0C 00                  MOV         BX,offset L$195 
0386    B9 00 00                  MOV         CX,Page_DATA2 
0389    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
038C    8C D2                     MOV         DX,SS 
038E    9A 00 00 00 00            CALL        strstr_ 
0393    89 46 F8                  MOV         word ptr -0x8[BP],AX 
0396    89 D7                     MOV         DI,DX 
0398    BB 11 00                  MOV         BX,offset L$196 
039B    B9 00 00                  MOV         CX,Page_DATA2 
039E    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
03A1    8C D2                     MOV         DX,SS 
03A3    9A 00 00 00 00            CALL        strstr_ 
03A8    89 C6                     MOV         SI,AX 
03AA    89 46 DE                  MOV         word ptr -0x22[BP],AX 
03AD    85 D2                     TEST        DX,DX 
03AF    75 04                     JNE         L$52 
03B1    85 C0                     TEST        AX,AX 
03B3    74 06                     JE          L$53 
03B5                          L$52:
03B5    83 C6 03                  ADD         SI,0x0003 
03B8    89 76 DE                  MOV         word ptr -0x22[BP],SI 
03BB                          L$53:
03BB    85 FF                     TEST        DI,DI 
03BD    75 06                     JNE         L$54 
03BF    83 7E F8 00               CMP         word ptr -0x8[BP],0x0000 
03C3    74 24                     JE          L$56 
03C5                          L$54:
03C5    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
03C8    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
03CB    76 1C                     JBE         L$56 
03CD    89 7E CA                  MOV         word ptr -0x36[BP],DI 
03D0    89 C6                     MOV         SI,AX 
03D2    4E                        DEC         SI 
03D3    8E 5E CA                  MOV         DS,word ptr -0x36[BP] 
03D6                          L$55:
03D6    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
03DA    76 0F                     JBE         L$57 
03DC    80 3C 2F                  CMP         byte ptr [SI],0x2f 
03DF    74 0A                     JE          L$57 
03E1    3B 76 DE                  CMP         SI,word ptr -0x22[BP] 
03E4    76 05                     JBE         L$57 
03E6    4E                        DEC         SI 
03E7    EB ED                     JMP         L$55 
03E9                          L$56:
03E9    EB 6A                     JMP         L$61 
03EB                          L$57:
03EB    8E 5E CA                  MOV         DS,word ptr -0x36[BP] 
03EE    80 3C 2F                  CMP         byte ptr [SI],0x2f 
03F1    75 06                     JNE         L$58 
03F3    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
03F7    77 33                     JA          L$60 
03F9                          L$58:
03F9    85 FF                     TEST        DI,DI 
03FB    75 06                     JNE         L$59 
03FD    83 7E F8 00               CMP         word ptr -0x8[BP],0x0000 
0401    74 52                     JE          L$61 
0403                          L$59:
0403    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
0406    83 C3 03                  ADD         BX,0x0003 
0409    89 F9                     MOV         CX,DI 
040B    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
040E    89 FA                     MOV         DX,DI 
0410    9A 00 00 00 00            CALL        strcpy_ 
0415    BB 1A 00                  MOV         BX,offset L$198 
0418    B9 00 00                  MOV         CX,Page_DATA2 
041B    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
041E    8C D2                     MOV         DX,SS 
0420    9A 00 00 00 00            CALL        strstr_ 
0425    89 46 F8                  MOV         word ptr -0x8[BP],AX 
0428    89 D7                     MOV         DI,DX 
042A    EB CD                     JMP         L$58 
042C                          L$60:
042C    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
042F    83 C3 03                  ADD         BX,0x0003 
0432    89 F9                     MOV         CX,DI 
0434    89 F0                     MOV         AX,SI 
0436    8C DA                     MOV         DX,DS 
0438    9A 00 00 00 00            CALL        strcpy_ 
043D    BB 15 00                  MOV         BX,offset L$197 
0440    B9 00 00                  MOV         CX,Page_DATA2 
0443    89 F0                     MOV         AX,SI 
0445    8B 56 CA                  MOV         DX,word ptr -0x36[BP] 
0448    9A 00 00 00 00            CALL        strstr_ 
044D    89 46 F8                  MOV         word ptr -0x8[BP],AX 
0450    89 D7                     MOV         DI,DX 
0452    E9 66 FF                  JMP         L$53 
0455                          L$61:
0455    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0458    8C 56 F0                  MOV         word ptr -0x10[BP],SS 
045B    16                        PUSH        SS 
045C    07                        POP         ES 
045D    EB 01                     JMP         L$63 
045F                          L$62:
045F    43                        INC         BX 
0460                          L$63:
0460    8E 5E F0                  MOV         DS,word ptr -0x10[BP] 
0463    80 3F 00                  CMP         byte ptr [BX],0x00 
0466    74 49                     JE          L$67 
0468    89 5E D6                  MOV         word ptr -0x2a[BP],BX 
046B    8C D9                     MOV         CX,DS 
046D    8D 7E BE                  LEA         DI,-0x42[BP] 
0470    16                        PUSH        SS 
0471    1F                        POP         DS 
0472    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
0475    A5                        MOVSW       
0476    A5                        MOVSW       
0477    A4                        MOVSB       
0478    8E D9                     MOV         DS,CX 
047A    80 3F 26                  CMP         byte ptr [BX],0x26 
047D    75 E0                     JNE         L$62 
047F    31 F6                     XOR         SI,SI 
0481    8E D9                     MOV         DS,CX 
0483    EB 0F                     JMP         L$66 
0485                          L$64:
0485    30 E4                     XOR         AH,AH 
0487    89 C2                     MOV         DX,AX 
0489                          L$65:
0489    3A 52 BE                  CMP         DL,byte ptr -0x42[BP+SI] 
048C    75 D1                     JNE         L$62 
048E    46                        INC         SI 
048F    83 FE 04                  CMP         SI,0x0004 
0492    7D 20                     JGE         L$68 
0494                          L$66:
0494    8B 7E D6                  MOV         DI,word ptr -0x2a[BP] 
0497    01 F7                     ADD         DI,SI 
0499    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
049C    84 C0                     TEST        AL,AL 
049E    74 BF                     JE          L$62 
04A0    3C 41                     CMP         AL,0x41 
04A2    72 E1                     JB          L$64 
04A4    3C 5A                     CMP         AL,0x5a 
04A6    77 DD                     JA          L$64 
04A8    30 E4                     XOR         AH,AH 
04AA    89 C2                     MOV         DX,AX 
04AC    83 C2 20                  ADD         DX,0x0020 
04AF    EB D8                     JMP         L$65 
04B1                          L$67:
04B1    E9 E7 04                  JMP         L$140 
04B4                          L$68:
04B4    8D 4F 05                  LEA         CX,0x5[BX] 
04B7    89 C8                     MOV         AX,CX 
04B9    8B 56 F0                  MOV         DX,word ptr -0x10[BP] 
04BC    9A 00 00 00 00            CALL        strlen_ 
04C1    40                        INC         AX 
04C2    50                        PUSH        AX 
04C3    8D 47 01                  LEA         AX,0x1[BX] 
04C6    89 CB                     MOV         BX,CX 
04C8    8B 4E F0                  MOV         CX,word ptr -0x10[BP] 
04CB    89 CA                     MOV         DX,CX 
04CD    9A 00 00 00 00            CALL        memmove_ 
04D2    EB 81                     JMP         L$61 
04D4                          L$69:
04D4    8E 5E D4                  MOV         DS,word ptr -0x2c[BP] 
04D7    80 3C 23                  CMP         byte ptr [SI],0x23 
04DA    75 5C                     JNE         L$74 
04DC    8B 5E CE                  MOV         BX,word ptr -0x32[BP] 
04DF    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
04E2    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
04E5    8C D2                     MOV         DX,SS 
04E7    9A 00 00 00 00            CALL        strcpy_ 
04EC    BB 23 00                  MOV         BX,0x0023 
04EF    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
04F2    8C D2                     MOV         DX,SS 
04F4    9A 00 00 00 00            CALL        strchr_ 
04F9    89 C3                     MOV         BX,AX 
04FB    85 D2                     TEST        DX,DX 
04FD    75 04                     JNE         L$70 
04FF    85 C0                     TEST        AX,AX 
0501    74 05                     JE          L$71 
0503                          L$70:
0503    8E DA                     MOV         DS,DX 
0505    C6 07 00                  MOV         byte ptr [BX],0x00 
0508                          L$71:
0508    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
050B    8C D2                     MOV         DX,SS 
050D    9A 00 00 00 00            CALL        strlen_ 
0512    8C D2                     MOV         DX,SS 
0514    05 00 00                  ADD         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0517    89 F3                     MOV         BX,SI 
0519    8B 4E D4                  MOV         CX,word ptr -0x2c[BP] 
051C    9A 00 00 00 00            CALL        strcpy_ 
0521    BF 00 00                  MOV         DI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0524    16                        PUSH        SS 
0525    1F                        POP         DS 
0526    EB 01                     JMP         L$73 
0528                          L$72:
0528    47                        INC         DI 
0529                          L$73:
0529    8A 05                     MOV         AL,byte ptr [DI] 
052B    84 C0                     TEST        AL,AL 
052D    74 0C                     JE          L$75 
052F    3C 5C                     CMP         AL,0x5c 
0531    75 F5                     JNE         L$72 
0533    C6 05 2F                  MOV         byte ptr [DI],0x2f 
0536    EB F0                     JMP         L$72 
0538                          L$74:
0538    E9 76 01                  JMP         L$95 
053B                          L$75:
053B    BB 08 00                  MOV         BX,offset L$194 
053E    B9 00 00                  MOV         CX,Page_DATA2 
0541    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0544    8C D2                     MOV         DX,SS 
0546    9A 00 00 00 00            CALL        strstr_ 
054B    85 D2                     TEST        DX,DX 
054D    75 04                     JNE         L$76 
054F    85 C0                     TEST        AX,AX 
0551    74 0D                     JE          L$77 
0553                          L$76:
0553    89 C3                     MOV         BX,AX 
0555    43                        INC         BX 
0556    43                        INC         BX 
0557    89 D1                     MOV         CX,DX 
0559    9A 00 00 00 00            CALL        strcpy_ 
055E    EB DB                     JMP         L$75 
0560                          L$77:
0560    BB 0C 00                  MOV         BX,offset L$195 
0563    B9 00 00                  MOV         CX,Page_DATA2 
0566    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0569    8C D2                     MOV         DX,SS 
056B    9A 00 00 00 00            CALL        strstr_ 
0570    89 46 FA                  MOV         word ptr -0x6[BP],AX 
0573    89 D7                     MOV         DI,DX 
0575    BB 11 00                  MOV         BX,offset L$196 
0578    B9 00 00                  MOV         CX,Page_DATA2 
057B    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
057E    8C D2                     MOV         DX,SS 
0580    9A 00 00 00 00            CALL        strstr_ 
0585    89 C6                     MOV         SI,AX 
0587    89 46 E0                  MOV         word ptr -0x20[BP],AX 
058A    85 D2                     TEST        DX,DX 
058C    75 04                     JNE         L$78 
058E    85 C0                     TEST        AX,AX 
0590    74 06                     JE          L$79 
0592                          L$78:
0592    83 C6 03                  ADD         SI,0x0003 
0595    89 76 E0                  MOV         word ptr -0x20[BP],SI 
0598                          L$79:
0598    85 FF                     TEST        DI,DI 
059A    75 06                     JNE         L$80 
059C    83 7E FA 00               CMP         word ptr -0x6[BP],0x0000 
05A0    74 24                     JE          L$82 
05A2                          L$80:
05A2    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
05A5    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
05A8    76 1C                     JBE         L$82 
05AA    89 7E EA                  MOV         word ptr -0x16[BP],DI 
05AD    89 C6                     MOV         SI,AX 
05AF    4E                        DEC         SI 
05B0    8E 5E EA                  MOV         DS,word ptr -0x16[BP] 
05B3                          L$81:
05B3    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
05B7    76 0F                     JBE         L$83 
05B9    80 3C 2F                  CMP         byte ptr [SI],0x2f 
05BC    74 0A                     JE          L$83 
05BE    3B 76 E0                  CMP         SI,word ptr -0x20[BP] 
05C1    76 05                     JBE         L$83 
05C3    4E                        DEC         SI 
05C4    EB ED                     JMP         L$81 
05C6                          L$82:
05C6    EB 6A                     JMP         L$87 
05C8                          L$83:
05C8    8E 5E EA                  MOV         DS,word ptr -0x16[BP] 
05CB    80 3C 2F                  CMP         byte ptr [SI],0x2f 
05CE    75 06                     JNE         L$84 
05D0    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
05D4    77 33                     JA          L$86 
05D6                          L$84:
05D6    85 FF                     TEST        DI,DI 
05D8    75 06                     JNE         L$85 
05DA    83 7E FA 00               CMP         word ptr -0x6[BP],0x0000 
05DE    74 52                     JE          L$87 
05E0                          L$85:
05E0    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
05E3    83 C3 03                  ADD         BX,0x0003 
05E6    89 F9                     MOV         CX,DI 
05E8    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
05EB    89 FA                     MOV         DX,DI 
05ED    9A 00 00 00 00            CALL        strcpy_ 
05F2    BB 1A 00                  MOV         BX,offset L$198 
05F5    B9 00 00                  MOV         CX,Page_DATA2 
05F8    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
05FB    8C D2                     MOV         DX,SS 
05FD    9A 00 00 00 00            CALL        strstr_ 
0602    89 46 FA                  MOV         word ptr -0x6[BP],AX 
0605    89 D7                     MOV         DI,DX 
0607    EB CD                     JMP         L$84 
0609                          L$86:
0609    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
060C    83 C3 03                  ADD         BX,0x0003 
060F    89 F9                     MOV         CX,DI 
0611    89 F0                     MOV         AX,SI 
0613    8C DA                     MOV         DX,DS 
0615    9A 00 00 00 00            CALL        strcpy_ 
061A    BB 15 00                  MOV         BX,offset L$197 
061D    B9 00 00                  MOV         CX,Page_DATA2 
0620    89 F0                     MOV         AX,SI 
0622    8B 56 EA                  MOV         DX,word ptr -0x16[BP] 
0625    9A 00 00 00 00            CALL        strstr_ 
062A    89 46 FA                  MOV         word ptr -0x6[BP],AX 
062D    89 D7                     MOV         DI,DX 
062F    E9 66 FF                  JMP         L$79 
0632                          L$87:
0632    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0635    8C 56 F2                  MOV         word ptr -0xe[BP],SS 
0638    16                        PUSH        SS 
0639    07                        POP         ES 
063A    EB 01                     JMP         L$89 
063C                          L$88:
063C    43                        INC         BX 
063D                          L$89:
063D    8E 5E F2                  MOV         DS,word ptr -0xe[BP] 
0640    80 3F 00                  CMP         byte ptr [BX],0x00 
0643    74 49                     JE          L$93 
0645    89 5E D8                  MOV         word ptr -0x28[BP],BX 
0648    8C D9                     MOV         CX,DS 
064A    8D 7E B2                  LEA         DI,-0x4e[BP] 
064D    16                        PUSH        SS 
064E    1F                        POP         DS 
064F    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
0652    A5                        MOVSW       
0653    A5                        MOVSW       
0654    A4                        MOVSB       
0655    8E D9                     MOV         DS,CX 
0657    80 3F 26                  CMP         byte ptr [BX],0x26 
065A    75 E0                     JNE         L$88 
065C    31 F6                     XOR         SI,SI 
065E    8E D9                     MOV         DS,CX 
0660    EB 0F                     JMP         L$92 
0662                          L$90:
0662    30 E4                     XOR         AH,AH 
0664    89 C2                     MOV         DX,AX 
0666                          L$91:
0666    3A 52 B2                  CMP         DL,byte ptr -0x4e[BP+SI] 
0669    75 D1                     JNE         L$88 
066B    46                        INC         SI 
066C    83 FE 04                  CMP         SI,0x0004 
066F    7D 20                     JGE         L$94 
0671                          L$92:
0671    8B 7E D8                  MOV         DI,word ptr -0x28[BP] 
0674    01 F7                     ADD         DI,SI 
0676    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
0679    84 C0                     TEST        AL,AL 
067B    74 BF                     JE          L$88 
067D    3C 41                     CMP         AL,0x41 
067F    72 E1                     JB          L$90 
0681    3C 5A                     CMP         AL,0x5a 
0683    77 DD                     JA          L$90 
0685    30 E4                     XOR         AH,AH 
0687    89 C2                     MOV         DX,AX 
0689    83 C2 20                  ADD         DX,0x0020 
068C    EB D8                     JMP         L$91 
068E                          L$93:
068E    E9 0A 03                  JMP         L$140 
0691                          L$94:
0691    8D 4F 05                  LEA         CX,0x5[BX] 
0694    89 C8                     MOV         AX,CX 
0696    8B 56 F2                  MOV         DX,word ptr -0xe[BP] 
0699    9A 00 00 00 00            CALL        strlen_ 
069E    40                        INC         AX 
069F    50                        PUSH        AX 
06A0    8D 47 01                  LEA         AX,0x1[BX] 
06A3    89 CB                     MOV         BX,CX 
06A5    8B 4E F2                  MOV         CX,word ptr -0xe[BP] 
06A8    89 CA                     MOV         DX,CX 
06AA    9A 00 00 00 00            CALL        memmove_ 
06AF    EB 81                     JMP         L$87 
06B1                          L$95:
06B1    BB 3F 00                  MOV         BX,0x003f 
06B4    8B 46 CE                  MOV         AX,word ptr -0x32[BP] 
06B7    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
06BA    9A 00 00 00 00            CALL        strchr_ 
06BF    89 C1                     MOV         CX,AX 
06C1    85 D2                     TEST        DX,DX 
06C3    75 04                     JNE         L$96 
06C5    85 C0                     TEST        AX,AX 
06C7    74 3D                     JE          L$100 
06C9                          L$96:
06C9    BB 2F 00                  MOV         BX,0x002f 
06CC    8B 46 CE                  MOV         AX,word ptr -0x32[BP] 
06CF    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
06D2    9A 00 00 00 00            CALL        strchr_ 
06D7                          L$97:
06D7    89 46 D2                  MOV         word ptr -0x2e[BP],AX 
06DA    89 56 FE                  MOV         word ptr -0x2[BP],DX 
06DD    83 7E FE 00               CMP         word ptr -0x2[BP],0x0000 
06E1    75 06                     JNE         L$98 
06E3    83 7E D2 00               CMP         word ptr -0x2e[BP],0x0000 
06E7    74 3E                     JE          L$102 
06E9                          L$98:
06E9    8B 46 D2                  MOV         AX,word ptr -0x2e[BP] 
06EC    40                        INC         AX 
06ED    BB 2F 00                  MOV         BX,0x002f 
06F0    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
06F3    9A 00 00 00 00            CALL        strchr_ 
06F8    85 D2                     TEST        DX,DX 
06FA    75 04                     JNE         L$99 
06FC    85 C0                     TEST        AX,AX 
06FE    74 62                     JE          L$105 
0700                          L$99:
0700    39 C8                     CMP         AX,CX 
0702    73 5E                     JAE         L$105 
0704    EB D1                     JMP         L$97 
0706                          L$100:
0706    BB 28 00                  MOV         BX,offset L$201 
0709    B9 00 00                  MOV         CX,Page_DATA2 
070C    8B 46 CE                  MOV         AX,word ptr -0x32[BP] 
070F    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
0712    9A 00 00 00 00            CALL        strstr_ 
0717    85 D2                     TEST        DX,DX 
0719    75 04                     JNE         L$101 
071B    85 C0                     TEST        AX,AX 
071D    74 0A                     JE          L$103 
071F                          L$101:
071F    05 03 00                  ADD         AX,0x0003 
0722    BB 2F 00                  MOV         BX,0x002f 
0725    EB 0B                     JMP         L$104 
0727                          L$102:
0727    EB 39                     JMP         L$105 
0729                          L$103:
0729    BB 2F 00                  MOV         BX,0x002f 
072C    8B 46 CE                  MOV         AX,word ptr -0x32[BP] 
072F    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
0732                          L$104:
0732    9A 00 00 00 00            CALL        strrchr_ 
0737    89 46 D2                  MOV         word ptr -0x2e[BP],AX 
073A    89 56 FE                  MOV         word ptr -0x2[BP],DX 
073D    83 7E FE 00               CMP         word ptr -0x2[BP],0x0000 
0741    75 1F                     JNE         L$105 
0743    83 7E D2 00               CMP         word ptr -0x2e[BP],0x0000 
0747    75 19                     JNE         L$105 
0749    8B 46 CE                  MOV         AX,word ptr -0x32[BP] 
074C    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
074F    9A 00 00 00 00            CALL        strlen_ 
0754    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
0757    89 56 FE                  MOV         word ptr -0x2[BP],DX 
075A    8B 56 CE                  MOV         DX,word ptr -0x32[BP] 
075D    01 C2                     ADD         DX,AX 
075F    89 56 D2                  MOV         word ptr -0x2e[BP],DX 
0762                          L$105:
0762    8E 5E D4                  MOV         DS,word ptr -0x2c[BP] 
0765    80 3C 2F                  CMP         byte ptr [SI],0x2f 
0768    75 3D                     JNE         L$110 
076A    8E 5E D4                  MOV         DS,word ptr -0x2c[BP] 
076D                          L$106:
076D    80 3C 2F                  CMP         byte ptr [SI],0x2f 
0770    75 03                     JNE         L$107 
0772    46                        INC         SI 
0773    EB F8                     JMP         L$106 
0775                          L$107:
0775    BB 2C 00                  MOV         BX,offset L$202 
0778    B9 00 00                  MOV         CX,Page_DATA2 
077B    8B 46 CE                  MOV         AX,word ptr -0x32[BP] 
077E    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
0781    9A 00 00 00 00            CALL        strstr_ 
0786    85 D2                     TEST        DX,DX 
0788    75 04                     JNE         L$108 
078A    85 C0                     TEST        AX,AX 
078C    74 19                     JE          L$110 
078E                          L$108:
078E    05 03 00                  ADD         AX,0x0003 
0791    BB 2F 00                  MOV         BX,0x002f 
0794    9A 00 00 00 00            CALL        strchr_ 
0799    85 D2                     TEST        DX,DX 
079B    75 04                     JNE         L$109 
079D    85 C0                     TEST        AX,AX 
079F    74 06                     JE          L$110 
07A1                          L$109:
07A1    89 46 D2                  MOV         word ptr -0x2e[BP],AX 
07A4    89 56 FE                  MOV         word ptr -0x2[BP],DX 
07A7                          L$110:
07A7    83 7E FE 00               CMP         word ptr -0x2[BP],0x0000 
07AB    75 06                     JNE         L$111 
07AD    83 7E D2 00               CMP         word ptr -0x2e[BP],0x0000 
07B1    74 3F                     JE          L$116 
07B3                          L$111:
07B3    BF 00 00                  MOV         DI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
07B6    16                        PUSH        SS 
07B7    1F                        POP         DS 
07B8    8B 5E CE                  MOV         BX,word ptr -0x32[BP] 
07BB    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
07BE    8E C1                     MOV         ES,CX 
07C0    EB 08                     JMP         L$113 
07C2                          L$112:
07C2    26 8A 17                  MOV         DL,byte ptr ES:[BX] 
07C5    88 15                     MOV         byte ptr [DI],DL 
07C7    89 C7                     MOV         DI,AX 
07C9    43                        INC         BX 
07CA                          L$113:
07CA    8D 45 01                  LEA         AX,0x1[DI] 
07CD    3B 4E FE                  CMP         CX,word ptr -0x2[BP] 
07D0    75 F0                     JNE         L$112 
07D2    3B 5E D2                  CMP         BX,word ptr -0x2e[BP] 
07D5    75 EB                     JNE         L$112 
07D7    C6 05 2F                  MOV         byte ptr [DI],0x2f 
07DA    8B 56 D4                  MOV         DX,word ptr -0x2c[BP] 
07DD    89 C7                     MOV         DI,AX 
07DF    8E C2                     MOV         ES,DX 
07E1    EB 04                     JMP         L$115 
07E3                          L$114:
07E3    88 05                     MOV         byte ptr [DI],AL 
07E5    47                        INC         DI 
07E6    46                        INC         SI 
07E7                          L$115:
07E7    26 8A 04                  MOV         AL,byte ptr ES:[SI] 
07EA    84 C0                     TEST        AL,AL 
07EC    75 F5                     JNE         L$114 
07EE    88 05                     MOV         byte ptr [DI],AL 
07F0    EB 1F                     JMP         L$117 
07F2                          L$116:
07F2    BB 30 00                  MOV         BX,offset L$203 
07F5    B9 00 00                  MOV         CX,Page_DATA2 
07F8    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
07FB    8C D2                     MOV         DX,SS 
07FD    9A 00 00 00 00            CALL        strcpy_ 
0802    89 F3                     MOV         BX,SI 
0804    8B 4E D4                  MOV         CX,word ptr -0x2c[BP] 
0807    B8 07 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result+0x7 
080A    8C D2                     MOV         DX,SS 
080C    9A 00 00 00 00            CALL        strcpy_ 
0811                          L$117:
0811    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0814    16                        PUSH        SS 
0815    1F                        POP         DS 
0816    EB 01                     JMP         L$119 
0818                          L$118:
0818    43                        INC         BX 
0819                          L$119:
0819    8A 07                     MOV         AL,byte ptr [BX] 
081B    84 C0                     TEST        AL,AL 
081D    74 09                     JE          L$120 
081F    3C 5C                     CMP         AL,0x5c 
0821    75 F5                     JNE         L$118 
0823    C6 07 2F                  MOV         byte ptr [BX],0x2f 
0826    EB F0                     JMP         L$118 
0828                          L$120:
0828    BB 08 00                  MOV         BX,offset L$194 
082B    B9 00 00                  MOV         CX,Page_DATA2 
082E    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0831    8C D2                     MOV         DX,SS 
0833    9A 00 00 00 00            CALL        strstr_ 
0838    85 D2                     TEST        DX,DX 
083A    75 04                     JNE         L$121 
083C    85 C0                     TEST        AX,AX 
083E    74 0D                     JE          L$122 
0840                          L$121:
0840    89 C3                     MOV         BX,AX 
0842    43                        INC         BX 
0843    43                        INC         BX 
0844    89 D1                     MOV         CX,DX 
0846    9A 00 00 00 00            CALL        strcpy_ 
084B    EB DB                     JMP         L$120 
084D                          L$122:
084D    BB 0C 00                  MOV         BX,offset L$195 
0850    B9 00 00                  MOV         CX,Page_DATA2 
0853    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0856    8C D2                     MOV         DX,SS 
0858    9A 00 00 00 00            CALL        strstr_ 
085D    89 46 F6                  MOV         word ptr -0xa[BP],AX 
0860    89 D7                     MOV         DI,DX 
0862    BB 11 00                  MOV         BX,offset L$196 
0865    B9 00 00                  MOV         CX,Page_DATA2 
0868    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
086B    8C D2                     MOV         DX,SS 
086D    9A 00 00 00 00            CALL        strstr_ 
0872    89 46 E4                  MOV         word ptr -0x1c[BP],AX 
0875    85 D2                     TEST        DX,DX 
0877    75 04                     JNE         L$123 
0879    85 C0                     TEST        AX,AX 
087B    74 06                     JE          L$124 
087D                          L$123:
087D    05 03 00                  ADD         AX,0x0003 
0880    89 46 E4                  MOV         word ptr -0x1c[BP],AX 
0883                          L$124:
0883    85 FF                     TEST        DI,DI 
0885    75 06                     JNE         L$125 
0887    83 7E F6 00               CMP         word ptr -0xa[BP],0x0000 
088B    74 24                     JE          L$127 
088D                          L$125:
088D    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
0890    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0893    76 1C                     JBE         L$127 
0895    89 7E EE                  MOV         word ptr -0x12[BP],DI 
0898    89 C6                     MOV         SI,AX 
089A    4E                        DEC         SI 
089B    8E 5E EE                  MOV         DS,word ptr -0x12[BP] 
089E                          L$126:
089E    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
08A2    76 0F                     JBE         L$128 
08A4    80 3C 2F                  CMP         byte ptr [SI],0x2f 
08A7    74 0A                     JE          L$128 
08A9    3B 76 E4                  CMP         SI,word ptr -0x1c[BP] 
08AC    76 05                     JBE         L$128 
08AE    4E                        DEC         SI 
08AF    EB ED                     JMP         L$126 
08B1                          L$127:
08B1    EB 6A                     JMP         L$132 
08B3                          L$128:
08B3    8E 5E EE                  MOV         DS,word ptr -0x12[BP] 
08B6    80 3C 2F                  CMP         byte ptr [SI],0x2f 
08B9    75 06                     JNE         L$129 
08BB    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
08BF    77 33                     JA          L$131 
08C1                          L$129:
08C1    85 FF                     TEST        DI,DI 
08C3    75 06                     JNE         L$130 
08C5    83 7E F6 00               CMP         word ptr -0xa[BP],0x0000 
08C9    74 52                     JE          L$132 
08CB                          L$130:
08CB    8B 5E F6                  MOV         BX,word ptr -0xa[BP] 
08CE    83 C3 03                  ADD         BX,0x0003 
08D1    89 F9                     MOV         CX,DI 
08D3    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
08D6    89 FA                     MOV         DX,DI 
08D8    9A 00 00 00 00            CALL        strcpy_ 
08DD    BB 1A 00                  MOV         BX,offset L$198 
08E0    B9 00 00                  MOV         CX,Page_DATA2 
08E3    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
08E6    8C D2                     MOV         DX,SS 
08E8    9A 00 00 00 00            CALL        strstr_ 
08ED    89 46 F6                  MOV         word ptr -0xa[BP],AX 
08F0    89 D7                     MOV         DI,DX 
08F2    EB CD                     JMP         L$129 
08F4                          L$131:
08F4    8B 5E F6                  MOV         BX,word ptr -0xa[BP] 
08F7    83 C3 03                  ADD         BX,0x0003 
08FA    89 F9                     MOV         CX,DI 
08FC    89 F0                     MOV         AX,SI 
08FE    8C DA                     MOV         DX,DS 
0900    9A 00 00 00 00            CALL        strcpy_ 
0905    BB 15 00                  MOV         BX,offset L$197 
0908    B9 00 00                  MOV         CX,Page_DATA2 
090B    89 F0                     MOV         AX,SI 
090D    8B 56 EE                  MOV         DX,word ptr -0x12[BP] 
0910    9A 00 00 00 00            CALL        strstr_ 
0915    89 46 F6                  MOV         word ptr -0xa[BP],AX 
0918    89 D7                     MOV         DI,DX 
091A    E9 66 FF                  JMP         L$124 
091D                          L$132:
091D    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0920    8C 56 F4                  MOV         word ptr -0xc[BP],SS 
0923    16                        PUSH        SS 
0924    07                        POP         ES 
0925    EB 01                     JMP         L$134 
0927                          L$133:
0927    43                        INC         BX 
0928                          L$134:
0928    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
092B    80 3F 00                  CMP         byte ptr [BX],0x00 
092E    74 49                     JE          L$138 
0930    89 5E DA                  MOV         word ptr -0x26[BP],BX 
0933    8C D9                     MOV         CX,DS 
0935    8D 7E C4                  LEA         DI,-0x3c[BP] 
0938    16                        PUSH        SS 
0939    1F                        POP         DS 
093A    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
093D    A5                        MOVSW       
093E    A5                        MOVSW       
093F    A4                        MOVSB       
0940    8E D9                     MOV         DS,CX 
0942    80 3F 26                  CMP         byte ptr [BX],0x26 
0945    75 E0                     JNE         L$133 
0947    31 F6                     XOR         SI,SI 
0949    8E D9                     MOV         DS,CX 
094B    EB 0F                     JMP         L$137 
094D                          L$135:
094D    30 E4                     XOR         AH,AH 
094F    89 C2                     MOV         DX,AX 
0951                          L$136:
0951    3A 52 C4                  CMP         DL,byte ptr -0x3c[BP+SI] 
0954    75 D1                     JNE         L$133 
0956    46                        INC         SI 
0957    83 FE 04                  CMP         SI,0x0004 
095A    7D 1F                     JGE         L$139 
095C                          L$137:
095C    8B 7E DA                  MOV         DI,word ptr -0x26[BP] 
095F    01 F7                     ADD         DI,SI 
0961    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
0964    84 C0                     TEST        AL,AL 
0966    74 BF                     JE          L$133 
0968    3C 41                     CMP         AL,0x41 
096A    72 E1                     JB          L$135 
096C    3C 5A                     CMP         AL,0x5a 
096E    77 DD                     JA          L$135 
0970    30 E4                     XOR         AH,AH 
0972    89 C2                     MOV         DX,AX 
0974    83 C2 20                  ADD         DX,0x0020 
0977    EB D8                     JMP         L$136 
0979                          L$138:
0979    EB 20                     JMP         L$140 
097B                          L$139:
097B    8D 4F 05                  LEA         CX,0x5[BX] 
097E    89 C8                     MOV         AX,CX 
0980    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
0983    9A 00 00 00 00            CALL        strlen_ 
0988    40                        INC         AX 
0989    50                        PUSH        AX 
098A    8D 47 01                  LEA         AX,0x1[BX] 
098D    89 CB                     MOV         BX,CX 
098F    8B 4E F4                  MOV         CX,word ptr -0xc[BP] 
0992    89 CA                     MOV         DX,CX 
0994    9A 00 00 00 00            CALL        memmove_ 
0999    EB 82                     JMP         L$132 
099B                          L$140:
099B    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
099E    8C D0                     MOV         AX,SS 
09A0    89 C1                     MOV         CX,AX 
09A2    8B 46 E6                  MOV         AX,word ptr -0x1a[BP] 
09A5    8B 56 DC                  MOV         DX,word ptr -0x24[BP] 
09A8    E8 00 00                  CALL        bool far HostsMatch( char const far *, char const far * ) 
09AB    84 C0                     TEST        AL,AL 
09AD    75 03                     JNE         L$141 
09AF    E9 27 F7                  JMP         L$13 
09B2                          L$141:
09B2    E9 22 F7                  JMP         L$12 

Routine Size: 2485 bytes,    Routine Base: Page_TEXT + 0000

09B5                          far Page::Page( App far & ):
09B5    56                        PUSH        SI 
09B6    57                        PUSH        DI 
09B7    55                        PUSH        BP 
09B8    89 E5                     MOV         BP,SP 
09BA    50                        PUSH        AX 
09BB    89 C6                     MOV         SI,AX 
09BD    8E DA                     MOV         DS,DX 
09BF    89 DF                     MOV         DI,BX 
09C1    89 4E FE                  MOV         word ptr -0x2[BP],CX 
09C4    89 C3                     MOV         BX,AX 
09C6    89 D1                     MOV         CX,DX 
09C8    9A 00 00 00 00            CALL        far Layout::Layout( Page far & ) 
09CD    8E DA                     MOV         DS,DX 
09CF    89 C3                     MOV         BX,AX 
09D1    83 C3 42                  ADD         BX,0x0042 
09D4    C6 07 00                  MOV         byte ptr [BX],0x00 
09D7    8D 77 BE                  LEA         SI,-0x42[BX] 
09DA    89 BC 46 02               MOV         word ptr 0x246[SI],DI 
09DE    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
09E1    89 84 48 02               MOV         word ptr 0x248[SI],AX 
09E5    89 F0                     MOV         AX,SI 
09E7    89 EC                     MOV         SP,BP 
09E9    5D                        POP         BP 
09EA    5F                        POP         DI 
09EB    5E                        POP         SI 
09EC    CB                        RETF        

Routine Size: 56 bytes,    Routine Base: Page_TEXT + 09B5

09ED                          void far Page::Reset():
09ED    53                        PUSH        BX 
09EE    51                        PUSH        CX 
09EF    56                        PUSH        SI 
09F0    55                        PUSH        BP 
09F1    89 E5                     MOV         BP,SP 
09F3    83 EC 08                  SUB         SP,0x0008 
09F6    57                        PUSH        DI 
09F7    89 EF                     MOV         DI,BP 
09F9    F7 DF                     NEG         DI 
09FB    89 C6                     MOV         SI,AX 
09FD    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0A00    B8 00 00                  MOV         AX,Page_DATA2 
0A03    50                        PUSH        AX 
0A04    B8 38 00                  MOV         AX,offset L$204 
0A07    50                        PUSH        AX 
0A08    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0A0D    83 C4 04                  ADD         SP,0x0004 
0A10    8E DA                     MOV         DS,DX 
0A12    C5 9C 46 02               LDS         BX,dword ptr 0x246[SI] 
0A16    8B 87 2A 1F               MOV         AX,word ptr 0x1f2a[BX] 
0A1A    8E DA                     MOV         DS,DX 
0A1C    89 84 4E 02               MOV         word ptr 0x24e[SI],AX 
0A20    C7 84 50 02 00 00         MOV         word ptr 0x250[SI],0x0000 
0A26    C7 84 56 02 00 00         MOV         word ptr 0x256[SI],0x0000 
0A2C    C7 84 DE 02 00 00         MOV         word ptr 0x2de[SI],0x0000 
0A32    C7 84 58 02 01 00         MOV         word ptr 0x258[SI],0x0001 
0A38    8B 84 58 02               MOV         AX,word ptr 0x258[SI] 
0A3C    89 84 52 02               MOV         word ptr 0x252[SI],AX 
0A40    C7 84 54 02 01 00         MOV         word ptr 0x254[SI],0x0001 
0A46    C5 9B 00 00               LDS         BX,dword ptr VideoDriver far * far Platform::video[BP+DI] 
0A4A    8B 47 08                  MOV         AX,word ptr 0x8[BX] 
0A4D    8B 57 0A                  MOV         DX,word ptr 0xa[BX] 
0A50    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0A53    89 84 42 02               MOV         word ptr 0x242[SI],AX 
0A57    89 94 44 02               MOV         word ptr 0x244[SI],DX 
0A5B    B8 00 00                  MOV         AX,Page_DATA2 
0A5E    50                        PUSH        AX 
0A5F    B8 58 00                  MOV         AX,offset L$205 
0A62    50                        PUSH        AX 
0A63    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0A68    83 C4 04                  ADD         SP,0x0004 
0A6B    FF B3 0C 00               PUSH        word ptr LinearAllocator far MemoryManager::pageAllocator+0xc[BP+DI] 
0A6F    FF B3 1A 00               PUSH        word ptr LinearAllocator far MemoryManager::pageAllocator+0x1a[BP+DI] 
0A73    FF B3 18 00               PUSH        word ptr LinearAllocator far MemoryManager::pageAllocator+0x18[BP+DI] 
0A77    FF B3 12 00               PUSH        word ptr LinearAllocator far MemoryManager::pageAllocator+0x12[BP+DI] 
0A7B    FF B3 10 00               PUSH        word ptr LinearAllocator far MemoryManager::pageAllocator+0x10[BP+DI] 
0A7F    B8 00 00                  MOV         AX,Page_DATA2 
0A82    50                        PUSH        AX 
0A83    B8 83 00                  MOV         AX,offset L$206 
0A86    50                        PUSH        AX 
0A87    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0A8C    83 C4 0E                  ADD         SP,0x000e 
0A8F    36 A1 04 00               MOV         AX,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x4 
0A93    8B 93 06 00               MOV         DX,word ptr LinearAllocator far MemoryManager::pageAllocator+0x6[BP+DI] 
0A97    36 A3 08 00               MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x8,AX 
0A9B    89 93 0A 00               MOV         word ptr LinearAllocator far MemoryManager::pageAllocator+0xa[BP+DI],DX 
0A9F    31 C0                     XOR         AX,AX 
0AA1    36 A3 0C 00               MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0xc,AX 
0AA5    36 A3 18 00               MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x18,AX 
0AA9    36 A3 1A 00               MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x1a,AX 
0AAD    36 A2 1C 00               MOV         byte ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x1c,AL 
0AB1    B8 00 00                  MOV         AX,Page_DATA2 
0AB4    50                        PUSH        AX 
0AB5    B8 B0 00                  MOV         AX,offset L$207 
0AB8    50                        PUSH        AX 
0AB9    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0ABE    83 C4 04                  ADD         SP,0x0004 
0AC1    B8 00 00                  MOV         AX,Page_DATA2 
0AC4    50                        PUSH        AX 
0AC5    B8 DA 00                  MOV         AX,offset L$208 
0AC8    50                        PUSH        AX 
0AC9    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0ACE    83 C4 04                  ADD         SP,0x0004 
0AD1    B8 00 00                  MOV         AX,offset MemBlockAllocator far MemoryManager::pageBlockAllocator 
0AD4    8C D2                     MOV         DX,SS 
0AD6    9A 00 00 00 00            CALL        void far MemBlockAllocator::Reset() 
0ADB    B8 00 00                  MOV         AX,Page_DATA2 
0ADE    50                        PUSH        AX 
0ADF    B8 06 01                  MOV         AX,offset L$209 
0AE2    50                        PUSH        AX 
0AE3    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0AE8    83 C4 04                  ADD         SP,0x0004 
0AEB    B8 00 00                  MOV         AX,Page_DATA2 
0AEE    50                        PUSH        AX 
0AEF    B8 31 01                  MOV         AX,offset L$210 
0AF2    50                        PUSH        AX 
0AF3    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0AF8    83 C4 04                  ADD         SP,0x0004 
0AFB    31 DB                     XOR         BX,BX 
0AFD    B8 00 00                  MOV         AX,offset LinearAllocator far MemoryManager::pageAllocator 
0B00    8C D2                     MOV         DX,SS 
0B02    9A 00 00 00 00            CALL        SectionElement::Data far * far SectionElement::Construct( Allocator far &, SectionElement::Type ) 
0B07    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0B0A    89 84 5A 02               MOV         word ptr 0x25a[SI],AX 
0B0E    89 94 5C 02               MOV         word ptr 0x25c[SI],DX 
0B12    52                        PUSH        DX 
0B13    FF B4 5A 02               PUSH        word ptr 0x25a[SI] 
0B17    B8 00 00                  MOV         AX,Page_DATA2 
0B1A    50                        PUSH        AX 
0B1B    B8 56 01                  MOV         AX,offset L$211 
0B1E    50                        PUSH        AX 
0B1F    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0B24    83 C4 08                  ADD         SP,0x0008 
0B27    80 66 FB 00               AND         byte ptr -0x5[BP],0x00 
0B2B    C6 46 F9 01               MOV         byte ptr -0x7[BP],0x01 
0B2F    80 66 F8 00               AND         byte ptr -0x8[BP],0x00 
0B33    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0B36    8A 84 43 02               MOV         AL,byte ptr 0x243[SI] 
0B3A    88 46 FC                  MOV         byte ptr -0x4[BP],AL 
0B3D    B8 00 00                  MOV         AX,Page_DATA2 
0B40    50                        PUSH        AX 
0B41    B8 82 01                  MOV         AX,offset L$212 
0B44    50                        PUSH        AX 
0B45    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0B4A    83 C4 04                  ADD         SP,0x0004 
0B4D    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0B50    8B 84 5A 02               MOV         AX,word ptr 0x25a[SI] 
0B54    8B 94 5C 02               MOV         DX,word ptr 0x25c[SI] 
0B58    8C D1                     MOV         CX,SS 
0B5A    8D 5E F8                  LEA         BX,-0x8[BP] 
0B5D    9A 00 00 00 00            CALL        void far Node::SetStyle( ElementStyle const far & ) 
0B62    B8 00 00                  MOV         AX,Page_DATA2 
0B65    50                        PUSH        AX 
0B66    B8 A6 01                  MOV         AX,offset L$213 
0B69    50                        PUSH        AX 
0B6A    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0B6F    83 C4 04                  ADD         SP,0x0004 
0B72    B8 00 00                  MOV         AX,Page_DATA2 
0B75    50                        PUSH        AX 
0B76    B8 C9 01                  MOV         AX,offset L$214 
0B79    50                        PUSH        AX 
0B7A    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0B7F    83 C4 04                  ADD         SP,0x0004 
0B82    89 F0                     MOV         AX,SI 
0B84    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0B87    9A 00 00 00 00            CALL        void far Layout::Reset() 
0B8C    B8 00 00                  MOV         AX,Page_DATA2 
0B8F    50                        PUSH        AX 
0B90    B8 EC 01                  MOV         AX,offset L$215 
0B93    50                        PUSH        AX 
0B94    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0B99    83 C4 04                  ADD         SP,0x0004 
0B9C    B8 00 00                  MOV         AX,Page_DATA2 
0B9F    50                        PUSH        AX 
0BA0    B8 0E 02                  MOV         AX,offset L$216 
0BA3    50                        PUSH        AX 
0BA4    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0BA9    83 C4 04                  ADD         SP,0x0004 
0BAC    5F                        POP         DI 
0BAD    89 EC                     MOV         SP,BP 
0BAF    5D                        POP         BP 
0BB0                          L$142:
0BB0    5E                        POP         SI 
0BB1    59                        POP         CX 
0BB2    5B                        POP         BX 
0BB3    CB                        RETF        

Routine Size: 455 bytes,    Routine Base: Page_TEXT + 09ED

0BB4                          void far Page::SetTitle( char const far * ):
0BB4    56                        PUSH        SI 
0BB5    89 C6                     MOV         SI,AX 
0BB7    8E DA                     MOV         DS,DX 
0BB9    8B 84 46 02               MOV         AX,word ptr 0x246[SI] 
0BBD    8B 94 48 02               MOV         DX,word ptr 0x248[SI] 
0BC1    05 22 1D                  ADD         AX,0x1d22 
0BC4    9A 00 00 00 00            CALL        void far AppInterface::SetTitle( char const far * ) 
0BC9    5E                        POP         SI 
0BCA    CB                        RETF        

Routine Size: 23 bytes,    Routine Base: Page_TEXT + 0BB4

0BCB                          void far Page::DebugDumpNodeGraph():
0BCB    53                        PUSH        BX 
0BCC    51                        PUSH        CX 
0BCD    56                        PUSH        SI 
0BCE    57                        PUSH        DI 
0BCF    55                        PUSH        BP 
0BD0    89 E5                     MOV         BP,SP 
0BD2    83 EC 2A                  SUB         SP,0x002a 
0BD5    89 C6                     MOV         SI,AX 
0BD7    89 D7                     MOV         DI,DX 
0BD9    31 C0                     XOR         AX,AX 
0BDB    50                        PUSH        AX 
0BDC    8E DA                     MOV         DS,DX 
0BDE    8B 9C 5A 02               MOV         BX,word ptr 0x25a[SI] 
0BE2    8B 8C 5C 02               MOV         CX,word ptr 0x25c[SI] 
0BE6    89 F0                     MOV         AX,SI 
0BE8    0E                        PUSH        CS 
0BE9    E8 00 00                  CALL        void far Page::DebugDumpNodeGraph( Node far *, int ) 
0BEC    B9 2A 00                  MOV         CX,0x002a 
0BEF    31 DB                     XOR         BX,BX 
0BF1    8C D2                     MOV         DX,SS 
0BF3    8D 46 D6                  LEA         AX,-0x2a[BP] 
0BF6    9A 00 00 00 00            CALL        memset_ 
0BFB    31 DB                     XOR         BX,BX 
0BFD    8E DF                     MOV         DS,DI 
0BFF    8B 94 5A 02               MOV         DX,word ptr 0x25a[SI] 
0C03    8B 84 5C 02               MOV         AX,word ptr 0x25c[SI] 
0C07    89 D6                     MOV         SI,DX 
0C09    89 C2                     MOV         DX,AX 
0C0B    EB 1D                     JMP         L$144 
0C0D                          L$143:
0C0D    8E DA                     MOV         DS,DX 
0C0F    8A 44 02                  MOV         AL,byte ptr 0x2[SI] 
0C12    24 7F                     AND         AL,0x7f 
0C14    34 C0                     XOR         AL,0xc0 
0C16    04 40                     ADD         AL,0x40 
0C18    98                        CBW         
0C19    89 C7                     MOV         DI,AX 
0C1B    D1 E7                     SHL         DI,0x01 
0C1D    FF 43 D6                  INC         word ptr -0x2a[BP+DI] 
0C20    43                        INC         BX 
0C21    89 F0                     MOV         AX,SI 
0C23    9A 00 00 00 00            CALL        Node far * far Node::GetNextInTree() 
0C28    89 C6                     MOV         SI,AX 
0C2A                          L$144:
0C2A    85 D2                     TEST        DX,DX 
0C2C    75 DF                     JNE         L$143 
0C2E    85 F6                     TEST        SI,SI 
0C30    75 DB                     JNE         L$143 
0C32    31 D2                     XOR         DX,DX 
0C34                          L$145:
0C34    89 D6                     MOV         SI,DX 
0C36    D1 E6                     SHL         SI,0x01 
0C38    FF 72 D6                  PUSH        word ptr -0x2a[BP+SI] 
0C3B    89 D6                     MOV         SI,DX 
0C3D    D1 E6                     SHL         SI,0x01 
0C3F    D1 E6                     SHL         SI,0x01 
0C41    36 FF B4 02 00            PUSH        word ptr SS:char const far * far nodeTypeNames[]+0x2[SI] 
0C46    36 FF B4 00 00            PUSH        word ptr SS:char const far * far nodeTypeNames[][SI] 
0C4B    B8 00 00                  MOV         AX,Page_DATA2 
0C4E    50                        PUSH        AX 
0C4F    B8 2D 02                  MOV         AX,offset L$217 
0C52    50                        PUSH        AX 
0C53    9A 00 00 00 00            CALL        printf_ 
0C58    83 C4 0A                  ADD         SP,0x000a 
0C5B    42                        INC         DX 
0C5C    83 FA 15                  CMP         DX,0x0015 
0C5F    7C D3                     JL          L$145 
0C61    53                        PUSH        BX 
0C62    B8 00 00                  MOV         AX,Page_DATA2 
0C65    50                        PUSH        AX 
0C66    B8 36 02                  MOV         AX,offset L$218 
0C69    50                        PUSH        AX 
0C6A    9A 00 00 00 00            CALL        printf_ 
0C6F    83 C4 06                  ADD         SP,0x0006 
0C72    89 EC                     MOV         SP,BP 
0C74    5D                        POP         BP 
0C75    5F                        POP         DI 
0C76    E9 37 FF                  JMP         L$142 

Routine Size: 174 bytes,    Routine Base: Page_TEXT + 0BCB

0C79                          void far Page::DebugDumpNodeGraph( Node far *, int ):
0C79    56                        PUSH        SI 
0C7A    57                        PUSH        DI 
0C7B    55                        PUSH        BP 
0C7C    89 E5                     MOV         BP,SP 
0C7E    50                        PUSH        AX 
0C7F    50                        PUSH        AX 
0C80    50                        PUSH        AX 
0C81    52                        PUSH        DX 
0C82    89 DE                     MOV         SI,BX 
0C84    89 4E FC                  MOV         word ptr -0x4[BP],CX 
0C87    31 DB                     XOR         BX,BX 
0C89    EB 11                     JMP         L$147 
0C8B                          L$146:
0C8B    B8 00 00                  MOV         AX,Page_DATA2 
0C8E    50                        PUSH        AX 
0C8F    B8 72 02                  MOV         AX,offset L$226 
0C92    50                        PUSH        AX 
0C93    9A 00 00 00 00            CALL        printf_ 
0C98    83 C4 04                  ADD         SP,0x0004 
0C9B    43                        INC         BX 
0C9C                          L$147:
0C9C    3B 5E 0A                  CMP         BX,word ptr 0xa[BP] 
0C9F    7C EA                     JL          L$146 
0CA1    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0CA4    8A 54 02                  MOV         DL,byte ptr 0x2[SI] 
0CA7    80 E2 7F                  AND         DL,0x7f 
0CAA    80 F2 C0                  XOR         DL,0xc0 
0CAD    80 C2 40                  ADD         DL,0x40 
0CB0    80 FA 05                  CMP         DL,0x05 
0CB3    72 5F                     JB          L$151 
0CB5    76 60                     JBE         L$152 
0CB7    80 FA 11                  CMP         DL,0x11 
0CBA    74 5E                     JE          L$153 
0CBC    80 FA 0A                  CMP         DL,0x0a 
0CBF    74 5C                     JE          L$154 
0CC1    80 FA 06                  CMP         DL,0x06 
0CC4    74 5A                     JE          L$155 
0CC6    E9 1E 03                  JMP         L$177 
0CC9                          L$148:
0CC9    8D 5C 11                  LEA         BX,0x11[SI] 
0CCC    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
0CCF    30 E4                     XOR         AH,AH 
0CD1    8B 17                     MOV         DX,word ptr [BX] 
0CD3    85 D2                     TEST        DX,DX 
0CD5    75 04                     JNE         L$149 
0CD7    85 C0                     TEST        AX,AX 
0CD9    74 48                     JE          L$156 
0CDB                          L$149:
0CDB    FF 74 09                  PUSH        word ptr 0x9[SI] 
0CDE    FF 74 07                  PUSH        word ptr 0x7[SI] 
0CE1    FF 74 05                  PUSH        word ptr 0x5[SI] 
0CE4    FF 74 03                  PUSH        word ptr 0x3[SI] 
0CE7    8A 44 02                  MOV         AL,byte ptr 0x2[SI] 
0CEA    24 7F                     AND         AL,0x7f 
0CEC    34 C0                     XOR         AL,0xc0 
0CEE    04 40                     ADD         AL,0x40 
0CF0    98                        CBW         
0CF1    89 C3                     MOV         BX,AX 
0CF3    D1 E3                     SHL         BX,0x01 
0CF5    D1 E3                     SHL         BX,0x01 
0CF7    36 FF B7 02 00            PUSH        word ptr SS:char const far * far nodeTypeNames[]+0x2[BX] 
0CFC    36 FF B7 00 00            PUSH        word ptr SS:char const far * far nodeTypeNames[][BX] 
0D01    B8 00 00                  MOV         AX,Page_DATA2 
0D04    50                        PUSH        AX 
0D05    B8 74 02                  MOV         AX,offset L$227 
0D08                          L$150:
0D08    50                        PUSH        AX 
0D09    9A 00 00 00 00            CALL        printf_ 
0D0E    83 C4 10                  ADD         SP,0x0010 
0D11    E9 5E 00                  JMP         L$158 
0D14                          L$151:
0D14    E9 B9 02                  JMP         L$174 
0D17                          L$152:
0D17    E9 E7 01                  JMP         L$167 
0D1A                          L$153:
0D1A    E9 E2 00                  JMP         L$160 
0D1D                          L$154:
0D1D    E9 91 01                  JMP         L$163 
0D20                          L$155:
0D20    E9 08 01                  JMP         L$161 
0D23                          L$156:
0D23    8D 44 14                  LEA         AX,0x14[SI] 
0D26    BA D0 00                  MOV         DX,0x00d0 
0D29    52                        PUSH        DX 
0D2A    BB 88 02                  MOV         BX,offset L$228 
0D2D    B9 00 00                  MOV         CX,Page_DATA2 
0D30    8C DA                     MOV         DX,DS 
0D32    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
0D37    52                        PUSH        DX 
0D38    50                        PUSH        AX 
0D39    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0D3C    FF 74 09                  PUSH        word ptr 0x9[SI] 
0D3F    FF 74 07                  PUSH        word ptr 0x7[SI] 
0D42    FF 74 05                  PUSH        word ptr 0x5[SI] 
0D45    FF 74 03                  PUSH        word ptr 0x3[SI] 
0D48    8A 44 02                  MOV         AL,byte ptr 0x2[SI] 
0D4B    24 7F                     AND         AL,0x7f 
0D4D    34 C0                     XOR         AL,0xc0 
0D4F    04 40                     ADD         AL,0x40 
0D51    98                        CBW         
0D52    89 C3                     MOV         BX,AX 
0D54    D1 E3                     SHL         BX,0x01 
0D56    D1 E3                     SHL         BX,0x01 
0D58    36 FF B7 02 00            PUSH        word ptr SS:char const far * far nodeTypeNames[]+0x2[BX] 
0D5D    36 FF B7 00 00            PUSH        word ptr SS:char const far * far nodeTypeNames[][BX] 
0D62    B8 00 00                  MOV         AX,Page_DATA2 
0D65    50                        PUSH        AX 
0D66    B8 9B 02                  MOV         AX,offset L$229 
0D69                          L$157:
0D69    50                        PUSH        AX 
0D6A    9A 00 00 00 00            CALL        printf_ 
0D6F    83 C4 14                  ADD         SP,0x0014 
0D72                          L$158:
0D72    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0D75    8D 5C 11                  LEA         BX,0x11[SI] 
0D78    E9 B7 02                  JMP         L$179 
0D7B                          L$159:
0D7B    8D 5C 0B                  LEA         BX,0xb[SI] 
0D7E    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
0D81    30 E4                     XOR         AH,AH 
0D83    8B 17                     MOV         DX,word ptr [BX] 
0D85    05 14 00                  ADD         AX,0x0014 
0D88    BB D8 00                  MOV         BX,0x00d8 
0D8B    53                        PUSH        BX 
0D8C    BB B2 02                  MOV         BX,offset L$230 
0D8F    B9 00 00                  MOV         CX,Page_DATA2 
0D92    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
0D97    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0D9A    8B 4C 14                  MOV         CX,word ptr 0x14[SI] 
0D9D    01 C1                     ADD         CX,AX 
0D9F    8E DA                     MOV         DS,DX 
0DA1    8E 46 FC                  MOV         ES,word ptr -0x4[BP] 
0DA4    26 8B 5C 16               MOV         BX,word ptr ES:0x16[SI] 
0DA8    01 CB                     ADD         BX,CX 
0DAA    8A 07                     MOV         AL,byte ptr [BX] 
0DAC    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
0DAF    C6 07 00                  MOV         byte ptr [BX],0x00 
0DB2    52                        PUSH        DX 
0DB3    51                        PUSH        CX 
0DB4    06                        PUSH        ES 
0DB5    1F                        POP         DS 
0DB6    FF 74 09                  PUSH        word ptr 0x9[SI] 
0DB9    FF 74 07                  PUSH        word ptr 0x7[SI] 
0DBC    FF 74 05                  PUSH        word ptr 0x5[SI] 
0DBF    FF 74 03                  PUSH        word ptr 0x3[SI] 
0DC2    8A 44 02                  MOV         AL,byte ptr 0x2[SI] 
0DC5    24 7F                     AND         AL,0x7f 
0DC7    34 C0                     XOR         AL,0xc0 
0DC9    04 40                     ADD         AL,0x40 
0DCB    98                        CBW         
0DCC    89 C3                     MOV         BX,AX 
0DCE    D1 E3                     SHL         BX,0x01 
0DD0    D1 E3                     SHL         BX,0x01 
0DD2    36 FF B7 02 00            PUSH        word ptr SS:char const far * far nodeTypeNames[]+0x2[BX] 
0DD7    36 FF B7 00 00            PUSH        word ptr SS:char const far * far nodeTypeNames[][BX] 
0DDC    B8 00 00                  MOV         AX,Page_DATA2 
0DDF    50                        PUSH        AX 
0DE0    B8 C5 02                  MOV         AX,offset L$231 
0DE3    50                        PUSH        AX 
0DE4    9A 00 00 00 00            CALL        printf_ 
0DE9    83 C4 14                  ADD         SP,0x0014 
0DEC    8E DA                     MOV         DS,DX 
0DEE    8E 46 FC                  MOV         ES,word ptr -0x4[BP] 
0DF1    26 8B 5C 16               MOV         BX,word ptr ES:0x16[SI] 
0DF5    01 CB                     ADD         BX,CX 
0DF7    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
0DFA    88 07                     MOV         byte ptr [BX],AL 
0DFC    E9 73 FF                  JMP         L$158 
0DFF                          L$160:
0DFF    FF 74 16                  PUSH        word ptr 0x16[SI] 
0E02    FF 74 14                  PUSH        word ptr 0x14[SI] 
0E05    88 D0                     MOV         AL,DL 
0E07    98                        CBW         
0E08    89 C3                     MOV         BX,AX 
0E0A    D1 E3                     SHL         BX,0x01 
0E0C    D1 E3                     SHL         BX,0x01 
0E0E    36 FF B7 02 00            PUSH        word ptr SS:char const far * far nodeTypeNames[]+0x2[BX] 
0E13    36 FF B7 00 00            PUSH        word ptr SS:char const far * far nodeTypeNames[][BX] 
0E18    B8 00 00                  MOV         AX,Page_DATA2 
0E1B    50                        PUSH        AX 
0E1C    B8 DC 02                  MOV         AX,offset L$232 
0E1F    50                        PUSH        AX 
0E20    9A 00 00 00 00            CALL        printf_ 
0E25    83 C4 0C                  ADD         SP,0x000c 
0E28    E9 47 FF                  JMP         L$158 
0E2B                          L$161:
0E2B    8D 44 14                  LEA         AX,0x14[SI] 
0E2E    BA 0E 00                  MOV         DX,0x000e 
0E31    52                        PUSH        DX 
0E32    BB FE 02                  MOV         BX,offset L$234 
0E35    B9 00 00                  MOV         CX,Page_DATA2 
0E38    8C DA                     MOV         DX,DS 
0E3A    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
0E3F    52                        PUSH        DX 
0E40    50                        PUSH        AX 
0E41    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0E44    FF 74 09                  PUSH        word ptr 0x9[SI] 
0E47    FF 74 07                  PUSH        word ptr 0x7[SI] 
0E4A    FF 74 05                  PUSH        word ptr 0x5[SI] 
0E4D    FF 74 03                  PUSH        word ptr 0x3[SI] 
0E50    8A 44 02                  MOV         AL,byte ptr 0x2[SI] 
0E53    24 7F                     AND         AL,0x7f 
0E55    34 C0                     XOR         AL,0xc0 
0E57    04 40                     ADD         AL,0x40 
0E59    98                        CBW         
0E5A    89 C3                     MOV         BX,AX 
0E5C    D1 E3                     SHL         BX,0x01 
0E5E    D1 E3                     SHL         BX,0x01 
0E60    36 FF B7 02 00            PUSH        word ptr SS:char const far * far nodeTypeNames[]+0x2[BX] 
0E65    36 FF B7 00 00            PUSH        word ptr SS:char const far * far nodeTypeNames[][BX] 
0E6A    B8 00 00                  MOV         AX,Page_DATA2 
0E6D    50                        PUSH        AX 
0E6E    B8 E7 02                  MOV         AX,offset L$233 
0E71    E9 F5 FE                  JMP         L$157 
0E74                          L$162:
0E74    8A 44 14                  MOV         AL,byte ptr 0x14[SI] 
0E77    98                        CBW         
0E78    89 C3                     MOV         BX,AX 
0E7A    D1 E3                     SHL         BX,0x01 
0E7C    D1 E3                     SHL         BX,0x01 
0E7E    36 FF B7 02 00            PUSH        word ptr SS:char const far * far Page::void far DebugDumpNodeGraph( Node far *, int )::.0::sectionTypeNames[]+0x2[BX] 
0E83    36 FF B7 00 00            PUSH        word ptr SS:char const far * far Page::void far DebugDumpNodeGraph( Node far *, int )::.0::sectionTypeNames[][BX] 
0E88    FF 74 09                  PUSH        word ptr 0x9[SI] 
0E8B    FF 74 07                  PUSH        word ptr 0x7[SI] 
0E8E    FF 74 05                  PUSH        word ptr 0x5[SI] 
0E91    FF 74 03                  PUSH        word ptr 0x3[SI] 
0E94    88 D0                     MOV         AL,DL 
0E96    98                        CBW         
0E97    89 C3                     MOV         BX,AX 
0E99    D1 E3                     SHL         BX,0x01 
0E9B    D1 E3                     SHL         BX,0x01 
0E9D    36 FF B7 02 00            PUSH        word ptr SS:char const far * far nodeTypeNames[]+0x2[BX] 
0EA2    36 FF B7 00 00            PUSH        word ptr SS:char const far * far nodeTypeNames[][BX] 
0EA7    B8 00 00                  MOV         AX,Page_DATA2 
0EAA    50                        PUSH        AX 
0EAB    B8 19 03                  MOV         AX,offset L$235 
0EAE    E9 B8 FE                  JMP         L$157 
0EB1                          L$163:
0EB1    8B 54 14                  MOV         DX,word ptr 0x14[SI] 
0EB4    8B 44 16                  MOV         AX,word ptr 0x16[SI] 
0EB7    85 C0                     TEST        AX,AX 
0EB9    75 04                     JNE         L$164 
0EBB    85 D2                     TEST        DX,DX 
0EBD    74 07                     JE          L$165 
0EBF                          L$164:
0EBF    89 D0                     MOV         AX,DX 
0EC1    8B 54 16                  MOV         DX,word ptr 0x16[SI] 
0EC4    EB 06                     JMP         L$166 
0EC6                          L$165:
0EC6    B8 30 03                  MOV         AX,offset L$236 
0EC9    BA 00 00                  MOV         DX,Page_DATA2 
0ECC                          L$166:
0ECC    52                        PUSH        DX 
0ECD    50                        PUSH        AX 
0ECE    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0ED1    FF 74 09                  PUSH        word ptr 0x9[SI] 
0ED4    FF 74 07                  PUSH        word ptr 0x7[SI] 
0ED7    FF 74 05                  PUSH        word ptr 0x5[SI] 
0EDA    FF 74 03                  PUSH        word ptr 0x3[SI] 
0EDD    8A 44 02                  MOV         AL,byte ptr 0x2[SI] 
0EE0    24 7F                     AND         AL,0x7f 
0EE2    34 C0                     XOR         AL,0xc0 
0EE4    04 40                     ADD         AL,0x40 
0EE6    98                        CBW         
0EE7    89 C3                     MOV         BX,AX 
0EE9    D1 E3                     SHL         BX,0x01 
0EEB    D1 E3                     SHL         BX,0x01 
0EED    36 FF B7 02 00            PUSH        word ptr SS:char const far * far nodeTypeNames[]+0x2[BX] 
0EF2    36 FF B7 00 00            PUSH        word ptr SS:char const far * far nodeTypeNames[][BX] 
0EF7    B8 00 00                  MOV         AX,Page_DATA2 
0EFA    50                        PUSH        AX 
0EFB    B8 35 03                  MOV         AX,offset L$237 
0EFE    E9 68 FE                  JMP         L$157 
0F01                          L$167:
0F01    89 F3                     MOV         BX,SI 
0F03    8C D9                     MOV         CX,DS 
0F05    FF 74 09                  PUSH        word ptr 0x9[SI] 
0F08    FF 74 07                  PUSH        word ptr 0x7[SI] 
0F0B    FF 74 05                  PUSH        word ptr 0x5[SI] 
0F0E    FF 74 03                  PUSH        word ptr 0x3[SI] 
0F11    88 D0                     MOV         AL,DL 
0F13    98                        CBW         
0F14    89 C7                     MOV         DI,AX 
0F16    D1 E7                     SHL         DI,0x01 
0F18    D1 E7                     SHL         DI,0x01 
0F1A    36 FF B5 02 00            PUSH        word ptr SS:char const far * far nodeTypeNames[]+0x2[DI] 
0F1F    36 FF B5 00 00            PUSH        word ptr SS:char const far * far nodeTypeNames[][DI] 
0F24    B8 00 00                  MOV         AX,Page_DATA2 
0F27    50                        PUSH        AX 
0F28    B8 54 03                  MOV         AX,offset L$238 
0F2B    50                        PUSH        AX 
0F2C    9A 00 00 00 00            CALL        printf_ 
0F31    83 C4 10                  ADD         SP,0x0010 
0F34    8E D9                     MOV         DS,CX 
0F36    8A 44 15                  MOV         AL,byte ptr 0x15[SI] 
0F39    D0 E8                     SHR         AL,0x01 
0F3B    D0 E8                     SHR         AL,0x01 
0F3D    24 01                     AND         AL,0x01 
0F3F    75 14                     JNE         L$169 
0F41    EB 1D                     JMP         L$170 
0F43                          L$168:
0F43    B8 00 00                  MOV         AX,Page_DATA2 
0F46    50                        PUSH        AX 
0F47    B8 68 03                  MOV         AX,offset L$239 
0F4A    50                        PUSH        AX 
0F4B    9A 00 00 00 00            CALL        printf_ 
0F50    83 C4 04                  ADD         SP,0x0004 
0F53    EB 0B                     JMP         L$170 
0F55                          L$169:
0F55    8A 44 19                  MOV         AL,byte ptr 0x19[SI] 
0F58    34 80                     XOR         AL,0x80 
0F5A    04 80                     ADD         AL,0x80 
0F5C    3C 01                     CMP         AL,0x01 
0F5E    74 E3                     JE          L$168 
0F60                          L$170:
0F60    8E D9                     MOV         DS,CX 
0F62    80 7F 14 00               CMP         byte ptr 0x14[BX],0x00 
0F66    74 55                     JE          L$173 
0F68    8A 47 16                  MOV         AL,byte ptr 0x16[BX] 
0F6B    34 80                     XOR         AL,0x80 
0F6D    04 80                     ADD         AL,0x80 
0F6F    A8 01                     TEST        AL,0x01 
0F71    74 10                     JE          L$171 
0F73    B8 00 00                  MOV         AX,Page_DATA2 
0F76    50                        PUSH        AX 
0F77    B8 76 03                  MOV         AX,offset L$240 
0F7A    50                        PUSH        AX 
0F7B    9A 00 00 00 00            CALL        printf_ 
0F80    83 C4 04                  ADD         SP,0x0004 
0F83                          L$171:
0F83    8E D9                     MOV         DS,CX 
0F85    8A 47 16                  MOV         AL,byte ptr 0x16[BX] 
0F88    34 80                     XOR         AL,0x80 
0F8A    04 80                     ADD         AL,0x80 
0F8C    A8 02                     TEST        AL,0x02 
0F8E    74 10                     JE          L$172 
0F90    B8 00 00                  MOV         AX,Page_DATA2 
0F93    50                        PUSH        AX 
0F94    B8 7C 03                  MOV         AX,offset L$241 
0F97    50                        PUSH        AX 
0F98    9A 00 00 00 00            CALL        printf_ 
0F9D    83 C4 04                  ADD         SP,0x0004 
0FA0                          L$172:
0FA0    8E D9                     MOV         DS,CX 
0FA2    8A 47 16                  MOV         AL,byte ptr 0x16[BX] 
0FA5    34 80                     XOR         AL,0x80 
0FA7    04 80                     ADD         AL,0x80 
0FA9    A8 04                     TEST        AL,0x04 
0FAB    74 10                     JE          L$173 
0FAD    B8 00 00                  MOV         AX,Page_DATA2 
0FB0    50                        PUSH        AX 
0FB1    B8 84 03                  MOV         AX,offset L$242 
0FB4    50                        PUSH        AX 
0FB5    9A 00 00 00 00            CALL        printf_ 
0FBA    83 C4 04                  ADD         SP,0x0004 
0FBD                          L$173:
0FBD    B8 00 00                  MOV         AX,Page_DATA2 
0FC0    50                        PUSH        AX 
0FC1    B8 8F 03                  MOV         AX,offset L$243 
0FC4    50                        PUSH        AX 
0FC5    9A 00 00 00 00            CALL        printf_ 
0FCA    83 C4 04                  ADD         SP,0x0004 
0FCD    E9 A2 FD                  JMP         L$158 
0FD0                          L$174:
0FD0    80 FA 02                  CMP         DL,0x02 
0FD3    75 03                     JNE         L$175 
0FD5    E9 A3 FD                  JMP         L$159 
0FD8                          L$175:
0FD8    80 FA 01                  CMP         DL,0x01 
0FDB    75 03                     JNE         L$176 
0FDD    E9 E9 FC                  JMP         L$148 
0FE0                          L$176:
0FE0    84 D2                     TEST        DL,DL 
0FE2    75 03                     JNE         L$177 
0FE4    E9 8D FE                  JMP         L$162 
0FE7                          L$177:
0FE7    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0FEA    FF 74 09                  PUSH        word ptr 0x9[SI] 
0FED    FF 74 07                  PUSH        word ptr 0x7[SI] 
0FF0    FF 74 05                  PUSH        word ptr 0x5[SI] 
0FF3    FF 74 03                  PUSH        word ptr 0x3[SI] 
0FF6    8A 44 02                  MOV         AL,byte ptr 0x2[SI] 
0FF9    24 7F                     AND         AL,0x7f 
0FFB    34 C0                     XOR         AL,0xc0 
0FFD    04 40                     ADD         AL,0x40 
0FFF    98                        CBW         
1000    89 C3                     MOV         BX,AX 
1002    D1 E3                     SHL         BX,0x01 
1004    D1 E3                     SHL         BX,0x01 
1006    36 FF B7 02 00            PUSH        word ptr SS:char const far * far nodeTypeNames[]+0x2[BX] 
100B    36 FF B7 00 00            PUSH        word ptr SS:char const far * far nodeTypeNames[][BX] 
1010    B8 00 00                  MOV         AX,Page_DATA2 
1013    50                        PUSH        AX 
1014    B8 91 03                  MOV         AX,offset L$244 
1017    E9 EE FC                  JMP         L$150 
101A                          L$178:
101A    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
101D    40                        INC         AX 
101E    50                        PUSH        AX 
101F    89 FB                     MOV         BX,DI 
1021    89 F1                     MOV         CX,SI 
1023    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
1026    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
1029    0E                        PUSH        CS 
102A    E8 00 00                  CALL        void far Page::DebugDumpNodeGraph( Node far *, int ) 
102D    8E DE                     MOV         DS,SI 
102F    8D 5D 0E                  LEA         BX,0xe[DI] 
1032                          L$179:
1032    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
1035    30 E4                     XOR         AH,AH 
1037    8B 37                     MOV         SI,word ptr [BX] 
1039    89 C7                     MOV         DI,AX 
103B    85 F6                     TEST        SI,SI 
103D    75 DB                     JNE         L$178 
103F    85 FF                     TEST        DI,DI 
1041    75 D7                     JNE         L$178 
1043    89 EC                     MOV         SP,BP 
1045    5D                        POP         BP 
1046    5F                        POP         DI 
1047    5E                        POP         SI 
1048    CA 02 00                  RETF        0x0002 

Routine Size: 978 bytes,    Routine Base: Page_TEXT + 0C79

104B                          Node far * far Page::ProcessNextLoadTask( Node far *, LoadTask far & ):
104B    56                        PUSH        SI 
104C    57                        PUSH        DI 
104D    55                        PUSH        BP 
104E    89 E5                     MOV         BP,SP 
1050    50                        PUSH        AX 
1051    50                        PUSH        AX 
1052    50                        PUSH        AX 
1053    52                        PUSH        DX 
1054    53                        PUSH        BX 
1055    51                        PUSH        CX 
1056    89 D8                     MOV         AX,BX 
1058    89 CA                     MOV         DX,CX 
105A    EB 05                     JMP         L$181 
105C                          L$180:
105C    89 F0                     MOV         AX,SI 
105E    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
1061                          L$181:
1061    9A 00 00 00 00            CALL        Node far * far Node::GetNextInTree() 
1066    89 C6                     MOV         SI,AX 
1068    89 56 FE                  MOV         word ptr -0x2[BP],DX 
106B    83 7E FE 00               CMP         word ptr -0x2[BP],0x0000 
106F    75 04                     JNE         L$182 
1071    85 F6                     TEST        SI,SI 
1073    74 62                     JE          L$184 
1075                          L$182:
1075    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
1078    83 C3 42                  ADD         BX,0x0042 
107B    8B 4E F8                  MOV         CX,word ptr -0x8[BP] 
107E    89 F0                     MOV         AX,SI 
1080    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
1083    E8 00 00                  CALL        bool far IsSameHostImage( Node far *, char const far * ) 
1086    84 C0                     TEST        AL,AL 
1088    74 D2                     JE          L$180 
108A    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
108D    8A 44 02                  MOV         AL,byte ptr 0x2[SI] 
1090    24 7F                     AND         AL,0x7f 
1092    34 C0                     XOR         AL,0xc0 
1094    04 40                     ADD         AL,0x40 
1096    98                        CBW         
1097    89 C3                     MOV         BX,AX 
1099    D1 E3                     SHL         BX,0x01 
109B    D1 E3                     SHL         BX,0x01 
109D    36 C5 BF 00 00            LDS         DI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
10A2    8B 1D                     MOV         BX,word ptr [DI] 
10A4    89 5E FC                  MOV         word ptr -0x4[BP],BX 
10A7    8E 45 02                  MOV         ES,word ptr 0x2[DI] 
10AA    FF 76 0C                  PUSH        word ptr 0xc[BP] 
10AD    FF 76 0A                  PUSH        word ptr 0xa[BP] 
10B0    89 F3                     MOV         BX,SI 
10B2    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
10B5    89 F8                     MOV         AX,DI 
10B7    8C DA                     MOV         DX,DS 
10B9    8B 7E FC                  MOV         DI,word ptr -0x4[BP] 
10BC    26 FF 5D 20               CALL        dword ptr ES:0x20[DI] 
10C0    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
10C3    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
10C6    9A 00 00 00 00            CALL        bool far LoadTask::IsBusy() 
10CB    84 C0                     TEST        AL,AL 
10CD    74 8D                     JE          L$180 
10CF                          L$183:
10CF    89 F0                     MOV         AX,SI 
10D1    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
10D4    E9 8F 00                  JMP         L$191 
10D7                          L$184:
10D7    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
10DA    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
10DD    80 7F 40 00               CMP         byte ptr 0x40[BX],0x00 
10E1    74 0A                     JE          L$185 
10E3    8B 87 5A 02               MOV         AX,word ptr 0x25a[BX] 
10E7    8B 97 5C 02               MOV         DX,word ptr 0x25c[BX] 
10EB    EB 0D                     JMP         L$187 
10ED                          L$185:
10ED    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
10F0    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
10F3    EB 05                     JMP         L$187 
10F5                          L$186:
10F5    89 F0                     MOV         AX,SI 
10F7    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
10FA                          L$187:
10FA    9A 00 00 00 00            CALL        Node far * far Node::GetNextInTree() 
10FF    89 C6                     MOV         SI,AX 
1101    89 56 FE                  MOV         word ptr -0x2[BP],DX 
1104    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
1107    85 C0                     TEST        AX,AX 
1109    75 04                     JNE         L$188 
110B    85 F6                     TEST        SI,SI 
110D    74 53                     JE          L$190 
110F                          L$188:
110F    85 C0                     TEST        AX,AX 
1111    75 04                     JNE         L$189 
1113    85 F6                     TEST        SI,SI 
1115    74 DE                     JE          L$186 
1117                          L$189:
1117    8E D8                     MOV         DS,AX 
1119    8A 44 02                  MOV         AL,byte ptr 0x2[SI] 
111C    24 7F                     AND         AL,0x7f 
111E    34 C0                     XOR         AL,0xc0 
1120    04 40                     ADD         AL,0x40 
1122    3C 03                     CMP         AL,0x03 
1124    75 CF                     JNE         L$186 
1126    98                        CBW         
1127    89 C3                     MOV         BX,AX 
1129    D1 E3                     SHL         BX,0x01 
112B    D1 E3                     SHL         BX,0x01 
112D    36 C5 BF 00 00            LDS         DI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
1132    8B 1D                     MOV         BX,word ptr [DI] 
1134    89 5E FC                  MOV         word ptr -0x4[BP],BX 
1137    8E 45 02                  MOV         ES,word ptr 0x2[DI] 
113A    FF 76 0C                  PUSH        word ptr 0xc[BP] 
113D    FF 76 0A                  PUSH        word ptr 0xa[BP] 
1140    89 F3                     MOV         BX,SI 
1142    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
1145    89 F8                     MOV         AX,DI 
1147    8C DA                     MOV         DX,DS 
1149    8B 7E FC                  MOV         DI,word ptr -0x4[BP] 
114C    26 FF 5D 20               CALL        dword ptr ES:0x20[DI] 
1150    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
1153    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
1156    9A 00 00 00 00            CALL        bool far LoadTask::IsBusy() 
115B    84 C0                     TEST        AL,AL 
115D    74 96                     JE          L$186 
115F    E9 6D FF                  JMP         L$183 
1162                          L$190:
1162    31 C0                     XOR         AX,AX 
1164    31 D2                     XOR         DX,DX 
1166                          L$191:
1166    89 EC                     MOV         SP,BP 
1168    5D                        POP         BP 
1169    5F                        POP         DI 
116A    5E                        POP         SI 
116B    CA 04 00                  RETF        0x0004 

Routine Size: 291 bytes,    Routine Base: Page_TEXT + 104B

No disassembly errors

List of external references

SYMBOL
-------
bool far HostsMatch( char const far *, char const far * )
			09A9 
bool far IsSameHostImage( Node far *, char const far * )
			1084 
bool far LoadTask::IsBusy()
			10C7 1157 
char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[]
			02AA 0473 0650 093B 
char const far * far GetURLHostEnd( char const far * )
			0077 0085 
char const far * far GetURLHostStart( char const far * )
			0054 0065 
char const far * far nodeTypeNames[]
			0C44 0C49 0CFA 0CFF 0D5B 0D60 0DD5 0DDA 0E11 0E16 0E63 0E68 0EA0 0EA5 0EF0 0EF5 0F1D 0F22 1009 100E 
char const far * far Page::void far DebugDumpNodeGraph( Node far *, int )::.0::sectionTypeNames[]
			0E81 0E86 
char unsigned far URL::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::__onceonly[]
			0126 012E 
far Layout::Layout( Page far & )
			09C9 
GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result
			0134 0170 017A 0197 01BF 01D4 01FE 020D 022A 0251 028B 032C 033B 0345 0362 038A 039F 03C9 03D8 03F5 041C 0456 04E3 04F0 0509 0515 0522 0542 0567 057C 05A6 05B5 05D2 05F9 0633 07B4 07F9 0808 0812 082F 0854 0869 0891 08A0 08BD 08E4 091E 099C 
LinearAllocator far MemoryManager::pageAllocator
			0A6D 0A71 0A75 0A79 0A7D 0A91 0A95 0A99 0A9D 0AA3 0AA7 0AAB 0AAF 0AFE 
MemBlockAllocator far MemoryManager::pageBlockAllocator
			0AD2 
memmove_		0305 04CE 06AB 0995 
memset_			0BF7 
Node far * far Node::GetNextInTree()
			0C24 1062 10FB 
NodeHandler far * far Node::nodeHandlers[]
			10A0 1130 
printf_			0C54 0C6B 0C94 0D0A 0D6B 0DE5 0E21 0F2D 0F4C 0F7C 0F99 0FB6 0FC6 
SectionElement::Data far * far SectionElement::Construct( Allocator far &, SectionElement::Type )
			0B03 
strchr_			015A 04F5 06BB 06D3 06F4 0795 
strcpy_			0175 01AF 0246 026E 0331 0340 037A 0411 0439 04E8 051D 055A 05EE 0616 07FE 080D 0847 08D9 0901 
strlen_			02F4 04BD 050E 069A 0750 0984 
strrchr_		0733 
strstr_			000F 0143 019C 01C4 01D9 0256 027E 0318 0367 038F 03A4 0421 0449 0547 056C 0581 05FE 0626 0713 0782 0834 0859 086E 08E9 0911 
VideoDriver far * far Platform::video
			0A48 
void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned )
			0D33 0D93 0E3B 
void far AppInterface::SetTitle( char const far * )
			0BC5 
void far Layout::Reset()0B88 
void far MemBlockAllocator::Reset()
			0AD7 
void far MemoryDebugLog( char const far *, ... )
			0A09 0A64 0A88 0ABA 0ACA 0AE4 0AF4 0B20 0B46 0B6B 0B7B 0B95 0BA5 
void far Node::SetStyle( ElementStyle const far & )
			0B5E 
void far Page::DebugDumpNodeGraph( Node far *, int )
			0BEA 102B 

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 BYTE USE16 00000000 bytes

Segment: _DATA PARA USE16 00000070 bytes
0000                          char const far * far Page::void far DebugDumpNodeGraph( Node far *, int )::.0::sectionTypeNames[]:
0000    47 02 00 00                                     DD	L$219
0004    50 02 00 00                                     DD	L$220
0008    55 02 00 00                                     DD	L$221
000C    5A 02 00 00                                     DD	L$222
0010    5F 02 00 00                                     DD	L$223
0014    66 02 00 00                                     DD	L$224
0018    6C 02 00 00                                     DD	L$225
001C    00 00 00 00                                     ....
0020                          char const far * far nodeTypeNames[]:
0020    A5 03 00 00                                     DD	L$245
0024    AD 03 00 00                                     DD	L$246
0028    B2 03 00 00                                     DD	L$247
002C    BA 03 00 00                                     DD	L$248
0030    C0 03 00 00                                     DD	L$249
0034    C6 03 00 00                                     DD	L$250
0038    CC 03 00 00                                     DD	L$251
003C    D1 03 00 00                                     DD	L$252
0040    D7 03 00 00                                     DD	L$253
0044    DE 03 00 00                                     DD	L$254
0048    E8 03 00 00                                     DD	L$255
004C    ED 03 00 00                                     DD	L$256
0050    F7 03 00 00                                     DD	L$257
0054    01 04 00 00                                     DD	L$258
0058    07 04 00 00                                     DD	L$259
005C    10 04 00 00                                     DD	L$260
0060    1A 04 00 00                                     DD	L$261
0064    21 04 00 00                                     DD	L$262
0068    28 04 00 00                                     DD	L$263
006C    2D 04 00 00                                     DD	L$264

Segment: _BSS PARA USE16 00000001 bytes
0000                          char unsigned far URL::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::__onceonly[]:

BSS Size: 1 bytes

Segment: Page_DATA1 PARA USE16 00000000 bytes

Segment: Page_DATA2 BYTE USE16 00000436 bytes
0000                          L$192:
0000    3A 2F 2F 00                                     ://.
0004                          L$193:
0004    3A 2F 2F 00                                     ://.
0008                          L$194:
0008    2F 2E 2F 00                                     /./.
000C                          L$195:
000C    2F 2E 2E 2F 00                                  /../.
0011                          L$196:
0011    3A 2F 2F 00                                     ://.
0015                          L$197:
0015    2F 2E 2E 2F 00                                  /../.
001A                          L$198:
001A    2F 2E 2E 2F 00                                  /../.
001F                          L$199:
001F    2F 2F 00                                        //.
0022                          L$200:
0022    68 74 74 70 3A 00                               http:.
0028                          L$201:
0028    3A 2F 2F 00                                     ://.
002C                          L$202:
002C    3A 2F 2F 00                                     ://.
0030                          L$203:
0030    68 74 74 70 3A 2F 2F 00                         http://.
0038                          L$204:
0038    42 4F 4F 54 20 70 61 67 65 20 72 65 73 65 74 20 BOOT page reset 
0048    69 6E 74 65 72 6E 61 6C 73 20 62 65 67 69 6E 00 internals begin.
0058                          L$205:
0058    42 4F 4F 54 20 70 61 67 65 20 72 65 73 65 74 20 BOOT page reset 
0068    70 61 67 65 20 61 6C 6C 6F 63 61 74 6F 72 20 72 page allocator r
0078    65 73 65 74 20 62 65 67 69 6E 00                eset begin.
0083                          L$206:
0083    4C 49 4E 41 4C 4C 4F 43 20 72 65 73 65 74 20 63 LINALLOC reset c
0093    68 75 6E 6B 73 3D 25 6C 64 20 75 73 65 64 3D 25 hunks=%ld used=%
00A3    6C 64 20 6F 66 66 73 65 74 3D 25 75 00          ld offset=%u.
00B0                          L$207:
00B0    42 4F 4F 54 20 70 61 67 65 20 72 65 73 65 74 20 BOOT page reset 
00C0    70 61 67 65 20 61 6C 6C 6F 63 61 74 6F 72 20 72 page allocator r
00D0    65 73 65 74 20 64 6F 6E 65 00                   eset done.
00DA                          L$208:
00DA    42 4F 4F 54 20 70 61 67 65 20 72 65 73 65 74 20 BOOT page reset 
00EA    62 6C 6F 63 6B 20 61 6C 6C 6F 63 61 74 6F 72 20 block allocator 
00FA    72 65 73 65 74 20 62 65 67 69 6E 00             reset begin.
0106                          L$209:
0106    42 4F 4F 54 20 70 61 67 65 20 72 65 73 65 74 20 BOOT page reset 
0116    62 6C 6F 63 6B 20 61 6C 6C 6F 63 61 74 6F 72 20 block allocator 
0126    72 65 73 65 74 20 64 6F 6E 65 00                reset done.
0131                          L$210:
0131    42 4F 4F 54 20 70 61 67 65 20 72 65 73 65 74 20 BOOT page reset 
0141    72 6F 6F 74 20 63 6F 6E 73 74 72 75 63 74 20 62 root construct b
0151    65 67 69 6E 00                                  egin.
0156                          L$211:
0156    42 4F 4F 54 20 70 61 67 65 20 72 65 73 65 74 20 BOOT page reset 
0166    72 6F 6F 74 20 63 6F 6E 73 74 72 75 63 74 20 64 root construct d
0176    6F 6E 65 20 72 6F 6F 74 3D 25 70 00             one root=%p.
0182                          L$212:
0182    42 4F 4F 54 20 70 61 67 65 20 72 65 73 65 74 20 BOOT page reset 
0192    72 6F 6F 74 20 73 65 74 73 74 79 6C 65 20 62 65 root setstyle be
01A2    67 69 6E 00                                     gin.
01A6                          L$213:
01A6    42 4F 4F 54 20 70 61 67 65 20 72 65 73 65 74 20 BOOT page reset 
01B6    72 6F 6F 74 20 73 65 74 73 74 79 6C 65 20 64 6F root setstyle do
01C6    6E 65 00                                        ne.
01C9                          L$214:
01C9    42 4F 4F 54 20 70 61 67 65 20 72 65 73 65 74 20 BOOT page reset 
01D9    6C 61 79 6F 75 74 20 72 65 73 65 74 20 62 65 67 layout reset beg
01E9    69 6E 00                                        in.
01EC                          L$215:
01EC    42 4F 4F 54 20 70 61 67 65 20 72 65 73 65 74 20 BOOT page reset 
01FC    6C 61 79 6F 75 74 20 72 65 73 65 74 20 64 6F 6E layout reset don
020C    65 00                                           e.
020E                          L$216:
020E    42 4F 4F 54 20 70 61 67 65 20 72 65 73 65 74 20 BOOT page reset 
021E    69 6E 74 65 72 6E 61 6C 73 20 64 6F 6E 65 00    internals done.
022D                          L$217:
022D    25 73 20 3A 09 25 64 0A 00                      %s :.%d..
0236                          L$218:
0236    54 6F 74 61 6C 3A 20 25 64 20 6E 6F 64 65 73 0A Total: %d nodes.
0246    00                                              .
0247                          L$219:
0247    44 6F 63 75 6D 65 6E 74 00                      Document.
0250                          L$220:
0250    48 54 4D 4C 00                                  HTML.
0255                          L$221:
0255    48 65 61 64 00                                  Head.
025A                          L$222:
025A    42 6F 64 79 00                                  Body.
025F                          L$223:
025F    53 63 72 69 70 74 00                            Script.
0266                          L$224:
0266    53 74 79 6C 65 00                               Style.
026C                          L$225:
026C    54 69 74 6C 65 00                               Title.
0272                          L$226:
0272    20 00                                            .
0274                          L$227:
0274    3C 25 73 3E 20 5B 25 64 2C 25 64 3A 25 64 2C 25 <%s> [%d,%d:%d,%
0284    64 5D 0A 00                                     d]..
0288                          L$228:
0288    2E 2E 5C 2E 2E 5C 73 72 63 5C 50 61 67 65 2E 63 ..\..\src\Page.c
0298    70 70 00                                        pp.
029B                          L$229:
029B    3C 25 73 3E 20 5B 25 64 2C 25 64 3A 25 64 2C 25 <%s> [%d,%d:%d,%
02AB    64 5D 20 25 73 0A 00                            d] %s..
02B2                          L$230:
02B2    2E 2E 5C 2E 2E 5C 73 72 63 5C 50 61 67 65 2E 63 ..\..\src\Page.c
02C2    70 70 00                                        pp.
02C5                          L$231:
02C5    3C 25 73 3E 20 5B 25 64 2C 25 64 3A 25 64 2C 25 <%s> [%d,%d:%d,%
02D5    64 5D 20 25 73 0A 00                            d] %s..
02DC                          L$232:
02DC    3C 25 73 3E 20 5B 25 73 5D 0A 00                <%s> [%s]..
02E7                          L$233:
02E7    3C 25 73 3E 20 5B 25 64 2C 25 64 3A 25 64 2C 25 <%s> [%d,%d:%d,%
02F7    64 5D 20 25 73 0A 00                            d] %s..
02FE                          L$234:
02FE    2E 2E 5C 2E 2E 5C 73 72 63 5C 4E 6F 64 65 73 5C ..\..\src\Nodes\
030E    4C 69 6E 6B 4E 6F 64 65 2E 68 00                LinkNode.h.
0319                          L$235:
0319    3C 25 73 3E 20 5B 25 64 2C 25 64 3A 25 64 2C 25 <%s> [%d,%d:%d,%
0329    64 5D 20 25 73 0A 00                            d] %s..
0330                          L$236:
0330    4E 4F 4E 45 00                                  NONE.
0335                          L$237:
0335    3C 25 73 3E 20 5B 25 64 2C 25 64 3A 25 64 2C 25 <%s> [%d,%d:%d,%
0345    64 5D 20 61 63 74 69 6F 6E 3A 20 25 73 0A 00    d] action: %s..
0354                          L$238:
0354    3C 25 73 3E 20 5B 25 64 2C 25 64 3A 25 64 2C 25 <%s> [%d,%d:%d,%
0364    64 5D 20 00                                     d] .
0368                          L$239:
0368    61 6C 69 67 6E 20 63 65 6E 74 65 72 20 00       align center .
0376                          L$240:
0376    62 6F 6C 64 20 00                               bold .
037C                          L$241:
037C    69 74 61 6C 69 63 20 00                         italic .
0384                          L$242:
0384    75 6E 64 65 72 6C 69 6E 65 20 00                underline .
038F                          L$243:
038F    0A 00                                           ..
0391                          L$244:
0391    3C 25 73 3E 20 5B 25 64 2C 25 64 3A 25 64 2C 25 <%s> [%d,%d:%d,%
03A1    64 5D 0A 00                                     d]..
03A5                          L$245:
03A5    53 65 63 74 69 6F 6E 00                         Section.
03AD                          L$246:
03AD    54 65 78 74 00                                  Text.
03B2                          L$247:
03B2    53 75 62 54 65 78 74 00                         SubText.
03BA                          L$248:
03BA    49 6D 61 67 65 00                               Image.
03C0                          L$249:
03C0    42 72 65 61 6B 00                               Break.
03C6                          L$250:
03C6    53 74 79 6C 65 00                               Style.
03CC                          L$251:
03CC    4C 69 6E 6B 00                                  Link.
03D1                          L$252:
03D1    42 6C 6F 63 6B 00                               Block.
03D7                          L$253:
03D7    42 75 74 74 6F 6E 00                            Button.
03DE                          L$254:
03DE    54 65 78 74 46 69 65 6C 64 00                   TextField.
03E8                          L$255:
03E8    46 6F 72 6D 00                                  Form.
03ED                          L$256:
03ED    53 74 61 74 75 73 42 61 72 00                   StatusBar.
03F7                          L$257:
03F7    53 63 72 6F 6C 6C 42 61 72 00                   ScrollBar.
0401                          L$258:
0401    54 61 62 6C 65 00                               Table.
0407                          L$259:
0407    54 61 62 6C 65 52 6F 77 00                      TableRow.
0410                          L$260:
0410    54 61 62 6C 65 43 65 6C 6C 00                   TableCell.
041A                          L$261:
041A    53 65 6C 65 63 74 00                            Select.
0421                          L$262:
0421    4F 70 74 69 6F 6E 00                            Option.
0428                          L$263:
0428    4C 69 73 74 00                                  List.
042D                          L$264:
042D    4C 69 73 74 49 74 65 6D 00                      ListItem.

File contains no line numbers.
Comdat: far MemBlockHandle::MemBlockHandle( MemBlockHandle const far & ) SEGMENT ANY 'Page_TEXT' 00000018 bytes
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
Comdat: far MemBlockHandle::__fdhid::__fdhid( MemBlockHandle::__fdhid const far & ) SEGMENT ANY 'Page_TEXT' 00000010 bytes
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

Comdat: char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] SEGMENT ANY 'DGROUP:_DATA' 00000006 bytes
0000                          char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[]:
0000    61 6D 70 3B 00 00                               amp;..

File contains no line numbers.
Comdat: Stack<Coord far >::Entry far * far Allocator::Alloc<Stack<Coord far >::Entry far >() SEGMENT ANY 'Page_TEXT' 0000002F bytes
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
0012    75 04                     JNE         L$265 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$266 
0018                          L$265:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$267 
0026                          L$266:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$267:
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
Comdat: Stack<LayoutParams far >::Entry far * far Allocator::Alloc<Stack<LayoutParams far >::Entry far >() SEGMENT ANY 'Page_TEXT' 0000002F bytes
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
0012    75 04                     JNE         L$268 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$269 
0018                          L$268:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$270 
0026                          L$269:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$270:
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
far Page::Page( App far & )
			Page_TEXT		000009B5
Node far * far Page::ProcessNextLoadTask( Node far *, LoadTask far & )
			Page_TEXT		0000104B
void far Page::DebugDumpNodeGraph( Node far *, int )
			Page_TEXT		00000C79
void far Page::DebugDumpNodeGraph()
			Page_TEXT		00000BCB
void far Page::Reset()	Page_TEXT		000009ED
void far Page::SetTitle( char const far * )
			Page_TEXT		00000BB4
