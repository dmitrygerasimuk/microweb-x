Module: F:\DOS\MICROWEB\dev\src\App.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: App_TEXT BYTE USE16 00003855 bytes
0000                          void far FormatByteCount( char far *, int, long ):
0000    51                        PUSH        CX 
0001    56                        PUSH        SI 
0002    57                        PUSH        DI 
0003    55                        PUSH        BP 
0004    89 E5                     MOV         BP,SP 
0006    50                        PUSH        AX 
0007    89 D7                     MOV         DI,DX 
0009    89 DE                     MOV         SI,BX 
000B    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
000E    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
0011    85 D2                     TEST        DX,DX 
0013    7C 07                     JL          L$1 
0015    75 12                     JNE         L$2 
0017    3D E8 03                  CMP         AX,0x03e8 
001A    73 0D                     JAE         L$2 
001C                          L$1:
001C    52                        PUSH        DX 
001D    50                        PUSH        AX 
001E    B8 00 00                  MOV         AX,App_DATA2 
0021    50                        PUSH        AX 
0022    B8 00 00                  MOV         AX,offset L$433 
0025    50                        PUSH        AX 
0026    53                        PUSH        BX 
0027    EB 39                     JMP         L$5 
0029                          L$2:
0029    83 FA 0F                  CMP         DX,0x000f 
002C    7C 07                     JL          L$3 
002E    75 1C                     JNE         L$4 
0030    3D 40 42                  CMP         AX,0x4240 
0033    73 17                     JAE         L$4 
0035                          L$3:
0035    BB E8 03                  MOV         BX,0x03e8 
0038    31 C9                     XOR         CX,CX 
003A    9A 00 00 00 00            CALL        __I4D 
003F    52                        PUSH        DX 
0040    50                        PUSH        AX 
0041    B8 00 00                  MOV         AX,App_DATA2 
0044    50                        PUSH        AX 
0045    B8 06 00                  MOV         AX,offset L$434 
0048    50                        PUSH        AX 
0049    56                        PUSH        SI 
004A    EB 16                     JMP         L$5 
004C                          L$4:
004C    BB 40 42                  MOV         BX,0x4240 
004F    B9 0F 00                  MOV         CX,0x000f 
0052    9A 00 00 00 00            CALL        __I4D 
0057    52                        PUSH        DX 
0058    50                        PUSH        AX 
0059    B8 00 00                  MOV         AX,App_DATA2 
005C    50                        PUSH        AX 
005D    B8 0D 00                  MOV         AX,offset L$435 
0060    50                        PUSH        AX 
0061    56                        PUSH        SI 
0062                          L$5:
0062    57                        PUSH        DI 
0063    FF 76 FE                  PUSH        word ptr -0x2[BP] 
0066    9A 00 00 00 00            CALL        snprintf_ 
006B    83 C4 0E                  ADD         SP,0x000e 
006E    89 EC                     MOV         SP,BP 
0070    5D                        POP         BP 
0071    5F                        POP         DI 
0072    5E                        POP         SI 
0073    59                        POP         CX 
0074    C2 04 00                  RET         0x0004 
0077                          void far FormatLoadProgress( char far *, int, char const far *, LoadTask far & ):
0077    51                        PUSH        CX 
0078    56                        PUSH        SI 
0079    57                        PUSH        DI 
007A    55                        PUSH        BP 
007B    89 E5                     MOV         BP,SP 
007D    83 EC 24                  SUB         SP,0x0024 
0080    89 C7                     MOV         DI,AX 
0082    89 D6                     MOV         SI,DX 
0084    89 5E FC                  MOV         word ptr -0x4[BP],BX 
0087    8B 5E 0E                  MOV         BX,word ptr 0xe[BP] 
008A    89 D8                     MOV         AX,BX 
008C    8B 56 10                  MOV         DX,word ptr 0x10[BP] 
008F    0E                        PUSH        CS 
0090    E8 00 00                  CALL        long far LoadTask::GetContentSize() 
0093    89 46 FE                  MOV         word ptr -0x2[BP],AX 
0096    89 D1                     MOV         CX,DX 
0098    89 D8                     MOV         AX,BX 
009A    8B 56 10                  MOV         DX,word ptr 0x10[BP] 
009D    0E                        PUSH        CS 
009E    E8 00 00                  CALL        long far LoadTask::GetBytesDownloaded() 
00A1    52                        PUSH        DX 
00A2    50                        PUSH        AX 
00A3    BB 10 00                  MOV         BX,0x0010 
00A6    8C D2                     MOV         DX,SS 
00A8    8D 46 EC                  LEA         AX,-0x14[BP] 
00AB    E8 00 00                  CALL        void far FormatByteCount( char far *, int, long ) 
00AE    85 C9                     TEST        CX,CX 
00B0    7F 08                     JG          L$6 
00B2    75 3C                     JNE         L$7 
00B4    83 7E FE 00               CMP         word ptr -0x2[BP],0x0000 
00B8    76 36                     JBE         L$7 
00BA                          L$6:
00BA    51                        PUSH        CX 
00BB    FF 76 FE                  PUSH        word ptr -0x2[BP] 
00BE    BB 10 00                  MOV         BX,0x0010 
00C1    8C D2                     MOV         DX,SS 
00C3    8D 46 DC                  LEA         AX,-0x24[BP] 
00C6    E8 00 00                  CALL        void far FormatByteCount( char far *, int, long ) 
00C9    8D 56 DC                  LEA         DX,-0x24[BP] 
00CC    16                        PUSH        SS 
00CD    52                        PUSH        DX 
00CE    8D 56 EC                  LEA         DX,-0x14[BP] 
00D1    16                        PUSH        SS 
00D2    52                        PUSH        DX 
00D3    FF 76 0C                  PUSH        word ptr 0xc[BP] 
00D6    FF 76 0A                  PUSH        word ptr 0xa[BP] 
00D9    B8 00 00                  MOV         AX,App_DATA2 
00DC    50                        PUSH        AX 
00DD    B8 14 00                  MOV         AX,offset L$436 
00E0    50                        PUSH        AX 
00E1    FF 76 FC                  PUSH        word ptr -0x4[BP] 
00E4    56                        PUSH        SI 
00E5    57                        PUSH        DI 
00E6    9A 00 00 00 00            CALL        snprintf_ 
00EB    83 C4 16                  ADD         SP,0x0016 
00EE    EB 20                     JMP         L$8 
00F0                          L$7:
00F0    8D 56 EC                  LEA         DX,-0x14[BP] 
00F3    16                        PUSH        SS 
00F4    52                        PUSH        DX 
00F5    FF 76 0C                  PUSH        word ptr 0xc[BP] 
00F8    FF 76 0A                  PUSH        word ptr 0xa[BP] 
00FB    B8 00 00                  MOV         AX,App_DATA2 
00FE    50                        PUSH        AX 
00FF    B8 1D 00                  MOV         AX,offset L$437 
0102    50                        PUSH        AX 
0103    FF 76 FC                  PUSH        word ptr -0x4[BP] 
0106    56                        PUSH        SI 
0107    57                        PUSH        DI 
0108    9A 00 00 00 00            CALL        snprintf_ 
010D    83 C4 12                  ADD         SP,0x0012 
0110                          L$8:
0110    89 EC                     MOV         SP,BP 
0112    5D                        POP         BP 
0113    5F                        POP         DI 
0114    5E                        POP         SI 
0115    59                        POP         CX 
0116    C2 08 00                  RET         0x0008 
0119                          long far CalculateTransferSpeedKbps( long, long unsigned ):
0119    56                        PUSH        SI 
011A    57                        PUSH        DI 
011B    89 DF                     MOV         DI,BX 
011D    89 CE                     MOV         SI,CX 
011F    89 CB                     MOV         BX,CX 
0121    09 FB                     OR          BX,DI 
0123    85 DB                     TEST        BX,BX 
0125    77 07                     JA          L$9 
0127    31 C0                     XOR         AX,AX 
0129    31 D2                     XOR         DX,DX 
012B    5F                        POP         DI 
012C    5E                        POP         SI 
012D    C3                        RET         
012E                          L$9:
012E    BB 00 04                  MOV         BX,0x0400 
0131    31 C9                     XOR         CX,CX 
0133    9A 00 00 00 00            CALL        __I4D 
0138    BB E8 03                  MOV         BX,0x03e8 
013B    31 C9                     XOR         CX,CX 
013D    9A 00 00 00 00            CALL        __I4M 
0142    89 FB                     MOV         BX,DI 
0144    89 F1                     MOV         CX,SI 
0146    9A 00 00 00 00            CALL        __I4D 
014B    5F                        POP         DI 
014C    5E                        POP         SI 
014D    C3                        RET         
014E                          void far FormatDownloadProgress( char far *, int, LoadTask far &, long unsigned, long unsigned ):
014E    51                        PUSH        CX 
014F    56                        PUSH        SI 
0150    57                        PUSH        DI 
0151    55                        PUSH        BP 
0152    89 E5                     MOV         BP,SP 
0154    83 EC 32                  SUB         SP,0x0032 
0157    89 C7                     MOV         DI,AX 
0159    89 56 FE                  MOV         word ptr -0x2[BP],DX 
015C    89 DE                     MOV         SI,BX 
015E    FF 76 0C                  PUSH        word ptr 0xc[BP] 
0161    FF 76 0A                  PUSH        word ptr 0xa[BP] 
0164    B8 00 00                  MOV         AX,App_DATA2 
0167    50                        PUSH        AX 
0168    B8 23 00                  MOV         AX,offset L$438 
016B    50                        PUSH        AX 
016C    BB 30 00                  MOV         BX,0x0030 
016F    8C D2                     MOV         DX,SS 
0171    8D 46 CE                  LEA         AX,-0x32[BP] 
0174    E8 00 00                  CALL        void far FormatLoadProgress( char far *, int, char const far *, LoadTask far & ) 
0177    8B 46 10                  MOV         AX,word ptr 0x10[BP] 
017A    0B 46 0E                  OR          AX,word ptr 0xe[BP] 
017D    74 0E                     JE          L$10 
017F    8B 5E 12                  MOV         BX,word ptr 0x12[BP] 
0182    2B 5E 0E                  SUB         BX,word ptr 0xe[BP] 
0185    8B 4E 14                  MOV         CX,word ptr 0x14[BP] 
0188    1B 4E 10                  SBB         CX,word ptr 0x10[BP] 
018B    EB 04                     JMP         L$11 
018D                          L$10:
018D    31 DB                     XOR         BX,BX 
018F    31 C9                     XOR         CX,CX 
0191                          L$11:
0191    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
0194    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
0197    0E                        PUSH        CS 
0198    E8 00 00                  CALL        long far LoadTask::GetBytesDownloaded() 
019B    E8 00 00                  CALL        long far CalculateTransferSpeedKbps( long, long unsigned ) 
019E    85 D2                     TEST        DX,DX 
01A0    7F 06                     JG          L$12 
01A2    75 22                     JNE         L$13 
01A4    85 C0                     TEST        AX,AX 
01A6    76 1E                     JBE         L$13 
01A8                          L$12:
01A8    52                        PUSH        DX 
01A9    50                        PUSH        AX 
01AA    8D 56 CE                  LEA         DX,-0x32[BP] 
01AD    16                        PUSH        SS 
01AE    52                        PUSH        DX 
01AF    B8 00 00                  MOV         AX,App_DATA2 
01B2    50                        PUSH        AX 
01B3    B8 2F 00                  MOV         AX,offset L$439 
01B6    50                        PUSH        AX 
01B7    56                        PUSH        SI 
01B8    FF 76 FE                  PUSH        word ptr -0x2[BP] 
01BB    57                        PUSH        DI 
01BC    9A 00 00 00 00            CALL        snprintf_ 
01C1    83 C4 12                  ADD         SP,0x0012 
01C4    EB 1A                     JMP         L$14 
01C6                          L$13:
01C6    8D 56 CE                  LEA         DX,-0x32[BP] 
01C9    16                        PUSH        SS 
01CA    52                        PUSH        DX 
01CB    B8 00 00                  MOV         AX,App_DATA2 
01CE    50                        PUSH        AX 
01CF    B8 3D 00                  MOV         AX,offset L$440 
01D2    50                        PUSH        AX 
01D3    56                        PUSH        SI 
01D4    FF 76 FE                  PUSH        word ptr -0x2[BP] 
01D7    57                        PUSH        DI 
01D8    9A 00 00 00 00            CALL        snprintf_ 
01DD    83 C4 0E                  ADD         SP,0x000e 
01E0                          L$14:
01E0    89 EC                     MOV         SP,BP 
01E2    5D                        POP         BP 
01E3    5F                        POP         DI 
01E4    5E                        POP         SI 
01E5    59                        POP         CX 
01E6    C2 0C 00                  RET         0x000c 
01E9                          void far FormatDownloadResult( char far *, int, long, long unsigned ):
01E9    51                        PUSH        CX 
01EA    56                        PUSH        SI 
01EB    57                        PUSH        DI 
01EC    55                        PUSH        BP 
01ED    89 E5                     MOV         BP,SP 
01EF    83 EC 14                  SUB         SP,0x0014 
01F2    50                        PUSH        AX 
01F3    52                        PUSH        DX 
01F4    53                        PUSH        BX 
01F5    FF 76 0C                  PUSH        word ptr 0xc[BP] 
01F8    FF 76 0A                  PUSH        word ptr 0xa[BP] 
01FB    BB 10 00                  MOV         BX,0x0010 
01FE    8C D2                     MOV         DX,SS 
0200    8D 46 EC                  LEA         AX,-0x14[BP] 
0203    E8 00 00                  CALL        void far FormatByteCount( char far *, int, long ) 
0206    8B 46 10                  MOV         AX,word ptr 0x10[BP] 
0209    0B 46 0E                  OR          AX,word ptr 0xe[BP] 
020C    85 C0                     TEST        AX,AX 
020E    77 0B                     JA          L$15 
0210    B8 01 00                  MOV         AX,0x0001 
0213    89 46 0E                  MOV         word ptr 0xe[BP],AX 
0216    30 C0                     XOR         AL,AL 
0218    89 46 10                  MOV         word ptr 0x10[BP],AX 
021B                          L$15:
021B    8B 46 0E                  MOV         AX,word ptr 0xe[BP] 
021E    8B 56 10                  MOV         DX,word ptr 0x10[BP] 
0221    BB E8 03                  MOV         BX,0x03e8 
0224    31 C9                     XOR         CX,CX 
0226    9A 00 00 00 00            CALL        __I4M 
022B    BB E8 03                  MOV         BX,0x03e8 
022E    31 C9                     XOR         CX,CX 
0230    9A 00 00 00 00            CALL        __I4D 
0235    89 C7                     MOV         DI,AX 
0237    89 D6                     MOV         SI,DX 
0239    85 D2                     TEST        DX,DX 
023B    7C 06                     JL          L$16 
023D    75 09                     JNE         L$17 
023F    85 C0                     TEST        AX,AX 
0241    77 05                     JA          L$17 
0243                          L$16:
0243    BF 01 00                  MOV         DI,0x0001 
0246    31 D6                     XOR         SI,DX 
0248                          L$17:
0248    89 F8                     MOV         AX,DI 
024A    89 F2                     MOV         DX,SI 
024C    BB E8 03                  MOV         BX,0x03e8 
024F    31 C9                     XOR         CX,CX 
0251    9A 00 00 00 00            CALL        __I4D 
0256    89 46 FC                  MOV         word ptr -0x4[BP],AX 
0259    89 56 FE                  MOV         word ptr -0x2[BP],DX 
025C    89 F8                     MOV         AX,DI 
025E    89 F2                     MOV         DX,SI 
0260    BB E8 03                  MOV         BX,0x03e8 
0263    31 C9                     XOR         CX,CX 
0265    9A 00 00 00 00            CALL        __I4D 
026A    89 D8                     MOV         AX,BX 
026C    89 CA                     MOV         DX,CX 
026E    BB 64 00                  MOV         BX,0x0064 
0271    31 C9                     XOR         CX,CX 
0273    9A 00 00 00 00            CALL        __I4D 
0278    89 C6                     MOV         SI,AX 
027A    89 D7                     MOV         DI,DX 
027C    8B 5E 0E                  MOV         BX,word ptr 0xe[BP] 
027F    8B 4E 10                  MOV         CX,word ptr 0x10[BP] 
0282    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
0285    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
0288    E8 00 00                  CALL        long far CalculateTransferSpeedKbps( long, long unsigned ) 
028B    52                        PUSH        DX 
028C    50                        PUSH        AX 
028D    57                        PUSH        DI 
028E    56                        PUSH        SI 
028F    FF 76 FE                  PUSH        word ptr -0x2[BP] 
0292    FF 76 FC                  PUSH        word ptr -0x4[BP] 
0295    8D 56 EC                  LEA         DX,-0x14[BP] 
0298    16                        PUSH        SS 
0299    52                        PUSH        DX 
029A    B8 00 00                  MOV         AX,App_DATA2 
029D    50                        PUSH        AX 
029E    B8 40 00                  MOV         AX,offset L$441 
02A1    50                        PUSH        AX 
02A2    FF 76 E6                  PUSH        word ptr -0x1a[BP] 
02A5    FF 76 E8                  PUSH        word ptr -0x18[BP] 
02A8    FF 76 EA                  PUSH        word ptr -0x16[BP] 
02AB    9A 00 00 00 00            CALL        snprintf_ 
02B0    83 C4 1A                  ADD         SP,0x001a 
02B3    E9 5A FE                  JMP         L$8 
02B6                          int unsigned far ParseLinearAllocatorChunkSize( char const far * ):
02B6                          long unsigned far ParseByteSize( char const far * ):
02B6    53                        PUSH        BX 
02B7    51                        PUSH        CX 
02B8    56                        PUSH        SI 
02B9    57                        PUSH        DI 
02BA    55                        PUSH        BP 
02BB    89 E5                     MOV         BP,SP 
02BD    50                        PUSH        AX 
02BE    50                        PUSH        AX 
02BF    89 C6                     MOV         SI,AX 
02C1    89 D7                     MOV         DI,DX 
02C3    85 D2                     TEST        DX,DX 
02C5    75 04                     JNE         L$18 
02C7    85 C0                     TEST        AX,AX 
02C9    74 07                     JE          L$19 
02CB                          L$18:
02CB    8E DA                     MOV         DS,DX 
02CD    80 3C 00                  CMP         byte ptr [SI],0x00 
02D0    75 06                     JNE         L$20 
02D2                          L$19:
02D2    31 C0                     XOR         AX,AX 
02D4    31 D2                     XOR         DX,DX 
02D6    EB 49                     JMP         L$25 
02D8                          L$20:
02D8    31 C0                     XOR         AX,AX 
02DA    89 46 FC                  MOV         word ptr -0x4[BP],AX 
02DD    89 46 FE                  MOV         word ptr -0x2[BP],AX 
02E0    B8 0A 00                  MOV         AX,0x000a 
02E3    50                        PUSH        AX 
02E4    8C D1                     MOV         CX,SS 
02E6    8D 5E FC                  LEA         BX,-0x4[BP] 
02E9    89 F0                     MOV         AX,SI 
02EB    9A 00 00 00 00            CALL        strtoul_ 
02F0    89 D3                     MOV         BX,DX 
02F2    09 C3                     OR          BX,AX 
02F4    74 DC                     JE          L$19 
02F6    83 7E FE 00               CMP         word ptr -0x2[BP],0x0000 
02FA    75 06                     JNE         L$21 
02FC    83 7E FC 00               CMP         word ptr -0x4[BP],0x0000 
0300    74 0D                     JE          L$22 
0302                          L$21:
0302    C5 76 FC                  LDS         SI,dword ptr -0x4[BP] 
0305    80 3C 6B                  CMP         byte ptr [SI],0x6b 
0308    74 0E                     JE          L$23 
030A    80 3C 4B                  CMP         byte ptr [SI],0x4b 
030D    74 09                     JE          L$23 
030F                          L$22:
030F    85 D2                     TEST        DX,DX 
0311    75 0E                     JNE         L$25 
0313    3D 40 00                  CMP         AX,0x0040 
0316    77 09                     JA          L$25 
0318                          L$23:
0318    B9 0A 00                  MOV         CX,0x000a 
031B                          L$24:
031B    D1 E0                     SHL         AX,0x01 
031D    D1 D2                     RCL         DX,0x01 
031F    E2 FA                     LOOP        L$24 
0321                          L$25:
0321    89 EC                     MOV         SP,BP 
0323    5D                        POP         BP 
0324    5F                        POP         DI 
0325                          L$26:
0325    5E                        POP         SI 
0326    59                        POP         CX 
0327    5B                        POP         BX 
0328    C3                        RET         
0329                          bool far IsCommandLineArg( char const far *, char const far * ):
0329    56                        PUSH        SI 
032A    89 C6                     MOV         SI,AX 
032C    85 D2                     TEST        DX,DX 
032E    75 04                     JNE         L$27 
0330    85 C0                     TEST        AX,AX 
0332    74 31                     JE          L$33 
0334                          L$27:
0334    85 C9                     TEST        CX,CX 
0336    75 04                     JNE         L$28 
0338    85 DB                     TEST        BX,BX 
033A    74 29                     JE          L$33 
033C                          L$28:
033C    8E DA                     MOV         DS,DX 
033E    8A 04                     MOV         AL,byte ptr [SI] 
0340    3C 2D                     CMP         AL,0x2d 
0342    74 04                     JE          L$29 
0344    3C 2F                     CMP         AL,0x2f 
0346    75 01                     JNE         L$30 
0348                          L$29:
0348    46                        INC         SI 
0349                          L$30:
0349    8E D9                     MOV         DS,CX 
034B    8A 07                     MOV         AL,byte ptr [BX] 
034D    3C 2D                     CMP         AL,0x2d 
034F    74 04                     JE          L$31 
0351    3C 2F                     CMP         AL,0x2f 
0353    75 01                     JNE         L$32 
0355                          L$31:
0355    43                        INC         BX 
0356                          L$32:
0356    89 F0                     MOV         AX,SI 
0358    9A 00 00 00 00            CALL        stricmp_ 
035D    85 C0                     TEST        AX,AX 
035F    75 04                     JNE         L$33 
0361    B0 01                     MOV         AL,0x01 
0363    5E                        POP         SI 
0364    C3                        RET         
0365                          L$33:
0365    30 C0                     XOR         AL,AL 
0367    5E                        POP         SI 
0368    C3                        RET         
0369                          void far NetworkStatsReset():
0369    53                        PUSH        BX 
036A    51                        PUSH        CX 
036B    52                        PUSH        DX 
036C    BB 70 00                  MOV         BX,offset L$442 
036F    B9 00 00                  MOV         CX,App_DATA2 
0372    B8 72 00                  MOV         AX,offset L$443 
0375    89 CA                     MOV         DX,CX 
0377    9A 00 00 00 00            CALL        fopen_ 
037C    89 D1                     MOV         CX,DX 
037E    89 C2                     MOV         DX,AX 
0380    89 CB                     MOV         BX,CX 
0382    85 C9                     TEST        CX,CX 
0384    75 1C                     JNE         L$34 
0386    85 C0                     TEST        AX,AX 
0388    75 18                     JNE         L$34 
038A    BB 7E 00                  MOV         BX,offset L$444 
038D    B9 00 00                  MOV         CX,App_DATA2 
0390    B8 80 00                  MOV         AX,offset L$445 
0393    89 CA                     MOV         DX,CX 
0395    9A 00 00 00 00            CALL        fopen_ 
039A    89 C3                     MOV         BX,AX 
039C    89 D0                     MOV         AX,DX 
039E    89 DA                     MOV         DX,BX 
03A0    89 C3                     MOV         BX,AX 
03A2                          L$34:
03A2    85 DB                     TEST        BX,BX 
03A4    75 04                     JNE         L$35 
03A6    85 D2                     TEST        DX,DX 
03A8    74 1B                     JE          L$36 
03AA                          L$35:
03AA    B8 00 00                  MOV         AX,App_DATA2 
03AD    50                        PUSH        AX 
03AE    B8 8F 00                  MOV         AX,offset L$446 
03B1    50                        PUSH        AX 
03B2    53                        PUSH        BX 
03B3    52                        PUSH        DX 
03B4    9A 00 00 00 00            CALL        fprintf_ 
03B9    83 C4 08                  ADD         SP,0x0008 
03BC    89 D0                     MOV         AX,DX 
03BE    89 DA                     MOV         DX,BX 
03C0    9A 00 00 00 00            CALL        fclose_ 
03C5                          L$36:
03C5    5A                        POP         DX 
03C6    59                        POP         CX 
03C7    5B                        POP         BX 
03C8    C3                        RET         
03C9                          void far NetworkStatsVLog( char const far *, char far * far * ):
03C9    56                        PUSH        SI 
03CA    57                        PUSH        DI 
03CB    55                        PUSH        BP 
03CC    89 E5                     MOV         BP,SP 
03CE    50                        PUSH        AX 
03CF    52                        PUSH        DX 
03D0    53                        PUSH        BX 
03D1    51                        PUSH        CX 
03D2    BB A0 00                  MOV         BX,offset L$447 
03D5    B9 00 00                  MOV         CX,App_DATA2 
03D8    B8 A2 00                  MOV         AX,offset L$448 
03DB    89 CA                     MOV         DX,CX 
03DD    9A 00 00 00 00            CALL        fopen_ 
03E2    89 C7                     MOV         DI,AX 
03E4    89 D6                     MOV         SI,DX 
03E6    85 D2                     TEST        DX,DX 
03E8    75 18                     JNE         L$37 
03EA    85 C0                     TEST        AX,AX 
03EC    75 14                     JNE         L$37 
03EE    BB AE 00                  MOV         BX,offset L$449 
03F1    B9 00 00                  MOV         CX,App_DATA2 
03F4    B8 B0 00                  MOV         AX,offset L$450 
03F7    89 CA                     MOV         DX,CX 
03F9    9A 00 00 00 00            CALL        fopen_ 
03FE    89 C7                     MOV         DI,AX 
0400    89 D6                     MOV         SI,DX 
0402                          L$37:
0402    85 F6                     TEST        SI,SI 
0404    75 04                     JNE         L$38 
0406    85 FF                     TEST        DI,DI 
0408    74 30                     JE          L$39 
040A                          L$38:
040A    FF 76 F8                  PUSH        word ptr -0x8[BP] 
040D    FF 76 FA                  PUSH        word ptr -0x6[BP] 
0410    8B 5E FE                  MOV         BX,word ptr -0x2[BP] 
0413    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
0416    89 F8                     MOV         AX,DI 
0418    89 F2                     MOV         DX,SI 
041A    9A 00 00 00 00            CALL        vfprintf_ 
041F    B8 00 00                  MOV         AX,App_DATA2 
0422    50                        PUSH        AX 
0423    B8 BF 00                  MOV         AX,offset L$451 
0426    50                        PUSH        AX 
0427    56                        PUSH        SI 
0428    57                        PUSH        DI 
0429    9A 00 00 00 00            CALL        fprintf_ 
042E    83 C4 08                  ADD         SP,0x0008 
0431    89 F8                     MOV         AX,DI 
0433    89 F2                     MOV         DX,SI 
0435    9A 00 00 00 00            CALL        fclose_ 
043A                          L$39:
043A    89 EC                     MOV         SP,BP 
043C    5D                        POP         BP 
043D    5F                        POP         DI 
043E    5E                        POP         SI 
043F    C3                        RET         

Routine Size: 1088 bytes,    Routine Base: App_TEXT + 0000

0440                          void far App::LogNetworkStats( char const far *, ... ):
0440    53                        PUSH        BX 
0441    51                        PUSH        CX 
0442    52                        PUSH        DX 
0443    55                        PUSH        BP 
0444    89 E5                     MOV         BP,SP 
0446    50                        PUSH        AX 
0447    50                        PUSH        AX 
0448    8D 5E 10                  LEA         BX,0x10[BP] 
044B    89 5E FC                  MOV         word ptr -0x4[BP],BX 
044E    8C 56 FE                  MOV         word ptr -0x2[BP],SS 
0451    8C D1                     MOV         CX,SS 
0453    8D 5E FC                  LEA         BX,-0x4[BP] 
0456    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
0459    8B 56 0E                  MOV         DX,word ptr 0xe[BP] 
045C    E8 00 00                  CALL        void far NetworkStatsVLog( char const far *, char far * far * ) 
045F    31 C0                     XOR         AX,AX 
0461    89 46 FC                  MOV         word ptr -0x4[BP],AX 
0464    89 46 FE                  MOV         word ptr -0x2[BP],AX 
0467    89 EC                     MOV         SP,BP 
0469    5D                        POP         BP 
046A    5A                        POP         DX 
046B    59                        POP         CX 
046C    5B                        POP         BX 
046D    CB                        RETF        
046E                          void far NetworkStatsLog( char const far *, ... ):
046E    53                        PUSH        BX 
046F    51                        PUSH        CX 
0470    52                        PUSH        DX 
0471    55                        PUSH        BP 
0472    89 E5                     MOV         BP,SP 
0474    50                        PUSH        AX 
0475    50                        PUSH        AX 
0476    8D 5E 0E                  LEA         BX,0xe[BP] 
0479    89 5E FC                  MOV         word ptr -0x4[BP],BX 
047C    8C 56 FE                  MOV         word ptr -0x2[BP],SS 
047F    8C D1                     MOV         CX,SS 
0481    8D 5E FC                  LEA         BX,-0x4[BP] 
0484    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
0487    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
048A    E8 00 00                  CALL        void far NetworkStatsVLog( char const far *, char far * far * ) 
048D    31 C0                     XOR         AX,AX 
048F    89 46 FC                  MOV         word ptr -0x4[BP],AX 
0492    89 46 FE                  MOV         word ptr -0x2[BP],AX 
0495    89 EC                     MOV         SP,BP 
0497    5D                        POP         BP 
0498    E9 2A FF                  JMP         L$36 
049B                          char const far * far NetworkStatsTaskName( LoadTask far * ):
049B    53                        PUSH        BX 
049C    51                        PUSH        CX 
049D    56                        PUSH        SI 
049E    36 8B 0E 00 00            MOV         CX,word ptr SS:App far * far App::app 
04A3    36 8B 1E 02 00            MOV         BX,word ptr SS:App far * far App::app+0x2 
04A8    89 CE                     MOV         SI,CX 
04AA    81 C6 E0 1F               ADD         SI,0x1fe0 
04AE    39 DA                     CMP         DX,BX 
04B0    75 09                     JNE         L$40 
04B2    39 F0                     CMP         AX,SI 
04B4    75 05                     JNE         L$40 
04B6    B8 C1 00                  MOV         AX,offset L$452 
04B9    EB 14                     JMP         L$42 
04BB                          L$40:
04BB    81 C1 F8 21               ADD         CX,0x21f8 
04BF    39 DA                     CMP         DX,BX 
04C1    75 09                     JNE         L$41 
04C3    39 C8                     CMP         AX,CX 
04C5    75 05                     JNE         L$41 
04C7    B8 C6 00                  MOV         AX,offset L$453 
04CA    EB 03                     JMP         L$42 
04CC                          L$41:
04CC    B8 CE 00                  MOV         AX,offset L$454 
04CF                          L$42:
04CF    BA 00 00                  MOV         DX,App_DATA2 
04D2    E9 50 FE                  JMP         L$26 
04D5                          void far PumpNetwork():
04D5    53                        PUSH        BX 
04D6    52                        PUSH        DX 
04D7    56                        PUSH        SI 
04D8    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
04DC    24 01                     AND         AL,0x01 
04DE    75 27                     JNE         L$44 
04E0    36 C5 1E 00 00            LDS         BX,dword ptr SS:App far * far App::app 
04E5    80 BF 12 24 00            CMP         byte ptr 0x2412[BX],0x00 
04EA    75 1B                     JNE         L$44 
04EC    36 8B 1E 00 00            MOV         BX,word ptr SS:NetworkDriver far * far Platform::network 
04F1    36 8B 16 02 00            MOV         DX,word ptr SS:NetworkDriver far * far Platform::network+0x2 
04F6    85 D2                     TEST        DX,DX 
04F8    75 04                     JNE         L$43 
04FA    85 DB                     TEST        BX,BX 
04FC    74 09                     JE          L$44 
04FE                          L$43:
04FE    8E DA                     MOV         DS,DX 
0500    C5 37                     LDS         SI,dword ptr [BX] 
0502    89 D8                     MOV         AX,BX 
0504    FF 5C 08                  CALL        dword ptr 0x8[SI] 
0507                          L$44:
0507    5E                        POP         SI 
0508    5A                        POP         DX 
0509    5B                        POP         BX 
050A    C3                        RET         

Routine Size: 203 bytes,    Routine Base: App_TEXT + 0440

050B                          far App::App():
050B    53                        PUSH        BX 
050C    51                        PUSH        CX 
050D    56                        PUSH        SI 
050E    57                        PUSH        DI 
050F    55                        PUSH        BP 
0510    89 E5                     MOV         BP,SP 
0512    50                        PUSH        AX 
0513    50                        PUSH        AX 
0514    89 C6                     MOV         SI,AX 
0516    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0519    89 C3                     MOV         BX,AX 
051B    89 D1                     MOV         CX,DX 
051D    9A 00 00 00 00            CALL        far Page::Page( App far & ) 
0522    89 C6                     MOV         SI,AX 
0524    81 C6 E0 02               ADD         SI,0x02e0 
0528    89 C3                     MOV         BX,AX 
052A    89 D1                     MOV         CX,DX 
052C    89 F0                     MOV         AX,SI 
052E    9A 00 00 00 00            CALL        far PageRenderer::PageRenderer( App far & ) 
0533    89 C3                     MOV         BX,AX 
0535    81 EB E0 02               SUB         BX,0x02e0 
0539    05 10 10                  ADD         AX,0x1010 
053C    89 D1                     MOV         CX,DX 
053E    9A 00 00 00 00            CALL        far HTMLParser::HTMLParser( Page far & ) 
0543    89 C3                     MOV         BX,AX 
0545    81 EB F0 12               SUB         BX,0x12f0 
0549    05 32 0A                  ADD         AX,0x0a32 
054C    89 D1                     MOV         CX,DX 
054E    9A 00 00 00 00            CALL        far AppInterface::AppInterface( App far & ) 
0553    89 D7                     MOV         DI,DX 
0555    8E DA                     MOV         DS,DX 
0557    89 C6                     MOV         SI,AX 
0559    81 C6 BE 02               ADD         SI,0x02be 
055D    C6 04 00                  MOV         byte ptr [SI],0x00 
0560    C6 84 00 02 00            MOV         byte ptr 0x200[SI],0x00 
0565    C7 84 02 02 00 00         MOV         word ptr 0x202[SI],0x0000 
056B    C7 84 04 02 00 00         MOV         word ptr 0x204[SI],0x0000 
0571    C7 84 06 02 00 00         MOV         word ptr 0x206[SI],0x0000 
0577    C7 84 08 02 00 00         MOV         word ptr 0x208[SI],0x0000 
057D    C7 84 0A 02 00 00         MOV         word ptr 0x20a[SI],0x0000 
0583    C7 84 0C 02 00 00         MOV         word ptr 0x20c[SI],0x0000 
0589    C7 84 0E 02 00 00         MOV         word ptr 0x20e[SI],0x0000 
058F    C7 84 10 02 00 00         MOV         word ptr 0x210[SI],0x0000 
0595    C7 84 12 02 00 00         MOV         word ptr 0x212[SI],0x0000 
059B    C7 84 14 02 00 00         MOV         word ptr 0x214[SI],0x0000 
05A1    C6 84 16 02 00            MOV         byte ptr 0x216[SI],0x00 
05A6    81 C6 18 02               ADD         SI,0x0218 
05AA    C6 04 00                  MOV         byte ptr [SI],0x00 
05AD    C6 84 00 02 00            MOV         byte ptr 0x200[SI],0x00 
05B2    C7 84 02 02 00 00         MOV         word ptr 0x202[SI],0x0000 
05B8    C7 84 04 02 00 00         MOV         word ptr 0x204[SI],0x0000 
05BE    C7 84 06 02 00 00         MOV         word ptr 0x206[SI],0x0000 
05C4    C7 84 08 02 00 00         MOV         word ptr 0x208[SI],0x0000 
05CA    C7 84 0A 02 00 00         MOV         word ptr 0x20a[SI],0x0000 
05D0    C7 84 0C 02 00 00         MOV         word ptr 0x20c[SI],0x0000 
05D6    C7 84 0E 02 00 00         MOV         word ptr 0x20e[SI],0x0000 
05DC    C7 84 10 02 00 00         MOV         word ptr 0x210[SI],0x0000 
05E2    C7 84 12 02 00 00         MOV         word ptr 0x212[SI],0x0000 
05E8    C7 84 14 02 00 00         MOV         word ptr 0x214[SI],0x0000 
05EE    C6 84 16 02 00            MOV         byte ptr 0x216[SI],0x00 
05F3    89 56 FE                  MOV         word ptr -0x2[BP],DX 
05F6    81 EE F8 21               SUB         SI,0x21f8 
05FA    36 89 36 00 00            MOV         word ptr SS:App far * far App::app,SI 
05FF    36 89 16 02 00            MOV         word ptr SS:App far * far App::app+0x2,DX 
0604    C7 84 10 24 00 00         MOV         word ptr 0x2410[SI],0x0000 
060A    C6 84 12 24 00            MOV         byte ptr 0x2412[SI],0x00 
060F    C7 84 14 24 00 00         MOV         word ptr 0x2414[SI],0x0000 
0615    C7 84 16 24 00 00         MOV         word ptr 0x2416[SI],0x0000 
061B    C6 84 18 24 00            MOV         byte ptr 0x2418[SI],0x00 
0620    C7 84 1E 26 00 00         MOV         word ptr 0x261e[SI],0x0000 
0626    C7 84 20 26 00 00         MOV         word ptr 0x2620[SI],0x0000 
062C    C7 84 22 26 00 00         MOV         word ptr 0x2622[SI],0x0000 
0632    C7 84 24 26 00 00         MOV         word ptr 0x2624[SI],0x0000 
0638    C7 84 26 26 00 00         MOV         word ptr 0x2626[SI],0x0000 
063E    C7 84 28 26 00 00         MOV         word ptr 0x2628[SI],0x0000 
0644    C7 84 2A 26 00 00         MOV         word ptr 0x262a[SI],0x0000 
064A    C7 84 2C 26 00 00         MOV         word ptr 0x262c[SI],0x0000 
0650    C7 84 2E 26 00 00         MOV         word ptr 0x262e[SI],0x0000 
0656    C7 84 30 26 00 00         MOV         word ptr 0x2630[SI],0x0000 
065C    C7 84 32 26 00 00         MOV         word ptr 0x2632[SI],0x0000 
0662    C7 84 34 26 00 00         MOV         word ptr 0x2634[SI],0x0000 
0668    C7 84 36 26 00 00         MOV         word ptr 0x2636[SI],0x0000 
066E    C7 84 38 26 00 00         MOV         word ptr 0x2638[SI],0x0000 
0674    C7 84 3A 26 FF FF         MOV         word ptr 0x263a[SI],0xffff 
067A    C7 84 3C 26 FF FF         MOV         word ptr 0x263c[SI],0xffff 
0680    C6 84 3E 26 00            MOV         byte ptr 0x263e[SI],0x00 
0685    C6 84 6E 26 00            MOV         byte ptr 0x266e[SI],0x00 
068A    C7 84 9E 26 FF FF         MOV         word ptr 0x269e[SI],0xffff 
0690    C7 84 A0 26 FF FF         MOV         word ptr 0x26a0[SI],0xffff 
0696    C7 84 A2 26 FF FF         MOV         word ptr 0x26a2[SI],0xffff 
069C    C7 84 A4 26 FF FF         MOV         word ptr 0x26a4[SI],0xffff 
06A2    C7 84 A6 26 00 00         MOV         word ptr 0x26a6[SI],0x0000 
06A8    C7 84 A8 26 00 00         MOV         word ptr 0x26a8[SI],0x0000 
06AE    C7 84 AA 26 00 00         MOV         word ptr 0x26aa[SI],0x0000 
06B4    C7 84 AC 26 00 00         MOV         word ptr 0x26ac[SI],0x0000 
06BA    C7 84 AE 26 00 00         MOV         word ptr 0x26ae[SI],0x0000 
06C0    C7 84 B0 26 00 00         MOV         word ptr 0x26b0[SI],0x0000 
06C6    8D 84 19 24               LEA         AX,0x2419[SI] 
06CA    89 46 FC                  MOV         word ptr -0x4[BP],AX 
06CD    B9 00 02                  MOV         CX,0x0200 
06D0    31 DB                     XOR         BX,BX 
06D2    9A 00 00 00 00            CALL        memset_ 
06D7    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
06DA    8E DF                     MOV         DS,DI 
06DC    89 84 1A 26               MOV         word ptr 0x261a[SI],AX 
06E0    89 BC 1C 26               MOV         word ptr 0x261c[SI],DI 
06E4    89 F0                     MOV         AX,SI 
06E6    89 FA                     MOV         DX,DI 
06E8                          L$45:
06E8    89 EC                     MOV         SP,BP 
06EA                          L$46:
06EA    5D                        POP         BP 
06EB                          L$47:
06EB    5F                        POP         DI 
06EC                          L$48:
06EC    5E                        POP         SI 
06ED    59                        POP         CX 
06EE    5B                        POP         BX 
06EF    CB                        RETF        

Routine Size: 485 bytes,    Routine Base: App_TEXT + 050B

06F0                          far App::~App():
06F0    36 C7 06 00 00 00 00      MOV         word ptr SS:App far * far App::app,0x0000 
06F7    36 C7 06 02 00 00 00      MOV         word ptr SS:App far * far App::app+0x2,0x0000 
06FE    CB                        RETF        

Routine Size: 15 bytes,    Routine Base: App_TEXT + 06F0

06FF                          void far App::ResetPage():
06FF    53                        PUSH        BX 
0700    51                        PUSH        CX 
0701    56                        PUSH        SI 
0702    89 C1                     MOV         CX,AX 
0704    89 D3                     MOV         BX,DX 
0706    9A 00 00 00 00            CALL        StylePool far & far StylePool::Get() 
070B    89 C6                     MOV         SI,AX 
070D    8E DA                     MOV         DS,DX 
070F    8B 44 1A                  MOV         AX,word ptr 0x1a[SI] 
0712    89 44 18                  MOV         word ptr 0x18[SI],AX 
0715    89 C8                     MOV         AX,CX 
0717    89 DA                     MOV         DX,BX 
0719    9A 00 00 00 00            CALL        void far Page::Reset() 
071E    89 C8                     MOV         AX,CX 
0720    05 F0 12                  ADD         AX,0x12f0 
0723    89 DA                     MOV         DX,BX 
0725    9A 00 00 00 00            CALL        void far HTMLParser::Reset() 
072A    89 CE                     MOV         SI,CX 
072C    81 C6 E0 02               ADD         SI,0x02e0 
0730    89 F0                     MOV         AX,SI 
0732    89 DA                     MOV         DX,BX 
0734    9A 00 00 00 00            CALL        void far PageRenderer::Reset() 
0739    89 C8                     MOV         AX,CX 
073B    05 22 1D                  ADD         AX,0x1d22 
073E    89 DA                     MOV         DX,BX 
0740    9A 00 00 00 00            CALL        void far AppInterface::Reset() 
0745    89 F0                     MOV         AX,SI 
0747    89 DA                     MOV         DX,BX 
0749    9A 00 00 00 00            CALL        void far PageRenderer::RefreshAll() 
074E    EB 9C                     JMP         L$48 

Routine Size: 81 bytes,    Routine Base: App_TEXT + 06FF

0750                          void far App::Run( int, char far * far * ):
0750    51                        PUSH        CX 
0751    56                        PUSH        SI 
0752    57                        PUSH        DI 
0753    55                        PUSH        BP 
0754    89 E5                     MOV         BP,SP 
0756    81 EC CE 02               SUB         SP,0x02ce 
075A    83 ED 7C                  SUB         BP,0x007c 
075D    89 C6                     MOV         SI,AX 
075F    89 56 78                  MOV         word ptr 0x78[BP],DX 
0762    89 5E 68                  MOV         word ptr 0x68[BP],BX 
0765    8E DA                     MOV         DS,DX 
0767    C6 84 18 24 01            MOV         byte ptr 0x2418[SI],0x01 
076C    31 C0                     XOR         AX,AX 
076E    89 46 70                  MOV         word ptr 0x70[BP],AX 
0771    89 46 72                  MOV         word ptr 0x72[BP],AX 
0774    36 80 0E 00 00 31         OR          byte ptr SS:AppConfig far App::config,0x31 
077A    36 80 26 00 00 35         AND         byte ptr SS:AppConfig far App::config,0x35 
0780    36 80 26 01 00 F0         AND         byte ptr SS:AppConfig far App::config+0x1,0xf0 
0786    36 80 0E 01 00 08         OR          byte ptr SS:AppConfig far App::config+0x1,0x08 
078C    36 A3 04 00               MOV         word ptr SS:AppConfig far App::config+0x4,AX 
0790    36 A3 06 00               MOV         word ptr SS:AppConfig far App::config+0x6,AX 
0794    36 C7 06 02 00 00 40      MOV         word ptr SS:AppConfig far App::config+0x2,0x4000 
079B    83 FB 01                  CMP         BX,0x0001 
079E    7E 08                     JLE         L$49 
07A0    C7 46 4E 01 00            MOV         word ptr 0x4e[BP],0x0001 
07A5    E9 53 04                  JMP         L$80 
07A8                          L$49:
07A8    B1 06                     MOV         CL,0x06 
07AA    36 A0 00 00               MOV         AL,byte ptr SS:AppConfig far App::config 
07AE    D2 E8                     SHR         AL,CL 
07B0    24 01                     AND         AL,0x01 
07B2    74 02                     JE          L$50 
07B4    B0 01                     MOV         AL,0x01 
07B6                          L$50:
07B6    30 E4                     XOR         AH,AH 
07B8    9A 00 00 00 00            CALL        void far MemoryDebugLogSetEnabled( bool ) 
07BD    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
07C1    D0 E8                     SHR         AL,0x01 
07C3    D0 E8                     SHR         AL,0x01 
07C5    24 01                     AND         AL,0x01 
07C7    75 03                     JNE         L$51 
07C9    E9 9C 00                  JMP         L$52 
07CC                          L$51:
07CC    E8 00 00                  CALL        void far NetworkStatsReset() 
07CF    31 C0                     XOR         AX,AX 
07D1    50                        PUSH        AX 
07D2    B8 E8 03                  MOV         AX,0x03e8 
07D5    50                        PUSH        AX 
07D6    36 FF 36 06 00            PUSH        word ptr SS:AppConfig far App::config+0x6 
07DB    36 FF 36 04 00            PUSH        word ptr SS:AppConfig far App::config+0x4 
07E0    88 E1                     MOV         CL,AH 
07E2    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
07E6    D2 E8                     SHR         AL,CL 
07E8    24 01                     AND         AL,0x01 
07EA    30 E4                     XOR         AH,AH 
07EC    50                        PUSH        AX 
07ED    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
07F1    D0 E8                     SHR         AL,0x01 
07F3    24 01                     AND         AL,0x01 
07F5    50                        PUSH        AX 
07F6    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
07FA    24 01                     AND         AL,0x01 
07FC    50                        PUSH        AX 
07FD    B8 00 00                  MOV         AX,App_DATA2 
0800    50                        PUSH        AX 
0801    B8 BF 01                  MOV         AX,offset L$481 
0804    50                        PUSH        AX 
0805    E8 00 00                  CALL        void far NetworkStatsLog( char const far *, ... ) 
0808    83 C4 12                  ADD         SP,0x0012 
080B    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
080E    C7 84 3A 26 FF FF         MOV         word ptr 0x263a[SI],0xffff 
0814    C7 84 3C 26 FF FF         MOV         word ptr 0x263c[SI],0xffff 
081A    C6 84 3E 26 00            MOV         byte ptr 0x263e[SI],0x00 
081F    C6 84 6E 26 00            MOV         byte ptr 0x266e[SI],0x00 
0824    C7 84 9E 26 FF FF         MOV         word ptr 0x269e[SI],0xffff 
082A    C7 84 A0 26 FF FF         MOV         word ptr 0x26a0[SI],0xffff 
0830    C7 84 A2 26 FF FF         MOV         word ptr 0x26a2[SI],0xffff 
0836    C7 84 A4 26 FF FF         MOV         word ptr 0x26a4[SI],0xffff 
083C    9A 00 00 00 00            CALL        clock_ 
0841    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
0844    89 84 A6 26               MOV         word ptr 0x26a6[SI],AX 
0848    89 94 A8 26               MOV         word ptr 0x26a8[SI],DX 
084C    8B 84 A6 26               MOV         AX,word ptr 0x26a6[SI] 
0850    89 84 AA 26               MOV         word ptr 0x26aa[SI],AX 
0854    89 94 AC 26               MOV         word ptr 0x26ac[SI],DX 
0858    8B 84 A6 26               MOV         AX,word ptr 0x26a6[SI] 
085C    8B 94 A8 26               MOV         DX,word ptr 0x26a8[SI] 
0860    89 84 AE 26               MOV         word ptr 0x26ae[SI],AX 
0864    89 94 B0 26               MOV         word ptr 0x26b0[SI],DX 
0868                          L$52:
0868    36 FF 36 06 00            PUSH        word ptr SS:AppConfig far App::config+0x6 
086D    36 FF 36 04 00            PUSH        word ptr SS:AppConfig far App::config+0x4 
0872    B1 03                     MOV         CL,0x03 
0874    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
0878    D2 E8                     SHR         AL,CL 
087A    24 01                     AND         AL,0x01 
087C    30 E4                     XOR         AH,AH 
087E    50                        PUSH        AX 
087F    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
0883    D0 E8                     SHR         AL,0x01 
0885    D0 E8                     SHR         AL,0x01 
0887    24 01                     AND         AL,0x01 
0889    50                        PUSH        AX 
088A    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
088E    D0 E8                     SHR         AL,0x01 
0890    24 01                     AND         AL,0x01 
0892    50                        PUSH        AX 
0893    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
0897    24 01                     AND         AL,0x01 
0899    50                        PUSH        AX 
089A    36 A0 00 00               MOV         AL,byte ptr SS:AppConfig far App::config 
089E    D2 E8                     SHR         AL,CL 
08A0    24 01                     AND         AL,0x01 
08A2    50                        PUSH        AX 
08A3    B1 05                     MOV         CL,0x05 
08A5    36 A0 00 00               MOV         AL,byte ptr SS:AppConfig far App::config 
08A9    D2 E8                     SHR         AL,CL 
08AB    24 01                     AND         AL,0x01 
08AD    50                        PUSH        AX 
08AE    B1 04                     MOV         CL,0x04 
08B0    36 A0 00 00               MOV         AL,byte ptr SS:AppConfig far App::config 
08B4    D2 E8                     SHR         AL,CL 
08B6    24 01                     AND         AL,0x01 
08B8    50                        PUSH        AX 
08B9    36 A0 00 00               MOV         AL,byte ptr SS:AppConfig far App::config 
08BD    24 01                     AND         AL,0x01 
08BF    50                        PUSH        AX 
08C0    B8 00 00                  MOV         AX,App_DATA2 
08C3    50                        PUSH        AX 
08C4    B8 0A 02                  MOV         AX,offset L$482 
08C7    50                        PUSH        AX 
08C8    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
08CD    83 C4 18                  ADD         SP,0x0018 
08D0    36 8B 16 02 00            MOV         DX,word ptr SS:AppConfig far App::config+0x2 
08D5    89 D0                     MOV         AX,DX 
08D7    81 FA 00 04               CMP         DX,0x0400 
08DB    73 59                     JAE         L$55 
08DD    B8 00 04                  MOV         AX,0x0400 
08E0    E9 86 03                  JMP         L$84 
08E3                          L$53:
08E3    8E 5E 74                  MOV         DS,word ptr 0x74[BP] 
08E6    C5 1D                     LDS         BX,dword ptr [DI] 
08E8    8A 07                     MOV         AL,byte ptr [BX] 
08EA    3C 2D                     CMP         AL,0x2d 
08EC    74 18                     JE          L$54 
08EE    3C 2F                     CMP         AL,0x2f 
08F0    74 14                     JE          L$54 
08F2    83 7E 72 00               CMP         word ptr 0x72[BP],0x0000 
08F6    75 5C                     JNE         L$57 
08F8    83 7E 70 00               CMP         word ptr 0x70[BP],0x0000 
08FC    75 56                     JNE         L$57 
08FE    89 5E 70                  MOV         word ptr 0x70[BP],BX 
0901    8C 5E 72                  MOV         word ptr 0x72[BP],DS 
0904    EB 4E                     JMP         L$57 
0906                          L$54:
0906    8B 46 4E                  MOV         AX,word ptr 0x4e[BP] 
0909    D1 E0                     SHL         AX,0x01 
090B    D1 E0                     SHL         AX,0x01 
090D    8B 96 8A 00               MOV         DX,word ptr 0x8a[BP] 
0911    89 56 76                  MOV         word ptr 0x76[BP],DX 
0914    8B BE 88 00               MOV         DI,word ptr 0x88[BP] 
0918    01 C7                     ADD         DI,AX 
091A    8E DA                     MOV         DS,DX 
091C    8B 05                     MOV         AX,word ptr [DI] 
091E    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0921    BB F2 00                  MOV         BX,offset L$458 
0924    B9 00 00                  MOV         CX,App_DATA2 
0927    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
092A    84 C0                     TEST        AL,AL 
092C    74 0B                     JE          L$56 
092E    36 80 26 00 00 FE         AND         byte ptr SS:AppConfig far App::config,0xfe 
0934    EB 1E                     JMP         L$57 
0936                          L$55:
0936    E9 27 03                  JMP         L$83 
0939                          L$56:
0939    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
093C    8B 05                     MOV         AX,word ptr [DI] 
093E    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0941    BB FB 00                  MOV         BX,offset L$459 
0944    B9 00 00                  MOV         CX,App_DATA2 
0947    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
094A    84 C0                     TEST        AL,AL 
094C    74 09                     JE          L$58 
094E    36 80 0E 00 00 02         OR          byte ptr SS:AppConfig far App::config,0x02 
0954                          L$57:
0954    E9 A1 02                  JMP         L$79 
0957                          L$58:
0957    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
095A    8B 05                     MOV         AX,word ptr [DI] 
095C    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
095F    BB 04 01                  MOV         BX,offset L$460 
0962    B9 00 00                  MOV         CX,App_DATA2 
0965    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0968    84 C0                     TEST        AL,AL 
096A    74 08                     JE          L$59 
096C    36 80 0E 00 00 04         OR          byte ptr SS:AppConfig far App::config,0x04 
0972    EB E0                     JMP         L$57 
0974                          L$59:
0974    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0977    8B 05                     MOV         AX,word ptr [DI] 
0979    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
097C    BB 0B 01                  MOV         BX,offset L$461 
097F    B9 00 00                  MOV         CX,App_DATA2 
0982    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0985    84 C0                     TEST        AL,AL 
0987    74 08                     JE          L$60 
0989    36 80 0E 00 00 08         OR          byte ptr SS:AppConfig far App::config,0x08 
098F    EB C3                     JMP         L$57 
0991                          L$60:
0991    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0994    8B 05                     MOV         AX,word ptr [DI] 
0996    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0999    BB 13 01                  MOV         BX,offset L$462 
099C    B9 00 00                  MOV         CX,App_DATA2 
099F    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
09A2    84 C0                     TEST        AL,AL 
09A4    74 08                     JE          L$61 
09A6    36 80 26 00 00 EF         AND         byte ptr SS:AppConfig far App::config,0xef 
09AC    EB A6                     JMP         L$57 
09AE                          L$61:
09AE    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
09B1    8B 05                     MOV         AX,word ptr [DI] 
09B3    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
09B6    BB 19 01                  MOV         BX,offset L$463 
09B9    B9 00 00                  MOV         CX,App_DATA2 
09BC    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
09BF    84 C0                     TEST        AL,AL 
09C1    74 08                     JE          L$62 
09C3    36 80 26 00 00 DF         AND         byte ptr SS:AppConfig far App::config,0xdf 
09C9    EB 89                     JMP         L$57 
09CB                          L$62:
09CB    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
09CE    8B 05                     MOV         AX,word ptr [DI] 
09D0    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
09D3    BB 1F 01                  MOV         BX,offset L$464 
09D6    B9 00 00                  MOV         CX,App_DATA2 
09D9    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
09DC    84 C0                     TEST        AL,AL 
09DE    75 3F                     JNE         L$63 
09E0    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
09E3    8B 05                     MOV         AX,word ptr [DI] 
09E5    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
09E8    BB 25 01                  MOV         BX,offset L$465 
09EB    B9 00 00                  MOV         CX,App_DATA2 
09EE    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
09F1    84 C0                     TEST        AL,AL 
09F3    75 2A                     JNE         L$63 
09F5    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
09F8    8B 05                     MOV         AX,word ptr [DI] 
09FA    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
09FD    BB 2E 01                  MOV         BX,offset L$466 
0A00    B9 00 00                  MOV         CX,App_DATA2 
0A03    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0A06    84 C0                     TEST        AL,AL 
0A08    75 15                     JNE         L$63 
0A0A    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0A0D    8B 05                     MOV         AX,word ptr [DI] 
0A0F    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0A12    BB 35 01                  MOV         BX,offset L$467 
0A15    B9 00 00                  MOV         CX,App_DATA2 
0A18    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0A1B    84 C0                     TEST        AL,AL 
0A1D    74 09                     JE          L$64 
0A1F                          L$63:
0A1F    36 80 0E 00 00 40         OR          byte ptr SS:AppConfig far App::config,0x40 
0A25    E9 D0 01                  JMP         L$79 
0A28                          L$64:
0A28    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0A2B    8B 05                     MOV         AX,word ptr [DI] 
0A2D    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0A30    BB 3D 01                  MOV         BX,offset L$468 
0A33    B9 00 00                  MOV         CX,App_DATA2 
0A36    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0A39    84 C0                     TEST        AL,AL 
0A3B    75 15                     JNE         L$65 
0A3D    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0A40    8B 05                     MOV         AX,word ptr [DI] 
0A42    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0A45    BB 46 01                  MOV         BX,offset L$469 
0A48    B9 00 00                  MOV         CX,App_DATA2 
0A4B    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0A4E    84 C0                     TEST        AL,AL 
0A50    74 09                     JE          L$66 
0A52                          L$65:
0A52    36 80 0E 00 00 80         OR          byte ptr SS:AppConfig far App::config,0x80 
0A58    E9 9D 01                  JMP         L$79 
0A5B                          L$66:
0A5B    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0A5E    8B 05                     MOV         AX,word ptr [DI] 
0A60    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0A63    BB 54 01                  MOV         BX,offset L$470 
0A66    B9 00 00                  MOV         CX,App_DATA2 
0A69    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0A6C    84 C0                     TEST        AL,AL 
0A6E    74 09                     JE          L$67 
0A70    36 80 0E 01 00 01         OR          byte ptr SS:AppConfig far App::config+0x1,0x01 
0A76    E9 7F 01                  JMP         L$79 
0A79                          L$67:
0A79    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0A7C    8B 05                     MOV         AX,word ptr [DI] 
0A7E    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0A81    BB 5E 01                  MOV         BX,offset L$471 
0A84    B9 00 00                  MOV         CX,App_DATA2 
0A87    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0A8A    84 C0                     TEST        AL,AL 
0A8C    74 09                     JE          L$68 
0A8E    36 80 0E 01 00 02         OR          byte ptr SS:AppConfig far App::config+0x1,0x02 
0A94    E9 61 01                  JMP         L$79 
0A97                          L$68:
0A97    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0A9A    8B 05                     MOV         AX,word ptr [DI] 
0A9C    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0A9F    BB 68 01                  MOV         BX,offset L$472 
0AA2    B9 00 00                  MOV         CX,App_DATA2 
0AA5    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0AA8    84 C0                     TEST        AL,AL 
0AAA    75 15                     JNE         L$69 
0AAC    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0AAF    8B 05                     MOV         AX,word ptr [DI] 
0AB1    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0AB4    BB 71 01                  MOV         BX,offset L$473 
0AB7    B9 00 00                  MOV         CX,App_DATA2 
0ABA    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0ABD    84 C0                     TEST        AL,AL 
0ABF    74 09                     JE          L$70 
0AC1                          L$69:
0AC1    36 80 0E 01 00 08         OR          byte ptr SS:AppConfig far App::config+0x1,0x08 
0AC7    E9 2E 01                  JMP         L$79 
0ACA                          L$70:
0ACA    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0ACD    8B 05                     MOV         AX,word ptr [DI] 
0ACF    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0AD2    BB 79 01                  MOV         BX,offset L$474 
0AD5    B9 00 00                  MOV         CX,App_DATA2 
0AD8    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0ADB    84 C0                     TEST        AL,AL 
0ADD    75 15                     JNE         L$71 
0ADF    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0AE2    8B 05                     MOV         AX,word ptr [DI] 
0AE4    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0AE7    BB 82 01                  MOV         BX,offset L$475 
0AEA    B9 00 00                  MOV         CX,App_DATA2 
0AED    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0AF0    84 C0                     TEST        AL,AL 
0AF2    74 09                     JE          L$72 
0AF4                          L$71:
0AF4    36 80 26 01 00 F7         AND         byte ptr SS:AppConfig far App::config+0x1,0xf7 
0AFA    E9 FB 00                  JMP         L$79 
0AFD                          L$72:
0AFD    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0B00    8B 05                     MOV         AX,word ptr [DI] 
0B02    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0B05    BB 8A 01                  MOV         BX,offset L$476 
0B08    B9 00 00                  MOV         CX,App_DATA2 
0B0B    9A 00 00 00 00            CALL        strstr_ 
0B10    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0B13    8B 0D                     MOV         CX,word ptr [DI] 
0B15    8B 5D 02                  MOV         BX,word ptr 0x2[DI] 
0B18    39 DA                     CMP         DX,BX 
0B1A    75 04                     JNE         L$73 
0B1C    39 C8                     CMP         AX,CX 
0B1E    74 1F                     JE          L$74 
0B20                          L$73:
0B20    89 C8                     MOV         AX,CX 
0B22    89 DA                     MOV         DX,BX 
0B24    BB 95 01                  MOV         BX,offset L$477 
0B27    B9 00 00                  MOV         CX,App_DATA2 
0B2A    9A 00 00 00 00            CALL        strstr_ 
0B2F    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0B32    8B 0D                     MOV         CX,word ptr [DI] 
0B34    8B 5D 02                  MOV         BX,word ptr 0x2[DI] 
0B37    39 DA                     CMP         DX,BX 
0B39    75 2A                     JNE         L$75 
0B3B    39 C8                     CMP         AX,CX 
0B3D    75 26                     JNE         L$75 
0B3F                          L$74:
0B3F    8B 5E 4E                  MOV         BX,word ptr 0x4e[BP] 
0B42    D1 E3                     SHL         BX,0x01 
0B44    D1 E3                     SHL         BX,0x01 
0B46    8E 9E 8A 00               MOV         DS,word ptr 0x8a[BP] 
0B4A    03 9E 88 00               ADD         BX,word ptr 0x88[BP] 
0B4E    8B 07                     MOV         AX,word ptr [BX] 
0B50    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
0B53    05 0A 00                  ADD         AX,0x000a 
0B56    E8 00 00                  CALL        long unsigned far ParseByteSize( char const far * ) 
0B59    36 A3 04 00               MOV         word ptr SS:AppConfig far App::config+0x4,AX 
0B5D    36 89 16 06 00            MOV         word ptr SS:AppConfig far App::config+0x6,DX 
0B62    E9 93 00                  JMP         L$79 
0B65                          L$75:
0B65    89 C8                     MOV         AX,CX 
0B67    89 DA                     MOV         DX,BX 
0B69    BB A0 01                  MOV         BX,offset L$478 
0B6C    B9 00 00                  MOV         CX,App_DATA2 
0B6F    9A 00 00 00 00            CALL        strstr_ 
0B74    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0B77    8B 0D                     MOV         CX,word ptr [DI] 
0B79    8B 5D 02                  MOV         BX,word ptr 0x2[DI] 
0B7C    39 DA                     CMP         DX,BX 
0B7E    75 04                     JNE         L$76 
0B80    39 C8                     CMP         AX,CX 
0B82    74 1F                     JE          L$77 
0B84                          L$76:
0B84    89 C8                     MOV         AX,CX 
0B86    89 DA                     MOV         DX,BX 
0B88    BB AB 01                  MOV         BX,offset L$479 
0B8B    B9 00 00                  MOV         CX,App_DATA2 
0B8E    9A 00 00 00 00            CALL        strstr_ 
0B93    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0B96    8B 1D                     MOV         BX,word ptr [DI] 
0B98    8B 4D 02                  MOV         CX,word ptr 0x2[DI] 
0B9B    39 CA                     CMP         DX,CX 
0B9D    75 28                     JNE         L$78 
0B9F    39 D8                     CMP         AX,BX 
0BA1    75 24                     JNE         L$78 
0BA3                          L$77:
0BA3    8B 5E 4E                  MOV         BX,word ptr 0x4e[BP] 
0BA6    D1 E3                     SHL         BX,0x01 
0BA8    D1 E3                     SHL         BX,0x01 
0BAA    8E 9E 8A 00               MOV         DS,word ptr 0x8a[BP] 
0BAE    03 9E 88 00               ADD         BX,word ptr 0x88[BP] 
0BB2    8B 07                     MOV         AX,word ptr [BX] 
0BB4    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
0BB7    05 0A 00                  ADD         AX,0x000a 
0BBA    E8 00 00                  CALL        long unsigned far ParseByteSize( char const far * ) 
0BBD    85 C0                     TEST        AX,AX 
0BBF    74 37                     JE          L$79 
0BC1    36 A3 02 00               MOV         word ptr SS:AppConfig far App::config+0x2,AX 
0BC5    EB 31                     JMP         L$79 
0BC7                          L$78:
0BC7    89 D8                     MOV         AX,BX 
0BC9    89 CA                     MOV         DX,CX 
0BCB    BB B6 01                  MOV         BX,offset L$480 
0BCE    B9 00 00                  MOV         CX,App_DATA2 
0BD1    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0BD4    84 C0                     TEST        AL,AL 
0BD6    74 20                     JE          L$79 
0BD8    8B 5E 4E                  MOV         BX,word ptr 0x4e[BP] 
0BDB    43                        INC         BX 
0BDC    3B 5E 68                  CMP         BX,word ptr 0x68[BP] 
0BDF    7D 17                     JGE         L$79 
0BE1    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0BE4    8B 45 04                  MOV         AX,word ptr 0x4[DI] 
0BE7    8B 55 06                  MOV         DX,word ptr 0x6[DI] 
0BEA    E8 00 00                  CALL        long unsigned far ParseByteSize( char const far * ) 
0BED    85 C0                     TEST        AX,AX 
0BEF    74 07                     JE          L$79 
0BF1    36 A3 02 00               MOV         word ptr SS:AppConfig far App::config+0x2,AX 
0BF5    89 5E 4E                  MOV         word ptr 0x4e[BP],BX 
0BF8                          L$79:
0BF8    FF 46 4E                  INC         word ptr 0x4e[BP] 
0BFB                          L$80:
0BFB    8B 46 4E                  MOV         AX,word ptr 0x4e[BP] 
0BFE    3B 46 68                  CMP         AX,word ptr 0x68[BP] 
0C01    7C 03                     JL          L$81 
0C03    E9 A2 FB                  JMP         L$49 
0C06                          L$81:
0C06    D1 E0                     SHL         AX,0x01 
0C08    D1 E0                     SHL         AX,0x01 
0C0A    8B 96 8A 00               MOV         DX,word ptr 0x8a[BP] 
0C0E    89 56 74                  MOV         word ptr 0x74[BP],DX 
0C11    8B BE 88 00               MOV         DI,word ptr 0x88[BP] 
0C15    01 C7                     ADD         DI,AX 
0C17    8E DA                     MOV         DS,DX 
0C19    8B 05                     MOV         AX,word ptr [DI] 
0C1B    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0C1E    BB D3 00                  MOV         BX,offset L$455 
0C21    B9 00 00                  MOV         CX,App_DATA2 
0C24    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0C27    84 C0                     TEST        AL,AL 
0C29    75 2D                     JNE         L$82 
0C2B    8E 5E 74                  MOV         DS,word ptr 0x74[BP] 
0C2E    8B 05                     MOV         AX,word ptr [DI] 
0C30    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0C33    BB DC 00                  MOV         BX,offset L$456 
0C36    B9 00 00                  MOV         CX,App_DATA2 
0C39    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0C3C    84 C0                     TEST        AL,AL 
0C3E    75 18                     JNE         L$82 
0C40    8E 5E 74                  MOV         DS,word ptr 0x74[BP] 
0C43    8B 05                     MOV         AX,word ptr [DI] 
0C45    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0C48    BB E4 00                  MOV         BX,offset L$457 
0C4B    B9 00 00                  MOV         CX,App_DATA2 
0C4E    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0C51    84 C0                     TEST        AL,AL 
0C53    75 03                     JNE         L$82 
0C55    E9 8B FC                  JMP         L$53 
0C58                          L$82:
0C58    36 80 0E 01 00 04         OR          byte ptr SS:AppConfig far App::config+0x1,0x04 
0C5E    EB 98                     JMP         L$79 
0C60                          L$83:
0C60    81 FA 00 40               CMP         DX,0x4000 
0C64    76 03                     JBE         L$84 
0C66    B8 00 40                  MOV         AX,0x4000 
0C69                          L$84:
0C69    36 A3 0E 00               MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0xe,AX 
0C6D    50                        PUSH        AX 
0C6E    B8 00 00                  MOV         AX,App_DATA2 
0C71    50                        PUSH        AX 
0C72    B8 80 02                  MOV         AX,offset L$483 
0C75    50                        PUSH        AX 
0C76    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0C7B    83 C4 06                  ADD         SP,0x0006 
0C7E    B8 00 00                  MOV         AX,App_DATA2 
0C81    50                        PUSH        AX 
0C82    B8 99 02                  MOV         AX,offset L$484 
0C85    50                        PUSH        AX 
0C86    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0C8B    83 C4 04                  ADD         SP,0x0004 
0C8E    B8 00 00                  MOV         AX,offset MemBlockAllocator far MemoryManager::pageBlockAllocator 
0C91    8C D2                     MOV         DX,SS 
0C93    9A 00 00 00 00            CALL        void far MemBlockAllocator::Init() 
0C98    B8 00 00                  MOV         AX,App_DATA2 
0C9B    50                        PUSH        AX 
0C9C    B8 B2 02                  MOV         AX,offset L$485 
0C9F    50                        PUSH        AX 
0CA0    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0CA5    83 C4 04                  ADD         SP,0x0004 
0CA8    36 A0 00 00               MOV         AL,byte ptr SS:AppConfig far App::config 
0CAC    24 01                     AND         AL,0x01 
0CAE    74 25                     JE          L$85 
0CB0    B8 00 00                  MOV         AX,App_DATA2 
0CB3    50                        PUSH        AX 
0CB4    B8 CA 02                  MOV         AX,offset L$486 
0CB7    50                        PUSH        AX 
0CB8    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0CBD    83 C4 04                  ADD         SP,0x0004 
0CC0    9A 00 00 00 00            CALL        void far ImageDecoder::Allocate() 
0CC5    B8 00 00                  MOV         AX,App_DATA2 
0CC8    50                        PUSH        AX 
0CC9    B8 EC 02                  MOV         AX,offset L$487 
0CCC    50                        PUSH        AX 
0CCD    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0CD2    83 C4 04                  ADD         SP,0x0004 
0CD5                          L$85:
0CD5    B8 00 00                  MOV         AX,App_DATA2 
0CD8    50                        PUSH        AX 
0CD9    B8 0D 03                  MOV         AX,offset L$488 
0CDC    50                        PUSH        AX 
0CDD    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0CE2    83 C4 04                  ADD         SP,0x0004 
0CE5    9A 00 00 00 00            CALL        StylePool far & far StylePool::Get() 
0CEA    9A 00 00 00 00            CALL        void far StylePool::Init() 
0CEF    B8 00 00                  MOV         AX,App_DATA2 
0CF2    50                        PUSH        AX 
0CF3    B8 28 03                  MOV         AX,offset L$489 
0CF6    50                        PUSH        AX 
0CF7    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0CFC    83 C4 04                  ADD         SP,0x0004 
0CFF    B8 00 00                  MOV         AX,App_DATA2 
0D02    50                        PUSH        AX 
0D03    B8 42 03                  MOV         AX,offset L$490 
0D06    50                        PUSH        AX 
0D07    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0D0C    83 C4 04                  ADD         SP,0x0004 
0D0F    8D BC 22 1D               LEA         DI,0x1d22[SI] 
0D13    89 F8                     MOV         AX,DI 
0D15    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
0D18    9A 00 00 00 00            CALL        void far AppInterface::Init() 
0D1D    B8 00 00                  MOV         AX,App_DATA2 
0D20    50                        PUSH        AX 
0D21    B8 55 03                  MOV         AX,offset L$491 
0D24    50                        PUSH        AX 
0D25    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0D2A    83 C4 04                  ADD         SP,0x0004 
0D2D    B8 00 00                  MOV         AX,App_DATA2 
0D30    50                        PUSH        AX 
0D31    B8 67 03                  MOV         AX,offset L$492 
0D34    50                        PUSH        AX 
0D35    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0D3A    83 C4 04                  ADD         SP,0x0004 
0D3D    89 F0                     MOV         AX,SI 
0D3F    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
0D42    9A 00 00 00 00            CALL        void far Page::Reset() 
0D47    B8 00 00                  MOV         AX,App_DATA2 
0D4A    50                        PUSH        AX 
0D4B    B8 7D 03                  MOV         AX,offset L$493 
0D4E    50                        PUSH        AX 
0D4F    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0D54    83 C4 04                  ADD         SP,0x0004 
0D57    B8 00 00                  MOV         AX,App_DATA2 
0D5A    50                        PUSH        AX 
0D5B    B8 92 03                  MOV         AX,offset L$494 
0D5E    50                        PUSH        AX 
0D5F    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0D64    83 C4 04                  ADD         SP,0x0004 
0D67    8D 84 E0 02               LEA         AX,0x2e0[SI] 
0D6B    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
0D6E    9A 00 00 00 00            CALL        void far PageRenderer::Init() 
0D73    B8 00 00                  MOV         AX,App_DATA2 
0D76    50                        PUSH        AX 
0D77    B8 B0 03                  MOV         AX,offset L$495 
0D7A    50                        PUSH        AX 
0D7B    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0D80    83 C4 04                  ADD         SP,0x0004 
0D83    83 7E 72 00               CMP         word ptr 0x72[BP],0x0000 
0D87    75 06                     JNE         L$86 
0D89    83 7E 70 00               CMP         word ptr 0x70[BP],0x0000 
0D8D    74 2E                     JE          L$87 
0D8F                          L$86:
0D8F    B8 00 00                  MOV         AX,App_DATA2 
0D92    50                        PUSH        AX 
0D93    B8 CD 03                  MOV         AX,offset L$496 
0D96    50                        PUSH        AX 
0D97    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0D9C    83 C4 04                  ADD         SP,0x0004 
0D9F    31 C0                     XOR         AX,AX 
0DA1    50                        PUSH        AX 
0DA2    50                        PUSH        AX 
0DA3    FF 76 72                  PUSH        word ptr 0x72[BP] 
0DA6    FF 76 70                  PUSH        word ptr 0x70[BP] 
0DA9    31 DB                     XOR         BX,BX 
0DAB    89 F0                     MOV         AX,SI 
0DAD    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
0DB0    0E                        PUSH        CS 
0DB1    E8 00 00                  CALL        void far App::OpenURL( HTTPRequest::RequestType, char const far *, HTTPOptions far * ) 
0DB4    B8 00 00                  MOV         AX,App_DATA2 
0DB7    50                        PUSH        AX 
0DB8    B8 E9 03                  MOV         AX,offset L$497 
0DBB    EB 2B                     JMP         L$88 
0DBD                          L$87:
0DBD    B8 00 00                  MOV         AX,App_DATA2 
0DC0    50                        PUSH        AX 
0DC1    B8 04 04                  MOV         AX,offset L$498 
0DC4    50                        PUSH        AX 
0DC5    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0DCA    83 C4 04                  ADD         SP,0x0004 
0DCD    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
0DD0    8B 9C 22 1D               MOV         BX,word ptr 0x1d22[SI] 
0DD4    8B 8C 24 1D               MOV         CX,word ptr 0x1d24[SI] 
0DD8    89 F8                     MOV         AX,DI 
0DDA    8C DA                     MOV         DX,DS 
0DDC    9A 00 00 00 00            CALL        bool far AppInterface::FocusNode( Node far * ) 
0DE1    B8 00 00                  MOV         AX,App_DATA2 
0DE4    50                        PUSH        AX 
0DE5    B8 25 04                  MOV         AX,offset L$499 
0DE8                          L$88:
0DE8    50                        PUSH        AX 
0DE9    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0DEE    83 C4 04                  ADD         SP,0x0004 
0DF1    C6 46 7A 01               MOV         byte ptr 0x7a[BP],0x01 
0DF5    B8 00 00                  MOV         AX,App_DATA2 
0DF8    50                        PUSH        AX 
0DF9    B8 45 04                  MOV         AX,offset L$500 
0DFC    50                        PUSH        AX 
0DFD    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0E02    83 C4 04                  ADD         SP,0x0004 
0E05                          L$89:
0E05    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
0E08    80 BC 18 24 00            CMP         byte ptr 0x2418[SI],0x00 
0E0D    75 03                     JNE         L$90 
0E0F    E9 FE 0B                  JMP         L$201 
0E12                          L$90:
0E12    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
0E16    74 10                     JE          L$91 
0E18    B8 00 00                  MOV         AX,App_DATA2 
0E1B    50                        PUSH        AX 
0E1C    B8 5E 04                  MOV         AX,offset L$501 
0E1F    50                        PUSH        AX 
0E20    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0E25    83 C4 04                  ADD         SP,0x0004 
0E28                          L$91:
0E28    9A 00 00 00 00            CALL        void far Platform::Update() 
0E2D    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
0E31    74 20                     JE          L$92 
0E33    B8 00 00                  MOV         AX,App_DATA2 
0E36    50                        PUSH        AX 
0E37    B8 84 04                  MOV         AX,offset L$502 
0E3A    50                        PUSH        AX 
0E3B    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0E40    83 C4 04                  ADD         SP,0x0004 
0E43    B8 00 00                  MOV         AX,App_DATA2 
0E46    50                        PUSH        AX 
0E47    B8 A9 04                  MOV         AX,offset L$503 
0E4A    50                        PUSH        AX 
0E4B    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0E50    83 C4 04                  ADD         SP,0x0004 
0E53                          L$92:
0E53    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
0E58    C4 3F                     LES         DI,dword ptr [BX] 
0E5A    89 D8                     MOV         AX,BX 
0E5C    8C DA                     MOV         DX,DS 
0E5E    26 FF 5D 28               CALL        dword ptr ES:0x28[DI] 
0E62    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
0E66    74 10                     JE          L$93 
0E68    B8 00 00                  MOV         AX,App_DATA2 
0E6B    50                        PUSH        AX 
0E6C    B8 CD 04                  MOV         AX,offset L$504 
0E6F    50                        PUSH        AX 
0E70    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0E75    83 C4 04                  ADD         SP,0x0004 
0E78                          L$93:
0E78    31 C0                     XOR         AX,AX 
0E7A    50                        PUSH        AX 
0E7B    8D BC E0 1F               LEA         DI,0x1fe0[SI] 
0E7F    FF 76 78                  PUSH        word ptr 0x78[BP] 
0E82    57                        PUSH        DI 
0E83    BB F0 04                  MOV         BX,offset L$505 
0E86    B9 00 00                  MOV         CX,App_DATA2 
0E89    89 F0                     MOV         AX,SI 
0E8B    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
0E8E    0E                        PUSH        CS 
0E8F    E8 00 00                  CALL        void far App::LogLoadTaskNetStats( char const far *, LoadTask far &, bool ) 
0E92    31 C0                     XOR         AX,AX 
0E94    50                        PUSH        AX 
0E95    8D 84 F8 21               LEA         AX,0x21f8[SI] 
0E99    FF 76 78                  PUSH        word ptr 0x78[BP] 
0E9C    50                        PUSH        AX 
0E9D    BB F5 04                  MOV         BX,offset L$506 
0EA0    B9 00 00                  MOV         CX,App_DATA2 
0EA3    89 F0                     MOV         AX,SI 
0EA5    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
0EA8    0E                        PUSH        CS 
0EA9    E8 00 00                  CALL        void far App::LogLoadTaskNetStats( char const far *, LoadTask far &, bool ) 
0EAC    89 F8                     MOV         AX,DI 
0EAE    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
0EB1    0E                        PUSH        CS 
0EB2    E8 00 00                  CALL        bool far LoadTask::HasContent() 
0EB5    84 C0                     TEST        AL,AL 
0EB7    74 04                     JE          L$94 
0EB9    B2 01                     MOV         DL,0x01 
0EBB    EB 02                     JMP         L$95 
0EBD                          L$94:
0EBD    30 D2                     XOR         DL,DL 
0EBF                          L$95:
0EBF    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
0EC3    74 4C                     JE          L$101 
0EC5    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
0EC8    8B 9C EA 21               MOV         BX,word ptr 0x21ea[SI] 
0ECC    8B 84 EC 21               MOV         AX,word ptr 0x21ec[SI] 
0ED0    85 C0                     TEST        AX,AX 
0ED2    75 04                     JNE         L$96 
0ED4    85 DB                     TEST        BX,BX 
0ED6    74 05                     JE          L$97 
0ED8                          L$96:
0ED8    B8 01 00                  MOV         AX,0x0001 
0EDB    EB 02                     JMP         L$98 
0EDD                          L$97:
0EDD    31 C0                     XOR         AX,AX 
0EDF                          L$98:
0EDF    50                        PUSH        AX 
0EE0    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
0EE3    8D 9C F0 12               LEA         BX,0x12f0[SI] 
0EE7    80 7F 04 05               CMP         byte ptr 0x4[BX],0x05 
0EEB    75 04                     JNE         L$99 
0EED    B0 01                     MOV         AL,0x01 
0EEF    EB 02                     JMP         L$100 
0EF1                          L$99:
0EF1    30 C0                     XOR         AL,AL 
0EF3                          L$100:
0EF3    30 E4                     XOR         AH,AH 
0EF5    50                        PUSH        AX 
0EF6    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
0EF9    8A 84 10 24               MOV         AL,byte ptr 0x2410[SI] 
0EFD    50                        PUSH        AX 
0EFE    88 D0                     MOV         AL,DL 
0F00    50                        PUSH        AX 
0F01    B8 00 00                  MOV         AX,App_DATA2 
0F04    50                        PUSH        AX 
0F05    B8 FD 04                  MOV         AX,offset L$507 
0F08    50                        PUSH        AX 
0F09    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0F0E    83 C4 0C                  ADD         SP,0x000c 
0F11                          L$101:
0F11    84 D2                     TEST        DL,DL 
0F13    74 62                     JE          L$105 
0F15    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
0F19    74 10                     JE          L$102 
0F1B    B8 00 00                  MOV         AX,App_DATA2 
0F1E    50                        PUSH        AX 
0F1F    B8 4F 05                  MOV         AX,offset L$508 
0F22    50                        PUSH        AX 
0F23    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0F28    83 C4 04                  ADD         SP,0x0004 
0F2B                          L$102:
0F2B    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
0F2E    80 BC 10 24 00            CMP         byte ptr 0x2410[SI],0x00 
0F33    74 45                     JE          L$106 
0F35    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
0F39    74 10                     JE          L$103 
0F3B    B8 00 00                  MOV         AX,App_DATA2 
0F3E    50                        PUSH        AX 
0F3F    B8 77 05                  MOV         AX,offset L$509 
0F42    50                        PUSH        AX 
0F43    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0F48    83 C4 04                  ADD         SP,0x0004 
0F4B                          L$103:
0F4B    8D BC 22 1D               LEA         DI,0x1d22[SI] 
0F4F    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
0F52    8B 84 EA 21               MOV         AX,word ptr 0x21ea[SI] 
0F56    8B 94 EC 21               MOV         DX,word ptr 0x21ec[SI] 
0F5A    85 D2                     TEST        DX,DX 
0F5C    75 04                     JNE         L$104 
0F5E    85 C0                     TEST        AX,AX 
0F60    74 1B                     JE          L$107 
0F62                          L$104:
0F62    31 C0                     XOR         AX,AX 
0F64    50                        PUSH        AX 
0F65    BB A1 05                  MOV         BX,offset L$510 
0F68    B9 00 00                  MOV         CX,App_DATA2 
0F6B    89 F8                     MOV         AX,DI 
0F6D    8C DA                     MOV         DX,DS 
0F6F    9A 00 00 00 00            CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
0F74    E9 E9 00                  JMP         L$113 
0F77                          L$105:
0F77    E9 6E 04                  JMP         L$147 
0F7A                          L$106:
0F7A    E9 01 01                  JMP         L$114 
0F7D                          L$107:
0F7D    80 BC 11 24 00            CMP         byte ptr 0x2411[SI],0x00 
0F82    74 3B                     JE          L$111 
0F84    80 BC E0 21 01            CMP         byte ptr 0x21e0[SI],0x01 
0F89    75 1A                     JNE         L$109 
0F8B    8B 84 E2 21               MOV         AX,word ptr 0x21e2[SI] 
0F8F    8B 94 E4 21               MOV         DX,word ptr 0x21e4[SI] 
0F93    85 D2                     TEST        DX,DX 
0F95    75 04                     JNE         L$108 
0F97    85 C0                     TEST        AX,AX 
0F99    74 0A                     JE          L$109 
0F9B                          L$108:
0F9B    89 F0                     MOV         AX,SI 
0F9D    8C DA                     MOV         DX,DS 
0F9F    0E                        PUSH        CS 
0FA0    E8 00 00                  CALL        void far App::ShowRequestedDownloadDialogPage() 
0FA3    EB 0F                     JMP         L$110 
0FA5                          L$109:
0FA5    BB B8 05                  MOV         BX,offset L$511 
0FA8    B9 00 00                  MOV         CX,App_DATA2 
0FAB    89 F0                     MOV         AX,SI 
0FAD    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
0FB0    0E                        PUSH        CS 
0FB1    E8 00 00                  CALL        void far App::ShowErrorPage( char const far * ) 
0FB4                          L$110:
0FB4    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
0FB7    C6 84 11 24 00            MOV         byte ptr 0x2411[SI],0x00 
0FBC    E9 A1 00                  JMP         L$113 
0FBF                          L$111:
0FBF    89 F0                     MOV         AX,SI 
0FC1    8C DA                     MOV         DX,DS 
0FC3    0E                        PUSH        CS 
0FC4    E8 00 00                  CALL        void far App::ResetPage() 
0FC7    8D 84 E0 1F               LEA         AX,0x1fe0[SI] 
0FCB    89 46 50                  MOV         word ptr 0x50[BP],AX 
0FCE    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
0FD1    0E                        PUSH        CS 
0FD2    E8 00 00                  CALL        char const far * far LoadTask::GetURL() 
0FD5    8D 5C 42                  LEA         BX,0x42[SI] 
0FD8    89 5E 52                  MOV         word ptr 0x52[BP],BX 
0FDB    89 C3                     MOV         BX,AX 
0FDD    89 D1                     MOV         CX,DX 
0FDF    8B 46 52                  MOV         AX,word ptr 0x52[BP] 
0FE2    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
0FE5    9A 00 00 00 00            CALL        strcpy_ 
0FEA    8B 5E 52                  MOV         BX,word ptr 0x52[BP] 
0FED    8B 4E 78                  MOV         CX,word ptr 0x78[BP] 
0FF0    89 F8                     MOV         AX,DI 
0FF2    89 CA                     MOV         DX,CX 
0FF4    9A 00 00 00 00            CALL        void far AppInterface::UpdateAddressBar( URL const far & ) 
0FF9    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
0FFC    8B 84 5A 02               MOV         AX,word ptr 0x25a[SI] 
1000    8B 94 5C 02               MOV         DX,word ptr 0x25c[SI] 
1004    89 84 14 24               MOV         word ptr 0x2414[SI],AX 
1008    89 94 16 24               MOV         word ptr 0x2416[SI],DX 
100C    31 C0                     XOR         AX,AX 
100E    50                        PUSH        AX 
100F    BB E3 05                  MOV         BX,offset L$512 
1012    B9 00 00                  MOV         CX,App_DATA2 
1015    89 F8                     MOV         AX,DI 
1017    8C DA                     MOV         DX,DS 
1019    9A 00 00 00 00            CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
101E    8B 46 50                  MOV         AX,word ptr 0x50[BP] 
1021    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
1024    0E                        PUSH        CS 
1025    E8 00 00                  CALL        char const far * far LoadTask::GetContentType() 
1028    8D BC F0 12               LEA         DI,0x12f0[SI] 
102C    89 C3                     MOV         BX,AX 
102E    89 D1                     MOV         CX,DX 
1030    89 F8                     MOV         AX,DI 
1032    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
1035    9A 00 00 00 00            CALL        bool far HTMLParser::SetContentType( char const far * ) 
103A    84 C0                     TEST        AL,AL 
103C    75 22                     JNE         L$113 
103E    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
1041    80 BC E0 21 01            CMP         byte ptr 0x21e0[SI],0x01 
1046    75 0A                     JNE         L$112 
1048    89 F0                     MOV         AX,SI 
104A    8C DA                     MOV         DX,DS 
104C    0E                        PUSH        CS 
104D    E8 00 00                  CALL        void far App::ShowDownloadDialogPage() 
1050    EB 0E                     JMP         L$113 
1052                          L$112:
1052    BB FB 05                  MOV         BX,offset L$513 
1055    B9 00 00                  MOV         CX,App_DATA2 
1058    89 F0                     MOV         AX,SI 
105A    8C DA                     MOV         DX,DS 
105C    0E                        PUSH        CS 
105D    E8 00 00                  CALL        void far App::ShowErrorPage( char const far * ) 
1060                          L$113:
1060    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
1063    C6 84 10 24 00            MOV         byte ptr 0x2410[SI],0x00 
1068    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
106C    74 10                     JE          L$114 
106E    B8 00 00                  MOV         AX,App_DATA2 
1071    50                        PUSH        AX 
1072    B8 13 06                  MOV         AX,offset L$514 
1075    50                        PUSH        AX 
1076    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
107B    83 C4 04                  ADD         SP,0x0004 
107E                          L$114:
107E    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
1082    74 10                     JE          L$115 
1084    B8 00 00                  MOV         AX,App_DATA2 
1087    50                        PUSH        AX 
1088    B8 3C 06                  MOV         AX,offset L$515 
108B    50                        PUSH        AX 
108C    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
1091    83 C4 04                  ADD         SP,0x0004 
1094                          L$115:
1094    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
1098    D0 E8                     SHR         AL,0x01 
109A    24 01                     AND         AL,0x01 
109C    74 1F                     JE          L$116 
109E    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
10A1    8B 84 EA 21               MOV         AX,word ptr 0x21ea[SI] 
10A5    8B 94 EC 21               MOV         DX,word ptr 0x21ec[SI] 
10A9    85 D2                     TEST        DX,DX 
10AB    75 10                     JNE         L$116 
10AD    85 C0                     TEST        AX,AX 
10AF    75 0C                     JNE         L$116 
10B1    8A 84 E0 21               MOV         AL,byte ptr 0x21e0[SI] 
10B5    3C 01                     CMP         AL,0x01 
10B7    75 04                     JNE         L$116 
10B9    88 C3                     MOV         BL,AL 
10BB    EB 02                     JMP         L$117 
10BD                          L$116:
10BD    30 DB                     XOR         BL,BL 
10BF                          L$117:
10BF    9A 00 00 00 00            CALL        clock_ 
10C4    05 C8 00                  ADD         AX,0x00c8 
10C7    89 46 60                  MOV         word ptr 0x60[BP],AX 
10CA    83 D2 00                  ADC         DX,0x0000 
10CD    89 56 54                  MOV         word ptr 0x54[BP],DX 
10D0    31 C0                     XOR         AX,AX 
10D2    89 46 6C                  MOV         word ptr 0x6c[BP],AX 
10D5    89 46 6E                  MOV         word ptr 0x6e[BP],AX 
10D8    31 FF                     XOR         DI,DI 
10DA    84 DB                     TEST        BL,BL 
10DC    74 03                     JE          L$118 
10DE    E8 00 00                  CALL        void far PumpNetwork() 
10E1                          L$118:
10E1    B8 00 02                  MOV         AX,0x0200 
10E4    50                        PUSH        AX 
10E5    8D 84 B2 26               LEA         AX,0x26b2[SI] 
10E9    89 46 56                  MOV         word ptr 0x56[BP],AX 
10EC    8D 84 E0 1F               LEA         AX,0x1fe0[SI] 
10F0    89 46 5A                  MOV         word ptr 0x5a[BP],AX 
10F3    8B 5E 56                  MOV         BX,word ptr 0x56[BP] 
10F6    8B 4E 78                  MOV         CX,word ptr 0x78[BP] 
10F9    89 CA                     MOV         DX,CX 
10FB    0E                        PUSH        CS 
10FC    E8 00 00                  CALL        int unsigned far LoadTask::GetContent( char far *, int unsigned ) 
10FF    89 46 6A                  MOV         word ptr 0x6a[BP],AX 
1102    85 C0                     TEST        AX,AX 
1104    75 03                     JNE         L$119 
1106    E9 C2 01                  JMP         L$132 
1109                          L$119:
1109    01 46 6C                  ADD         word ptr 0x6c[BP],AX 
110C    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
110F    8B 94 EA 21               MOV         DX,word ptr 0x21ea[SI] 
1113    8B 9C EC 21               MOV         BX,word ptr 0x21ec[SI] 
1117    85 DB                     TEST        BX,BX 
1119    75 07                     JNE         L$120 
111B    85 D2                     TEST        DX,DX 
111D    75 03                     JNE         L$120 
111F    E9 D0 00                  JMP         L$123 
1122                          L$120:
1122    8B 84 24 26               MOV         AX,word ptr 0x2624[SI] 
1126    0B 84 22 26               OR          AX,word ptr 0x2622[SI] 
112A    75 64                     JNE         L$121 
112C    9A 00 00 00 00            CALL        clock_ 
1131    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
1134    89 84 22 26               MOV         word ptr 0x2622[SI],AX 
1138    89 94 24 26               MOV         word ptr 0x2624[SI],DX 
113C    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
1140    D0 E8                     SHR         AL,0x01 
1142    D0 E8                     SHR         AL,0x01 
1144    24 01                     AND         AL,0x01 
1146    74 48                     JE          L$121 
1148    8B 84 22 26               MOV         AX,word ptr 0x2622[SI] 
114C    89 46 52                  MOV         word ptr 0x52[BP],AX 
114F    89 56 58                  MOV         word ptr 0x58[BP],DX 
1152    8B 84 1E 26               MOV         AX,word ptr 0x261e[SI] 
1156    29 46 52                  SUB         word ptr 0x52[BP],AX 
1159    8B 84 20 26               MOV         AX,word ptr 0x2620[SI] 
115D    19 46 58                  SBB         word ptr 0x58[BP],AX 
1160    8B 46 52                  MOV         AX,word ptr 0x52[BP] 
1163    8B 56 58                  MOV         DX,word ptr 0x58[BP] 
1166    BB E8 03                  MOV         BX,0x03e8 
1169    31 C9                     XOR         CX,CX 
116B    9A 00 00 00 00            CALL        __I4M 
1170    BB E8 03                  MOV         BX,0x03e8 
1173    31 C9                     XOR         CX,CX 
1175    9A 00 00 00 00            CALL        __I4D 
117A    52                        PUSH        DX 
117B    50                        PUSH        AX 
117C    FF 76 58                  PUSH        word ptr 0x58[BP] 
117F    FF 76 52                  PUSH        word ptr 0x52[BP] 
1182    B8 00 00                  MOV         AX,App_DATA2 
1185    50                        PUSH        AX 
1186    B8 61 06                  MOV         AX,offset L$516 
1189    50                        PUSH        AX 
118A    E8 00 00                  CALL        void far NetworkStatsLog( char const far *, ... ) 
118D    83 C4 0C                  ADD         SP,0x000c 
1190                          L$121:
1190    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
1193    FF B4 EC 21               PUSH        word ptr 0x21ec[SI] 
1197    FF B4 EA 21               PUSH        word ptr 0x21ea[SI] 
119B    8D 84 B2 26               LEA         AX,0x26b2[SI] 
119F    8B 4E 6A                  MOV         CX,word ptr 0x6a[BP] 
11A2    BB 01 00                  MOV         BX,0x0001 
11A5    8C DA                     MOV         DX,DS 
11A7    9A 00 00 00 00            CALL        fwrite_ 
11AC    31 C0                     XOR         AX,AX 
11AE    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
11B1    83 84 2E 26 01            ADD         word ptr 0x262e[SI],0x0001 
11B6    11 84 30 26               ADC         word ptr 0x2630[SI],AX 
11BA    8B 56 6A                  MOV         DX,word ptr 0x6a[BP] 
11BD    01 56 6E                  ADD         word ptr 0x6e[BP],DX 
11C0    11 C7                     ADC         DI,AX 
11C2    36 A1 06 00               MOV         AX,word ptr SS:AppConfig far App::config+0x6 
11C6    36 0B 06 04 00            OR          AX,word ptr SS:AppConfig far App::config+0x4 
11CB    74 5B                     JE          L$126 
11CD    36 A1 06 00               MOV         AX,word ptr SS:AppConfig far App::config+0x6 
11D1    39 C7                     CMP         DI,AX 
11D3    77 0C                     JA          L$122 
11D5    75 51                     JNE         L$126 
11D7    8B 46 6E                  MOV         AX,word ptr 0x6e[BP] 
11DA    36 3B 06 04 00            CMP         AX,word ptr SS:AppConfig far App::config+0x4 
11DF    72 47                     JB          L$126 
11E1                          L$122:
11E1    89 F0                     MOV         AX,SI 
11E3    8C DA                     MOV         DX,DS 
11E5    0E                        PUSH        CS 
11E6    E8 00 00                  CALL        void far App::PumpBulkTransfer() 
11E9    C7 46 6E 00 00            MOV         word ptr 0x6e[BP],0x0000 
11EE    31 FF                     XOR         DI,DI 
11F0    EB 36                     JMP         L$126 
11F2                          L$123:
11F2    8B 9C E6 21               MOV         BX,word ptr 0x21e6[SI] 
11F6    8B 94 E8 21               MOV         DX,word ptr 0x21e8[SI] 
11FA    85 D2                     TEST        DX,DX 
11FC    75 04                     JNE         L$124 
11FE    85 DB                     TEST        BX,BX 
1200    74 11                     JE          L$125 
1202                          L$124:
1202    52                        PUSH        DX 
1203    53                        PUSH        BX 
1204    89 C1                     MOV         CX,AX 
1206    BB 01 00                  MOV         BX,0x0001 
1209    8B 46 56                  MOV         AX,word ptr 0x56[BP] 
120C    8C DA                     MOV         DX,DS 
120E    9A 00 00 00 00            CALL        fwrite_ 
1213                          L$125:
1213    FF 76 6A                  PUSH        word ptr 0x6a[BP] 
1216    8D 9C B2 26               LEA         BX,0x26b2[SI] 
121A    8D 84 F0 12               LEA         AX,0x12f0[SI] 
121E    8B 4E 78                  MOV         CX,word ptr 0x78[BP] 
1221    89 CA                     MOV         DX,CX 
1223    9A 00 00 00 00            CALL        void far HTMLParser::Parse( char far *, int unsigned ) 
1228                          L$126:
1228    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
122B    8B 94 EA 21               MOV         DX,word ptr 0x21ea[SI] 
122F    8B 84 EC 21               MOV         AX,word ptr 0x21ec[SI] 
1233    85 C0                     TEST        AX,AX 
1235    75 07                     JNE         L$127 
1237    85 D2                     TEST        DX,DX 
1239    75 03                     JNE         L$127 
123B    E8 00 00                  CALL        void far PumpNetwork() 
123E                          L$127:
123E    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
1243    C4 0F                     LES         CX,dword ptr [BX] 
1245    89 D8                     MOV         AX,BX 
1247    8C DA                     MOV         DX,DS 
1249    89 CB                     MOV         BX,CX 
124B    26 FF 5F 28               CALL        dword ptr ES:0x28[BX] 
124F    9A 00 00 00 00            CALL        clock_ 
1254    3B 56 54                  CMP         DX,word ptr 0x54[BP] 
1257    72 07                     JB          L$128 
1259    75 1D                     JNE         L$129 
125B    3B 46 60                  CMP         AX,word ptr 0x60[BP] 
125E    73 18                     JAE         L$129 
1260                          L$128:
1260    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
1265    C4 0F                     LES         CX,dword ptr [BX] 
1267    89 D8                     MOV         AX,BX 
1269    8C DA                     MOV         DX,DS 
126B    89 CB                     MOV         BX,CX 
126D    26 FF 5F 30               CALL        dword ptr ES:0x30[BX] 
1271    84 C0                     TEST        AL,AL 
1273    75 03                     JNE         L$129 
1275    E9 69 FE                  JMP         L$118 
1278                          L$129:
1278    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
127C    74 13                     JE          L$130 
127E    FF 76 6C                  PUSH        word ptr 0x6c[BP] 
1281    B8 00 00                  MOV         AX,App_DATA2 
1284    50                        PUSH        AX 
1285    B8 86 06                  MOV         AX,offset L$518 
1288    50                        PUSH        AX 
1289    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
128E    83 C4 06                  ADD         SP,0x0006 
1291                          L$130:
1291    83 7E 6C 00               CMP         word ptr 0x6c[BP],0x0000 
1295    74 5F                     JE          L$134 
1297    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
129A    80 BC E0 21 01            CMP         byte ptr 0x21e0[SI],0x01 
129F    75 55                     JNE         L$134 
12A1    8B 94 EA 21               MOV         DX,word ptr 0x21ea[SI] 
12A5    8B 84 EC 21               MOV         AX,word ptr 0x21ec[SI] 
12A9    85 C0                     TEST        AX,AX 
12AB    75 04                     JNE         L$131 
12AD    85 D2                     TEST        DX,DX 
12AF    74 6D                     JE          L$136 
12B1                          L$131:
12B1    8D 84 E0 1F               LEA         AX,0x1fe0[SI] 
12B5    8C DA                     MOV         DX,DS 
12B7    0E                        PUSH        CS 
12B8    E8 00 00                  CALL        bool far LoadTask::IsDownloadComplete() 
12BB    84 C0                     TEST        AL,AL 
12BD    74 5F                     JE          L$136 
12BF    89 F0                     MOV         AX,SI 
12C1    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
12C4    0E                        PUSH        CS 
12C5    E8 00 00                  CALL        void far App::FinishFileDownload() 
12C8    E9 FD 00                  JMP         L$144 
12CB                          L$132:
12CB    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
12CE    8B 84 EA 21               MOV         AX,word ptr 0x21ea[SI] 
12D2    8B 94 EC 21               MOV         DX,word ptr 0x21ec[SI] 
12D6    85 D2                     TEST        DX,DX 
12D8    75 04                     JNE         L$133 
12DA    85 C0                     TEST        AX,AX 
12DC    74 1B                     JE          L$135 
12DE                          L$133:
12DE    8B 46 5A                  MOV         AX,word ptr 0x5a[BP] 
12E1    8C DA                     MOV         DX,DS 
12E3    0E                        PUSH        CS 
12E4    E8 00 00                  CALL        bool far LoadTask::IsDownloadComplete() 
12E7    84 C0                     TEST        AL,AL 
12E9    74 0E                     JE          L$135 
12EB    89 F0                     MOV         AX,SI 
12ED    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
12F0    0E                        PUSH        CS 
12F1    E8 00 00                  CALL        void far App::FinishFileDownload() 
12F4    EB 82                     JMP         L$129 
12F6                          L$134:
12F6    E9 7C 02                  JMP         L$167 
12F9                          L$135:
12F9    31 C0                     XOR         AX,AX 
12FB    50                        PUSH        AX 
12FC    8D 84 A6 26               LEA         AX,0x26a6[SI] 
1300    FF 76 78                  PUSH        word ptr 0x78[BP] 
1303    50                        PUSH        AX 
1304    8D 84 E0 1F               LEA         AX,0x1fe0[SI] 
1308    FF 76 78                  PUSH        word ptr 0x78[BP] 
130B    50                        PUSH        AX 
130C    BB 81 06                  MOV         BX,offset L$517 
130F    B9 00 00                  MOV         CX,App_DATA2 
1312    89 F0                     MOV         AX,SI 
1314    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
1317    0E                        PUSH        CS 
1318    E8 00 00                  CALL        void far App::HandleEmptyRead( char const far *, LoadTask far &, long unsigned far &, bool ) 
131B    E9 5A FF                  JMP         L$129 
131E                          L$136:
131E    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
1321    8B 94 EA 21               MOV         DX,word ptr 0x21ea[SI] 
1325    8B 84 EC 21               MOV         AX,word ptr 0x21ec[SI] 
1329    85 C0                     TEST        AX,AX 
132B    75 21                     JNE         L$137 
132D    85 D2                     TEST        DX,DX 
132F    75 1D                     JNE         L$137 
1331    8D 84 E0 1F               LEA         AX,0x1fe0[SI] 
1335    8C DA                     MOV         DX,DS 
1337    0E                        PUSH        CS 
1338    E8 00 00                  CALL        bool far LoadTask::IsDownloadComplete() 
133B    84 C0                     TEST        AL,AL 
133D    74 0F                     JE          L$137 
133F    31 C0                     XOR         AX,AX 
1341    50                        PUSH        AX 
1342    8D 84 22 1D               LEA         AX,0x1d22[SI] 
1346    BB B3 06                  MOV         BX,offset L$519 
1349    B9 00 00                  MOV         CX,App_DATA2 
134C    EB 72                     JMP         L$143 
134E                          L$137:
134E    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
1351    8B 94 EA 21               MOV         DX,word ptr 0x21ea[SI] 
1355    8B 84 EC 21               MOV         AX,word ptr 0x21ec[SI] 
1359    85 C0                     TEST        AX,AX 
135B    75 04                     JNE         L$138 
135D    85 D2                     TEST        DX,DX 
135F    74 3A                     JE          L$141 
1361                          L$138:
1361    8B 84 24 26               MOV         AX,word ptr 0x2624[SI] 
1365    0B 84 22 26               OR          AX,word ptr 0x2622[SI] 
1369    74 0A                     JE          L$139 
136B    8B BC 22 26               MOV         DI,word ptr 0x2622[SI] 
136F    8B 9C 24 26               MOV         BX,word ptr 0x2624[SI] 
1373    EB 08                     JMP         L$140 
1375                          L$139:
1375    8B BC 1E 26               MOV         DI,word ptr 0x261e[SI] 
1379    8B 9C 20 26               MOV         BX,word ptr 0x2620[SI] 
137D                          L$140:
137D    9A 00 00 00 00            CALL        clock_ 
1382    52                        PUSH        DX 
1383    50                        PUSH        AX 
1384    53                        PUSH        BX 
1385    57                        PUSH        DI 
1386    8D 84 E0 1F               LEA         AX,0x1fe0[SI] 
138A    FF 76 78                  PUSH        word ptr 0x78[BP] 
138D    50                        PUSH        AX 
138E    BB 60 00                  MOV         BX,0x0060 
1391    8C D2                     MOV         DX,SS 
1393    8D 46 AE                  LEA         AX,-0x52[BP] 
1396    E8 00 00                  CALL        void far FormatDownloadProgress( char far *, int, LoadTask far &, long unsigned, long unsigned ) 
1399    EB 19                     JMP         L$142 
139B                          L$141:
139B    8D 84 E0 1F               LEA         AX,0x1fe0[SI] 
139F    1E                        PUSH        DS 
13A0    50                        PUSH        AX 
13A1    B8 00 00                  MOV         AX,App_DATA2 
13A4    50                        PUSH        AX 
13A5    B8 C4 06                  MOV         AX,offset L$520 
13A8    50                        PUSH        AX 
13A9    BB 60 00                  MOV         BX,0x0060 
13AC    8C D2                     MOV         DX,SS 
13AE    8D 46 AE                  LEA         AX,-0x52[BP] 
13B1    E8 00 00                  CALL        void far FormatLoadProgress( char far *, int, char const far *, LoadTask far & ) 
13B4                          L$142:
13B4    31 C0                     XOR         AX,AX 
13B6    50                        PUSH        AX 
13B7    8D 84 22 1D               LEA         AX,0x1d22[SI] 
13BB    8C D1                     MOV         CX,SS 
13BD    8D 5E AE                  LEA         BX,-0x52[BP] 
13C0                          L$143:
13C0    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
13C3    9A 00 00 00 00            CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
13C8                          L$144:
13C8    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
13CB    8B 94 EA 21               MOV         DX,word ptr 0x21ea[SI] 
13CF    8B 84 EC 21               MOV         AX,word ptr 0x21ec[SI] 
13D3    85 C0                     TEST        AX,AX 
13D5    75 04                     JNE         L$145 
13D7    85 D2                     TEST        DX,DX 
13D9    74 0A                     JE          L$146 
13DB                          L$145:
13DB    31 DB                     XOR         BX,BX 
13DD    89 F0                     MOV         AX,SI 
13DF    8C DA                     MOV         DX,DS 
13E1    0E                        PUSH        CS 
13E2    E8 00 00                  CALL        void far App::MaybeLogBulkTransferStats( bool ) 
13E5                          L$146:
13E5    E9 8D 01                  JMP         L$167 
13E8                          L$147:
13E8    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
13EC    74 3C                     JE          L$150 
13EE    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
13F1    8D 9C F0 12               LEA         BX,0x12f0[SI] 
13F5    80 7F 04 05               CMP         byte ptr 0x4[BX],0x05 
13F9    75 04                     JNE         L$148 
13FB    B0 01                     MOV         AL,0x01 
13FD    EB 02                     JMP         L$149 
13FF                          L$148:
13FF    30 C0                     XOR         AL,AL 
1401                          L$149:
1401    30 E4                     XOR         AH,AH 
1403    50                        PUSH        AX 
1404    8D 84 E0 1F               LEA         AX,0x1fe0[SI] 
1408    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
140B    0E                        PUSH        CS 
140C    E8 00 00                  CALL        bool far LoadTask::IsBusy() 
140F    30 E4                     XOR         AH,AH 
1411    50                        PUSH        AX 
1412    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
1415    8A 84 10 24               MOV         AL,byte ptr 0x2410[SI] 
1419    50                        PUSH        AX 
141A    B8 00 00                  MOV         AX,App_DATA2 
141D    50                        PUSH        AX 
141E    B8 CC 06                  MOV         AX,offset L$521 
1421    50                        PUSH        AX 
1422    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
1427    83 C4 0A                  ADD         SP,0x000a 
142A                          L$150:
142A    8D 84 E0 1F               LEA         AX,0x1fe0[SI] 
142E    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
1431    80 BC 10 24 00            CMP         byte ptr 0x2410[SI],0x00 
1436    74 61                     JE          L$156 
1438    80 BC E0 21 01            CMP         byte ptr 0x21e0[SI],0x01 
143D    75 5C                     JNE         L$157 
143F    8B 84 E2 21               MOV         AX,word ptr 0x21e2[SI] 
1443    8B 94 E4 21               MOV         DX,word ptr 0x21e4[SI] 
1447    85 D2                     TEST        DX,DX 
1449    75 37                     JNE         L$155 
144B    85 C0                     TEST        AX,AX 
144D    75 33                     JNE         L$155 
144F    36 C5 1E 00 00            LDS         BX,dword ptr SS:NetworkDriver far * far Platform::network 
1454    C4 3F                     LES         DI,dword ptr [BX] 
1456    89 D8                     MOV         AX,BX 
1458    8C DA                     MOV         DX,DS 
145A    26 FF 5D 14               CALL        dword ptr ES:0x14[DI] 
145E    84 C0                     TEST        AL,AL 
1460    74 05                     JE          L$151 
1462    BB 19 07                  MOV         BX,offset L$522 
1465    EB 03                     JMP         L$152 
1467                          L$151:
1467    BB 38 07                  MOV         BX,offset L$523 
146A                          L$152:
146A    B9 00 00                  MOV         CX,App_DATA2 
146D                          L$153:
146D    89 F0                     MOV         AX,SI 
146F    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
1472    0E                        PUSH        CS 
1473    E8 00 00                  CALL        void far App::ShowErrorPage( char const far * ) 
1476                          L$154:
1476    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
1479    C7 84 10 24 00 00         MOV         word ptr 0x2410[SI],0x0000 
147F    E9 DD 00                  JMP         L$166 
1482                          L$155:
1482    89 C3                     MOV         BX,AX 
1484    8E DA                     MOV         DS,DX 
1486    8A 07                     MOV         AL,byte ptr [BX] 
1488    3C 04                     CMP         AL,0x04 
148A    75 11                     JNE         L$158 
148C    89 D8                     MOV         AX,BX 
148E    9A 00 00 00 00            CALL        char const far * far HTTPRequest::GetStatusString() 
1493    89 C3                     MOV         BX,AX 
1495    89 D1                     MOV         CX,DX 
1497    EB D4                     JMP         L$153 
1499                          L$156:
1499    EB 5D                     JMP         L$161 
149B                          L$157:
149B    EB 27                     JMP         L$160 
149D                          L$158:
149D    3C 05                     CMP         AL,0x05 
149F    75 0B                     JNE         L$159 
14A1    89 F0                     MOV         AX,SI 
14A3    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
14A6    0E                        PUSH        CS 
14A7    E8 00 00                  CALL        void far App::ShowNoHTTPSPage() 
14AA    EB CA                     JMP         L$154 
14AC                          L$159:
14AC    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
14AF    80 BC 11 24 00            CMP         byte ptr 0x2411[SI],0x00 
14B4    74 65                     JE          L$163 
14B6    3C 03                     CMP         AL,0x03 
14B8    75 61                     JNE         L$163 
14BA    89 F0                     MOV         AX,SI 
14BC    8C DA                     MOV         DX,DS 
14BE    0E                        PUSH        CS 
14BF    E8 00 00                  CALL        void far App::ShowRequestedDownloadDialogPage() 
14C2    EB B2                     JMP         L$154 
14C4                          L$160:
14C4    80 BC E0 21 00            CMP         byte ptr 0x21e0[SI],0x00 
14C9    75 50                     JNE         L$163 
14CB    8C DA                     MOV         DX,DS 
14CD    0E                        PUSH        CS 
14CE    E8 00 00                  CALL        char const far * far LoadTask::GetURL() 
14D1    89 C3                     MOV         BX,AX 
14D3    89 D1                     MOV         CX,DX 
14D5    8C D2                     MOV         DX,SS 
14D7    8D 86 AE FD               LEA         AX,-0x252[BP] 
14DB    9A 00 00 00 00            CALL        strcpy_ 
14E0    8D 84 22 1D               LEA         AX,0x1d22[SI] 
14E4    8C D1                     MOV         CX,SS 
14E6    8D 9E AE FD               LEA         BX,-0x252[BP] 
14EA    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
14ED    9A 00 00 00 00            CALL        void far AppInterface::UpdateAddressBar( URL const far & ) 
14F2    BB 57 07                  MOV         BX,offset L$524 
14F5    E9 72 FF                  JMP         L$152 
14F8                          L$161:
14F8    8B 9C EA 21               MOV         BX,word ptr 0x21ea[SI] 
14FC    8B 94 EC 21               MOV         DX,word ptr 0x21ec[SI] 
1500    85 D2                     TEST        DX,DX 
1502    75 04                     JNE         L$162 
1504    85 DB                     TEST        BX,BX 
1506    74 15                     JE          L$164 
1508                          L$162:
1508    8C DA                     MOV         DX,DS 
150A    0E                        PUSH        CS 
150B    E8 00 00                  CALL        bool far LoadTask::IsBusy() 
150E    84 C0                     TEST        AL,AL 
1510    75 4D                     JNE         L$166 
1512    89 F0                     MOV         AX,SI 
1514    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
1517    0E                        PUSH        CS 
1518    E8 00 00                  CALL        void far App::FinishFileDownload() 
151B                          L$163:
151B    EB 42                     JMP         L$166 
151D                          L$164:
151D    8D 9C F0 12               LEA         BX,0x12f0[SI] 
1521    80 7F 04 05               CMP         byte ptr 0x4[BX],0x05 
1525    74 38                     JE          L$166 
1527    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
152B    74 10                     JE          L$165 
152D    B8 00 00                  MOV         AX,App_DATA2 
1530    50                        PUSH        AX 
1531    B8 66 07                  MOV         AX,offset L$525 
1534    50                        PUSH        AX 
1535    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
153A    83 C4 04                  ADD         SP,0x0004 
153D                          L$165:
153D    8D 84 F0 12               LEA         AX,0x12f0[SI] 
1541    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
1544    9A 00 00 00 00            CALL        void far HTMLParser::Finish() 
1549    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
154D    74 10                     JE          L$166 
154F    B8 00 00                  MOV         AX,App_DATA2 
1552    50                        PUSH        AX 
1553    B8 8F 07                  MOV         AX,offset L$526 
1556    50                        PUSH        AX 
1557    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
155C    83 C4 04                  ADD         SP,0x0004 
155F                          L$166:
155F    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
1563    74 10                     JE          L$167 
1565    B8 00 00                  MOV         AX,App_DATA2 
1568    50                        PUSH        AX 
1569    B8 B7 07                  MOV         AX,offset L$527 
156C    50                        PUSH        AX 
156D    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
1572    83 C4 04                  ADD         SP,0x0004 
1575                          L$167:
1575    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
1579    74 10                     JE          L$168 
157B    B8 00 00                  MOV         AX,App_DATA2 
157E    50                        PUSH        AX 
157F    B8 DC 07                  MOV         AX,offset L$528 
1582    50                        PUSH        AX 
1583    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
1588    83 C4 04                  ADD         SP,0x0004 
158B                          L$168:
158B    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
158E    80 BC 12 24 00            CMP         byte ptr 0x2412[SI],0x00 
1593    74 1A                     JE          L$169 
1595    8B 94 EA 21               MOV         DX,word ptr 0x21ea[SI] 
1599    8B 84 EC 21               MOV         AX,word ptr 0x21ec[SI] 
159D    85 C0                     TEST        AX,AX 
159F    75 0E                     JNE         L$169 
15A1    85 D2                     TEST        DX,DX 
15A3    75 0A                     JNE         L$169 
15A5    31 DB                     XOR         BX,BX 
15A7    89 F0                     MOV         AX,SI 
15A9    8C DA                     MOV         DX,DS 
15AB    0E                        PUSH        CS 
15AC    E8 00 00                  CALL        void far App::SetBulkTransferActive( bool ) 
15AF                          L$169:
15AF    8D 84 F8 21               LEA         AX,0x21f8[SI] 
15B3    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
15B6    0E                        PUSH        CS 
15B7    E8 00 00                  CALL        bool far LoadTask::HasContent() 
15BA    84 C0                     TEST        AL,AL 
15BC    74 04                     JE          L$170 
15BE    B3 01                     MOV         BL,0x01 
15C0    EB 02                     JMP         L$171 
15C2                          L$170:
15C2    30 DB                     XOR         BL,BL 
15C4                          L$171:
15C4    88 D9                     MOV         CL,BL 
15C6    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
15CA    74 2B                     JE          L$172 
15CC    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
15CF    FF B4 16 24               PUSH        word ptr 0x2416[SI] 
15D3    FF B4 14 24               PUSH        word ptr 0x2414[SI] 
15D7    8D 84 F8 21               LEA         AX,0x21f8[SI] 
15DB    8C DA                     MOV         DX,DS 
15DD    0E                        PUSH        CS 
15DE    E8 00 00                  CALL        bool far LoadTask::IsBusy() 
15E1    30 E4                     XOR         AH,AH 
15E3    50                        PUSH        AX 
15E4    30 FF                     XOR         BH,BH 
15E6    53                        PUSH        BX 
15E7    B8 00 00                  MOV         AX,App_DATA2 
15EA    50                        PUSH        AX 
15EB    B8 FB 07                  MOV         AX,offset L$529 
15EE    50                        PUSH        AX 
15EF    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
15F4    83 C4 0C                  ADD         SP,0x000c 
15F7                          L$172:
15F7    84 C9                     TEST        CL,CL 
15F9    75 03                     JNE         L$173 
15FB    E9 B1 01                  JMP         L$185 
15FE                          L$173:
15FE    9A 00 00 00 00            CALL        clock_ 
1603    05 C8 00                  ADD         AX,0x00c8 
1606    89 46 5E                  MOV         word ptr 0x5e[BP],AX 
1609    83 D2 00                  ADC         DX,0x0000 
160C    89 56 64                  MOV         word ptr 0x64[BP],DX 
160F    C7 46 5C 00 00            MOV         word ptr 0x5c[BP],0x0000 
1614                          L$174:
1614    B8 00 02                  MOV         AX,0x0200 
1617    50                        PUSH        AX 
1618    8D 84 B2 26               LEA         AX,0x26b2[SI] 
161C    89 46 62                  MOV         word ptr 0x62[BP],AX 
161F    8D BC F8 21               LEA         DI,0x21f8[SI] 
1623    89 C3                     MOV         BX,AX 
1625    8B 4E 78                  MOV         CX,word ptr 0x78[BP] 
1628    89 F8                     MOV         AX,DI 
162A    89 CA                     MOV         DX,CX 
162C    0E                        PUSH        CS 
162D    E8 00 00                  CALL        int unsigned far LoadTask::GetContent( char far *, int unsigned ) 
1630    89 C2                     MOV         DX,AX 
1632    85 C0                     TEST        AX,AX 
1634    74 56                     JE          L$175 
1636    01 46 5C                  ADD         word ptr 0x5c[BP],AX 
1639    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
163C    C4 8C 14 24               LES         CX,dword ptr 0x2414[SI] 
1640    89 CB                     MOV         BX,CX 
1642    26 8A 47 02               MOV         AL,byte ptr ES:0x2[BX] 
1646    24 7F                     AND         AL,0x7f 
1648    34 C0                     XOR         AL,0xc0 
164A    04 40                     ADD         AL,0x40 
164C    98                        CBW         
164D    89 C3                     MOV         BX,AX 
164F    D1 E3                     SHL         BX,0x01 
1651    D1 E3                     SHL         BX,0x01 
1653    36 C5 BF 00 00            LDS         DI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
1658    8B 1D                     MOV         BX,word ptr [DI] 
165A    89 5E 52                  MOV         word ptr 0x52[BP],BX 
165D    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
1660    89 46 50                  MOV         word ptr 0x50[BP],AX 
1663    52                        PUSH        DX 
1664    FF 76 78                  PUSH        word ptr 0x78[BP] 
1667    FF 76 62                  PUSH        word ptr 0x62[BP] 
166A    89 CB                     MOV         BX,CX 
166C    8C C1                     MOV         CX,ES 
166E    89 F8                     MOV         AX,DI 
1670    8C DA                     MOV         DX,DS 
1672    8E 5E 50                  MOV         DS,word ptr 0x50[BP] 
1675    8B 7E 52                  MOV         DI,word ptr 0x52[BP] 
1678    FF 5D 24                  CALL        dword ptr 0x24[DI] 
167B    84 C0                     TEST        AL,AL 
167D    75 2E                     JNE         L$176 
167F    8D 84 F8 21               LEA         AX,0x21f8[SI] 
1683    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
1686    0E                        PUSH        CS 
1687    E8 00 00                  CALL        void far LoadTask::Stop() 
168A    EB 21                     JMP         L$176 
168C                          L$175:
168C    B8 01 00                  MOV         AX,0x0001 
168F    50                        PUSH        AX 
1690    8D 84 AA 26               LEA         AX,0x26aa[SI] 
1694    FF 76 78                  PUSH        word ptr 0x78[BP] 
1697    50                        PUSH        AX 
1698    FF 76 78                  PUSH        word ptr 0x78[BP] 
169B    57                        PUSH        DI 
169C    BB 37 08                  MOV         BX,offset L$530 
169F    B9 00 00                  MOV         CX,App_DATA2 
16A2    89 F0                     MOV         AX,SI 
16A4    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
16A7    0E                        PUSH        CS 
16A8    E8 00 00                  CALL        void far App::HandleEmptyRead( char const far *, LoadTask far &, long unsigned far &, bool ) 
16AB    EB 39                     JMP         L$178 
16AD                          L$176:
16AD    E8 00 00                  CALL        void far PumpNetwork() 
16B0    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
16B5    C4 3F                     LES         DI,dword ptr [BX] 
16B7    89 D8                     MOV         AX,BX 
16B9    8C DA                     MOV         DX,DS 
16BB    26 FF 5D 28               CALL        dword ptr ES:0x28[DI] 
16BF    9A 00 00 00 00            CALL        clock_ 
16C4    3B 56 64                  CMP         DX,word ptr 0x64[BP] 
16C7    72 07                     JB          L$177 
16C9    75 1B                     JNE         L$178 
16CB    3B 46 5E                  CMP         AX,word ptr 0x5e[BP] 
16CE    73 16                     JAE         L$178 
16D0                          L$177:
16D0    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
16D5    C4 3F                     LES         DI,dword ptr [BX] 
16D7    89 D8                     MOV         AX,BX 
16D9    8C DA                     MOV         DX,DS 
16DB    26 FF 5D 30               CALL        dword ptr ES:0x30[DI] 
16DF    84 C0                     TEST        AL,AL 
16E1    75 03                     JNE         L$178 
16E3    E9 2E FF                  JMP         L$174 
16E6                          L$178:
16E6    83 7E 5C 00               CMP         word ptr 0x5c[BP],0x0000 
16EA    74 37                     JE          L$181 
16EC    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
16EF    80 BC F8 23 01            CMP         byte ptr 0x23f8[SI],0x01 
16F4    75 2D                     JNE         L$181 
16F6    9A 00 00 00 00            CALL        ImageDecoder far * far ImageDecoder::Get() 
16FB    89 C3                     MOV         BX,AX 
16FD    85 D2                     TEST        DX,DX 
16FF    75 04                     JNE         L$179 
1701    85 C0                     TEST        AX,AX 
1703    74 21                     JE          L$182 
1705                          L$179:
1705    8E DA                     MOV         DS,DX 
1707    8A 47 08                  MOV         AL,byte ptr 0x8[BX] 
170A    3C 04                     CMP         AL,0x04 
170C    75 18                     JNE         L$182 
170E    31 C0                     XOR         AX,AX 
1710    50                        PUSH        AX 
1711    8D 84 22 1D               LEA         AX,0x1d22[SI] 
1715    BB 3F 08                  MOV         BX,offset L$531 
1718    B9 00 00                  MOV         CX,App_DATA2 
171B                          L$180:
171B    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
171E    9A 00 00 00 00            CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
1723                          L$181:
1723    E9 14 02                  JMP         L$194 
1726                          L$182:
1726    8D BC F8 21               LEA         DI,0x21f8[SI] 
172A    89 F8                     MOV         AX,DI 
172C    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
172F    0E                        PUSH        CS 
1730    E8 00 00                  CALL        bool far LoadTask::IsDownloadComplete() 
1733    8D 94 22 1D               LEA         DX,0x1d22[SI] 
1737    89 56 66                  MOV         word ptr 0x66[BP],DX 
173A    84 C0                     TEST        AL,AL 
173C    74 4C                     JE          L$184 
173E    31 C0                     XOR         AX,AX 
1740    50                        PUSH        AX 
1741    BB 55 08                  MOV         BX,offset L$532 
1744    B9 00 00                  MOV         CX,App_DATA2 
1747    89 D0                     MOV         AX,DX 
1749    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
174C    9A 00 00 00 00            CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
1751    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
1755    D0 E8                     SHR         AL,0x01 
1757    D0 E8                     SHR         AL,0x01 
1759    24 01                     AND         AL,0x01 
175B    74 2A                     JE          L$183 
175D    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
1760    FF B4 16 24               PUSH        word ptr 0x2416[SI] 
1764    FF B4 14 24               PUSH        word ptr 0x2414[SI] 
1768    89 F8                     MOV         AX,DI 
176A    8C DA                     MOV         DX,DS 
176C    0E                        PUSH        CS 
176D    E8 00 00                  CALL        long far LoadTask::GetBytesDownloaded() 
1770    52                        PUSH        DX 
1771    50                        PUSH        AX 
1772    9A 00 00 00 00            CALL        clock_ 
1777    52                        PUSH        DX 
1778    50                        PUSH        AX 
1779    B8 00 00                  MOV         AX,App_DATA2 
177C    50                        PUSH        AX 
177D    B8 62 08                  MOV         AX,offset L$533 
1780    50                        PUSH        AX 
1781    E8 00 00                  CALL        void far NetworkStatsLog( char const far *, ... ) 
1784    83 C4 10                  ADD         SP,0x0010 
1787                          L$183:
1787    E9 B0 01                  JMP         L$194 
178A                          L$184:
178A    FF 76 78                  PUSH        word ptr 0x78[BP] 
178D    57                        PUSH        DI 
178E    B8 00 00                  MOV         AX,App_DATA2 
1791    50                        PUSH        AX 
1792    B8 95 08                  MOV         AX,offset L$534 
1795    50                        PUSH        AX 
1796    BB 40 00                  MOV         BX,0x0040 
1799    8C D2                     MOV         DX,SS 
179B    8D 46 0E                  LEA         AX,0xe[BP] 
179E    E8 00 00                  CALL        void far FormatLoadProgress( char far *, int, char const far *, LoadTask far & ) 
17A1    31 C0                     XOR         AX,AX 
17A3    50                        PUSH        AX 
17A4    8C D1                     MOV         CX,SS 
17A6    8D 5E 0E                  LEA         BX,0xe[BP] 
17A9    8B 46 66                  MOV         AX,word ptr 0x66[BP] 
17AC    E9 6C FF                  JMP         L$180 
17AF                          L$185:
17AF    8D 84 F8 21               LEA         AX,0x21f8[SI] 
17B3    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
17B6    0E                        PUSH        CS 
17B7    E8 00 00                  CALL        bool far LoadTask::IsBusy() 
17BA    84 C0                     TEST        AL,AL 
17BC    75 C9                     JNE         L$183 
17BE    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
17C2    74 1B                     JE          L$186 
17C4    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
17C7    FF B4 16 24               PUSH        word ptr 0x2416[SI] 
17CB    FF B4 14 24               PUSH        word ptr 0x2414[SI] 
17CF    B8 00 00                  MOV         AX,App_DATA2 
17D2    50                        PUSH        AX 
17D3    B8 A3 08                  MOV         AX,offset L$535 
17D6    50                        PUSH        AX 
17D7    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
17DC    83 C4 08                  ADD         SP,0x0008 
17DF                          L$186:
17DF    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
17E2    8B 94 14 24               MOV         DX,word ptr 0x2414[SI] 
17E6    8B 84 16 24               MOV         AX,word ptr 0x2416[SI] 
17EA    85 C0                     TEST        AX,AX 
17EC    75 07                     JNE         L$187 
17EE    85 D2                     TEST        DX,DX 
17F0    75 03                     JNE         L$187 
17F2    E9 2F 01                  JMP         L$193 
17F5                          L$187:
17F5    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
17F9    D0 E8                     SHR         AL,0x01 
17FB    D0 E8                     SHR         AL,0x01 
17FD    24 01                     AND         AL,0x01 
17FF    74 2C                     JE          L$189 
1801    8A 44 40                  MOV         AL,byte ptr 0x40[SI] 
1804    84 C0                     TEST        AL,AL 
1806    74 02                     JE          L$188 
1808    B0 01                     MOV         AL,0x01 
180A                          L$188:
180A    30 E4                     XOR         AH,AH 
180C    50                        PUSH        AX 
180D    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
1810    FF B4 16 24               PUSH        word ptr 0x2416[SI] 
1814    FF B4 14 24               PUSH        word ptr 0x2414[SI] 
1818    9A 00 00 00 00            CALL        clock_ 
181D    52                        PUSH        DX 
181E    50                        PUSH        AX 
181F    B8 00 00                  MOV         AX,App_DATA2 
1822    50                        PUSH        AX 
1823    B8 D5 08                  MOV         AX,offset L$536 
1826    50                        PUSH        AX 
1827    E8 00 00                  CALL        void far NetworkStatsLog( char const far *, ... ) 
182A    83 C4 0E                  ADD         SP,0x000e 
182D                          L$189:
182D    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
1830    C4 94 14 24               LES         DX,dword ptr 0x2414[SI] 
1834    89 D3                     MOV         BX,DX 
1836    26 8A 47 02               MOV         AL,byte ptr ES:0x2[BX] 
183A    24 7F                     AND         AL,0x7f 
183C    34 C0                     XOR         AL,0xc0 
183E    04 40                     ADD         AL,0x40 
1840    98                        CBW         
1841    89 C3                     MOV         BX,AX 
1843    D1 E3                     SHL         BX,0x01 
1845    D1 E3                     SHL         BX,0x01 
1847    36 C5 BF 00 00            LDS         DI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
184C    8B 1D                     MOV         BX,word ptr [DI] 
184E    89 5E 58                  MOV         word ptr 0x58[BP],BX 
1851    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
1854    89 46 50                  MOV         word ptr 0x50[BP],AX 
1857    8D 84 F8 21               LEA         AX,0x21f8[SI] 
185B    89 46 52                  MOV         word ptr 0x52[BP],AX 
185E    FF 76 78                  PUSH        word ptr 0x78[BP] 
1861    50                        PUSH        AX 
1862    89 D3                     MOV         BX,DX 
1864    8C C1                     MOV         CX,ES 
1866    89 F8                     MOV         AX,DI 
1868    8C DA                     MOV         DX,DS 
186A    8E 5E 50                  MOV         DS,word ptr 0x50[BP] 
186D    8B 7E 58                  MOV         DI,word ptr 0x58[BP] 
1870    FF 5D 28                  CALL        dword ptr 0x28[DI] 
1873    FF 76 78                  PUSH        word ptr 0x78[BP] 
1876    FF 76 52                  PUSH        word ptr 0x52[BP] 
1879    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
187C    8B 9C 14 24               MOV         BX,word ptr 0x2414[SI] 
1880    8B 8C 16 24               MOV         CX,word ptr 0x2416[SI] 
1884    89 F0                     MOV         AX,SI 
1886    8C DA                     MOV         DX,DS 
1888    9A 00 00 00 00            CALL        Node far * far Page::ProcessNextLoadTask( Node far *, LoadTask far & ) 
188D    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
1890    89 84 14 24               MOV         word ptr 0x2414[SI],AX 
1894    89 94 16 24               MOV         word ptr 0x2416[SI],DX 
1898    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
189C    D0 E8                     SHR         AL,0x01 
189E    D0 E8                     SHR         AL,0x01 
18A0    24 01                     AND         AL,0x01 
18A2    74 32                     JE          L$191 
18A4    36 A0 1C 00               MOV         AL,byte ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x1c 
18A8    98                        CBW         
18A9    50                        PUSH        AX 
18AA    8A 44 40                  MOV         AL,byte ptr 0x40[SI] 
18AD    84 C0                     TEST        AL,AL 
18AF    74 02                     JE          L$190 
18B1    B0 01                     MOV         AL,0x01 
18B3                          L$190:
18B3    30 E4                     XOR         AH,AH 
18B5    50                        PUSH        AX 
18B6    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
18B9    FF B4 16 24               PUSH        word ptr 0x2416[SI] 
18BD    FF B4 14 24               PUSH        word ptr 0x2414[SI] 
18C1    9A 00 00 00 00            CALL        clock_ 
18C6    52                        PUSH        DX 
18C7    50                        PUSH        AX 
18C8    B8 00 00                  MOV         AX,App_DATA2 
18CB    50                        PUSH        AX 
18CC    B8 10 09                  MOV         AX,offset L$537 
18CF    50                        PUSH        AX 
18D0    E8 00 00                  CALL        void far NetworkStatsLog( char const far *, ... ) 
18D3    83 C4 10                  ADD         SP,0x0010 
18D6                          L$191:
18D6    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
18D9    8B 84 14 24               MOV         AX,word ptr 0x2414[SI] 
18DD    8B 94 16 24               MOV         DX,word ptr 0x2416[SI] 
18E1    85 D2                     TEST        DX,DX 
18E3    75 3F                     JNE         L$193 
18E5    85 C0                     TEST        AX,AX 
18E7    75 3B                     JNE         L$193 
18E9    80 7C 40 00               CMP         byte ptr 0x40[SI],0x00 
18ED    74 35                     JE          L$193 
18EF    36 A0 1C 00               MOV         AL,byte ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x1c 
18F3    84 C0                     TEST        AL,AL 
18F5    74 1B                     JE          L$192 
18F7    31 C0                     XOR         AX,AX 
18F9    50                        PUSH        AX 
18FA    8B 84 46 02               MOV         AX,word ptr 0x246[SI] 
18FE    8B 94 48 02               MOV         DX,word ptr 0x248[SI] 
1902    05 22 1D                  ADD         AX,0x1d22 
1905    BB 56 09                  MOV         BX,offset L$538 
1908    B9 00 00                  MOV         CX,App_DATA2 
190B    9A 00 00 00 00            CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
1910    EB 12                     JMP         L$193 
1912                          L$192:
1912    8B 84 46 02               MOV         AX,word ptr 0x246[SI] 
1916    8B 94 48 02               MOV         DX,word ptr 0x248[SI] 
191A    05 22 1D                  ADD         AX,0x1d22 
191D    31 DB                     XOR         BX,BX 
191F    9A 00 00 00 00            CALL        void far AppInterface::ClearStatusMessage( StatusBarNode::StatusType ) 
1924                          L$193:
1924    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
1928    74 10                     JE          L$194 
192A    B8 00 00                  MOV         AX,App_DATA2 
192D    50                        PUSH        AX 
192E    B8 76 09                  MOV         AX,offset L$539 
1931    50                        PUSH        AX 
1932    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
1937    83 C4 04                  ADD         SP,0x0004 
193A                          L$194:
193A    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
193E    74 10                     JE          L$195 
1940    B8 00 00                  MOV         AX,App_DATA2 
1943    50                        PUSH        AX 
1944    B8 9D 09                  MOV         AX,offset L$540 
1947    50                        PUSH        AX 
1948    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
194D    83 C4 04                  ADD         SP,0x0004 
1950                          L$195:
1950    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
1954    74 10                     JE          L$196 
1956    B8 00 00                  MOV         AX,App_DATA2 
1959    50                        PUSH        AX 
195A    B8 BF 09                  MOV         AX,offset L$541 
195D    50                        PUSH        AX 
195E    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
1963    83 C4 04                  ADD         SP,0x0004 
1966                          L$196:
1966    E8 00 00                  CALL        void far PumpNetwork() 
1969    89 F0                     MOV         AX,SI 
196B    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
196E    9A 00 00 00 00            CALL        void far Layout::Update() 
1973    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
1977    74 20                     JE          L$197 
1979    B8 00 00                  MOV         AX,App_DATA2 
197C    50                        PUSH        AX 
197D    B8 E3 09                  MOV         AX,offset L$542 
1980    50                        PUSH        AX 
1981    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
1986    83 C4 04                  ADD         SP,0x0004 
1989    B8 00 00                  MOV         AX,App_DATA2 
198C    50                        PUSH        AX 
198D    B8 06 0A                  MOV         AX,offset L$543 
1990    50                        PUSH        AX 
1991    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
1996    83 C4 04                  ADD         SP,0x0004 
1999                          L$197:
1999    E8 00 00                  CALL        void far PumpNetwork() 
199C    8D 84 E0 02               LEA         AX,0x2e0[SI] 
19A0    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
19A3    9A 00 00 00 00            CALL        void far PageRenderer::Update() 
19A8    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
19AC    74 20                     JE          L$198 
19AE    B8 00 00                  MOV         AX,App_DATA2 
19B1    50                        PUSH        AX 
19B2    B8 2C 0A                  MOV         AX,offset L$544 
19B5    50                        PUSH        AX 
19B6    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
19BB    83 C4 04                  ADD         SP,0x0004 
19BE    B8 00 00                  MOV         AX,App_DATA2 
19C1    50                        PUSH        AX 
19C2    B8 51 0A                  MOV         AX,offset L$545 
19C5    50                        PUSH        AX 
19C6    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
19CB    83 C4 04                  ADD         SP,0x0004 
19CE                          L$198:
19CE    E8 00 00                  CALL        void far PumpNetwork() 
19D1    8D 84 22 1D               LEA         AX,0x1d22[SI] 
19D5    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
19D8    9A 00 00 00 00            CALL        void far AppInterface::Update() 
19DD    89 F0                     MOV         AX,SI 
19DF    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
19E2    0E                        PUSH        CS 
19E3    E8 00 00                  CALL        void far App::UpdateIdleNetwork() 
19E6    31 DB                     XOR         BX,BX 
19E8    89 F0                     MOV         AX,SI 
19EA    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
19ED    0E                        PUSH        CS 
19EE    E8 00 00                  CALL        void far App::MaybeLogLoopNetStats( bool ) 
19F1    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
19F5    75 03                     JNE         L$200 
19F7                          L$199:
19F7    E9 0B F4                  JMP         L$89 
19FA                          L$200:
19FA    B8 00 00                  MOV         AX,App_DATA2 
19FD    50                        PUSH        AX 
19FE    B8 71 0A                  MOV         AX,offset L$546 
1A01    50                        PUSH        AX 
1A02    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
1A07    83 C4 04                  ADD         SP,0x0004 
1A0A    C6 46 7A 00               MOV         byte ptr 0x7a[BP],0x00 
1A0E    EB E7                     JMP         L$199 
1A10                          L$201:
1A10    8D 66 7C                  LEA         SP,0x7c[BP] 
1A13    5D                        POP         BP 
1A14    5F                        POP         DI 
1A15    5E                        POP         SI 
1A16    59                        POP         CX 
1A17    CA 04 00                  RETF        0x0004 

Routine Size: 4810 bytes,    Routine Base: App_TEXT + 0750

1A1A                          void far LoadTask::Load( HTTPRequest::RequestType, char const far *, HTTPOptions far * ):
1A1A    51                        PUSH        CX 
1A1B    56                        PUSH        SI 
1A1C    57                        PUSH        DI 
1A1D    55                        PUSH        BP 
1A1E    89 E5                     MOV         BP,SP 
1A20    83 EC 16                  SUB         SP,0x0016 
1A23    50                        PUSH        AX 
1A24    52                        PUSH        DX 
1A25    88 5E FE                  MOV         byte ptr -0x2[BP],BL 
1A28    8B 76 0C                  MOV         SI,word ptr 0xc[BP] 
1A2B    0E                        PUSH        CS 
1A2C    E8 00 00                  CALL        void far LoadTask::Stop() 
1A2F    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
1A32    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
1A35    C7 87 0E 02 00 00         MOV         word ptr 0x20e[BX],0x0000 
1A3B    C7 87 10 02 00 00         MOV         word ptr 0x210[BX],0x0000 
1A41    C7 87 12 02 00 00         MOV         word ptr 0x212[BX],0x0000 
1A47    C7 87 14 02 00 00         MOV         word ptr 0x214[BX],0x0000 
1A4D    C6 87 16 02 00            MOV         byte ptr 0x216[BX],0x00 
1A52    89 F3                     MOV         BX,SI 
1A54    8B 4E 0E                  MOV         CX,word ptr 0xe[BP] 
1A57    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
1A5A    8C DA                     MOV         DX,DS 
1A5C    9A 00 00 00 00            CALL        strcpy_ 
1A61    BB 90 0A                  MOV         BX,offset L$547 
1A64    B9 00 00                  MOV         CX,App_DATA2 
1A67    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
1A6A    8B 56 E6                  MOV         DX,word ptr -0x1a[BP] 
1A6D    9A 00 00 00 00            CALL        strstr_ 
1A72    3B 56 E6                  CMP         DX,word ptr -0x1a[BP] 
1A75    75 13                     JNE         L$203 
1A77    3B 46 E8                  CMP         AX,word ptr -0x18[BP] 
1A7A    75 0E                     JNE         L$203 
1A7C                          L$202:
1A7C    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
1A7F    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
1A82    C6 87 00 02 01            MOV         byte ptr 0x200[BX],0x01 
1A87    E9 50 01                  JMP         L$212 
1A8A                          L$203:
1A8A    BB 98 0A                  MOV         BX,offset L$548 
1A8D    B9 00 00                  MOV         CX,App_DATA2 
1A90    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
1A93    8B 56 E6                  MOV         DX,word ptr -0x1a[BP] 
1A96    9A 00 00 00 00            CALL        strstr_ 
1A9B    8B 7E E8                  MOV         DI,word ptr -0x18[BP] 
1A9E    83 C7 07                  ADD         DI,0x0007 
1AA1    3B 56 E6                  CMP         DX,word ptr -0x1a[BP] 
1AA4    75 30                     JNE         L$204 
1AA6    3B 46 E8                  CMP         AX,word ptr -0x18[BP] 
1AA9    75 2B                     JNE         L$204 
1AAB    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
1AAE    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
1AB1    C6 87 00 02 00            MOV         byte ptr 0x200[BX],0x00 
1AB6    BB A0 0A                  MOV         BX,offset L$549 
1AB9    B9 00 00                  MOV         CX,App_DATA2 
1ABC    89 F8                     MOV         AX,DI 
1ABE    8C DA                     MOV         DX,DS 
1AC0    9A 00 00 00 00            CALL        fopen_ 
1AC5    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
1AC8    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
1ACB    89 87 02 02               MOV         word ptr 0x202[BX],AX 
1ACF    89 97 04 02               MOV         word ptr 0x204[BX],DX 
1AD3    E9 04 01                  JMP         L$212 
1AD6                          L$204:
1AD6    BB A3 0A                  MOV         BX,offset L$550 
1AD9    B9 00 00                  MOV         CX,App_DATA2 
1ADC    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
1ADF    8B 56 E6                  MOV         DX,word ptr -0x1a[BP] 
1AE2    9A 00 00 00 00            CALL        strstr_ 
1AE7    3B 56 E6                  CMP         DX,word ptr -0x1a[BP] 
1AEA    75 20                     JNE         L$205 
1AEC    3B 46 E8                  CMP         AX,word ptr -0x18[BP] 
1AEF    75 1B                     JNE         L$205 
1AF1    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
1AF4    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
1AF7    C6 87 00 02 01            MOV         byte ptr 0x200[BX],0x01 
1AFC    83 C3 05                  ADD         BX,0x0005 
1AFF    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
1B02    05 04 00                  ADD         AX,0x0004 
1B05    8C D9                     MOV         CX,DS 
1B07    8C DA                     MOV         DX,DS 
1B09    E9 C9 00                  JMP         L$211 
1B0C                          L$205:
1B0C    BB AC 0A                  MOV         BX,offset L$551 
1B0F    B9 00 00                  MOV         CX,App_DATA2 
1B12    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
1B15    8B 56 E6                  MOV         DX,word ptr -0x1a[BP] 
1B18    9A 00 00 00 00            CALL        strstr_ 
1B1D    85 D2                     TEST        DX,DX 
1B1F    74 03                     JE          L$207 
1B21                          L$206:
1B21    E9 58 FF                  JMP         L$202 
1B24                          L$207:
1B24    85 C0                     TEST        AX,AX 
1B26    75 F9                     JNE         L$206 
1B28    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
1B2B    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
1B2E    C6 87 00 02 00            MOV         byte ptr 0x200[BX],0x00 
1B33    BB B0 0A                  MOV         BX,offset L$552 
1B36    B9 00 00                  MOV         CX,App_DATA2 
1B39    89 F0                     MOV         AX,SI 
1B3B    8B 56 0E                  MOV         DX,word ptr 0xe[BP] 
1B3E    9A 00 00 00 00            CALL        fopen_ 
1B43    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
1B46    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
1B49    89 87 02 02               MOV         word ptr 0x202[BX],AX 
1B4D    89 97 04 02               MOV         word ptr 0x204[BX],DX 
1B51    8B 97 02 02               MOV         DX,word ptr 0x202[BX] 
1B55    8B 87 04 02               MOV         AX,word ptr 0x204[BX] 
1B59    85 C0                     TEST        AX,AX 
1B5B    75 04                     JNE         L$208 
1B5D    85 D2                     TEST        DX,DX 
1B5F    74 1C                     JE          L$209 
1B61                          L$208:
1B61    BB B3 0A                  MOV         BX,offset L$553 
1B64    B9 00 00                  MOV         CX,App_DATA2 
1B67    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
1B6A    8C DA                     MOV         DX,DS 
1B6C    9A 00 00 00 00            CALL        strcpy_ 
1B71    89 F3                     MOV         BX,SI 
1B73    8B 4E 0E                  MOV         CX,word ptr 0xe[BP] 
1B76    89 F8                     MOV         AX,DI 
1B78    8B 56 E6                  MOV         DX,word ptr -0x1a[BP] 
1B7B    EB 58                     JMP         L$211 
1B7D                          L$209:
1B7D    8E 5E 0E                  MOV         DS,word ptr 0xe[BP] 
1B80    8A 04                     MOV         AL,byte ptr [SI] 
1B82    3C 41                     CMP         AL,0x41 
1B84    72 26                     JB          L$210 
1B86    3C 7A                     CMP         AL,0x7a 
1B88    77 22                     JA          L$210 
1B8A    80 7C 01 3A               CMP         byte ptr 0x1[SI],0x3a 
1B8E    75 1C                     JNE         L$210 
1B90    80 7C 02 5C               CMP         byte ptr 0x2[SI],0x5c 
1B94    75 16                     JNE         L$210 
1B96    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
1B99    C6 87 00 02 00            MOV         byte ptr 0x200[BX],0x00 
1B9E    C7 87 02 02 00 00         MOV         word ptr 0x202[BX],0x0000 
1BA4    C7 87 04 02 00 00         MOV         word ptr 0x204[BX],0x0000 
1BAA    EB 2E                     JMP         L$212 
1BAC                          L$210:
1BAC    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
1BAF    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
1BB2    C6 87 00 02 01            MOV         byte ptr 0x200[BX],0x01 
1BB7    BB BB 0A                  MOV         BX,offset L$554 
1BBA    B9 00 00                  MOV         CX,App_DATA2 
1BBD    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
1BC0    8C DA                     MOV         DX,DS 
1BC2    9A 00 00 00 00            CALL        strcpy_ 
1BC7    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
1BCA    05 07 00                  ADD         AX,0x0007 
1BCD    89 F3                     MOV         BX,SI 
1BCF    8B 4E 0E                  MOV         CX,word ptr 0xe[BP] 
1BD2    8B 56 E6                  MOV         DX,word ptr -0x1a[BP] 
1BD5                          L$211:
1BD5    9A 00 00 00 00            CALL        strcpy_ 
1BDA                          L$212:
1BDA    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
1BDD    89 5E FA                  MOV         word ptr -0x6[BP],BX 
1BE0    8B 46 E6                  MOV         AX,word ptr -0x1a[BP] 
1BE3    89 46 F6                  MOV         word ptr -0xa[BP],AX 
1BE6    8E D8                     MOV         DS,AX 
1BE8    EB 01                     JMP         L$214 
1BEA                          L$213:
1BEA    43                        INC         BX 
1BEB                          L$214:
1BEB    8A 07                     MOV         AL,byte ptr [BX] 
1BED    84 C0                     TEST        AL,AL 
1BEF    74 09                     JE          L$215 
1BF1    3C 5C                     CMP         AL,0x5c 
1BF3    75 F5                     JNE         L$213 
1BF5    C6 07 2F                  MOV         byte ptr [BX],0x2f 
1BF8    EB F0                     JMP         L$213 
1BFA                          L$215:
1BFA    BB C3 0A                  MOV         BX,offset L$555 
1BFD    B9 00 00                  MOV         CX,App_DATA2 
1C00    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
1C03    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
1C06    9A 00 00 00 00            CALL        strstr_ 
1C0B    85 D2                     TEST        DX,DX 
1C0D    75 04                     JNE         L$216 
1C0F    85 C0                     TEST        AX,AX 
1C11    74 0D                     JE          L$217 
1C13                          L$216:
1C13    89 C3                     MOV         BX,AX 
1C15    43                        INC         BX 
1C16    43                        INC         BX 
1C17    89 D1                     MOV         CX,DX 
1C19    9A 00 00 00 00            CALL        strcpy_ 
1C1E    EB DA                     JMP         L$215 
1C20                          L$217:
1C20    BB C7 0A                  MOV         BX,offset L$556 
1C23    B9 00 00                  MOV         CX,App_DATA2 
1C26    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
1C29    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
1C2C    9A 00 00 00 00            CALL        strstr_ 
1C31    89 46 FC                  MOV         word ptr -0x4[BP],AX 
1C34    89 D7                     MOV         DI,DX 
1C36    BB CC 0A                  MOV         BX,offset L$557 
1C39    B9 00 00                  MOV         CX,App_DATA2 
1C3C    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
1C3F    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
1C42    9A 00 00 00 00            CALL        strstr_ 
1C47    89 46 F2                  MOV         word ptr -0xe[BP],AX 
1C4A    85 D2                     TEST        DX,DX 
1C4C    75 04                     JNE         L$218 
1C4E    85 C0                     TEST        AX,AX 
1C50    74 06                     JE          L$219 
1C52                          L$218:
1C52    05 03 00                  ADD         AX,0x0003 
1C55    89 46 F2                  MOV         word ptr -0xe[BP],AX 
1C58                          L$219:
1C58    85 FF                     TEST        DI,DI 
1C5A    75 06                     JNE         L$220 
1C5C    83 7E FC 00               CMP         word ptr -0x4[BP],0x0000 
1C60    74 23                     JE          L$222 
1C62                          L$220:
1C62    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
1C65    3B 46 FA                  CMP         AX,word ptr -0x6[BP] 
1C68    76 1B                     JBE         L$222 
1C6A    89 7E F4                  MOV         word ptr -0xc[BP],DI 
1C6D    89 C6                     MOV         SI,AX 
1C6F    4E                        DEC         SI 
1C70    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
1C73                          L$221:
1C73    3B 76 FA                  CMP         SI,word ptr -0x6[BP] 
1C76    76 0F                     JBE         L$223 
1C78    80 3C 2F                  CMP         byte ptr [SI],0x2f 
1C7B    74 0A                     JE          L$223 
1C7D    3B 76 F2                  CMP         SI,word ptr -0xe[BP] 
1C80    76 05                     JBE         L$223 
1C82    4E                        DEC         SI 
1C83    EB EE                     JMP         L$221 
1C85                          L$222:
1C85    EB 6A                     JMP         L$227 
1C87                          L$223:
1C87    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
1C8A    80 3C 2F                  CMP         byte ptr [SI],0x2f 
1C8D    75 05                     JNE         L$224 
1C8F    3B 76 FA                  CMP         SI,word ptr -0x6[BP] 
1C92    77 34                     JA          L$226 
1C94                          L$224:
1C94    85 FF                     TEST        DI,DI 
1C96    75 06                     JNE         L$225 
1C98    83 7E FC 00               CMP         word ptr -0x4[BP],0x0000 
1C9C    74 53                     JE          L$227 
1C9E                          L$225:
1C9E    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
1CA1    83 C3 03                  ADD         BX,0x0003 
1CA4    89 F9                     MOV         CX,DI 
1CA6    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
1CA9    89 FA                     MOV         DX,DI 
1CAB    9A 00 00 00 00            CALL        strcpy_ 
1CB0    BB D5 0A                  MOV         BX,offset L$559 
1CB3    B9 00 00                  MOV         CX,App_DATA2 
1CB6    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
1CB9    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
1CBC    9A 00 00 00 00            CALL        strstr_ 
1CC1    89 46 FC                  MOV         word ptr -0x4[BP],AX 
1CC4    89 D7                     MOV         DI,DX 
1CC6    EB CC                     JMP         L$224 
1CC8                          L$226:
1CC8    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
1CCB    83 C3 03                  ADD         BX,0x0003 
1CCE    89 F9                     MOV         CX,DI 
1CD0    89 F0                     MOV         AX,SI 
1CD2    8C DA                     MOV         DX,DS 
1CD4    9A 00 00 00 00            CALL        strcpy_ 
1CD9    BB D0 0A                  MOV         BX,offset L$558 
1CDC    B9 00 00                  MOV         CX,App_DATA2 
1CDF    89 F0                     MOV         AX,SI 
1CE1    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
1CE4    9A 00 00 00 00            CALL        strstr_ 
1CE9    89 46 FC                  MOV         word ptr -0x4[BP],AX 
1CEC    89 D7                     MOV         DI,DX 
1CEE    E9 67 FF                  JMP         L$219 
1CF1                          L$227:
1CF1    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
1CF4    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
1CF7    89 46 F8                  MOV         word ptr -0x8[BP],AX 
1CFA    16                        PUSH        SS 
1CFB    07                        POP         ES 
1CFC    EB 01                     JMP         L$229 
1CFE                          L$228:
1CFE    43                        INC         BX 
1CFF                          L$229:
1CFF    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
1D02    80 3F 00                  CMP         byte ptr [BX],0x00 
1D05    74 49                     JE          L$233 
1D07    89 5E F0                  MOV         word ptr -0x10[BP],BX 
1D0A    8C D9                     MOV         CX,DS 
1D0C    8D 7E EA                  LEA         DI,-0x16[BP] 
1D0F    16                        PUSH        SS 
1D10    1F                        POP         DS 
1D11    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
1D14    A5                        MOVSW       
1D15    A5                        MOVSW       
1D16    A4                        MOVSB       
1D17    8E D9                     MOV         DS,CX 
1D19    80 3F 26                  CMP         byte ptr [BX],0x26 
1D1C    75 E0                     JNE         L$228 
1D1E    31 F6                     XOR         SI,SI 
1D20    8E D9                     MOV         DS,CX 
1D22    EB 0F                     JMP         L$232 
1D24                          L$230:
1D24    30 E4                     XOR         AH,AH 
1D26    89 C2                     MOV         DX,AX 
1D28                          L$231:
1D28    3A 52 EA                  CMP         DL,byte ptr -0x16[BP+SI] 
1D2B    75 D1                     JNE         L$228 
1D2D    46                        INC         SI 
1D2E    83 FE 04                  CMP         SI,0x0004 
1D31    7D 1F                     JGE         L$234 
1D33                          L$232:
1D33    8B 7E F0                  MOV         DI,word ptr -0x10[BP] 
1D36    01 F7                     ADD         DI,SI 
1D38    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
1D3B    84 C0                     TEST        AL,AL 
1D3D    74 BF                     JE          L$228 
1D3F    3C 41                     CMP         AL,0x41 
1D41    72 E1                     JB          L$230 
1D43    3C 5A                     CMP         AL,0x5a 
1D45    77 DD                     JA          L$230 
1D47    30 E4                     XOR         AH,AH 
1D49    89 C2                     MOV         DX,AX 
1D4B    83 C2 20                  ADD         DX,0x0020 
1D4E    EB D8                     JMP         L$231 
1D50                          L$233:
1D50    EB 21                     JMP         L$235 
1D52                          L$234:
1D52    8D 77 05                  LEA         SI,0x5[BX] 
1D55    89 F0                     MOV         AX,SI 
1D57    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
1D5A    9A 00 00 00 00            CALL        strlen_ 
1D5F    40                        INC         AX 
1D60    50                        PUSH        AX 
1D61    8D 47 01                  LEA         AX,0x1[BX] 
1D64    89 F3                     MOV         BX,SI 
1D66    8B 4E F8                  MOV         CX,word ptr -0x8[BP] 
1D69    89 CA                     MOV         DX,CX 
1D6B    9A 00 00 00 00            CALL        memmove_ 
1D70    E9 7E FF                  JMP         L$227 
1D73                          L$235:
1D73    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
1D77    D0 E8                     SHR         AL,0x01 
1D79    D0 E8                     SHR         AL,0x01 
1D7B    24 01                     AND         AL,0x01 
1D7D    74 31                     JE          L$236 
1D7F    FF 76 E6                  PUSH        word ptr -0x1a[BP] 
1D82    FF 76 E8                  PUSH        word ptr -0x18[BP] 
1D85    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
1D88    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
1D8B    8A 87 00 02               MOV         AL,byte ptr 0x200[BX] 
1D8F    98                        CBW         
1D90    50                        PUSH        AX 
1D91    9A 00 00 00 00            CALL        clock_ 
1D96    52                        PUSH        DX 
1D97    50                        PUSH        AX 
1D98    89 D8                     MOV         AX,BX 
1D9A    8B 56 E6                  MOV         DX,word ptr -0x1a[BP] 
1D9D    E8 00 00                  CALL        char const far * far NetworkStatsTaskName( LoadTask far * ) 
1DA0    52                        PUSH        DX 
1DA1    50                        PUSH        AX 
1DA2    B8 00 00                  MOV         AX,App_DATA2 
1DA5    50                        PUSH        AX 
1DA6    B8 DA 0A                  MOV         AX,offset L$560 
1DA9    50                        PUSH        AX 
1DAA    E8 00 00                  CALL        void far NetworkStatsLog( char const far *, ... ) 
1DAD    83 C4 12                  ADD         SP,0x0012 
1DB0                          L$236:
1DB0    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
1DB3    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
1DB6    80 BF 00 02 01            CMP         byte ptr 0x200[BX],0x01 
1DBB    74 03                     JE          L$237 
1DBD    E9 86 00                  JMP         L$239 
1DC0                          L$237:
1DC0    36 C5 1E 00 00            LDS         BX,dword ptr SS:NetworkDriver far * far Platform::network 
1DC5    C4 37                     LES         SI,dword ptr [BX] 
1DC7    89 D8                     MOV         AX,BX 
1DC9    8C DA                     MOV         DX,DS 
1DCB    26 FF 5C 24               CALL        dword ptr ES:0x24[SI] 
1DCF    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
1DD2    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
1DD5    89 87 02 02               MOV         word ptr 0x202[BX],AX 
1DD9    89 97 04 02               MOV         word ptr 0x204[BX],DX 
1DDD    8B 87 02 02               MOV         AX,word ptr 0x202[BX] 
1DE1    85 D2                     TEST        DX,DX 
1DE3    75 04                     JNE         L$238 
1DE5    85 C0                     TEST        AX,AX 
1DE7    74 5D                     JE          L$239 
1DE9                          L$238:
1DE9    FF 76 12                  PUSH        word ptr 0x12[BP] 
1DEC    FF 76 10                  PUSH        word ptr 0x10[BP] 
1DEF    1E                        PUSH        DS 
1DF0    53                        PUSH        BX 
1DF1    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
1DF4    98                        CBW         
1DF5    8B 97 02 02               MOV         DX,word ptr 0x202[BX] 
1DF9    8B B7 04 02               MOV         SI,word ptr 0x204[BX] 
1DFD    89 C3                     MOV         BX,AX 
1DFF    89 D0                     MOV         AX,DX 
1E01    89 F2                     MOV         DX,SI 
1E03    9A 00 00 00 00            CALL        void far HTTPRequest::Open( HTTPRequest::RequestType, char far *, HTTPOptions far * ) 
1E08    36 A0 00 00               MOV         AL,byte ptr SS:AppConfig far App::config 
1E0C    D0 E8                     SHR         AL,0x01 
1E0E    24 01                     AND         AL,0x01 
1E10    74 34                     JE          L$239 
1E12    36 A1 00 00               MOV         AX,word ptr SS:App far * far App::app 
1E16    36 8B 16 02 00            MOV         DX,word ptr SS:App far * far App::app+0x2 
1E1B    05 E0 1F                  ADD         AX,0x1fe0 
1E1E    3B 56 E6                  CMP         DX,word ptr -0x1a[BP] 
1E21    75 23                     JNE         L$239 
1E23    3B 46 E8                  CMP         AX,word ptr -0x18[BP] 
1E26    75 1E                     JNE         L$239 
1E28    BB 06 0B                  MOV         BX,offset L$561 
1E2B    B9 00 00                  MOV         CX,App_DATA2 
1E2E    B8 09 0B                  MOV         AX,offset L$562 
1E31    89 CA                     MOV         DX,CX 
1E33    9A 00 00 00 00            CALL        fopen_ 
1E38    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
1E3B    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
1E3E    89 87 06 02               MOV         word ptr 0x206[BX],AX 
1E42    89 97 08 02               MOV         word ptr 0x208[BX],DX 
1E46                          L$239:
1E46    89 EC                     MOV         SP,BP 
1E48                          L$240:
1E48    5D                        POP         BP 
1E49    5F                        POP         DI 
1E4A    5E                        POP         SI 
1E4B    59                        POP         CX 
1E4C    CA 08 00                  RETF        0x0008 

Routine Size: 1077 bytes,    Routine Base: App_TEXT + 1A1A

1E4F                          void far LoadTask::Stop():
1E4F    53                        PUSH        BX 
1E50    51                        PUSH        CX 
1E51    56                        PUSH        SI 
1E52    57                        PUSH        DI 
1E53    55                        PUSH        BP 
1E54    89 E5                     MOV         BP,SP 
1E56    83 EC 06                  SUB         SP,0x0006 
1E59    89 C6                     MOV         SI,AX 
1E5B    89 56 FE                  MOV         word ptr -0x2[BP],DX 
1E5E    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
1E62    D0 E8                     SHR         AL,0x01 
1E64    D0 E8                     SHR         AL,0x01 
1E66    24 01                     AND         AL,0x01 
1E68    74 72                     JE          L$244 
1E6A    8E DA                     MOV         DS,DX 
1E6C    80 BC 00 02 01            CMP         byte ptr 0x200[SI],0x01 
1E71    75 23                     JNE         L$242 
1E73    8B 94 02 02               MOV         DX,word ptr 0x202[SI] 
1E77    8B 84 04 02               MOV         AX,word ptr 0x204[SI] 
1E7B    85 C0                     TEST        AX,AX 
1E7D    75 04                     JNE         L$241 
1E7F    85 D2                     TEST        DX,DX 
1E81    74 13                     JE          L$242 
1E83                          L$241:
1E83    89 D0                     MOV         AX,DX 
1E85    8B 94 04 02               MOV         DX,word ptr 0x204[SI] 
1E89    9A 00 00 00 00            CALL        char const far * far HTTPRequest::GetStatusString() 
1E8E    89 D7                     MOV         DI,DX 
1E90    89 C2                     MOV         DX,AX 
1E92    89 F8                     MOV         AX,DI 
1E94    EB 06                     JMP         L$243 
1E96                          L$242:
1E96    BA 12 0B                  MOV         DX,offset L$563 
1E99    B8 00 00                  MOV         AX,App_DATA2 
1E9C                          L$243:
1E9C    50                        PUSH        AX 
1E9D    52                        PUSH        DX 
1E9E    89 F0                     MOV         AX,SI 
1EA0    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
1EA3    0E                        PUSH        CS 
1EA4    E8 00 00                  CALL        long far LoadTask::GetContentSize() 
1EA7    52                        PUSH        DX 
1EA8    50                        PUSH        AX 
1EA9    89 F0                     MOV         AX,SI 
1EAB    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
1EAE    0E                        PUSH        CS 
1EAF    E8 00 00                  CALL        long far LoadTask::GetBytesDownloaded() 
1EB2    52                        PUSH        DX 
1EB3    50                        PUSH        AX 
1EB4    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1EB7    8A 84 00 02               MOV         AL,byte ptr 0x200[SI] 
1EBB    98                        CBW         
1EBC    50                        PUSH        AX 
1EBD    9A 00 00 00 00            CALL        clock_ 
1EC2    52                        PUSH        DX 
1EC3    50                        PUSH        AX 
1EC4    89 F0                     MOV         AX,SI 
1EC6    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
1EC9    E8 00 00                  CALL        char const far * far NetworkStatsTaskName( LoadTask far * ) 
1ECC    52                        PUSH        DX 
1ECD    50                        PUSH        AX 
1ECE    B8 00 00                  MOV         AX,App_DATA2 
1ED1    50                        PUSH        AX 
1ED2    B8 18 0B                  MOV         AX,offset L$564 
1ED5    50                        PUSH        AX 
1ED6    E8 00 00                  CALL        void far NetworkStatsLog( char const far *, ... ) 
1ED9    83 C4 1A                  ADD         SP,0x001a 
1EDC                          L$244:
1EDC    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1EDF    80 BC 00 02 01            CMP         byte ptr 0x200[SI],0x01 
1EE4    74 03                     JE          L$246 
1EE6                          L$245:
1EE6    E9 7F 00                  JMP         L$252 
1EE9                          L$246:
1EE9    8B 84 02 02               MOV         AX,word ptr 0x202[SI] 
1EED    8B 94 04 02               MOV         DX,word ptr 0x204[SI] 
1EF1    85 D2                     TEST        DX,DX 
1EF3    75 04                     JNE         L$247 
1EF5    85 C0                     TEST        AX,AX 
1EF7    74 ED                     JE          L$245 
1EF9                          L$247:
1EF9    89 C7                     MOV         DI,AX 
1EFB    8E DA                     MOV         DS,DX 
1EFD    8B 85 92 08               MOV         AX,word ptr 0x892[DI] 
1F01    8B 95 94 08               MOV         DX,word ptr 0x894[DI] 
1F05    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1F08    89 84 0E 02               MOV         word ptr 0x20e[SI],AX 
1F0C    89 94 10 02               MOV         word ptr 0x210[SI],DX 
1F10    C5 BC 02 02               LDS         DI,dword ptr 0x202[SI] 
1F14    8B 95 8E 08               MOV         DX,word ptr 0x88e[DI] 
1F18    8B 85 90 08               MOV         AX,word ptr 0x890[DI] 
1F1C    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1F1F    89 94 12 02               MOV         word ptr 0x212[SI],DX 
1F23    89 84 14 02               MOV         word ptr 0x214[SI],AX 
1F27    C5 BC 02 02               LDS         DI,dword ptr 0x202[SI] 
1F2B    8A 05                     MOV         AL,byte ptr [DI] 
1F2D    3C 03                     CMP         AL,0x03 
1F2F    74 2A                     JE          L$249 
1F31    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1F34    8B 84 14 02               MOV         AX,word ptr 0x214[SI] 
1F38    85 C0                     TEST        AX,AX 
1F3A    7F 09                     JG          L$248 
1F3C    75 21                     JNE         L$250 
1F3E    83 BC 12 02 00            CMP         word ptr 0x212[SI],0x0000 
1F43    76 1A                     JBE         L$250 
1F45                          L$248:
1F45    8B 94 0E 02               MOV         DX,word ptr 0x20e[SI] 
1F49    8B 84 10 02               MOV         AX,word ptr 0x210[SI] 
1F4D    3B 84 14 02               CMP         AX,word ptr 0x214[SI] 
1F51    7F 08                     JG          L$249 
1F53    75 0A                     JNE         L$250 
1F55    3B 94 12 02               CMP         DX,word ptr 0x212[SI] 
1F59    72 04                     JB          L$250 
1F5B                          L$249:
1F5B    B0 01                     MOV         AL,0x01 
1F5D    EB 02                     JMP         L$251 
1F5F                          L$250:
1F5F    30 C0                     XOR         AL,AL 
1F61                          L$251:
1F61    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1F64    88 84 16 02               MOV         byte ptr 0x216[SI],AL 
1F68                          L$252:
1F68    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1F6B    8B 94 06 02               MOV         DX,word ptr 0x206[SI] 
1F6F    8B 84 08 02               MOV         AX,word ptr 0x208[SI] 
1F73    85 C0                     TEST        AX,AX 
1F75    75 04                     JNE         L$253 
1F77    85 D2                     TEST        DX,DX 
1F79    74 1A                     JE          L$254 
1F7B                          L$253:
1F7B    89 D0                     MOV         AX,DX 
1F7D    8B 94 08 02               MOV         DX,word ptr 0x208[SI] 
1F81    9A 00 00 00 00            CALL        fclose_ 
1F86    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1F89    C7 84 06 02 00 00         MOV         word ptr 0x206[SI],0x0000 
1F8F    C7 84 08 02 00 00         MOV         word ptr 0x208[SI],0x0000 
1F95                          L$254:
1F95    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1F98    8B 94 0A 02               MOV         DX,word ptr 0x20a[SI] 
1F9C    8B 84 0C 02               MOV         AX,word ptr 0x20c[SI] 
1FA0    85 C0                     TEST        AX,AX 
1FA2    75 04                     JNE         L$255 
1FA4    85 D2                     TEST        DX,DX 
1FA6    74 1A                     JE          L$256 
1FA8                          L$255:
1FA8    89 D0                     MOV         AX,DX 
1FAA    8B 94 0C 02               MOV         DX,word ptr 0x20c[SI] 
1FAE    9A 00 00 00 00            CALL        fclose_ 
1FB3    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1FB6    C7 84 0A 02 00 00         MOV         word ptr 0x20a[SI],0x0000 
1FBC    C7 84 0C 02 00 00         MOV         word ptr 0x20c[SI],0x0000 
1FC2                          L$256:
1FC2    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1FC5    8A 84 00 02               MOV         AL,byte ptr 0x200[SI] 
1FC9    3C 01                     CMP         AL,0x01 
1FCB    74 2D                     JE          L$261 
1FCD    84 C0                     TEST        AL,AL 
1FCF    74 03                     JE          L$258 
1FD1                          L$257:
1FD1    E9 14 E7                  JMP         L$45 
1FD4                          L$258:
1FD4    8B 84 02 02               MOV         AX,word ptr 0x202[SI] 
1FD8    8B 94 04 02               MOV         DX,word ptr 0x204[SI] 
1FDC    85 D2                     TEST        DX,DX 
1FDE    75 04                     JNE         L$259 
1FE0    85 C0                     TEST        AX,AX 
1FE2    74 ED                     JE          L$257 
1FE4                          L$259:
1FE4    9A 00 00 00 00            CALL        fclose_ 
1FE9                          L$260:
1FE9    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1FEC    C7 84 02 02 00 00         MOV         word ptr 0x202[SI],0x0000 
1FF2    C7 84 04 02 00 00         MOV         word ptr 0x204[SI],0x0000 
1FF8    EB D7                     JMP         L$257 
1FFA                          L$261:
1FFA    8B 94 02 02               MOV         DX,word ptr 0x202[SI] 
1FFE    8B 84 04 02               MOV         AX,word ptr 0x204[SI] 
2002    85 C0                     TEST        AX,AX 
2004    75 04                     JNE         L$262 
2006    85 D2                     TEST        DX,DX 
2008    74 C7                     JE          L$257 
200A                          L$262:
200A    89 D0                     MOV         AX,DX 
200C    8B 94 04 02               MOV         DX,word ptr 0x204[SI] 
2010    9A 00 00 00 00            CALL        void far HTTPRequest::Stop() 
2015    36 C5 3E 00 00            LDS         DI,dword ptr SS:NetworkDriver far * far Platform::network 
201A    8B 05                     MOV         AX,word ptr [DI] 
201C    89 46 FA                  MOV         word ptr -0x6[BP],AX 
201F    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
2022    89 46 FC                  MOV         word ptr -0x4[BP],AX 
2025    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
2028    26 8B 9C 02 02            MOV         BX,word ptr ES:0x202[SI] 
202D    26 8B 8C 04 02            MOV         CX,word ptr ES:0x204[SI] 
2032    89 F8                     MOV         AX,DI 
2034    8C DA                     MOV         DX,DS 
2036    C5 7E FA                  LDS         DI,dword ptr -0x6[BP] 
2039    FF 5D 28                  CALL        dword ptr 0x28[DI] 
203C    EB AB                     JMP         L$260 

Routine Size: 495 bytes,    Routine Base: App_TEXT + 1E4F

203E                          char const far * far LoadTask::GetURL():
203E    53                        PUSH        BX 
203F    89 C3                     MOV         BX,AX 
2041    8E DA                     MOV         DS,DX 
2043    80 BF 00 02 01            CMP         byte ptr 0x200[BX],0x01 
2048    75 1A                     JNE         L$264 
204A    8B 97 02 02               MOV         DX,word ptr 0x202[BX] 
204E    8B 87 04 02               MOV         AX,word ptr 0x204[BX] 
2052    85 C0                     TEST        AX,AX 
2054    75 04                     JNE         L$263 
2056    85 D2                     TEST        DX,DX 
2058    74 0A                     JE          L$264 
205A                          L$263:
205A    89 D0                     MOV         AX,DX 
205C    8B 97 04 02               MOV         DX,word ptr 0x204[BX] 
2060    40                        INC         AX 
2061    40                        INC         AX 
2062    5B                        POP         BX 
2063    CB                        RETF        
2064                          L$264:
2064    89 D8                     MOV         AX,BX 
2066    8C DA                     MOV         DX,DS 
2068    5B                        POP         BX 
2069    CB                        RETF        

Routine Size: 44 bytes,    Routine Base: App_TEXT + 203E

206A                          bool far LoadTask::IsBusy():
206A    53                        PUSH        BX 
206B    51                        PUSH        CX 
206C    89 C1                     MOV         CX,AX 
206E    89 D3                     MOV         BX,DX 
2070    0E                        PUSH        CS 
2071    E8 00 00                  CALL        bool far LoadTask::NeedsNetworkIdle() 
2074    84 C0                     TEST        AL,AL 
2076    75 0C                     JNE         L$265 
2078    89 C8                     MOV         AX,CX 
207A    89 DA                     MOV         DX,BX 
207C    0E                        PUSH        CS 
207D    E8 00 00                  CALL        bool far LoadTask::HasContent() 
2080    84 C0                     TEST        AL,AL 
2082    74 02                     JE          L$266 
2084                          L$265:
2084    B0 01                     MOV         AL,0x01 
2086                          L$266:
2086    59                        POP         CX 
2087    5B                        POP         BX 
2088    CB                        RETF        

Routine Size: 31 bytes,    Routine Base: App_TEXT + 206A

2089                          bool far LoadTask::NeedsNetworkIdle():
2089    53                        PUSH        BX 
208A    56                        PUSH        SI 
208B    89 C3                     MOV         BX,AX 
208D    8E DA                     MOV         DS,DX 
208F    80 BF 00 02 01            CMP         byte ptr 0x200[BX],0x01 
2094    75 1A                     JNE         L$268 
2096    8B 87 02 02               MOV         AX,word ptr 0x202[BX] 
209A    8B 97 04 02               MOV         DX,word ptr 0x204[BX] 
209E    85 D2                     TEST        DX,DX 
20A0    75 04                     JNE         L$267 
20A2    85 C0                     TEST        AX,AX 
20A4    74 0A                     JE          L$268 
20A6                          L$267:
20A6    89 C6                     MOV         SI,AX 
20A8    8E DA                     MOV         DS,DX 
20AA    8A 04                     MOV         AL,byte ptr [SI] 
20AC    3C 01                     CMP         AL,0x01 
20AE    74 02                     JE          L$269 
20B0                          L$268:
20B0    30 C0                     XOR         AL,AL 
20B2                          L$269:
20B2    5E                        POP         SI 
20B3    5B                        POP         BX 
20B4    CB                        RETF        

Routine Size: 44 bytes,    Routine Base: App_TEXT + 2089

20B5                          bool far LoadTask::HasContent():
20B5    53                        PUSH        BX 
20B6    56                        PUSH        SI 
20B7    89 C3                     MOV         BX,AX 
20B9    8E DA                     MOV         DS,DX 
20BB    8A 87 00 02               MOV         AL,byte ptr 0x200[BX] 
20BF    84 C0                     TEST        AL,AL 
20C1    75 29                     JNE         L$273 
20C3    8B 97 02 02               MOV         DX,word ptr 0x202[BX] 
20C7    8B 87 04 02               MOV         AX,word ptr 0x204[BX] 
20CB    85 C0                     TEST        AX,AX 
20CD    75 04                     JNE         L$270 
20CF    85 D2                     TEST        DX,DX 
20D1    74 14                     JE          L$272 
20D3                          L$270:
20D3    89 D0                     MOV         AX,DX 
20D5    8B 97 04 02               MOV         DX,word ptr 0x204[BX] 
20D9    9A 00 00 00 00            CALL        feof_ 
20DE    85 C0                     TEST        AX,AX 
20E0    75 05                     JNE         L$272 
20E2                          L$271:
20E2    B0 01                     MOV         AL,0x01 
20E4    5E                        POP         SI 
20E5    5B                        POP         BX 
20E6    CB                        RETF        
20E7                          L$272:
20E7    30 C0                     XOR         AL,AL 
20E9    5E                        POP         SI 
20EA    5B                        POP         BX 
20EB    CB                        RETF        
20EC                          L$273:
20EC    3C 01                     CMP         AL,0x01 
20EE    75 1F                     JNE         L$276 
20F0    8B 97 02 02               MOV         DX,word ptr 0x202[BX] 
20F4    8B 87 04 02               MOV         AX,word ptr 0x204[BX] 
20F8    85 C0                     TEST        AX,AX 
20FA    75 04                     JNE         L$274 
20FC    85 D2                     TEST        DX,DX 
20FE    74 0A                     JE          L$275 
2100                          L$274:
2100    89 D6                     MOV         SI,DX 
2102    8E D8                     MOV         DS,AX 
2104    8A 04                     MOV         AL,byte ptr [SI] 
2106    3C 02                     CMP         AL,0x02 
2108    74 D8                     JE          L$271 
210A                          L$275:
210A    30 C0                     XOR         AL,AL 
210C    5E                        POP         SI 
210D    5B                        POP         BX 
210E    CB                        RETF        
210F                          L$276:
210F    30 C0                     XOR         AL,AL 
2111    5E                        POP         SI 
2112    5B                        POP         BX 
2113    CB                        RETF        

Routine Size: 95 bytes,    Routine Base: App_TEXT + 20B5

2114                          int unsigned far LoadTask::GetContent( char far *, int unsigned ):
2114    56                        PUSH        SI 
2115    57                        PUSH        DI 
2116    55                        PUSH        BP 
2117    89 E5                     MOV         BP,SP 
2119    83 EC 06                  SUB         SP,0x0006 
211C    89 C6                     MOV         SI,AX 
211E    89 56 FE                  MOV         word ptr -0x2[BP],DX 
2121    89 5E FA                  MOV         word ptr -0x6[BP],BX 
2124    89 4E FC                  MOV         word ptr -0x4[BP],CX 
2127    8E DA                     MOV         DS,DX 
2129    8A 84 00 02               MOV         AL,byte ptr 0x200[SI] 
212D    84 C0                     TEST        AL,AL 
212F    75 50                     JNE         L$279 
2131    8B 94 02 02               MOV         DX,word ptr 0x202[SI] 
2135    8B 84 04 02               MOV         AX,word ptr 0x204[SI] 
2139    85 C0                     TEST        AX,AX 
213B    75 04                     JNE         L$277 
213D    85 D2                     TEST        DX,DX 
213F    74 54                     JE          L$280 
2141                          L$277:
2141    89 D0                     MOV         AX,DX 
2143    8B 94 04 02               MOV         DX,word ptr 0x204[SI] 
2147    9A 00 00 00 00            CALL        feof_ 
214C    85 C0                     TEST        AX,AX 
214E    75 1F                     JNE         L$278 
2150    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2153    FF B4 04 02               PUSH        word ptr 0x204[SI] 
2157    FF B4 02 02               PUSH        word ptr 0x202[SI] 
215B    8B 4E 0A                  MOV         CX,word ptr 0xa[BP] 
215E    BB 01 00                  MOV         BX,0x0001 
2161    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
2164    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
2167    9A 00 00 00 00            CALL        fread_ 
216C    E9 6B 01                  JMP         L$298 
216F                          L$278:
216F    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2172    8B 84 02 02               MOV         AX,word ptr 0x202[SI] 
2176    8B 94 04 02               MOV         DX,word ptr 0x204[SI] 
217A    9A 00 00 00 00            CALL        fclose_ 
217F    EB 14                     JMP         L$280 
2181                          L$279:
2181    3C 01                     CMP         AL,0x01 
2183    75 10                     JNE         L$280 
2185    8B 94 02 02               MOV         DX,word ptr 0x202[SI] 
2189    8B 84 04 02               MOV         AX,word ptr 0x204[SI] 
218D    85 C0                     TEST        AX,AX 
218F    75 07                     JNE         L$281 
2191    85 D2                     TEST        DX,DX 
2193    75 03                     JNE         L$281 
2195                          L$280:
2195    E9 40 01                  JMP         L$297 
2198                          L$281:
2198    89 D7                     MOV         DI,DX 
219A    8E D8                     MOV         DS,AX 
219C    8A 1D                     MOV         BL,byte ptr [DI] 
219E    80 FB 02                  CMP         BL,0x02 
21A1    72 0E                     JB          L$282 
21A3    76 15                     JBE         L$285 
21A5    80 FB 04                  CMP         BL,0x04 
21A8    74 0A                     JE          L$283 
21AA    80 FB 03                  CMP         BL,0x03 
21AD    74 08                     JE          L$284 
21AF    EB E4                     JMP         L$280 
21B1                          L$282:
21B1    E9 20 01                  JMP         L$296 
21B4                          L$283:
21B4    E9 8B 00                  JMP         L$290 
21B7                          L$284:
21B7    E9 94 00                  JMP         L$292 
21BA                          L$285:
21BA    FF 76 0A                  PUSH        word ptr 0xa[BP] 
21BD    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
21C0    89 D0                     MOV         AX,DX 
21C2    8C DA                     MOV         DX,DS 
21C4    9A 00 00 00 00            CALL        int unsigned far HTTPRequest::ReadData( char far *, int unsigned ) 
21C9    89 C1                     MOV         CX,AX 
21CB    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
21CE    C5 9C 02 02               LDS         BX,dword ptr 0x202[SI] 
21D2    8B 87 92 08               MOV         AX,word ptr 0x892[BX] 
21D6    8B 97 94 08               MOV         DX,word ptr 0x894[BX] 
21DA    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
21DD    89 84 0E 02               MOV         word ptr 0x20e[SI],AX 
21E1    89 94 10 02               MOV         word ptr 0x210[SI],DX 
21E5    C5 9C 02 02               LDS         BX,dword ptr 0x202[SI] 
21E9    8B 97 8E 08               MOV         DX,word ptr 0x88e[BX] 
21ED    8B 87 90 08               MOV         AX,word ptr 0x890[BX] 
21F1    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
21F4    89 94 12 02               MOV         word ptr 0x212[SI],DX 
21F8    89 84 14 02               MOV         word ptr 0x214[SI],AX 
21FC    C5 9C 02 02               LDS         BX,dword ptr 0x202[SI] 
2200    8A 07                     MOV         AL,byte ptr [BX] 
2202    3C 03                     CMP         AL,0x03 
2204    74 2A                     JE          L$287 
2206    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2209    8B 84 14 02               MOV         AX,word ptr 0x214[SI] 
220D    85 C0                     TEST        AX,AX 
220F    7F 09                     JG          L$286 
2211    75 21                     JNE         L$288 
2213    83 BC 12 02 00            CMP         word ptr 0x212[SI],0x0000 
2218    76 1A                     JBE         L$288 
221A                          L$286:
221A    8B 94 0E 02               MOV         DX,word ptr 0x20e[SI] 
221E    8B 84 10 02               MOV         AX,word ptr 0x210[SI] 
2222    3B 84 14 02               CMP         AX,word ptr 0x214[SI] 
2226    7F 08                     JG          L$287 
2228    75 0A                     JNE         L$288 
222A    3B 94 12 02               CMP         DX,word ptr 0x212[SI] 
222E    72 04                     JB          L$288 
2230                          L$287:
2230    B0 01                     MOV         AL,0x01 
2232    EB 02                     JMP         L$289 
2234                          L$288:
2234    30 C0                     XOR         AL,AL 
2236                          L$289:
2236    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2239    88 84 16 02               MOV         byte ptr 0x216[SI],AL 
223D    89 C8                     MOV         AX,CX 
223F    E9 98 00                  JMP         L$298 
2242                          L$290:
2242    89 F0                     MOV         AX,SI 
2244    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
2247                          L$291:
2247    0E                        PUSH        CS 
2248    E8 00 00                  CALL        void far LoadTask::Stop() 
224B    E9 8A 00                  JMP         L$297 
224E                          L$292:
224E    8B 85 92 08               MOV         AX,word ptr 0x892[DI] 
2252    8B 95 94 08               MOV         DX,word ptr 0x894[DI] 
2256    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2259    89 84 0E 02               MOV         word ptr 0x20e[SI],AX 
225D    89 94 10 02               MOV         word ptr 0x210[SI],DX 
2261    C5 9C 02 02               LDS         BX,dword ptr 0x202[SI] 
2265    8B 87 8E 08               MOV         AX,word ptr 0x88e[BX] 
2269    8B 97 90 08               MOV         DX,word ptr 0x890[BX] 
226D    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2270    89 84 12 02               MOV         word ptr 0x212[SI],AX 
2274    89 94 14 02               MOV         word ptr 0x214[SI],DX 
2278    C6 84 16 02 01            MOV         byte ptr 0x216[SI],0x01 
227D    8B 84 0A 02               MOV         AX,word ptr 0x20a[SI] 
2281    8B 94 0C 02               MOV         DX,word ptr 0x20c[SI] 
2285    85 D2                     TEST        DX,DX 
2287    75 4F                     JNE         L$297 
2289    85 C0                     TEST        AX,AX 
228B    75 4B                     JNE         L$297 
228D                          L$293:
228D    89 F0                     MOV         AX,SI 
228F    8C DA                     MOV         DX,DS 
2291    EB B4                     JMP         L$291 
2293                          L$294:
2293    8B 85 92 08               MOV         AX,word ptr 0x892[DI] 
2297    8B 95 94 08               MOV         DX,word ptr 0x894[DI] 
229B    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
229E    89 84 0E 02               MOV         word ptr 0x20e[SI],AX 
22A2    89 94 10 02               MOV         word ptr 0x210[SI],DX 
22A6    C5 9C 02 02               LDS         BX,dword ptr 0x202[SI] 
22AA    8B 97 8E 08               MOV         DX,word ptr 0x88e[BX] 
22AE    8B 87 90 08               MOV         AX,word ptr 0x890[BX] 
22B2    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
22B5    89 94 12 02               MOV         word ptr 0x212[SI],DX 
22B9    89 84 14 02               MOV         word ptr 0x214[SI],AX 
22BD    8B 94 0A 02               MOV         DX,word ptr 0x20a[SI] 
22C1    8B 84 0C 02               MOV         AX,word ptr 0x20c[SI] 
22C5    85 C0                     TEST        AX,AX 
22C7    75 04                     JNE         L$295 
22C9    85 D2                     TEST        DX,DX 
22CB    74 C0                     JE          L$293 
22CD                          L$295:
22CD    C6 84 16 02 01            MOV         byte ptr 0x216[SI],0x01 
22D2    EB 04                     JMP         L$297 
22D4                          L$296:
22D4    84 DB                     TEST        BL,BL 
22D6    74 BB                     JE          L$294 
22D8                          L$297:
22D8    31 C0                     XOR         AX,AX 
22DA                          L$298:
22DA    89 EC                     MOV         SP,BP 
22DC    5D                        POP         BP 
22DD    5F                        POP         DI 
22DE    5E                        POP         SI 
22DF    CA 02 00                  RETF        0x0002 

Routine Size: 462 bytes,    Routine Base: App_TEXT + 2114

22E2                          char const far * far LoadTask::GetContentType():
22E2    53                        PUSH        BX 
22E3    51                        PUSH        CX 
22E4    56                        PUSH        SI 
22E5    57                        PUSH        DI 
22E6    89 C3                     MOV         BX,AX 
22E8    89 D7                     MOV         DI,DX 
22EA    8E DA                     MOV         DS,DX 
22EC    80 BF 00 02 01            CMP         byte ptr 0x200[BX],0x01 
22F1    75 0E                     JNE         L$299 
22F3    8B 87 02 02               MOV         AX,word ptr 0x202[BX] 
22F7    8B 97 04 02               MOV         DX,word ptr 0x204[BX] 
22FB    05 5F 06                  ADD         AX,0x065f 
22FE    E9 EA E3                  JMP         L$47 
2301                          L$299:
2301    9A 00 00 00 00            CALL        strlen_ 
2306    89 DE                     MOV         SI,BX 
2308    01 C6                     ADD         SI,AX 
230A    8E DF                     MOV         DS,DI 
230C                          L$300:
230C    39 DE                     CMP         SI,BX 
230E    76 63                     JBE         L$304 
2310    4E                        DEC         SI 
2311    80 3C 2E                  CMP         byte ptr [SI],0x2e 
2314    75 F6                     JNE         L$300 
2316    46                        INC         SI 
2317    BB 56 0B                  MOV         BX,offset L$565 
231A    B9 00 00                  MOV         CX,App_DATA2 
231D    89 F0                     MOV         AX,SI 
231F    89 FA                     MOV         DX,DI 
2321    9A 00 00 00 00            CALL        stricmp_ 
2326    85 C0                     TEST        AX,AX 
2328    75 06                     JNE         L$301 
232A    B8 5A 0B                  MOV         AX,offset L$566 
232D    E9 78 00                  JMP         L$309 
2330                          L$301:
2330    BB 64 0B                  MOV         BX,offset L$567 
2333    B9 00 00                  MOV         CX,App_DATA2 
2336    89 F0                     MOV         AX,SI 
2338    89 FA                     MOV         DX,DI 
233A    9A 00 00 00 00            CALL        stricmp_ 
233F    85 C0                     TEST        AX,AX 
2341    75 05                     JNE         L$302 
2343    B8 68 0B                  MOV         AX,offset L$568 
2346    EB 60                     JMP         L$309 
2348                          L$302:
2348    BB 72 0B                  MOV         BX,offset L$569 
234B    B9 00 00                  MOV         CX,App_DATA2 
234E    89 F0                     MOV         AX,SI 
2350    89 FA                     MOV         DX,DI 
2352    9A 00 00 00 00            CALL        stricmp_ 
2357    85 C0                     TEST        AX,AX 
2359    74 13                     JE          L$303 
235B    BB 77 0B                  MOV         BX,offset L$570 
235E    B9 00 00                  MOV         CX,App_DATA2 
2361    89 F0                     MOV         AX,SI 
2363    89 FA                     MOV         DX,DI 
2365    9A 00 00 00 00            CALL        stricmp_ 
236A    85 C0                     TEST        AX,AX 
236C    75 07                     JNE         L$305 
236E                          L$303:
236E    B8 7B 0B                  MOV         AX,offset L$571 
2371    EB 35                     JMP         L$309 
2373                          L$304:
2373    EB 30                     JMP         L$308 
2375                          L$305:
2375    BB 86 0B                  MOV         BX,offset L$572 
2378    B9 00 00                  MOV         CX,App_DATA2 
237B    89 F0                     MOV         AX,SI 
237D    89 FA                     MOV         DX,DI 
237F    9A 00 00 00 00            CALL        stricmp_ 
2384    85 C0                     TEST        AX,AX 
2386    74 13                     JE          L$306 
2388    BB 8A 0B                  MOV         BX,offset L$573 
238B    B9 00 00                  MOV         CX,App_DATA2 
238E    89 F0                     MOV         AX,SI 
2390    89 FA                     MOV         DX,DI 
2392    9A 00 00 00 00            CALL        stricmp_ 
2397    85 C0                     TEST        AX,AX 
2399    75 05                     JNE         L$307 
239B                          L$306:
239B    B8 8F 0B                  MOV         AX,offset L$574 
239E    EB 08                     JMP         L$309 
23A0                          L$307:
23A0    B8 99 0B                  MOV         AX,offset L$575 
23A3    EB 03                     JMP         L$309 
23A5                          L$308:
23A5    B8 A4 0B                  MOV         AX,offset L$576 
23A8                          L$309:
23A8    BA 00 00                  MOV         DX,App_DATA2 
23AB    E9 3D E3                  JMP         L$47 

Routine Size: 204 bytes,    Routine Base: App_TEXT + 22E2

23AE                          long far LoadTask::GetContentSize():
23AE    53                        PUSH        BX 
23AF    56                        PUSH        SI 
23B0    89 C3                     MOV         BX,AX 
23B2    8E DA                     MOV         DS,DX 
23B4    80 BF 00 02 01            CMP         byte ptr 0x200[BX],0x01 
23B9    75 1F                     JNE         L$311 
23BB    8B 87 02 02               MOV         AX,word ptr 0x202[BX] 
23BF    8B 97 04 02               MOV         DX,word ptr 0x204[BX] 
23C3    85 D2                     TEST        DX,DX 
23C5    75 04                     JNE         L$310 
23C7    85 C0                     TEST        AX,AX 
23C9    74 0F                     JE          L$311 
23CB                          L$310:
23CB    89 C6                     MOV         SI,AX 
23CD    8E DA                     MOV         DS,DX 
23CF    8B 84 8E 08               MOV         AX,word ptr 0x88e[SI] 
23D3    8B 94 90 08               MOV         DX,word ptr 0x890[SI] 
23D7    5E                        POP         SI 
23D8    5B                        POP         BX 
23D9    CB                        RETF        
23DA                          L$311:
23DA    8B 87 12 02               MOV         AX,word ptr 0x212[BX] 
23DE    8B 97 14 02               MOV         DX,word ptr 0x214[BX] 
23E2    5E                        POP         SI 
23E3    5B                        POP         BX 
23E4    CB                        RETF        

Routine Size: 55 bytes,    Routine Base: App_TEXT + 23AE

23E5                          long far LoadTask::GetBytesDownloaded():
23E5    53                        PUSH        BX 
23E6    56                        PUSH        SI 
23E7    89 C3                     MOV         BX,AX 
23E9    8E DA                     MOV         DS,DX 
23EB    80 BF 00 02 01            CMP         byte ptr 0x200[BX],0x01 
23F0    75 1F                     JNE         L$313 
23F2    8B 87 02 02               MOV         AX,word ptr 0x202[BX] 
23F6    8B 97 04 02               MOV         DX,word ptr 0x204[BX] 
23FA    85 D2                     TEST        DX,DX 
23FC    75 04                     JNE         L$312 
23FE    85 C0                     TEST        AX,AX 
2400    74 0F                     JE          L$313 
2402                          L$312:
2402    89 C6                     MOV         SI,AX 
2404    8E DA                     MOV         DS,DX 
2406    8B 84 92 08               MOV         AX,word ptr 0x892[SI] 
240A    8B 94 94 08               MOV         DX,word ptr 0x894[SI] 
240E    5E                        POP         SI 
240F    5B                        POP         BX 
2410    CB                        RETF        
2411                          L$313:
2411    8B 87 0E 02               MOV         AX,word ptr 0x20e[BX] 
2415    8B 97 10 02               MOV         DX,word ptr 0x210[BX] 
2419    5E                        POP         SI 
241A    5B                        POP         BX 
241B    CB                        RETF        

Routine Size: 55 bytes,    Routine Base: App_TEXT + 23E5

241C                          bool far LoadTask::IsDownloadComplete():
241C    53                        PUSH        BX 
241D    51                        PUSH        CX 
241E    56                        PUSH        SI 
241F    57                        PUSH        DI 
2420    89 C3                     MOV         BX,AX 
2422    8E DA                     MOV         DS,DX 
2424    80 BF 00 02 01            CMP         byte ptr 0x200[BX],0x01 
2429    75 50                     JNE         L$317 
242B    8B 97 02 02               MOV         DX,word ptr 0x202[BX] 
242F    8B 87 04 02               MOV         AX,word ptr 0x204[BX] 
2433    85 C0                     TEST        AX,AX 
2435    75 04                     JNE         L$314 
2437    85 D2                     TEST        DX,DX 
2439    74 40                     JE          L$317 
243B                          L$314:
243B    89 D6                     MOV         SI,DX 
243D    8E C0                     MOV         ES,AX 
243F    26 8B 8C 8E 08            MOV         CX,word ptr ES:0x88e[SI] 
2444    26 8B 84 90 08            MOV         AX,word ptr ES:0x890[SI] 
2449    26 8B BC 92 08            MOV         DI,word ptr ES:0x892[SI] 
244E    26 8B 94 94 08            MOV         DX,word ptr ES:0x894[SI] 
2453    80 BF 16 02 00            CMP         byte ptr 0x216[BX],0x00 
2458    75 2C                     JNE         L$319 
245A    26 8A 1C                  MOV         BL,byte ptr ES:[SI] 
245D    80 FB 03                  CMP         BL,0x03 
2460    74 24                     JE          L$319 
2462    85 C0                     TEST        AX,AX 
2464    7F 06                     JG          L$315 
2466    75 0E                     JNE         L$316 
2468    85 C9                     TEST        CX,CX 
246A    76 0A                     JBE         L$316 
246C                          L$315:
246C    39 C2                     CMP         DX,AX 
246E    7F 16                     JG          L$319 
2470    75 04                     JNE         L$316 
2472    39 CF                     CMP         DI,CX 
2474    73 10                     JAE         L$319 
2476                          L$316:
2476    30 C0                     XOR         AL,AL 
2478    E9 70 E2                  JMP         L$47 
247B                          L$317:
247B    8A 87 16 02               MOV         AL,byte ptr 0x216[BX] 
247F    84 C0                     TEST        AL,AL 
2481    75 03                     JNE         L$319 
2483                          L$318:
2483    E9 65 E2                  JMP         L$47 
2486                          L$319:
2486    B0 01                     MOV         AL,0x01 
2488    EB F9                     JMP         L$318 

Routine Size: 110 bytes,    Routine Base: App_TEXT + 241C

248A                          void far App::RequestNewPage( HTTPRequest::RequestType, char const far *, HTTPOptions far * ):
248A    51                        PUSH        CX 
248B    56                        PUSH        SI 
248C    57                        PUSH        DI 
248D    55                        PUSH        BP 
248E    89 E5                     MOV         BP,SP 
2490    50                        PUSH        AX 
2491    89 C6                     MOV         SI,AX 
2493    89 56 FE                  MOV         word ptr -0x2[BP],DX 
2496    8B 7E 0C                  MOV         DI,word ptr 0xc[BP] 
2499    8B 46 0E                  MOV         AX,word ptr 0xe[BP] 
249C    85 C0                     TEST        AX,AX 
249E    75 07                     JNE         L$321 
24A0    85 FF                     TEST        DI,DI 
24A2    75 03                     JNE         L$321 
24A4                          L$320:
24A4    E9 9F F9                  JMP         L$239 
24A7                          L$321:
24A7    8E D8                     MOV         DS,AX 
24A9    80 3D 00                  CMP         byte ptr [DI],0x00 
24AC    74 F6                     JE          L$320 
24AE    89 F0                     MOV         AX,SI 
24B0    0E                        PUSH        CS 
24B1    E8 00 00                  CALL        void far App::StopLoad() 
24B4    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
24B7    C6 84 11 24 00            MOV         byte ptr 0x2411[SI],0x00 
24BC    FF 76 12                  PUSH        word ptr 0x12[BP] 
24BF    FF 76 10                  PUSH        word ptr 0x10[BP] 
24C2    FF 76 0E                  PUSH        word ptr 0xe[BP] 
24C5    57                        PUSH        DI 
24C6    88 D8                     MOV         AL,BL 
24C8    98                        CBW         
24C9    8D 94 E0 1F               LEA         DX,0x1fe0[SI] 
24CD    89 C3                     MOV         BX,AX 
24CF    89 D0                     MOV         AX,DX 
24D1    8C DA                     MOV         DX,DS 
24D3    0E                        PUSH        CS 
24D4    E8 00 00                  CALL        void far LoadTask::Load( HTTPRequest::RequestType, char const far *, HTTPOptions far * ) 
24D7    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
24DA    C6 84 10 24 01            MOV         byte ptr 0x2410[SI],0x01 
24DF    C7 84 14 24 00 00         MOV         word ptr 0x2414[SI],0x0000 
24E5    C7 84 16 24 00 00         MOV         word ptr 0x2416[SI],0x0000 
24EB    80 BC E0 21 01            CMP         byte ptr 0x21e0[SI],0x01 
24F0    75 B2                     JNE         L$320 
24F2    8B 94 E2 21               MOV         DX,word ptr 0x21e2[SI] 
24F6    8B 84 E4 21               MOV         AX,word ptr 0x21e4[SI] 
24FA    85 C0                     TEST        AX,AX 
24FC    75 04                     JNE         L$322 
24FE    85 D2                     TEST        DX,DX 
2500    74 A2                     JE          L$320 
2502                          L$322:
2502    31 C0                     XOR         AX,AX 
2504    50                        PUSH        AX 
2505    8D 84 22 1D               LEA         AX,0x1d22[SI] 
2509    BB AE 0B                  MOV         BX,offset L$577 
250C    B9 00 00                  MOV         CX,App_DATA2 
250F    8C DA                     MOV         DX,DS 
2511    9A 00 00 00 00            CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
2516    EB 8C                     JMP         L$320 

Routine Size: 142 bytes,    Routine Base: App_TEXT + 248A

2518                          void far App::OpenURL( HTTPRequest::RequestType, char const far *, HTTPOptions far * ):
2518    51                        PUSH        CX 
2519    56                        PUSH        SI 
251A    57                        PUSH        DI 
251B    55                        PUSH        BP 
251C    89 E5                     MOV         BP,SP 
251E    89 C7                     MOV         DI,AX 
2520    89 D6                     MOV         SI,DX 
2522    88 D8                     MOV         AL,BL 
2524    FF 76 12                  PUSH        word ptr 0x12[BP] 
2527    FF 76 10                  PUSH        word ptr 0x10[BP] 
252A    FF 76 0E                  PUSH        word ptr 0xe[BP] 
252D    FF 76 0C                  PUSH        word ptr 0xc[BP] 
2530    98                        CBW         
2531    89 C3                     MOV         BX,AX 
2533    89 F8                     MOV         AX,DI 
2535    0E                        PUSH        CS 
2536    E8 00 00                  CALL        void far App::RequestNewPage( HTTPRequest::RequestType, char const far *, HTTPOptions far * ) 
2539    8B 5E 0C                  MOV         BX,word ptr 0xc[BP] 
253C    8B 4E 0E                  MOV         CX,word ptr 0xe[BP] 
253F    89 F8                     MOV         AX,DI 
2541    89 F2                     MOV         DX,SI 
2543    0E                        PUSH        CS 
2544    E8 00 00                  CALL        void far App::AddPageHistoryEntry( char const far * ) 
2547    E9 FE F8                  JMP         L$240 

Routine Size: 50 bytes,    Routine Base: App_TEXT + 2518

254A                          void far App::AddPageHistoryEntry( char const far * ):
254A    56                        PUSH        SI 
254B    57                        PUSH        DI 
254C    55                        PUSH        BP 
254D    89 E5                     MOV         BP,SP 
254F    83 EC 0A                  SUB         SP,0x000a 
2552    89 C6                     MOV         SI,AX 
2554    89 56 FE                  MOV         word ptr -0x2[BP],DX 
2557    89 DF                     MOV         DI,BX 
2559    89 4E FC                  MOV         word ptr -0x4[BP],CX 
255C    85 C9                     TEST        CX,CX 
255E    75 04                     JNE         L$323 
2560    85 DB                     TEST        BX,BX 
2562    74 68                     JE          L$325 
2564                          L$323:
2564    8E D9                     MOV         DS,CX 
2566    80 3D 00                  CMP         byte ptr [DI],0x00 
2569    74 61                     JE          L$325 
256B    89 D8                     MOV         AX,BX 
256D    89 CA                     MOV         DX,CX 
256F    9A 00 00 00 00            CALL        strlen_ 
2574    40                        INC         AX 
2575    89 46 F6                  MOV         word ptr -0xa[BP],AX 
2578    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
257B    C5 9C 1A 26               LDS         BX,dword ptr 0x261a[SI] 
257F    80 3F 00                  CMP         byte ptr [BX],0x00 
2582    74 11                     JE          L$324 
2584    89 D8                     MOV         AX,BX 
2586    8C DA                     MOV         DX,DS 
2588    9A 00 00 00 00            CALL        strlen_ 
258D    40                        INC         AX 
258E    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2591    01 84 1A 26               ADD         word ptr 0x261a[SI],AX 
2595                          L$324:
2595    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2598    8B 94 1A 26               MOV         DX,word ptr 0x261a[SI] 
259C    03 56 F6                  ADD         DX,word ptr -0xa[BP] 
259F    8D 84 19 26               LEA         AX,0x2619[SI] 
25A3    39 C2                     CMP         DX,AX 
25A5    76 51                     JBE         L$327 
25A7    8D 84 19 24               LEA         AX,0x2419[SI] 
25AB    89 46 FA                  MOV         word ptr -0x6[BP],AX 
25AE    8C DA                     MOV         DX,DS 
25B0    9A 00 00 00 00            CALL        strlen_ 
25B5    89 46 F8                  MOV         word ptr -0x8[BP],AX 
25B8    85 C0                     TEST        AX,AX 
25BA    75 13                     JNE         L$326 
25BC    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
25BF    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
25C2    89 84 1A 26               MOV         word ptr 0x261a[SI],AX 
25C6    8C 9C 1C 26               MOV         word ptr 0x261c[SI],DS 
25CA    EB 2C                     JMP         L$327 
25CC                          L$325:
25CC    E9 D1 0A                  JMP         L$400 
25CF                          L$326:
25CF    B8 00 02                  MOV         AX,0x0200 
25D2    2B 46 F8                  SUB         AX,word ptr -0x8[BP] 
25D5    48                        DEC         AX 
25D6    50                        PUSH        AX 
25D7    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
25DA    03 5E F8                  ADD         BX,word ptr -0x8[BP] 
25DD    43                        INC         BX 
25DE    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
25E1    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
25E4    89 CA                     MOV         DX,CX 
25E6    9A 00 00 00 00            CALL        memmove_ 
25EB    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
25EE    40                        INC         AX 
25EF    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
25F2    29 84 1A 26               SUB         word ptr 0x261a[SI],AX 
25F6    EB 9D                     JMP         L$324 
25F8                          L$327:
25F8    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
25FB    8B 84 1A 26               MOV         AX,word ptr 0x261a[SI] 
25FF    8B 94 1C 26               MOV         DX,word ptr 0x261c[SI] 
2603    89 FB                     MOV         BX,DI 
2605    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
2608    9A 00 00 00 00            CALL        strcpy_ 
260D    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2610    8B 84 1A 26               MOV         AX,word ptr 0x261a[SI] 
2614    8B 94 1C 26               MOV         DX,word ptr 0x261c[SI] 
2618    03 46 F6                  ADD         AX,word ptr -0xa[BP] 
261B    8D 9C 19 24               LEA         BX,0x2419[SI] 
261F    89 C1                     MOV         CX,AX 
2621    29 D9                     SUB         CX,BX 
2623    BB 00 02                  MOV         BX,0x0200 
2626    29 CB                     SUB         BX,CX 
2628    89 D9                     MOV         CX,BX 
262A    31 DB                     XOR         BX,BX 
262C    9A 00 00 00 00            CALL        memset_ 
2631    EB 99                     JMP         L$325 

Routine Size: 233 bytes,    Routine Base: App_TEXT + 254A

2633                          void far App::DownloadURL( char const far * ):
2633    56                        PUSH        SI 
2634    57                        PUSH        DI 
2635    89 C6                     MOV         SI,AX 
2637    89 D7                     MOV         DI,DX 
2639    85 C9                     TEST        CX,CX 
263B    75 04                     JNE         L$328 
263D    85 DB                     TEST        BX,BX 
263F    74 07                     JE          L$329 
2641                          L$328:
2641    8E D9                     MOV         DS,CX 
2643    80 3F 00                  CMP         byte ptr [BX],0x00 
2646    75 17                     JNE         L$330 
2648                          L$329:
2648    31 C0                     XOR         AX,AX 
264A    50                        PUSH        AX 
264B    8D 84 22 1D               LEA         AX,0x1d22[SI] 
264F    BB C6 0B                  MOV         BX,offset L$578 
2652    B9 00 00                  MOV         CX,App_DATA2 
2655    89 FA                     MOV         DX,DI 
2657    9A 00 00 00 00            CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
265C    5F                        POP         DI 
265D    5E                        POP         SI 
265E    CB                        RETF        
265F                          L$330:
265F    31 C0                     XOR         AX,AX 
2661    50                        PUSH        AX 
2662    50                        PUSH        AX 
2663    51                        PUSH        CX 
2664    53                        PUSH        BX 
2665    31 DB                     XOR         BX,BX 
2667    89 F0                     MOV         AX,SI 
2669    0E                        PUSH        CS 
266A    E8 00 00                  CALL        void far App::RequestNewPage( HTTPRequest::RequestType, char const far *, HTTPOptions far * ) 
266D    8E DF                     MOV         DS,DI 
266F    C6 84 11 24 01            MOV         byte ptr 0x2411[SI],0x01 
2674    8D 84 E0 1F               LEA         AX,0x1fe0[SI] 
2678    89 FA                     MOV         DX,DI 
267A    0E                        PUSH        CS 
267B    E8 00 00                  CALL        char const far * far LoadTask::GetURL() 
267E    89 C3                     MOV         BX,AX 
2680    89 D1                     MOV         CX,DX 
2682    89 F0                     MOV         AX,SI 
2684    89 FA                     MOV         DX,DI 
2686    0E                        PUSH        CS 
2687    E8 00 00                  CALL        void far App::AddPageHistoryEntry( char const far * ) 
268A    5F                        POP         DI 
268B    5E                        POP         SI 
268C    CB                        RETF        

Routine Size: 90 bytes,    Routine Base: App_TEXT + 2633

268D                          void far App::StopLoad():
268D    53                        PUSH        BX 
268E    51                        PUSH        CX 
268F    56                        PUSH        SI 
2690    89 C6                     MOV         SI,AX 
2692    89 D1                     MOV         CX,DX 
2694    31 DB                     XOR         BX,BX 
2696    0E                        PUSH        CS 
2697    E8 00 00                  CALL        void far App::SetBulkTransferActive( bool ) 
269A    8E D9                     MOV         DS,CX 
269C    C6 84 11 24 00            MOV         byte ptr 0x2411[SI],0x00 
26A1    8D 84 E0 1F               LEA         AX,0x1fe0[SI] 
26A5    89 CA                     MOV         DX,CX 
26A7    0E                        PUSH        CS 
26A8    E8 00 00                  CALL        void far LoadTask::Stop() 
26AB    8D 84 F8 21               LEA         AX,0x21f8[SI] 
26AF    89 CA                     MOV         DX,CX 
26B1    0E                        PUSH        CS 
26B2    E8 00 00                  CALL        void far LoadTask::Stop() 
26B5    E9 34 E0                  JMP         L$48 

Routine Size: 43 bytes,    Routine Base: App_TEXT + 268D

26B8                          void far App::FinishFileDownload():
26B8    53                        PUSH        BX 
26B9    51                        PUSH        CX 
26BA    56                        PUSH        SI 
26BB    57                        PUSH        DI 
26BC    55                        PUSH        BP 
26BD    89 E5                     MOV         BP,SP 
26BF    83 EC 68                  SUB         SP,0x0068 
26C2    89 C6                     MOV         SI,AX 
26C4    89 56 FE                  MOV         word ptr -0x2[BP],DX 
26C7    8E DA                     MOV         DS,DX 
26C9    8B 84 EA 21               MOV         AX,word ptr 0x21ea[SI] 
26CD    8B 94 EC 21               MOV         DX,word ptr 0x21ec[SI] 
26D1    85 D2                     TEST        DX,DX 
26D3    75 07                     JNE         L$331 
26D5    85 C0                     TEST        AX,AX 
26D7    75 03                     JNE         L$331 
26D9    E9 0C E0                  JMP         L$45 
26DC                          L$331:
26DC    8D 84 E0 1F               LEA         AX,0x1fe0[SI] 
26E0    8C DA                     MOV         DX,DS 
26E2    0E                        PUSH        CS 
26E3    E8 00 00                  CALL        long far LoadTask::GetBytesDownloaded() 
26E6    89 46 F8                  MOV         word ptr -0x8[BP],AX 
26E9    89 56 FA                  MOV         word ptr -0x6[BP],DX 
26EC    9A 00 00 00 00            CALL        clock_ 
26F1    89 C7                     MOV         DI,AX 
26F3    89 D3                     MOV         BX,DX 
26F5    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
26F8    8B 84 24 26               MOV         AX,word ptr 0x2624[SI] 
26FC    0B 84 22 26               OR          AX,word ptr 0x2622[SI] 
2700    74 0A                     JE          L$332 
2702    8B 84 22 26               MOV         AX,word ptr 0x2622[SI] 
2706    8B 94 24 26               MOV         DX,word ptr 0x2624[SI] 
270A    EB 08                     JMP         L$333 
270C                          L$332:
270C    8B 84 1E 26               MOV         AX,word ptr 0x261e[SI] 
2710    8B 94 20 26               MOV         DX,word ptr 0x2620[SI] 
2714                          L$333:
2714    89 D1                     MOV         CX,DX 
2716    09 C1                     OR          CX,AX 
2718    74 0B                     JE          L$334 
271A    29 C7                     SUB         DI,AX 
271C    89 7E FC                  MOV         word ptr -0x4[BP],DI 
271F    89 DF                     MOV         DI,BX 
2721    19 D7                     SBB         DI,DX 
2723    EB 05                     JMP         L$335 
2725                          L$334:
2725    89 4E FC                  MOV         word ptr -0x4[BP],CX 
2728    31 FF                     XOR         DI,DI 
272A                          L$335:
272A    57                        PUSH        DI 
272B    FF 76 FC                  PUSH        word ptr -0x4[BP] 
272E    FF 76 FA                  PUSH        word ptr -0x6[BP] 
2731    FF 76 F8                  PUSH        word ptr -0x8[BP] 
2734    BB 60 00                  MOV         BX,0x0060 
2737    8C D2                     MOV         DX,SS 
2739    8D 46 98                  LEA         AX,-0x68[BP] 
273C    E8 00 00                  CALL        void far FormatDownloadResult( char far *, int, long, long unsigned ) 
273F    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
2743    D0 E8                     SHR         AL,0x01 
2745    D0 E8                     SHR         AL,0x01 
2747    24 01                     AND         AL,0x01 
2749    74 33                     JE          L$336 
274B    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
274E    89 FA                     MOV         DX,DI 
2750    BB E8 03                  MOV         BX,0x03e8 
2753    31 C9                     XOR         CX,CX 
2755    9A 00 00 00 00            CALL        __I4M 
275A    BB E8 03                  MOV         BX,0x03e8 
275D    31 C9                     XOR         CX,CX 
275F    9A 00 00 00 00            CALL        __I4D 
2764    52                        PUSH        DX 
2765    50                        PUSH        AX 
2766    57                        PUSH        DI 
2767    FF 76 FC                  PUSH        word ptr -0x4[BP] 
276A    FF 76 FA                  PUSH        word ptr -0x6[BP] 
276D    FF 76 F8                  PUSH        word ptr -0x8[BP] 
2770    B8 00 00                  MOV         AX,App_DATA2 
2773    50                        PUSH        AX 
2774    B8 D9 0B                  MOV         AX,offset L$579 
2777    50                        PUSH        AX 
2778    E8 00 00                  CALL        void far NetworkStatsLog( char const far *, ... ) 
277B    83 C4 10                  ADD         SP,0x0010 
277E                          L$336:
277E    31 DB                     XOR         BX,BX 
2780    89 F0                     MOV         AX,SI 
2782    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
2785    0E                        PUSH        CS 
2786    E8 00 00                  CALL        void far App::SetBulkTransferActive( bool ) 
2789    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
278C    8B 84 EA 21               MOV         AX,word ptr 0x21ea[SI] 
2790    8B 94 EC 21               MOV         DX,word ptr 0x21ec[SI] 
2794    C7 84 EA 21 00 00         MOV         word ptr 0x21ea[SI],0x0000 
279A    C7 84 EC 21 00 00         MOV         word ptr 0x21ec[SI],0x0000 
27A0    9A 00 00 00 00            CALL        fclose_ 
27A5    8D 84 E0 1F               LEA         AX,0x1fe0[SI] 
27A9    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
27AC    0E                        PUSH        CS 
27AD    E8 00 00                  CALL        void far LoadTask::Stop() 
27B0    31 C0                     XOR         AX,AX 
27B2    50                        PUSH        AX 
27B3    8D 84 22 1D               LEA         AX,0x1d22[SI] 
27B7    8C D1                     MOV         CX,SS 
27B9    8D 5E 98                  LEA         BX,-0x68[BP] 
27BC    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
27BF    9A 00 00 00 00            CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
27C4    E9 21 DF                  JMP         L$45 

Routine Size: 271 bytes,    Routine Base: App_TEXT + 26B8

27C7                          void far App::SetBulkTransferActive( bool ):
27C7    51                        PUSH        CX 
27C8    56                        PUSH        SI 
27C9    57                        PUSH        DI 
27CA    55                        PUSH        BP 
27CB    89 E5                     MOV         BP,SP 
27CD    50                        PUSH        AX 
27CE    89 C6                     MOV         SI,AX 
27D0    89 56 FE                  MOV         word ptr -0x2[BP],DX 
27D3    88 D9                     MOV         CL,BL 
27D5    8E DA                     MOV         DS,DX 
27D7    3A 9C 12 24               CMP         BL,byte ptr 0x2412[SI] 
27DB    74 08                     JE          L$337 
27DD    84 DB                     TEST        BL,BL 
27DF    74 07                     JE          L$338 
27E1    B0 01                     MOV         AL,0x01 
27E3    EB 05                     JMP         L$339 
27E5                          L$337:
27E5    E9 02 01                  JMP         L$346 
27E8                          L$338:
27E8    30 C0                     XOR         AL,AL 
27EA                          L$339:
27EA    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
27ED    88 84 12 24               MOV         byte ptr 0x2412[SI],AL 
27F1    8D BC E0 1F               LEA         DI,0x1fe0[SI] 
27F5    84 C9                     TEST        CL,CL 
27F7    75 03                     JNE         L$340 
27F9    E9 91 00                  JMP         L$341 
27FC                          L$340:
27FC    9A 00 00 00 00            CALL        clock_ 
2801    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2804    89 84 1E 26               MOV         word ptr 0x261e[SI],AX 
2808    89 94 20 26               MOV         word ptr 0x2620[SI],DX 
280C    C7 84 22 26 00 00         MOV         word ptr 0x2622[SI],0x0000 
2812    C7 84 24 26 00 00         MOV         word ptr 0x2624[SI],0x0000 
2818    8B 84 1E 26               MOV         AX,word ptr 0x261e[SI] 
281C    8B 94 20 26               MOV         DX,word ptr 0x2620[SI] 
2820    89 84 26 26               MOV         word ptr 0x2626[SI],AX 
2824    89 94 28 26               MOV         word ptr 0x2628[SI],DX 
2828    89 F8                     MOV         AX,DI 
282A    8C DA                     MOV         DX,DS 
282C    0E                        PUSH        CS 
282D    E8 00 00                  CALL        long far LoadTask::GetBytesDownloaded() 
2830    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2833    89 84 2A 26               MOV         word ptr 0x262a[SI],AX 
2837    89 94 2C 26               MOV         word ptr 0x262c[SI],DX 
283B    C7 84 2E 26 00 00         MOV         word ptr 0x262e[SI],0x0000 
2841    C7 84 30 26 00 00         MOV         word ptr 0x2630[SI],0x0000 
2847    C7 84 32 26 00 00         MOV         word ptr 0x2632[SI],0x0000 
284D    C7 84 34 26 00 00         MOV         word ptr 0x2634[SI],0x0000 
2853    C7 84 36 26 00 00         MOV         word ptr 0x2636[SI],0x0000 
2859    C7 84 38 26 00 00         MOV         word ptr 0x2638[SI],0x0000 
285F    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
2863    D0 E8                     SHR         AL,0x01 
2865    D0 E8                     SHR         AL,0x01 
2867    24 01                     AND         AL,0x01 
2869    74 52                     JE          L$342 
286B    36 FF 36 06 00            PUSH        word ptr SS:AppConfig far App::config+0x6 
2870    36 FF 36 04 00            PUSH        word ptr SS:AppConfig far App::config+0x4 
2875    FF B4 2C 26               PUSH        word ptr 0x262c[SI] 
2879    FF B4 2A 26               PUSH        word ptr 0x262a[SI] 
287D    B8 00 00                  MOV         AX,App_DATA2 
2880    50                        PUSH        AX 
2881    B8 FD 0B                  MOV         AX,offset L$580 
2884    50                        PUSH        AX 
2885    E8 00 00                  CALL        void far NetworkStatsLog( char const far *, ... ) 
2888    83 C4 0C                  ADD         SP,0x000c 
288B    EB 30                     JMP         L$342 
288D                          L$341:
288D    BB 01 00                  MOV         BX,0x0001 
2890    89 F0                     MOV         AX,SI 
2892    8C DA                     MOV         DX,DS 
2894    0E                        PUSH        CS 
2895    E8 00 00                  CALL        void far App::MaybeLogBulkTransferStats( bool ) 
2898    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
289C    D0 E8                     SHR         AL,0x01 
289E    D0 E8                     SHR         AL,0x01 
28A0    24 01                     AND         AL,0x01 
28A2    74 19                     JE          L$342 
28A4    89 F8                     MOV         AX,DI 
28A6    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
28A9    0E                        PUSH        CS 
28AA    E8 00 00                  CALL        long far LoadTask::GetBytesDownloaded() 
28AD    52                        PUSH        DX 
28AE    50                        PUSH        AX 
28AF    B8 00 00                  MOV         AX,App_DATA2 
28B2    50                        PUSH        AX 
28B3    B8 1A 0C                  MOV         AX,offset L$581 
28B6    50                        PUSH        AX 
28B7    E8 00 00                  CALL        void far NetworkStatsLog( char const far *, ... ) 
28BA    83 C4 08                  ADD         SP,0x0008 
28BD                          L$342:
28BD    36 8B 1E 00 00            MOV         BX,word ptr SS:NetworkDriver far * far Platform::network 
28C2    36 A1 02 00               MOV         AX,word ptr SS:NetworkDriver far * far Platform::network+0x2 
28C6    85 C0                     TEST        AX,AX 
28C8    75 04                     JNE         L$343 
28CA    85 DB                     TEST        BX,BX 
28CC    74 1C                     JE          L$346 
28CE                          L$343:
28CE    8E D8                     MOV         DS,AX 
28D0    C5 37                     LDS         SI,dword ptr [BX] 
28D2    84 C9                     TEST        CL,CL 
28D4    74 04                     JE          L$344 
28D6    B3 01                     MOV         BL,0x01 
28D8    EB 02                     JMP         L$345 
28DA                          L$344:
28DA    30 DB                     XOR         BL,BL 
28DC                          L$345:
28DC    30 FF                     XOR         BH,BH 
28DE    36 A1 00 00               MOV         AX,word ptr SS:NetworkDriver far * far Platform::network 
28E2    36 8B 16 02 00            MOV         DX,word ptr SS:NetworkDriver far * far Platform::network+0x2 
28E7    FF 5C 10                  CALL        dword ptr 0x10[SI] 
28EA                          L$346:
28EA    89 EC                     MOV         SP,BP 
28EC    5D                        POP         BP 
28ED    5F                        POP         DI 
28EE    5E                        POP         SI 
28EF    59                        POP         CX 
28F0    CB                        RETF        

Routine Size: 298 bytes,    Routine Base: App_TEXT + 27C7

28F1                          void far App::PumpBulkTransfer():
28F1    53                        PUSH        BX 
28F2    51                        PUSH        CX 
28F3    56                        PUSH        SI 
28F4    57                        PUSH        DI 
28F5    89 C3                     MOV         BX,AX 
28F7    89 D1                     MOV         CX,DX 
28F9    36 8B 36 00 00            MOV         SI,word ptr SS:NetworkDriver far * far Platform::network 
28FE    36 8B 16 02 00            MOV         DX,word ptr SS:NetworkDriver far * far Platform::network+0x2 
2903    85 D2                     TEST        DX,DX 
2905    75 07                     JNE         L$348 
2907    85 F6                     TEST        SI,SI 
2909    75 03                     JNE         L$348 
290B                          L$347:
290B    E9 DD DD                  JMP         L$47 
290E                          L$348:
290E    8E DA                     MOV         DS,DX 
2910    C5 3C                     LDS         DI,dword ptr [SI] 
2912    89 F0                     MOV         AX,SI 
2914    FF 5D 08                  CALL        dword ptr 0x8[DI] 
2917    8E D9                     MOV         DS,CX 
2919    83 87 36 26 01            ADD         word ptr 0x2636[BX],0x0001 
291E    83 97 38 26 00            ADC         word ptr 0x2638[BX],0x0000 
2923    EB E6                     JMP         L$347 

Routine Size: 52 bytes,    Routine Base: App_TEXT + 28F1

2925                          void far App::LogZeroReadNetStats( char const far *, LoadTask far &, long unsigned far &, bool ):
2925    56                        PUSH        SI 
2926    57                        PUSH        DI 
2927    55                        PUSH        BP 
2928    89 E5                     MOV         BP,SP 
292A    83 EC 0C                  SUB         SP,0x000c 
292D    89 C7                     MOV         DI,AX 
292F    89 56 F8                  MOV         word ptr -0x8[BP],DX 
2932    89 5E F6                  MOV         word ptr -0xa[BP],BX 
2935    89 4E FA                  MOV         word ptr -0x6[BP],CX 
2938    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
293B    8B 76 0E                  MOV         SI,word ptr 0xe[BP] 
293E    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
2942    D0 E8                     SHR         AL,0x01 
2944    D0 E8                     SHR         AL,0x01 
2946    24 01                     AND         AL,0x01 
2948    75 03                     JNE         L$350 
294A                          L$349:
294A    E9 C0 00                  JMP         L$356 
294D                          L$350:
294D    9A 00 00 00 00            CALL        clock_ 
2952    89 C1                     MOV         CX,AX 
2954    89 56 FC                  MOV         word ptr -0x4[BP],DX 
2957    8E 5E 10                  MOV         DS,word ptr 0x10[BP] 
295A    2B 04                     SUB         AX,word ptr [SI] 
295C    1B 54 02                  SBB         DX,word ptr 0x2[SI] 
295F    75 05                     JNE         L$351 
2961    3D F4 01                  CMP         AX,0x01f4 
2964    72 E4                     JB          L$349 
2966                          L$351:
2966    C7 46 FE 28 0C            MOV         word ptr -0x2[BP],offset L$582 
296B    B8 00 00                  MOV         AX,App_DATA2 
296E    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
2971    80 BF 00 02 01            CMP         byte ptr 0x200[BX],0x01 
2976    75 29                     JNE         L$353 
2978    8B 97 02 02               MOV         DX,word ptr 0x202[BX] 
297C    89 56 F4                  MOV         word ptr -0xc[BP],DX 
297F    8B 97 04 02               MOV         DX,word ptr 0x204[BX] 
2983    85 D2                     TEST        DX,DX 
2985    75 06                     JNE         L$352 
2987    83 7E F4 00               CMP         word ptr -0xc[BP],0x0000 
298B    74 14                     JE          L$353 
298D                          L$352:
298D    8B 87 02 02               MOV         AX,word ptr 0x202[BX] 
2991    9A 00 00 00 00            CALL        char const far * far HTTPRequest::GetStatusString() 
2996    89 46 F4                  MOV         word ptr -0xc[BP],AX 
2999    89 D0                     MOV         AX,DX 
299B    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
299E    89 56 FE                  MOV         word ptr -0x2[BP],DX 
29A1                          L$353:
29A1    80 7E 12 00               CMP         byte ptr 0x12[BP],0x00 
29A5    74 34                     JE          L$354 
29A7    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
29AA    FF B5 16 24               PUSH        word ptr 0x2416[DI] 
29AE    FF B5 14 24               PUSH        word ptr 0x2414[DI] 
29B2    50                        PUSH        AX 
29B3    FF 76 FE                  PUSH        word ptr -0x2[BP] 
29B6    89 D8                     MOV         AX,BX 
29B8    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
29BB    0E                        PUSH        CS 
29BC    E8 00 00                  CALL        long far LoadTask::GetBytesDownloaded() 
29BF    52                        PUSH        DX 
29C0    50                        PUSH        AX 
29C1    FF 76 FC                  PUSH        word ptr -0x4[BP] 
29C4    51                        PUSH        CX 
29C5    FF 76 FA                  PUSH        word ptr -0x6[BP] 
29C8    FF 76 F6                  PUSH        word ptr -0xa[BP] 
29CB    B8 00 00                  MOV         AX,App_DATA2 
29CE    50                        PUSH        AX 
29CF    B8 2E 0C                  MOV         AX,offset L$583 
29D2    50                        PUSH        AX 
29D3    E8 00 00                  CALL        void far NetworkStatsLog( char const far *, ... ) 
29D6    83 C4 18                  ADD         SP,0x0018 
29D9    EB 27                     JMP         L$355 
29DB                          L$354:
29DB    50                        PUSH        AX 
29DC    FF 76 FE                  PUSH        word ptr -0x2[BP] 
29DF    89 D8                     MOV         AX,BX 
29E1    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
29E4    0E                        PUSH        CS 
29E5    E8 00 00                  CALL        long far LoadTask::GetBytesDownloaded() 
29E8    52                        PUSH        DX 
29E9    50                        PUSH        AX 
29EA    FF 76 FC                  PUSH        word ptr -0x4[BP] 
29ED    51                        PUSH        CX 
29EE    FF 76 FA                  PUSH        word ptr -0x6[BP] 
29F1    FF 76 F6                  PUSH        word ptr -0xa[BP] 
29F4    B8 00 00                  MOV         AX,App_DATA2 
29F7    50                        PUSH        AX 
29F8    B8 6A 0C                  MOV         AX,offset L$584 
29FB    50                        PUSH        AX 
29FC    E8 00 00                  CALL        void far NetworkStatsLog( char const far *, ... ) 
29FF    83 C4 14                  ADD         SP,0x0014 
2A02                          L$355:
2A02    8E 5E 10                  MOV         DS,word ptr 0x10[BP] 
2A05    89 0C                     MOV         word ptr [SI],CX 
2A07    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
2A0A    89 44 02                  MOV         word ptr 0x2[SI],AX 
2A0D                          L$356:
2A0D    89 EC                     MOV         SP,BP 
2A0F    5D                        POP         BP 
2A10    5F                        POP         DI 
2A11    5E                        POP         SI 
2A12    CA 0A 00                  RETF        0x000a 

Routine Size: 240 bytes,    Routine Base: App_TEXT + 2925

2A15                          void far App::HandleEmptyRead( char const far *, LoadTask far &, long unsigned far &, bool ):
2A15    56                        PUSH        SI 
2A16    57                        PUSH        DI 
2A17    55                        PUSH        BP 
2A18    89 E5                     MOV         BP,SP 
2A1A    83 EC 06                  SUB         SP,0x0006 
2A1D    89 C6                     MOV         SI,AX 
2A1F    89 56 FE                  MOV         word ptr -0x2[BP],DX 
2A22    89 5E FA                  MOV         word ptr -0x6[BP],BX 
2A25    8B 7E 0A                  MOV         DI,word ptr 0xa[BP] 
2A28    89 F8                     MOV         AX,DI 
2A2A    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
2A2D    0E                        PUSH        CS 
2A2E    E8 00 00                  CALL        bool far LoadTask::HasContent() 
2A31    84 C0                     TEST        AL,AL 
2A33    74 D8                     JE          L$356 
2A35    89 F8                     MOV         AX,DI 
2A37    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
2A3A    0E                        PUSH        CS 
2A3B    E8 00 00                  CALL        bool far LoadTask::IsDownloadComplete() 
2A3E    84 C0                     TEST        AL,AL 
2A40    75 CB                     JNE         L$356 
2A42    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
2A45    8B 95 0A 02               MOV         DX,word ptr 0x20a[DI] 
2A49    8B 9D 0C 02               MOV         BX,word ptr 0x20c[DI] 
2A4D    85 DB                     TEST        BX,BX 
2A4F    75 04                     JNE         L$357 
2A51    85 D2                     TEST        DX,DX 
2A53    74 0F                     JE          L$358 
2A55                          L$357:
2A55    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2A58    83 84 32 26 01            ADD         word ptr 0x2632[SI],0x0001 
2A5D    83 94 34 26 00            ADC         word ptr 0x2634[SI],0x0000 
2A62    EB A9                     JMP         L$356 
2A64                          L$358:
2A64    36 8B 1E 00 00            MOV         BX,word ptr SS:NetworkDriver far * far Platform::network 
2A69    36 8B 16 02 00            MOV         DX,word ptr SS:NetworkDriver far * far Platform::network+0x2 
2A6E    85 D2                     TEST        DX,DX 
2A70    75 04                     JNE         L$359 
2A72    85 DB                     TEST        BX,BX 
2A74    74 12                     JE          L$360 
2A76                          L$359:
2A76    8E DA                     MOV         DS,DX 
2A78    8B 07                     MOV         AX,word ptr [BX] 
2A7A    89 46 FC                  MOV         word ptr -0x4[BP],AX 
2A7D    8E 5F 02                  MOV         DS,word ptr 0x2[BX] 
2A80    89 D8                     MOV         AX,BX 
2A82    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
2A85    FF 5F 0C                  CALL        dword ptr 0xc[BX] 
2A88                          L$360:
2A88    80 7E 12 00               CMP         byte ptr 0x12[BP],0x00 
2A8C    74 04                     JE          L$361 
2A8E    B2 01                     MOV         DL,0x01 
2A90    EB 02                     JMP         L$362 
2A92                          L$361:
2A92    30 D2                     XOR         DL,DL 
2A94                          L$362:
2A94    30 F6                     XOR         DH,DH 
2A96    52                        PUSH        DX 
2A97    FF 76 10                  PUSH        word ptr 0x10[BP] 
2A9A    FF 76 0E                  PUSH        word ptr 0xe[BP] 
2A9D    FF 76 0C                  PUSH        word ptr 0xc[BP] 
2AA0    57                        PUSH        DI 
2AA1    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
2AA4    89 F0                     MOV         AX,SI 
2AA6    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
2AA9    0E                        PUSH        CS 
2AAA    E8 00 00                  CALL        void far App::LogZeroReadNetStats( char const far *, LoadTask far &, long unsigned far &, bool ) 
2AAD    E9 5D FF                  JMP         L$356 

Routine Size: 155 bytes,    Routine Base: App_TEXT + 2A15

2AB0                          void far App::UpdateIdleNetwork():
2AB0    53                        PUSH        BX 
2AB1    51                        PUSH        CX 
2AB2    56                        PUSH        SI 
2AB3    55                        PUSH        BP 
2AB4    31 ED                     XOR         BP,BP 
2AB6    89 C3                     MOV         BX,AX 
2AB8    89 D1                     MOV         CX,DX 
2ABA    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
2ABE    24 01                     AND         AL,0x01 
2AC0    74 03                     JE          L$364 
2AC2                          L$363:
2AC2    E9 84 00                  JMP         L$369 
2AC5                          L$364:
2AC5    8B 96 00 00               MOV         DX,word ptr NetworkDriver far * far Platform::network[BP] 
2AC9    36 A1 02 00               MOV         AX,word ptr SS:NetworkDriver far * far Platform::network+0x2 
2ACD    85 C0                     TEST        AX,AX 
2ACF    75 04                     JNE         L$365 
2AD1    85 D2                     TEST        DX,DX 
2AD3    74 ED                     JE          L$363 
2AD5                          L$365:
2AD5    8D 87 E0 1F               LEA         AX,0x1fe0[BX] 
2AD9    89 CA                     MOV         DX,CX 
2ADB    0E                        PUSH        CS 
2ADC    E8 00 00                  CALL        bool far LoadTask::NeedsNetworkIdle() 
2ADF    84 C0                     TEST        AL,AL 
2AE1    75 0E                     JNE         L$366 
2AE3    8D 87 F8 21               LEA         AX,0x21f8[BX] 
2AE7    89 CA                     MOV         DX,CX 
2AE9    0E                        PUSH        CS 
2AEA    E8 00 00                  CALL        bool far LoadTask::NeedsNetworkIdle() 
2AED    84 C0                     TEST        AL,AL 
2AEF    74 0F                     JE          L$367 
2AF1                          L$366:
2AF1    8E D9                     MOV         DS,CX 
2AF3    8D B7 E4 02               LEA         SI,0x2e4[BX] 
2AF7    8B 44 02                  MOV         AX,word ptr 0x2[SI] 
2AFA    2B 04                     SUB         AX,word ptr [SI] 
2AFC    85 C0                     TEST        AX,AX 
2AFE    7E 3B                     JLE         L$368 
2B00                          L$367:
2B00    8D 87 E0 1F               LEA         AX,0x1fe0[BX] 
2B04    89 CA                     MOV         DX,CX 
2B06    0E                        PUSH        CS 
2B07    E8 00 00                  CALL        bool far LoadTask::IsBusy() 
2B0A    84 C0                     TEST        AL,AL 
2B0C    75 3B                     JNE         L$369 
2B0E    8D 87 F8 21               LEA         AX,0x21f8[BX] 
2B12    89 CA                     MOV         DX,CX 
2B14    0E                        PUSH        CS 
2B15    E8 00 00                  CALL        bool far LoadTask::IsBusy() 
2B18    84 C0                     TEST        AL,AL 
2B1A    75 2D                     JNE         L$369 
2B1C    8E D9                     MOV         DS,CX 
2B1E    8D B7 F0 12               LEA         SI,0x12f0[BX] 
2B22    80 7C 04 05               CMP         byte ptr 0x4[SI],0x05 
2B26    75 21                     JNE         L$369 
2B28    80 7F 40 00               CMP         byte ptr 0x40[BX],0x00 
2B2C    74 1B                     JE          L$369 
2B2E    81 C3 E4 02               ADD         BX,0x02e4 
2B32    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
2B35    2B 07                     SUB         AX,word ptr [BX] 
2B37    85 C0                     TEST        AX,AX 
2B39    7F 0E                     JG          L$369 
2B3B                          L$368:
2B3B    C5 9E 00 00               LDS         BX,dword ptr NetworkDriver far * far Platform::network[BP] 
2B3F    C4 37                     LES         SI,dword ptr [BX] 
2B41    89 D8                     MOV         AX,BX 
2B43    8C DA                     MOV         DX,DS 
2B45    26 FF 5C 0C               CALL        dword ptr ES:0xc[SI] 
2B49                          L$369:
2B49    5D                        POP         BP 
2B4A    E9 9F DB                  JMP         L$48 

Routine Size: 157 bytes,    Routine Base: App_TEXT + 2AB0

2B4D                          void far App::MaybeLogBulkTransferStats( bool ):
2B4D    51                        PUSH        CX 
2B4E    56                        PUSH        SI 
2B4F    57                        PUSH        DI 
2B50    55                        PUSH        BP 
2B51    89 E5                     MOV         BP,SP 
2B53    83 EC 18                  SUB         SP,0x0018 
2B56    89 C6                     MOV         SI,AX 
2B58    89 56 FE                  MOV         word ptr -0x2[BP],DX 
2B5B    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
2B5F    D0 E8                     SHR         AL,0x01 
2B61    D0 E8                     SHR         AL,0x01 
2B63    24 01                     AND         AL,0x01 
2B65    75 03                     JNE         L$371 
2B67                          L$370:
2B67    E9 80 FD                  JMP         L$346 
2B6A                          L$371:
2B6A    9A 00 00 00 00            CALL        clock_ 
2B6F    89 46 F6                  MOV         word ptr -0xa[BP],AX 
2B72    89 56 F8                  MOV         word ptr -0x8[BP],DX 
2B75    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2B78    2B 84 26 26               SUB         AX,word ptr 0x2626[SI] 
2B7C    89 46 FA                  MOV         word ptr -0x6[BP],AX 
2B7F    1B 94 28 26               SBB         DX,word ptr 0x2628[SI] 
2B83    89 56 FC                  MOV         word ptr -0x4[BP],DX 
2B86    84 DB                     TEST        BL,BL 
2B88    75 09                     JNE         L$372 
2B8A    85 D2                     TEST        DX,DX 
2B8C    75 05                     JNE         L$372 
2B8E    3D F4 01                  CMP         AX,0x01f4 
2B91    72 D4                     JB          L$370 
2B93                          L$372:
2B93    8D 84 E0 1F               LEA         AX,0x1fe0[SI] 
2B97    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
2B9A    0E                        PUSH        CS 
2B9B    E8 00 00                  CALL        long far LoadTask::GetBytesDownloaded() 
2B9E    89 46 EE                  MOV         word ptr -0x12[BP],AX 
2BA1    89 D7                     MOV         DI,DX 
2BA3    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2BA6    2B 84 2A 26               SUB         AX,word ptr 0x262a[SI] 
2BAA    89 46 EA                  MOV         word ptr -0x16[BP],AX 
2BAD    89 D0                     MOV         AX,DX 
2BAF    1B 84 2C 26               SBB         AX,word ptr 0x262c[SI] 
2BB3    89 46 EC                  MOV         word ptr -0x14[BP],AX 
2BB6    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
2BB9    2B 84 1E 26               SUB         AX,word ptr 0x261e[SI] 
2BBD    89 46 F0                  MOV         word ptr -0x10[BP],AX 
2BC0    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
2BC3    1B 84 20 26               SBB         AX,word ptr 0x2620[SI] 
2BC7    89 46 F2                  MOV         word ptr -0xe[BP],AX 
2BCA    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
2BCD    8B 56 F2                  MOV         DX,word ptr -0xe[BP] 
2BD0    BB E8 03                  MOV         BX,0x03e8 
2BD3    31 C9                     XOR         CX,CX 
2BD5    9A 00 00 00 00            CALL        __I4M 
2BDA    BB E8 03                  MOV         BX,0x03e8 
2BDD    31 C9                     XOR         CX,CX 
2BDF    9A 00 00 00 00            CALL        __I4D 
2BE4    89 46 F4                  MOV         word ptr -0xc[BP],AX 
2BE7    89 56 E8                  MOV         word ptr -0x18[BP],DX 
2BEA    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
2BED    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
2BF0    BB E8 03                  MOV         BX,0x03e8 
2BF3    31 C9                     XOR         CX,CX 
2BF5    9A 00 00 00 00            CALL        __I4M 
2BFA    BB E8 03                  MOV         BX,0x03e8 
2BFD    31 C9                     XOR         CX,CX 
2BFF    9A 00 00 00 00            CALL        __I4D 
2C04    36 FF 36 06 00            PUSH        word ptr SS:AppConfig far App::config+0x6 
2C09    36 FF 36 04 00            PUSH        word ptr SS:AppConfig far App::config+0x4 
2C0E    FF B4 38 26               PUSH        word ptr 0x2638[SI] 
2C12    FF B4 36 26               PUSH        word ptr 0x2636[SI] 
2C16    FF B4 34 26               PUSH        word ptr 0x2634[SI] 
2C1A    FF B4 32 26               PUSH        word ptr 0x2632[SI] 
2C1E    FF B4 30 26               PUSH        word ptr 0x2630[SI] 
2C22    FF B4 2E 26               PUSH        word ptr 0x262e[SI] 
2C26    FF 76 EC                  PUSH        word ptr -0x14[BP] 
2C29    FF 76 EA                  PUSH        word ptr -0x16[BP] 
2C2C    57                        PUSH        DI 
2C2D    FF 76 EE                  PUSH        word ptr -0x12[BP] 
2C30    52                        PUSH        DX 
2C31    50                        PUSH        AX 
2C32    FF 76 FC                  PUSH        word ptr -0x4[BP] 
2C35    FF 76 FA                  PUSH        word ptr -0x6[BP] 
2C38    FF 76 E8                  PUSH        word ptr -0x18[BP] 
2C3B    FF 76 F4                  PUSH        word ptr -0xc[BP] 
2C3E    FF 76 F2                  PUSH        word ptr -0xe[BP] 
2C41    FF 76 F0                  PUSH        word ptr -0x10[BP] 
2C44    B8 00 00                  MOV         AX,App_DATA2 
2C47    50                        PUSH        AX 
2C48    B8 9C 0C                  MOV         AX,offset L$585 
2C4B    50                        PUSH        AX 
2C4C    E8 00 00                  CALL        void far NetworkStatsLog( char const far *, ... ) 
2C4F    83 C4 2C                  ADD         SP,0x002c 
2C52    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
2C55    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2C58    89 84 26 26               MOV         word ptr 0x2626[SI],AX 
2C5C    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
2C5F    89 84 28 26               MOV         word ptr 0x2628[SI],AX 
2C63    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
2C66    89 84 2A 26               MOV         word ptr 0x262a[SI],AX 
2C6A    89 BC 2C 26               MOV         word ptr 0x262c[SI],DI 
2C6E    C7 84 2E 26 00 00         MOV         word ptr 0x262e[SI],0x0000 
2C74    C7 84 30 26 00 00         MOV         word ptr 0x2630[SI],0x0000 
2C7A    C7 84 32 26 00 00         MOV         word ptr 0x2632[SI],0x0000 
2C80    C7 84 34 26 00 00         MOV         word ptr 0x2634[SI],0x0000 
2C86    C7 84 36 26 00 00         MOV         word ptr 0x2636[SI],0x0000 
2C8C    C7 84 38 26 00 00         MOV         word ptr 0x2638[SI],0x0000 
2C92    E9 55 FC                  JMP         L$346 

Routine Size: 328 bytes,    Routine Base: App_TEXT + 2B4D

2C95                          void far App::LogLoadTaskNetStats( char const far *, LoadTask far &, bool ):
2C95    56                        PUSH        SI 
2C96    57                        PUSH        DI 
2C97    55                        PUSH        BP 
2C98    89 E5                     MOV         BP,SP 
2C9A    83 EC 28                  SUB         SP,0x0028 
2C9D    89 C7                     MOV         DI,AX 
2C9F    89 56 FE                  MOV         word ptr -0x2[BP],DX 
2CA2    89 5E DE                  MOV         word ptr -0x22[BP],BX 
2CA5    89 4E E0                  MOV         word ptr -0x20[BP],CX 
2CA8    8B 76 0A                  MOV         SI,word ptr 0xa[BP] 
2CAB    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
2CAF    D0 E8                     SHR         AL,0x01 
2CB1    D0 E8                     SHR         AL,0x01 
2CB3    24 01                     AND         AL,0x01 
2CB5    75 03                     JNE         L$373 
2CB7    E9 48 02                  JMP         L$390 
2CBA                          L$373:
2CBA    89 56 E6                  MOV         word ptr -0x1a[BP],DX 
2CBD    89 FB                     MOV         BX,DI 
2CBF    81 C3 3A 26               ADD         BX,0x263a 
2CC3    89 5E EC                  MOV         word ptr -0x14[BP],BX 
2CC6    89 56 F2                  MOV         word ptr -0xe[BP],DX 
2CC9    89 FB                     MOV         BX,DI 
2CCB    81 C3 3E 26               ADD         BX,0x263e 
2CCF    89 5E F0                  MOV         word ptr -0x10[BP],BX 
2CD2    89 56 F8                  MOV         word ptr -0x8[BP],DX 
2CD5    89 FB                     MOV         BX,DI 
2CD7    81 C3 9E 26               ADD         BX,0x269e 
2CDB    89 5E F6                  MOV         word ptr -0xa[BP],BX 
2CDE    89 56 FA                  MOV         word ptr -0x6[BP],DX 
2CE1    89 FB                     MOV         BX,DI 
2CE3    81 C3 A6 26               ADD         BX,0x26a6 
2CE7    89 5E F4                  MOV         word ptr -0xc[BP],BX 
2CEA    8D 85 F8 21               LEA         AX,0x21f8[DI] 
2CEE    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
2CF1    3B 56 FE                  CMP         DX,word ptr -0x2[BP] 
2CF4    75 37                     JNE         L$374 
2CF6    39 C6                     CMP         SI,AX 
2CF8    75 33                     JNE         L$374 
2CFA    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
2CFD    89 46 E6                  MOV         word ptr -0x1a[BP],AX 
2D00    89 FB                     MOV         BX,DI 
2D02    81 C3 3C 26               ADD         BX,0x263c 
2D06    89 5E EC                  MOV         word ptr -0x14[BP],BX 
2D09    89 46 F2                  MOV         word ptr -0xe[BP],AX 
2D0C    89 FB                     MOV         BX,DI 
2D0E    81 C3 6E 26               ADD         BX,0x266e 
2D12    89 5E F0                  MOV         word ptr -0x10[BP],BX 
2D15    89 46 F8                  MOV         word ptr -0x8[BP],AX 
2D18    89 FB                     MOV         BX,DI 
2D1A    81 C3 A2 26               ADD         BX,0x26a2 
2D1E    89 5E F6                  MOV         word ptr -0xa[BP],BX 
2D21    89 46 FA                  MOV         word ptr -0x6[BP],AX 
2D24    89 FB                     MOV         BX,DI 
2D26    81 C3 AA 26               ADD         BX,0x26aa 
2D2A    89 5E F4                  MOV         word ptr -0xc[BP],BX 
2D2D                          L$374:
2D2D    C7 46 EE FF FF            MOV         word ptr -0x12[BP],0xffff 
2D32    C7 46 DC 12 0D            MOV         word ptr -0x24[BP],offset L$586 
2D37    C7 46 FC 00 00            MOV         word ptr -0x4[BP],App_DATA2 
2D3C    89 F0                     MOV         AX,SI 
2D3E    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
2D41    0E                        PUSH        CS 
2D42    E8 00 00                  CALL        char const far * far LoadTask::GetURL() 
2D45    89 46 DA                  MOV         word ptr -0x26[BP],AX 
2D48    89 56 D8                  MOV         word ptr -0x28[BP],DX 
2D4B    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
2D4E    80 BC 00 02 01            CMP         byte ptr 0x200[SI],0x01 
2D53    75 45                     JNE         L$377 
2D55    8B 94 02 02               MOV         DX,word ptr 0x202[SI] 
2D59    8B 84 04 02               MOV         AX,word ptr 0x204[SI] 
2D5D    85 C0                     TEST        AX,AX 
2D5F    75 04                     JNE         L$375 
2D61    85 D2                     TEST        DX,DX 
2D63    74 2E                     JE          L$376 
2D65                          L$375:
2D65    89 D3                     MOV         BX,DX 
2D67    8E D8                     MOV         DS,AX 
2D69    8A 07                     MOV         AL,byte ptr [BX] 
2D6B    98                        CBW         
2D6C    89 46 EE                  MOV         word ptr -0x12[BP],AX 
2D6F    89 D0                     MOV         AX,DX 
2D71    8C DA                     MOV         DX,DS 
2D73    9A 00 00 00 00            CALL        char const far * far HTTPRequest::GetStatusString() 
2D78    89 46 DC                  MOV         word ptr -0x24[BP],AX 
2D7B    89 56 FC                  MOV         word ptr -0x4[BP],DX 
2D7E    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
2D81    8B 84 02 02               MOV         AX,word ptr 0x202[SI] 
2D85    8B 94 04 02               MOV         DX,word ptr 0x204[SI] 
2D89    40                        INC         AX 
2D8A    40                        INC         AX 
2D8B    89 46 DA                  MOV         word ptr -0x26[BP],AX 
2D8E    89 56 D8                  MOV         word ptr -0x28[BP],DX 
2D91    EB 21                     JMP         L$379 
2D93                          L$376:
2D93    C7 46 DC 18 0D            MOV         word ptr -0x24[BP],offset L$587 
2D98    EB 15                     JMP         L$378 
2D9A                          L$377:
2D9A    8B 94 02 02               MOV         DX,word ptr 0x202[SI] 
2D9E    8B 84 04 02               MOV         AX,word ptr 0x204[SI] 
2DA2    85 C0                     TEST        AX,AX 
2DA4    75 0E                     JNE         L$379 
2DA6    85 D2                     TEST        DX,DX 
2DA8    75 0A                     JNE         L$379 
2DAA    C7 46 DC 23 0D            MOV         word ptr -0x24[BP],offset L$588 
2DAF                          L$378:
2DAF    C7 46 FC 00 00            MOV         word ptr -0x4[BP],App_DATA2 
2DB4                          L$379:
2DB4    89 F0                     MOV         AX,SI 
2DB6    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
2DB9    0E                        PUSH        CS 
2DBA    E8 00 00                  CALL        long far LoadTask::GetBytesDownloaded() 
2DBD    89 46 E2                  MOV         word ptr -0x1e[BP],AX 
2DC0    89 56 EA                  MOV         word ptr -0x16[BP],DX 
2DC3    9A 00 00 00 00            CALL        clock_ 
2DC8    89 46 E4                  MOV         word ptr -0x1c[BP],AX 
2DCB    89 56 E8                  MOV         word ptr -0x18[BP],DX 
2DCE    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
2DD1    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
2DD4    8B 5E EC                  MOV         BX,word ptr -0x14[BP] 
2DD7    3B 07                     CMP         AX,word ptr [BX] 
2DD9    75 15                     JNE         L$380 
2DDB    8B 5E F0                  MOV         BX,word ptr -0x10[BP] 
2DDE    8B 4E F2                  MOV         CX,word ptr -0xe[BP] 
2DE1    8B 46 DC                  MOV         AX,word ptr -0x24[BP] 
2DE4    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
2DE7    9A 00 00 00 00            CALL        strcmp_ 
2DEC    85 C0                     TEST        AX,AX 
2DEE    74 02                     JE          L$381 
2DF0                          L$380:
2DF0    B0 01                     MOV         AL,0x01 
2DF2                          L$381:
2DF2    88 C4                     MOV         AH,AL 
2DF4    8B 56 EA                  MOV         DX,word ptr -0x16[BP] 
2DF7    C5 5E F6                  LDS         BX,dword ptr -0xa[BP] 
2DFA    3B 57 02                  CMP         DX,word ptr 0x2[BX] 
2DFD    75 07                     JNE         L$382 
2DFF    8B 56 E2                  MOV         DX,word ptr -0x1e[BP] 
2E02    3B 17                     CMP         DX,word ptr [BX] 
2E04    74 04                     JE          L$383 
2E06                          L$382:
2E06    B0 01                     MOV         AL,0x01 
2E08    EB 02                     JMP         L$384 
2E0A                          L$383:
2E0A    30 C0                     XOR         AL,AL 
2E0C                          L$384:
2E0C    80 7E 0E 00               CMP         byte ptr 0xe[BP],0x00 
2E10    75 21                     JNE         L$385 
2E12    84 E4                     TEST        AH,AH 
2E14    75 1D                     JNE         L$385 
2E16    84 C0                     TEST        AL,AL 
2E18    74 2D                     JE          L$387 
2E1A    8B 56 E4                  MOV         DX,word ptr -0x1c[BP] 
2E1D    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
2E20    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
2E23    2B 17                     SUB         DX,word ptr [BX] 
2E25    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
2E28    1B 47 02                  SBB         AX,word ptr 0x2[BX] 
2E2B    75 06                     JNE         L$385 
2E2D    81 FA F4 01               CMP         DX,0x01f4 
2E31    72 14                     JB          L$387 
2E33                          L$385:
2E33    83 7E D8 00               CMP         word ptr -0x28[BP],0x0000 
2E37    75 06                     JNE         L$386 
2E39    83 7E DA 00               CMP         word ptr -0x26[BP],0x0000 
2E3D    74 0B                     JE          L$388 
2E3F                          L$386:
2E3F    8B 46 DA                  MOV         AX,word ptr -0x26[BP] 
2E42    8B 56 D8                  MOV         DX,word ptr -0x28[BP] 
2E45    EB 09                     JMP         L$389 
2E47                          L$387:
2E47    E9 B8 00                  JMP         L$390 
2E4A                          L$388:
2E4A    B8 28 0D                  MOV         AX,offset L$589 
2E4D    BA 00 00                  MOV         DX,App_DATA2 
2E50                          L$389:
2E50    52                        PUSH        DX 
2E51    50                        PUSH        AX 
2E52    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2E55    FF B5 16 24               PUSH        word ptr 0x2416[DI] 
2E59    FF B5 14 24               PUSH        word ptr 0x2414[DI] 
2E5D    8A 9D 10 24               MOV         BL,byte ptr 0x2410[DI] 
2E61    30 FF                     XOR         BH,BH 
2E63    53                        PUSH        BX 
2E64    89 F0                     MOV         AX,SI 
2E66    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
2E69    0E                        PUSH        CS 
2E6A    E8 00 00                  CALL        bool far LoadTask::IsDownloadComplete() 
2E6D    30 E4                     XOR         AH,AH 
2E6F    50                        PUSH        AX 
2E70    89 F0                     MOV         AX,SI 
2E72    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
2E75    0E                        PUSH        CS 
2E76    E8 00 00                  CALL        bool far LoadTask::IsBusy() 
2E79    88 C3                     MOV         BL,AL 
2E7B    53                        PUSH        BX 
2E7C    89 F0                     MOV         AX,SI 
2E7E    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
2E81    0E                        PUSH        CS 
2E82    E8 00 00                  CALL        bool far LoadTask::HasContent() 
2E85    30 E4                     XOR         AH,AH 
2E87    50                        PUSH        AX 
2E88    89 F0                     MOV         AX,SI 
2E8A    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
2E8D    0E                        PUSH        CS 
2E8E    E8 00 00                  CALL        long far LoadTask::GetContentSize() 
2E91    52                        PUSH        DX 
2E92    50                        PUSH        AX 
2E93    FF 76 EA                  PUSH        word ptr -0x16[BP] 
2E96    FF 76 E2                  PUSH        word ptr -0x1e[BP] 
2E99    FF 76 FC                  PUSH        word ptr -0x4[BP] 
2E9C    FF 76 DC                  PUSH        word ptr -0x24[BP] 
2E9F    FF 76 EE                  PUSH        word ptr -0x12[BP] 
2EA2    FF 76 E8                  PUSH        word ptr -0x18[BP] 
2EA5    FF 76 E4                  PUSH        word ptr -0x1c[BP] 
2EA8    FF 76 E0                  PUSH        word ptr -0x20[BP] 
2EAB    FF 76 DE                  PUSH        word ptr -0x22[BP] 
2EAE    B8 00 00                  MOV         AX,App_DATA2 
2EB1    50                        PUSH        AX 
2EB2    B8 29 0D                  MOV         AX,offset L$590 
2EB5    50                        PUSH        AX 
2EB6    E8 00 00                  CALL        void far NetworkStatsLog( char const far *, ... ) 
2EB9    83 C4 2A                  ADD         SP,0x002a 
2EBC    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
2EBF    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
2EC2    8B 5E EC                  MOV         BX,word ptr -0x14[BP] 
2EC5    89 07                     MOV         word ptr [BX],AX 
2EC7    B8 2F 00                  MOV         AX,0x002f 
2ECA    50                        PUSH        AX 
2ECB    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
2ECE    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
2ED1    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
2ED4    8B 56 F2                  MOV         DX,word ptr -0xe[BP] 
2ED7    9A 00 00 00 00            CALL        strncpy_ 
2EDC    C5 5E F0                  LDS         BX,dword ptr -0x10[BP] 
2EDF    C6 47 2F 00               MOV         byte ptr 0x2f[BX],0x00 
2EE3    8B 46 E2                  MOV         AX,word ptr -0x1e[BP] 
2EE6    C5 5E F6                  LDS         BX,dword ptr -0xa[BP] 
2EE9    89 07                     MOV         word ptr [BX],AX 
2EEB    8B 46 EA                  MOV         AX,word ptr -0x16[BP] 
2EEE    89 47 02                  MOV         word ptr 0x2[BX],AX 
2EF1    8B 46 E4                  MOV         AX,word ptr -0x1c[BP] 
2EF4    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
2EF7    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
2EFA    89 07                     MOV         word ptr [BX],AX 
2EFC    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
2EFF    89 47 02                  MOV         word ptr 0x2[BX],AX 
2F02                          L$390:
2F02    89 EC                     MOV         SP,BP 
2F04    5D                        POP         BP 
2F05    5F                        POP         DI 
2F06    5E                        POP         SI 
2F07    CA 06 00                  RETF        0x0006 

Routine Size: 629 bytes,    Routine Base: App_TEXT + 2C95

2F0A                          void far App::MaybeLogLoopNetStats( bool ):
2F0A    51                        PUSH        CX 
2F0B    56                        PUSH        SI 
2F0C    57                        PUSH        DI 
2F0D    55                        PUSH        BP 
2F0E    89 E5                     MOV         BP,SP 
2F10    50                        PUSH        AX 
2F11    89 C6                     MOV         SI,AX 
2F13    89 56 FE                  MOV         word ptr -0x2[BP],DX 
2F16    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
2F1A    D0 E8                     SHR         AL,0x01 
2F1C    D0 E8                     SHR         AL,0x01 
2F1E    24 01                     AND         AL,0x01 
2F20    75 03                     JNE         L$392 
2F22                          L$391:
2F22    E9 C5 F9                  JMP         L$346 
2F25                          L$392:
2F25    9A 00 00 00 00            CALL        clock_ 
2F2A    89 C7                     MOV         DI,AX 
2F2C    89 D1                     MOV         CX,DX 
2F2E    84 DB                     TEST        BL,BL 
2F30    75 12                     JNE         L$393 
2F32    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2F35    2B 84 AE 26               SUB         AX,word ptr 0x26ae[SI] 
2F39    1B 94 B0 26               SBB         DX,word ptr 0x26b0[SI] 
2F3D    75 05                     JNE         L$393 
2F3F    3D F4 01                  CMP         AX,0x01f4 
2F42    72 DE                     JB          L$391 
2F44                          L$393:
2F44    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2F47    89 BC AE 26               MOV         word ptr 0x26ae[SI],DI 
2F4B    89 8C B0 26               MOV         word ptr 0x26b0[SI],CX 
2F4F    8A 84 12 24               MOV         AL,byte ptr 0x2412[SI] 
2F53    30 E4                     XOR         AH,AH 
2F55    50                        PUSH        AX 
2F56    FF B4 16 24               PUSH        word ptr 0x2416[SI] 
2F5A    FF B4 14 24               PUSH        word ptr 0x2414[SI] 
2F5E    8D 9C E4 02               LEA         BX,0x2e4[SI] 
2F62    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
2F65    2B 17                     SUB         DX,word ptr [BX] 
2F67    85 D2                     TEST        DX,DX 
2F69    7E 04                     JLE         L$394 
2F6B    B0 01                     MOV         AL,0x01 
2F6D    EB 02                     JMP         L$395 
2F6F                          L$394:
2F6F    30 C0                     XOR         AL,AL 
2F71                          L$395:
2F71    30 E4                     XOR         AH,AH 
2F73    50                        PUSH        AX 
2F74    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2F77    8A 44 40                  MOV         AL,byte ptr 0x40[SI] 
2F7A    84 C0                     TEST        AL,AL 
2F7C    74 02                     JE          L$396 
2F7E    B0 01                     MOV         AL,0x01 
2F80                          L$396:
2F80    30 E4                     XOR         AH,AH 
2F82    50                        PUSH        AX 
2F83    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2F86    8D 9C F0 12               LEA         BX,0x12f0[SI] 
2F8A    80 7F 04 05               CMP         byte ptr 0x4[BX],0x05 
2F8E    75 04                     JNE         L$397 
2F90    B0 01                     MOV         AL,0x01 
2F92    EB 02                     JMP         L$398 
2F94                          L$397:
2F94    30 C0                     XOR         AL,AL 
2F96                          L$398:
2F96    30 E4                     XOR         AH,AH 
2F98    50                        PUSH        AX 
2F99    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2F9C    8A 84 10 24               MOV         AL,byte ptr 0x2410[SI] 
2FA0    50                        PUSH        AX 
2FA1    8D 9C F8 21               LEA         BX,0x21f8[SI] 
2FA5    89 D8                     MOV         AX,BX 
2FA7    8C DA                     MOV         DX,DS 
2FA9    0E                        PUSH        CS 
2FAA    E8 00 00                  CALL        bool far LoadTask::HasContent() 
2FAD    30 E4                     XOR         AH,AH 
2FAF    50                        PUSH        AX 
2FB0    89 D8                     MOV         AX,BX 
2FB2    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
2FB5    0E                        PUSH        CS 
2FB6    E8 00 00                  CALL        bool far LoadTask::IsBusy() 
2FB9    30 E4                     XOR         AH,AH 
2FBB    50                        PUSH        AX 
2FBC    8D 9C E0 1F               LEA         BX,0x1fe0[SI] 
2FC0    89 D8                     MOV         AX,BX 
2FC2    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
2FC5    0E                        PUSH        CS 
2FC6    E8 00 00                  CALL        bool far LoadTask::HasContent() 
2FC9    30 E4                     XOR         AH,AH 
2FCB    50                        PUSH        AX 
2FCC    89 D8                     MOV         AX,BX 
2FCE    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
2FD1    0E                        PUSH        CS 
2FD2    E8 00 00                  CALL        bool far LoadTask::IsBusy() 
2FD5    30 E4                     XOR         AH,AH 
2FD7    50                        PUSH        AX 
2FD8    51                        PUSH        CX 
2FD9    57                        PUSH        DI 
2FDA    B8 00 00                  MOV         AX,App_DATA2 
2FDD    50                        PUSH        AX 
2FDE    B8 9C 0D                  MOV         AX,offset L$591 
2FE1    50                        PUSH        AX 
2FE2    E8 00 00                  CALL        void far NetworkStatsLog( char const far *, ... ) 
2FE5    83 C4 1E                  ADD         SP,0x001e 
2FE8    E9 FF F8                  JMP         L$346 

Routine Size: 225 bytes,    Routine Base: App_TEXT + 2F0A

2FEB                          void far App::ShowErrorPage( char const far * ):
2FEB    56                        PUSH        SI 
2FEC    57                        PUSH        DI 
2FED    55                        PUSH        BP 
2FEE    89 E5                     MOV         BP,SP 
2FF0    83 EC 06                  SUB         SP,0x0006 
2FF3    89 C7                     MOV         DI,AX 
2FF5    89 D6                     MOV         SI,DX 
2FF7    89 5E FC                  MOV         word ptr -0x4[BP],BX 
2FFA    89 4E FE                  MOV         word ptr -0x2[BP],CX 
2FFD    0E                        PUSH        CS 
2FFE    E8 00 00                  CALL        void far App::StopLoad() 
3001    89 F8                     MOV         AX,DI 
3003    89 F2                     MOV         DX,SI 
3005    0E                        PUSH        CS 
3006    E8 00 00                  CALL        void far App::ResetPage() 
3009    BB 2F 0E                  MOV         BX,offset L$592 
300C    B9 00 00                  MOV         CX,App_DATA2 
300F    89 F8                     MOV         AX,DI 
3011    89 F2                     MOV         DX,SI 
3013    9A 00 00 00 00            CALL        void far Page::SetTitle( char const far * ) 
3018    8D 85 E0 1F               LEA         AX,0x1fe0[DI] 
301C    89 F2                     MOV         DX,SI 
301E    0E                        PUSH        CS 
301F    E8 00 00                  CALL        char const far * far LoadTask::GetURL() 
3022    89 FB                     MOV         BX,DI 
3024    83 C3 42                  ADD         BX,0x0042 
3027    89 5E FA                  MOV         word ptr -0x6[BP],BX 
302A    89 C3                     MOV         BX,AX 
302C    89 D1                     MOV         CX,DX 
302E    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
3031    89 F2                     MOV         DX,SI 
3033    9A 00 00 00 00            CALL        strcpy_ 
3038    8D 85 22 1D               LEA         AX,0x1d22[DI] 
303C    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
303F    89 F1                     MOV         CX,SI 
3041    89 F2                     MOV         DX,SI 
3043    9A 00 00 00 00            CALL        void far AppInterface::UpdateAddressBar( URL const far & ) 
3048    81 C7 F0 12               ADD         DI,0x12f0 
304C    BB 35 0E                  MOV         BX,offset L$593 
304F    B9 00 00                  MOV         CX,App_DATA2 
3052    89 F8                     MOV         AX,DI 
3054    89 F2                     MOV         DX,SI 
3056    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
305B    BB 3C 0E                  MOV         BX,offset L$594 
305E    B9 00 00                  MOV         CX,App_DATA2 
3061    89 F8                     MOV         AX,DI 
3063    89 F2                     MOV         DX,SI 
3065    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
306A    BB 58 0E                  MOV         BX,offset L$595 
306D    B9 00 00                  MOV         CX,App_DATA2 
3070    89 F8                     MOV         AX,DI 
3072    89 F2                     MOV         DX,SI 
3074    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
3079    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
307C    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
307F    89 F8                     MOV         AX,DI 
3081    89 F2                     MOV         DX,SI 
3083    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
3088    BB 5D 0E                  MOV         BX,offset L$596 
308B                          L$399:
308B    B9 00 00                  MOV         CX,App_DATA2 
308E    89 F8                     MOV         AX,DI 
3090    89 F2                     MOV         DX,SI 
3092    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
3097    89 F8                     MOV         AX,DI 
3099    89 F2                     MOV         DX,SI 
309B    9A 00 00 00 00            CALL        void far HTMLParser::Finish() 
30A0                          L$400:
30A0    89 EC                     MOV         SP,BP 
30A2    5D                        POP         BP 
30A3    5F                        POP         DI 
30A4    5E                        POP         SI 
30A5    CB                        RETF        

Routine Size: 187 bytes,    Routine Base: App_TEXT + 2FEB

30A6                          void far App::ShowNoHTTPSPage():
30A6    53                        PUSH        BX 
30A7    51                        PUSH        CX 
30A8    56                        PUSH        SI 
30A9    57                        PUSH        DI 
30AA    55                        PUSH        BP 
30AB    89 E5                     MOV         BP,SP 
30AD    83 EC 06                  SUB         SP,0x0006 
30B0    89 C7                     MOV         DI,AX 
30B2    89 D6                     MOV         SI,DX 
30B4    0E                        PUSH        CS 
30B5    E8 00 00                  CALL        void far App::ResetPage() 
30B8    BB 65 0E                  MOV         BX,offset L$597 
30BB    B9 00 00                  MOV         CX,App_DATA2 
30BE    89 F8                     MOV         AX,DI 
30C0    89 F2                     MOV         DX,SI 
30C2    9A 00 00 00 00            CALL        void far Page::SetTitle( char const far * ) 
30C7    89 F8                     MOV         AX,DI 
30C9    05 E0 1F                  ADD         AX,0x1fe0 
30CC    89 46 FE                  MOV         word ptr -0x2[BP],AX 
30CF    89 F2                     MOV         DX,SI 
30D1    0E                        PUSH        CS 
30D2    E8 00 00                  CALL        char const far * far LoadTask::GetURL() 
30D5    89 FB                     MOV         BX,DI 
30D7    83 C3 42                  ADD         BX,0x0042 
30DA    89 5E FC                  MOV         word ptr -0x4[BP],BX 
30DD    89 C3                     MOV         BX,AX 
30DF    89 D1                     MOV         CX,DX 
30E1    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
30E4    89 F2                     MOV         DX,SI 
30E6    9A 00 00 00 00            CALL        strcpy_ 
30EB    8D 85 22 1D               LEA         AX,0x1d22[DI] 
30EF    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
30F2    89 F1                     MOV         CX,SI 
30F4    89 F2                     MOV         DX,SI 
30F6    9A 00 00 00 00            CALL        void far AppInterface::UpdateAddressBar( URL const far & ) 
30FB    89 F8                     MOV         AX,DI 
30FD    89 F2                     MOV         DX,SI 
30FF    0E                        PUSH        CS 
3100    E8 00 00                  CALL        void far App::StopLoad() 
3103    36 8B 1E 00 00            MOV         BX,word ptr SS:char const far * far frogFindURL 
3108    36 8B 0E 02 00            MOV         CX,word ptr SS:char const far * far frogFindURL+0x2 
310D    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
3110    89 F2                     MOV         DX,SI 
3112    9A 00 00 00 00            CALL        strcpy_ 
3117    B8 E1 01                  MOV         AX,0x01e1 
311A    50                        PUSH        AX 
311B    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
311E    89 F2                     MOV         DX,SI 
3120    0E                        PUSH        CS 
3121    E8 00 00                  CALL        char const far * far LoadTask::GetURL() 
3124    89 FB                     MOV         BX,DI 
3126    83 C3 61                  ADD         BX,0x0061 
3129    89 5E FA                  MOV         word ptr -0x6[BP],BX 
312C    89 C3                     MOV         BX,AX 
312E    89 D1                     MOV         CX,DX 
3130    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
3133    89 F2                     MOV         DX,SI 
3135    9A 00 00 00 00            CALL        strncpy_ 
313A    81 C7 F0 12               ADD         DI,0x12f0 
313E    BB 77 0E                  MOV         BX,offset L$598 
3141    B9 00 00                  MOV         CX,App_DATA2 
3144    89 F8                     MOV         AX,DI 
3146    89 F2                     MOV         DX,SI 
3148    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
314D    BB 7E 0E                  MOV         BX,offset L$599 
3150    B9 00 00                  MOV         CX,App_DATA2 
3153    89 F8                     MOV         AX,DI 
3155    89 F2                     MOV         DX,SI 
3157    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
315C    BB 99 0E                  MOV         BX,offset L$600 
315F    B9 00 00                  MOV         CX,App_DATA2 
3162    89 F8                     MOV         AX,DI 
3164    89 F2                     MOV         DX,SI 
3166    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
316B    BB 9E 0E                  MOV         BX,offset L$601 
316E    B9 00 00                  MOV         CX,App_DATA2 
3171    89 F8                     MOV         AX,DI 
3173    89 F2                     MOV         DX,SI 
3175    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
317A    BB CD 0E                  MOV         BX,offset L$602 
317D    B9 00 00                  MOV         CX,App_DATA2 
3180    89 F8                     MOV         AX,DI 
3182    89 F2                     MOV         DX,SI 
3184    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
3189    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
318C    89 F1                     MOV         CX,SI 
318E    89 F8                     MOV         AX,DI 
3190    89 F2                     MOV         DX,SI 
3192    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
3197    BB D7 0E                  MOV         BX,offset L$603 
319A    B9 00 00                  MOV         CX,App_DATA2 
319D    89 F8                     MOV         AX,DI 
319F    89 F2                     MOV         DX,SI 
31A1    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
31A6    BB FA 0E                  MOV         BX,offset L$604 
31A9    B9 00 00                  MOV         CX,App_DATA2 
31AC    89 F8                     MOV         AX,DI 
31AE    89 F2                     MOV         DX,SI 
31B0    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
31B5    89 F8                     MOV         AX,DI 
31B7    89 F2                     MOV         DX,SI 
31B9    9A 00 00 00 00            CALL        void far HTMLParser::Finish() 
31BE    E9 27 D5                  JMP         L$45 

Routine Size: 283 bytes,    Routine Base: App_TEXT + 30A6

31C1                          void far App::PreviousPage():
31C1    53                        PUSH        BX 
31C2    56                        PUSH        SI 
31C3    89 C6                     MOV         SI,AX 
31C5    8E DA                     MOV         DS,DX 
31C7    05 19 24                  ADD         AX,0x2419 
31CA    3B 84 1A 26               CMP         AX,word ptr 0x261a[SI] 
31CE    73 2F                     JAE         L$403 
31D0    8D 84 19 24               LEA         AX,0x2419[SI] 
31D4                          L$401:
31D4    FF 8C 1A 26               DEC         word ptr 0x261a[SI] 
31D8    3B 84 1A 26               CMP         AX,word ptr 0x261a[SI] 
31DC    73 0B                     JAE         L$402 
31DE    C4 9C 1A 26               LES         BX,dword ptr 0x261a[SI] 
31E2    26 80 7F FF 00            CMP         byte ptr ES:-0x1[BX],0x00 
31E7    75 EB                     JNE         L$401 
31E9                          L$402:
31E9    31 C0                     XOR         AX,AX 
31EB    50                        PUSH        AX 
31EC    50                        PUSH        AX 
31ED    FF B4 1C 26               PUSH        word ptr 0x261c[SI] 
31F1    FF B4 1A 26               PUSH        word ptr 0x261a[SI] 
31F5    31 DB                     XOR         BX,BX 
31F7    89 F0                     MOV         AX,SI 
31F9    8C DA                     MOV         DX,DS 
31FB    0E                        PUSH        CS 
31FC    E8 00 00                  CALL        void far App::RequestNewPage( HTTPRequest::RequestType, char const far *, HTTPOptions far * ) 
31FF                          L$403:
31FF    5E                        POP         SI 
3200    5B                        POP         BX 
3201    CB                        RETF        

Routine Size: 65 bytes,    Routine Base: App_TEXT + 31C1

3202                          void far App::NextPage():
3202    53                        PUSH        BX 
3203    51                        PUSH        CX 
3204    56                        PUSH        SI 
3205    89 C6                     MOV         SI,AX 
3207    89 D1                     MOV         CX,DX 
3209    8E DA                     MOV         DS,DX 
320B    C5 9C 1A 26               LDS         BX,dword ptr 0x261a[SI] 
320F    80 3F 00                  CMP         byte ptr [BX],0x00 
3212    75 03                     JNE         L$405 
3214                          L$404:
3214    E9 D5 D4                  JMP         L$48 
3217                          L$405:
3217    89 D8                     MOV         AX,BX 
3219    8C DA                     MOV         DX,DS 
321B    9A 00 00 00 00            CALL        strlen_ 
3220    8E D9                     MOV         DS,CX 
3222    C5 94 1A 26               LDS         DX,dword ptr 0x261a[SI] 
3226    89 C3                     MOV         BX,AX 
3228    01 D3                     ADD         BX,DX 
322A    1E                        PUSH        DS 
322B    07                        POP         ES 
322C    43                        INC         BX 
322D    8D 84 19 26               LEA         AX,0x2619[SI] 
3231    39 C3                     CMP         BX,AX 
3233    73 DF                     JAE         L$404 
3235    80 3F 00                  CMP         byte ptr [BX],0x00 
3238    74 DA                     JE          L$404 
323A    8E C1                     MOV         ES,CX 
323C    26 89 9C 1A 26            MOV         word ptr ES:0x261a[SI],BX 
3241    26 8C 9C 1C 26            MOV         word ptr ES:0x261c[SI],DS 
3246    31 C0                     XOR         AX,AX 
3248    50                        PUSH        AX 
3249    50                        PUSH        AX 
324A    8E D9                     MOV         DS,CX 
324C    FF B4 1C 26               PUSH        word ptr 0x261c[SI] 
3250    FF B4 1A 26               PUSH        word ptr 0x261a[SI] 
3254    31 DB                     XOR         BX,BX 
3256    89 F0                     MOV         AX,SI 
3258    89 CA                     MOV         DX,CX 
325A    0E                        PUSH        CS 
325B    E8 00 00                  CALL        void far App::RequestNewPage( HTTPRequest::RequestType, char const far *, HTTPOptions far * ) 
325E    EB B4                     JMP         L$404 

Routine Size: 94 bytes,    Routine Base: App_TEXT + 3202

3260                          void far App::ReloadPage():
3260    53                        PUSH        BX 
3261    56                        PUSH        SI 
3262    89 C6                     MOV         SI,AX 
3264    8E DA                     MOV         DS,DX 
3266    C4 9C 1A 26               LES         BX,dword ptr 0x261a[SI] 
326A    26 80 3F 00               CMP         byte ptr ES:[BX],0x00 
326E    74 0E                     JE          L$406 
3270    31 C0                     XOR         AX,AX 
3272    50                        PUSH        AX 
3273    50                        PUSH        AX 
3274    06                        PUSH        ES 
3275    53                        PUSH        BX 
3276    31 DB                     XOR         BX,BX 
3278    89 F0                     MOV         AX,SI 
327A    0E                        PUSH        CS 
327B    E8 00 00                  CALL        void far App::RequestNewPage( HTTPRequest::RequestType, char const far *, HTTPOptions far * ) 
327E                          L$406:
327E    5E                        POP         SI 
327F    5B                        POP         BX 
3280    CB                        RETF        

Routine Size: 33 bytes,    Routine Base: App_TEXT + 3260

3281                          void far App::LoadImageNodeContent( Node far * ):
3281    56                        PUSH        SI 
3282    57                        PUSH        DI 
3283    55                        PUSH        BP 
3284    89 E5                     MOV         BP,SP 
3286    83 EC 06                  SUB         SP,0x0006 
3289    89 C7                     MOV         DI,AX 
328B    89 56 FA                  MOV         word ptr -0x6[BP],DX 
328E    89 DA                     MOV         DX,BX 
3290    8E D9                     MOV         DS,CX 
3292    8E 46 FA                  MOV         ES,word ptr -0x6[BP] 
3295    26 89 9D 14 24            MOV         word ptr ES:0x2414[DI],BX 
329A    26 89 8D 16 24            MOV         word ptr ES:0x2416[DI],CX 
329F    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
32A2    24 7F                     AND         AL,0x7f 
32A4    34 C0                     XOR         AL,0xc0 
32A6    04 40                     ADD         AL,0x40 
32A8    98                        CBW         
32A9    89 C3                     MOV         BX,AX 
32AB    D1 E3                     SHL         BX,0x01 
32AD    D1 E3                     SHL         BX,0x01 
32AF    36 C4 B7 00 00            LES         SI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
32B4    26 8B 1C                  MOV         BX,word ptr ES:[SI] 
32B7    89 5E FC                  MOV         word ptr -0x4[BP],BX 
32BA    26 8B 44 02               MOV         AX,word ptr ES:0x2[SI] 
32BE    89 46 FE                  MOV         word ptr -0x2[BP],AX 
32C1    8D 85 F8 21               LEA         AX,0x21f8[DI] 
32C5    FF 76 FA                  PUSH        word ptr -0x6[BP] 
32C8    50                        PUSH        AX 
32C9    89 D3                     MOV         BX,DX 
32CB    89 F0                     MOV         AX,SI 
32CD    8C C2                     MOV         DX,ES 
32CF    C5 76 FC                  LDS         SI,dword ptr -0x4[BP] 
32D2    FF 5C 20                  CALL        dword ptr 0x20[SI] 
32D5    E9 C8 FD                  JMP         L$400 

Routine Size: 87 bytes,    Routine Base: App_TEXT + 3281

32D8                          void far VideoDriver::InvertVideoOutput():
32D8    53                        PUSH        BX 
32D9    51                        PUSH        CX 
32DA    56                        PUSH        SI 
32DB    57                        PUSH        DI 
32DC    55                        PUSH        BP 
32DD    89 E5                     MOV         BP,SP 
32DF    83 EC 10                  SUB         SP,0x0010 
32E2    89 C3                     MOV         BX,AX 
32E4    89 D1                     MOV         CX,DX 
32E6    8E DA                     MOV         DS,DX 
32E8    C5 77 04                  LDS         SI,dword ptr 0x4[BX] 
32EB    80 7C 08 00               CMP         byte ptr 0x8[SI],0x00 
32EF    74 03                     JE          L$407 
32F1    E9 F4 D3                  JMP         L$45 
32F4                          L$407:
32F4    36 A0 00 00               MOV         AL,byte ptr SS:AppConfig far App::config 
32F8    D0 E8                     SHR         AL,0x01 
32FA    D0 E8                     SHR         AL,0x01 
32FC    24 01                     AND         AL,0x01 
32FE    75 04                     JNE         L$408 
3300    B0 01                     MOV         AL,0x01 
3302    EB 02                     JMP         L$409 
3304                          L$408:
3304    30 C0                     XOR         AL,AL 
3306                          L$409:
3306    24 01                     AND         AL,0x01 
3308    36 80 26 00 00 FB         AND         byte ptr SS:AppConfig far App::config,0xfb 
330E    D0 E0                     SHL         AL,0x01 
3310    D0 E0                     SHL         AL,0x01 
3312    36 08 06 00 00            OR          byte ptr SS:AppConfig far App::config,AL 
3317    8E D9                     MOV         DS,CX 
3319    8B 77 04                  MOV         SI,word ptr 0x4[BX] 
331C    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
331F    8B 3F                     MOV         DI,word ptr [BX] 
3321    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
3324    89 76 F0                  MOV         word ptr -0x10[BP],SI 
3327    89 46 F2                  MOV         word ptr -0xe[BP],AX 
332A    31 C0                     XOR         AX,AX 
332C    89 46 F4                  MOV         word ptr -0xc[BP],AX 
332F    89 46 F6                  MOV         word ptr -0xa[BP],AX 
3332    89 7E F8                  MOV         word ptr -0x8[BP],DI 
3335    89 56 FA                  MOV         word ptr -0x6[BP],DX 
3338    89 46 FC                  MOV         word ptr -0x4[BP],AX 
333B    89 46 FE                  MOV         word ptr -0x2[BP],AX 
333E    36 C5 36 00 00            LDS         SI,dword ptr SS:InputDriver far * far Platform::input 
3343    C4 3C                     LES         DI,dword ptr [SI] 
3345    89 F0                     MOV         AX,SI 
3347    8C DA                     MOV         DX,DS 
3349    26 FF 5D 0C               CALL        dword ptr ES:0xc[DI] 
334D    C5 76 F0                  LDS         SI,dword ptr -0x10[BP] 
3350    8B 74 0A                  MOV         SI,word ptr 0xa[SI] 
3353    8B 7E F0                  MOV         DI,word ptr -0x10[BP] 
3356    8E 5D 0C                  MOV         DS,word ptr 0xc[DI] 
3359    8E C1                     MOV         ES,CX 
335B    26 FF 77 02               PUSH        word ptr ES:0x2[BX] 
335F    26 FF 37                  PUSH        word ptr ES:[BX] 
3362    31 C0                     XOR         AX,AX 
3364    50                        PUSH        AX 
3365    50                        PUSH        AX 
3366    8C D1                     MOV         CX,SS 
3368    8D 5E F0                  LEA         BX,-0x10[BP] 
336B    89 F8                     MOV         AX,DI 
336D    8B 56 F2                  MOV         DX,word ptr -0xe[BP] 
3370    FF 5C 10                  CALL        dword ptr 0x10[SI] 
3373    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
3378    C4 37                     LES         SI,dword ptr [BX] 
337A    89 D8                     MOV         AX,BX 
337C    8C DA                     MOV         DX,DS 
337E    26 FF 5C 10               CALL        dword ptr ES:0x10[SI] 
3382    E9 63 D3                  JMP         L$45 

Routine Size: 173 bytes,    Routine Base: App_TEXT + 32D8

3385                          void far App::ShowDownloadProgressPage( char const far * ):
3385    56                        PUSH        SI 
3386    57                        PUSH        DI 
3387    55                        PUSH        BP 
3388    89 E5                     MOV         BP,SP 
338A    50                        PUSH        AX 
338B    50                        PUSH        AX 
338C    50                        PUSH        AX 
338D    89 D6                     MOV         SI,DX 
338F    89 5E FC                  MOV         word ptr -0x4[BP],BX 
3392    89 4E FE                  MOV         word ptr -0x2[BP],CX 
3395    0E                        PUSH        CS 
3396    E8 00 00                  CALL        void far App::ResetPage() 
3399    8B 7E FA                  MOV         DI,word ptr -0x6[BP] 
339C    81 C7 F0 12               ADD         DI,0x12f0 
33A0    BB 02 0F                  MOV         BX,offset L$605 
33A3    B9 00 00                  MOV         CX,App_DATA2 
33A6    89 F8                     MOV         AX,DI 
33A8    89 F2                     MOV         DX,SI 
33AA    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
33AF    BB 17 0F                  MOV         BX,offset L$606 
33B2    B9 00 00                  MOV         CX,App_DATA2 
33B5    89 F8                     MOV         AX,DI 
33B7    89 F2                     MOV         DX,SI 
33B9    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
33BE    BB 2C 0F                  MOV         BX,offset L$607 
33C1    B9 00 00                  MOV         CX,App_DATA2 
33C4    89 F8                     MOV         AX,DI 
33C6    89 F2                     MOV         DX,SI 
33C8    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
33CD    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
33D0    83 C3 42                  ADD         BX,0x0042 
33D3    89 F1                     MOV         CX,SI 
33D5    89 F8                     MOV         AX,DI 
33D7    89 F2                     MOV         DX,SI 
33D9    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
33DE    BB 31 0F                  MOV         BX,offset L$608 
33E1    B9 00 00                  MOV         CX,App_DATA2 
33E4    89 F8                     MOV         AX,DI 
33E6    89 F2                     MOV         DX,SI 
33E8    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
33ED    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
33F0    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
33F3    89 F8                     MOV         AX,DI 
33F5    89 F2                     MOV         DX,SI 
33F7    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
33FC    BB 3A 0F                  MOV         BX,offset L$609 
33FF    B9 00 00                  MOV         CX,App_DATA2 
3402    89 F8                     MOV         AX,DI 
3404    89 F2                     MOV         DX,SI 
3406    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
340B    BB 3F 0F                  MOV         BX,offset L$610 
340E    B9 00 00                  MOV         CX,App_DATA2 
3411    89 F8                     MOV         AX,DI 
3413    89 F2                     MOV         DX,SI 
3415    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
341A    BB 59 0F                  MOV         BX,offset L$611 
341D    B9 00 00                  MOV         CX,App_DATA2 
3420    89 F8                     MOV         AX,DI 
3422    89 F2                     MOV         DX,SI 
3424    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
3429    BB 7F 0F                  MOV         BX,offset L$612 
342C    B9 00 00                  MOV         CX,App_DATA2 
342F    89 F8                     MOV         AX,DI 
3431    89 F2                     MOV         DX,SI 
3433    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
3438    BB 87 0F                  MOV         BX,offset L$613 
343B    E9 4D FC                  JMP         L$399 

Routine Size: 185 bytes,    Routine Base: App_TEXT + 3385

343E                          void far App::ShowDownloadDialogPage():
343E    53                        PUSH        BX 
343F    51                        PUSH        CX 
3440    56                        PUSH        SI 
3441    57                        PUSH        DI 
3442    55                        PUSH        BP 
3443    89 E5                     MOV         BP,SP 
3445    81 EC C2 00               SUB         SP,0x00c2 
3449    50                        PUSH        AX 
344A    52                        PUSH        DX 
344B    81 ED 80 00               SUB         BP,0x0080 
344F    89 C6                     MOV         SI,AX 
3451    81 C6 F0 12               ADD         SI,0x12f0 
3455    BB 9F 0F                  MOV         BX,offset L$614 
3458    B9 00 00                  MOV         CX,App_DATA2 
345B    89 F0                     MOV         AX,SI 
345D    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
3462    BB B4 0F                  MOV         BX,offset L$615 
3465    B9 00 00                  MOV         CX,App_DATA2 
3468    89 F0                     MOV         AX,SI 
346A    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
346D    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
3472    BB E0 0F                  MOV         BX,offset L$616 
3475    B9 00 00                  MOV         CX,App_DATA2 
3478    89 F0                     MOV         AX,SI 
347A    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
347D    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
3482    8B 7E BC                  MOV         DI,word ptr -0x44[BP] 
3485    81 C7 E0 1F               ADD         DI,0x1fe0 
3489    89 FB                     MOV         BX,DI 
348B    8B 4E BA                  MOV         CX,word ptr -0x46[BP] 
348E    89 F0                     MOV         AX,SI 
3490    89 CA                     MOV         DX,CX 
3492    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
3497    BB E5 0F                  MOV         BX,offset L$617 
349A    B9 00 00                  MOV         CX,App_DATA2 
349D    89 F0                     MOV         AX,SI 
349F    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
34A2    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
34A7    89 F8                     MOV         AX,DI 
34A9    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
34AC    0E                        PUSH        CS 
34AD    E8 00 00                  CALL        char const far * far LoadTask::GetContentType() 
34B0    89 C3                     MOV         BX,AX 
34B2    89 D1                     MOV         CX,DX 
34B4    89 F0                     MOV         AX,SI 
34B6    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
34B9    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
34BE    8E 5E BA                  MOV         DS,word ptr -0x46[BP] 
34C1    8B 7E BC                  MOV         DI,word ptr -0x44[BP] 
34C4    8B BD E2 21               MOV         DI,word ptr 0x21e2[DI] 
34C8    8B 5E BC                  MOV         BX,word ptr -0x44[BP] 
34CB    8E 9F E4 21               MOV         DS,word ptr 0x21e4[BX] 
34CF    8B 85 8E 08               MOV         AX,word ptr 0x88e[DI] 
34D3    89 46 7E                  MOV         word ptr 0x7e[BP],AX 
34D6    8B BD 90 08               MOV         DI,word ptr 0x890[DI] 
34DA    09 F8                     OR          AX,DI 
34DC    74 52                     JE          L$413 
34DE    BB FB 0F                  MOV         BX,offset L$618 
34E1    B9 00 00                  MOV         CX,App_DATA2 
34E4    89 F0                     MOV         AX,SI 
34E6    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
34E9    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
34EE    85 FF                     TEST        DI,DI 
34F0    7C 09                     JL          L$410 
34F2    75 14                     JNE         L$411 
34F4    81 7E 7E E8 03            CMP         word ptr 0x7e[BP],0x03e8 
34F9    73 0D                     JAE         L$411 
34FB                          L$410:
34FB    57                        PUSH        DI 
34FC    FF 76 7E                  PUSH        word ptr 0x7e[BP] 
34FF    B8 00 00                  MOV         AX,App_DATA2 
3502    50                        PUSH        AX 
3503    B8 06 10                  MOV         AX,offset L$619 
3506    EB 43                     JMP         L$415 
3508                          L$411:
3508    83 FF 0F                  CMP         DI,0x000f 
350B    7C 09                     JL          L$412 
350D    75 23                     JNE         L$414 
350F    81 7E 7E 40 42            CMP         word ptr 0x7e[BP],0x4240 
3514    73 1C                     JAE         L$414 
3516                          L$412:
3516    8B 46 7E                  MOV         AX,word ptr 0x7e[BP] 
3519    89 FA                     MOV         DX,DI 
351B    BB E8 03                  MOV         BX,0x03e8 
351E    31 C9                     XOR         CX,CX 
3520    9A 00 00 00 00            CALL        __I4D 
3525    52                        PUSH        DX 
3526    50                        PUSH        AX 
3527    B8 00 00                  MOV         AX,App_DATA2 
352A    50                        PUSH        AX 
352B    B8 0F 10                  MOV         AX,offset L$620 
352E    EB 1B                     JMP         L$415 
3530                          L$413:
3530    EB 3E                     JMP         L$416 
3532                          L$414:
3532    8B 46 7E                  MOV         AX,word ptr 0x7e[BP] 
3535    89 FA                     MOV         DX,DI 
3537    BB 40 42                  MOV         BX,0x4240 
353A    B9 0F 00                  MOV         CX,0x000f 
353D    9A 00 00 00 00            CALL        __I4D 
3542    52                        PUSH        DX 
3543    50                        PUSH        AX 
3544    B8 00 00                  MOV         AX,App_DATA2 
3547    50                        PUSH        AX 
3548    B8 15 10                  MOV         AX,offset L$621 
354B                          L$415:
354B    50                        PUSH        AX 
354C    B8 20 00                  MOV         AX,0x0020 
354F    50                        PUSH        AX 
3550    8D 56 4E                  LEA         DX,0x4e[BP] 
3553    16                        PUSH        SS 
3554    52                        PUSH        DX 
3555    9A 00 00 00 00            CALL        snprintf_ 
355A    83 C4 0E                  ADD         SP,0x000e 
355D    8B 46 BC                  MOV         AX,word ptr -0x44[BP] 
3560    05 F0 12                  ADD         AX,0x12f0 
3563    8C D1                     MOV         CX,SS 
3565    8D 5E 4E                  LEA         BX,0x4e[BP] 
3568    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
356B    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
3570                          L$416:
3570    8B 4E BA                  MOV         CX,word ptr -0x46[BP] 
3573    8B 46 BC                  MOV         AX,word ptr -0x44[BP] 
3576    05 E0 1F                  ADD         AX,0x1fe0 
3579                          L$417:
3579    89 46 7C                  MOV         word ptr 0x7c[BP],AX 
357C    BB 2F 00                  MOV         BX,0x002f 
357F    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
3582    89 CA                     MOV         DX,CX 
3584    9A 00 00 00 00            CALL        strchr_ 
3589    85 D2                     TEST        DX,DX 
358B    75 04                     JNE         L$418 
358D    85 C0                     TEST        AX,AX 
358F    74 05                     JE          L$419 
3591                          L$418:
3591    89 D1                     MOV         CX,DX 
3593    40                        INC         AX 
3594    EB E3                     JMP         L$417 
3596                          L$419:
3596    31 F6                     XOR         SI,SI 
3598    31 D2                     XOR         DX,DX 
359A    8E D9                     MOV         DS,CX 
359C    EB 0C                     JMP         L$421 
359E                          L$420:
359E    89 D7                     MOV         DI,DX 
35A0    88 43 6E                  MOV         byte ptr 0x6e[BP+DI],AL 
35A3    46                        INC         SI 
35A4    42                        INC         DX 
35A5    83 FA 08                  CMP         DX,0x0008 
35A8    7D 0F                     JGE         L$422 
35AA                          L$421:
35AA    8B 7E 7C                  MOV         DI,word ptr 0x7c[BP] 
35AD    01 D7                     ADD         DI,DX 
35AF    8A 05                     MOV         AL,byte ptr [DI] 
35B1    84 C0                     TEST        AL,AL 
35B3    74 04                     JE          L$422 
35B5    3C 2E                     CMP         AL,0x2e 
35B7    75 E5                     JNE         L$420 
35B9                          L$422:
35B9    BB 2E 00                  MOV         BX,0x002e 
35BC    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
35BF    89 CA                     MOV         DX,CX 
35C1    9A 00 00 00 00            CALL        strchr_ 
35C6    89 C3                     MOV         BX,AX 
35C8    8E C2                     MOV         ES,DX 
35CA    85 D2                     TEST        DX,DX 
35CC    75 04                     JNE         L$423 
35CE    85 C0                     TEST        AX,AX 
35D0    74 14                     JE          L$425 
35D2                          L$423:
35D2    31 C0                     XOR         AX,AX 
35D4    06                        PUSH        ES 
35D5    1F                        POP         DS 
35D6                          L$424:
35D6    89 DF                     MOV         DI,BX 
35D8    01 C7                     ADD         DI,AX 
35DA    8A 15                     MOV         DL,byte ptr [DI] 
35DC    88 52 6E                  MOV         byte ptr 0x6e[BP+SI],DL 
35DF    46                        INC         SI 
35E0    40                        INC         AX 
35E1    3D 04 00                  CMP         AX,0x0004 
35E4    7C F0                     JL          L$424 
35E6                          L$425:
35E6    C6 42 6E 00               MOV         byte ptr 0x6e[BP+SI],0x00 
35EA    8B 76 BC                  MOV         SI,word ptr -0x44[BP] 
35ED    81 C6 F0 12               ADD         SI,0x12f0 
35F1    BB 1B 10                  MOV         BX,offset L$622 
35F4    B9 00 00                  MOV         CX,App_DATA2 
35F7    89 F0                     MOV         AX,SI 
35F9    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
35FC    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
3601    BB 24 10                  MOV         BX,offset L$623 
3604    B9 00 00                  MOV         CX,App_DATA2 
3607    89 F0                     MOV         AX,SI 
3609    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
360C    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
3611    BB 40 10                  MOV         BX,offset L$624 
3614    B9 00 00                  MOV         CX,App_DATA2 
3617    89 F0                     MOV         AX,SI 
3619    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
361C    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
3621    BB 90 00                  MOV         BX,0x0090 
3624    8C D2                     MOV         DX,SS 
3626    8D 46 BE                  LEA         AX,-0x42[BP] 
3629    9A 00 00 00 00            CALL        getcwd_ 
362E    85 D2                     TEST        DX,DX 
3630    75 2C                     JNE         L$426 
3632    85 C0                     TEST        AX,AX 
3634    75 28                     JNE         L$426 
3636    BB 73 10                  MOV         BX,offset L$625 
3639    B9 00 00                  MOV         CX,App_DATA2 
363C    89 F0                     MOV         AX,SI 
363E    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
3641    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
3646    9A 00 00 00 00            CALL        __get_errno_ptr_ 
364B    89 C7                     MOV         DI,AX 
364D    8E DA                     MOV         DS,DX 
364F    8B 05                     MOV         AX,word ptr [DI] 
3651    9A 00 00 00 00            CALL        strerror_ 
3656    89 C3                     MOV         BX,AX 
3658    89 D1                     MOV         CX,DX 
365A    89 F0                     MOV         AX,SI 
365C    EB 3C                     JMP         L$428 
365E                          L$426:
365E    8C D1                     MOV         CX,SS 
3660    8D 5E BE                  LEA         BX,-0x42[BP] 
3663    89 F0                     MOV         AX,SI 
3665    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
3668    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
366D    8C D2                     MOV         DX,SS 
366F    8D 46 BE                  LEA         AX,-0x42[BP] 
3672    9A 00 00 00 00            CALL        strlen_ 
3677    89 C7                     MOV         DI,AX 
3679    80 7B BD 5C               CMP         byte ptr -0x43[BP+DI],0x5c 
367D    74 10                     JE          L$427 
367F    BB 8C 10                  MOV         BX,offset L$626 
3682    B9 00 00                  MOV         CX,App_DATA2 
3685    89 F0                     MOV         AX,SI 
3687    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
368A    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
368F                          L$427:
368F    8B 46 BC                  MOV         AX,word ptr -0x44[BP] 
3692    05 F0 12                  ADD         AX,0x12f0 
3695    8C D1                     MOV         CX,SS 
3697    8D 5E 6E                  LEA         BX,0x6e[BP] 
369A                          L$428:
369A    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
369D    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
36A2    8B 76 BC                  MOV         SI,word ptr -0x44[BP] 
36A5    81 C6 F0 12               ADD         SI,0x12f0 
36A9    BB 8E 10                  MOV         BX,offset L$627 
36AC    B9 00 00                  MOV         CX,App_DATA2 
36AF    89 F0                     MOV         AX,SI 
36B1    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
36B4    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
36B9    BB 96 10                  MOV         BX,offset L$628 
36BC    B9 00 00                  MOV         CX,App_DATA2 
36BF    89 F0                     MOV         AX,SI 
36C1    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
36C4    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
36C9    BB 9B 10                  MOV         BX,offset L$629 
36CC    B9 00 00                  MOV         CX,App_DATA2 
36CF    89 F0                     MOV         AX,SI 
36D1    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
36D4    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
36D9    BB C3 10                  MOV         BX,offset L$630 
36DC    B9 00 00                  MOV         CX,App_DATA2 
36DF    89 F0                     MOV         AX,SI 
36E1    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
36E4    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
36E9    BB CB 10                  MOV         BX,offset L$631 
36EC    B9 00 00                  MOV         CX,App_DATA2 
36EF    89 F0                     MOV         AX,SI 
36F1    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
36F4    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
36F9    89 F0                     MOV         AX,SI 
36FB    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
36FE    9A 00 00 00 00            CALL        void far HTMLParser::Finish() 
3703    8D A6 80 00               LEA         SP,0x80[BP] 
3707    E9 E0 CF                  JMP         L$46 

Routine Size: 716 bytes,    Routine Base: App_TEXT + 343E

370A                          void far App::ShowRequestedDownloadDialogPage():
370A    53                        PUSH        BX 
370B    51                        PUSH        CX 
370C    56                        PUSH        SI 
370D    57                        PUSH        DI 
370E    55                        PUSH        BP 
370F    89 E5                     MOV         BP,SP 
3711    83 EC 06                  SUB         SP,0x0006 
3714    89 C6                     MOV         SI,AX 
3716    89 56 FE                  MOV         word ptr -0x2[BP],DX 
3719    0E                        PUSH        CS 
371A    E8 00 00                  CALL        void far App::ResetPage() 
371D    8D BC E0 1F               LEA         DI,0x1fe0[SI] 
3721    89 F8                     MOV         AX,DI 
3723    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
3726    0E                        PUSH        CS 
3727    E8 00 00                  CALL        char const far * far LoadTask::GetURL() 
372A    89 F3                     MOV         BX,SI 
372C    83 C3 42                  ADD         BX,0x0042 
372F    89 5E FA                  MOV         word ptr -0x6[BP],BX 
3732    89 C3                     MOV         BX,AX 
3734    89 D1                     MOV         CX,DX 
3736    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
3739    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
373C    9A 00 00 00 00            CALL        strcpy_ 
3741    89 F0                     MOV         AX,SI 
3743    05 22 1D                  ADD         AX,0x1d22 
3746    89 46 FC                  MOV         word ptr -0x4[BP],AX 
3749    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
374C    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
374F    89 CA                     MOV         DX,CX 
3751    9A 00 00 00 00            CALL        void far AppInterface::UpdateAddressBar( URL const far & ) 
3756    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
3759    C7 84 14 24 00 00         MOV         word ptr 0x2414[SI],0x0000 
375F    C7 84 16 24 00 00         MOV         word ptr 0x2416[SI],0x0000 
3765    31 C0                     XOR         AX,AX 
3767    50                        PUSH        AX 
3768    BB E3 10                  MOV         BX,offset L$632 
376B    B9 00 00                  MOV         CX,App_DATA2 
376E    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
3771    8C DA                     MOV         DX,DS 
3773    9A 00 00 00 00            CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
3778    89 F0                     MOV         AX,SI 
377A    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
377D    0E                        PUSH        CS 
377E    E8 00 00                  CALL        void far App::ShowDownloadDialogPage() 
3781    89 F8                     MOV         AX,DI 
3783    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
3786    0E                        PUSH        CS 
3787    E8 00 00                  CALL        void far LoadTask::Stop() 
378A    E9 5B CF                  JMP         L$45 

Routine Size: 131 bytes,    Routine Base: App_TEXT + 370A

378D                          void far App::BeginFileDownload( char const far * ):
378D    56                        PUSH        SI 
378E    57                        PUSH        DI 
378F    55                        PUSH        BP 
3790    89 E5                     MOV         BP,SP 
3792    83 EC 08                  SUB         SP,0x0008 
3795    89 C6                     MOV         SI,AX 
3797    89 56 FE                  MOV         word ptr -0x2[BP],DX 
379A    89 5E F8                  MOV         word ptr -0x8[BP],BX 
379D    89 CF                     MOV         DI,CX 
379F    BB F8 10                  MOV         BX,offset L$633 
37A2    B9 00 00                  MOV         CX,App_DATA2 
37A5    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
37A8    89 FA                     MOV         DX,DI 
37AA    9A 00 00 00 00            CALL        fopen_ 
37AF    89 46 FA                  MOV         word ptr -0x6[BP],AX 
37B2    89 56 FC                  MOV         word ptr -0x4[BP],DX 
37B5    85 D2                     TEST        DX,DX 
37B7    75 07                     JNE         L$430 
37B9    85 C0                     TEST        AX,AX 
37BB    75 03                     JNE         L$430 
37BD                          L$429:
37BD    E9 E0 F8                  JMP         L$400 
37C0                          L$430:
37C0    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
37C3    89 F9                     MOV         CX,DI 
37C5    89 F0                     MOV         AX,SI 
37C7    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
37CA    0E                        PUSH        CS 
37CB    E8 00 00                  CALL        void far App::ShowDownloadProgressPage( char const far * ) 
37CE    31 C0                     XOR         AX,AX 
37D0    50                        PUSH        AX 
37D1    50                        PUSH        AX 
37D2    8D 84 E0 1F               LEA         AX,0x1fe0[SI] 
37D6    FF 76 FE                  PUSH        word ptr -0x2[BP] 
37D9    50                        PUSH        AX 
37DA    31 DB                     XOR         BX,BX 
37DC    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
37DF    0E                        PUSH        CS 
37E0    E8 00 00                  CALL        void far LoadTask::Load( HTTPRequest::RequestType, char const far *, HTTPOptions far * ) 
37E3    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
37E6    C6 84 10 24 01            MOV         byte ptr 0x2410[SI],0x01 
37EB    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
37EE    89 84 EA 21               MOV         word ptr 0x21ea[SI],AX 
37F2    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
37F5    89 84 EC 21               MOV         word ptr 0x21ec[SI],AX 
37F9    BB 01 00                  MOV         BX,0x0001 
37FC    89 F0                     MOV         AX,SI 
37FE    8C DA                     MOV         DX,DS 
3800    0E                        PUSH        CS 
3801    E8 00 00                  CALL        void far App::SetBulkTransferActive( bool ) 
3804    31 C0                     XOR         AX,AX 
3806    50                        PUSH        AX 
3807    8D 84 22 1D               LEA         AX,0x1d22[SI] 
380B    BB FB 10                  MOV         BX,offset L$634 
380E    B9 00 00                  MOV         CX,App_DATA2 
3811    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
3814    9A 00 00 00 00            CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
3819    EB A2                     JMP         L$429 

Routine Size: 142 bytes,    Routine Base: App_TEXT + 378D

381B                          void far App::CancelFileDownload():
381B    53                        PUSH        BX 
381C    51                        PUSH        CX 
381D    56                        PUSH        SI 
381E    89 C3                     MOV         BX,AX 
3820    89 D6                     MOV         SI,DX 
3822    8E DA                     MOV         DS,DX 
3824    8B 87 EA 21               MOV         AX,word ptr 0x21ea[BX] 
3828    8B 97 EC 21               MOV         DX,word ptr 0x21ec[BX] 
382C    85 D2                     TEST        DX,DX 
382E    75 07                     JNE         L$432 
3830    85 C0                     TEST        AX,AX 
3832    75 03                     JNE         L$432 
3834                          L$431:
3834    E9 B5 CE                  JMP         L$48 
3837                          L$432:
3837    89 D8                     MOV         AX,BX 
3839    89 F2                     MOV         DX,SI 
383B    0E                        PUSH        CS 
383C    E8 00 00                  CALL        void far App::StopLoad() 
383F    31 C0                     XOR         AX,AX 
3841    50                        PUSH        AX 
3842    8D 87 22 1D               LEA         AX,0x1d22[BX] 
3846    BB 13 11                  MOV         BX,offset L$635 
3849    B9 00 00                  MOV         CX,App_DATA2 
384C    89 F2                     MOV         DX,SI 
384E    9A 00 00 00 00            CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
3853    EB DF                     JMP         L$431 

Routine Size: 58 bytes,    Routine Base: App_TEXT + 381B

No disassembly errors

List of external references

SYMBOL
-------
__get_errno_ptr_	3647 
__I4D			003B 0053 0134 0147 0231 0252 0266 0274 1176 2760 2BE0 2C00 3521 353E 
__I4M			013E 0227 116C 2756 2BD6 2BF6 
App far * far App::app	04A1 04A6 04E3 05FD 0602 06F3 06FA 1E14 1E19 
AppConfig far App::config
			04DA 0777 077D 0783 0789 078E 0792 0797 07AC 07BF 07D9 07DE 07E4 07EF 07F8 086B 0870 0876 0881 088C 0895 089C 08A7 08B2 08BB 08D3 0931 0951 096F 098C 09A9 09C6 0A22 0A55 0A73 0A91 0AC4 0AF7 0B5B 0B60 0BC3 0BF3 0C5B 0CAA 1096 113E 11C4 11C9 11CF 11DD 1753 17F7 189A 1D75 1E0A 1E60 2741 2861 286E 2873 289A 2940 2ABC 2B5D 2C07 2C0C 2CAD 2F18 32F6 330B 3315 
bool far AppInterface::FocusNode( Node far * )
			0DDD 
bool far HTMLParser::SetContentType( char const far * )
			1036 
bool far IsCommandLineArg( char const far *, char const far * )
			0928 0948 0966 0983 09A0 09BD 09DA 09EF 0A04 0A19 0A37 0A4C 0A6A 0A88 0AA6 0ABB 0AD9 0AEE 0BD2 0C25 0C3A 0C4F 
bool far LoadTask::HasContent()
			0EB3 15B8 207E 2A2F 2E83 2FAB 2FC7 
bool far LoadTask::IsBusy()
			140D 150C 15DF 17B8 2B08 2B16 2E77 2FB7 2FD3 
bool far LoadTask::IsDownloadComplete()
			12B9 12E5 1339 1731 2A3C 2E6B 
bool far LoadTask::NeedsNetworkIdle()
			2072 2ADD 2AEB 
char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[]
			1D12 
char const far * far frogFindURL
			3106 310B 
char const far * far HTTPRequest::GetStatusString()
			148F 1E8A 2992 2D74 
char const far * far LoadTask::GetContentType()
			1026 34AE 
char const far * far LoadTask::GetURL()
			0FD3 14CF 267C 2D43 3020 30D3 3122 3728 
char const far * far NetworkStatsTaskName( LoadTask far * )
			1D9E 1ECA 
clock_			083D 10C0 112D 1250 137E 15FF 16C0 1773 1819 18C2 1D92 1EBE 26ED 27FD 294E 2B6B 2DC4 2F26 
far AppInterface::AppInterface( App far & )
			054F 
far HTMLParser::HTMLParser( Page far & )
			053F 
far Page::Page( App far & )
			051E 
far PageRenderer::PageRenderer( App far & )
			052F 
fclose_			03C1 0436 1F82 1FAF 1FE5 217B 27A1 
feof_			20DA 2148 
fopen_			0378 0396 03DE 03FA 1AC1 1B3F 1E34 37AB 
fprintf_		03B5 042A 
fread_			2168 
fwrite_			11A8 120F 
getcwd_			362A 
ImageDecoder far * far ImageDecoder::Get()
			16F7 
InputDriver far * far Platform::input
			0E56 1241 1263 16B3 16D3 3341 3376 
int unsigned far HTTPRequest::ReadData( char far *, int unsigned )
			21C5 
int unsigned far LoadTask::GetContent( char far *, int unsigned )
			10FD 162E 
LinearAllocator far MemoryManager::pageAllocator
			0C6B 18A6 18F1 
long far CalculateTransferSpeedKbps( long, long unsigned )
			019C 0289 
long far LoadTask::GetBytesDownloaded()
			009F 0199 176E 1EB0 26E4 282E 28AB 29BD 29E6 2B9C 2DBB 
long far LoadTask::GetContentSize()
			0091 1EA5 2E8F 
long unsigned far ParseByteSize( char const far * )
			0B57 0BBB 0BEB 
MemBlockAllocator far MemoryManager::pageBlockAllocator
			0C8F 
memmove_		1D6C 25E7 
memset_			06D3 262D 
NetworkDriver far * far Platform::network
			04EF 04F4 1452 1DC3 2018 28C0 28C4 28E0 28E5 28FC 2901 2A67 2A6C 2AC7 2ACB 2B3D 
Node far * far Page::ProcessNextLoadTask( Node far *, LoadTask far & )
			1889 
NodeHandler far * far Node::nodeHandlers[]
			1656 184A 32B2 
snprintf_		0067 00E7 0109 01BD 01D9 02AC 3556 
strchr_			3585 35C2 
strcmp_			2DE8 
strcpy_			0FE6 14DC 1A5D 1B6D 1BC3 1BD6 1C1A 1CAC 1CD5 2609 3034 30E7 3113 373D 
strerror_		3652 
stricmp_		0359 2322 233B 2353 2366 2380 2393 
strlen_			1D5B 2302 2570 2589 25B1 321C 3673 
strncpy_		2ED8 3136 
strstr_			0B0C 0B2B 0B70 0B8F 1A6E 1A97 1AE3 1B19 1C07 1C2D 1C43 1CBD 1CE5 
strtoul_		02EC 
StylePool far & far StylePool::Get()
			0707 0CE6 
vfprintf_		041B 
void far App::AddPageHistoryEntry( char const far * )
			2545 2688 
void far App::FinishFileDownload()
			12C6 12F2 1519 
void far App::HandleEmptyRead( char const far *, LoadTask far &, long unsigned far &, bool )
			1319 16A9 
void far App::LogLoadTaskNetStats( char const far *, LoadTask far &, bool )
			0E90 0EAA 
void far App::LogZeroReadNetStats( char const far *, LoadTask far &, long unsigned far &, bool )
			2AAB 
void far App::MaybeLogBulkTransferStats( bool )
			13E3 2896 
void far App::MaybeLogLoopNetStats( bool )
			19EF 
void far App::OpenURL( HTTPRequest::RequestType, char const far *, HTTPOptions far * )
			0DB2 
void far App::PumpBulkTransfer()
			11E7 
void far App::RequestNewPage( HTTPRequest::RequestType, char const far *, HTTPOptions far * )
			2537 266B 31FD 325C 327C 
void far App::ResetPage()
			0FC5 3007 30B6 3397 371B 
void far App::SetBulkTransferActive( bool )
			15AD 2698 2787 3802 
void far App::ShowDownloadDialogPage()
			104E 377F 
void far App::ShowDownloadProgressPage( char const far * )
			37CC 
void far App::ShowErrorPage( char const far * )
			0FB2 105E 1474 
void far App::ShowNoHTTPSPage()
			14A8 
void far App::ShowRequestedDownloadDialogPage()
			0FA1 14C0 
void far App::StopLoad()24B2 2FFF 3101 383D 
void far App::UpdateIdleNetwork()
			19E4 
void far AppInterface::ClearStatusMessage( StatusBarNode::StatusType )
			1920 
void far AppInterface::Init()
			0D19 
void far AppInterface::Reset()
			0741 
void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType )
			0F70 101A 13C4 171F 174D 190C 2512 2658 27C0 3774 3815 384F 
void far AppInterface::Update()
			19D9 
void far AppInterface::UpdateAddressBar( URL const far & )
			0FF5 14EE 3044 30F7 3752 
void far FormatByteCount( char far *, int, long )
			00AC 00C7 0204 
void far FormatDownloadProgress( char far *, int, LoadTask far &, long unsigned, long unsigned )
			1397 
void far FormatDownloadResult( char far *, int, long, long unsigned )
			273D 
void far FormatLoadProgress( char far *, int, char const far *, LoadTask far & )
			0175 13B2 179F 
void far HTMLParser::Finish()
			1545 309C 31BA 36FF 
void far HTMLParser::Parse( char far *, int unsigned )
			1224 
void far HTMLParser::Reset()
			0726 
void far HTMLParser::Write( char const far * )
			3057 3066 3075 3084 3093 3149 3158 3167 3176 3185 3193 31A2 31B1 33AB 33BA 33C9 33DA 33E9 33F8 3407 3416 3425 3434 345E 346E 347E 3493 34A3 34BA 34EA 356C 35FD 360D 361D 3642 3669 368B 369E 36B5 36C5 36D5 36E5 36F5 
void far HTTPRequest::Open( HTTPRequest::RequestType, char far *, HTTPOptions far * )
			1E04 
void far HTTPRequest::Stop()
			2011 
void far ImageDecoder::Allocate()
			0CC1 
void far Layout::Update()
			196F 
void far LoadTask::Load( HTTPRequest::RequestType, char const far *, HTTPOptions far * )
			24D5 37E1 
void far LoadTask::Stop()
			1688 1A2D 2249 26A9 26B3 27AE 3788 
void far MemBlockAllocator::Init()
			0C94 
void far MemoryDebugLog( char const far *, ... )
			08C9 0C77 0C87 0CA1 0CB9 0CCE 0CDE 0CF8 0D08 0D26 0D36 0D50 0D60 0D7C 0D98 0DC6 0DEA 0DFE 0E21 0E3C 0E4C 0E71 0F0A 0F24 0F44 1077 108D 128A 1423 1536 1558 156E 1584 15F0 17D8 1933 1949 195F 1982 1992 19B7 19C7 1A03 
void far MemoryDebugLogSetEnabled( bool )
			07B9 
void far NetworkStatsLog( char const far *, ... )
			0806 118B 1782 1828 18D1 1DAB 1ED7 2779 2886 28B8 29D4 29FD 2C4D 2EB7 2FE3 
void far NetworkStatsReset()
			07CD 
void far NetworkStatsVLog( char const far *, char far * far * )
			045D 048B 
void far Page::Reset()	071A 0D43 
void far Page::SetTitle( char const far * )
			3014 30C3 
void far PageRenderer::Init()
			0D6F 
void far PageRenderer::RefreshAll()
			074A 
void far PageRenderer::Reset()
			0735 
void far PageRenderer::Update()
			19A4 
void far Platform::Update()
			0E29 
void far PumpNetwork()	10DF 123C 16AE 1967 199A 19CF 
void far StylePool::Init()
			0CEB 

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 BYTE USE16 00000000 bytes

Segment: _DATA PARA USE16 00000004 bytes
0000                          char const far * far frogFindURL:
0000    26 11 00 00                                     DD	L$636

Segment: _BSS PARA USE16 0000000C bytes
0000                          App far * far App::app:
0004                          AppConfig far App::config:

BSS Size: 12 bytes

Segment: App_DATA1 PARA USE16 00000000 bytes

Segment: App_DATA2 BYTE USE16 00001146 bytes
0000                          L$433:
0000    25 6C 64 20 42 00                               %ld B.
0006                          L$434:
0006    25 6C 64 20 4B 42 00                            %ld KB.
000D                          L$435:
000D    25 6C 64 20 4D 42 00                            %ld MB.
0014                          L$436:
0014    25 73 20 25 73 2F 25 73 00                      %s %s/%s.
001D                          L$437:
001D    25 73 20 25 73 00                               %s %s.
0023                          L$438:
0023    44 6F 77 6E 6C 6F 61 64 69 6E 67 00             Downloading.
002F                          L$439:
002F    25 73 20 5B 25 6C 64 20 4B 42 2F 73 5D 00       %s [%ld KB/s].
003D                          L$440:
003D    25 73 00                                        %s.
0040                          L$441:
0040    44 6F 77 6E 6C 6F 61 64 20 63 6F 6D 70 6C 65 74 Download complet
0050    65 3A 20 25 73 20 69 6E 20 25 6C 64 2E 25 6C 64 e: %s in %ld.%ld
0060    20 73 65 63 20 28 25 6C 64 20 4B 42 2F 73 29 00  sec (%ld KB/s).
0070                          L$442:
0070    77 00                                           w.
0072                          L$443:
0072    4E 45 54 53 54 41 54 2E 54 58 54 00             NETSTAT.TXT.
007E                          L$444:
007E    77 00                                           w.
0080                          L$445:
0080    43 3A 5C 4E 45 54 53 54 41 54 2E 54 58 54 00    C:\NETSTAT.TXT.
008F                          L$446:
008F    4E 45 54 53 54 41 54 20 65 6E 61 62 6C 65 64 0A NETSTAT enabled.
009F    00                                              .
00A0                          L$447:
00A0    61 00                                           a.
00A2                          L$448:
00A2    4E 45 54 53 54 41 54 2E 54 58 54 00             NETSTAT.TXT.
00AE                          L$449:
00AE    61 00                                           a.
00B0                          L$450:
00B0    43 3A 5C 4E 45 54 53 54 41 54 2E 54 58 54 00    C:\NETSTAT.TXT.
00BF                          L$451:
00BF    0A 00                                           ..
00C1                          L$452:
00C1    70 61 67 65 00                                  page.
00C6                          L$453:
00C6    63 6F 6E 74 65 6E 74 00                         content.
00CE                          L$454:
00CE    74 61 73 6B 00                                  task.
00D3                          L$455:
00D3    6E 65 74 73 74 61 74 73 00                      netstats.
00DC                          L$456:
00DC    6E 65 74 73 74 61 74 00                         netstat.
00E4                          L$457:
00E4    64 6F 77 6E 6C 6F 61 64 73 74 61 74 73 00       downloadstats.
00F2                          L$458:
00F2    6E 6F 69 6D 61 67 65 73 00                      noimages.
00FB                          L$459:
00FB    64 75 6D 70 70 61 67 65 00                      dumppage.
0104                          L$460:
0104    69 6E 76 65 72 74 00                            invert.
010B                          L$461:
010B    75 73 65 73 77 61 70 00                         useswap.
0113                          L$462:
0113    6E 6F 65 6D 73 00                               noems.
0119                          L$463:
0119    6E 6F 78 6D 73 00                               noxms.
011F                          L$464:
011F    64 65 62 75 67 00                               debug.
0125                          L$465:
0125    64 65 62 75 67 6D 65 6D 00                      debugmem.
012E                          L$466:
012E    6D 65 6D 6C 6F 67 00                            memlog.
0135                          L$467:
0135    62 6F 6F 74 6C 6F 67 00                         bootlog.
013D                          L$468:
013D    74 72 61 6E 73 6C 69 74 00                      translit.
0146                          L$469:
0146    74 72 61 6E 73 6C 69 74 65 72 61 74 65 00       transliterate.
0154                          L$470:
0154    6E 65 74 6C 65 67 61 63 79 00                   netlegacy.
015E                          L$471:
015E    70 61 67 65 64 72 61 69 6E 00                   pagedrain.
0168                          L$472:
0168    6A 70 65 67 66 61 73 74 00                      jpegfast.
0171                          L$473:
0171    6A 70 67 66 61 73 74 00                         jpgfast.
0179                          L$474:
0179    6A 70 65 67 62 65 73 74 00                      jpegbest.
0182                          L$475:
0182    6A 70 67 62 65 73 74 00                         jpgbest.
018A                          L$476:
018A    2D 62 75 6C 6B 70 75 6D 70 3D 00                -bulkpump=.
0195                          L$477:
0195    2F 62 75 6C 6B 70 75 6D 70 3D 00                /bulkpump=.
01A0                          L$478:
01A0    2D 6C 69 6E 61 6C 6C 6F 63 3D 00                -linalloc=.
01AB                          L$479:
01AB    2F 6C 69 6E 61 6C 6C 6F 63 3D 00                /linalloc=.
01B6                          L$480:
01B6    6C 69 6E 61 6C 6C 6F 63 00                      linalloc.
01BF                          L$481:
01BF    63 6F 6E 66 69 67 20 6E 65 74 6C 65 67 61 63 79 config netlegacy
01CF    3D 25 64 20 70 61 67 65 64 72 61 69 6E 3D 25 64 =%d pagedrain=%d
01DF    20 6A 70 65 67 66 61 73 74 3D 25 64 20 62 75 6C  jpegfast=%d bul
01EF    6B 70 75 6D 70 3D 25 6C 75 20 63 6C 6F 63 6B 73 kpump=%lu clocks
01FF    50 65 72 53 65 63 3D 25 6C 64 00                PerSec=%ld.
020A                          L$482:
020A    42 4F 4F 54 20 61 70 70 20 63 6F 6E 66 69 67 20 BOOT app config 
021A    70 61 72 73 65 64 20 69 6D 61 67 65 73 3D 25 64 parsed images=%d
022A    20 65 6D 73 3D 25 64 20 78 6D 73 3D 25 64 20 73  ems=%d xms=%d s
023A    77 61 70 3D 25 64 20 6E 65 74 6C 65 67 61 63 79 wap=%d netlegacy
024A    3D 25 64 20 70 61 67 65 64 72 61 69 6E 3D 25 64 =%d pagedrain=%d
025A    20 6E 65 74 73 74 61 74 73 3D 25 64 20 6A 70 65  netstats=%d jpe
026A    67 66 61 73 74 3D 25 64 20 62 75 6C 6B 70 75 6D gfast=%d bulkpum
027A    70 3D 25 6C 75 00                               p=%lu.
0280                          L$483:
0280    4C 49 4E 41 4C 4C 4F 43 20 63 6F 6E 66 69 67 20 LINALLOC config 
0290    63 68 75 6E 6B 3D 25 75 00                      chunk=%u.
0299                          L$484:
0299    42 4F 4F 54 20 6D 65 6D 62 6C 6F 63 6B 20 69 6E BOOT memblock in
02A9    69 74 20 62 65 67 69 6E 00                      it begin.
02B2                          L$485:
02B2    42 4F 4F 54 20 6D 65 6D 62 6C 6F 63 6B 20 69 6E BOOT memblock in
02C2    69 74 20 64 6F 6E 65 00                         it done.
02CA                          L$486:
02CA    42 4F 4F 54 20 69 6D 61 67 65 20 64 65 63 6F 64 BOOT image decod
02DA    65 72 20 61 6C 6C 6F 63 61 74 65 20 62 65 67 69 er allocate begi
02EA    6E 00                                           n.
02EC                          L$487:
02EC    42 4F 4F 54 20 69 6D 61 67 65 20 64 65 63 6F 64 BOOT image decod
02FC    65 72 20 61 6C 6C 6F 63 61 74 65 20 64 6F 6E 65 er allocate done
030C    00                                              .
030D                          L$488:
030D    42 4F 4F 54 20 73 74 79 6C 65 20 70 6F 6F 6C 20 BOOT style pool 
031D    69 6E 69 74 20 62 65 67 69 6E 00                init begin.
0328                          L$489:
0328    42 4F 4F 54 20 73 74 79 6C 65 20 70 6F 6F 6C 20 BOOT style pool 
0338    69 6E 69 74 20 64 6F 6E 65 00                   init done.
0342                          L$490:
0342    42 4F 4F 54 20 75 69 20 69 6E 69 74 20 62 65 67 BOOT ui init beg
0352    69 6E 00                                        in.
0355                          L$491:
0355    42 4F 4F 54 20 75 69 20 69 6E 69 74 20 64 6F 6E BOOT ui init don
0365    65 00                                           e.
0367                          L$492:
0367    42 4F 4F 54 20 70 61 67 65 20 72 65 73 65 74 20 BOOT page reset 
0377    62 65 67 69 6E 00                               begin.
037D                          L$493:
037D    42 4F 4F 54 20 70 61 67 65 20 72 65 73 65 74 20 BOOT page reset 
038D    64 6F 6E 65 00                                  done.
0392                          L$494:
0392    42 4F 4F 54 20 70 61 67 65 20 72 65 6E 64 65 72 BOOT page render
03A2    65 72 20 69 6E 69 74 20 62 65 67 69 6E 00       er init begin.
03B0                          L$495:
03B0    42 4F 4F 54 20 70 61 67 65 20 72 65 6E 64 65 72 BOOT page render
03C0    65 72 20 69 6E 69 74 20 64 6F 6E 65 00          er init done.
03CD                          L$496:
03CD    42 4F 4F 54 20 69 6E 69 74 69 61 6C 20 6F 70 65 BOOT initial ope
03DD    6E 20 75 72 6C 20 62 65 67 69 6E 00             n url begin.
03E9                          L$497:
03E9    42 4F 4F 54 20 69 6E 69 74 69 61 6C 20 6F 70 65 BOOT initial ope
03F9    6E 20 75 72 6C 20 64 6F 6E 65 00                n url done.
0404                          L$498:
0404    42 4F 4F 54 20 69 6E 69 74 69 61 6C 20 66 6F 63 BOOT initial foc
0414    75 73 20 61 64 64 72 65 73 73 20 62 65 67 69 6E us address begin
0424    00                                              .
0425                          L$499:
0425    42 4F 4F 54 20 69 6E 69 74 69 61 6C 20 66 6F 63 BOOT initial foc
0435    75 73 20 61 64 64 72 65 73 73 20 64 6F 6E 65 00 us address done.
0445                          L$500:
0445    42 4F 4F 54 20 61 70 70 20 6D 61 69 6E 20 6C 6F BOOT app main lo
0455    6F 70 20 62 65 67 69 6E 00                      op begin.
045E                          L$501:
045E    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
046E    70 6C 61 74 66 6F 72 6D 20 75 70 64 61 74 65 20 platform update 
047E    62 65 67 69 6E 00                               begin.
0484                          L$502:
0484    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
0494    70 6C 61 74 66 6F 72 6D 20 75 70 64 61 74 65 20 platform update 
04A4    64 6F 6E 65 00                                  done.
04A9                          L$503:
04A9    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
04B9    6D 6F 75 73 65 20 72 65 66 72 65 73 68 20 62 65 mouse refresh be
04C9    67 69 6E 00                                     gin.
04CD                          L$504:
04CD    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
04DD    6D 6F 75 73 65 20 72 65 66 72 65 73 68 20 64 6F mouse refresh do
04ED    6E 65 00                                        ne.
04F0                          L$505:
04F0    70 61 67 65 00                                  page.
04F5                          L$506:
04F5    63 6F 6E 74 65 6E 74 00                         content.
04FD                          L$507:
04FD    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
050D    70 61 67 65 20 6C 6F 61 64 20 62 65 67 69 6E 20 page load begin 
051D    68 61 73 3D 25 64 20 72 65 71 75 65 73 74 65 64 has=%d requested
052D    3D 25 64 20 70 61 72 73 65 72 46 69 6E 69 73 68 =%d parserFinish
053D    65 64 3D 25 64 20 64 6F 77 6E 6C 6F 61 64 3D 25 ed=%d download=%
054D    64 00                                           d.
054F                          L$508:
054F    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
055F    70 61 67 65 20 6C 6F 61 64 20 63 6F 6E 74 65 6E page load conten
056F    74 20 62 65 67 69 6E 00                         t begin.
0577                          L$509:
0577    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
0587    70 61 67 65 20 6C 6F 61 64 20 72 65 71 75 65 73 page load reques
0597    74 65 64 20 62 65 67 69 6E 00                   ted begin.
05A1                          L$510:
05A1    44 6F 77 6E 6C 6F 61 64 69 6E 67 20 63 6F 6E 74 Downloading cont
05B1    65 6E 74 2E 2E 2E 00                            ent....
05B8                          L$511:
05B8    44 6F 77 6E 6C 6F 61 64 20 69 73 20 6F 6E 6C 79 Download is only
05C8    20 61 76 61 69 6C 61 62 6C 65 20 66 6F 72 20 72  available for r
05D8    65 6D 6F 74 65 20 55 52 4C 73 00                emote URLs.
05E3                          L$512:
05E3    50 61 72 73 69 6E 67 20 70 61 67 65 20 63 6F 6E Parsing page con
05F3    74 65 6E 74 2E 2E 2E 00                         tent....
05FB                          L$513:
05FB    55 6E 73 75 70 70 6F 72 74 65 64 20 66 69 6C 65 Unsupported file
060B    20 66 6F 72 6D 61 74 00                          format.
0613                          L$514:
0613    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
0623    70 61 67 65 20 6C 6F 61 64 20 72 65 71 75 65 73 page load reques
0633    74 65 64 20 64 6F 6E 65 00                      ted done.
063C                          L$515:
063C    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
064C    70 61 67 65 20 6C 6F 61 64 20 72 65 61 64 20 62 page load read b
065C    65 67 69 6E 00                                  egin.
0661                          L$516:
0661    66 69 72 73 74 42 79 74 65 20 74 69 63 6B 73 3D firstByte ticks=
0671    25 6C 64 20 73 65 74 75 70 4D 73 3D 25 6C 64 00 %ld setupMs=%ld.
0681                          L$517:
0681    70 61 67 65 00                                  page.
0686                          L$518:
0686    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
0696    70 61 67 65 20 6C 6F 61 64 20 72 65 61 64 20 64 page load read d
06A6    6F 6E 65 20 62 79 74 65 73 3D 25 75 00          one bytes=%u.
06B3                          L$519:
06B3    4C 6F 61 64 69 6E 67 20 63 6F 6D 70 6C 65 74 65 Loading complete
06C3    00                                              .
06C4                          L$520:
06C4    4C 6F 61 64 69 6E 67 00                         Loading.
06CC                          L$521:
06CC    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
06DC    70 61 67 65 20 6C 6F 61 64 20 65 6D 70 74 79 20 page load empty 
06EC    62 65 67 69 6E 20 72 65 71 75 65 73 74 65 64 3D begin requested=
06FC    25 64 20 62 75 73 79 3D 25 64 20 70 61 72 73 65 %d busy=%d parse
070C    72 46 69 6E 69 73 68 65 64 3D 25 64 00          rFinished=%d.
0719                          L$522:
0719    46 61 69 6C 65 64 20 74 6F 20 6D 61 6B 65 20 6E Failed to make n
0729    65 74 77 6F 72 6B 20 72 65 71 75 65 73 74 00    etwork request.
0738                          L$523:
0738    4E 6F 20 6E 65 74 77 6F 72 6B 20 69 6E 74 65 72 No network inter
0748    66 61 63 65 20 61 76 61 69 6C 61 62 6C 65 00    face available.
0757                          L$524:
0757    46 69 6C 65 20 6E 6F 74 20 66 6F 75 6E 64 00    File not found.
0766                          L$525:
0766    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
0776    70 61 72 73 65 72 20 66 69 6E 69 73 68 20 63 61 parser finish ca
0786    6C 6C 20 62 65 67 69 6E 00                      ll begin.
078F                          L$526:
078F    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
079F    70 61 72 73 65 72 20 66 69 6E 69 73 68 20 63 61 parser finish ca
07AF    6C 6C 20 64 6F 6E 65 00                         ll done.
07B7                          L$527:
07B7    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
07C7    70 61 67 65 20 6C 6F 61 64 20 65 6D 70 74 79 20 page load empty 
07D7    64 6F 6E 65 00                                  done.
07DC                          L$528:
07DC    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
07EC    70 61 67 65 20 6C 6F 61 64 20 64 6F 6E 65 00    page load done.
07FB                          L$529:
07FB    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
080B    63 6F 6E 74 65 6E 74 20 6C 6F 61 64 20 62 65 67 content load beg
081B    69 6E 20 68 61 73 3D 25 64 20 62 75 73 79 3D 25 in has=%d busy=%
082B    64 20 74 61 72 67 65 74 3D 25 70 00             d target=%p.
0837                          L$530:
0837    63 6F 6E 74 65 6E 74 00                         content.
083F                          L$531:
083F    4A 50 45 47 20 64 65 63 6F 64 65 20 63 61 6E 63 JPEG decode canc
084F    65 6C 6C 65 64 00                               elled.
0855                          L$532:
0855    49 6D 61 67 65 20 6C 6F 61 64 65 64 00          Image loaded.
0862                          L$533:
0862    63 6F 6E 74 65 6E 74 20 69 6D 61 67 65 2D 6C 6F content image-lo
0872    61 64 65 64 20 74 69 63 6B 73 3D 25 6C 64 20 62 aded ticks=%ld b
0882    79 74 65 73 3D 25 6C 64 20 74 61 72 67 65 74 3D ytes=%ld target=
0892    25 70 00                                        %p.
0895                          L$534:
0895    4C 6F 61 64 69 6E 67 20 69 6D 61 67 65 00       Loading image.
08A3                          L$535:
08A3    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
08B3    63 6F 6E 74 65 6E 74 20 6C 6F 61 64 20 69 64 6C content load idl
08C3    65 20 62 65 67 69 6E 20 74 61 72 67 65 74 3D 25 e begin target=%
08D3    70 00                                           p.
08D5                          L$536:
08D5    63 6F 6E 74 65 6E 74 20 66 69 6E 69 73 68 20 62 content finish b
08E5    65 67 69 6E 20 74 69 63 6B 73 3D 25 6C 64 20 74 egin ticks=%ld t
08F5    61 72 67 65 74 3D 25 70 20 6C 61 79 6F 75 74 46 arget=%p layoutF
0905    69 6E 69 73 68 65 64 3D 25 64 00                inished=%d.
0910                          L$537:
0910    63 6F 6E 74 65 6E 74 20 66 69 6E 69 73 68 20 64 content finish d
0920    6F 6E 65 20 74 69 63 6B 73 3D 25 6C 64 20 6E 65 one ticks=%ld ne
0930    78 74 3D 25 70 20 6C 61 79 6F 75 74 46 69 6E 69 xt=%p layoutFini
0940    73 68 65 64 3D 25 64 20 70 61 67 65 4D 65 6D 45 shed=%d pageMemE
0950    72 72 3D 25 64 00                               rr=%d.
0956                          L$538:
0956    4F 75 74 20 6F 66 20 6D 65 6D 6F 72 79 20 77 68 Out of memory wh
0966    65 6E 20 6C 6F 61 64 69 6E 67 20 70 61 67 65 00 en loading page.
0976                          L$539:
0976    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
0986    63 6F 6E 74 65 6E 74 20 6C 6F 61 64 20 69 64 6C content load idl
0996    65 20 64 6F 6E 65 00                            e done.
099D                          L$540:
099D    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
09AD    63 6F 6E 74 65 6E 74 20 6C 6F 61 64 20 64 6F 6E content load don
09BD    65 00                                           e.
09BF                          L$541:
09BF    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
09CF    6C 61 79 6F 75 74 20 75 70 64 61 74 65 20 62 65 layout update be
09DF    67 69 6E 00                                     gin.
09E3                          L$542:
09E3    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
09F3    6C 61 79 6F 75 74 20 75 70 64 61 74 65 20 64 6F layout update do
0A03    6E 65 00                                        ne.
0A06                          L$543:
0A06    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
0A16    72 65 6E 64 65 72 65 72 20 75 70 64 61 74 65 20 renderer update 
0A26    62 65 67 69 6E 00                               begin.
0A2C                          L$544:
0A2C    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
0A3C    72 65 6E 64 65 72 65 72 20 75 70 64 61 74 65 20 renderer update 
0A4C    64 6F 6E 65 00                                  done.
0A51                          L$545:
0A51    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
0A61    75 69 20 75 70 64 61 74 65 20 62 65 67 69 6E 00 ui update begin.
0A71                          L$546:
0A71    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
0A81    75 69 20 75 70 64 61 74 65 20 64 6F 6E 65 00    ui update done.
0A90                          L$547:
0A90    68 74 74 70 3A 2F 2F 00                         http://.
0A98                          L$548:
0A98    66 69 6C 65 3A 2F 2F 00                         file://.
0AA0                          L$549:
0AA0    72 62 00                                        rb.
0AA3                          L$550:
0AA3    68 74 74 70 73 3A 2F 2F 00                      https://.
0AAC                          L$551:
0AAC    3A 2F 2F 00                                     ://.
0AB0                          L$552:
0AB0    72 62 00                                        rb.
0AB3                          L$553:
0AB3    66 69 6C 65 3A 2F 2F 00                         file://.
0ABB                          L$554:
0ABB    68 74 74 70 3A 2F 2F 00                         http://.
0AC3                          L$555:
0AC3    2F 2E 2F 00                                     /./.
0AC7                          L$556:
0AC7    2F 2E 2E 2F 00                                  /../.
0ACC                          L$557:
0ACC    3A 2F 2F 00                                     ://.
0AD0                          L$558:
0AD0    2F 2E 2E 2F 00                                  /../.
0AD5                          L$559:
0AD5    2F 2E 2E 2F 00                                  /../.
0ADA                          L$560:
0ADA    74 61 73 6B 2D 6F 70 65 6E 20 25 73 20 74 69 63 task-open %s tic
0AEA    6B 73 3D 25 6C 64 20 74 79 70 65 3D 25 64 20 75 ks=%ld type=%d u
0AFA    72 6C 3D 22 25 2E 31 32 30 73 22 00             rl="%.120s".
0B06                          L$561:
0B06    77 62 00                                        wb.
0B09                          L$562:
0B09    64 75 6D 70 2E 68 74 6D 00                      dump.htm.
0B12                          L$563:
0B12    6C 6F 63 61 6C 00                               local.
0B18                          L$564:
0B18    74 61 73 6B 2D 73 74 6F 70 20 25 73 20 74 69 63 task-stop %s tic
0B28    6B 73 3D 25 6C 64 20 74 79 70 65 3D 25 64 20 62 ks=%ld type=%d b
0B38    79 74 65 73 3D 25 6C 64 20 73 69 7A 65 3D 25 6C ytes=%ld size=%l
0B48    64 20 73 74 61 74 75 73 3D 22 25 73 22 00       d status="%s".
0B56                          L$565:
0B56    67 69 66 00                                     gif.
0B5A                          L$566:
0B5A    69 6D 61 67 65 2F 67 69 66 00                   image/gif.
0B64                          L$567:
0B64    70 6E 67 00                                     png.
0B68                          L$568:
0B68    69 6D 61 67 65 2F 70 6E 67 00                   image/png.
0B72                          L$569:
0B72    6A 70 65 67 00                                  jpeg.
0B77                          L$570:
0B77    6A 70 67 00                                     jpg.
0B7B                          L$571:
0B7B    69 6D 61 67 65 2F 6A 70 65 67 00                image/jpeg.
0B86                          L$572:
0B86    68 74 6D 00                                     htm.
0B8A                          L$573:
0B8A    68 74 6D 6C 00                                  html.
0B8F                          L$574:
0B8F    74 65 78 74 2F 68 74 6D 6C 00                   text/html.
0B99                          L$575:
0B99    74 65 78 74 2F 70 6C 61 69 6E 00                text/plain.
0BA4                          L$576:
0BA4    74 65 78 74 2F 68 74 6D 6C 00                   text/html.
0BAE                          L$577:
0BAE    43 6F 6E 6E 65 63 74 69 6E 67 20 74 6F 20 73 65 Connecting to se
0BBE    72 76 65 72 2E 2E 2E 00                         rver....
0BC6                          L$578:
0BC6    4E 6F 20 55 52 4C 20 74 6F 20 64 6F 77 6E 6C 6F No URL to downlo
0BD6    61 64 00                                        ad.
0BD9                          L$579:
0BD9    63 6F 6D 70 6C 65 74 65 20 62 79 74 65 73 3D 25 complete bytes=%
0BE9    6C 64 20 74 69 63 6B 73 3D 25 6C 64 20 6D 73 3D ld ticks=%ld ms=
0BF9    25 6C 64 00                                     %ld.
0BFD                          L$580:
0BFD    62 65 67 69 6E 20 62 79 74 65 73 3D 25 6C 64 20 begin bytes=%ld 
0C0D    62 75 6C 6B 70 75 6D 70 3D 25 6C 75 00          bulkpump=%lu.
0C1A                          L$581:
0C1A    65 6E 64 20 62 79 74 65 73 3D 25 6C 64 00       end bytes=%ld.
0C28                          L$582:
0C28    6C 6F 63 61 6C 00                               local.
0C2E                          L$583:
0C2E    72 65 61 64 2D 7A 65 72 6F 20 74 61 73 6B 3D 25 read-zero task=%
0C3E    73 20 74 69 63 6B 73 3D 25 6C 64 20 62 79 74 65 s ticks=%ld byte
0C4E    73 3D 25 6C 64 20 73 74 61 74 75 73 3D 22 25 73 s=%ld status="%s
0C5E    22 20 74 61 72 67 65 74 3D 25 70 00             " target=%p.
0C6A                          L$584:
0C6A    72 65 61 64 2D 7A 65 72 6F 20 74 61 73 6B 3D 25 read-zero task=%
0C7A    73 20 74 69 63 6B 73 3D 25 6C 64 20 62 79 74 65 s ticks=%ld byte
0C8A    73 3D 25 6C 64 20 73 74 61 74 75 73 3D 22 25 73 s=%ld status="%s
0C9A    22 00                                           ".
0C9C                          L$585:
0C9C    64 6F 77 6E 6C 6F 61 64 20 74 69 63 6B 73 3D 25 download ticks=%
0CAC    6C 64 20 6D 73 3D 25 6C 64 20 73 61 6D 70 6C 65 ld ms=%ld sample
0CBC    54 69 63 6B 73 3D 25 6C 64 20 73 61 6D 70 6C 65 Ticks=%ld sample
0CCC    4D 73 3D 25 6C 64 20 62 79 74 65 73 3D 25 6C 64 Ms=%ld bytes=%ld
0CDC    20 73 61 6D 70 6C 65 3D 25 6C 64 20 72 65 61 64  sample=%ld read
0CEC    73 3D 25 6C 75 20 7A 65 72 6F 3D 25 6C 75 20 70 s=%lu zero=%lu p
0CFC    75 6D 70 73 3D 25 6C 75 20 62 75 6C 6B 70 75 6D umps=%lu bulkpum
0D0C    70 3D 25 6C 75 00                               p=%lu.
0D12                          L$586:
0D12    6C 6F 63 61 6C 00                               local.
0D18                          L$587:
0D18    6E 6F 2D 72 65 71 75 65 73 74 00                no-request.
0D23                          L$588:
0D23    69 64 6C 65 00                                  idle.
0D28                          L$589:
0D28    00                                              .
0D29                          L$590:
0D29    74 61 73 6B 20 25 73 20 74 69 63 6B 73 3D 25 6C task %s ticks=%l
0D39    64 20 73 74 61 74 75 73 3D 25 64 20 74 65 78 74 d status=%d text
0D49    3D 22 25 73 22 20 62 79 74 65 73 3D 25 6C 64 20 ="%s" bytes=%ld 
0D59    73 69 7A 65 3D 25 6C 64 20 68 61 73 3D 25 64 20 size=%ld has=%d 
0D69    62 75 73 79 3D 25 64 20 64 6F 6E 65 3D 25 64 20 busy=%d done=%d 
0D79    72 65 71 75 65 73 74 65 64 3D 25 64 20 74 61 72 requested=%d tar
0D89    67 65 74 3D 25 70 20 75 72 6C 3D 22 25 2E 39 36 get=%p url="%.96
0D99    73 22 00                                        s".
0D9C                          L$591:
0D9C    6C 6F 6F 70 20 74 69 63 6B 73 3D 25 6C 64 20 70 loop ticks=%ld p
0DAC    61 67 65 42 75 73 79 3D 25 64 20 70 61 67 65 48 ageBusy=%d pageH
0DBC    61 73 3D 25 64 20 63 6F 6E 74 65 6E 74 42 75 73 as=%d contentBus
0DCC    79 3D 25 64 20 63 6F 6E 74 65 6E 74 48 61 73 3D y=%d contentHas=
0DDC    25 64 20 72 65 71 75 65 73 74 65 64 3D 25 64 20 %d requested=%d 
0DEC    70 61 72 73 65 72 46 69 6E 69 73 68 65 64 3D 25 parserFinished=%
0DFC    64 20 6C 61 79 6F 75 74 46 69 6E 69 73 68 65 64 d layoutFinished
0E0C    3D 25 64 20 72 65 6E 64 65 72 69 6E 67 3D 25 64 =%d rendering=%d
0E1C    20 74 61 72 67 65 74 3D 25 70 20 62 75 6C 6B 3D  target=%p bulk=
0E2C    25 64 00                                        %d.
0E2F                          L$592:
0E2F    45 72 72 6F 72 00                               Error.
0E35                          L$593:
0E35    3C 68 74 6D 6C 3E 00                            <html>.
0E3C                          L$594:
0E3C    3C 68 31 3E 45 72 72 6F 72 20 6C 6F 61 64 69 6E <h1>Error loadin
0E4C    67 20 70 61 67 65 3C 2F 68 31 3E 00             g page</h1>.
0E58                          L$595:
0E58    3C 68 72 3E 00                                  <hr>.
0E5D                          L$596:
0E5D    3C 2F 68 74 6D 6C 3E 00                         </html>.
0E65                          L$597:
0E65    48 54 54 50 53 20 75 6E 73 75 70 70 6F 72 74 65 HTTPS unsupporte
0E75    64 00                                           d.
0E77                          L$598:
0E77    3C 68 74 6D 6C 3E 00                            <html>.
0E7E                          L$599:
0E7E    3C 68 31 3E 48 54 54 50 53 20 75 6E 73 75 70 70 <h1>HTTPS unsupp
0E8E    6F 72 74 65 64 3C 2F 68 31 3E 00                orted</h1>.
0E99                          L$600:
0E99    3C 68 72 3E 00                                  <hr>.
0E9E                          L$601:
0E9E    53 6F 72 72 79 20 74 68 69 73 20 62 72 6F 77 73 Sorry this brows
0EAE    65 72 20 64 6F 65 73 20 6E 6F 74 20 73 75 70 70 er does not supp
0EBE    6F 72 74 20 48 54 54 50 53 21 3C 62 72 3E 00    ort HTTPS!<br>.
0ECD                          L$602:
0ECD    3C 61 20 68 72 65 66 3D 22 00                   <a href=".
0ED7                          L$603:
0ED7    22 3E 56 69 73 69 74 20 74 68 69 73 20 73 69 74 ">Visit this sit
0EE7    65 20 76 69 61 20 46 72 6F 67 46 69 6E 64 3C 2F e via FrogFind</
0EF7    61 3E 00                                        a>.
0EFA                          L$604:
0EFA    3C 2F 68 74 6D 6C 3E 00                         </html>.
0F02                          L$605:
0F02    3C 68 74 6D 6C 3E 3C 62 6F 64 79 3E 3C 63 65 6E <html><body><cen
0F12    74 65 72 3E 00                                  ter>.
0F17                          L$606:
0F17    3C 68 31 3E 44 6F 77 6E 6C 6F 61 64 69 6E 67 3C <h1>Downloading<
0F27    2F 68 31 3E 00                                  /h1>.
0F2C                          L$607:
0F2C    3C 68 72 3E 00                                  <hr>.
0F31                          L$608:
0F31    3C 62 72 3E 20 74 6F 20 00                      <br> to .
0F3A                          L$609:
0F3A    3C 68 72 3E 00                                  <hr>.
0F3F                          L$610:
0F3F    3C 66 6F 72 6D 20 61 63 74 69 6F 6E 3D 22 63 61 <form action="ca
0F4F    6E 63 65 6C 3A 2F 2F 22 3E 00                   ncel://">.
0F59                          L$611:
0F59    3C 69 6E 70 75 74 20 74 79 70 65 3D 22 62 75 74 <input type="but
0F69    74 6F 6E 22 20 76 61 6C 75 65 3D 22 43 61 6E 63 ton" value="Canc
0F79    65 6C 22 2F 3E 00                               el"/>.
0F7F                          L$612:
0F7F    3C 2F 66 6F 72 6D 3E 00                         </form>.
0F87                          L$613:
0F87    3C 2F 63 65 6E 74 65 72 3E 3C 2F 62 6F 64 79 3E </center></body>
0F97    3C 2F 68 74 6D 6C 3E 00                         </html>.
0F9F                          L$614:
0F9F    3C 68 74 6D 6C 3E 3C 62 6F 64 79 3E 3C 63 65 6E <html><body><cen
0FAF    74 65 72 3E 00                                  ter>.
0FB4                          L$615:
0FB4    3C 68 31 3E 44 6F 20 79 6F 75 20 77 61 6E 74 20 <h1>Do you want 
0FC4    74 6F 20 64 6F 77 6E 6C 6F 61 64 20 74 68 69 73 to download this
0FD4    20 66 69 6C 65 3F 3C 2F 68 31 3E 00              file?</h1>.
0FE0                          L$616:
0FE0    3C 68 72 3E 00                                  <hr>.
0FE5                          L$617:
0FE5    3C 62 72 3E 3C 62 3E 43 6F 6E 74 65 6E 74 20 74 <br><b>Content t
0FF5    79 70 65 3A 20 00                               ype: .
0FFB                          L$618:
0FFB    3C 62 72 3E 53 69 7A 65 3A 20 00                <br>Size: .
1006                          L$619:
1006    25 64 20 62 79 74 65 73 00                      %d bytes.
100F                          L$620:
100F    25 64 20 4B 42 00                               %d KB.
1015                          L$621:
1015    25 64 20 4D 42 00                               %d MB.
101B                          L$622:
101B    3C 2F 62 3E 3C 68 72 3E 00                      </b><hr>.
1024                          L$623:
1024    3C 66 6F 72 6D 20 61 63 74 69 6F 6E 3D 22 64 6F <form action="do
1034    77 6E 6C 6F 61 64 3A 2F 2F 22 3E 00             wnload://">.
1040                          L$624:
1040    3C 69 6E 70 75 74 20 6E 61 6D 65 3D 22 70 61 74 <input name="pat
1050    68 22 20 74 79 70 65 3D 22 74 65 78 74 22 20 77 h" type="text" w
1060    69 64 74 68 3D 22 37 35 25 22 20 76 61 6C 75 65 idth="75%" value
1070    3D 22 00                                        =".
1073                          L$625:
1073    43 61 6E 27 74 20 67 65 74 20 63 75 72 72 65 6E Can't get curren
1083    74 20 70 61 74 68 3A 20 00                      t path: .
108C                          L$626:
108C    5C 00                                           \.
108E                          L$627:
108E    22 2F 3E 3C 62 72 3E 00                         "/><br>.
1096                          L$628:
1096    3C 62 72 3E 00                                  <br>.
109B                          L$629:
109B    3C 69 6E 70 75 74 20 74 79 70 65 3D 22 62 75 74 <input type="but
10AB    74 6F 6E 22 20 76 61 6C 75 65 3D 22 44 6F 77 6E ton" value="Down
10BB    6C 6F 61 64 22 2F 3E 00                         load"/>.
10C3                          L$630:
10C3    3C 2F 66 6F 72 6D 3E 00                         </form>.
10CB                          L$631:
10CB    3C 2F 63 65 6E 74 65 72 3E 3C 2F 62 6F 64 79 3E </center></body>
10DB    3C 2F 68 74 6D 6C 3E 00                         </html>.
10E3                          L$632:
10E3    43 68 6F 6F 73 65 20 64 6F 77 6E 6C 6F 61 64 20 Choose download 
10F3    70 61 74 68 00                                  path.
10F8                          L$633:
10F8    77 62 00                                        wb.
10FB                          L$634:
10FB    43 6F 6E 6E 65 63 74 69 6E 67 20 74 6F 20 73 65 Connecting to se
110B    72 76 65 72 2E 2E 2E 00                         rver....
1113                          L$635:
1113    44 6F 77 6E 6C 6F 61 64 20 63 61 6E 63 65 6C 6C Download cancell
1123    65 64 00                                        ed.
1126                          L$636:
1126    68 74 74 70 3A 2F 2F 66 72 6F 67 66 69 6E 64 2E http://frogfind.
1136    63 6F 6D 2F 72 65 61 64 2E 70 68 70 3F 61 3D 00 com/read.php?a=.

Comdat: char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] SEGMENT ANY 'DGROUP:_DATA' 00000006 bytes
0000                          char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[]:
0000    61 6D 70 3B 00 00                               amp;..

File contains no line numbers.
Comdat: Stack<Coord far >::Entry far * far Allocator::Alloc<Stack<Coord far >::Entry far >() SEGMENT ANY 'App_TEXT' 0000002F bytes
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
0012    75 04                     JNE         L$637 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$638 
0018                          L$637:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$639 
0026                          L$638:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$639:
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
Comdat: Stack<LayoutParams far >::Entry far * far Allocator::Alloc<Stack<LayoutParams far >::Entry far >() SEGMENT ANY 'App_TEXT' 0000002F bytes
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
0012    75 04                     JNE         L$640 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$641 
0018                          L$640:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$642 
0026                          L$641:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$642:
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
App far * far App::app	_BSS			00000000
AppConfig far App::config
			_BSS			00000004
bool far LoadTask::HasContent()
			App_TEXT		000020B5
bool far LoadTask::IsBusy()
			App_TEXT		0000206A
bool far LoadTask::IsDownloadComplete()
			App_TEXT		0000241C
bool far LoadTask::NeedsNetworkIdle()
			App_TEXT		00002089
char const far * far LoadTask::GetContentType()
			App_TEXT		000022E2
char const far * far LoadTask::GetURL()
			App_TEXT		0000203E
far App::App()		App_TEXT		0000050B
far App::~App()		App_TEXT		000006F0
int unsigned far LoadTask::GetContent( char far *, int unsigned )
			App_TEXT		00002114
long far LoadTask::GetBytesDownloaded()
			App_TEXT		000023E5
long far LoadTask::GetContentSize()
			App_TEXT		000023AE
void far App::AddPageHistoryEntry( char const far * )
			App_TEXT		0000254A
void far App::BeginFileDownload( char const far * )
			App_TEXT		0000378D
void far App::CancelFileDownload()
			App_TEXT		0000381B
void far App::DownloadURL( char const far * )
			App_TEXT		00002633
void far App::FinishFileDownload()
			App_TEXT		000026B8
void far App::HandleEmptyRead( char const far *, LoadTask far &, long unsigned far &, bool )
			App_TEXT		00002A15
void far App::LoadImageNodeContent( Node far * )
			App_TEXT		00003281
void far App::LogLoadTaskNetStats( char const far *, LoadTask far &, bool )
			App_TEXT		00002C95
void far App::LogNetworkStats( char const far *, ... )
			App_TEXT		00000440
void far App::LogZeroReadNetStats( char const far *, LoadTask far &, long unsigned far &, bool )
			App_TEXT		00002925
void far App::MaybeLogBulkTransferStats( bool )
			App_TEXT		00002B4D
void far App::MaybeLogLoopNetStats( bool )
			App_TEXT		00002F0A
void far App::NextPage()App_TEXT		00003202
void far App::OpenURL( HTTPRequest::RequestType, char const far *, HTTPOptions far * )
			App_TEXT		00002518
void far App::PreviousPage()
			App_TEXT		000031C1
void far App::PumpBulkTransfer()
			App_TEXT		000028F1
void far App::ReloadPage()
			App_TEXT		00003260
void far App::RequestNewPage( HTTPRequest::RequestType, char const far *, HTTPOptions far * )
			App_TEXT		0000248A
void far App::ResetPage()
			App_TEXT		000006FF
void far App::Run( int, char far * far * )
			App_TEXT		00000750
void far App::SetBulkTransferActive( bool )
			App_TEXT		000027C7
void far App::ShowDownloadDialogPage()
			App_TEXT		0000343E
void far App::ShowDownloadProgressPage( char const far * )
			App_TEXT		00003385
void far App::ShowErrorPage( char const far * )
			App_TEXT		00002FEB
void far App::ShowNoHTTPSPage()
			App_TEXT		000030A6
void far App::ShowRequestedDownloadDialogPage()
			App_TEXT		0000370A
void far App::StopLoad()App_TEXT		0000268D
void far App::UpdateIdleNetwork()
			App_TEXT		00002AB0
void far LoadTask::Load( HTTPRequest::RequestType, char const far *, HTTPOptions far * )
			App_TEXT		00001A1A
void far LoadTask::Stop()
			App_TEXT		00001E4F
void far VideoDriver::InvertVideoOutput()
			App_TEXT		000032D8
