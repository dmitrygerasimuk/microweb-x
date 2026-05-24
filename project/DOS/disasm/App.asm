Module: F:\DOS\MICROWEB\dev\src\App.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: App_TEXT BYTE USE16 00003765 bytes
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
0022    B8 00 00                  MOV         AX,offset L$426 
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
0045    B8 06 00                  MOV         AX,offset L$427 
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
005D    B8 0D 00                  MOV         AX,offset L$428 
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
00DD    B8 14 00                  MOV         AX,offset L$429 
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
00FF    B8 1D 00                  MOV         AX,offset L$430 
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
0168    B8 23 00                  MOV         AX,offset L$431 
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
01B3    B8 2F 00                  MOV         AX,offset L$432 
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
01CF    B8 3D 00                  MOV         AX,offset L$433 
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
029E    B8 40 00                  MOV         AX,offset L$434 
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
036C    BB 70 00                  MOV         BX,offset L$435 
036F    B9 00 00                  MOV         CX,App_DATA2 
0372    B8 72 00                  MOV         AX,offset L$436 
0375    89 CA                     MOV         DX,CX 
0377    9A 00 00 00 00            CALL        fopen_ 
037C    89 D1                     MOV         CX,DX 
037E    89 C2                     MOV         DX,AX 
0380    89 CB                     MOV         BX,CX 
0382    85 C9                     TEST        CX,CX 
0384    75 1C                     JNE         L$34 
0386    85 C0                     TEST        AX,AX 
0388    75 18                     JNE         L$34 
038A    BB 7E 00                  MOV         BX,offset L$437 
038D    B9 00 00                  MOV         CX,App_DATA2 
0390    B8 80 00                  MOV         AX,offset L$438 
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
03AE    B8 8F 00                  MOV         AX,offset L$439 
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
03C9                          void far NetworkStatsLog( char const far *, ... ):
03C9    53                        PUSH        BX 
03CA    51                        PUSH        CX 
03CB    52                        PUSH        DX 
03CC    56                        PUSH        SI 
03CD    57                        PUSH        DI 
03CE    55                        PUSH        BP 
03CF    89 E5                     MOV         BP,SP 
03D1    50                        PUSH        AX 
03D2    50                        PUSH        AX 
03D3    BB A0 00                  MOV         BX,offset L$440 
03D6    B9 00 00                  MOV         CX,App_DATA2 
03D9    B8 A2 00                  MOV         AX,offset L$441 
03DC    89 CA                     MOV         DX,CX 
03DE    9A 00 00 00 00            CALL        fopen_ 
03E3    89 C7                     MOV         DI,AX 
03E5    89 D6                     MOV         SI,DX 
03E7    85 D2                     TEST        DX,DX 
03E9    75 18                     JNE         L$37 
03EB    85 C0                     TEST        AX,AX 
03ED    75 14                     JNE         L$37 
03EF    BB AE 00                  MOV         BX,offset L$442 
03F2    B9 00 00                  MOV         CX,App_DATA2 
03F5    B8 B0 00                  MOV         AX,offset L$443 
03F8    89 CA                     MOV         DX,CX 
03FA    9A 00 00 00 00            CALL        fopen_ 
03FF    89 D6                     MOV         SI,DX 
0401    89 C7                     MOV         DI,AX 
0403                          L$37:
0403    85 F6                     TEST        SI,SI 
0405    75 04                     JNE         L$38 
0407    85 FF                     TEST        DI,DI 
0409    74 40                     JE          L$39 
040B                          L$38:
040B    8D 5E 12                  LEA         BX,0x12[BP] 
040E    89 5E FC                  MOV         word ptr -0x4[BP],BX 
0411    8C 56 FE                  MOV         word ptr -0x2[BP],SS 
0414    8D 5E FC                  LEA         BX,-0x4[BP] 
0417    16                        PUSH        SS 
0418    53                        PUSH        BX 
0419    8B 5E 0E                  MOV         BX,word ptr 0xe[BP] 
041C    8B 4E 10                  MOV         CX,word ptr 0x10[BP] 
041F    89 F8                     MOV         AX,DI 
0421    89 F2                     MOV         DX,SI 
0423    9A 00 00 00 00            CALL        vfprintf_ 
0428    31 C0                     XOR         AX,AX 
042A    89 46 FC                  MOV         word ptr -0x4[BP],AX 
042D    89 46 FE                  MOV         word ptr -0x2[BP],AX 
0430    B8 00 00                  MOV         AX,App_DATA2 
0433    50                        PUSH        AX 
0434    B8 BF 00                  MOV         AX,offset L$444 
0437    50                        PUSH        AX 
0438    56                        PUSH        SI 
0439    57                        PUSH        DI 
043A    9A 00 00 00 00            CALL        fprintf_ 
043F    83 C4 08                  ADD         SP,0x0008 
0442    89 F8                     MOV         AX,DI 
0444    89 F2                     MOV         DX,SI 
0446    9A 00 00 00 00            CALL        fclose_ 
044B                          L$39:
044B    89 EC                     MOV         SP,BP 
044D    5D                        POP         BP 
044E    5F                        POP         DI 
044F    5E                        POP         SI 
0450    E9 72 FF                  JMP         L$36 
0453                          char const far * far NetworkStatsTaskName( LoadTask far * ):
0453    53                        PUSH        BX 
0454    51                        PUSH        CX 
0455    56                        PUSH        SI 
0456    36 8B 0E 00 00            MOV         CX,word ptr SS:App far * far App::app 
045B    36 8B 1E 02 00            MOV         BX,word ptr SS:App far * far App::app+0x2 
0460    89 CE                     MOV         SI,CX 
0462    81 C6 E0 1F               ADD         SI,0x1fe0 
0466    39 DA                     CMP         DX,BX 
0468    75 09                     JNE         L$40 
046A    39 F0                     CMP         AX,SI 
046C    75 05                     JNE         L$40 
046E    B8 C1 00                  MOV         AX,offset L$445 
0471    EB 14                     JMP         L$42 
0473                          L$40:
0473    81 C1 F8 21               ADD         CX,0x21f8 
0477    39 DA                     CMP         DX,BX 
0479    75 09                     JNE         L$41 
047B    39 C8                     CMP         AX,CX 
047D    75 05                     JNE         L$41 
047F    B8 C6 00                  MOV         AX,offset L$446 
0482    EB 03                     JMP         L$42 
0484                          L$41:
0484    B8 CE 00                  MOV         AX,offset L$447 
0487                          L$42:
0487    BA 00 00                  MOV         DX,App_DATA2 
048A    E9 98 FE                  JMP         L$26 
048D                          void far PumpNetwork():
048D    53                        PUSH        BX 
048E    52                        PUSH        DX 
048F    56                        PUSH        SI 
0490    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
0494    24 01                     AND         AL,0x01 
0496    75 27                     JNE         L$44 
0498    36 C5 1E 00 00            LDS         BX,dword ptr SS:App far * far App::app 
049D    80 BF 12 24 00            CMP         byte ptr 0x2412[BX],0x00 
04A2    75 1B                     JNE         L$44 
04A4    36 8B 1E 00 00            MOV         BX,word ptr SS:NetworkDriver far * far Platform::network 
04A9    36 8B 16 02 00            MOV         DX,word ptr SS:NetworkDriver far * far Platform::network+0x2 
04AE    85 D2                     TEST        DX,DX 
04B0    75 04                     JNE         L$43 
04B2    85 DB                     TEST        BX,BX 
04B4    74 09                     JE          L$44 
04B6                          L$43:
04B6    8E DA                     MOV         DS,DX 
04B8    C5 37                     LDS         SI,dword ptr [BX] 
04BA    89 D8                     MOV         AX,BX 
04BC    FF 5C 08                  CALL        dword ptr 0x8[SI] 
04BF                          L$44:
04BF    5E                        POP         SI 
04C0    5A                        POP         DX 
04C1    5B                        POP         BX 
04C2    C3                        RET         

Routine Size: 1219 bytes,    Routine Base: App_TEXT + 0000

04C3                          far App::App():
04C3    53                        PUSH        BX 
04C4    51                        PUSH        CX 
04C5    56                        PUSH        SI 
04C6    57                        PUSH        DI 
04C7    55                        PUSH        BP 
04C8    89 E5                     MOV         BP,SP 
04CA    50                        PUSH        AX 
04CB    50                        PUSH        AX 
04CC    89 C6                     MOV         SI,AX 
04CE    89 56 FE                  MOV         word ptr -0x2[BP],DX 
04D1    89 C3                     MOV         BX,AX 
04D3    89 D1                     MOV         CX,DX 
04D5    9A 00 00 00 00            CALL        far Page::Page( App far & ) 
04DA    89 C6                     MOV         SI,AX 
04DC    81 C6 E0 02               ADD         SI,0x02e0 
04E0    89 C3                     MOV         BX,AX 
04E2    89 D1                     MOV         CX,DX 
04E4    89 F0                     MOV         AX,SI 
04E6    9A 00 00 00 00            CALL        far PageRenderer::PageRenderer( App far & ) 
04EB    89 C3                     MOV         BX,AX 
04ED    81 EB E0 02               SUB         BX,0x02e0 
04F1    05 10 10                  ADD         AX,0x1010 
04F4    89 D1                     MOV         CX,DX 
04F6    9A 00 00 00 00            CALL        far HTMLParser::HTMLParser( Page far & ) 
04FB    89 C3                     MOV         BX,AX 
04FD    81 EB F0 12               SUB         BX,0x12f0 
0501    05 32 0A                  ADD         AX,0x0a32 
0504    89 D1                     MOV         CX,DX 
0506    9A 00 00 00 00            CALL        far AppInterface::AppInterface( App far & ) 
050B    89 D7                     MOV         DI,DX 
050D    8E DA                     MOV         DS,DX 
050F    89 C6                     MOV         SI,AX 
0511    81 C6 BE 02               ADD         SI,0x02be 
0515    C6 04 00                  MOV         byte ptr [SI],0x00 
0518    C6 84 00 02 00            MOV         byte ptr 0x200[SI],0x00 
051D    C7 84 02 02 00 00         MOV         word ptr 0x202[SI],0x0000 
0523    C7 84 04 02 00 00         MOV         word ptr 0x204[SI],0x0000 
0529    C7 84 06 02 00 00         MOV         word ptr 0x206[SI],0x0000 
052F    C7 84 08 02 00 00         MOV         word ptr 0x208[SI],0x0000 
0535    C7 84 0A 02 00 00         MOV         word ptr 0x20a[SI],0x0000 
053B    C7 84 0C 02 00 00         MOV         word ptr 0x20c[SI],0x0000 
0541    C7 84 0E 02 00 00         MOV         word ptr 0x20e[SI],0x0000 
0547    C7 84 10 02 00 00         MOV         word ptr 0x210[SI],0x0000 
054D    C7 84 12 02 00 00         MOV         word ptr 0x212[SI],0x0000 
0553    C7 84 14 02 00 00         MOV         word ptr 0x214[SI],0x0000 
0559    C6 84 16 02 00            MOV         byte ptr 0x216[SI],0x00 
055E    81 C6 18 02               ADD         SI,0x0218 
0562    C6 04 00                  MOV         byte ptr [SI],0x00 
0565    C6 84 00 02 00            MOV         byte ptr 0x200[SI],0x00 
056A    C7 84 02 02 00 00         MOV         word ptr 0x202[SI],0x0000 
0570    C7 84 04 02 00 00         MOV         word ptr 0x204[SI],0x0000 
0576    C7 84 06 02 00 00         MOV         word ptr 0x206[SI],0x0000 
057C    C7 84 08 02 00 00         MOV         word ptr 0x208[SI],0x0000 
0582    C7 84 0A 02 00 00         MOV         word ptr 0x20a[SI],0x0000 
0588    C7 84 0C 02 00 00         MOV         word ptr 0x20c[SI],0x0000 
058E    C7 84 0E 02 00 00         MOV         word ptr 0x20e[SI],0x0000 
0594    C7 84 10 02 00 00         MOV         word ptr 0x210[SI],0x0000 
059A    C7 84 12 02 00 00         MOV         word ptr 0x212[SI],0x0000 
05A0    C7 84 14 02 00 00         MOV         word ptr 0x214[SI],0x0000 
05A6    C6 84 16 02 00            MOV         byte ptr 0x216[SI],0x00 
05AB    89 56 FE                  MOV         word ptr -0x2[BP],DX 
05AE    81 EE F8 21               SUB         SI,0x21f8 
05B2    36 89 36 00 00            MOV         word ptr SS:App far * far App::app,SI 
05B7    36 89 16 02 00            MOV         word ptr SS:App far * far App::app+0x2,DX 
05BC    C7 84 10 24 00 00         MOV         word ptr 0x2410[SI],0x0000 
05C2    C6 84 12 24 00            MOV         byte ptr 0x2412[SI],0x00 
05C7    C7 84 14 24 00 00         MOV         word ptr 0x2414[SI],0x0000 
05CD    C7 84 16 24 00 00         MOV         word ptr 0x2416[SI],0x0000 
05D3    C6 84 18 24 00            MOV         byte ptr 0x2418[SI],0x00 
05D8    C7 84 1E 26 00 00         MOV         word ptr 0x261e[SI],0x0000 
05DE    C7 84 20 26 00 00         MOV         word ptr 0x2620[SI],0x0000 
05E4    C7 84 22 26 00 00         MOV         word ptr 0x2622[SI],0x0000 
05EA    C7 84 24 26 00 00         MOV         word ptr 0x2624[SI],0x0000 
05F0    C7 84 26 26 00 00         MOV         word ptr 0x2626[SI],0x0000 
05F6    C7 84 28 26 00 00         MOV         word ptr 0x2628[SI],0x0000 
05FC    C7 84 2A 26 00 00         MOV         word ptr 0x262a[SI],0x0000 
0602    C7 84 2C 26 00 00         MOV         word ptr 0x262c[SI],0x0000 
0608    C7 84 2E 26 00 00         MOV         word ptr 0x262e[SI],0x0000 
060E    C7 84 30 26 00 00         MOV         word ptr 0x2630[SI],0x0000 
0614    C7 84 32 26 00 00         MOV         word ptr 0x2632[SI],0x0000 
061A    C7 84 34 26 00 00         MOV         word ptr 0x2634[SI],0x0000 
0620    C7 84 36 26 00 00         MOV         word ptr 0x2636[SI],0x0000 
0626    C7 84 38 26 00 00         MOV         word ptr 0x2638[SI],0x0000 
062C    C7 84 3A 26 FF FF         MOV         word ptr 0x263a[SI],0xffff 
0632    C7 84 3C 26 FF FF         MOV         word ptr 0x263c[SI],0xffff 
0638    C6 84 3E 26 00            MOV         byte ptr 0x263e[SI],0x00 
063D    C6 84 6E 26 00            MOV         byte ptr 0x266e[SI],0x00 
0642    C7 84 9E 26 FF FF         MOV         word ptr 0x269e[SI],0xffff 
0648    C7 84 A0 26 FF FF         MOV         word ptr 0x26a0[SI],0xffff 
064E    C7 84 A2 26 FF FF         MOV         word ptr 0x26a2[SI],0xffff 
0654    C7 84 A4 26 FF FF         MOV         word ptr 0x26a4[SI],0xffff 
065A    C7 84 A6 26 00 00         MOV         word ptr 0x26a6[SI],0x0000 
0660    C7 84 A8 26 00 00         MOV         word ptr 0x26a8[SI],0x0000 
0666    C7 84 AA 26 00 00         MOV         word ptr 0x26aa[SI],0x0000 
066C    C7 84 AC 26 00 00         MOV         word ptr 0x26ac[SI],0x0000 
0672    C7 84 AE 26 00 00         MOV         word ptr 0x26ae[SI],0x0000 
0678    C7 84 B0 26 00 00         MOV         word ptr 0x26b0[SI],0x0000 
067E    8D 84 19 24               LEA         AX,0x2419[SI] 
0682    89 46 FC                  MOV         word ptr -0x4[BP],AX 
0685    B9 00 02                  MOV         CX,0x0200 
0688    31 DB                     XOR         BX,BX 
068A    9A 00 00 00 00            CALL        memset_ 
068F    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
0692    8E DF                     MOV         DS,DI 
0694    89 84 1A 26               MOV         word ptr 0x261a[SI],AX 
0698    89 BC 1C 26               MOV         word ptr 0x261c[SI],DI 
069C    89 F0                     MOV         AX,SI 
069E    89 FA                     MOV         DX,DI 
06A0                          L$45:
06A0    89 EC                     MOV         SP,BP 
06A2                          L$46:
06A2    5D                        POP         BP 
06A3                          L$47:
06A3    5F                        POP         DI 
06A4                          L$48:
06A4    5E                        POP         SI 
06A5    59                        POP         CX 
06A6    5B                        POP         BX 
06A7    CB                        RETF        

Routine Size: 485 bytes,    Routine Base: App_TEXT + 04C3

06A8                          far App::~App():
06A8    36 C7 06 00 00 00 00      MOV         word ptr SS:App far * far App::app,0x0000 
06AF    36 C7 06 02 00 00 00      MOV         word ptr SS:App far * far App::app+0x2,0x0000 
06B6    CB                        RETF        

Routine Size: 15 bytes,    Routine Base: App_TEXT + 06A8

06B7                          void far App::ResetPage():
06B7    53                        PUSH        BX 
06B8    51                        PUSH        CX 
06B9    56                        PUSH        SI 
06BA    89 C1                     MOV         CX,AX 
06BC    89 D3                     MOV         BX,DX 
06BE    9A 00 00 00 00            CALL        StylePool far & far StylePool::Get() 
06C3    89 C6                     MOV         SI,AX 
06C5    8E DA                     MOV         DS,DX 
06C7    8B 44 1A                  MOV         AX,word ptr 0x1a[SI] 
06CA    89 44 18                  MOV         word ptr 0x18[SI],AX 
06CD    89 C8                     MOV         AX,CX 
06CF    89 DA                     MOV         DX,BX 
06D1    9A 00 00 00 00            CALL        void far Page::Reset() 
06D6    89 C8                     MOV         AX,CX 
06D8    05 F0 12                  ADD         AX,0x12f0 
06DB    89 DA                     MOV         DX,BX 
06DD    9A 00 00 00 00            CALL        void far HTMLParser::Reset() 
06E2    89 CE                     MOV         SI,CX 
06E4    81 C6 E0 02               ADD         SI,0x02e0 
06E8    89 F0                     MOV         AX,SI 
06EA    89 DA                     MOV         DX,BX 
06EC    9A 00 00 00 00            CALL        void far PageRenderer::Reset() 
06F1    89 C8                     MOV         AX,CX 
06F3    05 22 1D                  ADD         AX,0x1d22 
06F6    89 DA                     MOV         DX,BX 
06F8    9A 00 00 00 00            CALL        void far AppInterface::Reset() 
06FD    89 F0                     MOV         AX,SI 
06FF    89 DA                     MOV         DX,BX 
0701    9A 00 00 00 00            CALL        void far PageRenderer::RefreshAll() 
0706    EB 9C                     JMP         L$48 

Routine Size: 81 bytes,    Routine Base: App_TEXT + 06B7

0708                          void far App::Run( int, char far * far * ):
0708    51                        PUSH        CX 
0709    56                        PUSH        SI 
070A    57                        PUSH        DI 
070B    55                        PUSH        BP 
070C    89 E5                     MOV         BP,SP 
070E    81 EC CE 02               SUB         SP,0x02ce 
0712    83 ED 7C                  SUB         BP,0x007c 
0715    89 C6                     MOV         SI,AX 
0717    89 56 78                  MOV         word ptr 0x78[BP],DX 
071A    89 5E 66                  MOV         word ptr 0x66[BP],BX 
071D    8E DA                     MOV         DS,DX 
071F    C6 84 18 24 01            MOV         byte ptr 0x2418[SI],0x01 
0724    31 C0                     XOR         AX,AX 
0726    89 46 6E                  MOV         word ptr 0x6e[BP],AX 
0729    89 46 70                  MOV         word ptr 0x70[BP],AX 
072C    36 80 0E 00 00 31         OR          byte ptr SS:AppConfig far App::config,0x31 
0732    36 80 26 00 00 35         AND         byte ptr SS:AppConfig far App::config,0x35 
0738    36 80 26 01 00 F8         AND         byte ptr SS:AppConfig far App::config+0x1,0xf8 
073E    36 A3 04 00               MOV         word ptr SS:AppConfig far App::config+0x4,AX 
0742    36 A3 06 00               MOV         word ptr SS:AppConfig far App::config+0x6,AX 
0746    36 C7 06 02 00 00 40      MOV         word ptr SS:AppConfig far App::config+0x2,0x4000 
074D    83 FB 01                  CMP         BX,0x0001 
0750    7E 08                     JLE         L$49 
0752    C7 46 74 01 00            MOV         word ptr 0x74[BP],0x0001 
0757    E9 D9 03                  JMP         L$76 
075A                          L$49:
075A    B1 06                     MOV         CL,0x06 
075C    36 A0 00 00               MOV         AL,byte ptr SS:AppConfig far App::config 
0760    D2 E8                     SHR         AL,CL 
0762    24 01                     AND         AL,0x01 
0764    74 02                     JE          L$50 
0766    B0 01                     MOV         AL,0x01 
0768                          L$50:
0768    30 E4                     XOR         AH,AH 
076A    9A 00 00 00 00            CALL        void far MemoryDebugLogSetEnabled( bool ) 
076F    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
0773    D0 E8                     SHR         AL,0x01 
0775    D0 E8                     SHR         AL,0x01 
0777    24 01                     AND         AL,0x01 
0779    75 03                     JNE         L$51 
077B    E9 91 00                  JMP         L$52 
077E                          L$51:
077E    E8 00 00                  CALL        void far NetworkStatsReset() 
0781    31 C0                     XOR         AX,AX 
0783    50                        PUSH        AX 
0784    B8 E8 03                  MOV         AX,0x03e8 
0787    50                        PUSH        AX 
0788    36 FF 36 06 00            PUSH        word ptr SS:AppConfig far App::config+0x6 
078D    36 FF 36 04 00            PUSH        word ptr SS:AppConfig far App::config+0x4 
0792    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
0796    D0 E8                     SHR         AL,0x01 
0798    24 01                     AND         AL,0x01 
079A    30 E4                     XOR         AH,AH 
079C    50                        PUSH        AX 
079D    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
07A1    24 01                     AND         AL,0x01 
07A3    50                        PUSH        AX 
07A4    B8 00 00                  MOV         AX,App_DATA2 
07A7    50                        PUSH        AX 
07A8    B8 9D 01                  MOV         AX,offset L$470 
07AB    50                        PUSH        AX 
07AC    E8 00 00                  CALL        void far NetworkStatsLog( char const far *, ... ) 
07AF    83 C4 10                  ADD         SP,0x0010 
07B2    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
07B5    C7 84 3A 26 FF FF         MOV         word ptr 0x263a[SI],0xffff 
07BB    C7 84 3C 26 FF FF         MOV         word ptr 0x263c[SI],0xffff 
07C1    C6 84 3E 26 00            MOV         byte ptr 0x263e[SI],0x00 
07C6    C6 84 6E 26 00            MOV         byte ptr 0x266e[SI],0x00 
07CB    C7 84 9E 26 FF FF         MOV         word ptr 0x269e[SI],0xffff 
07D1    C7 84 A0 26 FF FF         MOV         word ptr 0x26a0[SI],0xffff 
07D7    C7 84 A2 26 FF FF         MOV         word ptr 0x26a2[SI],0xffff 
07DD    C7 84 A4 26 FF FF         MOV         word ptr 0x26a4[SI],0xffff 
07E3    9A 00 00 00 00            CALL        clock_ 
07E8    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
07EB    89 84 A6 26               MOV         word ptr 0x26a6[SI],AX 
07EF    89 94 A8 26               MOV         word ptr 0x26a8[SI],DX 
07F3    8B 84 A6 26               MOV         AX,word ptr 0x26a6[SI] 
07F7    89 84 AA 26               MOV         word ptr 0x26aa[SI],AX 
07FB    89 94 AC 26               MOV         word ptr 0x26ac[SI],DX 
07FF    8B 84 A6 26               MOV         AX,word ptr 0x26a6[SI] 
0803    8B 94 A8 26               MOV         DX,word ptr 0x26a8[SI] 
0807    89 84 AE 26               MOV         word ptr 0x26ae[SI],AX 
080B    89 94 B0 26               MOV         word ptr 0x26b0[SI],DX 
080F                          L$52:
080F    36 FF 36 06 00            PUSH        word ptr SS:AppConfig far App::config+0x6 
0814    36 FF 36 04 00            PUSH        word ptr SS:AppConfig far App::config+0x4 
0819    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
081D    D0 E8                     SHR         AL,0x01 
081F    D0 E8                     SHR         AL,0x01 
0821    24 01                     AND         AL,0x01 
0823    30 E4                     XOR         AH,AH 
0825    50                        PUSH        AX 
0826    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
082A    D0 E8                     SHR         AL,0x01 
082C    24 01                     AND         AL,0x01 
082E    50                        PUSH        AX 
082F    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
0833    24 01                     AND         AL,0x01 
0835    50                        PUSH        AX 
0836    B1 03                     MOV         CL,0x03 
0838    36 A0 00 00               MOV         AL,byte ptr SS:AppConfig far App::config 
083C    D2 E8                     SHR         AL,CL 
083E    24 01                     AND         AL,0x01 
0840    50                        PUSH        AX 
0841    B1 05                     MOV         CL,0x05 
0843    36 A0 00 00               MOV         AL,byte ptr SS:AppConfig far App::config 
0847    D2 E8                     SHR         AL,CL 
0849    24 01                     AND         AL,0x01 
084B    50                        PUSH        AX 
084C    B1 04                     MOV         CL,0x04 
084E    36 A0 00 00               MOV         AL,byte ptr SS:AppConfig far App::config 
0852    D2 E8                     SHR         AL,CL 
0854    24 01                     AND         AL,0x01 
0856    50                        PUSH        AX 
0857    36 A0 00 00               MOV         AL,byte ptr SS:AppConfig far App::config 
085B    24 01                     AND         AL,0x01 
085D    50                        PUSH        AX 
085E    B8 00 00                  MOV         AX,App_DATA2 
0861    50                        PUSH        AX 
0862    B8 DC 01                  MOV         AX,offset L$471 
0865    50                        PUSH        AX 
0866    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
086B    83 C4 16                  ADD         SP,0x0016 
086E    36 8B 16 02 00            MOV         DX,word ptr SS:AppConfig far App::config+0x2 
0873    89 D0                     MOV         AX,DX 
0875    81 FA 00 04               CMP         DX,0x0400 
0879    73 59                     JAE         L$55 
087B    B8 00 04                  MOV         AX,0x0400 
087E    E9 20 03                  JMP         L$80 
0881                          L$53:
0881    8E 5E 72                  MOV         DS,word ptr 0x72[BP] 
0884    C5 1D                     LDS         BX,dword ptr [DI] 
0886    8A 07                     MOV         AL,byte ptr [BX] 
0888    3C 2D                     CMP         AL,0x2d 
088A    74 18                     JE          L$54 
088C    3C 2F                     CMP         AL,0x2f 
088E    74 14                     JE          L$54 
0890    83 7E 70 00               CMP         word ptr 0x70[BP],0x0000 
0894    75 5C                     JNE         L$57 
0896    83 7E 6E 00               CMP         word ptr 0x6e[BP],0x0000 
089A    75 56                     JNE         L$57 
089C    89 5E 6E                  MOV         word ptr 0x6e[BP],BX 
089F    8C 5E 70                  MOV         word ptr 0x70[BP],DS 
08A2    EB 4E                     JMP         L$57 
08A4                          L$54:
08A4    8B 46 74                  MOV         AX,word ptr 0x74[BP] 
08A7    D1 E0                     SHL         AX,0x01 
08A9    D1 E0                     SHL         AX,0x01 
08AB    8B 96 8A 00               MOV         DX,word ptr 0x8a[BP] 
08AF    89 56 76                  MOV         word ptr 0x76[BP],DX 
08B2    8B BE 88 00               MOV         DI,word ptr 0x88[BP] 
08B6    01 C7                     ADD         DI,AX 
08B8    8E DA                     MOV         DS,DX 
08BA    8B 05                     MOV         AX,word ptr [DI] 
08BC    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
08BF    BB F2 00                  MOV         BX,offset L$451 
08C2    B9 00 00                  MOV         CX,App_DATA2 
08C5    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
08C8    84 C0                     TEST        AL,AL 
08CA    74 0B                     JE          L$56 
08CC    36 80 26 00 00 FE         AND         byte ptr SS:AppConfig far App::config,0xfe 
08D2    EB 1E                     JMP         L$57 
08D4                          L$55:
08D4    E9 C1 02                  JMP         L$79 
08D7                          L$56:
08D7    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
08DA    8B 05                     MOV         AX,word ptr [DI] 
08DC    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
08DF    BB FB 00                  MOV         BX,offset L$452 
08E2    B9 00 00                  MOV         CX,App_DATA2 
08E5    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
08E8    84 C0                     TEST        AL,AL 
08EA    74 09                     JE          L$58 
08EC    36 80 0E 00 00 02         OR          byte ptr SS:AppConfig far App::config,0x02 
08F2                          L$57:
08F2    E9 3B 02                  JMP         L$75 
08F5                          L$58:
08F5    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
08F8    8B 05                     MOV         AX,word ptr [DI] 
08FA    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
08FD    BB 04 01                  MOV         BX,offset L$453 
0900    B9 00 00                  MOV         CX,App_DATA2 
0903    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0906    84 C0                     TEST        AL,AL 
0908    74 08                     JE          L$59 
090A    36 80 0E 00 00 04         OR          byte ptr SS:AppConfig far App::config,0x04 
0910    EB E0                     JMP         L$57 
0912                          L$59:
0912    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0915    8B 05                     MOV         AX,word ptr [DI] 
0917    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
091A    BB 0B 01                  MOV         BX,offset L$454 
091D    B9 00 00                  MOV         CX,App_DATA2 
0920    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0923    84 C0                     TEST        AL,AL 
0925    74 08                     JE          L$60 
0927    36 80 0E 00 00 08         OR          byte ptr SS:AppConfig far App::config,0x08 
092D    EB C3                     JMP         L$57 
092F                          L$60:
092F    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0932    8B 05                     MOV         AX,word ptr [DI] 
0934    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0937    BB 13 01                  MOV         BX,offset L$455 
093A    B9 00 00                  MOV         CX,App_DATA2 
093D    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0940    84 C0                     TEST        AL,AL 
0942    74 08                     JE          L$61 
0944    36 80 26 00 00 EF         AND         byte ptr SS:AppConfig far App::config,0xef 
094A    EB A6                     JMP         L$57 
094C                          L$61:
094C    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
094F    8B 05                     MOV         AX,word ptr [DI] 
0951    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0954    BB 19 01                  MOV         BX,offset L$456 
0957    B9 00 00                  MOV         CX,App_DATA2 
095A    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
095D    84 C0                     TEST        AL,AL 
095F    74 08                     JE          L$62 
0961    36 80 26 00 00 DF         AND         byte ptr SS:AppConfig far App::config,0xdf 
0967    EB 89                     JMP         L$57 
0969                          L$62:
0969    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
096C    8B 05                     MOV         AX,word ptr [DI] 
096E    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0971    BB 1F 01                  MOV         BX,offset L$457 
0974    B9 00 00                  MOV         CX,App_DATA2 
0977    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
097A    84 C0                     TEST        AL,AL 
097C    75 3F                     JNE         L$63 
097E    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0981    8B 05                     MOV         AX,word ptr [DI] 
0983    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0986    BB 25 01                  MOV         BX,offset L$458 
0989    B9 00 00                  MOV         CX,App_DATA2 
098C    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
098F    84 C0                     TEST        AL,AL 
0991    75 2A                     JNE         L$63 
0993    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0996    8B 05                     MOV         AX,word ptr [DI] 
0998    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
099B    BB 2E 01                  MOV         BX,offset L$459 
099E    B9 00 00                  MOV         CX,App_DATA2 
09A1    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
09A4    84 C0                     TEST        AL,AL 
09A6    75 15                     JNE         L$63 
09A8    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
09AB    8B 05                     MOV         AX,word ptr [DI] 
09AD    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
09B0    BB 35 01                  MOV         BX,offset L$460 
09B3    B9 00 00                  MOV         CX,App_DATA2 
09B6    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
09B9    84 C0                     TEST        AL,AL 
09BB    74 09                     JE          L$64 
09BD                          L$63:
09BD    36 80 0E 00 00 40         OR          byte ptr SS:AppConfig far App::config,0x40 
09C3    E9 6A 01                  JMP         L$75 
09C6                          L$64:
09C6    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
09C9    8B 05                     MOV         AX,word ptr [DI] 
09CB    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
09CE    BB 3D 01                  MOV         BX,offset L$461 
09D1    B9 00 00                  MOV         CX,App_DATA2 
09D4    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
09D7    84 C0                     TEST        AL,AL 
09D9    75 15                     JNE         L$65 
09DB    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
09DE    8B 05                     MOV         AX,word ptr [DI] 
09E0    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
09E3    BB 46 01                  MOV         BX,offset L$462 
09E6    B9 00 00                  MOV         CX,App_DATA2 
09E9    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
09EC    84 C0                     TEST        AL,AL 
09EE    74 09                     JE          L$66 
09F0                          L$65:
09F0    36 80 0E 00 00 80         OR          byte ptr SS:AppConfig far App::config,0x80 
09F6    E9 37 01                  JMP         L$75 
09F9                          L$66:
09F9    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
09FC    8B 05                     MOV         AX,word ptr [DI] 
09FE    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0A01    BB 54 01                  MOV         BX,offset L$463 
0A04    B9 00 00                  MOV         CX,App_DATA2 
0A07    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0A0A    84 C0                     TEST        AL,AL 
0A0C    74 09                     JE          L$67 
0A0E    36 80 0E 01 00 01         OR          byte ptr SS:AppConfig far App::config+0x1,0x01 
0A14    E9 19 01                  JMP         L$75 
0A17                          L$67:
0A17    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0A1A    8B 05                     MOV         AX,word ptr [DI] 
0A1C    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0A1F    BB 5E 01                  MOV         BX,offset L$464 
0A22    B9 00 00                  MOV         CX,App_DATA2 
0A25    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0A28    84 C0                     TEST        AL,AL 
0A2A    74 09                     JE          L$68 
0A2C    36 80 0E 01 00 02         OR          byte ptr SS:AppConfig far App::config+0x1,0x02 
0A32    E9 FB 00                  JMP         L$75 
0A35                          L$68:
0A35    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0A38    8B 05                     MOV         AX,word ptr [DI] 
0A3A    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0A3D    BB 68 01                  MOV         BX,offset L$465 
0A40    B9 00 00                  MOV         CX,App_DATA2 
0A43    9A 00 00 00 00            CALL        strstr_ 
0A48    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0A4B    8B 1D                     MOV         BX,word ptr [DI] 
0A4D    8B 4D 02                  MOV         CX,word ptr 0x2[DI] 
0A50    39 CA                     CMP         DX,CX 
0A52    75 04                     JNE         L$69 
0A54    39 D8                     CMP         AX,BX 
0A56    74 1F                     JE          L$70 
0A58                          L$69:
0A58    89 D8                     MOV         AX,BX 
0A5A    89 CA                     MOV         DX,CX 
0A5C    BB 73 01                  MOV         BX,offset L$466 
0A5F    B9 00 00                  MOV         CX,App_DATA2 
0A62    9A 00 00 00 00            CALL        strstr_ 
0A67    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0A6A    8B 0D                     MOV         CX,word ptr [DI] 
0A6C    8B 5D 02                  MOV         BX,word ptr 0x2[DI] 
0A6F    39 DA                     CMP         DX,BX 
0A71    75 2A                     JNE         L$71 
0A73    39 C8                     CMP         AX,CX 
0A75    75 26                     JNE         L$71 
0A77                          L$70:
0A77    8B 5E 74                  MOV         BX,word ptr 0x74[BP] 
0A7A    D1 E3                     SHL         BX,0x01 
0A7C    D1 E3                     SHL         BX,0x01 
0A7E    8E 9E 8A 00               MOV         DS,word ptr 0x8a[BP] 
0A82    03 9E 88 00               ADD         BX,word ptr 0x88[BP] 
0A86    8B 07                     MOV         AX,word ptr [BX] 
0A88    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
0A8B    05 0A 00                  ADD         AX,0x000a 
0A8E    E8 00 00                  CALL        long unsigned far ParseByteSize( char const far * ) 
0A91    36 A3 04 00               MOV         word ptr SS:AppConfig far App::config+0x4,AX 
0A95    36 89 16 06 00            MOV         word ptr SS:AppConfig far App::config+0x6,DX 
0A9A    E9 93 00                  JMP         L$75 
0A9D                          L$71:
0A9D    89 C8                     MOV         AX,CX 
0A9F    89 DA                     MOV         DX,BX 
0AA1    BB 7E 01                  MOV         BX,offset L$467 
0AA4    B9 00 00                  MOV         CX,App_DATA2 
0AA7    9A 00 00 00 00            CALL        strstr_ 
0AAC    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0AAF    8B 0D                     MOV         CX,word ptr [DI] 
0AB1    8B 5D 02                  MOV         BX,word ptr 0x2[DI] 
0AB4    39 DA                     CMP         DX,BX 
0AB6    75 04                     JNE         L$72 
0AB8    39 C8                     CMP         AX,CX 
0ABA    74 1F                     JE          L$73 
0ABC                          L$72:
0ABC    89 C8                     MOV         AX,CX 
0ABE    89 DA                     MOV         DX,BX 
0AC0    BB 89 01                  MOV         BX,offset L$468 
0AC3    B9 00 00                  MOV         CX,App_DATA2 
0AC6    9A 00 00 00 00            CALL        strstr_ 
0ACB    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0ACE    8B 0D                     MOV         CX,word ptr [DI] 
0AD0    8B 5D 02                  MOV         BX,word ptr 0x2[DI] 
0AD3    39 DA                     CMP         DX,BX 
0AD5    75 28                     JNE         L$74 
0AD7    39 C8                     CMP         AX,CX 
0AD9    75 24                     JNE         L$74 
0ADB                          L$73:
0ADB    8B 5E 74                  MOV         BX,word ptr 0x74[BP] 
0ADE    D1 E3                     SHL         BX,0x01 
0AE0    D1 E3                     SHL         BX,0x01 
0AE2    8E 9E 8A 00               MOV         DS,word ptr 0x8a[BP] 
0AE6    03 9E 88 00               ADD         BX,word ptr 0x88[BP] 
0AEA    8B 07                     MOV         AX,word ptr [BX] 
0AEC    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
0AEF    05 0A 00                  ADD         AX,0x000a 
0AF2    E8 00 00                  CALL        long unsigned far ParseByteSize( char const far * ) 
0AF5    85 C0                     TEST        AX,AX 
0AF7    74 37                     JE          L$75 
0AF9    36 A3 02 00               MOV         word ptr SS:AppConfig far App::config+0x2,AX 
0AFD    EB 31                     JMP         L$75 
0AFF                          L$74:
0AFF    89 C8                     MOV         AX,CX 
0B01    89 DA                     MOV         DX,BX 
0B03    BB 94 01                  MOV         BX,offset L$469 
0B06    B9 00 00                  MOV         CX,App_DATA2 
0B09    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0B0C    84 C0                     TEST        AL,AL 
0B0E    74 20                     JE          L$75 
0B10    8B 5E 74                  MOV         BX,word ptr 0x74[BP] 
0B13    43                        INC         BX 
0B14    3B 5E 66                  CMP         BX,word ptr 0x66[BP] 
0B17    7D 17                     JGE         L$75 
0B19    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0B1C    8B 45 04                  MOV         AX,word ptr 0x4[DI] 
0B1F    8B 55 06                  MOV         DX,word ptr 0x6[DI] 
0B22    E8 00 00                  CALL        long unsigned far ParseByteSize( char const far * ) 
0B25    85 C0                     TEST        AX,AX 
0B27    74 07                     JE          L$75 
0B29    36 A3 02 00               MOV         word ptr SS:AppConfig far App::config+0x2,AX 
0B2D    89 5E 74                  MOV         word ptr 0x74[BP],BX 
0B30                          L$75:
0B30    FF 46 74                  INC         word ptr 0x74[BP] 
0B33                          L$76:
0B33    8B 46 74                  MOV         AX,word ptr 0x74[BP] 
0B36    3B 46 66                  CMP         AX,word ptr 0x66[BP] 
0B39    7C 03                     JL          L$77 
0B3B    E9 1C FC                  JMP         L$49 
0B3E                          L$77:
0B3E    D1 E0                     SHL         AX,0x01 
0B40    D1 E0                     SHL         AX,0x01 
0B42    8B 96 8A 00               MOV         DX,word ptr 0x8a[BP] 
0B46    89 56 72                  MOV         word ptr 0x72[BP],DX 
0B49    8B BE 88 00               MOV         DI,word ptr 0x88[BP] 
0B4D    01 C7                     ADD         DI,AX 
0B4F    8E DA                     MOV         DS,DX 
0B51    8B 05                     MOV         AX,word ptr [DI] 
0B53    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0B56    BB D3 00                  MOV         BX,offset L$448 
0B59    B9 00 00                  MOV         CX,App_DATA2 
0B5C    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0B5F    84 C0                     TEST        AL,AL 
0B61    75 2D                     JNE         L$78 
0B63    8E 5E 72                  MOV         DS,word ptr 0x72[BP] 
0B66    8B 05                     MOV         AX,word ptr [DI] 
0B68    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0B6B    BB DC 00                  MOV         BX,offset L$449 
0B6E    B9 00 00                  MOV         CX,App_DATA2 
0B71    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0B74    84 C0                     TEST        AL,AL 
0B76    75 18                     JNE         L$78 
0B78    8E 5E 72                  MOV         DS,word ptr 0x72[BP] 
0B7B    8B 05                     MOV         AX,word ptr [DI] 
0B7D    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0B80    BB E4 00                  MOV         BX,offset L$450 
0B83    B9 00 00                  MOV         CX,App_DATA2 
0B86    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0B89    84 C0                     TEST        AL,AL 
0B8B    75 03                     JNE         L$78 
0B8D    E9 F1 FC                  JMP         L$53 
0B90                          L$78:
0B90    36 80 0E 01 00 04         OR          byte ptr SS:AppConfig far App::config+0x1,0x04 
0B96    EB 98                     JMP         L$75 
0B98                          L$79:
0B98    81 FA 00 40               CMP         DX,0x4000 
0B9C    76 03                     JBE         L$80 
0B9E    B8 00 40                  MOV         AX,0x4000 
0BA1                          L$80:
0BA1    36 A3 0E 00               MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0xe,AX 
0BA5    50                        PUSH        AX 
0BA6    B8 00 00                  MOV         AX,App_DATA2 
0BA9    50                        PUSH        AX 
0BAA    B8 46 02                  MOV         AX,offset L$472 
0BAD    50                        PUSH        AX 
0BAE    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0BB3    83 C4 06                  ADD         SP,0x0006 
0BB6    B8 00 00                  MOV         AX,App_DATA2 
0BB9    50                        PUSH        AX 
0BBA    B8 5F 02                  MOV         AX,offset L$473 
0BBD    50                        PUSH        AX 
0BBE    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0BC3    83 C4 04                  ADD         SP,0x0004 
0BC6    B8 00 00                  MOV         AX,offset MemBlockAllocator far MemoryManager::pageBlockAllocator 
0BC9    8C D2                     MOV         DX,SS 
0BCB    9A 00 00 00 00            CALL        void far MemBlockAllocator::Init() 
0BD0    B8 00 00                  MOV         AX,App_DATA2 
0BD3    50                        PUSH        AX 
0BD4    B8 78 02                  MOV         AX,offset L$474 
0BD7    50                        PUSH        AX 
0BD8    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0BDD    83 C4 04                  ADD         SP,0x0004 
0BE0    36 A0 00 00               MOV         AL,byte ptr SS:AppConfig far App::config 
0BE4    24 01                     AND         AL,0x01 
0BE6    74 25                     JE          L$81 
0BE8    B8 00 00                  MOV         AX,App_DATA2 
0BEB    50                        PUSH        AX 
0BEC    B8 90 02                  MOV         AX,offset L$475 
0BEF    50                        PUSH        AX 
0BF0    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0BF5    83 C4 04                  ADD         SP,0x0004 
0BF8    9A 00 00 00 00            CALL        void far ImageDecoder::Allocate() 
0BFD    B8 00 00                  MOV         AX,App_DATA2 
0C00    50                        PUSH        AX 
0C01    B8 B2 02                  MOV         AX,offset L$476 
0C04    50                        PUSH        AX 
0C05    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0C0A    83 C4 04                  ADD         SP,0x0004 
0C0D                          L$81:
0C0D    B8 00 00                  MOV         AX,App_DATA2 
0C10    50                        PUSH        AX 
0C11    B8 D3 02                  MOV         AX,offset L$477 
0C14    50                        PUSH        AX 
0C15    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0C1A    83 C4 04                  ADD         SP,0x0004 
0C1D    9A 00 00 00 00            CALL        StylePool far & far StylePool::Get() 
0C22    9A 00 00 00 00            CALL        void far StylePool::Init() 
0C27    B8 00 00                  MOV         AX,App_DATA2 
0C2A    50                        PUSH        AX 
0C2B    B8 EE 02                  MOV         AX,offset L$478 
0C2E    50                        PUSH        AX 
0C2F    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0C34    83 C4 04                  ADD         SP,0x0004 
0C37    B8 00 00                  MOV         AX,App_DATA2 
0C3A    50                        PUSH        AX 
0C3B    B8 08 03                  MOV         AX,offset L$479 
0C3E    50                        PUSH        AX 
0C3F    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0C44    83 C4 04                  ADD         SP,0x0004 
0C47    8D BC 22 1D               LEA         DI,0x1d22[SI] 
0C4B    89 F8                     MOV         AX,DI 
0C4D    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
0C50    9A 00 00 00 00            CALL        void far AppInterface::Init() 
0C55    B8 00 00                  MOV         AX,App_DATA2 
0C58    50                        PUSH        AX 
0C59    B8 1B 03                  MOV         AX,offset L$480 
0C5C    50                        PUSH        AX 
0C5D    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0C62    83 C4 04                  ADD         SP,0x0004 
0C65    B8 00 00                  MOV         AX,App_DATA2 
0C68    50                        PUSH        AX 
0C69    B8 2D 03                  MOV         AX,offset L$481 
0C6C    50                        PUSH        AX 
0C6D    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0C72    83 C4 04                  ADD         SP,0x0004 
0C75    89 F0                     MOV         AX,SI 
0C77    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
0C7A    9A 00 00 00 00            CALL        void far Page::Reset() 
0C7F    B8 00 00                  MOV         AX,App_DATA2 
0C82    50                        PUSH        AX 
0C83    B8 43 03                  MOV         AX,offset L$482 
0C86    50                        PUSH        AX 
0C87    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0C8C    83 C4 04                  ADD         SP,0x0004 
0C8F    B8 00 00                  MOV         AX,App_DATA2 
0C92    50                        PUSH        AX 
0C93    B8 58 03                  MOV         AX,offset L$483 
0C96    50                        PUSH        AX 
0C97    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0C9C    83 C4 04                  ADD         SP,0x0004 
0C9F    8D 84 E0 02               LEA         AX,0x2e0[SI] 
0CA3    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
0CA6    9A 00 00 00 00            CALL        void far PageRenderer::Init() 
0CAB    B8 00 00                  MOV         AX,App_DATA2 
0CAE    50                        PUSH        AX 
0CAF    B8 76 03                  MOV         AX,offset L$484 
0CB2    50                        PUSH        AX 
0CB3    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0CB8    83 C4 04                  ADD         SP,0x0004 
0CBB    83 7E 70 00               CMP         word ptr 0x70[BP],0x0000 
0CBF    75 06                     JNE         L$82 
0CC1    83 7E 6E 00               CMP         word ptr 0x6e[BP],0x0000 
0CC5    74 2E                     JE          L$83 
0CC7                          L$82:
0CC7    B8 00 00                  MOV         AX,App_DATA2 
0CCA    50                        PUSH        AX 
0CCB    B8 93 03                  MOV         AX,offset L$485 
0CCE    50                        PUSH        AX 
0CCF    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0CD4    83 C4 04                  ADD         SP,0x0004 
0CD7    31 C0                     XOR         AX,AX 
0CD9    50                        PUSH        AX 
0CDA    50                        PUSH        AX 
0CDB    FF 76 70                  PUSH        word ptr 0x70[BP] 
0CDE    FF 76 6E                  PUSH        word ptr 0x6e[BP] 
0CE1    31 DB                     XOR         BX,BX 
0CE3    89 F0                     MOV         AX,SI 
0CE5    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
0CE8    0E                        PUSH        CS 
0CE9    E8 00 00                  CALL        void far App::OpenURL( HTTPRequest::RequestType, char const far *, HTTPOptions far * ) 
0CEC    B8 00 00                  MOV         AX,App_DATA2 
0CEF    50                        PUSH        AX 
0CF0    B8 AF 03                  MOV         AX,offset L$486 
0CF3    EB 2B                     JMP         L$84 
0CF5                          L$83:
0CF5    B8 00 00                  MOV         AX,App_DATA2 
0CF8    50                        PUSH        AX 
0CF9    B8 CA 03                  MOV         AX,offset L$487 
0CFC    50                        PUSH        AX 
0CFD    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0D02    83 C4 04                  ADD         SP,0x0004 
0D05    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
0D08    8B 9C 22 1D               MOV         BX,word ptr 0x1d22[SI] 
0D0C    8B 8C 24 1D               MOV         CX,word ptr 0x1d24[SI] 
0D10    89 F8                     MOV         AX,DI 
0D12    8C DA                     MOV         DX,DS 
0D14    9A 00 00 00 00            CALL        bool far AppInterface::FocusNode( Node far * ) 
0D19    B8 00 00                  MOV         AX,App_DATA2 
0D1C    50                        PUSH        AX 
0D1D    B8 EB 03                  MOV         AX,offset L$488 
0D20                          L$84:
0D20    50                        PUSH        AX 
0D21    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0D26    83 C4 04                  ADD         SP,0x0004 
0D29    C6 46 7A 01               MOV         byte ptr 0x7a[BP],0x01 
0D2D    B8 00 00                  MOV         AX,App_DATA2 
0D30    50                        PUSH        AX 
0D31    B8 0B 04                  MOV         AX,offset L$489 
0D34    50                        PUSH        AX 
0D35    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0D3A    83 C4 04                  ADD         SP,0x0004 
0D3D                          L$85:
0D3D    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
0D40    80 BC 18 24 00            CMP         byte ptr 0x2418[SI],0x00 
0D45    75 03                     JNE         L$86 
0D47    E9 D6 0B                  JMP         L$194 
0D4A                          L$86:
0D4A    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
0D4E    74 10                     JE          L$87 
0D50    B8 00 00                  MOV         AX,App_DATA2 
0D53    50                        PUSH        AX 
0D54    B8 24 04                  MOV         AX,offset L$490 
0D57    50                        PUSH        AX 
0D58    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0D5D    83 C4 04                  ADD         SP,0x0004 
0D60                          L$87:
0D60    9A 00 00 00 00            CALL        void far Platform::Update() 
0D65    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
0D69    74 20                     JE          L$88 
0D6B    B8 00 00                  MOV         AX,App_DATA2 
0D6E    50                        PUSH        AX 
0D6F    B8 4A 04                  MOV         AX,offset L$491 
0D72    50                        PUSH        AX 
0D73    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0D78    83 C4 04                  ADD         SP,0x0004 
0D7B    B8 00 00                  MOV         AX,App_DATA2 
0D7E    50                        PUSH        AX 
0D7F    B8 6F 04                  MOV         AX,offset L$492 
0D82    50                        PUSH        AX 
0D83    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0D88    83 C4 04                  ADD         SP,0x0004 
0D8B                          L$88:
0D8B    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
0D90    C4 3F                     LES         DI,dword ptr [BX] 
0D92    89 D8                     MOV         AX,BX 
0D94    8C DA                     MOV         DX,DS 
0D96    26 FF 5D 28               CALL        dword ptr ES:0x28[DI] 
0D9A    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
0D9E    74 10                     JE          L$89 
0DA0    B8 00 00                  MOV         AX,App_DATA2 
0DA3    50                        PUSH        AX 
0DA4    B8 93 04                  MOV         AX,offset L$493 
0DA7    50                        PUSH        AX 
0DA8    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0DAD    83 C4 04                  ADD         SP,0x0004 
0DB0                          L$89:
0DB0    31 C0                     XOR         AX,AX 
0DB2    50                        PUSH        AX 
0DB3    8D BC E0 1F               LEA         DI,0x1fe0[SI] 
0DB7    FF 76 78                  PUSH        word ptr 0x78[BP] 
0DBA    57                        PUSH        DI 
0DBB    BB B6 04                  MOV         BX,offset L$494 
0DBE    B9 00 00                  MOV         CX,App_DATA2 
0DC1    89 F0                     MOV         AX,SI 
0DC3    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
0DC6    0E                        PUSH        CS 
0DC7    E8 00 00                  CALL        void far App::LogLoadTaskNetStats( char const far *, LoadTask far &, bool ) 
0DCA    31 C0                     XOR         AX,AX 
0DCC    50                        PUSH        AX 
0DCD    8D 84 F8 21               LEA         AX,0x21f8[SI] 
0DD1    FF 76 78                  PUSH        word ptr 0x78[BP] 
0DD4    50                        PUSH        AX 
0DD5    BB BB 04                  MOV         BX,offset L$495 
0DD8    B9 00 00                  MOV         CX,App_DATA2 
0DDB    89 F0                     MOV         AX,SI 
0DDD    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
0DE0    0E                        PUSH        CS 
0DE1    E8 00 00                  CALL        void far App::LogLoadTaskNetStats( char const far *, LoadTask far &, bool ) 
0DE4    89 F8                     MOV         AX,DI 
0DE6    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
0DE9    0E                        PUSH        CS 
0DEA    E8 00 00                  CALL        bool far LoadTask::HasContent() 
0DED    84 C0                     TEST        AL,AL 
0DEF    74 04                     JE          L$90 
0DF1    B2 01                     MOV         DL,0x01 
0DF3    EB 02                     JMP         L$91 
0DF5                          L$90:
0DF5    30 D2                     XOR         DL,DL 
0DF7                          L$91:
0DF7    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
0DFB    74 4C                     JE          L$97 
0DFD    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
0E00    8B 9C EA 21               MOV         BX,word ptr 0x21ea[SI] 
0E04    8B 84 EC 21               MOV         AX,word ptr 0x21ec[SI] 
0E08    85 C0                     TEST        AX,AX 
0E0A    75 04                     JNE         L$92 
0E0C    85 DB                     TEST        BX,BX 
0E0E    74 05                     JE          L$93 
0E10                          L$92:
0E10    B8 01 00                  MOV         AX,0x0001 
0E13    EB 02                     JMP         L$94 
0E15                          L$93:
0E15    31 C0                     XOR         AX,AX 
0E17                          L$94:
0E17    50                        PUSH        AX 
0E18    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
0E1B    8D 9C F0 12               LEA         BX,0x12f0[SI] 
0E1F    80 7F 04 05               CMP         byte ptr 0x4[BX],0x05 
0E23    75 04                     JNE         L$95 
0E25    B0 01                     MOV         AL,0x01 
0E27    EB 02                     JMP         L$96 
0E29                          L$95:
0E29    30 C0                     XOR         AL,AL 
0E2B                          L$96:
0E2B    30 E4                     XOR         AH,AH 
0E2D    50                        PUSH        AX 
0E2E    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
0E31    8A 84 10 24               MOV         AL,byte ptr 0x2410[SI] 
0E35    50                        PUSH        AX 
0E36    88 D0                     MOV         AL,DL 
0E38    50                        PUSH        AX 
0E39    B8 00 00                  MOV         AX,App_DATA2 
0E3C    50                        PUSH        AX 
0E3D    B8 C3 04                  MOV         AX,offset L$496 
0E40    50                        PUSH        AX 
0E41    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0E46    83 C4 0C                  ADD         SP,0x000c 
0E49                          L$97:
0E49    84 D2                     TEST        DL,DL 
0E4B    74 62                     JE          L$101 
0E4D    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
0E51    74 10                     JE          L$98 
0E53    B8 00 00                  MOV         AX,App_DATA2 
0E56    50                        PUSH        AX 
0E57    B8 15 05                  MOV         AX,offset L$497 
0E5A    50                        PUSH        AX 
0E5B    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0E60    83 C4 04                  ADD         SP,0x0004 
0E63                          L$98:
0E63    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
0E66    80 BC 10 24 00            CMP         byte ptr 0x2410[SI],0x00 
0E6B    74 45                     JE          L$102 
0E6D    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
0E71    74 10                     JE          L$99 
0E73    B8 00 00                  MOV         AX,App_DATA2 
0E76    50                        PUSH        AX 
0E77    B8 3D 05                  MOV         AX,offset L$498 
0E7A    50                        PUSH        AX 
0E7B    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0E80    83 C4 04                  ADD         SP,0x0004 
0E83                          L$99:
0E83    8D BC 22 1D               LEA         DI,0x1d22[SI] 
0E87    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
0E8A    8B 84 EA 21               MOV         AX,word ptr 0x21ea[SI] 
0E8E    8B 94 EC 21               MOV         DX,word ptr 0x21ec[SI] 
0E92    85 D2                     TEST        DX,DX 
0E94    75 04                     JNE         L$100 
0E96    85 C0                     TEST        AX,AX 
0E98    74 1B                     JE          L$103 
0E9A                          L$100:
0E9A    31 C0                     XOR         AX,AX 
0E9C    50                        PUSH        AX 
0E9D    BB 67 05                  MOV         BX,offset L$499 
0EA0    B9 00 00                  MOV         CX,App_DATA2 
0EA3    89 F8                     MOV         AX,DI 
0EA5    8C DA                     MOV         DX,DS 
0EA7    9A 00 00 00 00            CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
0EAC    E9 E9 00                  JMP         L$109 
0EAF                          L$101:
0EAF    E9 6E 04                  JMP         L$143 
0EB2                          L$102:
0EB2    E9 01 01                  JMP         L$110 
0EB5                          L$103:
0EB5    80 BC 11 24 00            CMP         byte ptr 0x2411[SI],0x00 
0EBA    74 3B                     JE          L$107 
0EBC    80 BC E0 21 01            CMP         byte ptr 0x21e0[SI],0x01 
0EC1    75 1A                     JNE         L$105 
0EC3    8B 84 E2 21               MOV         AX,word ptr 0x21e2[SI] 
0EC7    8B 94 E4 21               MOV         DX,word ptr 0x21e4[SI] 
0ECB    85 D2                     TEST        DX,DX 
0ECD    75 04                     JNE         L$104 
0ECF    85 C0                     TEST        AX,AX 
0ED1    74 0A                     JE          L$105 
0ED3                          L$104:
0ED3    89 F0                     MOV         AX,SI 
0ED5    8C DA                     MOV         DX,DS 
0ED7    0E                        PUSH        CS 
0ED8    E8 00 00                  CALL        void far App::ShowRequestedDownloadDialogPage() 
0EDB    EB 0F                     JMP         L$106 
0EDD                          L$105:
0EDD    BB 7E 05                  MOV         BX,offset L$500 
0EE0    B9 00 00                  MOV         CX,App_DATA2 
0EE3    89 F0                     MOV         AX,SI 
0EE5    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
0EE8    0E                        PUSH        CS 
0EE9    E8 00 00                  CALL        void far App::ShowErrorPage( char const far * ) 
0EEC                          L$106:
0EEC    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
0EEF    C6 84 11 24 00            MOV         byte ptr 0x2411[SI],0x00 
0EF4    E9 A1 00                  JMP         L$109 
0EF7                          L$107:
0EF7    89 F0                     MOV         AX,SI 
0EF9    8C DA                     MOV         DX,DS 
0EFB    0E                        PUSH        CS 
0EFC    E8 00 00                  CALL        void far App::ResetPage() 
0EFF    8D 84 E0 1F               LEA         AX,0x1fe0[SI] 
0F03    89 46 54                  MOV         word ptr 0x54[BP],AX 
0F06    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
0F09    0E                        PUSH        CS 
0F0A    E8 00 00                  CALL        char const far * far LoadTask::GetURL() 
0F0D    8D 5C 42                  LEA         BX,0x42[SI] 
0F10    89 5E 52                  MOV         word ptr 0x52[BP],BX 
0F13    89 C3                     MOV         BX,AX 
0F15    89 D1                     MOV         CX,DX 
0F17    8B 46 52                  MOV         AX,word ptr 0x52[BP] 
0F1A    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
0F1D    9A 00 00 00 00            CALL        strcpy_ 
0F22    8B 5E 52                  MOV         BX,word ptr 0x52[BP] 
0F25    8B 4E 78                  MOV         CX,word ptr 0x78[BP] 
0F28    89 F8                     MOV         AX,DI 
0F2A    89 CA                     MOV         DX,CX 
0F2C    9A 00 00 00 00            CALL        void far AppInterface::UpdateAddressBar( URL const far & ) 
0F31    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
0F34    8B 84 5A 02               MOV         AX,word ptr 0x25a[SI] 
0F38    8B 94 5C 02               MOV         DX,word ptr 0x25c[SI] 
0F3C    89 84 14 24               MOV         word ptr 0x2414[SI],AX 
0F40    89 94 16 24               MOV         word ptr 0x2416[SI],DX 
0F44    31 C0                     XOR         AX,AX 
0F46    50                        PUSH        AX 
0F47    BB A9 05                  MOV         BX,offset L$501 
0F4A    B9 00 00                  MOV         CX,App_DATA2 
0F4D    89 F8                     MOV         AX,DI 
0F4F    8C DA                     MOV         DX,DS 
0F51    9A 00 00 00 00            CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
0F56    8B 46 54                  MOV         AX,word ptr 0x54[BP] 
0F59    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
0F5C    0E                        PUSH        CS 
0F5D    E8 00 00                  CALL        char const far * far LoadTask::GetContentType() 
0F60    8D BC F0 12               LEA         DI,0x12f0[SI] 
0F64    89 C3                     MOV         BX,AX 
0F66    89 D1                     MOV         CX,DX 
0F68    89 F8                     MOV         AX,DI 
0F6A    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
0F6D    9A 00 00 00 00            CALL        bool far HTMLParser::SetContentType( char const far * ) 
0F72    84 C0                     TEST        AL,AL 
0F74    75 22                     JNE         L$109 
0F76    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
0F79    80 BC E0 21 01            CMP         byte ptr 0x21e0[SI],0x01 
0F7E    75 0A                     JNE         L$108 
0F80    89 F0                     MOV         AX,SI 
0F82    8C DA                     MOV         DX,DS 
0F84    0E                        PUSH        CS 
0F85    E8 00 00                  CALL        void far App::ShowDownloadDialogPage() 
0F88    EB 0E                     JMP         L$109 
0F8A                          L$108:
0F8A    BB C1 05                  MOV         BX,offset L$502 
0F8D    B9 00 00                  MOV         CX,App_DATA2 
0F90    89 F0                     MOV         AX,SI 
0F92    8C DA                     MOV         DX,DS 
0F94    0E                        PUSH        CS 
0F95    E8 00 00                  CALL        void far App::ShowErrorPage( char const far * ) 
0F98                          L$109:
0F98    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
0F9B    C6 84 10 24 00            MOV         byte ptr 0x2410[SI],0x00 
0FA0    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
0FA4    74 10                     JE          L$110 
0FA6    B8 00 00                  MOV         AX,App_DATA2 
0FA9    50                        PUSH        AX 
0FAA    B8 D9 05                  MOV         AX,offset L$503 
0FAD    50                        PUSH        AX 
0FAE    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0FB3    83 C4 04                  ADD         SP,0x0004 
0FB6                          L$110:
0FB6    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
0FBA    74 10                     JE          L$111 
0FBC    B8 00 00                  MOV         AX,App_DATA2 
0FBF    50                        PUSH        AX 
0FC0    B8 02 06                  MOV         AX,offset L$504 
0FC3    50                        PUSH        AX 
0FC4    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0FC9    83 C4 04                  ADD         SP,0x0004 
0FCC                          L$111:
0FCC    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
0FD0    D0 E8                     SHR         AL,0x01 
0FD2    24 01                     AND         AL,0x01 
0FD4    74 1F                     JE          L$112 
0FD6    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
0FD9    8B 84 EA 21               MOV         AX,word ptr 0x21ea[SI] 
0FDD    8B 94 EC 21               MOV         DX,word ptr 0x21ec[SI] 
0FE1    85 D2                     TEST        DX,DX 
0FE3    75 10                     JNE         L$112 
0FE5    85 C0                     TEST        AX,AX 
0FE7    75 0C                     JNE         L$112 
0FE9    8A 84 E0 21               MOV         AL,byte ptr 0x21e0[SI] 
0FED    3C 01                     CMP         AL,0x01 
0FEF    75 04                     JNE         L$112 
0FF1    88 C3                     MOV         BL,AL 
0FF3    EB 02                     JMP         L$113 
0FF5                          L$112:
0FF5    30 DB                     XOR         BL,BL 
0FF7                          L$113:
0FF7    9A 00 00 00 00            CALL        clock_ 
0FFC    05 C8 00                  ADD         AX,0x00c8 
0FFF    89 46 5C                  MOV         word ptr 0x5c[BP],AX 
1002    83 D2 00                  ADC         DX,0x0000 
1005    89 56 62                  MOV         word ptr 0x62[BP],DX 
1008    31 C0                     XOR         AX,AX 
100A    89 46 6A                  MOV         word ptr 0x6a[BP],AX 
100D    89 46 6C                  MOV         word ptr 0x6c[BP],AX 
1010    31 FF                     XOR         DI,DI 
1012    84 DB                     TEST        BL,BL 
1014    74 03                     JE          L$114 
1016    E8 00 00                  CALL        void far PumpNetwork() 
1019                          L$114:
1019    B8 00 02                  MOV         AX,0x0200 
101C    50                        PUSH        AX 
101D    8D 84 B2 26               LEA         AX,0x26b2[SI] 
1021    89 46 58                  MOV         word ptr 0x58[BP],AX 
1024    8D 84 E0 1F               LEA         AX,0x1fe0[SI] 
1028    89 46 4E                  MOV         word ptr 0x4e[BP],AX 
102B    8B 5E 58                  MOV         BX,word ptr 0x58[BP] 
102E    8B 4E 78                  MOV         CX,word ptr 0x78[BP] 
1031    89 CA                     MOV         DX,CX 
1033    0E                        PUSH        CS 
1034    E8 00 00                  CALL        int unsigned far LoadTask::GetContent( char far *, int unsigned ) 
1037    89 46 68                  MOV         word ptr 0x68[BP],AX 
103A    85 C0                     TEST        AX,AX 
103C    75 03                     JNE         L$115 
103E    E9 C2 01                  JMP         L$128 
1041                          L$115:
1041    01 46 6A                  ADD         word ptr 0x6a[BP],AX 
1044    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
1047    8B 94 EA 21               MOV         DX,word ptr 0x21ea[SI] 
104B    8B 9C EC 21               MOV         BX,word ptr 0x21ec[SI] 
104F    85 DB                     TEST        BX,BX 
1051    75 07                     JNE         L$116 
1053    85 D2                     TEST        DX,DX 
1055    75 03                     JNE         L$116 
1057    E9 D0 00                  JMP         L$119 
105A                          L$116:
105A    8B 84 24 26               MOV         AX,word ptr 0x2624[SI] 
105E    0B 84 22 26               OR          AX,word ptr 0x2622[SI] 
1062    75 64                     JNE         L$117 
1064    9A 00 00 00 00            CALL        clock_ 
1069    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
106C    89 84 22 26               MOV         word ptr 0x2622[SI],AX 
1070    89 94 24 26               MOV         word ptr 0x2624[SI],DX 
1074    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
1078    D0 E8                     SHR         AL,0x01 
107A    D0 E8                     SHR         AL,0x01 
107C    24 01                     AND         AL,0x01 
107E    74 48                     JE          L$117 
1080    8B 84 22 26               MOV         AX,word ptr 0x2622[SI] 
1084    89 46 54                  MOV         word ptr 0x54[BP],AX 
1087    89 56 56                  MOV         word ptr 0x56[BP],DX 
108A    8B 84 1E 26               MOV         AX,word ptr 0x261e[SI] 
108E    29 46 54                  SUB         word ptr 0x54[BP],AX 
1091    8B 84 20 26               MOV         AX,word ptr 0x2620[SI] 
1095    19 46 56                  SBB         word ptr 0x56[BP],AX 
1098    8B 46 54                  MOV         AX,word ptr 0x54[BP] 
109B    8B 56 56                  MOV         DX,word ptr 0x56[BP] 
109E    BB E8 03                  MOV         BX,0x03e8 
10A1    31 C9                     XOR         CX,CX 
10A3    9A 00 00 00 00            CALL        __I4M 
10A8    BB E8 03                  MOV         BX,0x03e8 
10AB    31 C9                     XOR         CX,CX 
10AD    9A 00 00 00 00            CALL        __I4D 
10B2    52                        PUSH        DX 
10B3    50                        PUSH        AX 
10B4    FF 76 56                  PUSH        word ptr 0x56[BP] 
10B7    FF 76 54                  PUSH        word ptr 0x54[BP] 
10BA    B8 00 00                  MOV         AX,App_DATA2 
10BD    50                        PUSH        AX 
10BE    B8 27 06                  MOV         AX,offset L$505 
10C1    50                        PUSH        AX 
10C2    E8 00 00                  CALL        void far NetworkStatsLog( char const far *, ... ) 
10C5    83 C4 0C                  ADD         SP,0x000c 
10C8                          L$117:
10C8    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
10CB    FF B4 EC 21               PUSH        word ptr 0x21ec[SI] 
10CF    FF B4 EA 21               PUSH        word ptr 0x21ea[SI] 
10D3    8D 84 B2 26               LEA         AX,0x26b2[SI] 
10D7    8B 4E 68                  MOV         CX,word ptr 0x68[BP] 
10DA    BB 01 00                  MOV         BX,0x0001 
10DD    8C DA                     MOV         DX,DS 
10DF    9A 00 00 00 00            CALL        fwrite_ 
10E4    31 C0                     XOR         AX,AX 
10E6    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
10E9    83 84 2E 26 01            ADD         word ptr 0x262e[SI],0x0001 
10EE    11 84 30 26               ADC         word ptr 0x2630[SI],AX 
10F2    8B 56 68                  MOV         DX,word ptr 0x68[BP] 
10F5    01 56 6C                  ADD         word ptr 0x6c[BP],DX 
10F8    11 C7                     ADC         DI,AX 
10FA    36 A1 06 00               MOV         AX,word ptr SS:AppConfig far App::config+0x6 
10FE    36 0B 06 04 00            OR          AX,word ptr SS:AppConfig far App::config+0x4 
1103    74 5B                     JE          L$122 
1105    36 A1 06 00               MOV         AX,word ptr SS:AppConfig far App::config+0x6 
1109    39 C7                     CMP         DI,AX 
110B    77 0C                     JA          L$118 
110D    75 51                     JNE         L$122 
110F    8B 46 6C                  MOV         AX,word ptr 0x6c[BP] 
1112    36 3B 06 04 00            CMP         AX,word ptr SS:AppConfig far App::config+0x4 
1117    72 47                     JB          L$122 
1119                          L$118:
1119    89 F0                     MOV         AX,SI 
111B    8C DA                     MOV         DX,DS 
111D    0E                        PUSH        CS 
111E    E8 00 00                  CALL        void far App::PumpBulkTransfer() 
1121    C7 46 6C 00 00            MOV         word ptr 0x6c[BP],0x0000 
1126    31 FF                     XOR         DI,DI 
1128    EB 36                     JMP         L$122 
112A                          L$119:
112A    8B 9C E6 21               MOV         BX,word ptr 0x21e6[SI] 
112E    8B 94 E8 21               MOV         DX,word ptr 0x21e8[SI] 
1132    85 D2                     TEST        DX,DX 
1134    75 04                     JNE         L$120 
1136    85 DB                     TEST        BX,BX 
1138    74 11                     JE          L$121 
113A                          L$120:
113A    52                        PUSH        DX 
113B    53                        PUSH        BX 
113C    89 C1                     MOV         CX,AX 
113E    BB 01 00                  MOV         BX,0x0001 
1141    8B 46 58                  MOV         AX,word ptr 0x58[BP] 
1144    8C DA                     MOV         DX,DS 
1146    9A 00 00 00 00            CALL        fwrite_ 
114B                          L$121:
114B    FF 76 68                  PUSH        word ptr 0x68[BP] 
114E    8D 9C B2 26               LEA         BX,0x26b2[SI] 
1152    8D 84 F0 12               LEA         AX,0x12f0[SI] 
1156    8B 4E 78                  MOV         CX,word ptr 0x78[BP] 
1159    89 CA                     MOV         DX,CX 
115B    9A 00 00 00 00            CALL        void far HTMLParser::Parse( char far *, int unsigned ) 
1160                          L$122:
1160    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
1163    8B 94 EA 21               MOV         DX,word ptr 0x21ea[SI] 
1167    8B 84 EC 21               MOV         AX,word ptr 0x21ec[SI] 
116B    85 C0                     TEST        AX,AX 
116D    75 07                     JNE         L$123 
116F    85 D2                     TEST        DX,DX 
1171    75 03                     JNE         L$123 
1173    E8 00 00                  CALL        void far PumpNetwork() 
1176                          L$123:
1176    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
117B    C4 0F                     LES         CX,dword ptr [BX] 
117D    89 D8                     MOV         AX,BX 
117F    8C DA                     MOV         DX,DS 
1181    89 CB                     MOV         BX,CX 
1183    26 FF 5F 28               CALL        dword ptr ES:0x28[BX] 
1187    9A 00 00 00 00            CALL        clock_ 
118C    3B 56 62                  CMP         DX,word ptr 0x62[BP] 
118F    72 07                     JB          L$124 
1191    75 1D                     JNE         L$125 
1193    3B 46 5C                  CMP         AX,word ptr 0x5c[BP] 
1196    73 18                     JAE         L$125 
1198                          L$124:
1198    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
119D    C4 0F                     LES         CX,dword ptr [BX] 
119F    89 D8                     MOV         AX,BX 
11A1    8C DA                     MOV         DX,DS 
11A3    89 CB                     MOV         BX,CX 
11A5    26 FF 5F 30               CALL        dword ptr ES:0x30[BX] 
11A9    84 C0                     TEST        AL,AL 
11AB    75 03                     JNE         L$125 
11AD    E9 69 FE                  JMP         L$114 
11B0                          L$125:
11B0    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
11B4    74 13                     JE          L$126 
11B6    FF 76 6A                  PUSH        word ptr 0x6a[BP] 
11B9    B8 00 00                  MOV         AX,App_DATA2 
11BC    50                        PUSH        AX 
11BD    B8 4C 06                  MOV         AX,offset L$507 
11C0    50                        PUSH        AX 
11C1    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
11C6    83 C4 06                  ADD         SP,0x0006 
11C9                          L$126:
11C9    83 7E 6A 00               CMP         word ptr 0x6a[BP],0x0000 
11CD    74 5F                     JE          L$130 
11CF    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
11D2    80 BC E0 21 01            CMP         byte ptr 0x21e0[SI],0x01 
11D7    75 55                     JNE         L$130 
11D9    8B 94 EA 21               MOV         DX,word ptr 0x21ea[SI] 
11DD    8B 84 EC 21               MOV         AX,word ptr 0x21ec[SI] 
11E1    85 C0                     TEST        AX,AX 
11E3    75 04                     JNE         L$127 
11E5    85 D2                     TEST        DX,DX 
11E7    74 6D                     JE          L$132 
11E9                          L$127:
11E9    8D 84 E0 1F               LEA         AX,0x1fe0[SI] 
11ED    8C DA                     MOV         DX,DS 
11EF    0E                        PUSH        CS 
11F0    E8 00 00                  CALL        bool far LoadTask::IsDownloadComplete() 
11F3    84 C0                     TEST        AL,AL 
11F5    74 5F                     JE          L$132 
11F7    89 F0                     MOV         AX,SI 
11F9    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
11FC    0E                        PUSH        CS 
11FD    E8 00 00                  CALL        void far App::FinishFileDownload() 
1200    E9 FD 00                  JMP         L$140 
1203                          L$128:
1203    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
1206    8B 94 EA 21               MOV         DX,word ptr 0x21ea[SI] 
120A    8B 84 EC 21               MOV         AX,word ptr 0x21ec[SI] 
120E    85 C0                     TEST        AX,AX 
1210    75 04                     JNE         L$129 
1212    85 D2                     TEST        DX,DX 
1214    74 1B                     JE          L$131 
1216                          L$129:
1216    8B 46 4E                  MOV         AX,word ptr 0x4e[BP] 
1219    8C DA                     MOV         DX,DS 
121B    0E                        PUSH        CS 
121C    E8 00 00                  CALL        bool far LoadTask::IsDownloadComplete() 
121F    84 C0                     TEST        AL,AL 
1221    74 0E                     JE          L$131 
1223    89 F0                     MOV         AX,SI 
1225    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
1228    0E                        PUSH        CS 
1229    E8 00 00                  CALL        void far App::FinishFileDownload() 
122C    EB 82                     JMP         L$125 
122E                          L$130:
122E    E9 7E 02                  JMP         L$163 
1231                          L$131:
1231    31 C0                     XOR         AX,AX 
1233    50                        PUSH        AX 
1234    8D 84 A6 26               LEA         AX,0x26a6[SI] 
1238    FF 76 78                  PUSH        word ptr 0x78[BP] 
123B    50                        PUSH        AX 
123C    8D 84 E0 1F               LEA         AX,0x1fe0[SI] 
1240    FF 76 78                  PUSH        word ptr 0x78[BP] 
1243    50                        PUSH        AX 
1244    BB 47 06                  MOV         BX,offset L$506 
1247    B9 00 00                  MOV         CX,App_DATA2 
124A    89 F0                     MOV         AX,SI 
124C    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
124F    0E                        PUSH        CS 
1250    E8 00 00                  CALL        void far App::HandleEmptyRead( char const far *, LoadTask far &, long unsigned far &, bool ) 
1253    E9 5A FF                  JMP         L$125 
1256                          L$132:
1256    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
1259    8B 94 EA 21               MOV         DX,word ptr 0x21ea[SI] 
125D    8B 84 EC 21               MOV         AX,word ptr 0x21ec[SI] 
1261    85 C0                     TEST        AX,AX 
1263    75 21                     JNE         L$133 
1265    85 D2                     TEST        DX,DX 
1267    75 1D                     JNE         L$133 
1269    8D 84 E0 1F               LEA         AX,0x1fe0[SI] 
126D    8C DA                     MOV         DX,DS 
126F    0E                        PUSH        CS 
1270    E8 00 00                  CALL        bool far LoadTask::IsDownloadComplete() 
1273    84 C0                     TEST        AL,AL 
1275    74 0F                     JE          L$133 
1277    31 C0                     XOR         AX,AX 
1279    50                        PUSH        AX 
127A    8D 84 22 1D               LEA         AX,0x1d22[SI] 
127E    BB 79 06                  MOV         BX,offset L$508 
1281    B9 00 00                  MOV         CX,App_DATA2 
1284    EB 72                     JMP         L$139 
1286                          L$133:
1286    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
1289    8B 94 EA 21               MOV         DX,word ptr 0x21ea[SI] 
128D    8B 84 EC 21               MOV         AX,word ptr 0x21ec[SI] 
1291    85 C0                     TEST        AX,AX 
1293    75 04                     JNE         L$134 
1295    85 D2                     TEST        DX,DX 
1297    74 3A                     JE          L$137 
1299                          L$134:
1299    8B 84 24 26               MOV         AX,word ptr 0x2624[SI] 
129D    0B 84 22 26               OR          AX,word ptr 0x2622[SI] 
12A1    74 0A                     JE          L$135 
12A3    8B BC 22 26               MOV         DI,word ptr 0x2622[SI] 
12A7    8B 9C 24 26               MOV         BX,word ptr 0x2624[SI] 
12AB    EB 08                     JMP         L$136 
12AD                          L$135:
12AD    8B BC 1E 26               MOV         DI,word ptr 0x261e[SI] 
12B1    8B 9C 20 26               MOV         BX,word ptr 0x2620[SI] 
12B5                          L$136:
12B5    9A 00 00 00 00            CALL        clock_ 
12BA    52                        PUSH        DX 
12BB    50                        PUSH        AX 
12BC    53                        PUSH        BX 
12BD    57                        PUSH        DI 
12BE    8D 84 E0 1F               LEA         AX,0x1fe0[SI] 
12C2    FF 76 78                  PUSH        word ptr 0x78[BP] 
12C5    50                        PUSH        AX 
12C6    BB 60 00                  MOV         BX,0x0060 
12C9    8C D2                     MOV         DX,SS 
12CB    8D 46 AE                  LEA         AX,-0x52[BP] 
12CE    E8 00 00                  CALL        void far FormatDownloadProgress( char far *, int, LoadTask far &, long unsigned, long unsigned ) 
12D1    EB 19                     JMP         L$138 
12D3                          L$137:
12D3    8D 84 E0 1F               LEA         AX,0x1fe0[SI] 
12D7    1E                        PUSH        DS 
12D8    50                        PUSH        AX 
12D9    B8 00 00                  MOV         AX,App_DATA2 
12DC    50                        PUSH        AX 
12DD    B8 8A 06                  MOV         AX,offset L$509 
12E0    50                        PUSH        AX 
12E1    BB 60 00                  MOV         BX,0x0060 
12E4    8C D2                     MOV         DX,SS 
12E6    8D 46 AE                  LEA         AX,-0x52[BP] 
12E9    E8 00 00                  CALL        void far FormatLoadProgress( char far *, int, char const far *, LoadTask far & ) 
12EC                          L$138:
12EC    31 C0                     XOR         AX,AX 
12EE    50                        PUSH        AX 
12EF    8D 84 22 1D               LEA         AX,0x1d22[SI] 
12F3    8C D1                     MOV         CX,SS 
12F5    8D 5E AE                  LEA         BX,-0x52[BP] 
12F8                          L$139:
12F8    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
12FB    9A 00 00 00 00            CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
1300                          L$140:
1300    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
1303    8B 84 EA 21               MOV         AX,word ptr 0x21ea[SI] 
1307    8B 94 EC 21               MOV         DX,word ptr 0x21ec[SI] 
130B    85 D2                     TEST        DX,DX 
130D    75 04                     JNE         L$141 
130F    85 C0                     TEST        AX,AX 
1311    74 0A                     JE          L$142 
1313                          L$141:
1313    31 DB                     XOR         BX,BX 
1315    89 F0                     MOV         AX,SI 
1317    8C DA                     MOV         DX,DS 
1319    0E                        PUSH        CS 
131A    E8 00 00                  CALL        void far App::MaybeLogBulkTransferStats( bool ) 
131D                          L$142:
131D    E9 8F 01                  JMP         L$163 
1320                          L$143:
1320    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
1324    74 3C                     JE          L$146 
1326    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
1329    8D 9C F0 12               LEA         BX,0x12f0[SI] 
132D    80 7F 04 05               CMP         byte ptr 0x4[BX],0x05 
1331    75 04                     JNE         L$144 
1333    B0 01                     MOV         AL,0x01 
1335    EB 02                     JMP         L$145 
1337                          L$144:
1337    30 C0                     XOR         AL,AL 
1339                          L$145:
1339    30 E4                     XOR         AH,AH 
133B    50                        PUSH        AX 
133C    8D 84 E0 1F               LEA         AX,0x1fe0[SI] 
1340    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
1343    0E                        PUSH        CS 
1344    E8 00 00                  CALL        bool far LoadTask::IsBusy() 
1347    30 E4                     XOR         AH,AH 
1349    50                        PUSH        AX 
134A    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
134D    8A 84 10 24               MOV         AL,byte ptr 0x2410[SI] 
1351    50                        PUSH        AX 
1352    B8 00 00                  MOV         AX,App_DATA2 
1355    50                        PUSH        AX 
1356    B8 92 06                  MOV         AX,offset L$510 
1359    50                        PUSH        AX 
135A    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
135F    83 C4 0A                  ADD         SP,0x000a 
1362                          L$146:
1362    8D 84 E0 1F               LEA         AX,0x1fe0[SI] 
1366    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
1369    80 BC 10 24 00            CMP         byte ptr 0x2410[SI],0x00 
136E    74 63                     JE          L$152 
1370    80 BC E0 21 01            CMP         byte ptr 0x21e0[SI],0x01 
1375    75 5E                     JNE         L$153 
1377    8B 94 E2 21               MOV         DX,word ptr 0x21e2[SI] 
137B    8B 84 E4 21               MOV         AX,word ptr 0x21e4[SI] 
137F    85 C0                     TEST        AX,AX 
1381    75 37                     JNE         L$151 
1383    85 D2                     TEST        DX,DX 
1385    75 33                     JNE         L$151 
1387    36 C5 1E 00 00            LDS         BX,dword ptr SS:NetworkDriver far * far Platform::network 
138C    C4 3F                     LES         DI,dword ptr [BX] 
138E    89 D8                     MOV         AX,BX 
1390    8C DA                     MOV         DX,DS 
1392    26 FF 5D 14               CALL        dword ptr ES:0x14[DI] 
1396    84 C0                     TEST        AL,AL 
1398    74 05                     JE          L$147 
139A    BB DF 06                  MOV         BX,offset L$511 
139D    EB 03                     JMP         L$148 
139F                          L$147:
139F    BB FE 06                  MOV         BX,offset L$512 
13A2                          L$148:
13A2    B9 00 00                  MOV         CX,App_DATA2 
13A5                          L$149:
13A5    89 F0                     MOV         AX,SI 
13A7    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
13AA    0E                        PUSH        CS 
13AB    E8 00 00                  CALL        void far App::ShowErrorPage( char const far * ) 
13AE                          L$150:
13AE    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
13B1    C7 84 10 24 00 00         MOV         word ptr 0x2410[SI],0x0000 
13B7    E9 DF 00                  JMP         L$162 
13BA                          L$151:
13BA    89 D3                     MOV         BX,DX 
13BC    8E D8                     MOV         DS,AX 
13BE    8A 07                     MOV         AL,byte ptr [BX] 
13C0    3C 04                     CMP         AL,0x04 
13C2    75 13                     JNE         L$154 
13C4    89 D0                     MOV         AX,DX 
13C6    8C DA                     MOV         DX,DS 
13C8    9A 00 00 00 00            CALL        char const far * far HTTPRequest::GetStatusString() 
13CD    89 C3                     MOV         BX,AX 
13CF    89 D1                     MOV         CX,DX 
13D1    EB D2                     JMP         L$149 
13D3                          L$152:
13D3    EB 5D                     JMP         L$157 
13D5                          L$153:
13D5    EB 27                     JMP         L$156 
13D7                          L$154:
13D7    3C 05                     CMP         AL,0x05 
13D9    75 0B                     JNE         L$155 
13DB    89 F0                     MOV         AX,SI 
13DD    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
13E0    0E                        PUSH        CS 
13E1    E8 00 00                  CALL        void far App::ShowNoHTTPSPage() 
13E4    EB C8                     JMP         L$150 
13E6                          L$155:
13E6    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
13E9    80 BC 11 24 00            CMP         byte ptr 0x2411[SI],0x00 
13EE    74 65                     JE          L$159 
13F0    3C 03                     CMP         AL,0x03 
13F2    75 61                     JNE         L$159 
13F4    89 F0                     MOV         AX,SI 
13F6    8C DA                     MOV         DX,DS 
13F8    0E                        PUSH        CS 
13F9    E8 00 00                  CALL        void far App::ShowRequestedDownloadDialogPage() 
13FC    EB B0                     JMP         L$150 
13FE                          L$156:
13FE    80 BC E0 21 00            CMP         byte ptr 0x21e0[SI],0x00 
1403    75 50                     JNE         L$159 
1405    8C DA                     MOV         DX,DS 
1407    0E                        PUSH        CS 
1408    E8 00 00                  CALL        char const far * far LoadTask::GetURL() 
140B    89 C3                     MOV         BX,AX 
140D    89 D1                     MOV         CX,DX 
140F    8C D2                     MOV         DX,SS 
1411    8D 86 AE FD               LEA         AX,-0x252[BP] 
1415    9A 00 00 00 00            CALL        strcpy_ 
141A    8D 84 22 1D               LEA         AX,0x1d22[SI] 
141E    8C D1                     MOV         CX,SS 
1420    8D 9E AE FD               LEA         BX,-0x252[BP] 
1424    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
1427    9A 00 00 00 00            CALL        void far AppInterface::UpdateAddressBar( URL const far & ) 
142C    BB 1D 07                  MOV         BX,offset L$513 
142F    E9 70 FF                  JMP         L$148 
1432                          L$157:
1432    8B 9C EA 21               MOV         BX,word ptr 0x21ea[SI] 
1436    8B 94 EC 21               MOV         DX,word ptr 0x21ec[SI] 
143A    85 D2                     TEST        DX,DX 
143C    75 04                     JNE         L$158 
143E    85 DB                     TEST        BX,BX 
1440    74 15                     JE          L$160 
1442                          L$158:
1442    8C DA                     MOV         DX,DS 
1444    0E                        PUSH        CS 
1445    E8 00 00                  CALL        bool far LoadTask::IsBusy() 
1448    84 C0                     TEST        AL,AL 
144A    75 4D                     JNE         L$162 
144C    89 F0                     MOV         AX,SI 
144E    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
1451    0E                        PUSH        CS 
1452    E8 00 00                  CALL        void far App::FinishFileDownload() 
1455                          L$159:
1455    EB 42                     JMP         L$162 
1457                          L$160:
1457    8D 9C F0 12               LEA         BX,0x12f0[SI] 
145B    80 7F 04 05               CMP         byte ptr 0x4[BX],0x05 
145F    74 38                     JE          L$162 
1461    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
1465    74 10                     JE          L$161 
1467    B8 00 00                  MOV         AX,App_DATA2 
146A    50                        PUSH        AX 
146B    B8 2C 07                  MOV         AX,offset L$514 
146E    50                        PUSH        AX 
146F    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
1474    83 C4 04                  ADD         SP,0x0004 
1477                          L$161:
1477    8D 84 F0 12               LEA         AX,0x12f0[SI] 
147B    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
147E    9A 00 00 00 00            CALL        void far HTMLParser::Finish() 
1483    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
1487    74 10                     JE          L$162 
1489    B8 00 00                  MOV         AX,App_DATA2 
148C    50                        PUSH        AX 
148D    B8 55 07                  MOV         AX,offset L$515 
1490    50                        PUSH        AX 
1491    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
1496    83 C4 04                  ADD         SP,0x0004 
1499                          L$162:
1499    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
149D    74 10                     JE          L$163 
149F    B8 00 00                  MOV         AX,App_DATA2 
14A2    50                        PUSH        AX 
14A3    B8 7D 07                  MOV         AX,offset L$516 
14A6    50                        PUSH        AX 
14A7    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
14AC    83 C4 04                  ADD         SP,0x0004 
14AF                          L$163:
14AF    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
14B3    74 10                     JE          L$164 
14B5    B8 00 00                  MOV         AX,App_DATA2 
14B8    50                        PUSH        AX 
14B9    B8 A2 07                  MOV         AX,offset L$517 
14BC    50                        PUSH        AX 
14BD    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
14C2    83 C4 04                  ADD         SP,0x0004 
14C5                          L$164:
14C5    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
14C8    80 BC 12 24 00            CMP         byte ptr 0x2412[SI],0x00 
14CD    74 1A                     JE          L$165 
14CF    8B 84 EA 21               MOV         AX,word ptr 0x21ea[SI] 
14D3    8B 94 EC 21               MOV         DX,word ptr 0x21ec[SI] 
14D7    85 D2                     TEST        DX,DX 
14D9    75 0E                     JNE         L$165 
14DB    85 C0                     TEST        AX,AX 
14DD    75 0A                     JNE         L$165 
14DF    31 DB                     XOR         BX,BX 
14E1    89 F0                     MOV         AX,SI 
14E3    8C DA                     MOV         DX,DS 
14E5    0E                        PUSH        CS 
14E6    E8 00 00                  CALL        void far App::SetBulkTransferActive( bool ) 
14E9                          L$165:
14E9    8D 84 F8 21               LEA         AX,0x21f8[SI] 
14ED    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
14F0    0E                        PUSH        CS 
14F1    E8 00 00                  CALL        bool far LoadTask::HasContent() 
14F4    84 C0                     TEST        AL,AL 
14F6    74 04                     JE          L$166 
14F8    B3 01                     MOV         BL,0x01 
14FA    EB 02                     JMP         L$167 
14FC                          L$166:
14FC    30 DB                     XOR         BL,BL 
14FE                          L$167:
14FE    88 D9                     MOV         CL,BL 
1500    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
1504    74 2B                     JE          L$168 
1506    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
1509    FF B4 16 24               PUSH        word ptr 0x2416[SI] 
150D    FF B4 14 24               PUSH        word ptr 0x2414[SI] 
1511    8D 84 F8 21               LEA         AX,0x21f8[SI] 
1515    8C DA                     MOV         DX,DS 
1517    0E                        PUSH        CS 
1518    E8 00 00                  CALL        bool far LoadTask::IsBusy() 
151B    30 E4                     XOR         AH,AH 
151D    50                        PUSH        AX 
151E    30 FF                     XOR         BH,BH 
1520    53                        PUSH        BX 
1521    B8 00 00                  MOV         AX,App_DATA2 
1524    50                        PUSH        AX 
1525    B8 C1 07                  MOV         AX,offset L$518 
1528    50                        PUSH        AX 
1529    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
152E    83 C4 0C                  ADD         SP,0x000c 
1531                          L$168:
1531    84 C9                     TEST        CL,CL 
1533    75 03                     JNE         L$169 
1535    E9 87 01                  JMP         L$178 
1538                          L$169:
1538    9A 00 00 00 00            CALL        clock_ 
153D    05 C8 00                  ADD         AX,0x00c8 
1540    89 46 5A                  MOV         word ptr 0x5a[BP],AX 
1543    83 D2 00                  ADC         DX,0x0000 
1546    89 56 5E                  MOV         word ptr 0x5e[BP],DX 
1549    C7 46 64 00 00            MOV         word ptr 0x64[BP],0x0000 
154E                          L$170:
154E    B8 00 02                  MOV         AX,0x0200 
1551    50                        PUSH        AX 
1552    8D 84 B2 26               LEA         AX,0x26b2[SI] 
1556    89 46 50                  MOV         word ptr 0x50[BP],AX 
1559    8D BC F8 21               LEA         DI,0x21f8[SI] 
155D    89 C3                     MOV         BX,AX 
155F    8B 4E 78                  MOV         CX,word ptr 0x78[BP] 
1562    89 F8                     MOV         AX,DI 
1564    89 CA                     MOV         DX,CX 
1566    0E                        PUSH        CS 
1567    E8 00 00                  CALL        int unsigned far LoadTask::GetContent( char far *, int unsigned ) 
156A    89 C2                     MOV         DX,AX 
156C    85 C0                     TEST        AX,AX 
156E    74 56                     JE          L$171 
1570    01 46 64                  ADD         word ptr 0x64[BP],AX 
1573    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
1576    C4 8C 14 24               LES         CX,dword ptr 0x2414[SI] 
157A    89 CB                     MOV         BX,CX 
157C    26 8A 47 02               MOV         AL,byte ptr ES:0x2[BX] 
1580    24 7F                     AND         AL,0x7f 
1582    34 C0                     XOR         AL,0xc0 
1584    04 40                     ADD         AL,0x40 
1586    98                        CBW         
1587    89 C3                     MOV         BX,AX 
1589    D1 E3                     SHL         BX,0x01 
158B    D1 E3                     SHL         BX,0x01 
158D    36 C5 BF 00 00            LDS         DI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
1592    8B 1D                     MOV         BX,word ptr [DI] 
1594    89 5E 52                  MOV         word ptr 0x52[BP],BX 
1597    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
159A    89 46 56                  MOV         word ptr 0x56[BP],AX 
159D    52                        PUSH        DX 
159E    FF 76 78                  PUSH        word ptr 0x78[BP] 
15A1    FF 76 50                  PUSH        word ptr 0x50[BP] 
15A4    89 CB                     MOV         BX,CX 
15A6    8C C1                     MOV         CX,ES 
15A8    89 F8                     MOV         AX,DI 
15AA    8C DA                     MOV         DX,DS 
15AC    8E 5E 56                  MOV         DS,word ptr 0x56[BP] 
15AF    8B 7E 52                  MOV         DI,word ptr 0x52[BP] 
15B2    FF 5D 24                  CALL        dword ptr 0x24[DI] 
15B5    84 C0                     TEST        AL,AL 
15B7    75 2E                     JNE         L$172 
15B9    8D 84 F8 21               LEA         AX,0x21f8[SI] 
15BD    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
15C0    0E                        PUSH        CS 
15C1    E8 00 00                  CALL        void far LoadTask::Stop() 
15C4    EB 21                     JMP         L$172 
15C6                          L$171:
15C6    B8 01 00                  MOV         AX,0x0001 
15C9    50                        PUSH        AX 
15CA    8D 84 AA 26               LEA         AX,0x26aa[SI] 
15CE    FF 76 78                  PUSH        word ptr 0x78[BP] 
15D1    50                        PUSH        AX 
15D2    FF 76 78                  PUSH        word ptr 0x78[BP] 
15D5    57                        PUSH        DI 
15D6    BB FD 07                  MOV         BX,offset L$519 
15D9    B9 00 00                  MOV         CX,App_DATA2 
15DC    89 F0                     MOV         AX,SI 
15DE    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
15E1    0E                        PUSH        CS 
15E2    E8 00 00                  CALL        void far App::HandleEmptyRead( char const far *, LoadTask far &, long unsigned far &, bool ) 
15E5    EB 39                     JMP         L$174 
15E7                          L$172:
15E7    E8 00 00                  CALL        void far PumpNetwork() 
15EA    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
15EF    C4 3F                     LES         DI,dword ptr [BX] 
15F1    89 D8                     MOV         AX,BX 
15F3    8C DA                     MOV         DX,DS 
15F5    26 FF 5D 28               CALL        dword ptr ES:0x28[DI] 
15F9    9A 00 00 00 00            CALL        clock_ 
15FE    3B 56 5E                  CMP         DX,word ptr 0x5e[BP] 
1601    72 07                     JB          L$173 
1603    75 1B                     JNE         L$174 
1605    3B 46 5A                  CMP         AX,word ptr 0x5a[BP] 
1608    73 16                     JAE         L$174 
160A                          L$173:
160A    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
160F    C4 3F                     LES         DI,dword ptr [BX] 
1611    89 D8                     MOV         AX,BX 
1613    8C DA                     MOV         DX,DS 
1615    26 FF 5D 30               CALL        dword ptr ES:0x30[DI] 
1619    84 C0                     TEST        AL,AL 
161B    75 03                     JNE         L$174 
161D    E9 2E FF                  JMP         L$170 
1620                          L$174:
1620    83 7E 64 00               CMP         word ptr 0x64[BP],0x0000 
1624    74 6A                     JE          L$175 
1626    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
1629    80 BC F8 23 01            CMP         byte ptr 0x23f8[SI],0x01 
162E    75 60                     JNE         L$175 
1630    8D BC F8 21               LEA         DI,0x21f8[SI] 
1634    89 F8                     MOV         AX,DI 
1636    8C DA                     MOV         DX,DS 
1638    0E                        PUSH        CS 
1639    E8 00 00                  CALL        bool far LoadTask::IsDownloadComplete() 
163C    8D 94 22 1D               LEA         DX,0x1d22[SI] 
1640    89 56 60                  MOV         word ptr 0x60[BP],DX 
1643    84 C0                     TEST        AL,AL 
1645    74 4B                     JE          L$176 
1647    31 C0                     XOR         AX,AX 
1649    50                        PUSH        AX 
164A    BB 05 08                  MOV         BX,offset L$520 
164D    B9 00 00                  MOV         CX,App_DATA2 
1650    89 D0                     MOV         AX,DX 
1652    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
1655    9A 00 00 00 00            CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
165A    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
165E    D0 E8                     SHR         AL,0x01 
1660    D0 E8                     SHR         AL,0x01 
1662    24 01                     AND         AL,0x01 
1664    74 56                     JE          L$177 
1666    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
1669    FF B4 16 24               PUSH        word ptr 0x2416[SI] 
166D    FF B4 14 24               PUSH        word ptr 0x2414[SI] 
1671    89 F8                     MOV         AX,DI 
1673    8C DA                     MOV         DX,DS 
1675    0E                        PUSH        CS 
1676    E8 00 00                  CALL        long far LoadTask::GetBytesDownloaded() 
1679    52                        PUSH        DX 
167A    50                        PUSH        AX 
167B    9A 00 00 00 00            CALL        clock_ 
1680    52                        PUSH        DX 
1681    50                        PUSH        AX 
1682    B8 00 00                  MOV         AX,App_DATA2 
1685    50                        PUSH        AX 
1686    B8 12 08                  MOV         AX,offset L$521 
1689    50                        PUSH        AX 
168A    E8 00 00                  CALL        void far NetworkStatsLog( char const far *, ... ) 
168D    83 C4 10                  ADD         SP,0x0010 
1690                          L$175:
1690    EB 2A                     JMP         L$177 
1692                          L$176:
1692    FF 76 78                  PUSH        word ptr 0x78[BP] 
1695    57                        PUSH        DI 
1696    B8 00 00                  MOV         AX,App_DATA2 
1699    50                        PUSH        AX 
169A    B8 45 08                  MOV         AX,offset L$522 
169D    50                        PUSH        AX 
169E    BB 40 00                  MOV         BX,0x0040 
16A1    8C D2                     MOV         DX,SS 
16A3    8D 46 0E                  LEA         AX,0xe[BP] 
16A6    E8 00 00                  CALL        void far FormatLoadProgress( char far *, int, char const far *, LoadTask far & ) 
16A9    31 C0                     XOR         AX,AX 
16AB    50                        PUSH        AX 
16AC    8C D1                     MOV         CX,SS 
16AE    8D 5E 0E                  LEA         BX,0xe[BP] 
16B1    8B 46 60                  MOV         AX,word ptr 0x60[BP] 
16B4    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
16B7    9A 00 00 00 00            CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
16BC                          L$177:
16BC    E9 8B 01                  JMP         L$187 
16BF                          L$178:
16BF    8D 84 F8 21               LEA         AX,0x21f8[SI] 
16C3    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
16C6    0E                        PUSH        CS 
16C7    E8 00 00                  CALL        bool far LoadTask::IsBusy() 
16CA    84 C0                     TEST        AL,AL 
16CC    75 EE                     JNE         L$177 
16CE    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
16D2    74 1B                     JE          L$179 
16D4    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
16D7    FF B4 16 24               PUSH        word ptr 0x2416[SI] 
16DB    FF B4 14 24               PUSH        word ptr 0x2414[SI] 
16DF    B8 00 00                  MOV         AX,App_DATA2 
16E2    50                        PUSH        AX 
16E3    B8 53 08                  MOV         AX,offset L$523 
16E6    50                        PUSH        AX 
16E7    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
16EC    83 C4 08                  ADD         SP,0x0008 
16EF                          L$179:
16EF    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
16F2    8B 94 14 24               MOV         DX,word ptr 0x2414[SI] 
16F6    8B 84 16 24               MOV         AX,word ptr 0x2416[SI] 
16FA    85 C0                     TEST        AX,AX 
16FC    75 07                     JNE         L$180 
16FE    85 D2                     TEST        DX,DX 
1700    75 03                     JNE         L$180 
1702    E9 2F 01                  JMP         L$186 
1705                          L$180:
1705    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
1709    D0 E8                     SHR         AL,0x01 
170B    D0 E8                     SHR         AL,0x01 
170D    24 01                     AND         AL,0x01 
170F    74 2C                     JE          L$182 
1711    8A 44 40                  MOV         AL,byte ptr 0x40[SI] 
1714    84 C0                     TEST        AL,AL 
1716    74 02                     JE          L$181 
1718    B0 01                     MOV         AL,0x01 
171A                          L$181:
171A    30 E4                     XOR         AH,AH 
171C    50                        PUSH        AX 
171D    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
1720    FF B4 16 24               PUSH        word ptr 0x2416[SI] 
1724    FF B4 14 24               PUSH        word ptr 0x2414[SI] 
1728    9A 00 00 00 00            CALL        clock_ 
172D    52                        PUSH        DX 
172E    50                        PUSH        AX 
172F    B8 00 00                  MOV         AX,App_DATA2 
1732    50                        PUSH        AX 
1733    B8 85 08                  MOV         AX,offset L$524 
1736    50                        PUSH        AX 
1737    E8 00 00                  CALL        void far NetworkStatsLog( char const far *, ... ) 
173A    83 C4 0E                  ADD         SP,0x000e 
173D                          L$182:
173D    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
1740    C4 94 14 24               LES         DX,dword ptr 0x2414[SI] 
1744    89 D3                     MOV         BX,DX 
1746    26 8A 47 02               MOV         AL,byte ptr ES:0x2[BX] 
174A    24 7F                     AND         AL,0x7f 
174C    34 C0                     XOR         AL,0xc0 
174E    04 40                     ADD         AL,0x40 
1750    98                        CBW         
1751    89 C3                     MOV         BX,AX 
1753    D1 E3                     SHL         BX,0x01 
1755    D1 E3                     SHL         BX,0x01 
1757    36 C5 BF 00 00            LDS         DI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
175C    8B 1D                     MOV         BX,word ptr [DI] 
175E    89 5E 52                  MOV         word ptr 0x52[BP],BX 
1761    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
1764    89 46 56                  MOV         word ptr 0x56[BP],AX 
1767    8D 84 F8 21               LEA         AX,0x21f8[SI] 
176B    89 46 54                  MOV         word ptr 0x54[BP],AX 
176E    FF 76 78                  PUSH        word ptr 0x78[BP] 
1771    50                        PUSH        AX 
1772    89 D3                     MOV         BX,DX 
1774    8C C1                     MOV         CX,ES 
1776    89 F8                     MOV         AX,DI 
1778    8C DA                     MOV         DX,DS 
177A    8E 5E 56                  MOV         DS,word ptr 0x56[BP] 
177D    8B 7E 52                  MOV         DI,word ptr 0x52[BP] 
1780    FF 5D 28                  CALL        dword ptr 0x28[DI] 
1783    FF 76 78                  PUSH        word ptr 0x78[BP] 
1786    FF 76 54                  PUSH        word ptr 0x54[BP] 
1789    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
178C    8B 9C 14 24               MOV         BX,word ptr 0x2414[SI] 
1790    8B 8C 16 24               MOV         CX,word ptr 0x2416[SI] 
1794    89 F0                     MOV         AX,SI 
1796    8C DA                     MOV         DX,DS 
1798    9A 00 00 00 00            CALL        Node far * far Page::ProcessNextLoadTask( Node far *, LoadTask far & ) 
179D    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
17A0    89 84 14 24               MOV         word ptr 0x2414[SI],AX 
17A4    89 94 16 24               MOV         word ptr 0x2416[SI],DX 
17A8    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
17AC    D0 E8                     SHR         AL,0x01 
17AE    D0 E8                     SHR         AL,0x01 
17B0    24 01                     AND         AL,0x01 
17B2    74 32                     JE          L$184 
17B4    36 A0 1C 00               MOV         AL,byte ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x1c 
17B8    98                        CBW         
17B9    50                        PUSH        AX 
17BA    8A 44 40                  MOV         AL,byte ptr 0x40[SI] 
17BD    84 C0                     TEST        AL,AL 
17BF    74 02                     JE          L$183 
17C1    B0 01                     MOV         AL,0x01 
17C3                          L$183:
17C3    30 E4                     XOR         AH,AH 
17C5    50                        PUSH        AX 
17C6    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
17C9    FF B4 16 24               PUSH        word ptr 0x2416[SI] 
17CD    FF B4 14 24               PUSH        word ptr 0x2414[SI] 
17D1    9A 00 00 00 00            CALL        clock_ 
17D6    52                        PUSH        DX 
17D7    50                        PUSH        AX 
17D8    B8 00 00                  MOV         AX,App_DATA2 
17DB    50                        PUSH        AX 
17DC    B8 C0 08                  MOV         AX,offset L$525 
17DF    50                        PUSH        AX 
17E0    E8 00 00                  CALL        void far NetworkStatsLog( char const far *, ... ) 
17E3    83 C4 10                  ADD         SP,0x0010 
17E6                          L$184:
17E6    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
17E9    8B 94 14 24               MOV         DX,word ptr 0x2414[SI] 
17ED    8B 84 16 24               MOV         AX,word ptr 0x2416[SI] 
17F1    85 C0                     TEST        AX,AX 
17F3    75 3F                     JNE         L$186 
17F5    85 D2                     TEST        DX,DX 
17F7    75 3B                     JNE         L$186 
17F9    80 7C 40 00               CMP         byte ptr 0x40[SI],0x00 
17FD    74 35                     JE          L$186 
17FF    36 A0 1C 00               MOV         AL,byte ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x1c 
1803    84 C0                     TEST        AL,AL 
1805    74 1B                     JE          L$185 
1807    31 C0                     XOR         AX,AX 
1809    50                        PUSH        AX 
180A    8B 84 46 02               MOV         AX,word ptr 0x246[SI] 
180E    8B 94 48 02               MOV         DX,word ptr 0x248[SI] 
1812    05 22 1D                  ADD         AX,0x1d22 
1815    BB 06 09                  MOV         BX,offset L$526 
1818    B9 00 00                  MOV         CX,App_DATA2 
181B    9A 00 00 00 00            CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
1820    EB 12                     JMP         L$186 
1822                          L$185:
1822    8B 84 46 02               MOV         AX,word ptr 0x246[SI] 
1826    8B 94 48 02               MOV         DX,word ptr 0x248[SI] 
182A    05 22 1D                  ADD         AX,0x1d22 
182D    31 DB                     XOR         BX,BX 
182F    9A 00 00 00 00            CALL        void far AppInterface::ClearStatusMessage( StatusBarNode::StatusType ) 
1834                          L$186:
1834    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
1838    74 10                     JE          L$187 
183A    B8 00 00                  MOV         AX,App_DATA2 
183D    50                        PUSH        AX 
183E    B8 26 09                  MOV         AX,offset L$527 
1841    50                        PUSH        AX 
1842    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
1847    83 C4 04                  ADD         SP,0x0004 
184A                          L$187:
184A    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
184E    74 10                     JE          L$188 
1850    B8 00 00                  MOV         AX,App_DATA2 
1853    50                        PUSH        AX 
1854    B8 4D 09                  MOV         AX,offset L$528 
1857    50                        PUSH        AX 
1858    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
185D    83 C4 04                  ADD         SP,0x0004 
1860                          L$188:
1860    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
1864    74 10                     JE          L$189 
1866    B8 00 00                  MOV         AX,App_DATA2 
1869    50                        PUSH        AX 
186A    B8 6F 09                  MOV         AX,offset L$529 
186D    50                        PUSH        AX 
186E    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
1873    83 C4 04                  ADD         SP,0x0004 
1876                          L$189:
1876    E8 00 00                  CALL        void far PumpNetwork() 
1879    89 F0                     MOV         AX,SI 
187B    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
187E    9A 00 00 00 00            CALL        void far Layout::Update() 
1883    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
1887    74 20                     JE          L$190 
1889    B8 00 00                  MOV         AX,App_DATA2 
188C    50                        PUSH        AX 
188D    B8 93 09                  MOV         AX,offset L$530 
1890    50                        PUSH        AX 
1891    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
1896    83 C4 04                  ADD         SP,0x0004 
1899    B8 00 00                  MOV         AX,App_DATA2 
189C    50                        PUSH        AX 
189D    B8 B6 09                  MOV         AX,offset L$531 
18A0    50                        PUSH        AX 
18A1    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
18A6    83 C4 04                  ADD         SP,0x0004 
18A9                          L$190:
18A9    E8 00 00                  CALL        void far PumpNetwork() 
18AC    8D 84 E0 02               LEA         AX,0x2e0[SI] 
18B0    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
18B3    9A 00 00 00 00            CALL        void far PageRenderer::Update() 
18B8    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
18BC    74 20                     JE          L$191 
18BE    B8 00 00                  MOV         AX,App_DATA2 
18C1    50                        PUSH        AX 
18C2    B8 DC 09                  MOV         AX,offset L$532 
18C5    50                        PUSH        AX 
18C6    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
18CB    83 C4 04                  ADD         SP,0x0004 
18CE    B8 00 00                  MOV         AX,App_DATA2 
18D1    50                        PUSH        AX 
18D2    B8 01 0A                  MOV         AX,offset L$533 
18D5    50                        PUSH        AX 
18D6    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
18DB    83 C4 04                  ADD         SP,0x0004 
18DE                          L$191:
18DE    E8 00 00                  CALL        void far PumpNetwork() 
18E1    8D 84 22 1D               LEA         AX,0x1d22[SI] 
18E5    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
18E8    9A 00 00 00 00            CALL        void far AppInterface::Update() 
18ED    89 F0                     MOV         AX,SI 
18EF    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
18F2    0E                        PUSH        CS 
18F3    E8 00 00                  CALL        void far App::UpdateIdleNetwork() 
18F6    31 DB                     XOR         BX,BX 
18F8    89 F0                     MOV         AX,SI 
18FA    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
18FD    0E                        PUSH        CS 
18FE    E8 00 00                  CALL        void far App::MaybeLogLoopNetStats( bool ) 
1901    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
1905    75 03                     JNE         L$193 
1907                          L$192:
1907    E9 33 F4                  JMP         L$85 
190A                          L$193:
190A    B8 00 00                  MOV         AX,App_DATA2 
190D    50                        PUSH        AX 
190E    B8 21 0A                  MOV         AX,offset L$534 
1911    50                        PUSH        AX 
1912    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
1917    83 C4 04                  ADD         SP,0x0004 
191A    C6 46 7A 00               MOV         byte ptr 0x7a[BP],0x00 
191E    EB E7                     JMP         L$192 
1920                          L$194:
1920    8D 66 7C                  LEA         SP,0x7c[BP] 
1923    5D                        POP         BP 
1924    5F                        POP         DI 
1925    5E                        POP         SI 
1926    59                        POP         CX 
1927    CA 04 00                  RETF        0x0004 

Routine Size: 4642 bytes,    Routine Base: App_TEXT + 0708

192A                          void far LoadTask::Load( HTTPRequest::RequestType, char const far *, HTTPOptions far * ):
192A    51                        PUSH        CX 
192B    56                        PUSH        SI 
192C    57                        PUSH        DI 
192D    55                        PUSH        BP 
192E    89 E5                     MOV         BP,SP 
1930    83 EC 16                  SUB         SP,0x0016 
1933    50                        PUSH        AX 
1934    52                        PUSH        DX 
1935    88 5E FE                  MOV         byte ptr -0x2[BP],BL 
1938    8B 76 0C                  MOV         SI,word ptr 0xc[BP] 
193B    0E                        PUSH        CS 
193C    E8 00 00                  CALL        void far LoadTask::Stop() 
193F    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
1942    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
1945    C7 87 0E 02 00 00         MOV         word ptr 0x20e[BX],0x0000 
194B    C7 87 10 02 00 00         MOV         word ptr 0x210[BX],0x0000 
1951    C7 87 12 02 00 00         MOV         word ptr 0x212[BX],0x0000 
1957    C7 87 14 02 00 00         MOV         word ptr 0x214[BX],0x0000 
195D    C6 87 16 02 00            MOV         byte ptr 0x216[BX],0x00 
1962    89 F3                     MOV         BX,SI 
1964    8B 4E 0E                  MOV         CX,word ptr 0xe[BP] 
1967    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
196A    8C DA                     MOV         DX,DS 
196C    9A 00 00 00 00            CALL        strcpy_ 
1971    BB 40 0A                  MOV         BX,offset L$535 
1974    B9 00 00                  MOV         CX,App_DATA2 
1977    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
197A    8B 56 E6                  MOV         DX,word ptr -0x1a[BP] 
197D    9A 00 00 00 00            CALL        strstr_ 
1982    3B 56 E6                  CMP         DX,word ptr -0x1a[BP] 
1985    75 13                     JNE         L$196 
1987    3B 46 E8                  CMP         AX,word ptr -0x18[BP] 
198A    75 0E                     JNE         L$196 
198C                          L$195:
198C    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
198F    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
1992    C6 87 00 02 01            MOV         byte ptr 0x200[BX],0x01 
1997    E9 50 01                  JMP         L$205 
199A                          L$196:
199A    BB 48 0A                  MOV         BX,offset L$536 
199D    B9 00 00                  MOV         CX,App_DATA2 
19A0    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
19A3    8B 56 E6                  MOV         DX,word ptr -0x1a[BP] 
19A6    9A 00 00 00 00            CALL        strstr_ 
19AB    8B 7E E8                  MOV         DI,word ptr -0x18[BP] 
19AE    83 C7 07                  ADD         DI,0x0007 
19B1    3B 56 E6                  CMP         DX,word ptr -0x1a[BP] 
19B4    75 30                     JNE         L$197 
19B6    3B 46 E8                  CMP         AX,word ptr -0x18[BP] 
19B9    75 2B                     JNE         L$197 
19BB    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
19BE    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
19C1    C6 87 00 02 00            MOV         byte ptr 0x200[BX],0x00 
19C6    BB 50 0A                  MOV         BX,offset L$537 
19C9    B9 00 00                  MOV         CX,App_DATA2 
19CC    89 F8                     MOV         AX,DI 
19CE    8C DA                     MOV         DX,DS 
19D0    9A 00 00 00 00            CALL        fopen_ 
19D5    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
19D8    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
19DB    89 87 02 02               MOV         word ptr 0x202[BX],AX 
19DF    89 97 04 02               MOV         word ptr 0x204[BX],DX 
19E3    E9 04 01                  JMP         L$205 
19E6                          L$197:
19E6    BB 53 0A                  MOV         BX,offset L$538 
19E9    B9 00 00                  MOV         CX,App_DATA2 
19EC    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
19EF    8B 56 E6                  MOV         DX,word ptr -0x1a[BP] 
19F2    9A 00 00 00 00            CALL        strstr_ 
19F7    3B 56 E6                  CMP         DX,word ptr -0x1a[BP] 
19FA    75 20                     JNE         L$198 
19FC    3B 46 E8                  CMP         AX,word ptr -0x18[BP] 
19FF    75 1B                     JNE         L$198 
1A01    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
1A04    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
1A07    C6 87 00 02 01            MOV         byte ptr 0x200[BX],0x01 
1A0C    83 C3 05                  ADD         BX,0x0005 
1A0F    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
1A12    05 04 00                  ADD         AX,0x0004 
1A15    8C D9                     MOV         CX,DS 
1A17    8C DA                     MOV         DX,DS 
1A19    E9 C9 00                  JMP         L$204 
1A1C                          L$198:
1A1C    BB 5C 0A                  MOV         BX,offset L$539 
1A1F    B9 00 00                  MOV         CX,App_DATA2 
1A22    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
1A25    8B 56 E6                  MOV         DX,word ptr -0x1a[BP] 
1A28    9A 00 00 00 00            CALL        strstr_ 
1A2D    85 D2                     TEST        DX,DX 
1A2F    74 03                     JE          L$200 
1A31                          L$199:
1A31    E9 58 FF                  JMP         L$195 
1A34                          L$200:
1A34    85 C0                     TEST        AX,AX 
1A36    75 F9                     JNE         L$199 
1A38    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
1A3B    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
1A3E    C6 87 00 02 00            MOV         byte ptr 0x200[BX],0x00 
1A43    BB 60 0A                  MOV         BX,offset L$540 
1A46    B9 00 00                  MOV         CX,App_DATA2 
1A49    89 F0                     MOV         AX,SI 
1A4B    8B 56 0E                  MOV         DX,word ptr 0xe[BP] 
1A4E    9A 00 00 00 00            CALL        fopen_ 
1A53    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
1A56    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
1A59    89 87 02 02               MOV         word ptr 0x202[BX],AX 
1A5D    89 97 04 02               MOV         word ptr 0x204[BX],DX 
1A61    8B 97 02 02               MOV         DX,word ptr 0x202[BX] 
1A65    8B 87 04 02               MOV         AX,word ptr 0x204[BX] 
1A69    85 C0                     TEST        AX,AX 
1A6B    75 04                     JNE         L$201 
1A6D    85 D2                     TEST        DX,DX 
1A6F    74 1C                     JE          L$202 
1A71                          L$201:
1A71    BB 63 0A                  MOV         BX,offset L$541 
1A74    B9 00 00                  MOV         CX,App_DATA2 
1A77    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
1A7A    8C DA                     MOV         DX,DS 
1A7C    9A 00 00 00 00            CALL        strcpy_ 
1A81    89 F3                     MOV         BX,SI 
1A83    8B 4E 0E                  MOV         CX,word ptr 0xe[BP] 
1A86    89 F8                     MOV         AX,DI 
1A88    8B 56 E6                  MOV         DX,word ptr -0x1a[BP] 
1A8B    EB 58                     JMP         L$204 
1A8D                          L$202:
1A8D    8E 5E 0E                  MOV         DS,word ptr 0xe[BP] 
1A90    8A 04                     MOV         AL,byte ptr [SI] 
1A92    3C 41                     CMP         AL,0x41 
1A94    72 26                     JB          L$203 
1A96    3C 7A                     CMP         AL,0x7a 
1A98    77 22                     JA          L$203 
1A9A    80 7C 01 3A               CMP         byte ptr 0x1[SI],0x3a 
1A9E    75 1C                     JNE         L$203 
1AA0    80 7C 02 5C               CMP         byte ptr 0x2[SI],0x5c 
1AA4    75 16                     JNE         L$203 
1AA6    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
1AA9    C6 87 00 02 00            MOV         byte ptr 0x200[BX],0x00 
1AAE    C7 87 02 02 00 00         MOV         word ptr 0x202[BX],0x0000 
1AB4    C7 87 04 02 00 00         MOV         word ptr 0x204[BX],0x0000 
1ABA    EB 2E                     JMP         L$205 
1ABC                          L$203:
1ABC    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
1ABF    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
1AC2    C6 87 00 02 01            MOV         byte ptr 0x200[BX],0x01 
1AC7    BB 6B 0A                  MOV         BX,offset L$542 
1ACA    B9 00 00                  MOV         CX,App_DATA2 
1ACD    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
1AD0    8C DA                     MOV         DX,DS 
1AD2    9A 00 00 00 00            CALL        strcpy_ 
1AD7    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
1ADA    05 07 00                  ADD         AX,0x0007 
1ADD    89 F3                     MOV         BX,SI 
1ADF    8B 4E 0E                  MOV         CX,word ptr 0xe[BP] 
1AE2    8B 56 E6                  MOV         DX,word ptr -0x1a[BP] 
1AE5                          L$204:
1AE5    9A 00 00 00 00            CALL        strcpy_ 
1AEA                          L$205:
1AEA    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
1AED    89 5E FA                  MOV         word ptr -0x6[BP],BX 
1AF0    8B 46 E6                  MOV         AX,word ptr -0x1a[BP] 
1AF3    89 46 F6                  MOV         word ptr -0xa[BP],AX 
1AF6    8E D8                     MOV         DS,AX 
1AF8    EB 01                     JMP         L$207 
1AFA                          L$206:
1AFA    43                        INC         BX 
1AFB                          L$207:
1AFB    8A 07                     MOV         AL,byte ptr [BX] 
1AFD    84 C0                     TEST        AL,AL 
1AFF    74 09                     JE          L$208 
1B01    3C 5C                     CMP         AL,0x5c 
1B03    75 F5                     JNE         L$206 
1B05    C6 07 2F                  MOV         byte ptr [BX],0x2f 
1B08    EB F0                     JMP         L$206 
1B0A                          L$208:
1B0A    BB 73 0A                  MOV         BX,offset L$543 
1B0D    B9 00 00                  MOV         CX,App_DATA2 
1B10    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
1B13    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
1B16    9A 00 00 00 00            CALL        strstr_ 
1B1B    85 D2                     TEST        DX,DX 
1B1D    75 04                     JNE         L$209 
1B1F    85 C0                     TEST        AX,AX 
1B21    74 0D                     JE          L$210 
1B23                          L$209:
1B23    89 C3                     MOV         BX,AX 
1B25    43                        INC         BX 
1B26    43                        INC         BX 
1B27    89 D1                     MOV         CX,DX 
1B29    9A 00 00 00 00            CALL        strcpy_ 
1B2E    EB DA                     JMP         L$208 
1B30                          L$210:
1B30    BB 77 0A                  MOV         BX,offset L$544 
1B33    B9 00 00                  MOV         CX,App_DATA2 
1B36    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
1B39    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
1B3C    9A 00 00 00 00            CALL        strstr_ 
1B41    89 46 FC                  MOV         word ptr -0x4[BP],AX 
1B44    89 D7                     MOV         DI,DX 
1B46    BB 7C 0A                  MOV         BX,offset L$545 
1B49    B9 00 00                  MOV         CX,App_DATA2 
1B4C    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
1B4F    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
1B52    9A 00 00 00 00            CALL        strstr_ 
1B57    89 46 F2                  MOV         word ptr -0xe[BP],AX 
1B5A    85 D2                     TEST        DX,DX 
1B5C    75 04                     JNE         L$211 
1B5E    85 C0                     TEST        AX,AX 
1B60    74 06                     JE          L$212 
1B62                          L$211:
1B62    05 03 00                  ADD         AX,0x0003 
1B65    89 46 F2                  MOV         word ptr -0xe[BP],AX 
1B68                          L$212:
1B68    85 FF                     TEST        DI,DI 
1B6A    75 06                     JNE         L$213 
1B6C    83 7E FC 00               CMP         word ptr -0x4[BP],0x0000 
1B70    74 23                     JE          L$215 
1B72                          L$213:
1B72    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
1B75    3B 46 FA                  CMP         AX,word ptr -0x6[BP] 
1B78    76 1B                     JBE         L$215 
1B7A    89 7E F4                  MOV         word ptr -0xc[BP],DI 
1B7D    89 C6                     MOV         SI,AX 
1B7F    4E                        DEC         SI 
1B80    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
1B83                          L$214:
1B83    3B 76 FA                  CMP         SI,word ptr -0x6[BP] 
1B86    76 0F                     JBE         L$216 
1B88    80 3C 2F                  CMP         byte ptr [SI],0x2f 
1B8B    74 0A                     JE          L$216 
1B8D    3B 76 F2                  CMP         SI,word ptr -0xe[BP] 
1B90    76 05                     JBE         L$216 
1B92    4E                        DEC         SI 
1B93    EB EE                     JMP         L$214 
1B95                          L$215:
1B95    EB 6A                     JMP         L$220 
1B97                          L$216:
1B97    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
1B9A    80 3C 2F                  CMP         byte ptr [SI],0x2f 
1B9D    75 05                     JNE         L$217 
1B9F    3B 76 FA                  CMP         SI,word ptr -0x6[BP] 
1BA2    77 34                     JA          L$219 
1BA4                          L$217:
1BA4    85 FF                     TEST        DI,DI 
1BA6    75 06                     JNE         L$218 
1BA8    83 7E FC 00               CMP         word ptr -0x4[BP],0x0000 
1BAC    74 53                     JE          L$220 
1BAE                          L$218:
1BAE    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
1BB1    83 C3 03                  ADD         BX,0x0003 
1BB4    89 F9                     MOV         CX,DI 
1BB6    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
1BB9    89 FA                     MOV         DX,DI 
1BBB    9A 00 00 00 00            CALL        strcpy_ 
1BC0    BB 85 0A                  MOV         BX,offset L$547 
1BC3    B9 00 00                  MOV         CX,App_DATA2 
1BC6    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
1BC9    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
1BCC    9A 00 00 00 00            CALL        strstr_ 
1BD1    89 46 FC                  MOV         word ptr -0x4[BP],AX 
1BD4    89 D7                     MOV         DI,DX 
1BD6    EB CC                     JMP         L$217 
1BD8                          L$219:
1BD8    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
1BDB    83 C3 03                  ADD         BX,0x0003 
1BDE    89 F9                     MOV         CX,DI 
1BE0    89 F0                     MOV         AX,SI 
1BE2    8C DA                     MOV         DX,DS 
1BE4    9A 00 00 00 00            CALL        strcpy_ 
1BE9    BB 80 0A                  MOV         BX,offset L$546 
1BEC    B9 00 00                  MOV         CX,App_DATA2 
1BEF    89 F0                     MOV         AX,SI 
1BF1    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
1BF4    9A 00 00 00 00            CALL        strstr_ 
1BF9    89 46 FC                  MOV         word ptr -0x4[BP],AX 
1BFC    89 D7                     MOV         DI,DX 
1BFE    E9 67 FF                  JMP         L$212 
1C01                          L$220:
1C01    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
1C04    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
1C07    89 46 F8                  MOV         word ptr -0x8[BP],AX 
1C0A    16                        PUSH        SS 
1C0B    07                        POP         ES 
1C0C    EB 01                     JMP         L$222 
1C0E                          L$221:
1C0E    43                        INC         BX 
1C0F                          L$222:
1C0F    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
1C12    80 3F 00                  CMP         byte ptr [BX],0x00 
1C15    74 49                     JE          L$226 
1C17    89 5E F0                  MOV         word ptr -0x10[BP],BX 
1C1A    8C D9                     MOV         CX,DS 
1C1C    8D 7E EA                  LEA         DI,-0x16[BP] 
1C1F    16                        PUSH        SS 
1C20    1F                        POP         DS 
1C21    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
1C24    A5                        MOVSW       
1C25    A5                        MOVSW       
1C26    A4                        MOVSB       
1C27    8E D9                     MOV         DS,CX 
1C29    80 3F 26                  CMP         byte ptr [BX],0x26 
1C2C    75 E0                     JNE         L$221 
1C2E    31 F6                     XOR         SI,SI 
1C30    8E D9                     MOV         DS,CX 
1C32    EB 0F                     JMP         L$225 
1C34                          L$223:
1C34    30 E4                     XOR         AH,AH 
1C36    89 C2                     MOV         DX,AX 
1C38                          L$224:
1C38    3A 52 EA                  CMP         DL,byte ptr -0x16[BP+SI] 
1C3B    75 D1                     JNE         L$221 
1C3D    46                        INC         SI 
1C3E    83 FE 04                  CMP         SI,0x0004 
1C41    7D 1F                     JGE         L$227 
1C43                          L$225:
1C43    8B 7E F0                  MOV         DI,word ptr -0x10[BP] 
1C46    01 F7                     ADD         DI,SI 
1C48    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
1C4B    84 C0                     TEST        AL,AL 
1C4D    74 BF                     JE          L$221 
1C4F    3C 41                     CMP         AL,0x41 
1C51    72 E1                     JB          L$223 
1C53    3C 5A                     CMP         AL,0x5a 
1C55    77 DD                     JA          L$223 
1C57    30 E4                     XOR         AH,AH 
1C59    89 C2                     MOV         DX,AX 
1C5B    83 C2 20                  ADD         DX,0x0020 
1C5E    EB D8                     JMP         L$224 
1C60                          L$226:
1C60    EB 21                     JMP         L$228 
1C62                          L$227:
1C62    8D 77 05                  LEA         SI,0x5[BX] 
1C65    89 F0                     MOV         AX,SI 
1C67    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
1C6A    9A 00 00 00 00            CALL        strlen_ 
1C6F    40                        INC         AX 
1C70    50                        PUSH        AX 
1C71    8D 47 01                  LEA         AX,0x1[BX] 
1C74    89 F3                     MOV         BX,SI 
1C76    8B 4E F8                  MOV         CX,word ptr -0x8[BP] 
1C79    89 CA                     MOV         DX,CX 
1C7B    9A 00 00 00 00            CALL        memmove_ 
1C80    E9 7E FF                  JMP         L$220 
1C83                          L$228:
1C83    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
1C87    D0 E8                     SHR         AL,0x01 
1C89    D0 E8                     SHR         AL,0x01 
1C8B    24 01                     AND         AL,0x01 
1C8D    74 31                     JE          L$229 
1C8F    FF 76 E6                  PUSH        word ptr -0x1a[BP] 
1C92    FF 76 E8                  PUSH        word ptr -0x18[BP] 
1C95    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
1C98    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
1C9B    8A 87 00 02               MOV         AL,byte ptr 0x200[BX] 
1C9F    98                        CBW         
1CA0    50                        PUSH        AX 
1CA1    9A 00 00 00 00            CALL        clock_ 
1CA6    52                        PUSH        DX 
1CA7    50                        PUSH        AX 
1CA8    89 D8                     MOV         AX,BX 
1CAA    8B 56 E6                  MOV         DX,word ptr -0x1a[BP] 
1CAD    E8 00 00                  CALL        char const far * far NetworkStatsTaskName( LoadTask far * ) 
1CB0    52                        PUSH        DX 
1CB1    50                        PUSH        AX 
1CB2    B8 00 00                  MOV         AX,App_DATA2 
1CB5    50                        PUSH        AX 
1CB6    B8 8A 0A                  MOV         AX,offset L$548 
1CB9    50                        PUSH        AX 
1CBA    E8 00 00                  CALL        void far NetworkStatsLog( char const far *, ... ) 
1CBD    83 C4 12                  ADD         SP,0x0012 
1CC0                          L$229:
1CC0    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
1CC3    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
1CC6    80 BF 00 02 01            CMP         byte ptr 0x200[BX],0x01 
1CCB    74 03                     JE          L$230 
1CCD    E9 86 00                  JMP         L$232 
1CD0                          L$230:
1CD0    36 C5 1E 00 00            LDS         BX,dword ptr SS:NetworkDriver far * far Platform::network 
1CD5    C4 37                     LES         SI,dword ptr [BX] 
1CD7    89 D8                     MOV         AX,BX 
1CD9    8C DA                     MOV         DX,DS 
1CDB    26 FF 5C 24               CALL        dword ptr ES:0x24[SI] 
1CDF    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
1CE2    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
1CE5    89 87 02 02               MOV         word ptr 0x202[BX],AX 
1CE9    89 97 04 02               MOV         word ptr 0x204[BX],DX 
1CED    8B 87 02 02               MOV         AX,word ptr 0x202[BX] 
1CF1    85 D2                     TEST        DX,DX 
1CF3    75 04                     JNE         L$231 
1CF5    85 C0                     TEST        AX,AX 
1CF7    74 5D                     JE          L$232 
1CF9                          L$231:
1CF9    FF 76 12                  PUSH        word ptr 0x12[BP] 
1CFC    FF 76 10                  PUSH        word ptr 0x10[BP] 
1CFF    1E                        PUSH        DS 
1D00    53                        PUSH        BX 
1D01    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
1D04    98                        CBW         
1D05    8B 97 02 02               MOV         DX,word ptr 0x202[BX] 
1D09    8B B7 04 02               MOV         SI,word ptr 0x204[BX] 
1D0D    89 C3                     MOV         BX,AX 
1D0F    89 D0                     MOV         AX,DX 
1D11    89 F2                     MOV         DX,SI 
1D13    9A 00 00 00 00            CALL        void far HTTPRequest::Open( HTTPRequest::RequestType, char far *, HTTPOptions far * ) 
1D18    36 A0 00 00               MOV         AL,byte ptr SS:AppConfig far App::config 
1D1C    D0 E8                     SHR         AL,0x01 
1D1E    24 01                     AND         AL,0x01 
1D20    74 34                     JE          L$232 
1D22    36 A1 00 00               MOV         AX,word ptr SS:App far * far App::app 
1D26    36 8B 16 02 00            MOV         DX,word ptr SS:App far * far App::app+0x2 
1D2B    05 E0 1F                  ADD         AX,0x1fe0 
1D2E    3B 56 E6                  CMP         DX,word ptr -0x1a[BP] 
1D31    75 23                     JNE         L$232 
1D33    3B 46 E8                  CMP         AX,word ptr -0x18[BP] 
1D36    75 1E                     JNE         L$232 
1D38    BB B6 0A                  MOV         BX,offset L$549 
1D3B    B9 00 00                  MOV         CX,App_DATA2 
1D3E    B8 B9 0A                  MOV         AX,offset L$550 
1D41    89 CA                     MOV         DX,CX 
1D43    9A 00 00 00 00            CALL        fopen_ 
1D48    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
1D4B    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
1D4E    89 87 06 02               MOV         word ptr 0x206[BX],AX 
1D52    89 97 08 02               MOV         word ptr 0x208[BX],DX 
1D56                          L$232:
1D56    89 EC                     MOV         SP,BP 
1D58                          L$233:
1D58    5D                        POP         BP 
1D59    5F                        POP         DI 
1D5A    5E                        POP         SI 
1D5B    59                        POP         CX 
1D5C    CA 08 00                  RETF        0x0008 

Routine Size: 1077 bytes,    Routine Base: App_TEXT + 192A

1D5F                          void far LoadTask::Stop():
1D5F    53                        PUSH        BX 
1D60    51                        PUSH        CX 
1D61    56                        PUSH        SI 
1D62    57                        PUSH        DI 
1D63    55                        PUSH        BP 
1D64    89 E5                     MOV         BP,SP 
1D66    83 EC 06                  SUB         SP,0x0006 
1D69    89 C6                     MOV         SI,AX 
1D6B    89 56 FE                  MOV         word ptr -0x2[BP],DX 
1D6E    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
1D72    D0 E8                     SHR         AL,0x01 
1D74    D0 E8                     SHR         AL,0x01 
1D76    24 01                     AND         AL,0x01 
1D78    74 72                     JE          L$237 
1D7A    8E DA                     MOV         DS,DX 
1D7C    80 BC 00 02 01            CMP         byte ptr 0x200[SI],0x01 
1D81    75 23                     JNE         L$235 
1D83    8B 94 02 02               MOV         DX,word ptr 0x202[SI] 
1D87    8B 84 04 02               MOV         AX,word ptr 0x204[SI] 
1D8B    85 C0                     TEST        AX,AX 
1D8D    75 04                     JNE         L$234 
1D8F    85 D2                     TEST        DX,DX 
1D91    74 13                     JE          L$235 
1D93                          L$234:
1D93    89 D0                     MOV         AX,DX 
1D95    8B 94 04 02               MOV         DX,word ptr 0x204[SI] 
1D99    9A 00 00 00 00            CALL        char const far * far HTTPRequest::GetStatusString() 
1D9E    89 D7                     MOV         DI,DX 
1DA0    89 C2                     MOV         DX,AX 
1DA2    89 F8                     MOV         AX,DI 
1DA4    EB 06                     JMP         L$236 
1DA6                          L$235:
1DA6    BA C2 0A                  MOV         DX,offset L$551 
1DA9    B8 00 00                  MOV         AX,App_DATA2 
1DAC                          L$236:
1DAC    50                        PUSH        AX 
1DAD    52                        PUSH        DX 
1DAE    89 F0                     MOV         AX,SI 
1DB0    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
1DB3    0E                        PUSH        CS 
1DB4    E8 00 00                  CALL        long far LoadTask::GetContentSize() 
1DB7    52                        PUSH        DX 
1DB8    50                        PUSH        AX 
1DB9    89 F0                     MOV         AX,SI 
1DBB    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
1DBE    0E                        PUSH        CS 
1DBF    E8 00 00                  CALL        long far LoadTask::GetBytesDownloaded() 
1DC2    52                        PUSH        DX 
1DC3    50                        PUSH        AX 
1DC4    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1DC7    8A 84 00 02               MOV         AL,byte ptr 0x200[SI] 
1DCB    98                        CBW         
1DCC    50                        PUSH        AX 
1DCD    9A 00 00 00 00            CALL        clock_ 
1DD2    52                        PUSH        DX 
1DD3    50                        PUSH        AX 
1DD4    89 F0                     MOV         AX,SI 
1DD6    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
1DD9    E8 00 00                  CALL        char const far * far NetworkStatsTaskName( LoadTask far * ) 
1DDC    52                        PUSH        DX 
1DDD    50                        PUSH        AX 
1DDE    B8 00 00                  MOV         AX,App_DATA2 
1DE1    50                        PUSH        AX 
1DE2    B8 C8 0A                  MOV         AX,offset L$552 
1DE5    50                        PUSH        AX 
1DE6    E8 00 00                  CALL        void far NetworkStatsLog( char const far *, ... ) 
1DE9    83 C4 1A                  ADD         SP,0x001a 
1DEC                          L$237:
1DEC    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1DEF    80 BC 00 02 01            CMP         byte ptr 0x200[SI],0x01 
1DF4    74 03                     JE          L$239 
1DF6                          L$238:
1DF6    E9 7F 00                  JMP         L$245 
1DF9                          L$239:
1DF9    8B 84 02 02               MOV         AX,word ptr 0x202[SI] 
1DFD    8B 94 04 02               MOV         DX,word ptr 0x204[SI] 
1E01    85 D2                     TEST        DX,DX 
1E03    75 04                     JNE         L$240 
1E05    85 C0                     TEST        AX,AX 
1E07    74 ED                     JE          L$238 
1E09                          L$240:
1E09    89 C7                     MOV         DI,AX 
1E0B    8E DA                     MOV         DS,DX 
1E0D    8B 85 8E 06               MOV         AX,word ptr 0x68e[DI] 
1E11    8B 95 90 06               MOV         DX,word ptr 0x690[DI] 
1E15    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1E18    89 84 0E 02               MOV         word ptr 0x20e[SI],AX 
1E1C    89 94 10 02               MOV         word ptr 0x210[SI],DX 
1E20    C5 BC 02 02               LDS         DI,dword ptr 0x202[SI] 
1E24    8B 95 8A 06               MOV         DX,word ptr 0x68a[DI] 
1E28    8B 85 8C 06               MOV         AX,word ptr 0x68c[DI] 
1E2C    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1E2F    89 94 12 02               MOV         word ptr 0x212[SI],DX 
1E33    89 84 14 02               MOV         word ptr 0x214[SI],AX 
1E37    C5 BC 02 02               LDS         DI,dword ptr 0x202[SI] 
1E3B    8A 05                     MOV         AL,byte ptr [DI] 
1E3D    3C 03                     CMP         AL,0x03 
1E3F    74 2A                     JE          L$242 
1E41    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1E44    8B 84 14 02               MOV         AX,word ptr 0x214[SI] 
1E48    85 C0                     TEST        AX,AX 
1E4A    7F 09                     JG          L$241 
1E4C    75 21                     JNE         L$243 
1E4E    83 BC 12 02 00            CMP         word ptr 0x212[SI],0x0000 
1E53    76 1A                     JBE         L$243 
1E55                          L$241:
1E55    8B 94 0E 02               MOV         DX,word ptr 0x20e[SI] 
1E59    8B 84 10 02               MOV         AX,word ptr 0x210[SI] 
1E5D    3B 84 14 02               CMP         AX,word ptr 0x214[SI] 
1E61    7F 08                     JG          L$242 
1E63    75 0A                     JNE         L$243 
1E65    3B 94 12 02               CMP         DX,word ptr 0x212[SI] 
1E69    72 04                     JB          L$243 
1E6B                          L$242:
1E6B    B0 01                     MOV         AL,0x01 
1E6D    EB 02                     JMP         L$244 
1E6F                          L$243:
1E6F    30 C0                     XOR         AL,AL 
1E71                          L$244:
1E71    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1E74    88 84 16 02               MOV         byte ptr 0x216[SI],AL 
1E78                          L$245:
1E78    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1E7B    8B 94 06 02               MOV         DX,word ptr 0x206[SI] 
1E7F    8B 84 08 02               MOV         AX,word ptr 0x208[SI] 
1E83    85 C0                     TEST        AX,AX 
1E85    75 04                     JNE         L$246 
1E87    85 D2                     TEST        DX,DX 
1E89    74 1A                     JE          L$247 
1E8B                          L$246:
1E8B    89 D0                     MOV         AX,DX 
1E8D    8B 94 08 02               MOV         DX,word ptr 0x208[SI] 
1E91    9A 00 00 00 00            CALL        fclose_ 
1E96    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1E99    C7 84 06 02 00 00         MOV         word ptr 0x206[SI],0x0000 
1E9F    C7 84 08 02 00 00         MOV         word ptr 0x208[SI],0x0000 
1EA5                          L$247:
1EA5    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1EA8    8B 94 0A 02               MOV         DX,word ptr 0x20a[SI] 
1EAC    8B 84 0C 02               MOV         AX,word ptr 0x20c[SI] 
1EB0    85 C0                     TEST        AX,AX 
1EB2    75 04                     JNE         L$248 
1EB4    85 D2                     TEST        DX,DX 
1EB6    74 1A                     JE          L$249 
1EB8                          L$248:
1EB8    89 D0                     MOV         AX,DX 
1EBA    8B 94 0C 02               MOV         DX,word ptr 0x20c[SI] 
1EBE    9A 00 00 00 00            CALL        fclose_ 
1EC3    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1EC6    C7 84 0A 02 00 00         MOV         word ptr 0x20a[SI],0x0000 
1ECC    C7 84 0C 02 00 00         MOV         word ptr 0x20c[SI],0x0000 
1ED2                          L$249:
1ED2    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1ED5    8A 84 00 02               MOV         AL,byte ptr 0x200[SI] 
1ED9    3C 01                     CMP         AL,0x01 
1EDB    74 2D                     JE          L$254 
1EDD    84 C0                     TEST        AL,AL 
1EDF    74 03                     JE          L$251 
1EE1                          L$250:
1EE1    E9 BC E7                  JMP         L$45 
1EE4                          L$251:
1EE4    8B 84 02 02               MOV         AX,word ptr 0x202[SI] 
1EE8    8B 94 04 02               MOV         DX,word ptr 0x204[SI] 
1EEC    85 D2                     TEST        DX,DX 
1EEE    75 04                     JNE         L$252 
1EF0    85 C0                     TEST        AX,AX 
1EF2    74 ED                     JE          L$250 
1EF4                          L$252:
1EF4    9A 00 00 00 00            CALL        fclose_ 
1EF9                          L$253:
1EF9    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1EFC    C7 84 02 02 00 00         MOV         word ptr 0x202[SI],0x0000 
1F02    C7 84 04 02 00 00         MOV         word ptr 0x204[SI],0x0000 
1F08    EB D7                     JMP         L$250 
1F0A                          L$254:
1F0A    8B 94 02 02               MOV         DX,word ptr 0x202[SI] 
1F0E    8B 84 04 02               MOV         AX,word ptr 0x204[SI] 
1F12    85 C0                     TEST        AX,AX 
1F14    75 04                     JNE         L$255 
1F16    85 D2                     TEST        DX,DX 
1F18    74 C7                     JE          L$250 
1F1A                          L$255:
1F1A    89 D0                     MOV         AX,DX 
1F1C    8B 94 04 02               MOV         DX,word ptr 0x204[SI] 
1F20    9A 00 00 00 00            CALL        void far HTTPRequest::Stop() 
1F25    36 C5 3E 00 00            LDS         DI,dword ptr SS:NetworkDriver far * far Platform::network 
1F2A    8B 05                     MOV         AX,word ptr [DI] 
1F2C    89 46 FA                  MOV         word ptr -0x6[BP],AX 
1F2F    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
1F32    89 46 FC                  MOV         word ptr -0x4[BP],AX 
1F35    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
1F38    26 8B 9C 02 02            MOV         BX,word ptr ES:0x202[SI] 
1F3D    26 8B 8C 04 02            MOV         CX,word ptr ES:0x204[SI] 
1F42    89 F8                     MOV         AX,DI 
1F44    8C DA                     MOV         DX,DS 
1F46    C5 7E FA                  LDS         DI,dword ptr -0x6[BP] 
1F49    FF 5D 28                  CALL        dword ptr 0x28[DI] 
1F4C    EB AB                     JMP         L$253 

Routine Size: 495 bytes,    Routine Base: App_TEXT + 1D5F

1F4E                          char const far * far LoadTask::GetURL():
1F4E    53                        PUSH        BX 
1F4F    89 C3                     MOV         BX,AX 
1F51    8E DA                     MOV         DS,DX 
1F53    80 BF 00 02 01            CMP         byte ptr 0x200[BX],0x01 
1F58    75 1A                     JNE         L$257 
1F5A    8B 97 02 02               MOV         DX,word ptr 0x202[BX] 
1F5E    8B 87 04 02               MOV         AX,word ptr 0x204[BX] 
1F62    85 C0                     TEST        AX,AX 
1F64    75 04                     JNE         L$256 
1F66    85 D2                     TEST        DX,DX 
1F68    74 0A                     JE          L$257 
1F6A                          L$256:
1F6A    89 D0                     MOV         AX,DX 
1F6C    8B 97 04 02               MOV         DX,word ptr 0x204[BX] 
1F70    40                        INC         AX 
1F71    40                        INC         AX 
1F72    5B                        POP         BX 
1F73    CB                        RETF        
1F74                          L$257:
1F74    89 D8                     MOV         AX,BX 
1F76    8C DA                     MOV         DX,DS 
1F78    5B                        POP         BX 
1F79    CB                        RETF        

Routine Size: 44 bytes,    Routine Base: App_TEXT + 1F4E

1F7A                          bool far LoadTask::IsBusy():
1F7A    53                        PUSH        BX 
1F7B    51                        PUSH        CX 
1F7C    89 C1                     MOV         CX,AX 
1F7E    89 D3                     MOV         BX,DX 
1F80    0E                        PUSH        CS 
1F81    E8 00 00                  CALL        bool far LoadTask::NeedsNetworkIdle() 
1F84    84 C0                     TEST        AL,AL 
1F86    75 0C                     JNE         L$258 
1F88    89 C8                     MOV         AX,CX 
1F8A    89 DA                     MOV         DX,BX 
1F8C    0E                        PUSH        CS 
1F8D    E8 00 00                  CALL        bool far LoadTask::HasContent() 
1F90    84 C0                     TEST        AL,AL 
1F92    74 02                     JE          L$259 
1F94                          L$258:
1F94    B0 01                     MOV         AL,0x01 
1F96                          L$259:
1F96    59                        POP         CX 
1F97    5B                        POP         BX 
1F98    CB                        RETF        

Routine Size: 31 bytes,    Routine Base: App_TEXT + 1F7A

1F99                          bool far LoadTask::NeedsNetworkIdle():
1F99    53                        PUSH        BX 
1F9A    56                        PUSH        SI 
1F9B    89 C3                     MOV         BX,AX 
1F9D    8E DA                     MOV         DS,DX 
1F9F    80 BF 00 02 01            CMP         byte ptr 0x200[BX],0x01 
1FA4    75 1A                     JNE         L$261 
1FA6    8B 87 02 02               MOV         AX,word ptr 0x202[BX] 
1FAA    8B 97 04 02               MOV         DX,word ptr 0x204[BX] 
1FAE    85 D2                     TEST        DX,DX 
1FB0    75 04                     JNE         L$260 
1FB2    85 C0                     TEST        AX,AX 
1FB4    74 0A                     JE          L$261 
1FB6                          L$260:
1FB6    89 C6                     MOV         SI,AX 
1FB8    8E DA                     MOV         DS,DX 
1FBA    8A 04                     MOV         AL,byte ptr [SI] 
1FBC    3C 01                     CMP         AL,0x01 
1FBE    74 02                     JE          L$262 
1FC0                          L$261:
1FC0    30 C0                     XOR         AL,AL 
1FC2                          L$262:
1FC2    5E                        POP         SI 
1FC3    5B                        POP         BX 
1FC4    CB                        RETF        

Routine Size: 44 bytes,    Routine Base: App_TEXT + 1F99

1FC5                          bool far LoadTask::HasContent():
1FC5    53                        PUSH        BX 
1FC6    56                        PUSH        SI 
1FC7    89 C3                     MOV         BX,AX 
1FC9    8E DA                     MOV         DS,DX 
1FCB    8A 87 00 02               MOV         AL,byte ptr 0x200[BX] 
1FCF    84 C0                     TEST        AL,AL 
1FD1    75 29                     JNE         L$266 
1FD3    8B 97 02 02               MOV         DX,word ptr 0x202[BX] 
1FD7    8B 87 04 02               MOV         AX,word ptr 0x204[BX] 
1FDB    85 C0                     TEST        AX,AX 
1FDD    75 04                     JNE         L$263 
1FDF    85 D2                     TEST        DX,DX 
1FE1    74 14                     JE          L$265 
1FE3                          L$263:
1FE3    89 D0                     MOV         AX,DX 
1FE5    8B 97 04 02               MOV         DX,word ptr 0x204[BX] 
1FE9    9A 00 00 00 00            CALL        feof_ 
1FEE    85 C0                     TEST        AX,AX 
1FF0    75 05                     JNE         L$265 
1FF2                          L$264:
1FF2    B0 01                     MOV         AL,0x01 
1FF4    5E                        POP         SI 
1FF5    5B                        POP         BX 
1FF6    CB                        RETF        
1FF7                          L$265:
1FF7    30 C0                     XOR         AL,AL 
1FF9    5E                        POP         SI 
1FFA    5B                        POP         BX 
1FFB    CB                        RETF        
1FFC                          L$266:
1FFC    3C 01                     CMP         AL,0x01 
1FFE    75 1F                     JNE         L$269 
2000    8B 97 02 02               MOV         DX,word ptr 0x202[BX] 
2004    8B 87 04 02               MOV         AX,word ptr 0x204[BX] 
2008    85 C0                     TEST        AX,AX 
200A    75 04                     JNE         L$267 
200C    85 D2                     TEST        DX,DX 
200E    74 0A                     JE          L$268 
2010                          L$267:
2010    89 D6                     MOV         SI,DX 
2012    8E D8                     MOV         DS,AX 
2014    8A 04                     MOV         AL,byte ptr [SI] 
2016    3C 02                     CMP         AL,0x02 
2018    74 D8                     JE          L$264 
201A                          L$268:
201A    30 C0                     XOR         AL,AL 
201C    5E                        POP         SI 
201D    5B                        POP         BX 
201E    CB                        RETF        
201F                          L$269:
201F    30 C0                     XOR         AL,AL 
2021    5E                        POP         SI 
2022    5B                        POP         BX 
2023    CB                        RETF        

Routine Size: 95 bytes,    Routine Base: App_TEXT + 1FC5

2024                          int unsigned far LoadTask::GetContent( char far *, int unsigned ):
2024    56                        PUSH        SI 
2025    57                        PUSH        DI 
2026    55                        PUSH        BP 
2027    89 E5                     MOV         BP,SP 
2029    83 EC 06                  SUB         SP,0x0006 
202C    89 C6                     MOV         SI,AX 
202E    89 56 FE                  MOV         word ptr -0x2[BP],DX 
2031    89 5E FA                  MOV         word ptr -0x6[BP],BX 
2034    89 4E FC                  MOV         word ptr -0x4[BP],CX 
2037    8E DA                     MOV         DS,DX 
2039    8A 84 00 02               MOV         AL,byte ptr 0x200[SI] 
203D    84 C0                     TEST        AL,AL 
203F    75 50                     JNE         L$272 
2041    8B 94 02 02               MOV         DX,word ptr 0x202[SI] 
2045    8B 84 04 02               MOV         AX,word ptr 0x204[SI] 
2049    85 C0                     TEST        AX,AX 
204B    75 04                     JNE         L$270 
204D    85 D2                     TEST        DX,DX 
204F    74 54                     JE          L$273 
2051                          L$270:
2051    89 D0                     MOV         AX,DX 
2053    8B 94 04 02               MOV         DX,word ptr 0x204[SI] 
2057    9A 00 00 00 00            CALL        feof_ 
205C    85 C0                     TEST        AX,AX 
205E    75 1F                     JNE         L$271 
2060    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2063    FF B4 04 02               PUSH        word ptr 0x204[SI] 
2067    FF B4 02 02               PUSH        word ptr 0x202[SI] 
206B    8B 4E 0A                  MOV         CX,word ptr 0xa[BP] 
206E    BB 01 00                  MOV         BX,0x0001 
2071    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
2074    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
2077    9A 00 00 00 00            CALL        fread_ 
207C    E9 6B 01                  JMP         L$291 
207F                          L$271:
207F    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2082    8B 84 02 02               MOV         AX,word ptr 0x202[SI] 
2086    8B 94 04 02               MOV         DX,word ptr 0x204[SI] 
208A    9A 00 00 00 00            CALL        fclose_ 
208F    EB 14                     JMP         L$273 
2091                          L$272:
2091    3C 01                     CMP         AL,0x01 
2093    75 10                     JNE         L$273 
2095    8B 94 02 02               MOV         DX,word ptr 0x202[SI] 
2099    8B 84 04 02               MOV         AX,word ptr 0x204[SI] 
209D    85 C0                     TEST        AX,AX 
209F    75 07                     JNE         L$274 
20A1    85 D2                     TEST        DX,DX 
20A3    75 03                     JNE         L$274 
20A5                          L$273:
20A5    E9 40 01                  JMP         L$290 
20A8                          L$274:
20A8    89 D7                     MOV         DI,DX 
20AA    8E D8                     MOV         DS,AX 
20AC    8A 1D                     MOV         BL,byte ptr [DI] 
20AE    80 FB 02                  CMP         BL,0x02 
20B1    72 0E                     JB          L$275 
20B3    76 15                     JBE         L$278 
20B5    80 FB 04                  CMP         BL,0x04 
20B8    74 0A                     JE          L$276 
20BA    80 FB 03                  CMP         BL,0x03 
20BD    74 08                     JE          L$277 
20BF    EB E4                     JMP         L$273 
20C1                          L$275:
20C1    E9 20 01                  JMP         L$289 
20C4                          L$276:
20C4    E9 8B 00                  JMP         L$283 
20C7                          L$277:
20C7    E9 94 00                  JMP         L$285 
20CA                          L$278:
20CA    FF 76 0A                  PUSH        word ptr 0xa[BP] 
20CD    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
20D0    89 D0                     MOV         AX,DX 
20D2    8C DA                     MOV         DX,DS 
20D4    9A 00 00 00 00            CALL        int unsigned far HTTPRequest::ReadData( char far *, int unsigned ) 
20D9    89 C1                     MOV         CX,AX 
20DB    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
20DE    C5 9C 02 02               LDS         BX,dword ptr 0x202[SI] 
20E2    8B 87 8E 06               MOV         AX,word ptr 0x68e[BX] 
20E6    8B 97 90 06               MOV         DX,word ptr 0x690[BX] 
20EA    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
20ED    89 84 0E 02               MOV         word ptr 0x20e[SI],AX 
20F1    89 94 10 02               MOV         word ptr 0x210[SI],DX 
20F5    C5 9C 02 02               LDS         BX,dword ptr 0x202[SI] 
20F9    8B 97 8A 06               MOV         DX,word ptr 0x68a[BX] 
20FD    8B 87 8C 06               MOV         AX,word ptr 0x68c[BX] 
2101    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2104    89 94 12 02               MOV         word ptr 0x212[SI],DX 
2108    89 84 14 02               MOV         word ptr 0x214[SI],AX 
210C    C5 9C 02 02               LDS         BX,dword ptr 0x202[SI] 
2110    8A 07                     MOV         AL,byte ptr [BX] 
2112    3C 03                     CMP         AL,0x03 
2114    74 2A                     JE          L$280 
2116    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2119    8B 84 14 02               MOV         AX,word ptr 0x214[SI] 
211D    85 C0                     TEST        AX,AX 
211F    7F 09                     JG          L$279 
2121    75 21                     JNE         L$281 
2123    83 BC 12 02 00            CMP         word ptr 0x212[SI],0x0000 
2128    76 1A                     JBE         L$281 
212A                          L$279:
212A    8B 94 0E 02               MOV         DX,word ptr 0x20e[SI] 
212E    8B 84 10 02               MOV         AX,word ptr 0x210[SI] 
2132    3B 84 14 02               CMP         AX,word ptr 0x214[SI] 
2136    7F 08                     JG          L$280 
2138    75 0A                     JNE         L$281 
213A    3B 94 12 02               CMP         DX,word ptr 0x212[SI] 
213E    72 04                     JB          L$281 
2140                          L$280:
2140    B0 01                     MOV         AL,0x01 
2142    EB 02                     JMP         L$282 
2144                          L$281:
2144    30 C0                     XOR         AL,AL 
2146                          L$282:
2146    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2149    88 84 16 02               MOV         byte ptr 0x216[SI],AL 
214D    89 C8                     MOV         AX,CX 
214F    E9 98 00                  JMP         L$291 
2152                          L$283:
2152    89 F0                     MOV         AX,SI 
2154    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
2157                          L$284:
2157    0E                        PUSH        CS 
2158    E8 00 00                  CALL        void far LoadTask::Stop() 
215B    E9 8A 00                  JMP         L$290 
215E                          L$285:
215E    8B 85 8E 06               MOV         AX,word ptr 0x68e[DI] 
2162    8B 95 90 06               MOV         DX,word ptr 0x690[DI] 
2166    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2169    89 84 0E 02               MOV         word ptr 0x20e[SI],AX 
216D    89 94 10 02               MOV         word ptr 0x210[SI],DX 
2171    C5 9C 02 02               LDS         BX,dword ptr 0x202[SI] 
2175    8B 87 8A 06               MOV         AX,word ptr 0x68a[BX] 
2179    8B 97 8C 06               MOV         DX,word ptr 0x68c[BX] 
217D    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2180    89 84 12 02               MOV         word ptr 0x212[SI],AX 
2184    89 94 14 02               MOV         word ptr 0x214[SI],DX 
2188    C6 84 16 02 01            MOV         byte ptr 0x216[SI],0x01 
218D    8B 84 0A 02               MOV         AX,word ptr 0x20a[SI] 
2191    8B 94 0C 02               MOV         DX,word ptr 0x20c[SI] 
2195    85 D2                     TEST        DX,DX 
2197    75 4F                     JNE         L$290 
2199    85 C0                     TEST        AX,AX 
219B    75 4B                     JNE         L$290 
219D                          L$286:
219D    89 F0                     MOV         AX,SI 
219F    8C DA                     MOV         DX,DS 
21A1    EB B4                     JMP         L$284 
21A3                          L$287:
21A3    8B 85 8E 06               MOV         AX,word ptr 0x68e[DI] 
21A7    8B 95 90 06               MOV         DX,word ptr 0x690[DI] 
21AB    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
21AE    89 84 0E 02               MOV         word ptr 0x20e[SI],AX 
21B2    89 94 10 02               MOV         word ptr 0x210[SI],DX 
21B6    C5 9C 02 02               LDS         BX,dword ptr 0x202[SI] 
21BA    8B 97 8A 06               MOV         DX,word ptr 0x68a[BX] 
21BE    8B 87 8C 06               MOV         AX,word ptr 0x68c[BX] 
21C2    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
21C5    89 94 12 02               MOV         word ptr 0x212[SI],DX 
21C9    89 84 14 02               MOV         word ptr 0x214[SI],AX 
21CD    8B 94 0A 02               MOV         DX,word ptr 0x20a[SI] 
21D1    8B 84 0C 02               MOV         AX,word ptr 0x20c[SI] 
21D5    85 C0                     TEST        AX,AX 
21D7    75 04                     JNE         L$288 
21D9    85 D2                     TEST        DX,DX 
21DB    74 C0                     JE          L$286 
21DD                          L$288:
21DD    C6 84 16 02 01            MOV         byte ptr 0x216[SI],0x01 
21E2    EB 04                     JMP         L$290 
21E4                          L$289:
21E4    84 DB                     TEST        BL,BL 
21E6    74 BB                     JE          L$287 
21E8                          L$290:
21E8    31 C0                     XOR         AX,AX 
21EA                          L$291:
21EA    89 EC                     MOV         SP,BP 
21EC    5D                        POP         BP 
21ED    5F                        POP         DI 
21EE    5E                        POP         SI 
21EF    CA 02 00                  RETF        0x0002 

Routine Size: 462 bytes,    Routine Base: App_TEXT + 2024

21F2                          char const far * far LoadTask::GetContentType():
21F2    53                        PUSH        BX 
21F3    51                        PUSH        CX 
21F4    56                        PUSH        SI 
21F5    57                        PUSH        DI 
21F6    89 C3                     MOV         BX,AX 
21F8    89 D7                     MOV         DI,DX 
21FA    8E DA                     MOV         DS,DX 
21FC    80 BF 00 02 01            CMP         byte ptr 0x200[BX],0x01 
2201    75 0E                     JNE         L$292 
2203    8B 87 02 02               MOV         AX,word ptr 0x202[BX] 
2207    8B 97 04 02               MOV         DX,word ptr 0x204[BX] 
220B    05 5E 04                  ADD         AX,0x045e 
220E    E9 92 E4                  JMP         L$47 
2211                          L$292:
2211    9A 00 00 00 00            CALL        strlen_ 
2216    89 DE                     MOV         SI,BX 
2218    01 C6                     ADD         SI,AX 
221A    8E DF                     MOV         DS,DI 
221C                          L$293:
221C    39 DE                     CMP         SI,BX 
221E    76 63                     JBE         L$297 
2220    4E                        DEC         SI 
2221    80 3C 2E                  CMP         byte ptr [SI],0x2e 
2224    75 F6                     JNE         L$293 
2226    46                        INC         SI 
2227    BB 06 0B                  MOV         BX,offset L$553 
222A    B9 00 00                  MOV         CX,App_DATA2 
222D    89 F0                     MOV         AX,SI 
222F    89 FA                     MOV         DX,DI 
2231    9A 00 00 00 00            CALL        stricmp_ 
2236    85 C0                     TEST        AX,AX 
2238    75 06                     JNE         L$294 
223A    B8 0A 0B                  MOV         AX,offset L$554 
223D    E9 78 00                  JMP         L$302 
2240                          L$294:
2240    BB 14 0B                  MOV         BX,offset L$555 
2243    B9 00 00                  MOV         CX,App_DATA2 
2246    89 F0                     MOV         AX,SI 
2248    89 FA                     MOV         DX,DI 
224A    9A 00 00 00 00            CALL        stricmp_ 
224F    85 C0                     TEST        AX,AX 
2251    75 05                     JNE         L$295 
2253    B8 18 0B                  MOV         AX,offset L$556 
2256    EB 60                     JMP         L$302 
2258                          L$295:
2258    BB 22 0B                  MOV         BX,offset L$557 
225B    B9 00 00                  MOV         CX,App_DATA2 
225E    89 F0                     MOV         AX,SI 
2260    89 FA                     MOV         DX,DI 
2262    9A 00 00 00 00            CALL        stricmp_ 
2267    85 C0                     TEST        AX,AX 
2269    74 13                     JE          L$296 
226B    BB 27 0B                  MOV         BX,offset L$558 
226E    B9 00 00                  MOV         CX,App_DATA2 
2271    89 F0                     MOV         AX,SI 
2273    89 FA                     MOV         DX,DI 
2275    9A 00 00 00 00            CALL        stricmp_ 
227A    85 C0                     TEST        AX,AX 
227C    75 07                     JNE         L$298 
227E                          L$296:
227E    B8 2B 0B                  MOV         AX,offset L$559 
2281    EB 35                     JMP         L$302 
2283                          L$297:
2283    EB 30                     JMP         L$301 
2285                          L$298:
2285    BB 36 0B                  MOV         BX,offset L$560 
2288    B9 00 00                  MOV         CX,App_DATA2 
228B    89 F0                     MOV         AX,SI 
228D    89 FA                     MOV         DX,DI 
228F    9A 00 00 00 00            CALL        stricmp_ 
2294    85 C0                     TEST        AX,AX 
2296    74 13                     JE          L$299 
2298    BB 3A 0B                  MOV         BX,offset L$561 
229B    B9 00 00                  MOV         CX,App_DATA2 
229E    89 F0                     MOV         AX,SI 
22A0    89 FA                     MOV         DX,DI 
22A2    9A 00 00 00 00            CALL        stricmp_ 
22A7    85 C0                     TEST        AX,AX 
22A9    75 05                     JNE         L$300 
22AB                          L$299:
22AB    B8 3F 0B                  MOV         AX,offset L$562 
22AE    EB 08                     JMP         L$302 
22B0                          L$300:
22B0    B8 49 0B                  MOV         AX,offset L$563 
22B3    EB 03                     JMP         L$302 
22B5                          L$301:
22B5    B8 54 0B                  MOV         AX,offset L$564 
22B8                          L$302:
22B8    BA 00 00                  MOV         DX,App_DATA2 
22BB    E9 E5 E3                  JMP         L$47 

Routine Size: 204 bytes,    Routine Base: App_TEXT + 21F2

22BE                          long far LoadTask::GetContentSize():
22BE    53                        PUSH        BX 
22BF    56                        PUSH        SI 
22C0    89 C3                     MOV         BX,AX 
22C2    8E DA                     MOV         DS,DX 
22C4    80 BF 00 02 01            CMP         byte ptr 0x200[BX],0x01 
22C9    75 1F                     JNE         L$304 
22CB    8B 87 02 02               MOV         AX,word ptr 0x202[BX] 
22CF    8B 97 04 02               MOV         DX,word ptr 0x204[BX] 
22D3    85 D2                     TEST        DX,DX 
22D5    75 04                     JNE         L$303 
22D7    85 C0                     TEST        AX,AX 
22D9    74 0F                     JE          L$304 
22DB                          L$303:
22DB    89 C6                     MOV         SI,AX 
22DD    8E DA                     MOV         DS,DX 
22DF    8B 84 8A 06               MOV         AX,word ptr 0x68a[SI] 
22E3    8B 94 8C 06               MOV         DX,word ptr 0x68c[SI] 
22E7    5E                        POP         SI 
22E8    5B                        POP         BX 
22E9    CB                        RETF        
22EA                          L$304:
22EA    8B 87 12 02               MOV         AX,word ptr 0x212[BX] 
22EE    8B 97 14 02               MOV         DX,word ptr 0x214[BX] 
22F2    5E                        POP         SI 
22F3    5B                        POP         BX 
22F4    CB                        RETF        

Routine Size: 55 bytes,    Routine Base: App_TEXT + 22BE

22F5                          long far LoadTask::GetBytesDownloaded():
22F5    53                        PUSH        BX 
22F6    56                        PUSH        SI 
22F7    89 C3                     MOV         BX,AX 
22F9    8E DA                     MOV         DS,DX 
22FB    80 BF 00 02 01            CMP         byte ptr 0x200[BX],0x01 
2300    75 1F                     JNE         L$306 
2302    8B 87 02 02               MOV         AX,word ptr 0x202[BX] 
2306    8B 97 04 02               MOV         DX,word ptr 0x204[BX] 
230A    85 D2                     TEST        DX,DX 
230C    75 04                     JNE         L$305 
230E    85 C0                     TEST        AX,AX 
2310    74 0F                     JE          L$306 
2312                          L$305:
2312    89 C6                     MOV         SI,AX 
2314    8E DA                     MOV         DS,DX 
2316    8B 84 8E 06               MOV         AX,word ptr 0x68e[SI] 
231A    8B 94 90 06               MOV         DX,word ptr 0x690[SI] 
231E    5E                        POP         SI 
231F    5B                        POP         BX 
2320    CB                        RETF        
2321                          L$306:
2321    8B 87 0E 02               MOV         AX,word ptr 0x20e[BX] 
2325    8B 97 10 02               MOV         DX,word ptr 0x210[BX] 
2329    5E                        POP         SI 
232A    5B                        POP         BX 
232B    CB                        RETF        

Routine Size: 55 bytes,    Routine Base: App_TEXT + 22F5

232C                          bool far LoadTask::IsDownloadComplete():
232C    53                        PUSH        BX 
232D    51                        PUSH        CX 
232E    56                        PUSH        SI 
232F    57                        PUSH        DI 
2330    89 C3                     MOV         BX,AX 
2332    8E DA                     MOV         DS,DX 
2334    80 BF 00 02 01            CMP         byte ptr 0x200[BX],0x01 
2339    75 50                     JNE         L$310 
233B    8B 97 02 02               MOV         DX,word ptr 0x202[BX] 
233F    8B 87 04 02               MOV         AX,word ptr 0x204[BX] 
2343    85 C0                     TEST        AX,AX 
2345    75 04                     JNE         L$307 
2347    85 D2                     TEST        DX,DX 
2349    74 40                     JE          L$310 
234B                          L$307:
234B    89 D6                     MOV         SI,DX 
234D    8E C0                     MOV         ES,AX 
234F    26 8B 8C 8A 06            MOV         CX,word ptr ES:0x68a[SI] 
2354    26 8B 84 8C 06            MOV         AX,word ptr ES:0x68c[SI] 
2359    26 8B BC 8E 06            MOV         DI,word ptr ES:0x68e[SI] 
235E    26 8B 94 90 06            MOV         DX,word ptr ES:0x690[SI] 
2363    80 BF 16 02 00            CMP         byte ptr 0x216[BX],0x00 
2368    75 2C                     JNE         L$312 
236A    26 8A 1C                  MOV         BL,byte ptr ES:[SI] 
236D    80 FB 03                  CMP         BL,0x03 
2370    74 24                     JE          L$312 
2372    85 C0                     TEST        AX,AX 
2374    7F 06                     JG          L$308 
2376    75 0E                     JNE         L$309 
2378    85 C9                     TEST        CX,CX 
237A    76 0A                     JBE         L$309 
237C                          L$308:
237C    39 C2                     CMP         DX,AX 
237E    7F 16                     JG          L$312 
2380    75 04                     JNE         L$309 
2382    39 CF                     CMP         DI,CX 
2384    73 10                     JAE         L$312 
2386                          L$309:
2386    30 C0                     XOR         AL,AL 
2388    E9 18 E3                  JMP         L$47 
238B                          L$310:
238B    8A 87 16 02               MOV         AL,byte ptr 0x216[BX] 
238F    84 C0                     TEST        AL,AL 
2391    75 03                     JNE         L$312 
2393                          L$311:
2393    E9 0D E3                  JMP         L$47 
2396                          L$312:
2396    B0 01                     MOV         AL,0x01 
2398    EB F9                     JMP         L$311 

Routine Size: 110 bytes,    Routine Base: App_TEXT + 232C

239A                          void far App::RequestNewPage( HTTPRequest::RequestType, char const far *, HTTPOptions far * ):
239A    51                        PUSH        CX 
239B    56                        PUSH        SI 
239C    57                        PUSH        DI 
239D    55                        PUSH        BP 
239E    89 E5                     MOV         BP,SP 
23A0    50                        PUSH        AX 
23A1    89 C6                     MOV         SI,AX 
23A3    89 56 FE                  MOV         word ptr -0x2[BP],DX 
23A6    8B 7E 0C                  MOV         DI,word ptr 0xc[BP] 
23A9    8B 46 0E                  MOV         AX,word ptr 0xe[BP] 
23AC    85 C0                     TEST        AX,AX 
23AE    75 07                     JNE         L$314 
23B0    85 FF                     TEST        DI,DI 
23B2    75 03                     JNE         L$314 
23B4                          L$313:
23B4    E9 9F F9                  JMP         L$232 
23B7                          L$314:
23B7    8E D8                     MOV         DS,AX 
23B9    80 3D 00                  CMP         byte ptr [DI],0x00 
23BC    74 F6                     JE          L$313 
23BE    89 F0                     MOV         AX,SI 
23C0    0E                        PUSH        CS 
23C1    E8 00 00                  CALL        void far App::StopLoad() 
23C4    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
23C7    C6 84 11 24 00            MOV         byte ptr 0x2411[SI],0x00 
23CC    FF 76 12                  PUSH        word ptr 0x12[BP] 
23CF    FF 76 10                  PUSH        word ptr 0x10[BP] 
23D2    FF 76 0E                  PUSH        word ptr 0xe[BP] 
23D5    57                        PUSH        DI 
23D6    88 D8                     MOV         AL,BL 
23D8    98                        CBW         
23D9    8D 94 E0 1F               LEA         DX,0x1fe0[SI] 
23DD    89 C3                     MOV         BX,AX 
23DF    89 D0                     MOV         AX,DX 
23E1    8C DA                     MOV         DX,DS 
23E3    0E                        PUSH        CS 
23E4    E8 00 00                  CALL        void far LoadTask::Load( HTTPRequest::RequestType, char const far *, HTTPOptions far * ) 
23E7    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
23EA    C6 84 10 24 01            MOV         byte ptr 0x2410[SI],0x01 
23EF    C7 84 14 24 00 00         MOV         word ptr 0x2414[SI],0x0000 
23F5    C7 84 16 24 00 00         MOV         word ptr 0x2416[SI],0x0000 
23FB    80 BC E0 21 01            CMP         byte ptr 0x21e0[SI],0x01 
2400    75 B2                     JNE         L$313 
2402    8B 94 E2 21               MOV         DX,word ptr 0x21e2[SI] 
2406    8B 84 E4 21               MOV         AX,word ptr 0x21e4[SI] 
240A    85 C0                     TEST        AX,AX 
240C    75 04                     JNE         L$315 
240E    85 D2                     TEST        DX,DX 
2410    74 A2                     JE          L$313 
2412                          L$315:
2412    31 C0                     XOR         AX,AX 
2414    50                        PUSH        AX 
2415    8D 84 22 1D               LEA         AX,0x1d22[SI] 
2419    BB 5E 0B                  MOV         BX,offset L$565 
241C    B9 00 00                  MOV         CX,App_DATA2 
241F    8C DA                     MOV         DX,DS 
2421    9A 00 00 00 00            CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
2426    EB 8C                     JMP         L$313 

Routine Size: 142 bytes,    Routine Base: App_TEXT + 239A

2428                          void far App::OpenURL( HTTPRequest::RequestType, char const far *, HTTPOptions far * ):
2428    51                        PUSH        CX 
2429    56                        PUSH        SI 
242A    57                        PUSH        DI 
242B    55                        PUSH        BP 
242C    89 E5                     MOV         BP,SP 
242E    89 C7                     MOV         DI,AX 
2430    89 D6                     MOV         SI,DX 
2432    88 D8                     MOV         AL,BL 
2434    FF 76 12                  PUSH        word ptr 0x12[BP] 
2437    FF 76 10                  PUSH        word ptr 0x10[BP] 
243A    FF 76 0E                  PUSH        word ptr 0xe[BP] 
243D    FF 76 0C                  PUSH        word ptr 0xc[BP] 
2440    98                        CBW         
2441    89 C3                     MOV         BX,AX 
2443    89 F8                     MOV         AX,DI 
2445    0E                        PUSH        CS 
2446    E8 00 00                  CALL        void far App::RequestNewPage( HTTPRequest::RequestType, char const far *, HTTPOptions far * ) 
2449    8B 5E 0C                  MOV         BX,word ptr 0xc[BP] 
244C    8B 4E 0E                  MOV         CX,word ptr 0xe[BP] 
244F    89 F8                     MOV         AX,DI 
2451    89 F2                     MOV         DX,SI 
2453    0E                        PUSH        CS 
2454    E8 00 00                  CALL        void far App::AddPageHistoryEntry( char const far * ) 
2457    E9 FE F8                  JMP         L$233 

Routine Size: 50 bytes,    Routine Base: App_TEXT + 2428

245A                          void far App::AddPageHistoryEntry( char const far * ):
245A    56                        PUSH        SI 
245B    57                        PUSH        DI 
245C    55                        PUSH        BP 
245D    89 E5                     MOV         BP,SP 
245F    83 EC 0A                  SUB         SP,0x000a 
2462    89 C6                     MOV         SI,AX 
2464    89 56 FE                  MOV         word ptr -0x2[BP],DX 
2467    89 DF                     MOV         DI,BX 
2469    89 4E FC                  MOV         word ptr -0x4[BP],CX 
246C    85 C9                     TEST        CX,CX 
246E    75 04                     JNE         L$316 
2470    85 DB                     TEST        BX,BX 
2472    74 68                     JE          L$318 
2474                          L$316:
2474    8E D9                     MOV         DS,CX 
2476    80 3D 00                  CMP         byte ptr [DI],0x00 
2479    74 61                     JE          L$318 
247B    89 D8                     MOV         AX,BX 
247D    89 CA                     MOV         DX,CX 
247F    9A 00 00 00 00            CALL        strlen_ 
2484    40                        INC         AX 
2485    89 46 F6                  MOV         word ptr -0xa[BP],AX 
2488    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
248B    C5 9C 1A 26               LDS         BX,dword ptr 0x261a[SI] 
248F    80 3F 00                  CMP         byte ptr [BX],0x00 
2492    74 11                     JE          L$317 
2494    89 D8                     MOV         AX,BX 
2496    8C DA                     MOV         DX,DS 
2498    9A 00 00 00 00            CALL        strlen_ 
249D    40                        INC         AX 
249E    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
24A1    01 84 1A 26               ADD         word ptr 0x261a[SI],AX 
24A5                          L$317:
24A5    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
24A8    8B 94 1A 26               MOV         DX,word ptr 0x261a[SI] 
24AC    03 56 F6                  ADD         DX,word ptr -0xa[BP] 
24AF    8D 84 19 26               LEA         AX,0x2619[SI] 
24B3    39 C2                     CMP         DX,AX 
24B5    76 51                     JBE         L$320 
24B7    8D 84 19 24               LEA         AX,0x2419[SI] 
24BB    89 46 FA                  MOV         word ptr -0x6[BP],AX 
24BE    8C DA                     MOV         DX,DS 
24C0    9A 00 00 00 00            CALL        strlen_ 
24C5    89 46 F8                  MOV         word ptr -0x8[BP],AX 
24C8    85 C0                     TEST        AX,AX 
24CA    75 13                     JNE         L$319 
24CC    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
24CF    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
24D2    89 84 1A 26               MOV         word ptr 0x261a[SI],AX 
24D6    8C 9C 1C 26               MOV         word ptr 0x261c[SI],DS 
24DA    EB 2C                     JMP         L$320 
24DC                          L$318:
24DC    E9 D1 0A                  JMP         L$393 
24DF                          L$319:
24DF    B8 00 02                  MOV         AX,0x0200 
24E2    2B 46 F8                  SUB         AX,word ptr -0x8[BP] 
24E5    48                        DEC         AX 
24E6    50                        PUSH        AX 
24E7    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
24EA    03 5E F8                  ADD         BX,word ptr -0x8[BP] 
24ED    43                        INC         BX 
24EE    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
24F1    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
24F4    89 CA                     MOV         DX,CX 
24F6    9A 00 00 00 00            CALL        memmove_ 
24FB    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
24FE    40                        INC         AX 
24FF    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2502    29 84 1A 26               SUB         word ptr 0x261a[SI],AX 
2506    EB 9D                     JMP         L$317 
2508                          L$320:
2508    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
250B    8B 84 1A 26               MOV         AX,word ptr 0x261a[SI] 
250F    8B 94 1C 26               MOV         DX,word ptr 0x261c[SI] 
2513    89 FB                     MOV         BX,DI 
2515    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
2518    9A 00 00 00 00            CALL        strcpy_ 
251D    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2520    8B 84 1A 26               MOV         AX,word ptr 0x261a[SI] 
2524    8B 94 1C 26               MOV         DX,word ptr 0x261c[SI] 
2528    03 46 F6                  ADD         AX,word ptr -0xa[BP] 
252B    8D 9C 19 24               LEA         BX,0x2419[SI] 
252F    89 C1                     MOV         CX,AX 
2531    29 D9                     SUB         CX,BX 
2533    BB 00 02                  MOV         BX,0x0200 
2536    29 CB                     SUB         BX,CX 
2538    89 D9                     MOV         CX,BX 
253A    31 DB                     XOR         BX,BX 
253C    9A 00 00 00 00            CALL        memset_ 
2541    EB 99                     JMP         L$318 

Routine Size: 233 bytes,    Routine Base: App_TEXT + 245A

2543                          void far App::DownloadURL( char const far * ):
2543    56                        PUSH        SI 
2544    57                        PUSH        DI 
2545    89 C6                     MOV         SI,AX 
2547    89 D7                     MOV         DI,DX 
2549    85 C9                     TEST        CX,CX 
254B    75 04                     JNE         L$321 
254D    85 DB                     TEST        BX,BX 
254F    74 07                     JE          L$322 
2551                          L$321:
2551    8E D9                     MOV         DS,CX 
2553    80 3F 00                  CMP         byte ptr [BX],0x00 
2556    75 17                     JNE         L$323 
2558                          L$322:
2558    31 C0                     XOR         AX,AX 
255A    50                        PUSH        AX 
255B    8D 84 22 1D               LEA         AX,0x1d22[SI] 
255F    BB 76 0B                  MOV         BX,offset L$566 
2562    B9 00 00                  MOV         CX,App_DATA2 
2565    89 FA                     MOV         DX,DI 
2567    9A 00 00 00 00            CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
256C    5F                        POP         DI 
256D    5E                        POP         SI 
256E    CB                        RETF        
256F                          L$323:
256F    31 C0                     XOR         AX,AX 
2571    50                        PUSH        AX 
2572    50                        PUSH        AX 
2573    51                        PUSH        CX 
2574    53                        PUSH        BX 
2575    31 DB                     XOR         BX,BX 
2577    89 F0                     MOV         AX,SI 
2579    0E                        PUSH        CS 
257A    E8 00 00                  CALL        void far App::RequestNewPage( HTTPRequest::RequestType, char const far *, HTTPOptions far * ) 
257D    8E DF                     MOV         DS,DI 
257F    C6 84 11 24 01            MOV         byte ptr 0x2411[SI],0x01 
2584    8D 84 E0 1F               LEA         AX,0x1fe0[SI] 
2588    89 FA                     MOV         DX,DI 
258A    0E                        PUSH        CS 
258B    E8 00 00                  CALL        char const far * far LoadTask::GetURL() 
258E    89 C3                     MOV         BX,AX 
2590    89 D1                     MOV         CX,DX 
2592    89 F0                     MOV         AX,SI 
2594    89 FA                     MOV         DX,DI 
2596    0E                        PUSH        CS 
2597    E8 00 00                  CALL        void far App::AddPageHistoryEntry( char const far * ) 
259A    5F                        POP         DI 
259B    5E                        POP         SI 
259C    CB                        RETF        

Routine Size: 90 bytes,    Routine Base: App_TEXT + 2543

259D                          void far App::StopLoad():
259D    53                        PUSH        BX 
259E    51                        PUSH        CX 
259F    56                        PUSH        SI 
25A0    89 C6                     MOV         SI,AX 
25A2    89 D1                     MOV         CX,DX 
25A4    31 DB                     XOR         BX,BX 
25A6    0E                        PUSH        CS 
25A7    E8 00 00                  CALL        void far App::SetBulkTransferActive( bool ) 
25AA    8E D9                     MOV         DS,CX 
25AC    C6 84 11 24 00            MOV         byte ptr 0x2411[SI],0x00 
25B1    8D 84 E0 1F               LEA         AX,0x1fe0[SI] 
25B5    89 CA                     MOV         DX,CX 
25B7    0E                        PUSH        CS 
25B8    E8 00 00                  CALL        void far LoadTask::Stop() 
25BB    8D 84 F8 21               LEA         AX,0x21f8[SI] 
25BF    89 CA                     MOV         DX,CX 
25C1    0E                        PUSH        CS 
25C2    E8 00 00                  CALL        void far LoadTask::Stop() 
25C5    E9 DC E0                  JMP         L$48 

Routine Size: 43 bytes,    Routine Base: App_TEXT + 259D

25C8                          void far App::FinishFileDownload():
25C8    53                        PUSH        BX 
25C9    51                        PUSH        CX 
25CA    56                        PUSH        SI 
25CB    57                        PUSH        DI 
25CC    55                        PUSH        BP 
25CD    89 E5                     MOV         BP,SP 
25CF    83 EC 68                  SUB         SP,0x0068 
25D2    89 C6                     MOV         SI,AX 
25D4    89 56 FE                  MOV         word ptr -0x2[BP],DX 
25D7    8E DA                     MOV         DS,DX 
25D9    8B 84 EA 21               MOV         AX,word ptr 0x21ea[SI] 
25DD    8B 94 EC 21               MOV         DX,word ptr 0x21ec[SI] 
25E1    85 D2                     TEST        DX,DX 
25E3    75 07                     JNE         L$324 
25E5    85 C0                     TEST        AX,AX 
25E7    75 03                     JNE         L$324 
25E9    E9 B4 E0                  JMP         L$45 
25EC                          L$324:
25EC    8D 84 E0 1F               LEA         AX,0x1fe0[SI] 
25F0    8C DA                     MOV         DX,DS 
25F2    0E                        PUSH        CS 
25F3    E8 00 00                  CALL        long far LoadTask::GetBytesDownloaded() 
25F6    89 46 F8                  MOV         word ptr -0x8[BP],AX 
25F9    89 56 FA                  MOV         word ptr -0x6[BP],DX 
25FC    9A 00 00 00 00            CALL        clock_ 
2601    89 C7                     MOV         DI,AX 
2603    89 D3                     MOV         BX,DX 
2605    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2608    8B 84 24 26               MOV         AX,word ptr 0x2624[SI] 
260C    0B 84 22 26               OR          AX,word ptr 0x2622[SI] 
2610    74 0A                     JE          L$325 
2612    8B 84 22 26               MOV         AX,word ptr 0x2622[SI] 
2616    8B 94 24 26               MOV         DX,word ptr 0x2624[SI] 
261A    EB 08                     JMP         L$326 
261C                          L$325:
261C    8B 84 1E 26               MOV         AX,word ptr 0x261e[SI] 
2620    8B 94 20 26               MOV         DX,word ptr 0x2620[SI] 
2624                          L$326:
2624    89 D1                     MOV         CX,DX 
2626    09 C1                     OR          CX,AX 
2628    74 0B                     JE          L$327 
262A    29 C7                     SUB         DI,AX 
262C    89 7E FC                  MOV         word ptr -0x4[BP],DI 
262F    89 DF                     MOV         DI,BX 
2631    19 D7                     SBB         DI,DX 
2633    EB 05                     JMP         L$328 
2635                          L$327:
2635    89 4E FC                  MOV         word ptr -0x4[BP],CX 
2638    31 FF                     XOR         DI,DI 
263A                          L$328:
263A    57                        PUSH        DI 
263B    FF 76 FC                  PUSH        word ptr -0x4[BP] 
263E    FF 76 FA                  PUSH        word ptr -0x6[BP] 
2641    FF 76 F8                  PUSH        word ptr -0x8[BP] 
2644    BB 60 00                  MOV         BX,0x0060 
2647    8C D2                     MOV         DX,SS 
2649    8D 46 98                  LEA         AX,-0x68[BP] 
264C    E8 00 00                  CALL        void far FormatDownloadResult( char far *, int, long, long unsigned ) 
264F    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
2653    D0 E8                     SHR         AL,0x01 
2655    D0 E8                     SHR         AL,0x01 
2657    24 01                     AND         AL,0x01 
2659    74 33                     JE          L$329 
265B    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
265E    89 FA                     MOV         DX,DI 
2660    BB E8 03                  MOV         BX,0x03e8 
2663    31 C9                     XOR         CX,CX 
2665    9A 00 00 00 00            CALL        __I4M 
266A    BB E8 03                  MOV         BX,0x03e8 
266D    31 C9                     XOR         CX,CX 
266F    9A 00 00 00 00            CALL        __I4D 
2674    52                        PUSH        DX 
2675    50                        PUSH        AX 
2676    57                        PUSH        DI 
2677    FF 76 FC                  PUSH        word ptr -0x4[BP] 
267A    FF 76 FA                  PUSH        word ptr -0x6[BP] 
267D    FF 76 F8                  PUSH        word ptr -0x8[BP] 
2680    B8 00 00                  MOV         AX,App_DATA2 
2683    50                        PUSH        AX 
2684    B8 89 0B                  MOV         AX,offset L$567 
2687    50                        PUSH        AX 
2688    E8 00 00                  CALL        void far NetworkStatsLog( char const far *, ... ) 
268B    83 C4 10                  ADD         SP,0x0010 
268E                          L$329:
268E    31 DB                     XOR         BX,BX 
2690    89 F0                     MOV         AX,SI 
2692    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
2695    0E                        PUSH        CS 
2696    E8 00 00                  CALL        void far App::SetBulkTransferActive( bool ) 
2699    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
269C    8B 84 EA 21               MOV         AX,word ptr 0x21ea[SI] 
26A0    8B 94 EC 21               MOV         DX,word ptr 0x21ec[SI] 
26A4    C7 84 EA 21 00 00         MOV         word ptr 0x21ea[SI],0x0000 
26AA    C7 84 EC 21 00 00         MOV         word ptr 0x21ec[SI],0x0000 
26B0    9A 00 00 00 00            CALL        fclose_ 
26B5    8D 84 E0 1F               LEA         AX,0x1fe0[SI] 
26B9    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
26BC    0E                        PUSH        CS 
26BD    E8 00 00                  CALL        void far LoadTask::Stop() 
26C0    31 C0                     XOR         AX,AX 
26C2    50                        PUSH        AX 
26C3    8D 84 22 1D               LEA         AX,0x1d22[SI] 
26C7    8C D1                     MOV         CX,SS 
26C9    8D 5E 98                  LEA         BX,-0x68[BP] 
26CC    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
26CF    9A 00 00 00 00            CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
26D4    E9 C9 DF                  JMP         L$45 

Routine Size: 271 bytes,    Routine Base: App_TEXT + 25C8

26D7                          void far App::SetBulkTransferActive( bool ):
26D7    51                        PUSH        CX 
26D8    56                        PUSH        SI 
26D9    57                        PUSH        DI 
26DA    55                        PUSH        BP 
26DB    89 E5                     MOV         BP,SP 
26DD    50                        PUSH        AX 
26DE    89 C6                     MOV         SI,AX 
26E0    89 56 FE                  MOV         word ptr -0x2[BP],DX 
26E3    88 D9                     MOV         CL,BL 
26E5    8E DA                     MOV         DS,DX 
26E7    3A 9C 12 24               CMP         BL,byte ptr 0x2412[SI] 
26EB    74 08                     JE          L$330 
26ED    84 DB                     TEST        BL,BL 
26EF    74 07                     JE          L$331 
26F1    B0 01                     MOV         AL,0x01 
26F3    EB 05                     JMP         L$332 
26F5                          L$330:
26F5    E9 02 01                  JMP         L$339 
26F8                          L$331:
26F8    30 C0                     XOR         AL,AL 
26FA                          L$332:
26FA    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
26FD    88 84 12 24               MOV         byte ptr 0x2412[SI],AL 
2701    8D BC E0 1F               LEA         DI,0x1fe0[SI] 
2705    84 C9                     TEST        CL,CL 
2707    75 03                     JNE         L$333 
2709    E9 91 00                  JMP         L$334 
270C                          L$333:
270C    9A 00 00 00 00            CALL        clock_ 
2711    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2714    89 84 1E 26               MOV         word ptr 0x261e[SI],AX 
2718    89 94 20 26               MOV         word ptr 0x2620[SI],DX 
271C    C7 84 22 26 00 00         MOV         word ptr 0x2622[SI],0x0000 
2722    C7 84 24 26 00 00         MOV         word ptr 0x2624[SI],0x0000 
2728    8B 84 1E 26               MOV         AX,word ptr 0x261e[SI] 
272C    8B 94 20 26               MOV         DX,word ptr 0x2620[SI] 
2730    89 84 26 26               MOV         word ptr 0x2626[SI],AX 
2734    89 94 28 26               MOV         word ptr 0x2628[SI],DX 
2738    89 F8                     MOV         AX,DI 
273A    8C DA                     MOV         DX,DS 
273C    0E                        PUSH        CS 
273D    E8 00 00                  CALL        long far LoadTask::GetBytesDownloaded() 
2740    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2743    89 84 2A 26               MOV         word ptr 0x262a[SI],AX 
2747    89 94 2C 26               MOV         word ptr 0x262c[SI],DX 
274B    C7 84 2E 26 00 00         MOV         word ptr 0x262e[SI],0x0000 
2751    C7 84 30 26 00 00         MOV         word ptr 0x2630[SI],0x0000 
2757    C7 84 32 26 00 00         MOV         word ptr 0x2632[SI],0x0000 
275D    C7 84 34 26 00 00         MOV         word ptr 0x2634[SI],0x0000 
2763    C7 84 36 26 00 00         MOV         word ptr 0x2636[SI],0x0000 
2769    C7 84 38 26 00 00         MOV         word ptr 0x2638[SI],0x0000 
276F    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
2773    D0 E8                     SHR         AL,0x01 
2775    D0 E8                     SHR         AL,0x01 
2777    24 01                     AND         AL,0x01 
2779    74 52                     JE          L$335 
277B    36 FF 36 06 00            PUSH        word ptr SS:AppConfig far App::config+0x6 
2780    36 FF 36 04 00            PUSH        word ptr SS:AppConfig far App::config+0x4 
2785    FF B4 2C 26               PUSH        word ptr 0x262c[SI] 
2789    FF B4 2A 26               PUSH        word ptr 0x262a[SI] 
278D    B8 00 00                  MOV         AX,App_DATA2 
2790    50                        PUSH        AX 
2791    B8 AD 0B                  MOV         AX,offset L$568 
2794    50                        PUSH        AX 
2795    E8 00 00                  CALL        void far NetworkStatsLog( char const far *, ... ) 
2798    83 C4 0C                  ADD         SP,0x000c 
279B    EB 30                     JMP         L$335 
279D                          L$334:
279D    BB 01 00                  MOV         BX,0x0001 
27A0    89 F0                     MOV         AX,SI 
27A2    8C DA                     MOV         DX,DS 
27A4    0E                        PUSH        CS 
27A5    E8 00 00                  CALL        void far App::MaybeLogBulkTransferStats( bool ) 
27A8    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
27AC    D0 E8                     SHR         AL,0x01 
27AE    D0 E8                     SHR         AL,0x01 
27B0    24 01                     AND         AL,0x01 
27B2    74 19                     JE          L$335 
27B4    89 F8                     MOV         AX,DI 
27B6    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
27B9    0E                        PUSH        CS 
27BA    E8 00 00                  CALL        long far LoadTask::GetBytesDownloaded() 
27BD    52                        PUSH        DX 
27BE    50                        PUSH        AX 
27BF    B8 00 00                  MOV         AX,App_DATA2 
27C2    50                        PUSH        AX 
27C3    B8 CA 0B                  MOV         AX,offset L$569 
27C6    50                        PUSH        AX 
27C7    E8 00 00                  CALL        void far NetworkStatsLog( char const far *, ... ) 
27CA    83 C4 08                  ADD         SP,0x0008 
27CD                          L$335:
27CD    36 8B 1E 00 00            MOV         BX,word ptr SS:NetworkDriver far * far Platform::network 
27D2    36 A1 02 00               MOV         AX,word ptr SS:NetworkDriver far * far Platform::network+0x2 
27D6    85 C0                     TEST        AX,AX 
27D8    75 04                     JNE         L$336 
27DA    85 DB                     TEST        BX,BX 
27DC    74 1C                     JE          L$339 
27DE                          L$336:
27DE    8E D8                     MOV         DS,AX 
27E0    C5 37                     LDS         SI,dword ptr [BX] 
27E2    84 C9                     TEST        CL,CL 
27E4    74 04                     JE          L$337 
27E6    B3 01                     MOV         BL,0x01 
27E8    EB 02                     JMP         L$338 
27EA                          L$337:
27EA    30 DB                     XOR         BL,BL 
27EC                          L$338:
27EC    30 FF                     XOR         BH,BH 
27EE    36 A1 00 00               MOV         AX,word ptr SS:NetworkDriver far * far Platform::network 
27F2    36 8B 16 02 00            MOV         DX,word ptr SS:NetworkDriver far * far Platform::network+0x2 
27F7    FF 5C 10                  CALL        dword ptr 0x10[SI] 
27FA                          L$339:
27FA    89 EC                     MOV         SP,BP 
27FC    5D                        POP         BP 
27FD    5F                        POP         DI 
27FE    5E                        POP         SI 
27FF    59                        POP         CX 
2800    CB                        RETF        

Routine Size: 298 bytes,    Routine Base: App_TEXT + 26D7

2801                          void far App::PumpBulkTransfer():
2801    53                        PUSH        BX 
2802    51                        PUSH        CX 
2803    56                        PUSH        SI 
2804    57                        PUSH        DI 
2805    89 C3                     MOV         BX,AX 
2807    89 D1                     MOV         CX,DX 
2809    36 8B 36 00 00            MOV         SI,word ptr SS:NetworkDriver far * far Platform::network 
280E    36 8B 16 02 00            MOV         DX,word ptr SS:NetworkDriver far * far Platform::network+0x2 
2813    85 D2                     TEST        DX,DX 
2815    75 07                     JNE         L$341 
2817    85 F6                     TEST        SI,SI 
2819    75 03                     JNE         L$341 
281B                          L$340:
281B    E9 85 DE                  JMP         L$47 
281E                          L$341:
281E    8E DA                     MOV         DS,DX 
2820    C5 3C                     LDS         DI,dword ptr [SI] 
2822    89 F0                     MOV         AX,SI 
2824    FF 5D 08                  CALL        dword ptr 0x8[DI] 
2827    8E D9                     MOV         DS,CX 
2829    83 87 36 26 01            ADD         word ptr 0x2636[BX],0x0001 
282E    83 97 38 26 00            ADC         word ptr 0x2638[BX],0x0000 
2833    EB E6                     JMP         L$340 

Routine Size: 52 bytes,    Routine Base: App_TEXT + 2801

2835                          void far App::LogZeroReadNetStats( char const far *, LoadTask far &, long unsigned far &, bool ):
2835    56                        PUSH        SI 
2836    57                        PUSH        DI 
2837    55                        PUSH        BP 
2838    89 E5                     MOV         BP,SP 
283A    83 EC 0C                  SUB         SP,0x000c 
283D    89 C7                     MOV         DI,AX 
283F    89 56 F8                  MOV         word ptr -0x8[BP],DX 
2842    89 5E F6                  MOV         word ptr -0xa[BP],BX 
2845    89 4E FA                  MOV         word ptr -0x6[BP],CX 
2848    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
284B    8B 76 0E                  MOV         SI,word ptr 0xe[BP] 
284E    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
2852    D0 E8                     SHR         AL,0x01 
2854    D0 E8                     SHR         AL,0x01 
2856    24 01                     AND         AL,0x01 
2858    75 03                     JNE         L$343 
285A                          L$342:
285A    E9 C0 00                  JMP         L$349 
285D                          L$343:
285D    9A 00 00 00 00            CALL        clock_ 
2862    89 C1                     MOV         CX,AX 
2864    89 56 FC                  MOV         word ptr -0x4[BP],DX 
2867    8E 5E 10                  MOV         DS,word ptr 0x10[BP] 
286A    2B 04                     SUB         AX,word ptr [SI] 
286C    1B 54 02                  SBB         DX,word ptr 0x2[SI] 
286F    75 05                     JNE         L$344 
2871    3D F4 01                  CMP         AX,0x01f4 
2874    72 E4                     JB          L$342 
2876                          L$344:
2876    C7 46 FE D8 0B            MOV         word ptr -0x2[BP],offset L$570 
287B    B8 00 00                  MOV         AX,App_DATA2 
287E    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
2881    80 BF 00 02 01            CMP         byte ptr 0x200[BX],0x01 
2886    75 29                     JNE         L$346 
2888    8B 97 02 02               MOV         DX,word ptr 0x202[BX] 
288C    89 56 F4                  MOV         word ptr -0xc[BP],DX 
288F    8B 97 04 02               MOV         DX,word ptr 0x204[BX] 
2893    85 D2                     TEST        DX,DX 
2895    75 06                     JNE         L$345 
2897    83 7E F4 00               CMP         word ptr -0xc[BP],0x0000 
289B    74 14                     JE          L$346 
289D                          L$345:
289D    8B 87 02 02               MOV         AX,word ptr 0x202[BX] 
28A1    9A 00 00 00 00            CALL        char const far * far HTTPRequest::GetStatusString() 
28A6    89 46 F4                  MOV         word ptr -0xc[BP],AX 
28A9    89 D0                     MOV         AX,DX 
28AB    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
28AE    89 56 FE                  MOV         word ptr -0x2[BP],DX 
28B1                          L$346:
28B1    80 7E 12 00               CMP         byte ptr 0x12[BP],0x00 
28B5    74 34                     JE          L$347 
28B7    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
28BA    FF B5 16 24               PUSH        word ptr 0x2416[DI] 
28BE    FF B5 14 24               PUSH        word ptr 0x2414[DI] 
28C2    50                        PUSH        AX 
28C3    FF 76 FE                  PUSH        word ptr -0x2[BP] 
28C6    89 D8                     MOV         AX,BX 
28C8    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
28CB    0E                        PUSH        CS 
28CC    E8 00 00                  CALL        long far LoadTask::GetBytesDownloaded() 
28CF    52                        PUSH        DX 
28D0    50                        PUSH        AX 
28D1    FF 76 FC                  PUSH        word ptr -0x4[BP] 
28D4    51                        PUSH        CX 
28D5    FF 76 FA                  PUSH        word ptr -0x6[BP] 
28D8    FF 76 F6                  PUSH        word ptr -0xa[BP] 
28DB    B8 00 00                  MOV         AX,App_DATA2 
28DE    50                        PUSH        AX 
28DF    B8 DE 0B                  MOV         AX,offset L$571 
28E2    50                        PUSH        AX 
28E3    E8 00 00                  CALL        void far NetworkStatsLog( char const far *, ... ) 
28E6    83 C4 18                  ADD         SP,0x0018 
28E9    EB 27                     JMP         L$348 
28EB                          L$347:
28EB    50                        PUSH        AX 
28EC    FF 76 FE                  PUSH        word ptr -0x2[BP] 
28EF    89 D8                     MOV         AX,BX 
28F1    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
28F4    0E                        PUSH        CS 
28F5    E8 00 00                  CALL        long far LoadTask::GetBytesDownloaded() 
28F8    52                        PUSH        DX 
28F9    50                        PUSH        AX 
28FA    FF 76 FC                  PUSH        word ptr -0x4[BP] 
28FD    51                        PUSH        CX 
28FE    FF 76 FA                  PUSH        word ptr -0x6[BP] 
2901    FF 76 F6                  PUSH        word ptr -0xa[BP] 
2904    B8 00 00                  MOV         AX,App_DATA2 
2907    50                        PUSH        AX 
2908    B8 1A 0C                  MOV         AX,offset L$572 
290B    50                        PUSH        AX 
290C    E8 00 00                  CALL        void far NetworkStatsLog( char const far *, ... ) 
290F    83 C4 14                  ADD         SP,0x0014 
2912                          L$348:
2912    8E 5E 10                  MOV         DS,word ptr 0x10[BP] 
2915    89 0C                     MOV         word ptr [SI],CX 
2917    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
291A    89 44 02                  MOV         word ptr 0x2[SI],AX 
291D                          L$349:
291D    89 EC                     MOV         SP,BP 
291F    5D                        POP         BP 
2920    5F                        POP         DI 
2921    5E                        POP         SI 
2922    CA 0A 00                  RETF        0x000a 

Routine Size: 240 bytes,    Routine Base: App_TEXT + 2835

2925                          void far App::HandleEmptyRead( char const far *, LoadTask far &, long unsigned far &, bool ):
2925    56                        PUSH        SI 
2926    57                        PUSH        DI 
2927    55                        PUSH        BP 
2928    89 E5                     MOV         BP,SP 
292A    83 EC 06                  SUB         SP,0x0006 
292D    89 C6                     MOV         SI,AX 
292F    89 56 FE                  MOV         word ptr -0x2[BP],DX 
2932    89 5E FA                  MOV         word ptr -0x6[BP],BX 
2935    8B 7E 0A                  MOV         DI,word ptr 0xa[BP] 
2938    89 F8                     MOV         AX,DI 
293A    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
293D    0E                        PUSH        CS 
293E    E8 00 00                  CALL        bool far LoadTask::HasContent() 
2941    84 C0                     TEST        AL,AL 
2943    74 D8                     JE          L$349 
2945    89 F8                     MOV         AX,DI 
2947    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
294A    0E                        PUSH        CS 
294B    E8 00 00                  CALL        bool far LoadTask::IsDownloadComplete() 
294E    84 C0                     TEST        AL,AL 
2950    75 CB                     JNE         L$349 
2952    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
2955    8B 95 0A 02               MOV         DX,word ptr 0x20a[DI] 
2959    8B 9D 0C 02               MOV         BX,word ptr 0x20c[DI] 
295D    85 DB                     TEST        BX,BX 
295F    75 04                     JNE         L$350 
2961    85 D2                     TEST        DX,DX 
2963    74 0F                     JE          L$351 
2965                          L$350:
2965    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2968    83 84 32 26 01            ADD         word ptr 0x2632[SI],0x0001 
296D    83 94 34 26 00            ADC         word ptr 0x2634[SI],0x0000 
2972    EB A9                     JMP         L$349 
2974                          L$351:
2974    36 8B 1E 00 00            MOV         BX,word ptr SS:NetworkDriver far * far Platform::network 
2979    36 8B 16 02 00            MOV         DX,word ptr SS:NetworkDriver far * far Platform::network+0x2 
297E    85 D2                     TEST        DX,DX 
2980    75 04                     JNE         L$352 
2982    85 DB                     TEST        BX,BX 
2984    74 12                     JE          L$353 
2986                          L$352:
2986    8E DA                     MOV         DS,DX 
2988    8B 07                     MOV         AX,word ptr [BX] 
298A    89 46 FC                  MOV         word ptr -0x4[BP],AX 
298D    8E 5F 02                  MOV         DS,word ptr 0x2[BX] 
2990    89 D8                     MOV         AX,BX 
2992    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
2995    FF 5F 0C                  CALL        dword ptr 0xc[BX] 
2998                          L$353:
2998    80 7E 12 00               CMP         byte ptr 0x12[BP],0x00 
299C    74 04                     JE          L$354 
299E    B2 01                     MOV         DL,0x01 
29A0    EB 02                     JMP         L$355 
29A2                          L$354:
29A2    30 D2                     XOR         DL,DL 
29A4                          L$355:
29A4    30 F6                     XOR         DH,DH 
29A6    52                        PUSH        DX 
29A7    FF 76 10                  PUSH        word ptr 0x10[BP] 
29AA    FF 76 0E                  PUSH        word ptr 0xe[BP] 
29AD    FF 76 0C                  PUSH        word ptr 0xc[BP] 
29B0    57                        PUSH        DI 
29B1    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
29B4    89 F0                     MOV         AX,SI 
29B6    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
29B9    0E                        PUSH        CS 
29BA    E8 00 00                  CALL        void far App::LogZeroReadNetStats( char const far *, LoadTask far &, long unsigned far &, bool ) 
29BD    E9 5D FF                  JMP         L$349 

Routine Size: 155 bytes,    Routine Base: App_TEXT + 2925

29C0                          void far App::UpdateIdleNetwork():
29C0    53                        PUSH        BX 
29C1    51                        PUSH        CX 
29C2    56                        PUSH        SI 
29C3    55                        PUSH        BP 
29C4    31 ED                     XOR         BP,BP 
29C6    89 C3                     MOV         BX,AX 
29C8    89 D1                     MOV         CX,DX 
29CA    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
29CE    24 01                     AND         AL,0x01 
29D0    74 03                     JE          L$357 
29D2                          L$356:
29D2    E9 84 00                  JMP         L$362 
29D5                          L$357:
29D5    8B 96 00 00               MOV         DX,word ptr NetworkDriver far * far Platform::network[BP] 
29D9    36 A1 02 00               MOV         AX,word ptr SS:NetworkDriver far * far Platform::network+0x2 
29DD    85 C0                     TEST        AX,AX 
29DF    75 04                     JNE         L$358 
29E1    85 D2                     TEST        DX,DX 
29E3    74 ED                     JE          L$356 
29E5                          L$358:
29E5    8D 87 E0 1F               LEA         AX,0x1fe0[BX] 
29E9    89 CA                     MOV         DX,CX 
29EB    0E                        PUSH        CS 
29EC    E8 00 00                  CALL        bool far LoadTask::NeedsNetworkIdle() 
29EF    84 C0                     TEST        AL,AL 
29F1    75 0E                     JNE         L$359 
29F3    8D 87 F8 21               LEA         AX,0x21f8[BX] 
29F7    89 CA                     MOV         DX,CX 
29F9    0E                        PUSH        CS 
29FA    E8 00 00                  CALL        bool far LoadTask::NeedsNetworkIdle() 
29FD    84 C0                     TEST        AL,AL 
29FF    74 0F                     JE          L$360 
2A01                          L$359:
2A01    8E D9                     MOV         DS,CX 
2A03    8D B7 E4 02               LEA         SI,0x2e4[BX] 
2A07    8B 44 02                  MOV         AX,word ptr 0x2[SI] 
2A0A    2B 04                     SUB         AX,word ptr [SI] 
2A0C    85 C0                     TEST        AX,AX 
2A0E    7E 3B                     JLE         L$361 
2A10                          L$360:
2A10    8D 87 E0 1F               LEA         AX,0x1fe0[BX] 
2A14    89 CA                     MOV         DX,CX 
2A16    0E                        PUSH        CS 
2A17    E8 00 00                  CALL        bool far LoadTask::IsBusy() 
2A1A    84 C0                     TEST        AL,AL 
2A1C    75 3B                     JNE         L$362 
2A1E    8D 87 F8 21               LEA         AX,0x21f8[BX] 
2A22    89 CA                     MOV         DX,CX 
2A24    0E                        PUSH        CS 
2A25    E8 00 00                  CALL        bool far LoadTask::IsBusy() 
2A28    84 C0                     TEST        AL,AL 
2A2A    75 2D                     JNE         L$362 
2A2C    8E D9                     MOV         DS,CX 
2A2E    8D B7 F0 12               LEA         SI,0x12f0[BX] 
2A32    80 7C 04 05               CMP         byte ptr 0x4[SI],0x05 
2A36    75 21                     JNE         L$362 
2A38    80 7F 40 00               CMP         byte ptr 0x40[BX],0x00 
2A3C    74 1B                     JE          L$362 
2A3E    81 C3 E4 02               ADD         BX,0x02e4 
2A42    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
2A45    2B 07                     SUB         AX,word ptr [BX] 
2A47    85 C0                     TEST        AX,AX 
2A49    7F 0E                     JG          L$362 
2A4B                          L$361:
2A4B    C5 9E 00 00               LDS         BX,dword ptr NetworkDriver far * far Platform::network[BP] 
2A4F    C4 37                     LES         SI,dword ptr [BX] 
2A51    89 D8                     MOV         AX,BX 
2A53    8C DA                     MOV         DX,DS 
2A55    26 FF 5C 0C               CALL        dword ptr ES:0xc[SI] 
2A59                          L$362:
2A59    5D                        POP         BP 
2A5A    E9 47 DC                  JMP         L$48 

Routine Size: 157 bytes,    Routine Base: App_TEXT + 29C0

2A5D                          void far App::MaybeLogBulkTransferStats( bool ):
2A5D    51                        PUSH        CX 
2A5E    56                        PUSH        SI 
2A5F    57                        PUSH        DI 
2A60    55                        PUSH        BP 
2A61    89 E5                     MOV         BP,SP 
2A63    83 EC 18                  SUB         SP,0x0018 
2A66    89 C6                     MOV         SI,AX 
2A68    89 56 FE                  MOV         word ptr -0x2[BP],DX 
2A6B    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
2A6F    D0 E8                     SHR         AL,0x01 
2A71    D0 E8                     SHR         AL,0x01 
2A73    24 01                     AND         AL,0x01 
2A75    75 03                     JNE         L$364 
2A77                          L$363:
2A77    E9 80 FD                  JMP         L$339 
2A7A                          L$364:
2A7A    9A 00 00 00 00            CALL        clock_ 
2A7F    89 46 F6                  MOV         word ptr -0xa[BP],AX 
2A82    89 56 F8                  MOV         word ptr -0x8[BP],DX 
2A85    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2A88    2B 84 26 26               SUB         AX,word ptr 0x2626[SI] 
2A8C    89 46 FA                  MOV         word ptr -0x6[BP],AX 
2A8F    1B 94 28 26               SBB         DX,word ptr 0x2628[SI] 
2A93    89 56 FC                  MOV         word ptr -0x4[BP],DX 
2A96    84 DB                     TEST        BL,BL 
2A98    75 09                     JNE         L$365 
2A9A    85 D2                     TEST        DX,DX 
2A9C    75 05                     JNE         L$365 
2A9E    3D F4 01                  CMP         AX,0x01f4 
2AA1    72 D4                     JB          L$363 
2AA3                          L$365:
2AA3    8D 84 E0 1F               LEA         AX,0x1fe0[SI] 
2AA7    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
2AAA    0E                        PUSH        CS 
2AAB    E8 00 00                  CALL        long far LoadTask::GetBytesDownloaded() 
2AAE    89 46 EE                  MOV         word ptr -0x12[BP],AX 
2AB1    89 D7                     MOV         DI,DX 
2AB3    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2AB6    2B 84 2A 26               SUB         AX,word ptr 0x262a[SI] 
2ABA    89 46 EA                  MOV         word ptr -0x16[BP],AX 
2ABD    89 D0                     MOV         AX,DX 
2ABF    1B 84 2C 26               SBB         AX,word ptr 0x262c[SI] 
2AC3    89 46 EC                  MOV         word ptr -0x14[BP],AX 
2AC6    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
2AC9    2B 84 1E 26               SUB         AX,word ptr 0x261e[SI] 
2ACD    89 46 F0                  MOV         word ptr -0x10[BP],AX 
2AD0    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
2AD3    1B 84 20 26               SBB         AX,word ptr 0x2620[SI] 
2AD7    89 46 F2                  MOV         word ptr -0xe[BP],AX 
2ADA    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
2ADD    8B 56 F2                  MOV         DX,word ptr -0xe[BP] 
2AE0    BB E8 03                  MOV         BX,0x03e8 
2AE3    31 C9                     XOR         CX,CX 
2AE5    9A 00 00 00 00            CALL        __I4M 
2AEA    BB E8 03                  MOV         BX,0x03e8 
2AED    31 C9                     XOR         CX,CX 
2AEF    9A 00 00 00 00            CALL        __I4D 
2AF4    89 46 F4                  MOV         word ptr -0xc[BP],AX 
2AF7    89 56 E8                  MOV         word ptr -0x18[BP],DX 
2AFA    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
2AFD    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
2B00    BB E8 03                  MOV         BX,0x03e8 
2B03    31 C9                     XOR         CX,CX 
2B05    9A 00 00 00 00            CALL        __I4M 
2B0A    BB E8 03                  MOV         BX,0x03e8 
2B0D    31 C9                     XOR         CX,CX 
2B0F    9A 00 00 00 00            CALL        __I4D 
2B14    36 FF 36 06 00            PUSH        word ptr SS:AppConfig far App::config+0x6 
2B19    36 FF 36 04 00            PUSH        word ptr SS:AppConfig far App::config+0x4 
2B1E    FF B4 38 26               PUSH        word ptr 0x2638[SI] 
2B22    FF B4 36 26               PUSH        word ptr 0x2636[SI] 
2B26    FF B4 34 26               PUSH        word ptr 0x2634[SI] 
2B2A    FF B4 32 26               PUSH        word ptr 0x2632[SI] 
2B2E    FF B4 30 26               PUSH        word ptr 0x2630[SI] 
2B32    FF B4 2E 26               PUSH        word ptr 0x262e[SI] 
2B36    FF 76 EC                  PUSH        word ptr -0x14[BP] 
2B39    FF 76 EA                  PUSH        word ptr -0x16[BP] 
2B3C    57                        PUSH        DI 
2B3D    FF 76 EE                  PUSH        word ptr -0x12[BP] 
2B40    52                        PUSH        DX 
2B41    50                        PUSH        AX 
2B42    FF 76 FC                  PUSH        word ptr -0x4[BP] 
2B45    FF 76 FA                  PUSH        word ptr -0x6[BP] 
2B48    FF 76 E8                  PUSH        word ptr -0x18[BP] 
2B4B    FF 76 F4                  PUSH        word ptr -0xc[BP] 
2B4E    FF 76 F2                  PUSH        word ptr -0xe[BP] 
2B51    FF 76 F0                  PUSH        word ptr -0x10[BP] 
2B54    B8 00 00                  MOV         AX,App_DATA2 
2B57    50                        PUSH        AX 
2B58    B8 4C 0C                  MOV         AX,offset L$573 
2B5B    50                        PUSH        AX 
2B5C    E8 00 00                  CALL        void far NetworkStatsLog( char const far *, ... ) 
2B5F    83 C4 2C                  ADD         SP,0x002c 
2B62    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
2B65    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2B68    89 84 26 26               MOV         word ptr 0x2626[SI],AX 
2B6C    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
2B6F    89 84 28 26               MOV         word ptr 0x2628[SI],AX 
2B73    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
2B76    89 84 2A 26               MOV         word ptr 0x262a[SI],AX 
2B7A    89 BC 2C 26               MOV         word ptr 0x262c[SI],DI 
2B7E    C7 84 2E 26 00 00         MOV         word ptr 0x262e[SI],0x0000 
2B84    C7 84 30 26 00 00         MOV         word ptr 0x2630[SI],0x0000 
2B8A    C7 84 32 26 00 00         MOV         word ptr 0x2632[SI],0x0000 
2B90    C7 84 34 26 00 00         MOV         word ptr 0x2634[SI],0x0000 
2B96    C7 84 36 26 00 00         MOV         word ptr 0x2636[SI],0x0000 
2B9C    C7 84 38 26 00 00         MOV         word ptr 0x2638[SI],0x0000 
2BA2    E9 55 FC                  JMP         L$339 

Routine Size: 328 bytes,    Routine Base: App_TEXT + 2A5D

2BA5                          void far App::LogLoadTaskNetStats( char const far *, LoadTask far &, bool ):
2BA5    56                        PUSH        SI 
2BA6    57                        PUSH        DI 
2BA7    55                        PUSH        BP 
2BA8    89 E5                     MOV         BP,SP 
2BAA    83 EC 28                  SUB         SP,0x0028 
2BAD    89 C7                     MOV         DI,AX 
2BAF    89 56 FE                  MOV         word ptr -0x2[BP],DX 
2BB2    89 5E DE                  MOV         word ptr -0x22[BP],BX 
2BB5    89 4E E0                  MOV         word ptr -0x20[BP],CX 
2BB8    8B 76 0A                  MOV         SI,word ptr 0xa[BP] 
2BBB    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
2BBF    D0 E8                     SHR         AL,0x01 
2BC1    D0 E8                     SHR         AL,0x01 
2BC3    24 01                     AND         AL,0x01 
2BC5    75 03                     JNE         L$366 
2BC7    E9 48 02                  JMP         L$383 
2BCA                          L$366:
2BCA    89 56 E6                  MOV         word ptr -0x1a[BP],DX 
2BCD    89 FB                     MOV         BX,DI 
2BCF    81 C3 3A 26               ADD         BX,0x263a 
2BD3    89 5E EC                  MOV         word ptr -0x14[BP],BX 
2BD6    89 56 F2                  MOV         word ptr -0xe[BP],DX 
2BD9    89 FB                     MOV         BX,DI 
2BDB    81 C3 3E 26               ADD         BX,0x263e 
2BDF    89 5E F0                  MOV         word ptr -0x10[BP],BX 
2BE2    89 56 F8                  MOV         word ptr -0x8[BP],DX 
2BE5    89 FB                     MOV         BX,DI 
2BE7    81 C3 9E 26               ADD         BX,0x269e 
2BEB    89 5E F6                  MOV         word ptr -0xa[BP],BX 
2BEE    89 56 FA                  MOV         word ptr -0x6[BP],DX 
2BF1    89 FB                     MOV         BX,DI 
2BF3    81 C3 A6 26               ADD         BX,0x26a6 
2BF7    89 5E F4                  MOV         word ptr -0xc[BP],BX 
2BFA    8D 85 F8 21               LEA         AX,0x21f8[DI] 
2BFE    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
2C01    3B 56 FE                  CMP         DX,word ptr -0x2[BP] 
2C04    75 37                     JNE         L$367 
2C06    39 C6                     CMP         SI,AX 
2C08    75 33                     JNE         L$367 
2C0A    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
2C0D    89 46 E6                  MOV         word ptr -0x1a[BP],AX 
2C10    89 FB                     MOV         BX,DI 
2C12    81 C3 3C 26               ADD         BX,0x263c 
2C16    89 5E EC                  MOV         word ptr -0x14[BP],BX 
2C19    89 46 F2                  MOV         word ptr -0xe[BP],AX 
2C1C    89 FB                     MOV         BX,DI 
2C1E    81 C3 6E 26               ADD         BX,0x266e 
2C22    89 5E F0                  MOV         word ptr -0x10[BP],BX 
2C25    89 46 F8                  MOV         word ptr -0x8[BP],AX 
2C28    89 FB                     MOV         BX,DI 
2C2A    81 C3 A2 26               ADD         BX,0x26a2 
2C2E    89 5E F6                  MOV         word ptr -0xa[BP],BX 
2C31    89 46 FA                  MOV         word ptr -0x6[BP],AX 
2C34    89 FB                     MOV         BX,DI 
2C36    81 C3 AA 26               ADD         BX,0x26aa 
2C3A    89 5E F4                  MOV         word ptr -0xc[BP],BX 
2C3D                          L$367:
2C3D    C7 46 EE FF FF            MOV         word ptr -0x12[BP],0xffff 
2C42    C7 46 DC C2 0C            MOV         word ptr -0x24[BP],offset L$574 
2C47    C7 46 FC 00 00            MOV         word ptr -0x4[BP],App_DATA2 
2C4C    89 F0                     MOV         AX,SI 
2C4E    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
2C51    0E                        PUSH        CS 
2C52    E8 00 00                  CALL        char const far * far LoadTask::GetURL() 
2C55    89 46 DA                  MOV         word ptr -0x26[BP],AX 
2C58    89 56 D8                  MOV         word ptr -0x28[BP],DX 
2C5B    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
2C5E    80 BC 00 02 01            CMP         byte ptr 0x200[SI],0x01 
2C63    75 45                     JNE         L$370 
2C65    8B 94 02 02               MOV         DX,word ptr 0x202[SI] 
2C69    8B 84 04 02               MOV         AX,word ptr 0x204[SI] 
2C6D    85 C0                     TEST        AX,AX 
2C6F    75 04                     JNE         L$368 
2C71    85 D2                     TEST        DX,DX 
2C73    74 2E                     JE          L$369 
2C75                          L$368:
2C75    89 D3                     MOV         BX,DX 
2C77    8E D8                     MOV         DS,AX 
2C79    8A 07                     MOV         AL,byte ptr [BX] 
2C7B    98                        CBW         
2C7C    89 46 EE                  MOV         word ptr -0x12[BP],AX 
2C7F    89 D0                     MOV         AX,DX 
2C81    8C DA                     MOV         DX,DS 
2C83    9A 00 00 00 00            CALL        char const far * far HTTPRequest::GetStatusString() 
2C88    89 46 DC                  MOV         word ptr -0x24[BP],AX 
2C8B    89 56 FC                  MOV         word ptr -0x4[BP],DX 
2C8E    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
2C91    8B 84 02 02               MOV         AX,word ptr 0x202[SI] 
2C95    8B 94 04 02               MOV         DX,word ptr 0x204[SI] 
2C99    40                        INC         AX 
2C9A    40                        INC         AX 
2C9B    89 46 DA                  MOV         word ptr -0x26[BP],AX 
2C9E    89 56 D8                  MOV         word ptr -0x28[BP],DX 
2CA1    EB 21                     JMP         L$372 
2CA3                          L$369:
2CA3    C7 46 DC C8 0C            MOV         word ptr -0x24[BP],offset L$575 
2CA8    EB 15                     JMP         L$371 
2CAA                          L$370:
2CAA    8B 94 02 02               MOV         DX,word ptr 0x202[SI] 
2CAE    8B 84 04 02               MOV         AX,word ptr 0x204[SI] 
2CB2    85 C0                     TEST        AX,AX 
2CB4    75 0E                     JNE         L$372 
2CB6    85 D2                     TEST        DX,DX 
2CB8    75 0A                     JNE         L$372 
2CBA    C7 46 DC D3 0C            MOV         word ptr -0x24[BP],offset L$576 
2CBF                          L$371:
2CBF    C7 46 FC 00 00            MOV         word ptr -0x4[BP],App_DATA2 
2CC4                          L$372:
2CC4    89 F0                     MOV         AX,SI 
2CC6    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
2CC9    0E                        PUSH        CS 
2CCA    E8 00 00                  CALL        long far LoadTask::GetBytesDownloaded() 
2CCD    89 46 E2                  MOV         word ptr -0x1e[BP],AX 
2CD0    89 56 EA                  MOV         word ptr -0x16[BP],DX 
2CD3    9A 00 00 00 00            CALL        clock_ 
2CD8    89 46 E4                  MOV         word ptr -0x1c[BP],AX 
2CDB    89 56 E8                  MOV         word ptr -0x18[BP],DX 
2CDE    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
2CE1    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
2CE4    8B 5E EC                  MOV         BX,word ptr -0x14[BP] 
2CE7    3B 07                     CMP         AX,word ptr [BX] 
2CE9    75 15                     JNE         L$373 
2CEB    8B 5E F0                  MOV         BX,word ptr -0x10[BP] 
2CEE    8B 4E F2                  MOV         CX,word ptr -0xe[BP] 
2CF1    8B 46 DC                  MOV         AX,word ptr -0x24[BP] 
2CF4    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
2CF7    9A 00 00 00 00            CALL        strcmp_ 
2CFC    85 C0                     TEST        AX,AX 
2CFE    74 02                     JE          L$374 
2D00                          L$373:
2D00    B0 01                     MOV         AL,0x01 
2D02                          L$374:
2D02    88 C4                     MOV         AH,AL 
2D04    8B 56 EA                  MOV         DX,word ptr -0x16[BP] 
2D07    C5 5E F6                  LDS         BX,dword ptr -0xa[BP] 
2D0A    3B 57 02                  CMP         DX,word ptr 0x2[BX] 
2D0D    75 07                     JNE         L$375 
2D0F    8B 56 E2                  MOV         DX,word ptr -0x1e[BP] 
2D12    3B 17                     CMP         DX,word ptr [BX] 
2D14    74 04                     JE          L$376 
2D16                          L$375:
2D16    B0 01                     MOV         AL,0x01 
2D18    EB 02                     JMP         L$377 
2D1A                          L$376:
2D1A    30 C0                     XOR         AL,AL 
2D1C                          L$377:
2D1C    80 7E 0E 00               CMP         byte ptr 0xe[BP],0x00 
2D20    75 21                     JNE         L$378 
2D22    84 E4                     TEST        AH,AH 
2D24    75 1D                     JNE         L$378 
2D26    84 C0                     TEST        AL,AL 
2D28    74 2D                     JE          L$380 
2D2A    8B 56 E4                  MOV         DX,word ptr -0x1c[BP] 
2D2D    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
2D30    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
2D33    2B 17                     SUB         DX,word ptr [BX] 
2D35    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
2D38    1B 47 02                  SBB         AX,word ptr 0x2[BX] 
2D3B    75 06                     JNE         L$378 
2D3D    81 FA F4 01               CMP         DX,0x01f4 
2D41    72 14                     JB          L$380 
2D43                          L$378:
2D43    83 7E D8 00               CMP         word ptr -0x28[BP],0x0000 
2D47    75 06                     JNE         L$379 
2D49    83 7E DA 00               CMP         word ptr -0x26[BP],0x0000 
2D4D    74 0B                     JE          L$381 
2D4F                          L$379:
2D4F    8B 46 DA                  MOV         AX,word ptr -0x26[BP] 
2D52    8B 56 D8                  MOV         DX,word ptr -0x28[BP] 
2D55    EB 09                     JMP         L$382 
2D57                          L$380:
2D57    E9 B8 00                  JMP         L$383 
2D5A                          L$381:
2D5A    B8 D8 0C                  MOV         AX,offset L$577 
2D5D    BA 00 00                  MOV         DX,App_DATA2 
2D60                          L$382:
2D60    52                        PUSH        DX 
2D61    50                        PUSH        AX 
2D62    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2D65    FF B5 16 24               PUSH        word ptr 0x2416[DI] 
2D69    FF B5 14 24               PUSH        word ptr 0x2414[DI] 
2D6D    8A 9D 10 24               MOV         BL,byte ptr 0x2410[DI] 
2D71    30 FF                     XOR         BH,BH 
2D73    53                        PUSH        BX 
2D74    89 F0                     MOV         AX,SI 
2D76    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
2D79    0E                        PUSH        CS 
2D7A    E8 00 00                  CALL        bool far LoadTask::IsDownloadComplete() 
2D7D    30 E4                     XOR         AH,AH 
2D7F    50                        PUSH        AX 
2D80    89 F0                     MOV         AX,SI 
2D82    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
2D85    0E                        PUSH        CS 
2D86    E8 00 00                  CALL        bool far LoadTask::IsBusy() 
2D89    88 C3                     MOV         BL,AL 
2D8B    53                        PUSH        BX 
2D8C    89 F0                     MOV         AX,SI 
2D8E    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
2D91    0E                        PUSH        CS 
2D92    E8 00 00                  CALL        bool far LoadTask::HasContent() 
2D95    30 E4                     XOR         AH,AH 
2D97    50                        PUSH        AX 
2D98    89 F0                     MOV         AX,SI 
2D9A    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
2D9D    0E                        PUSH        CS 
2D9E    E8 00 00                  CALL        long far LoadTask::GetContentSize() 
2DA1    52                        PUSH        DX 
2DA2    50                        PUSH        AX 
2DA3    FF 76 EA                  PUSH        word ptr -0x16[BP] 
2DA6    FF 76 E2                  PUSH        word ptr -0x1e[BP] 
2DA9    FF 76 FC                  PUSH        word ptr -0x4[BP] 
2DAC    FF 76 DC                  PUSH        word ptr -0x24[BP] 
2DAF    FF 76 EE                  PUSH        word ptr -0x12[BP] 
2DB2    FF 76 E8                  PUSH        word ptr -0x18[BP] 
2DB5    FF 76 E4                  PUSH        word ptr -0x1c[BP] 
2DB8    FF 76 E0                  PUSH        word ptr -0x20[BP] 
2DBB    FF 76 DE                  PUSH        word ptr -0x22[BP] 
2DBE    B8 00 00                  MOV         AX,App_DATA2 
2DC1    50                        PUSH        AX 
2DC2    B8 D9 0C                  MOV         AX,offset L$578 
2DC5    50                        PUSH        AX 
2DC6    E8 00 00                  CALL        void far NetworkStatsLog( char const far *, ... ) 
2DC9    83 C4 2A                  ADD         SP,0x002a 
2DCC    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
2DCF    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
2DD2    8B 5E EC                  MOV         BX,word ptr -0x14[BP] 
2DD5    89 07                     MOV         word ptr [BX],AX 
2DD7    B8 2F 00                  MOV         AX,0x002f 
2DDA    50                        PUSH        AX 
2DDB    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
2DDE    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
2DE1    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
2DE4    8B 56 F2                  MOV         DX,word ptr -0xe[BP] 
2DE7    9A 00 00 00 00            CALL        strncpy_ 
2DEC    C5 5E F0                  LDS         BX,dword ptr -0x10[BP] 
2DEF    C6 47 2F 00               MOV         byte ptr 0x2f[BX],0x00 
2DF3    8B 46 E2                  MOV         AX,word ptr -0x1e[BP] 
2DF6    C5 5E F6                  LDS         BX,dword ptr -0xa[BP] 
2DF9    89 07                     MOV         word ptr [BX],AX 
2DFB    8B 46 EA                  MOV         AX,word ptr -0x16[BP] 
2DFE    89 47 02                  MOV         word ptr 0x2[BX],AX 
2E01    8B 46 E4                  MOV         AX,word ptr -0x1c[BP] 
2E04    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
2E07    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
2E0A    89 07                     MOV         word ptr [BX],AX 
2E0C    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
2E0F    89 47 02                  MOV         word ptr 0x2[BX],AX 
2E12                          L$383:
2E12    89 EC                     MOV         SP,BP 
2E14    5D                        POP         BP 
2E15    5F                        POP         DI 
2E16    5E                        POP         SI 
2E17    CA 06 00                  RETF        0x0006 

Routine Size: 629 bytes,    Routine Base: App_TEXT + 2BA5

2E1A                          void far App::MaybeLogLoopNetStats( bool ):
2E1A    51                        PUSH        CX 
2E1B    56                        PUSH        SI 
2E1C    57                        PUSH        DI 
2E1D    55                        PUSH        BP 
2E1E    89 E5                     MOV         BP,SP 
2E20    50                        PUSH        AX 
2E21    89 C6                     MOV         SI,AX 
2E23    89 56 FE                  MOV         word ptr -0x2[BP],DX 
2E26    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
2E2A    D0 E8                     SHR         AL,0x01 
2E2C    D0 E8                     SHR         AL,0x01 
2E2E    24 01                     AND         AL,0x01 
2E30    75 03                     JNE         L$385 
2E32                          L$384:
2E32    E9 C5 F9                  JMP         L$339 
2E35                          L$385:
2E35    9A 00 00 00 00            CALL        clock_ 
2E3A    89 C7                     MOV         DI,AX 
2E3C    89 D1                     MOV         CX,DX 
2E3E    84 DB                     TEST        BL,BL 
2E40    75 12                     JNE         L$386 
2E42    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2E45    2B 84 AE 26               SUB         AX,word ptr 0x26ae[SI] 
2E49    1B 94 B0 26               SBB         DX,word ptr 0x26b0[SI] 
2E4D    75 05                     JNE         L$386 
2E4F    3D F4 01                  CMP         AX,0x01f4 
2E52    72 DE                     JB          L$384 
2E54                          L$386:
2E54    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2E57    89 BC AE 26               MOV         word ptr 0x26ae[SI],DI 
2E5B    89 8C B0 26               MOV         word ptr 0x26b0[SI],CX 
2E5F    8A 84 12 24               MOV         AL,byte ptr 0x2412[SI] 
2E63    30 E4                     XOR         AH,AH 
2E65    50                        PUSH        AX 
2E66    FF B4 16 24               PUSH        word ptr 0x2416[SI] 
2E6A    FF B4 14 24               PUSH        word ptr 0x2414[SI] 
2E6E    8D 9C E4 02               LEA         BX,0x2e4[SI] 
2E72    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
2E75    2B 17                     SUB         DX,word ptr [BX] 
2E77    85 D2                     TEST        DX,DX 
2E79    7E 04                     JLE         L$387 
2E7B    B0 01                     MOV         AL,0x01 
2E7D    EB 02                     JMP         L$388 
2E7F                          L$387:
2E7F    30 C0                     XOR         AL,AL 
2E81                          L$388:
2E81    30 E4                     XOR         AH,AH 
2E83    50                        PUSH        AX 
2E84    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2E87    8A 44 40                  MOV         AL,byte ptr 0x40[SI] 
2E8A    84 C0                     TEST        AL,AL 
2E8C    74 02                     JE          L$389 
2E8E    B0 01                     MOV         AL,0x01 
2E90                          L$389:
2E90    30 E4                     XOR         AH,AH 
2E92    50                        PUSH        AX 
2E93    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2E96    8D 9C F0 12               LEA         BX,0x12f0[SI] 
2E9A    80 7F 04 05               CMP         byte ptr 0x4[BX],0x05 
2E9E    75 04                     JNE         L$390 
2EA0    B0 01                     MOV         AL,0x01 
2EA2    EB 02                     JMP         L$391 
2EA4                          L$390:
2EA4    30 C0                     XOR         AL,AL 
2EA6                          L$391:
2EA6    30 E4                     XOR         AH,AH 
2EA8    50                        PUSH        AX 
2EA9    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2EAC    8A 84 10 24               MOV         AL,byte ptr 0x2410[SI] 
2EB0    50                        PUSH        AX 
2EB1    8D 9C F8 21               LEA         BX,0x21f8[SI] 
2EB5    89 D8                     MOV         AX,BX 
2EB7    8C DA                     MOV         DX,DS 
2EB9    0E                        PUSH        CS 
2EBA    E8 00 00                  CALL        bool far LoadTask::HasContent() 
2EBD    30 E4                     XOR         AH,AH 
2EBF    50                        PUSH        AX 
2EC0    89 D8                     MOV         AX,BX 
2EC2    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
2EC5    0E                        PUSH        CS 
2EC6    E8 00 00                  CALL        bool far LoadTask::IsBusy() 
2EC9    30 E4                     XOR         AH,AH 
2ECB    50                        PUSH        AX 
2ECC    8D 9C E0 1F               LEA         BX,0x1fe0[SI] 
2ED0    89 D8                     MOV         AX,BX 
2ED2    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
2ED5    0E                        PUSH        CS 
2ED6    E8 00 00                  CALL        bool far LoadTask::HasContent() 
2ED9    30 E4                     XOR         AH,AH 
2EDB    50                        PUSH        AX 
2EDC    89 D8                     MOV         AX,BX 
2EDE    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
2EE1    0E                        PUSH        CS 
2EE2    E8 00 00                  CALL        bool far LoadTask::IsBusy() 
2EE5    30 E4                     XOR         AH,AH 
2EE7    50                        PUSH        AX 
2EE8    51                        PUSH        CX 
2EE9    57                        PUSH        DI 
2EEA    B8 00 00                  MOV         AX,App_DATA2 
2EED    50                        PUSH        AX 
2EEE    B8 4C 0D                  MOV         AX,offset L$579 
2EF1    50                        PUSH        AX 
2EF2    E8 00 00                  CALL        void far NetworkStatsLog( char const far *, ... ) 
2EF5    83 C4 1E                  ADD         SP,0x001e 
2EF8    E9 FF F8                  JMP         L$339 

Routine Size: 225 bytes,    Routine Base: App_TEXT + 2E1A

2EFB                          void far App::ShowErrorPage( char const far * ):
2EFB    56                        PUSH        SI 
2EFC    57                        PUSH        DI 
2EFD    55                        PUSH        BP 
2EFE    89 E5                     MOV         BP,SP 
2F00    83 EC 06                  SUB         SP,0x0006 
2F03    89 C7                     MOV         DI,AX 
2F05    89 D6                     MOV         SI,DX 
2F07    89 5E FC                  MOV         word ptr -0x4[BP],BX 
2F0A    89 4E FE                  MOV         word ptr -0x2[BP],CX 
2F0D    0E                        PUSH        CS 
2F0E    E8 00 00                  CALL        void far App::StopLoad() 
2F11    89 F8                     MOV         AX,DI 
2F13    89 F2                     MOV         DX,SI 
2F15    0E                        PUSH        CS 
2F16    E8 00 00                  CALL        void far App::ResetPage() 
2F19    BB DF 0D                  MOV         BX,offset L$580 
2F1C    B9 00 00                  MOV         CX,App_DATA2 
2F1F    89 F8                     MOV         AX,DI 
2F21    89 F2                     MOV         DX,SI 
2F23    9A 00 00 00 00            CALL        void far Page::SetTitle( char const far * ) 
2F28    8D 85 E0 1F               LEA         AX,0x1fe0[DI] 
2F2C    89 F2                     MOV         DX,SI 
2F2E    0E                        PUSH        CS 
2F2F    E8 00 00                  CALL        char const far * far LoadTask::GetURL() 
2F32    89 FB                     MOV         BX,DI 
2F34    83 C3 42                  ADD         BX,0x0042 
2F37    89 5E FA                  MOV         word ptr -0x6[BP],BX 
2F3A    89 C3                     MOV         BX,AX 
2F3C    89 D1                     MOV         CX,DX 
2F3E    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
2F41    89 F2                     MOV         DX,SI 
2F43    9A 00 00 00 00            CALL        strcpy_ 
2F48    8D 85 22 1D               LEA         AX,0x1d22[DI] 
2F4C    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
2F4F    89 F1                     MOV         CX,SI 
2F51    89 F2                     MOV         DX,SI 
2F53    9A 00 00 00 00            CALL        void far AppInterface::UpdateAddressBar( URL const far & ) 
2F58    81 C7 F0 12               ADD         DI,0x12f0 
2F5C    BB E5 0D                  MOV         BX,offset L$581 
2F5F    B9 00 00                  MOV         CX,App_DATA2 
2F62    89 F8                     MOV         AX,DI 
2F64    89 F2                     MOV         DX,SI 
2F66    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
2F6B    BB EC 0D                  MOV         BX,offset L$582 
2F6E    B9 00 00                  MOV         CX,App_DATA2 
2F71    89 F8                     MOV         AX,DI 
2F73    89 F2                     MOV         DX,SI 
2F75    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
2F7A    BB 08 0E                  MOV         BX,offset L$583 
2F7D    B9 00 00                  MOV         CX,App_DATA2 
2F80    89 F8                     MOV         AX,DI 
2F82    89 F2                     MOV         DX,SI 
2F84    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
2F89    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
2F8C    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
2F8F    89 F8                     MOV         AX,DI 
2F91    89 F2                     MOV         DX,SI 
2F93    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
2F98    BB 0D 0E                  MOV         BX,offset L$584 
2F9B                          L$392:
2F9B    B9 00 00                  MOV         CX,App_DATA2 
2F9E    89 F8                     MOV         AX,DI 
2FA0    89 F2                     MOV         DX,SI 
2FA2    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
2FA7    89 F8                     MOV         AX,DI 
2FA9    89 F2                     MOV         DX,SI 
2FAB    9A 00 00 00 00            CALL        void far HTMLParser::Finish() 
2FB0                          L$393:
2FB0    89 EC                     MOV         SP,BP 
2FB2    5D                        POP         BP 
2FB3    5F                        POP         DI 
2FB4    5E                        POP         SI 
2FB5    CB                        RETF        

Routine Size: 187 bytes,    Routine Base: App_TEXT + 2EFB

2FB6                          void far App::ShowNoHTTPSPage():
2FB6    53                        PUSH        BX 
2FB7    51                        PUSH        CX 
2FB8    56                        PUSH        SI 
2FB9    57                        PUSH        DI 
2FBA    55                        PUSH        BP 
2FBB    89 E5                     MOV         BP,SP 
2FBD    83 EC 06                  SUB         SP,0x0006 
2FC0    89 C7                     MOV         DI,AX 
2FC2    89 D6                     MOV         SI,DX 
2FC4    0E                        PUSH        CS 
2FC5    E8 00 00                  CALL        void far App::ResetPage() 
2FC8    BB 15 0E                  MOV         BX,offset L$585 
2FCB    B9 00 00                  MOV         CX,App_DATA2 
2FCE    89 F8                     MOV         AX,DI 
2FD0    89 F2                     MOV         DX,SI 
2FD2    9A 00 00 00 00            CALL        void far Page::SetTitle( char const far * ) 
2FD7    89 F8                     MOV         AX,DI 
2FD9    05 E0 1F                  ADD         AX,0x1fe0 
2FDC    89 46 FE                  MOV         word ptr -0x2[BP],AX 
2FDF    89 F2                     MOV         DX,SI 
2FE1    0E                        PUSH        CS 
2FE2    E8 00 00                  CALL        char const far * far LoadTask::GetURL() 
2FE5    89 FB                     MOV         BX,DI 
2FE7    83 C3 42                  ADD         BX,0x0042 
2FEA    89 5E FC                  MOV         word ptr -0x4[BP],BX 
2FED    89 C3                     MOV         BX,AX 
2FEF    89 D1                     MOV         CX,DX 
2FF1    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
2FF4    89 F2                     MOV         DX,SI 
2FF6    9A 00 00 00 00            CALL        strcpy_ 
2FFB    8D 85 22 1D               LEA         AX,0x1d22[DI] 
2FFF    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
3002    89 F1                     MOV         CX,SI 
3004    89 F2                     MOV         DX,SI 
3006    9A 00 00 00 00            CALL        void far AppInterface::UpdateAddressBar( URL const far & ) 
300B    89 F8                     MOV         AX,DI 
300D    89 F2                     MOV         DX,SI 
300F    0E                        PUSH        CS 
3010    E8 00 00                  CALL        void far App::StopLoad() 
3013    36 8B 1E 00 00            MOV         BX,word ptr SS:char const far * far frogFindURL 
3018    36 8B 0E 02 00            MOV         CX,word ptr SS:char const far * far frogFindURL+0x2 
301D    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
3020    89 F2                     MOV         DX,SI 
3022    9A 00 00 00 00            CALL        strcpy_ 
3027    B8 E1 01                  MOV         AX,0x01e1 
302A    50                        PUSH        AX 
302B    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
302E    89 F2                     MOV         DX,SI 
3030    0E                        PUSH        CS 
3031    E8 00 00                  CALL        char const far * far LoadTask::GetURL() 
3034    89 FB                     MOV         BX,DI 
3036    83 C3 61                  ADD         BX,0x0061 
3039    89 5E FA                  MOV         word ptr -0x6[BP],BX 
303C    89 C3                     MOV         BX,AX 
303E    89 D1                     MOV         CX,DX 
3040    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
3043    89 F2                     MOV         DX,SI 
3045    9A 00 00 00 00            CALL        strncpy_ 
304A    81 C7 F0 12               ADD         DI,0x12f0 
304E    BB 27 0E                  MOV         BX,offset L$586 
3051    B9 00 00                  MOV         CX,App_DATA2 
3054    89 F8                     MOV         AX,DI 
3056    89 F2                     MOV         DX,SI 
3058    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
305D    BB 2E 0E                  MOV         BX,offset L$587 
3060    B9 00 00                  MOV         CX,App_DATA2 
3063    89 F8                     MOV         AX,DI 
3065    89 F2                     MOV         DX,SI 
3067    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
306C    BB 49 0E                  MOV         BX,offset L$588 
306F    B9 00 00                  MOV         CX,App_DATA2 
3072    89 F8                     MOV         AX,DI 
3074    89 F2                     MOV         DX,SI 
3076    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
307B    BB 4E 0E                  MOV         BX,offset L$589 
307E    B9 00 00                  MOV         CX,App_DATA2 
3081    89 F8                     MOV         AX,DI 
3083    89 F2                     MOV         DX,SI 
3085    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
308A    BB 7D 0E                  MOV         BX,offset L$590 
308D    B9 00 00                  MOV         CX,App_DATA2 
3090    89 F8                     MOV         AX,DI 
3092    89 F2                     MOV         DX,SI 
3094    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
3099    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
309C    89 F1                     MOV         CX,SI 
309E    89 F8                     MOV         AX,DI 
30A0    89 F2                     MOV         DX,SI 
30A2    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
30A7    BB 87 0E                  MOV         BX,offset L$591 
30AA    B9 00 00                  MOV         CX,App_DATA2 
30AD    89 F8                     MOV         AX,DI 
30AF    89 F2                     MOV         DX,SI 
30B1    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
30B6    BB AA 0E                  MOV         BX,offset L$592 
30B9    B9 00 00                  MOV         CX,App_DATA2 
30BC    89 F8                     MOV         AX,DI 
30BE    89 F2                     MOV         DX,SI 
30C0    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
30C5    89 F8                     MOV         AX,DI 
30C7    89 F2                     MOV         DX,SI 
30C9    9A 00 00 00 00            CALL        void far HTMLParser::Finish() 
30CE    E9 CF D5                  JMP         L$45 

Routine Size: 283 bytes,    Routine Base: App_TEXT + 2FB6

30D1                          void far App::PreviousPage():
30D1    53                        PUSH        BX 
30D2    56                        PUSH        SI 
30D3    89 C6                     MOV         SI,AX 
30D5    8E DA                     MOV         DS,DX 
30D7    05 19 24                  ADD         AX,0x2419 
30DA    3B 84 1A 26               CMP         AX,word ptr 0x261a[SI] 
30DE    73 2F                     JAE         L$396 
30E0    8D 84 19 24               LEA         AX,0x2419[SI] 
30E4                          L$394:
30E4    FF 8C 1A 26               DEC         word ptr 0x261a[SI] 
30E8    3B 84 1A 26               CMP         AX,word ptr 0x261a[SI] 
30EC    73 0B                     JAE         L$395 
30EE    C4 9C 1A 26               LES         BX,dword ptr 0x261a[SI] 
30F2    26 80 7F FF 00            CMP         byte ptr ES:-0x1[BX],0x00 
30F7    75 EB                     JNE         L$394 
30F9                          L$395:
30F9    31 C0                     XOR         AX,AX 
30FB    50                        PUSH        AX 
30FC    50                        PUSH        AX 
30FD    FF B4 1C 26               PUSH        word ptr 0x261c[SI] 
3101    FF B4 1A 26               PUSH        word ptr 0x261a[SI] 
3105    31 DB                     XOR         BX,BX 
3107    89 F0                     MOV         AX,SI 
3109    8C DA                     MOV         DX,DS 
310B    0E                        PUSH        CS 
310C    E8 00 00                  CALL        void far App::RequestNewPage( HTTPRequest::RequestType, char const far *, HTTPOptions far * ) 
310F                          L$396:
310F    5E                        POP         SI 
3110    5B                        POP         BX 
3111    CB                        RETF        

Routine Size: 65 bytes,    Routine Base: App_TEXT + 30D1

3112                          void far App::NextPage():
3112    53                        PUSH        BX 
3113    51                        PUSH        CX 
3114    56                        PUSH        SI 
3115    89 C6                     MOV         SI,AX 
3117    89 D1                     MOV         CX,DX 
3119    8E DA                     MOV         DS,DX 
311B    C5 9C 1A 26               LDS         BX,dword ptr 0x261a[SI] 
311F    80 3F 00                  CMP         byte ptr [BX],0x00 
3122    75 03                     JNE         L$398 
3124                          L$397:
3124    E9 7D D5                  JMP         L$48 
3127                          L$398:
3127    89 D8                     MOV         AX,BX 
3129    8C DA                     MOV         DX,DS 
312B    9A 00 00 00 00            CALL        strlen_ 
3130    8E D9                     MOV         DS,CX 
3132    C5 94 1A 26               LDS         DX,dword ptr 0x261a[SI] 
3136    89 C3                     MOV         BX,AX 
3138    01 D3                     ADD         BX,DX 
313A    1E                        PUSH        DS 
313B    07                        POP         ES 
313C    43                        INC         BX 
313D    8D 84 19 26               LEA         AX,0x2619[SI] 
3141    39 C3                     CMP         BX,AX 
3143    73 DF                     JAE         L$397 
3145    80 3F 00                  CMP         byte ptr [BX],0x00 
3148    74 DA                     JE          L$397 
314A    8E C1                     MOV         ES,CX 
314C    26 89 9C 1A 26            MOV         word ptr ES:0x261a[SI],BX 
3151    26 8C 9C 1C 26            MOV         word ptr ES:0x261c[SI],DS 
3156    31 C0                     XOR         AX,AX 
3158    50                        PUSH        AX 
3159    50                        PUSH        AX 
315A    8E D9                     MOV         DS,CX 
315C    FF B4 1C 26               PUSH        word ptr 0x261c[SI] 
3160    FF B4 1A 26               PUSH        word ptr 0x261a[SI] 
3164    31 DB                     XOR         BX,BX 
3166    89 F0                     MOV         AX,SI 
3168    89 CA                     MOV         DX,CX 
316A    0E                        PUSH        CS 
316B    E8 00 00                  CALL        void far App::RequestNewPage( HTTPRequest::RequestType, char const far *, HTTPOptions far * ) 
316E    EB B4                     JMP         L$397 

Routine Size: 94 bytes,    Routine Base: App_TEXT + 3112

3170                          void far App::ReloadPage():
3170    53                        PUSH        BX 
3171    56                        PUSH        SI 
3172    89 C6                     MOV         SI,AX 
3174    8E DA                     MOV         DS,DX 
3176    C4 9C 1A 26               LES         BX,dword ptr 0x261a[SI] 
317A    26 80 3F 00               CMP         byte ptr ES:[BX],0x00 
317E    74 0E                     JE          L$399 
3180    31 C0                     XOR         AX,AX 
3182    50                        PUSH        AX 
3183    50                        PUSH        AX 
3184    06                        PUSH        ES 
3185    53                        PUSH        BX 
3186    31 DB                     XOR         BX,BX 
3188    89 F0                     MOV         AX,SI 
318A    0E                        PUSH        CS 
318B    E8 00 00                  CALL        void far App::RequestNewPage( HTTPRequest::RequestType, char const far *, HTTPOptions far * ) 
318E                          L$399:
318E    5E                        POP         SI 
318F    5B                        POP         BX 
3190    CB                        RETF        

Routine Size: 33 bytes,    Routine Base: App_TEXT + 3170

3191                          void far App::LoadImageNodeContent( Node far * ):
3191    56                        PUSH        SI 
3192    57                        PUSH        DI 
3193    55                        PUSH        BP 
3194    89 E5                     MOV         BP,SP 
3196    83 EC 06                  SUB         SP,0x0006 
3199    89 C7                     MOV         DI,AX 
319B    89 56 FA                  MOV         word ptr -0x6[BP],DX 
319E    89 DA                     MOV         DX,BX 
31A0    8E D9                     MOV         DS,CX 
31A2    8E 46 FA                  MOV         ES,word ptr -0x6[BP] 
31A5    26 89 9D 14 24            MOV         word ptr ES:0x2414[DI],BX 
31AA    26 89 8D 16 24            MOV         word ptr ES:0x2416[DI],CX 
31AF    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
31B2    24 7F                     AND         AL,0x7f 
31B4    34 C0                     XOR         AL,0xc0 
31B6    04 40                     ADD         AL,0x40 
31B8    98                        CBW         
31B9    89 C3                     MOV         BX,AX 
31BB    D1 E3                     SHL         BX,0x01 
31BD    D1 E3                     SHL         BX,0x01 
31BF    36 C4 B7 00 00            LES         SI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
31C4    26 8B 1C                  MOV         BX,word ptr ES:[SI] 
31C7    89 5E FC                  MOV         word ptr -0x4[BP],BX 
31CA    26 8B 44 02               MOV         AX,word ptr ES:0x2[SI] 
31CE    89 46 FE                  MOV         word ptr -0x2[BP],AX 
31D1    8D 85 F8 21               LEA         AX,0x21f8[DI] 
31D5    FF 76 FA                  PUSH        word ptr -0x6[BP] 
31D8    50                        PUSH        AX 
31D9    89 D3                     MOV         BX,DX 
31DB    89 F0                     MOV         AX,SI 
31DD    8C C2                     MOV         DX,ES 
31DF    C5 76 FC                  LDS         SI,dword ptr -0x4[BP] 
31E2    FF 5C 20                  CALL        dword ptr 0x20[SI] 
31E5    E9 C8 FD                  JMP         L$393 

Routine Size: 87 bytes,    Routine Base: App_TEXT + 3191

31E8                          void far VideoDriver::InvertVideoOutput():
31E8    53                        PUSH        BX 
31E9    51                        PUSH        CX 
31EA    56                        PUSH        SI 
31EB    57                        PUSH        DI 
31EC    55                        PUSH        BP 
31ED    89 E5                     MOV         BP,SP 
31EF    83 EC 10                  SUB         SP,0x0010 
31F2    89 C3                     MOV         BX,AX 
31F4    89 D1                     MOV         CX,DX 
31F6    8E DA                     MOV         DS,DX 
31F8    C5 77 04                  LDS         SI,dword ptr 0x4[BX] 
31FB    80 7C 08 00               CMP         byte ptr 0x8[SI],0x00 
31FF    74 03                     JE          L$400 
3201    E9 9C D4                  JMP         L$45 
3204                          L$400:
3204    36 A0 00 00               MOV         AL,byte ptr SS:AppConfig far App::config 
3208    D0 E8                     SHR         AL,0x01 
320A    D0 E8                     SHR         AL,0x01 
320C    24 01                     AND         AL,0x01 
320E    75 04                     JNE         L$401 
3210    B0 01                     MOV         AL,0x01 
3212    EB 02                     JMP         L$402 
3214                          L$401:
3214    30 C0                     XOR         AL,AL 
3216                          L$402:
3216    24 01                     AND         AL,0x01 
3218    36 80 26 00 00 FB         AND         byte ptr SS:AppConfig far App::config,0xfb 
321E    D0 E0                     SHL         AL,0x01 
3220    D0 E0                     SHL         AL,0x01 
3222    36 08 06 00 00            OR          byte ptr SS:AppConfig far App::config,AL 
3227    8E D9                     MOV         DS,CX 
3229    8B 77 04                  MOV         SI,word ptr 0x4[BX] 
322C    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
322F    8B 3F                     MOV         DI,word ptr [BX] 
3231    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
3234    89 76 F0                  MOV         word ptr -0x10[BP],SI 
3237    89 46 F2                  MOV         word ptr -0xe[BP],AX 
323A    31 C0                     XOR         AX,AX 
323C    89 46 F4                  MOV         word ptr -0xc[BP],AX 
323F    89 46 F6                  MOV         word ptr -0xa[BP],AX 
3242    89 7E F8                  MOV         word ptr -0x8[BP],DI 
3245    89 56 FA                  MOV         word ptr -0x6[BP],DX 
3248    89 46 FC                  MOV         word ptr -0x4[BP],AX 
324B    89 46 FE                  MOV         word ptr -0x2[BP],AX 
324E    36 C5 36 00 00            LDS         SI,dword ptr SS:InputDriver far * far Platform::input 
3253    C4 3C                     LES         DI,dword ptr [SI] 
3255    89 F0                     MOV         AX,SI 
3257    8C DA                     MOV         DX,DS 
3259    26 FF 5D 0C               CALL        dword ptr ES:0xc[DI] 
325D    C5 76 F0                  LDS         SI,dword ptr -0x10[BP] 
3260    8B 74 0A                  MOV         SI,word ptr 0xa[SI] 
3263    8B 7E F0                  MOV         DI,word ptr -0x10[BP] 
3266    8E 5D 0C                  MOV         DS,word ptr 0xc[DI] 
3269    8E C1                     MOV         ES,CX 
326B    26 FF 77 02               PUSH        word ptr ES:0x2[BX] 
326F    26 FF 37                  PUSH        word ptr ES:[BX] 
3272    31 C0                     XOR         AX,AX 
3274    50                        PUSH        AX 
3275    50                        PUSH        AX 
3276    8C D1                     MOV         CX,SS 
3278    8D 5E F0                  LEA         BX,-0x10[BP] 
327B    89 F8                     MOV         AX,DI 
327D    8B 56 F2                  MOV         DX,word ptr -0xe[BP] 
3280    FF 5C 10                  CALL        dword ptr 0x10[SI] 
3283    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
3288    C4 37                     LES         SI,dword ptr [BX] 
328A    89 D8                     MOV         AX,BX 
328C    8C DA                     MOV         DX,DS 
328E    26 FF 5C 10               CALL        dword ptr ES:0x10[SI] 
3292    E9 0B D4                  JMP         L$45 

Routine Size: 173 bytes,    Routine Base: App_TEXT + 31E8

3295                          void far App::ShowDownloadProgressPage( char const far * ):
3295    56                        PUSH        SI 
3296    57                        PUSH        DI 
3297    55                        PUSH        BP 
3298    89 E5                     MOV         BP,SP 
329A    50                        PUSH        AX 
329B    50                        PUSH        AX 
329C    50                        PUSH        AX 
329D    89 D6                     MOV         SI,DX 
329F    89 5E FC                  MOV         word ptr -0x4[BP],BX 
32A2    89 4E FE                  MOV         word ptr -0x2[BP],CX 
32A5    0E                        PUSH        CS 
32A6    E8 00 00                  CALL        void far App::ResetPage() 
32A9    8B 7E FA                  MOV         DI,word ptr -0x6[BP] 
32AC    81 C7 F0 12               ADD         DI,0x12f0 
32B0    BB B2 0E                  MOV         BX,offset L$593 
32B3    B9 00 00                  MOV         CX,App_DATA2 
32B6    89 F8                     MOV         AX,DI 
32B8    89 F2                     MOV         DX,SI 
32BA    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
32BF    BB C7 0E                  MOV         BX,offset L$594 
32C2    B9 00 00                  MOV         CX,App_DATA2 
32C5    89 F8                     MOV         AX,DI 
32C7    89 F2                     MOV         DX,SI 
32C9    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
32CE    BB DC 0E                  MOV         BX,offset L$595 
32D1    B9 00 00                  MOV         CX,App_DATA2 
32D4    89 F8                     MOV         AX,DI 
32D6    89 F2                     MOV         DX,SI 
32D8    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
32DD    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
32E0    83 C3 42                  ADD         BX,0x0042 
32E3    89 F1                     MOV         CX,SI 
32E5    89 F8                     MOV         AX,DI 
32E7    89 F2                     MOV         DX,SI 
32E9    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
32EE    BB E1 0E                  MOV         BX,offset L$596 
32F1    B9 00 00                  MOV         CX,App_DATA2 
32F4    89 F8                     MOV         AX,DI 
32F6    89 F2                     MOV         DX,SI 
32F8    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
32FD    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
3300    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
3303    89 F8                     MOV         AX,DI 
3305    89 F2                     MOV         DX,SI 
3307    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
330C    BB EA 0E                  MOV         BX,offset L$597 
330F    B9 00 00                  MOV         CX,App_DATA2 
3312    89 F8                     MOV         AX,DI 
3314    89 F2                     MOV         DX,SI 
3316    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
331B    BB EF 0E                  MOV         BX,offset L$598 
331E    B9 00 00                  MOV         CX,App_DATA2 
3321    89 F8                     MOV         AX,DI 
3323    89 F2                     MOV         DX,SI 
3325    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
332A    BB 09 0F                  MOV         BX,offset L$599 
332D    B9 00 00                  MOV         CX,App_DATA2 
3330    89 F8                     MOV         AX,DI 
3332    89 F2                     MOV         DX,SI 
3334    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
3339    BB 2F 0F                  MOV         BX,offset L$600 
333C    B9 00 00                  MOV         CX,App_DATA2 
333F    89 F8                     MOV         AX,DI 
3341    89 F2                     MOV         DX,SI 
3343    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
3348    BB 37 0F                  MOV         BX,offset L$601 
334B    E9 4D FC                  JMP         L$392 

Routine Size: 185 bytes,    Routine Base: App_TEXT + 3295

334E                          void far App::ShowDownloadDialogPage():
334E    53                        PUSH        BX 
334F    51                        PUSH        CX 
3350    56                        PUSH        SI 
3351    57                        PUSH        DI 
3352    55                        PUSH        BP 
3353    89 E5                     MOV         BP,SP 
3355    81 EC C2 00               SUB         SP,0x00c2 
3359    50                        PUSH        AX 
335A    52                        PUSH        DX 
335B    81 ED 80 00               SUB         BP,0x0080 
335F    89 C6                     MOV         SI,AX 
3361    81 C6 F0 12               ADD         SI,0x12f0 
3365    BB 4F 0F                  MOV         BX,offset L$602 
3368    B9 00 00                  MOV         CX,App_DATA2 
336B    89 F0                     MOV         AX,SI 
336D    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
3372    BB 64 0F                  MOV         BX,offset L$603 
3375    B9 00 00                  MOV         CX,App_DATA2 
3378    89 F0                     MOV         AX,SI 
337A    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
337D    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
3382    BB 90 0F                  MOV         BX,offset L$604 
3385    B9 00 00                  MOV         CX,App_DATA2 
3388    89 F0                     MOV         AX,SI 
338A    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
338D    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
3392    8B 7E BC                  MOV         DI,word ptr -0x44[BP] 
3395    81 C7 E0 1F               ADD         DI,0x1fe0 
3399    89 FB                     MOV         BX,DI 
339B    8B 4E BA                  MOV         CX,word ptr -0x46[BP] 
339E    89 F0                     MOV         AX,SI 
33A0    89 CA                     MOV         DX,CX 
33A2    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
33A7    BB 95 0F                  MOV         BX,offset L$605 
33AA    B9 00 00                  MOV         CX,App_DATA2 
33AD    89 F0                     MOV         AX,SI 
33AF    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
33B2    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
33B7    89 F8                     MOV         AX,DI 
33B9    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
33BC    0E                        PUSH        CS 
33BD    E8 00 00                  CALL        char const far * far LoadTask::GetContentType() 
33C0    89 C3                     MOV         BX,AX 
33C2    89 D1                     MOV         CX,DX 
33C4    89 F0                     MOV         AX,SI 
33C6    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
33C9    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
33CE    8E 5E BA                  MOV         DS,word ptr -0x46[BP] 
33D1    8B 7E BC                  MOV         DI,word ptr -0x44[BP] 
33D4    8B BD E2 21               MOV         DI,word ptr 0x21e2[DI] 
33D8    8B 5E BC                  MOV         BX,word ptr -0x44[BP] 
33DB    8E 9F E4 21               MOV         DS,word ptr 0x21e4[BX] 
33DF    8B 85 8A 06               MOV         AX,word ptr 0x68a[DI] 
33E3    89 46 7E                  MOV         word ptr 0x7e[BP],AX 
33E6    8B BD 8C 06               MOV         DI,word ptr 0x68c[DI] 
33EA    09 F8                     OR          AX,DI 
33EC    74 52                     JE          L$406 
33EE    BB AB 0F                  MOV         BX,offset L$606 
33F1    B9 00 00                  MOV         CX,App_DATA2 
33F4    89 F0                     MOV         AX,SI 
33F6    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
33F9    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
33FE    85 FF                     TEST        DI,DI 
3400    7C 09                     JL          L$403 
3402    75 14                     JNE         L$404 
3404    81 7E 7E E8 03            CMP         word ptr 0x7e[BP],0x03e8 
3409    73 0D                     JAE         L$404 
340B                          L$403:
340B    57                        PUSH        DI 
340C    FF 76 7E                  PUSH        word ptr 0x7e[BP] 
340F    B8 00 00                  MOV         AX,App_DATA2 
3412    50                        PUSH        AX 
3413    B8 B6 0F                  MOV         AX,offset L$607 
3416    EB 43                     JMP         L$408 
3418                          L$404:
3418    83 FF 0F                  CMP         DI,0x000f 
341B    7C 09                     JL          L$405 
341D    75 23                     JNE         L$407 
341F    81 7E 7E 40 42            CMP         word ptr 0x7e[BP],0x4240 
3424    73 1C                     JAE         L$407 
3426                          L$405:
3426    8B 46 7E                  MOV         AX,word ptr 0x7e[BP] 
3429    89 FA                     MOV         DX,DI 
342B    BB E8 03                  MOV         BX,0x03e8 
342E    31 C9                     XOR         CX,CX 
3430    9A 00 00 00 00            CALL        __I4D 
3435    52                        PUSH        DX 
3436    50                        PUSH        AX 
3437    B8 00 00                  MOV         AX,App_DATA2 
343A    50                        PUSH        AX 
343B    B8 BF 0F                  MOV         AX,offset L$608 
343E    EB 1B                     JMP         L$408 
3440                          L$406:
3440    EB 3E                     JMP         L$409 
3442                          L$407:
3442    8B 46 7E                  MOV         AX,word ptr 0x7e[BP] 
3445    89 FA                     MOV         DX,DI 
3447    BB 40 42                  MOV         BX,0x4240 
344A    B9 0F 00                  MOV         CX,0x000f 
344D    9A 00 00 00 00            CALL        __I4D 
3452    52                        PUSH        DX 
3453    50                        PUSH        AX 
3454    B8 00 00                  MOV         AX,App_DATA2 
3457    50                        PUSH        AX 
3458    B8 C5 0F                  MOV         AX,offset L$609 
345B                          L$408:
345B    50                        PUSH        AX 
345C    B8 20 00                  MOV         AX,0x0020 
345F    50                        PUSH        AX 
3460    8D 56 4E                  LEA         DX,0x4e[BP] 
3463    16                        PUSH        SS 
3464    52                        PUSH        DX 
3465    9A 00 00 00 00            CALL        snprintf_ 
346A    83 C4 0E                  ADD         SP,0x000e 
346D    8B 46 BC                  MOV         AX,word ptr -0x44[BP] 
3470    05 F0 12                  ADD         AX,0x12f0 
3473    8C D1                     MOV         CX,SS 
3475    8D 5E 4E                  LEA         BX,0x4e[BP] 
3478    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
347B    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
3480                          L$409:
3480    8B 4E BA                  MOV         CX,word ptr -0x46[BP] 
3483    8B 46 BC                  MOV         AX,word ptr -0x44[BP] 
3486    05 E0 1F                  ADD         AX,0x1fe0 
3489                          L$410:
3489    89 46 7C                  MOV         word ptr 0x7c[BP],AX 
348C    BB 2F 00                  MOV         BX,0x002f 
348F    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
3492    89 CA                     MOV         DX,CX 
3494    9A 00 00 00 00            CALL        strchr_ 
3499    85 D2                     TEST        DX,DX 
349B    75 04                     JNE         L$411 
349D    85 C0                     TEST        AX,AX 
349F    74 05                     JE          L$412 
34A1                          L$411:
34A1    89 D1                     MOV         CX,DX 
34A3    40                        INC         AX 
34A4    EB E3                     JMP         L$410 
34A6                          L$412:
34A6    31 F6                     XOR         SI,SI 
34A8    31 D2                     XOR         DX,DX 
34AA    8E D9                     MOV         DS,CX 
34AC    EB 0C                     JMP         L$414 
34AE                          L$413:
34AE    89 D7                     MOV         DI,DX 
34B0    88 43 6E                  MOV         byte ptr 0x6e[BP+DI],AL 
34B3    46                        INC         SI 
34B4    42                        INC         DX 
34B5    83 FA 08                  CMP         DX,0x0008 
34B8    7D 0F                     JGE         L$415 
34BA                          L$414:
34BA    8B 7E 7C                  MOV         DI,word ptr 0x7c[BP] 
34BD    01 D7                     ADD         DI,DX 
34BF    8A 05                     MOV         AL,byte ptr [DI] 
34C1    84 C0                     TEST        AL,AL 
34C3    74 04                     JE          L$415 
34C5    3C 2E                     CMP         AL,0x2e 
34C7    75 E5                     JNE         L$413 
34C9                          L$415:
34C9    BB 2E 00                  MOV         BX,0x002e 
34CC    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
34CF    89 CA                     MOV         DX,CX 
34D1    9A 00 00 00 00            CALL        strchr_ 
34D6    89 C3                     MOV         BX,AX 
34D8    8E C2                     MOV         ES,DX 
34DA    85 D2                     TEST        DX,DX 
34DC    75 04                     JNE         L$416 
34DE    85 C0                     TEST        AX,AX 
34E0    74 14                     JE          L$418 
34E2                          L$416:
34E2    31 C0                     XOR         AX,AX 
34E4    06                        PUSH        ES 
34E5    1F                        POP         DS 
34E6                          L$417:
34E6    89 DF                     MOV         DI,BX 
34E8    01 C7                     ADD         DI,AX 
34EA    8A 15                     MOV         DL,byte ptr [DI] 
34EC    88 52 6E                  MOV         byte ptr 0x6e[BP+SI],DL 
34EF    46                        INC         SI 
34F0    40                        INC         AX 
34F1    3D 04 00                  CMP         AX,0x0004 
34F4    7C F0                     JL          L$417 
34F6                          L$418:
34F6    C6 42 6E 00               MOV         byte ptr 0x6e[BP+SI],0x00 
34FA    8B 76 BC                  MOV         SI,word ptr -0x44[BP] 
34FD    81 C6 F0 12               ADD         SI,0x12f0 
3501    BB CB 0F                  MOV         BX,offset L$610 
3504    B9 00 00                  MOV         CX,App_DATA2 
3507    89 F0                     MOV         AX,SI 
3509    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
350C    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
3511    BB D4 0F                  MOV         BX,offset L$611 
3514    B9 00 00                  MOV         CX,App_DATA2 
3517    89 F0                     MOV         AX,SI 
3519    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
351C    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
3521    BB F0 0F                  MOV         BX,offset L$612 
3524    B9 00 00                  MOV         CX,App_DATA2 
3527    89 F0                     MOV         AX,SI 
3529    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
352C    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
3531    BB 90 00                  MOV         BX,0x0090 
3534    8C D2                     MOV         DX,SS 
3536    8D 46 BE                  LEA         AX,-0x42[BP] 
3539    9A 00 00 00 00            CALL        getcwd_ 
353E    85 D2                     TEST        DX,DX 
3540    75 2C                     JNE         L$419 
3542    85 C0                     TEST        AX,AX 
3544    75 28                     JNE         L$419 
3546    BB 23 10                  MOV         BX,offset L$613 
3549    B9 00 00                  MOV         CX,App_DATA2 
354C    89 F0                     MOV         AX,SI 
354E    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
3551    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
3556    9A 00 00 00 00            CALL        __get_errno_ptr_ 
355B    89 C7                     MOV         DI,AX 
355D    8E DA                     MOV         DS,DX 
355F    8B 05                     MOV         AX,word ptr [DI] 
3561    9A 00 00 00 00            CALL        strerror_ 
3566    89 C3                     MOV         BX,AX 
3568    89 D1                     MOV         CX,DX 
356A    89 F0                     MOV         AX,SI 
356C    EB 3C                     JMP         L$421 
356E                          L$419:
356E    8C D1                     MOV         CX,SS 
3570    8D 5E BE                  LEA         BX,-0x42[BP] 
3573    89 F0                     MOV         AX,SI 
3575    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
3578    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
357D    8C D2                     MOV         DX,SS 
357F    8D 46 BE                  LEA         AX,-0x42[BP] 
3582    9A 00 00 00 00            CALL        strlen_ 
3587    89 C7                     MOV         DI,AX 
3589    80 7B BD 5C               CMP         byte ptr -0x43[BP+DI],0x5c 
358D    74 10                     JE          L$420 
358F    BB 3C 10                  MOV         BX,offset L$614 
3592    B9 00 00                  MOV         CX,App_DATA2 
3595    89 F0                     MOV         AX,SI 
3597    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
359A    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
359F                          L$420:
359F    8B 46 BC                  MOV         AX,word ptr -0x44[BP] 
35A2    05 F0 12                  ADD         AX,0x12f0 
35A5    8C D1                     MOV         CX,SS 
35A7    8D 5E 6E                  LEA         BX,0x6e[BP] 
35AA                          L$421:
35AA    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
35AD    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
35B2    8B 76 BC                  MOV         SI,word ptr -0x44[BP] 
35B5    81 C6 F0 12               ADD         SI,0x12f0 
35B9    BB 3E 10                  MOV         BX,offset L$615 
35BC    B9 00 00                  MOV         CX,App_DATA2 
35BF    89 F0                     MOV         AX,SI 
35C1    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
35C4    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
35C9    BB 46 10                  MOV         BX,offset L$616 
35CC    B9 00 00                  MOV         CX,App_DATA2 
35CF    89 F0                     MOV         AX,SI 
35D1    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
35D4    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
35D9    BB 4B 10                  MOV         BX,offset L$617 
35DC    B9 00 00                  MOV         CX,App_DATA2 
35DF    89 F0                     MOV         AX,SI 
35E1    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
35E4    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
35E9    BB 73 10                  MOV         BX,offset L$618 
35EC    B9 00 00                  MOV         CX,App_DATA2 
35EF    89 F0                     MOV         AX,SI 
35F1    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
35F4    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
35F9    BB 7B 10                  MOV         BX,offset L$619 
35FC    B9 00 00                  MOV         CX,App_DATA2 
35FF    89 F0                     MOV         AX,SI 
3601    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
3604    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
3609    89 F0                     MOV         AX,SI 
360B    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
360E    9A 00 00 00 00            CALL        void far HTMLParser::Finish() 
3613    8D A6 80 00               LEA         SP,0x80[BP] 
3617    E9 88 D0                  JMP         L$46 

Routine Size: 716 bytes,    Routine Base: App_TEXT + 334E

361A                          void far App::ShowRequestedDownloadDialogPage():
361A    53                        PUSH        BX 
361B    51                        PUSH        CX 
361C    56                        PUSH        SI 
361D    57                        PUSH        DI 
361E    55                        PUSH        BP 
361F    89 E5                     MOV         BP,SP 
3621    83 EC 06                  SUB         SP,0x0006 
3624    89 C6                     MOV         SI,AX 
3626    89 56 FE                  MOV         word ptr -0x2[BP],DX 
3629    0E                        PUSH        CS 
362A    E8 00 00                  CALL        void far App::ResetPage() 
362D    8D BC E0 1F               LEA         DI,0x1fe0[SI] 
3631    89 F8                     MOV         AX,DI 
3633    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
3636    0E                        PUSH        CS 
3637    E8 00 00                  CALL        char const far * far LoadTask::GetURL() 
363A    89 F3                     MOV         BX,SI 
363C    83 C3 42                  ADD         BX,0x0042 
363F    89 5E FA                  MOV         word ptr -0x6[BP],BX 
3642    89 C3                     MOV         BX,AX 
3644    89 D1                     MOV         CX,DX 
3646    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
3649    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
364C    9A 00 00 00 00            CALL        strcpy_ 
3651    89 F0                     MOV         AX,SI 
3653    05 22 1D                  ADD         AX,0x1d22 
3656    89 46 FC                  MOV         word ptr -0x4[BP],AX 
3659    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
365C    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
365F    89 CA                     MOV         DX,CX 
3661    9A 00 00 00 00            CALL        void far AppInterface::UpdateAddressBar( URL const far & ) 
3666    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
3669    C7 84 14 24 00 00         MOV         word ptr 0x2414[SI],0x0000 
366F    C7 84 16 24 00 00         MOV         word ptr 0x2416[SI],0x0000 
3675    31 C0                     XOR         AX,AX 
3677    50                        PUSH        AX 
3678    BB 93 10                  MOV         BX,offset L$620 
367B    B9 00 00                  MOV         CX,App_DATA2 
367E    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
3681    8C DA                     MOV         DX,DS 
3683    9A 00 00 00 00            CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
3688    89 F0                     MOV         AX,SI 
368A    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
368D    0E                        PUSH        CS 
368E    E8 00 00                  CALL        void far App::ShowDownloadDialogPage() 
3691    89 F8                     MOV         AX,DI 
3693    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
3696    0E                        PUSH        CS 
3697    E8 00 00                  CALL        void far LoadTask::Stop() 
369A    E9 03 D0                  JMP         L$45 

Routine Size: 131 bytes,    Routine Base: App_TEXT + 361A

369D                          void far App::BeginFileDownload( char const far * ):
369D    56                        PUSH        SI 
369E    57                        PUSH        DI 
369F    55                        PUSH        BP 
36A0    89 E5                     MOV         BP,SP 
36A2    83 EC 08                  SUB         SP,0x0008 
36A5    89 C6                     MOV         SI,AX 
36A7    89 56 FE                  MOV         word ptr -0x2[BP],DX 
36AA    89 5E F8                  MOV         word ptr -0x8[BP],BX 
36AD    89 CF                     MOV         DI,CX 
36AF    BB A8 10                  MOV         BX,offset L$621 
36B2    B9 00 00                  MOV         CX,App_DATA2 
36B5    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
36B8    89 FA                     MOV         DX,DI 
36BA    9A 00 00 00 00            CALL        fopen_ 
36BF    89 46 FA                  MOV         word ptr -0x6[BP],AX 
36C2    89 56 FC                  MOV         word ptr -0x4[BP],DX 
36C5    85 D2                     TEST        DX,DX 
36C7    75 07                     JNE         L$423 
36C9    85 C0                     TEST        AX,AX 
36CB    75 03                     JNE         L$423 
36CD                          L$422:
36CD    E9 E0 F8                  JMP         L$393 
36D0                          L$423:
36D0    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
36D3    89 F9                     MOV         CX,DI 
36D5    89 F0                     MOV         AX,SI 
36D7    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
36DA    0E                        PUSH        CS 
36DB    E8 00 00                  CALL        void far App::ShowDownloadProgressPage( char const far * ) 
36DE    31 C0                     XOR         AX,AX 
36E0    50                        PUSH        AX 
36E1    50                        PUSH        AX 
36E2    8D 84 E0 1F               LEA         AX,0x1fe0[SI] 
36E6    FF 76 FE                  PUSH        word ptr -0x2[BP] 
36E9    50                        PUSH        AX 
36EA    31 DB                     XOR         BX,BX 
36EC    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
36EF    0E                        PUSH        CS 
36F0    E8 00 00                  CALL        void far LoadTask::Load( HTTPRequest::RequestType, char const far *, HTTPOptions far * ) 
36F3    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
36F6    C6 84 10 24 01            MOV         byte ptr 0x2410[SI],0x01 
36FB    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
36FE    89 84 EA 21               MOV         word ptr 0x21ea[SI],AX 
3702    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
3705    89 84 EC 21               MOV         word ptr 0x21ec[SI],AX 
3709    BB 01 00                  MOV         BX,0x0001 
370C    89 F0                     MOV         AX,SI 
370E    8C DA                     MOV         DX,DS 
3710    0E                        PUSH        CS 
3711    E8 00 00                  CALL        void far App::SetBulkTransferActive( bool ) 
3714    31 C0                     XOR         AX,AX 
3716    50                        PUSH        AX 
3717    8D 84 22 1D               LEA         AX,0x1d22[SI] 
371B    BB AB 10                  MOV         BX,offset L$622 
371E    B9 00 00                  MOV         CX,App_DATA2 
3721    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
3724    9A 00 00 00 00            CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
3729    EB A2                     JMP         L$422 

Routine Size: 142 bytes,    Routine Base: App_TEXT + 369D

372B                          void far App::CancelFileDownload():
372B    53                        PUSH        BX 
372C    51                        PUSH        CX 
372D    56                        PUSH        SI 
372E    89 C3                     MOV         BX,AX 
3730    89 D6                     MOV         SI,DX 
3732    8E DA                     MOV         DS,DX 
3734    8B 87 EA 21               MOV         AX,word ptr 0x21ea[BX] 
3738    8B 97 EC 21               MOV         DX,word ptr 0x21ec[BX] 
373C    85 D2                     TEST        DX,DX 
373E    75 07                     JNE         L$425 
3740    85 C0                     TEST        AX,AX 
3742    75 03                     JNE         L$425 
3744                          L$424:
3744    E9 5D CF                  JMP         L$48 
3747                          L$425:
3747    89 D8                     MOV         AX,BX 
3749    89 F2                     MOV         DX,SI 
374B    0E                        PUSH        CS 
374C    E8 00 00                  CALL        void far App::StopLoad() 
374F    31 C0                     XOR         AX,AX 
3751    50                        PUSH        AX 
3752    8D 87 22 1D               LEA         AX,0x1d22[BX] 
3756    BB C3 10                  MOV         BX,offset L$623 
3759    B9 00 00                  MOV         CX,App_DATA2 
375C    89 F2                     MOV         DX,SI 
375E    9A 00 00 00 00            CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
3763    EB DF                     JMP         L$424 

Routine Size: 58 bytes,    Routine Base: App_TEXT + 372B

No disassembly errors

List of external references

SYMBOL
-------
__get_errno_ptr_	3557 
__I4D			003B 0053 0134 0147 0231 0252 0266 0274 10AE 2670 2AF0 2B10 3431 344E 
__I4M			013E 0227 10A4 2666 2AE6 2B06 
App far * far App::app	0459 045E 049B 05B5 05BA 06AB 06B2 1D24 1D29 
AppConfig far App::config
			0492 072F 0735 073B 0740 0744 0749 075E 0771 078B 0790 0794 079F 0812 0817 081B 0828 0831 083A 0845 0850 0859 0871 08CF 08EF 090D 092A 0947 0964 09C0 09F3 0A11 0A2F 0A93 0A98 0AFB 0B2B 0B93 0BE2 0FCE 1076 10FC 1101 1107 1115 165C 1707 17AA 1C85 1D1A 1D70 2651 2771 277E 2783 27AA 2850 29CC 2A6D 2B17 2B1C 2BBD 2E28 3206 321B 3225 
bool far AppInterface::FocusNode( Node far * )
			0D15 
bool far HTMLParser::SetContentType( char const far * )
			0F6E 
bool far IsCommandLineArg( char const far *, char const far * )
			08C6 08E6 0904 0921 093E 095B 0978 098D 09A2 09B7 09D5 09EA 0A08 0A26 0B0A 0B5D 0B72 0B87 
bool far LoadTask::HasContent()
			0DEB 14F2 1F8E 293F 2D93 2EBB 2ED7 
bool far LoadTask::IsBusy()
			1345 1446 1519 16C8 2A18 2A26 2D87 2EC7 2EE3 
bool far LoadTask::IsDownloadComplete()
			11F1 121D 1271 163A 294C 2D7B 
bool far LoadTask::NeedsNetworkIdle()
			1F82 29ED 29FB 
char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[]
			1C22 
char const far * far frogFindURL
			3016 301B 
char const far * far HTTPRequest::GetStatusString()
			13C9 1D9A 28A2 2C84 
char const far * far LoadTask::GetContentType()
			0F5E 33BE 
char const far * far LoadTask::GetURL()
			0F0B 1409 258C 2C53 2F30 2FE3 3032 3638 
char const far * far NetworkStatsTaskName( LoadTask far * )
			1CAE 1DDA 
clock_			07E4 0FF8 1065 1188 12B6 1539 15FA 167C 1729 17D2 1CA2 1DCE 25FD 270D 285E 2A7B 2CD4 2E36 
far AppInterface::AppInterface( App far & )
			0507 
far HTMLParser::HTMLParser( Page far & )
			04F7 
far Page::Page( App far & )
			04D6 
far PageRenderer::PageRenderer( App far & )
			04E7 
fclose_			03C1 0447 1E92 1EBF 1EF5 208B 26B1 
feof_			1FEA 2058 
fopen_			0378 0396 03DF 03FB 19D1 1A4F 1D44 36BB 
fprintf_		03B5 043B 
fread_			2078 
fwrite_			10E0 1147 
getcwd_			353A 
InputDriver far * far Platform::input
			0D8E 1179 119B 15ED 160D 3251 3286 
int unsigned far HTTPRequest::ReadData( char far *, int unsigned )
			20D5 
int unsigned far LoadTask::GetContent( char far *, int unsigned )
			1035 1568 
LinearAllocator far MemoryManager::pageAllocator
			0BA3 17B6 1801 
long far CalculateTransferSpeedKbps( long, long unsigned )
			019C 0289 
long far LoadTask::GetBytesDownloaded()
			009F 0199 1677 1DC0 25F4 273E 27BB 28CD 28F6 2AAC 2CCB 
long far LoadTask::GetContentSize()
			0091 1DB5 2D9F 
long unsigned far ParseByteSize( char const far * )
			0A8F 0AF3 0B23 
MemBlockAllocator far MemoryManager::pageBlockAllocator
			0BC7 
memmove_		1C7C 24F7 
memset_			068B 253D 
NetworkDriver far * far Platform::network
			04A7 04AC 138A 1CD3 1F28 27D0 27D4 27F0 27F5 280C 2811 2977 297C 29D7 29DB 2A4D 
Node far * far Page::ProcessNextLoadTask( Node far *, LoadTask far & )
			1799 
NodeHandler far * far Node::nodeHandlers[]
			1590 175A 31C2 
snprintf_		0067 00E7 0109 01BD 01D9 02AC 3466 
strchr_			3495 34D2 
strcmp_			2CF8 
strcpy_			0F1E 1416 196D 1A7D 1AD3 1AE6 1B2A 1BBC 1BE5 2519 2F44 2FF7 3023 364D 
strerror_		3562 
stricmp_		0359 2232 224B 2263 2276 2290 22A3 
strlen_			1C6B 2212 2480 2499 24C1 312C 3583 
strncpy_		2DE8 3046 
strstr_			0A44 0A63 0AA8 0AC7 197E 19A7 19F3 1A29 1B17 1B3D 1B53 1BCD 1BF5 
strtoul_		02EC 
StylePool far & far StylePool::Get()
			06BF 0C1E 
vfprintf_		0424 
void far App::AddPageHistoryEntry( char const far * )
			2455 2598 
void far App::FinishFileDownload()
			11FE 122A 1453 
void far App::HandleEmptyRead( char const far *, LoadTask far &, long unsigned far &, bool )
			1251 15E3 
void far App::LogLoadTaskNetStats( char const far *, LoadTask far &, bool )
			0DC8 0DE2 
void far App::LogZeroReadNetStats( char const far *, LoadTask far &, long unsigned far &, bool )
			29BB 
void far App::MaybeLogBulkTransferStats( bool )
			131B 27A6 
void far App::MaybeLogLoopNetStats( bool )
			18FF 
void far App::OpenURL( HTTPRequest::RequestType, char const far *, HTTPOptions far * )
			0CEA 
void far App::PumpBulkTransfer()
			111F 
void far App::RequestNewPage( HTTPRequest::RequestType, char const far *, HTTPOptions far * )
			2447 257B 310D 316C 318C 
void far App::ResetPage()
			0EFD 2F17 2FC6 32A7 362B 
void far App::SetBulkTransferActive( bool )
			14E7 25A8 2697 3712 
void far App::ShowDownloadDialogPage()
			0F86 368F 
void far App::ShowDownloadProgressPage( char const far * )
			36DC 
void far App::ShowErrorPage( char const far * )
			0EEA 0F96 13AC 
void far App::ShowNoHTTPSPage()
			13E2 
void far App::ShowRequestedDownloadDialogPage()
			0ED9 13FA 
void far App::StopLoad()23C2 2F0F 3011 374D 
void far App::UpdateIdleNetwork()
			18F4 
void far AppInterface::ClearStatusMessage( StatusBarNode::StatusType )
			1830 
void far AppInterface::Init()
			0C51 
void far AppInterface::Reset()
			06F9 
void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType )
			0EA8 0F52 12FC 1656 16B8 181C 2422 2568 26D0 3684 3725 375F 
void far AppInterface::Update()
			18E9 
void far AppInterface::UpdateAddressBar( URL const far & )
			0F2D 1428 2F54 3007 3662 
void far FormatByteCount( char far *, int, long )
			00AC 00C7 0204 
void far FormatDownloadProgress( char far *, int, LoadTask far &, long unsigned, long unsigned )
			12CF 
void far FormatDownloadResult( char far *, int, long, long unsigned )
			264D 
void far FormatLoadProgress( char far *, int, char const far *, LoadTask far & )
			0175 12EA 16A7 
void far HTMLParser::Finish()
			147F 2FAC 30CA 360F 
void far HTMLParser::Parse( char far *, int unsigned )
			115C 
void far HTMLParser::Reset()
			06DE 
void far HTMLParser::Write( char const far * )
			2F67 2F76 2F85 2F94 2FA3 3059 3068 3077 3086 3095 30A3 30B2 30C1 32BB 32CA 32D9 32EA 32F9 3308 3317 3326 3335 3344 336E 337E 338E 33A3 33B3 33CA 33FA 347C 350D 351D 352D 3552 3579 359B 35AE 35C5 35D5 35E5 35F5 3605 
void far HTTPRequest::Open( HTTPRequest::RequestType, char far *, HTTPOptions far * )
			1D14 
void far HTTPRequest::Stop()
			1F21 
void far ImageDecoder::Allocate()
			0BF9 
void far Layout::Update()
			187F 
void far LoadTask::Load( HTTPRequest::RequestType, char const far *, HTTPOptions far * )
			23E5 36F1 
void far LoadTask::Stop()
			15C2 193D 2159 25B9 25C3 26BE 3698 
void far MemBlockAllocator::Init()
			0BCC 
void far MemoryDebugLog( char const far *, ... )
			0867 0BAF 0BBF 0BD9 0BF1 0C06 0C16 0C30 0C40 0C5E 0C6E 0C88 0C98 0CB4 0CD0 0CFE 0D22 0D36 0D59 0D74 0D84 0DA9 0E42 0E5C 0E7C 0FAF 0FC5 11C2 135B 1470 1492 14A8 14BE 152A 16E8 1843 1859 186F 1892 18A2 18C7 18D7 1913 
void far MemoryDebugLogSetEnabled( bool )
			076B 
void far NetworkStatsLog( char const far *, ... )
			07AD 10C3 168B 1738 17E1 1CBB 1DE7 2689 2796 27C8 28E4 290D 2B5D 2DC7 2EF3 
void far NetworkStatsReset()
			077F 
void far Page::Reset()	06D2 0C7B 
void far Page::SetTitle( char const far * )
			2F24 2FD3 
void far PageRenderer::Init()
			0CA7 
void far PageRenderer::RefreshAll()
			0702 
void far PageRenderer::Reset()
			06ED 
void far PageRenderer::Update()
			18B4 
void far Platform::Update()
			0D61 
void far PumpNetwork()	1017 1174 15E8 1877 18AA 18DF 
void far StylePool::Init()
			0C23 

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 BYTE USE16 00000000 bytes

Segment: _DATA PARA USE16 00000004 bytes
0000                          char const far * far frogFindURL:
0000    D6 10 00 00                                     DD	L$624

Segment: _BSS PARA USE16 0000000C bytes
0000                          App far * far App::app:
0004                          AppConfig far App::config:

BSS Size: 12 bytes

Segment: App_DATA1 PARA USE16 00000000 bytes

Segment: App_DATA2 BYTE USE16 000010F6 bytes
0000                          L$426:
0000    25 6C 64 20 42 00                               %ld B.
0006                          L$427:
0006    25 6C 64 20 4B 42 00                            %ld KB.
000D                          L$428:
000D    25 6C 64 20 4D 42 00                            %ld MB.
0014                          L$429:
0014    25 73 20 25 73 2F 25 73 00                      %s %s/%s.
001D                          L$430:
001D    25 73 20 25 73 00                               %s %s.
0023                          L$431:
0023    44 6F 77 6E 6C 6F 61 64 69 6E 67 00             Downloading.
002F                          L$432:
002F    25 73 20 5B 25 6C 64 20 4B 42 2F 73 5D 00       %s [%ld KB/s].
003D                          L$433:
003D    25 73 00                                        %s.
0040                          L$434:
0040    44 6F 77 6E 6C 6F 61 64 20 63 6F 6D 70 6C 65 74 Download complet
0050    65 3A 20 25 73 20 69 6E 20 25 6C 64 2E 25 6C 64 e: %s in %ld.%ld
0060    20 73 65 63 20 28 25 6C 64 20 4B 42 2F 73 29 00  sec (%ld KB/s).
0070                          L$435:
0070    77 00                                           w.
0072                          L$436:
0072    4E 45 54 53 54 41 54 2E 54 58 54 00             NETSTAT.TXT.
007E                          L$437:
007E    77 00                                           w.
0080                          L$438:
0080    43 3A 5C 4E 45 54 53 54 41 54 2E 54 58 54 00    C:\NETSTAT.TXT.
008F                          L$439:
008F    4E 45 54 53 54 41 54 20 65 6E 61 62 6C 65 64 0A NETSTAT enabled.
009F    00                                              .
00A0                          L$440:
00A0    61 00                                           a.
00A2                          L$441:
00A2    4E 45 54 53 54 41 54 2E 54 58 54 00             NETSTAT.TXT.
00AE                          L$442:
00AE    61 00                                           a.
00B0                          L$443:
00B0    43 3A 5C 4E 45 54 53 54 41 54 2E 54 58 54 00    C:\NETSTAT.TXT.
00BF                          L$444:
00BF    0A 00                                           ..
00C1                          L$445:
00C1    70 61 67 65 00                                  page.
00C6                          L$446:
00C6    63 6F 6E 74 65 6E 74 00                         content.
00CE                          L$447:
00CE    74 61 73 6B 00                                  task.
00D3                          L$448:
00D3    6E 65 74 73 74 61 74 73 00                      netstats.
00DC                          L$449:
00DC    6E 65 74 73 74 61 74 00                         netstat.
00E4                          L$450:
00E4    64 6F 77 6E 6C 6F 61 64 73 74 61 74 73 00       downloadstats.
00F2                          L$451:
00F2    6E 6F 69 6D 61 67 65 73 00                      noimages.
00FB                          L$452:
00FB    64 75 6D 70 70 61 67 65 00                      dumppage.
0104                          L$453:
0104    69 6E 76 65 72 74 00                            invert.
010B                          L$454:
010B    75 73 65 73 77 61 70 00                         useswap.
0113                          L$455:
0113    6E 6F 65 6D 73 00                               noems.
0119                          L$456:
0119    6E 6F 78 6D 73 00                               noxms.
011F                          L$457:
011F    64 65 62 75 67 00                               debug.
0125                          L$458:
0125    64 65 62 75 67 6D 65 6D 00                      debugmem.
012E                          L$459:
012E    6D 65 6D 6C 6F 67 00                            memlog.
0135                          L$460:
0135    62 6F 6F 74 6C 6F 67 00                         bootlog.
013D                          L$461:
013D    74 72 61 6E 73 6C 69 74 00                      translit.
0146                          L$462:
0146    74 72 61 6E 73 6C 69 74 65 72 61 74 65 00       transliterate.
0154                          L$463:
0154    6E 65 74 6C 65 67 61 63 79 00                   netlegacy.
015E                          L$464:
015E    70 61 67 65 64 72 61 69 6E 00                   pagedrain.
0168                          L$465:
0168    2D 62 75 6C 6B 70 75 6D 70 3D 00                -bulkpump=.
0173                          L$466:
0173    2F 62 75 6C 6B 70 75 6D 70 3D 00                /bulkpump=.
017E                          L$467:
017E    2D 6C 69 6E 61 6C 6C 6F 63 3D 00                -linalloc=.
0189                          L$468:
0189    2F 6C 69 6E 61 6C 6C 6F 63 3D 00                /linalloc=.
0194                          L$469:
0194    6C 69 6E 61 6C 6C 6F 63 00                      linalloc.
019D                          L$470:
019D    63 6F 6E 66 69 67 20 6E 65 74 6C 65 67 61 63 79 config netlegacy
01AD    3D 25 64 20 70 61 67 65 64 72 61 69 6E 3D 25 64 =%d pagedrain=%d
01BD    20 62 75 6C 6B 70 75 6D 70 3D 25 6C 75 20 63 6C  bulkpump=%lu cl
01CD    6F 63 6B 73 50 65 72 53 65 63 3D 25 6C 64 00    ocksPerSec=%ld.
01DC                          L$471:
01DC    42 4F 4F 54 20 61 70 70 20 63 6F 6E 66 69 67 20 BOOT app config 
01EC    70 61 72 73 65 64 20 69 6D 61 67 65 73 3D 25 64 parsed images=%d
01FC    20 65 6D 73 3D 25 64 20 78 6D 73 3D 25 64 20 73  ems=%d xms=%d s
020C    77 61 70 3D 25 64 20 6E 65 74 6C 65 67 61 63 79 wap=%d netlegacy
021C    3D 25 64 20 70 61 67 65 64 72 61 69 6E 3D 25 64 =%d pagedrain=%d
022C    20 6E 65 74 73 74 61 74 73 3D 25 64 20 62 75 6C  netstats=%d bul
023C    6B 70 75 6D 70 3D 25 6C 75 00                   kpump=%lu.
0246                          L$472:
0246    4C 49 4E 41 4C 4C 4F 43 20 63 6F 6E 66 69 67 20 LINALLOC config 
0256    63 68 75 6E 6B 3D 25 75 00                      chunk=%u.
025F                          L$473:
025F    42 4F 4F 54 20 6D 65 6D 62 6C 6F 63 6B 20 69 6E BOOT memblock in
026F    69 74 20 62 65 67 69 6E 00                      it begin.
0278                          L$474:
0278    42 4F 4F 54 20 6D 65 6D 62 6C 6F 63 6B 20 69 6E BOOT memblock in
0288    69 74 20 64 6F 6E 65 00                         it done.
0290                          L$475:
0290    42 4F 4F 54 20 69 6D 61 67 65 20 64 65 63 6F 64 BOOT image decod
02A0    65 72 20 61 6C 6C 6F 63 61 74 65 20 62 65 67 69 er allocate begi
02B0    6E 00                                           n.
02B2                          L$476:
02B2    42 4F 4F 54 20 69 6D 61 67 65 20 64 65 63 6F 64 BOOT image decod
02C2    65 72 20 61 6C 6C 6F 63 61 74 65 20 64 6F 6E 65 er allocate done
02D2    00                                              .
02D3                          L$477:
02D3    42 4F 4F 54 20 73 74 79 6C 65 20 70 6F 6F 6C 20 BOOT style pool 
02E3    69 6E 69 74 20 62 65 67 69 6E 00                init begin.
02EE                          L$478:
02EE    42 4F 4F 54 20 73 74 79 6C 65 20 70 6F 6F 6C 20 BOOT style pool 
02FE    69 6E 69 74 20 64 6F 6E 65 00                   init done.
0308                          L$479:
0308    42 4F 4F 54 20 75 69 20 69 6E 69 74 20 62 65 67 BOOT ui init beg
0318    69 6E 00                                        in.
031B                          L$480:
031B    42 4F 4F 54 20 75 69 20 69 6E 69 74 20 64 6F 6E BOOT ui init don
032B    65 00                                           e.
032D                          L$481:
032D    42 4F 4F 54 20 70 61 67 65 20 72 65 73 65 74 20 BOOT page reset 
033D    62 65 67 69 6E 00                               begin.
0343                          L$482:
0343    42 4F 4F 54 20 70 61 67 65 20 72 65 73 65 74 20 BOOT page reset 
0353    64 6F 6E 65 00                                  done.
0358                          L$483:
0358    42 4F 4F 54 20 70 61 67 65 20 72 65 6E 64 65 72 BOOT page render
0368    65 72 20 69 6E 69 74 20 62 65 67 69 6E 00       er init begin.
0376                          L$484:
0376    42 4F 4F 54 20 70 61 67 65 20 72 65 6E 64 65 72 BOOT page render
0386    65 72 20 69 6E 69 74 20 64 6F 6E 65 00          er init done.
0393                          L$485:
0393    42 4F 4F 54 20 69 6E 69 74 69 61 6C 20 6F 70 65 BOOT initial ope
03A3    6E 20 75 72 6C 20 62 65 67 69 6E 00             n url begin.
03AF                          L$486:
03AF    42 4F 4F 54 20 69 6E 69 74 69 61 6C 20 6F 70 65 BOOT initial ope
03BF    6E 20 75 72 6C 20 64 6F 6E 65 00                n url done.
03CA                          L$487:
03CA    42 4F 4F 54 20 69 6E 69 74 69 61 6C 20 66 6F 63 BOOT initial foc
03DA    75 73 20 61 64 64 72 65 73 73 20 62 65 67 69 6E us address begin
03EA    00                                              .
03EB                          L$488:
03EB    42 4F 4F 54 20 69 6E 69 74 69 61 6C 20 66 6F 63 BOOT initial foc
03FB    75 73 20 61 64 64 72 65 73 73 20 64 6F 6E 65 00 us address done.
040B                          L$489:
040B    42 4F 4F 54 20 61 70 70 20 6D 61 69 6E 20 6C 6F BOOT app main lo
041B    6F 70 20 62 65 67 69 6E 00                      op begin.
0424                          L$490:
0424    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
0434    70 6C 61 74 66 6F 72 6D 20 75 70 64 61 74 65 20 platform update 
0444    62 65 67 69 6E 00                               begin.
044A                          L$491:
044A    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
045A    70 6C 61 74 66 6F 72 6D 20 75 70 64 61 74 65 20 platform update 
046A    64 6F 6E 65 00                                  done.
046F                          L$492:
046F    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
047F    6D 6F 75 73 65 20 72 65 66 72 65 73 68 20 62 65 mouse refresh be
048F    67 69 6E 00                                     gin.
0493                          L$493:
0493    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
04A3    6D 6F 75 73 65 20 72 65 66 72 65 73 68 20 64 6F mouse refresh do
04B3    6E 65 00                                        ne.
04B6                          L$494:
04B6    70 61 67 65 00                                  page.
04BB                          L$495:
04BB    63 6F 6E 74 65 6E 74 00                         content.
04C3                          L$496:
04C3    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
04D3    70 61 67 65 20 6C 6F 61 64 20 62 65 67 69 6E 20 page load begin 
04E3    68 61 73 3D 25 64 20 72 65 71 75 65 73 74 65 64 has=%d requested
04F3    3D 25 64 20 70 61 72 73 65 72 46 69 6E 69 73 68 =%d parserFinish
0503    65 64 3D 25 64 20 64 6F 77 6E 6C 6F 61 64 3D 25 ed=%d download=%
0513    64 00                                           d.
0515                          L$497:
0515    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
0525    70 61 67 65 20 6C 6F 61 64 20 63 6F 6E 74 65 6E page load conten
0535    74 20 62 65 67 69 6E 00                         t begin.
053D                          L$498:
053D    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
054D    70 61 67 65 20 6C 6F 61 64 20 72 65 71 75 65 73 page load reques
055D    74 65 64 20 62 65 67 69 6E 00                   ted begin.
0567                          L$499:
0567    44 6F 77 6E 6C 6F 61 64 69 6E 67 20 63 6F 6E 74 Downloading cont
0577    65 6E 74 2E 2E 2E 00                            ent....
057E                          L$500:
057E    44 6F 77 6E 6C 6F 61 64 20 69 73 20 6F 6E 6C 79 Download is only
058E    20 61 76 61 69 6C 61 62 6C 65 20 66 6F 72 20 72  available for r
059E    65 6D 6F 74 65 20 55 52 4C 73 00                emote URLs.
05A9                          L$501:
05A9    50 61 72 73 69 6E 67 20 70 61 67 65 20 63 6F 6E Parsing page con
05B9    74 65 6E 74 2E 2E 2E 00                         tent....
05C1                          L$502:
05C1    55 6E 73 75 70 70 6F 72 74 65 64 20 66 69 6C 65 Unsupported file
05D1    20 66 6F 72 6D 61 74 00                          format.
05D9                          L$503:
05D9    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
05E9    70 61 67 65 20 6C 6F 61 64 20 72 65 71 75 65 73 page load reques
05F9    74 65 64 20 64 6F 6E 65 00                      ted done.
0602                          L$504:
0602    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
0612    70 61 67 65 20 6C 6F 61 64 20 72 65 61 64 20 62 page load read b
0622    65 67 69 6E 00                                  egin.
0627                          L$505:
0627    66 69 72 73 74 42 79 74 65 20 74 69 63 6B 73 3D firstByte ticks=
0637    25 6C 64 20 73 65 74 75 70 4D 73 3D 25 6C 64 00 %ld setupMs=%ld.
0647                          L$506:
0647    70 61 67 65 00                                  page.
064C                          L$507:
064C    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
065C    70 61 67 65 20 6C 6F 61 64 20 72 65 61 64 20 64 page load read d
066C    6F 6E 65 20 62 79 74 65 73 3D 25 75 00          one bytes=%u.
0679                          L$508:
0679    4C 6F 61 64 69 6E 67 20 63 6F 6D 70 6C 65 74 65 Loading complete
0689    00                                              .
068A                          L$509:
068A    4C 6F 61 64 69 6E 67 00                         Loading.
0692                          L$510:
0692    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
06A2    70 61 67 65 20 6C 6F 61 64 20 65 6D 70 74 79 20 page load empty 
06B2    62 65 67 69 6E 20 72 65 71 75 65 73 74 65 64 3D begin requested=
06C2    25 64 20 62 75 73 79 3D 25 64 20 70 61 72 73 65 %d busy=%d parse
06D2    72 46 69 6E 69 73 68 65 64 3D 25 64 00          rFinished=%d.
06DF                          L$511:
06DF    46 61 69 6C 65 64 20 74 6F 20 6D 61 6B 65 20 6E Failed to make n
06EF    65 74 77 6F 72 6B 20 72 65 71 75 65 73 74 00    etwork request.
06FE                          L$512:
06FE    4E 6F 20 6E 65 74 77 6F 72 6B 20 69 6E 74 65 72 No network inter
070E    66 61 63 65 20 61 76 61 69 6C 61 62 6C 65 00    face available.
071D                          L$513:
071D    46 69 6C 65 20 6E 6F 74 20 66 6F 75 6E 64 00    File not found.
072C                          L$514:
072C    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
073C    70 61 72 73 65 72 20 66 69 6E 69 73 68 20 63 61 parser finish ca
074C    6C 6C 20 62 65 67 69 6E 00                      ll begin.
0755                          L$515:
0755    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
0765    70 61 72 73 65 72 20 66 69 6E 69 73 68 20 63 61 parser finish ca
0775    6C 6C 20 64 6F 6E 65 00                         ll done.
077D                          L$516:
077D    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
078D    70 61 67 65 20 6C 6F 61 64 20 65 6D 70 74 79 20 page load empty 
079D    64 6F 6E 65 00                                  done.
07A2                          L$517:
07A2    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
07B2    70 61 67 65 20 6C 6F 61 64 20 64 6F 6E 65 00    page load done.
07C1                          L$518:
07C1    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
07D1    63 6F 6E 74 65 6E 74 20 6C 6F 61 64 20 62 65 67 content load beg
07E1    69 6E 20 68 61 73 3D 25 64 20 62 75 73 79 3D 25 in has=%d busy=%
07F1    64 20 74 61 72 67 65 74 3D 25 70 00             d target=%p.
07FD                          L$519:
07FD    63 6F 6E 74 65 6E 74 00                         content.
0805                          L$520:
0805    49 6D 61 67 65 20 6C 6F 61 64 65 64 00          Image loaded.
0812                          L$521:
0812    63 6F 6E 74 65 6E 74 20 69 6D 61 67 65 2D 6C 6F content image-lo
0822    61 64 65 64 20 74 69 63 6B 73 3D 25 6C 64 20 62 aded ticks=%ld b
0832    79 74 65 73 3D 25 6C 64 20 74 61 72 67 65 74 3D ytes=%ld target=
0842    25 70 00                                        %p.
0845                          L$522:
0845    4C 6F 61 64 69 6E 67 20 69 6D 61 67 65 00       Loading image.
0853                          L$523:
0853    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
0863    63 6F 6E 74 65 6E 74 20 6C 6F 61 64 20 69 64 6C content load idl
0873    65 20 62 65 67 69 6E 20 74 61 72 67 65 74 3D 25 e begin target=%
0883    70 00                                           p.
0885                          L$524:
0885    63 6F 6E 74 65 6E 74 20 66 69 6E 69 73 68 20 62 content finish b
0895    65 67 69 6E 20 74 69 63 6B 73 3D 25 6C 64 20 74 egin ticks=%ld t
08A5    61 72 67 65 74 3D 25 70 20 6C 61 79 6F 75 74 46 arget=%p layoutF
08B5    69 6E 69 73 68 65 64 3D 25 64 00                inished=%d.
08C0                          L$525:
08C0    63 6F 6E 74 65 6E 74 20 66 69 6E 69 73 68 20 64 content finish d
08D0    6F 6E 65 20 74 69 63 6B 73 3D 25 6C 64 20 6E 65 one ticks=%ld ne
08E0    78 74 3D 25 70 20 6C 61 79 6F 75 74 46 69 6E 69 xt=%p layoutFini
08F0    73 68 65 64 3D 25 64 20 70 61 67 65 4D 65 6D 45 shed=%d pageMemE
0900    72 72 3D 25 64 00                               rr=%d.
0906                          L$526:
0906    4F 75 74 20 6F 66 20 6D 65 6D 6F 72 79 20 77 68 Out of memory wh
0916    65 6E 20 6C 6F 61 64 69 6E 67 20 70 61 67 65 00 en loading page.
0926                          L$527:
0926    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
0936    63 6F 6E 74 65 6E 74 20 6C 6F 61 64 20 69 64 6C content load idl
0946    65 20 64 6F 6E 65 00                            e done.
094D                          L$528:
094D    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
095D    63 6F 6E 74 65 6E 74 20 6C 6F 61 64 20 64 6F 6E content load don
096D    65 00                                           e.
096F                          L$529:
096F    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
097F    6C 61 79 6F 75 74 20 75 70 64 61 74 65 20 62 65 layout update be
098F    67 69 6E 00                                     gin.
0993                          L$530:
0993    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
09A3    6C 61 79 6F 75 74 20 75 70 64 61 74 65 20 64 6F layout update do
09B3    6E 65 00                                        ne.
09B6                          L$531:
09B6    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
09C6    72 65 6E 64 65 72 65 72 20 75 70 64 61 74 65 20 renderer update 
09D6    62 65 67 69 6E 00                               begin.
09DC                          L$532:
09DC    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
09EC    72 65 6E 64 65 72 65 72 20 75 70 64 61 74 65 20 renderer update 
09FC    64 6F 6E 65 00                                  done.
0A01                          L$533:
0A01    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
0A11    75 69 20 75 70 64 61 74 65 20 62 65 67 69 6E 00 ui update begin.
0A21                          L$534:
0A21    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
0A31    75 69 20 75 70 64 61 74 65 20 64 6F 6E 65 00    ui update done.
0A40                          L$535:
0A40    68 74 74 70 3A 2F 2F 00                         http://.
0A48                          L$536:
0A48    66 69 6C 65 3A 2F 2F 00                         file://.
0A50                          L$537:
0A50    72 62 00                                        rb.
0A53                          L$538:
0A53    68 74 74 70 73 3A 2F 2F 00                      https://.
0A5C                          L$539:
0A5C    3A 2F 2F 00                                     ://.
0A60                          L$540:
0A60    72 62 00                                        rb.
0A63                          L$541:
0A63    66 69 6C 65 3A 2F 2F 00                         file://.
0A6B                          L$542:
0A6B    68 74 74 70 3A 2F 2F 00                         http://.
0A73                          L$543:
0A73    2F 2E 2F 00                                     /./.
0A77                          L$544:
0A77    2F 2E 2E 2F 00                                  /../.
0A7C                          L$545:
0A7C    3A 2F 2F 00                                     ://.
0A80                          L$546:
0A80    2F 2E 2E 2F 00                                  /../.
0A85                          L$547:
0A85    2F 2E 2E 2F 00                                  /../.
0A8A                          L$548:
0A8A    74 61 73 6B 2D 6F 70 65 6E 20 25 73 20 74 69 63 task-open %s tic
0A9A    6B 73 3D 25 6C 64 20 74 79 70 65 3D 25 64 20 75 ks=%ld type=%d u
0AAA    72 6C 3D 22 25 2E 31 32 30 73 22 00             rl="%.120s".
0AB6                          L$549:
0AB6    77 62 00                                        wb.
0AB9                          L$550:
0AB9    64 75 6D 70 2E 68 74 6D 00                      dump.htm.
0AC2                          L$551:
0AC2    6C 6F 63 61 6C 00                               local.
0AC8                          L$552:
0AC8    74 61 73 6B 2D 73 74 6F 70 20 25 73 20 74 69 63 task-stop %s tic
0AD8    6B 73 3D 25 6C 64 20 74 79 70 65 3D 25 64 20 62 ks=%ld type=%d b
0AE8    79 74 65 73 3D 25 6C 64 20 73 69 7A 65 3D 25 6C ytes=%ld size=%l
0AF8    64 20 73 74 61 74 75 73 3D 22 25 73 22 00       d status="%s".
0B06                          L$553:
0B06    67 69 66 00                                     gif.
0B0A                          L$554:
0B0A    69 6D 61 67 65 2F 67 69 66 00                   image/gif.
0B14                          L$555:
0B14    70 6E 67 00                                     png.
0B18                          L$556:
0B18    69 6D 61 67 65 2F 70 6E 67 00                   image/png.
0B22                          L$557:
0B22    6A 70 65 67 00                                  jpeg.
0B27                          L$558:
0B27    6A 70 67 00                                     jpg.
0B2B                          L$559:
0B2B    69 6D 61 67 65 2F 6A 70 65 67 00                image/jpeg.
0B36                          L$560:
0B36    68 74 6D 00                                     htm.
0B3A                          L$561:
0B3A    68 74 6D 6C 00                                  html.
0B3F                          L$562:
0B3F    74 65 78 74 2F 68 74 6D 6C 00                   text/html.
0B49                          L$563:
0B49    74 65 78 74 2F 70 6C 61 69 6E 00                text/plain.
0B54                          L$564:
0B54    74 65 78 74 2F 68 74 6D 6C 00                   text/html.
0B5E                          L$565:
0B5E    43 6F 6E 6E 65 63 74 69 6E 67 20 74 6F 20 73 65 Connecting to se
0B6E    72 76 65 72 2E 2E 2E 00                         rver....
0B76                          L$566:
0B76    4E 6F 20 55 52 4C 20 74 6F 20 64 6F 77 6E 6C 6F No URL to downlo
0B86    61 64 00                                        ad.
0B89                          L$567:
0B89    63 6F 6D 70 6C 65 74 65 20 62 79 74 65 73 3D 25 complete bytes=%
0B99    6C 64 20 74 69 63 6B 73 3D 25 6C 64 20 6D 73 3D ld ticks=%ld ms=
0BA9    25 6C 64 00                                     %ld.
0BAD                          L$568:
0BAD    62 65 67 69 6E 20 62 79 74 65 73 3D 25 6C 64 20 begin bytes=%ld 
0BBD    62 75 6C 6B 70 75 6D 70 3D 25 6C 75 00          bulkpump=%lu.
0BCA                          L$569:
0BCA    65 6E 64 20 62 79 74 65 73 3D 25 6C 64 00       end bytes=%ld.
0BD8                          L$570:
0BD8    6C 6F 63 61 6C 00                               local.
0BDE                          L$571:
0BDE    72 65 61 64 2D 7A 65 72 6F 20 74 61 73 6B 3D 25 read-zero task=%
0BEE    73 20 74 69 63 6B 73 3D 25 6C 64 20 62 79 74 65 s ticks=%ld byte
0BFE    73 3D 25 6C 64 20 73 74 61 74 75 73 3D 22 25 73 s=%ld status="%s
0C0E    22 20 74 61 72 67 65 74 3D 25 70 00             " target=%p.
0C1A                          L$572:
0C1A    72 65 61 64 2D 7A 65 72 6F 20 74 61 73 6B 3D 25 read-zero task=%
0C2A    73 20 74 69 63 6B 73 3D 25 6C 64 20 62 79 74 65 s ticks=%ld byte
0C3A    73 3D 25 6C 64 20 73 74 61 74 75 73 3D 22 25 73 s=%ld status="%s
0C4A    22 00                                           ".
0C4C                          L$573:
0C4C    64 6F 77 6E 6C 6F 61 64 20 74 69 63 6B 73 3D 25 download ticks=%
0C5C    6C 64 20 6D 73 3D 25 6C 64 20 73 61 6D 70 6C 65 ld ms=%ld sample
0C6C    54 69 63 6B 73 3D 25 6C 64 20 73 61 6D 70 6C 65 Ticks=%ld sample
0C7C    4D 73 3D 25 6C 64 20 62 79 74 65 73 3D 25 6C 64 Ms=%ld bytes=%ld
0C8C    20 73 61 6D 70 6C 65 3D 25 6C 64 20 72 65 61 64  sample=%ld read
0C9C    73 3D 25 6C 75 20 7A 65 72 6F 3D 25 6C 75 20 70 s=%lu zero=%lu p
0CAC    75 6D 70 73 3D 25 6C 75 20 62 75 6C 6B 70 75 6D umps=%lu bulkpum
0CBC    70 3D 25 6C 75 00                               p=%lu.
0CC2                          L$574:
0CC2    6C 6F 63 61 6C 00                               local.
0CC8                          L$575:
0CC8    6E 6F 2D 72 65 71 75 65 73 74 00                no-request.
0CD3                          L$576:
0CD3    69 64 6C 65 00                                  idle.
0CD8                          L$577:
0CD8    00                                              .
0CD9                          L$578:
0CD9    74 61 73 6B 20 25 73 20 74 69 63 6B 73 3D 25 6C task %s ticks=%l
0CE9    64 20 73 74 61 74 75 73 3D 25 64 20 74 65 78 74 d status=%d text
0CF9    3D 22 25 73 22 20 62 79 74 65 73 3D 25 6C 64 20 ="%s" bytes=%ld 
0D09    73 69 7A 65 3D 25 6C 64 20 68 61 73 3D 25 64 20 size=%ld has=%d 
0D19    62 75 73 79 3D 25 64 20 64 6F 6E 65 3D 25 64 20 busy=%d done=%d 
0D29    72 65 71 75 65 73 74 65 64 3D 25 64 20 74 61 72 requested=%d tar
0D39    67 65 74 3D 25 70 20 75 72 6C 3D 22 25 2E 39 36 get=%p url="%.96
0D49    73 22 00                                        s".
0D4C                          L$579:
0D4C    6C 6F 6F 70 20 74 69 63 6B 73 3D 25 6C 64 20 70 loop ticks=%ld p
0D5C    61 67 65 42 75 73 79 3D 25 64 20 70 61 67 65 48 ageBusy=%d pageH
0D6C    61 73 3D 25 64 20 63 6F 6E 74 65 6E 74 42 75 73 as=%d contentBus
0D7C    79 3D 25 64 20 63 6F 6E 74 65 6E 74 48 61 73 3D y=%d contentHas=
0D8C    25 64 20 72 65 71 75 65 73 74 65 64 3D 25 64 20 %d requested=%d 
0D9C    70 61 72 73 65 72 46 69 6E 69 73 68 65 64 3D 25 parserFinished=%
0DAC    64 20 6C 61 79 6F 75 74 46 69 6E 69 73 68 65 64 d layoutFinished
0DBC    3D 25 64 20 72 65 6E 64 65 72 69 6E 67 3D 25 64 =%d rendering=%d
0DCC    20 74 61 72 67 65 74 3D 25 70 20 62 75 6C 6B 3D  target=%p bulk=
0DDC    25 64 00                                        %d.
0DDF                          L$580:
0DDF    45 72 72 6F 72 00                               Error.
0DE5                          L$581:
0DE5    3C 68 74 6D 6C 3E 00                            <html>.
0DEC                          L$582:
0DEC    3C 68 31 3E 45 72 72 6F 72 20 6C 6F 61 64 69 6E <h1>Error loadin
0DFC    67 20 70 61 67 65 3C 2F 68 31 3E 00             g page</h1>.
0E08                          L$583:
0E08    3C 68 72 3E 00                                  <hr>.
0E0D                          L$584:
0E0D    3C 2F 68 74 6D 6C 3E 00                         </html>.
0E15                          L$585:
0E15    48 54 54 50 53 20 75 6E 73 75 70 70 6F 72 74 65 HTTPS unsupporte
0E25    64 00                                           d.
0E27                          L$586:
0E27    3C 68 74 6D 6C 3E 00                            <html>.
0E2E                          L$587:
0E2E    3C 68 31 3E 48 54 54 50 53 20 75 6E 73 75 70 70 <h1>HTTPS unsupp
0E3E    6F 72 74 65 64 3C 2F 68 31 3E 00                orted</h1>.
0E49                          L$588:
0E49    3C 68 72 3E 00                                  <hr>.
0E4E                          L$589:
0E4E    53 6F 72 72 79 20 74 68 69 73 20 62 72 6F 77 73 Sorry this brows
0E5E    65 72 20 64 6F 65 73 20 6E 6F 74 20 73 75 70 70 er does not supp
0E6E    6F 72 74 20 48 54 54 50 53 21 3C 62 72 3E 00    ort HTTPS!<br>.
0E7D                          L$590:
0E7D    3C 61 20 68 72 65 66 3D 22 00                   <a href=".
0E87                          L$591:
0E87    22 3E 56 69 73 69 74 20 74 68 69 73 20 73 69 74 ">Visit this sit
0E97    65 20 76 69 61 20 46 72 6F 67 46 69 6E 64 3C 2F e via FrogFind</
0EA7    61 3E 00                                        a>.
0EAA                          L$592:
0EAA    3C 2F 68 74 6D 6C 3E 00                         </html>.
0EB2                          L$593:
0EB2    3C 68 74 6D 6C 3E 3C 62 6F 64 79 3E 3C 63 65 6E <html><body><cen
0EC2    74 65 72 3E 00                                  ter>.
0EC7                          L$594:
0EC7    3C 68 31 3E 44 6F 77 6E 6C 6F 61 64 69 6E 67 3C <h1>Downloading<
0ED7    2F 68 31 3E 00                                  /h1>.
0EDC                          L$595:
0EDC    3C 68 72 3E 00                                  <hr>.
0EE1                          L$596:
0EE1    3C 62 72 3E 20 74 6F 20 00                      <br> to .
0EEA                          L$597:
0EEA    3C 68 72 3E 00                                  <hr>.
0EEF                          L$598:
0EEF    3C 66 6F 72 6D 20 61 63 74 69 6F 6E 3D 22 63 61 <form action="ca
0EFF    6E 63 65 6C 3A 2F 2F 22 3E 00                   ncel://">.
0F09                          L$599:
0F09    3C 69 6E 70 75 74 20 74 79 70 65 3D 22 62 75 74 <input type="but
0F19    74 6F 6E 22 20 76 61 6C 75 65 3D 22 43 61 6E 63 ton" value="Canc
0F29    65 6C 22 2F 3E 00                               el"/>.
0F2F                          L$600:
0F2F    3C 2F 66 6F 72 6D 3E 00                         </form>.
0F37                          L$601:
0F37    3C 2F 63 65 6E 74 65 72 3E 3C 2F 62 6F 64 79 3E </center></body>
0F47    3C 2F 68 74 6D 6C 3E 00                         </html>.
0F4F                          L$602:
0F4F    3C 68 74 6D 6C 3E 3C 62 6F 64 79 3E 3C 63 65 6E <html><body><cen
0F5F    74 65 72 3E 00                                  ter>.
0F64                          L$603:
0F64    3C 68 31 3E 44 6F 20 79 6F 75 20 77 61 6E 74 20 <h1>Do you want 
0F74    74 6F 20 64 6F 77 6E 6C 6F 61 64 20 74 68 69 73 to download this
0F84    20 66 69 6C 65 3F 3C 2F 68 31 3E 00              file?</h1>.
0F90                          L$604:
0F90    3C 68 72 3E 00                                  <hr>.
0F95                          L$605:
0F95    3C 62 72 3E 3C 62 3E 43 6F 6E 74 65 6E 74 20 74 <br><b>Content t
0FA5    79 70 65 3A 20 00                               ype: .
0FAB                          L$606:
0FAB    3C 62 72 3E 53 69 7A 65 3A 20 00                <br>Size: .
0FB6                          L$607:
0FB6    25 64 20 62 79 74 65 73 00                      %d bytes.
0FBF                          L$608:
0FBF    25 64 20 4B 42 00                               %d KB.
0FC5                          L$609:
0FC5    25 64 20 4D 42 00                               %d MB.
0FCB                          L$610:
0FCB    3C 2F 62 3E 3C 68 72 3E 00                      </b><hr>.
0FD4                          L$611:
0FD4    3C 66 6F 72 6D 20 61 63 74 69 6F 6E 3D 22 64 6F <form action="do
0FE4    77 6E 6C 6F 61 64 3A 2F 2F 22 3E 00             wnload://">.
0FF0                          L$612:
0FF0    3C 69 6E 70 75 74 20 6E 61 6D 65 3D 22 70 61 74 <input name="pat
1000    68 22 20 74 79 70 65 3D 22 74 65 78 74 22 20 77 h" type="text" w
1010    69 64 74 68 3D 22 37 35 25 22 20 76 61 6C 75 65 idth="75%" value
1020    3D 22 00                                        =".
1023                          L$613:
1023    43 61 6E 27 74 20 67 65 74 20 63 75 72 72 65 6E Can't get curren
1033    74 20 70 61 74 68 3A 20 00                      t path: .
103C                          L$614:
103C    5C 00                                           \.
103E                          L$615:
103E    22 2F 3E 3C 62 72 3E 00                         "/><br>.
1046                          L$616:
1046    3C 62 72 3E 00                                  <br>.
104B                          L$617:
104B    3C 69 6E 70 75 74 20 74 79 70 65 3D 22 62 75 74 <input type="but
105B    74 6F 6E 22 20 76 61 6C 75 65 3D 22 44 6F 77 6E ton" value="Down
106B    6C 6F 61 64 22 2F 3E 00                         load"/>.
1073                          L$618:
1073    3C 2F 66 6F 72 6D 3E 00                         </form>.
107B                          L$619:
107B    3C 2F 63 65 6E 74 65 72 3E 3C 2F 62 6F 64 79 3E </center></body>
108B    3C 2F 68 74 6D 6C 3E 00                         </html>.
1093                          L$620:
1093    43 68 6F 6F 73 65 20 64 6F 77 6E 6C 6F 61 64 20 Choose download 
10A3    70 61 74 68 00                                  path.
10A8                          L$621:
10A8    77 62 00                                        wb.
10AB                          L$622:
10AB    43 6F 6E 6E 65 63 74 69 6E 67 20 74 6F 20 73 65 Connecting to se
10BB    72 76 65 72 2E 2E 2E 00                         rver....
10C3                          L$623:
10C3    44 6F 77 6E 6C 6F 61 64 20 63 61 6E 63 65 6C 6C Download cancell
10D3    65 64 00                                        ed.
10D6                          L$624:
10D6    68 74 74 70 3A 2F 2F 66 72 6F 67 66 69 6E 64 2E http://frogfind.
10E6    63 6F 6D 2F 72 65 61 64 2E 70 68 70 3F 61 3D 00 com/read.php?a=.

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
0012    75 04                     JNE         L$625 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$626 
0018                          L$625:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$627 
0026                          L$626:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$627:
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
0012    75 04                     JNE         L$628 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$629 
0018                          L$628:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$630 
0026                          L$629:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$630:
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
			App_TEXT		00001FC5
bool far LoadTask::IsBusy()
			App_TEXT		00001F7A
bool far LoadTask::IsDownloadComplete()
			App_TEXT		0000232C
bool far LoadTask::NeedsNetworkIdle()
			App_TEXT		00001F99
char const far * far LoadTask::GetContentType()
			App_TEXT		000021F2
char const far * far LoadTask::GetURL()
			App_TEXT		00001F4E
far App::App()		App_TEXT		000004C3
far App::~App()		App_TEXT		000006A8
int unsigned far LoadTask::GetContent( char far *, int unsigned )
			App_TEXT		00002024
long far LoadTask::GetBytesDownloaded()
			App_TEXT		000022F5
long far LoadTask::GetContentSize()
			App_TEXT		000022BE
void far App::AddPageHistoryEntry( char const far * )
			App_TEXT		0000245A
void far App::BeginFileDownload( char const far * )
			App_TEXT		0000369D
void far App::CancelFileDownload()
			App_TEXT		0000372B
void far App::DownloadURL( char const far * )
			App_TEXT		00002543
void far App::FinishFileDownload()
			App_TEXT		000025C8
void far App::HandleEmptyRead( char const far *, LoadTask far &, long unsigned far &, bool )
			App_TEXT		00002925
void far App::LoadImageNodeContent( Node far * )
			App_TEXT		00003191
void far App::LogLoadTaskNetStats( char const far *, LoadTask far &, bool )
			App_TEXT		00002BA5
void far App::LogZeroReadNetStats( char const far *, LoadTask far &, long unsigned far &, bool )
			App_TEXT		00002835
void far App::MaybeLogBulkTransferStats( bool )
			App_TEXT		00002A5D
void far App::MaybeLogLoopNetStats( bool )
			App_TEXT		00002E1A
void far App::NextPage()App_TEXT		00003112
void far App::OpenURL( HTTPRequest::RequestType, char const far *, HTTPOptions far * )
			App_TEXT		00002428
void far App::PreviousPage()
			App_TEXT		000030D1
void far App::PumpBulkTransfer()
			App_TEXT		00002801
void far App::ReloadPage()
			App_TEXT		00003170
void far App::RequestNewPage( HTTPRequest::RequestType, char const far *, HTTPOptions far * )
			App_TEXT		0000239A
void far App::ResetPage()
			App_TEXT		000006B7
void far App::Run( int, char far * far * )
			App_TEXT		00000708
void far App::SetBulkTransferActive( bool )
			App_TEXT		000026D7
void far App::ShowDownloadDialogPage()
			App_TEXT		0000334E
void far App::ShowDownloadProgressPage( char const far * )
			App_TEXT		00003295
void far App::ShowErrorPage( char const far * )
			App_TEXT		00002EFB
void far App::ShowNoHTTPSPage()
			App_TEXT		00002FB6
void far App::ShowRequestedDownloadDialogPage()
			App_TEXT		0000361A
void far App::StopLoad()App_TEXT		0000259D
void far App::UpdateIdleNetwork()
			App_TEXT		000029C0
void far LoadTask::Load( HTTPRequest::RequestType, char const far *, HTTPOptions far * )
			App_TEXT		0000192A
void far LoadTask::Stop()
			App_TEXT		00001D5F
void far VideoDriver::InvertVideoOutput()
			App_TEXT		000031E8
