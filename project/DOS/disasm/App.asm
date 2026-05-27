Module: F:\DOS\MICROWEB\dev\src\App.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: App_TEXT BYTE USE16 00003B64 bytes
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
0022    B8 00 00                  MOV         AX,offset L$458 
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
0045    B8 06 00                  MOV         AX,offset L$459 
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
005D    B8 0D 00                  MOV         AX,offset L$460 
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
00DD    B8 14 00                  MOV         AX,offset L$461 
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
00FF    B8 1D 00                  MOV         AX,offset L$462 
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
0168    B8 23 00                  MOV         AX,offset L$463 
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
01B3    B8 2F 00                  MOV         AX,offset L$464 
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
01CF    B8 3D 00                  MOV         AX,offset L$465 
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
029E    B8 40 00                  MOV         AX,offset L$466 
02A1    50                        PUSH        AX 
02A2    FF 76 E6                  PUSH        word ptr -0x1a[BP] 
02A5    FF 76 E8                  PUSH        word ptr -0x18[BP] 
02A8    FF 76 EA                  PUSH        word ptr -0x16[BP] 
02AB    9A 00 00 00 00            CALL        snprintf_ 
02B0    83 C4 1A                  ADD         SP,0x001a 
02B3    E9 5A FE                  JMP         L$8 
02B6                          void far UpdateNetworkStatusTaskActivity( LoadTask far &, bool far &, bool far & ):
02B6    56                        PUSH        SI 
02B7    57                        PUSH        DI 
02B8    55                        PUSH        BP 
02B9    89 E5                     MOV         BP,SP 
02BB    50                        PUSH        AX 
02BC    50                        PUSH        AX 
02BD    89 C6                     MOV         SI,AX 
02BF    89 56 FC                  MOV         word ptr -0x4[BP],DX 
02C2    89 4E FE                  MOV         word ptr -0x2[BP],CX 
02C5    8B 7E 08                  MOV         DI,word ptr 0x8[BP] 
02C8    8E DA                     MOV         DS,DX 
02CA    80 BC 00 02 01            CMP         byte ptr 0x200[SI],0x01 
02CF    75 5D                     JNE         L$25 
02D1    8B 84 02 02               MOV         AX,word ptr 0x202[SI] 
02D5    8B 94 04 02               MOV         DX,word ptr 0x204[SI] 
02D9    85 D2                     TEST        DX,DX 
02DB    75 04                     JNE         L$18 
02DD    85 C0                     TEST        AX,AX 
02DF    74 4D                     JE          L$25 
02E1                          L$18:
02E1    9A 00 00 00 00            CALL        bool far HTTPRequest::IsSending() const 
02E6    84 C0                     TEST        AL,AL 
02E8    74 02                     JE          L$19 
02EA    B0 01                     MOV         AL,0x01 
02EC                          L$19:
02EC    88 C1                     MOV         CL,AL 
02EE    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
02F1    8B 84 02 02               MOV         AX,word ptr 0x202[SI] 
02F5    8B 94 04 02               MOV         DX,word ptr 0x204[SI] 
02F9    9A 00 00 00 00            CALL        bool far HTTPRequest::IsReceiving() const 
02FE    84 C0                     TEST        AL,AL 
0300    74 02                     JE          L$20 
0302    B0 01                     MOV         AL,0x01 
0304                          L$20:
0304    88 C4                     MOV         AH,AL 
0306    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0309    8A 07                     MOV         AL,byte ptr [BX] 
030B    84 C0                     TEST        AL,AL 
030D    75 04                     JNE         L$21 
030F    84 C9                     TEST        CL,CL 
0311    74 02                     JE          L$22 
0313                          L$21:
0313    B0 01                     MOV         AL,0x01 
0315                          L$22:
0315    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0318    88 07                     MOV         byte ptr [BX],AL 
031A    8E 5E 0A                  MOV         DS,word ptr 0xa[BP] 
031D    8A 05                     MOV         AL,byte ptr [DI] 
031F    84 C0                     TEST        AL,AL 
0321    75 04                     JNE         L$23 
0323    84 E4                     TEST        AH,AH 
0325    74 02                     JE          L$24 
0327                          L$23:
0327    B0 01                     MOV         AL,0x01 
0329                          L$24:
0329    8E 5E 0A                  MOV         DS,word ptr 0xa[BP] 
032C    88 05                     MOV         byte ptr [DI],AL 
032E                          L$25:
032E    89 EC                     MOV         SP,BP 
0330    5D                        POP         BP 
0331    5F                        POP         DI 
0332    5E                        POP         SI 
0333    C2 04 00                  RET         0x0004 
0336                          long far GetNetworkStatusTaskBytes( LoadTask far & ):
0336    53                        PUSH        BX 
0337    89 C3                     MOV         BX,AX 
0339    8E DA                     MOV         DS,DX 
033B    80 BF 00 02 01            CMP         byte ptr 0x200[BX],0x01 
0340    75 06                     JNE         L$26 
0342    0E                        PUSH        CS 
0343    E8 00 00                  CALL        long far LoadTask::GetBytesDownloaded() 
0346    5B                        POP         BX 
0347    C3                        RET         
0348                          L$26:
0348    31 C0                     XOR         AX,AX 
034A    31 D2                     XOR         DX,DX 
034C    5B                        POP         BX 
034D    C3                        RET         

Routine Size: 846 bytes,    Routine Base: App_TEXT + 0000

034E                          void far App::GetNetworkStatusBarInfo( long far &, bool far &, bool far & ):
034E    56                        PUSH        SI 
034F    57                        PUSH        DI 
0350    55                        PUSH        BP 
0351    89 E5                     MOV         BP,SP 
0353    83 EC 10                  SUB         SP,0x0010 
0356    89 C6                     MOV         SI,AX 
0358    89 56 FE                  MOV         word ptr -0x2[BP],DX 
035B    89 DF                     MOV         DI,BX 
035D    89 4E FC                  MOV         word ptr -0x4[BP],CX 
0360    05 E0 1F                  ADD         AX,0x1fe0 
0363    89 46 F0                  MOV         word ptr -0x10[BP],AX 
0366    E8 00 00                  CALL        long far GetNetworkStatusTaskBytes( LoadTask far & ) 
0369    89 46 F6                  MOV         word ptr -0xa[BP],AX 
036C    89 56 F2                  MOV         word ptr -0xe[BP],DX 
036F    89 F0                     MOV         AX,SI 
0371    05 F8 21                  ADD         AX,0x21f8 
0374    89 46 F4                  MOV         word ptr -0xc[BP],AX 
0377    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
037A    E8 00 00                  CALL        long far GetNetworkStatusTaskBytes( LoadTask far & ) 
037D    89 46 F8                  MOV         word ptr -0x8[BP],AX 
0380    89 56 FA                  MOV         word ptr -0x6[BP],DX 
0383    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
0386    C6 07 00                  MOV         byte ptr [BX],0x00 
0389    C5 5E 0E                  LDS         BX,dword ptr 0xe[BP] 
038C    C6 07 00                  MOV         byte ptr [BX],0x00 
038F    1E                        PUSH        DS 
0390    53                        PUSH        BX 
0391    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
0394    8B 4E 0C                  MOV         CX,word ptr 0xc[BP] 
0397    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
039A    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
039D    E8 00 00                  CALL        void far UpdateNetworkStatusTaskActivity( LoadTask far &, bool far &, bool far & ) 
03A0    FF 76 10                  PUSH        word ptr 0x10[BP] 
03A3    FF 76 0E                  PUSH        word ptr 0xe[BP] 
03A6    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
03A9    8B 4E 0C                  MOV         CX,word ptr 0xc[BP] 
03AC    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
03AF    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
03B2    E8 00 00                  CALL        void far UpdateNetworkStatusTaskActivity( LoadTask far &, bool far &, bool far & ) 
03B5    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
03B8    8B 84 2E 26               MOV         AX,word ptr 0x262e[SI] 
03BC    03 46 F6                  ADD         AX,word ptr -0xa[BP] 
03BF    8B 94 30 26               MOV         DX,word ptr 0x2630[SI] 
03C3    13 56 F2                  ADC         DX,word ptr -0xe[BP] 
03C6    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
03C9    01 C3                     ADD         BX,AX 
03CB    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
03CE    89 1D                     MOV         word ptr [DI],BX 
03D0    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
03D3    11 D0                     ADC         AX,DX 
03D5    89 45 02                  MOV         word ptr 0x2[DI],AX 
03D8    89 EC                     MOV         SP,BP 
03DA    5D                        POP         BP 
03DB    5F                        POP         DI 
03DC    5E                        POP         SI 
03DD    CA 08 00                  RETF        0x0008 
03E0                          int unsigned far ParseLinearAllocatorChunkSize( char const far * ):
03E0                          long unsigned far ParseByteSize( char const far * ):
03E0    53                        PUSH        BX 
03E1    51                        PUSH        CX 
03E2    56                        PUSH        SI 
03E3    57                        PUSH        DI 
03E4    55                        PUSH        BP 
03E5    89 E5                     MOV         BP,SP 
03E7    50                        PUSH        AX 
03E8    50                        PUSH        AX 
03E9    89 C6                     MOV         SI,AX 
03EB    89 D7                     MOV         DI,DX 
03ED    85 D2                     TEST        DX,DX 
03EF    75 04                     JNE         L$27 
03F1    85 C0                     TEST        AX,AX 
03F3    74 07                     JE          L$28 
03F5                          L$27:
03F5    8E DA                     MOV         DS,DX 
03F7    80 3C 00                  CMP         byte ptr [SI],0x00 
03FA    75 06                     JNE         L$29 
03FC                          L$28:
03FC    31 C0                     XOR         AX,AX 
03FE    31 D2                     XOR         DX,DX 
0400    EB 49                     JMP         L$34 
0402                          L$29:
0402    31 C0                     XOR         AX,AX 
0404    89 46 FC                  MOV         word ptr -0x4[BP],AX 
0407    89 46 FE                  MOV         word ptr -0x2[BP],AX 
040A    B8 0A 00                  MOV         AX,0x000a 
040D    50                        PUSH        AX 
040E    8C D1                     MOV         CX,SS 
0410    8D 5E FC                  LEA         BX,-0x4[BP] 
0413    89 F0                     MOV         AX,SI 
0415    9A 00 00 00 00            CALL        strtoul_ 
041A    89 D3                     MOV         BX,DX 
041C    09 C3                     OR          BX,AX 
041E    74 DC                     JE          L$28 
0420    83 7E FE 00               CMP         word ptr -0x2[BP],0x0000 
0424    75 06                     JNE         L$30 
0426    83 7E FC 00               CMP         word ptr -0x4[BP],0x0000 
042A    74 0D                     JE          L$31 
042C                          L$30:
042C    C5 76 FC                  LDS         SI,dword ptr -0x4[BP] 
042F    80 3C 6B                  CMP         byte ptr [SI],0x6b 
0432    74 0E                     JE          L$32 
0434    80 3C 4B                  CMP         byte ptr [SI],0x4b 
0437    74 09                     JE          L$32 
0439                          L$31:
0439    85 D2                     TEST        DX,DX 
043B    75 0E                     JNE         L$34 
043D    3D 40 00                  CMP         AX,0x0040 
0440    77 09                     JA          L$34 
0442                          L$32:
0442    B9 0A 00                  MOV         CX,0x000a 
0445                          L$33:
0445    D1 E0                     SHL         AX,0x01 
0447    D1 D2                     RCL         DX,0x01 
0449    E2 FA                     LOOP        L$33 
044B                          L$34:
044B    89 EC                     MOV         SP,BP 
044D    5D                        POP         BP 
044E    5F                        POP         DI 
044F                          L$35:
044F    5E                        POP         SI 
0450    59                        POP         CX 
0451    5B                        POP         BX 
0452    C3                        RET         
0453                          bool far IsCommandLineArg( char const far *, char const far * ):
0453    56                        PUSH        SI 
0454    89 C6                     MOV         SI,AX 
0456    85 D2                     TEST        DX,DX 
0458    75 04                     JNE         L$36 
045A    85 C0                     TEST        AX,AX 
045C    74 31                     JE          L$42 
045E                          L$36:
045E    85 C9                     TEST        CX,CX 
0460    75 04                     JNE         L$37 
0462    85 DB                     TEST        BX,BX 
0464    74 29                     JE          L$42 
0466                          L$37:
0466    8E DA                     MOV         DS,DX 
0468    8A 04                     MOV         AL,byte ptr [SI] 
046A    3C 2D                     CMP         AL,0x2d 
046C    74 04                     JE          L$38 
046E    3C 2F                     CMP         AL,0x2f 
0470    75 01                     JNE         L$39 
0472                          L$38:
0472    46                        INC         SI 
0473                          L$39:
0473    8E D9                     MOV         DS,CX 
0475    8A 07                     MOV         AL,byte ptr [BX] 
0477    3C 2D                     CMP         AL,0x2d 
0479    74 04                     JE          L$40 
047B    3C 2F                     CMP         AL,0x2f 
047D    75 01                     JNE         L$41 
047F                          L$40:
047F    43                        INC         BX 
0480                          L$41:
0480    89 F0                     MOV         AX,SI 
0482    9A 00 00 00 00            CALL        stricmp_ 
0487    85 C0                     TEST        AX,AX 
0489    75 04                     JNE         L$42 
048B    B0 01                     MOV         AL,0x01 
048D    5E                        POP         SI 
048E    C3                        RET         
048F                          L$42:
048F    30 C0                     XOR         AL,AL 
0491    5E                        POP         SI 
0492    C3                        RET         
0493                          void far NetworkStatsReset():
0493    53                        PUSH        BX 
0494    51                        PUSH        CX 
0495    52                        PUSH        DX 
0496    BB 70 00                  MOV         BX,offset L$467 
0499    B9 00 00                  MOV         CX,App_DATA2 
049C    B8 72 00                  MOV         AX,offset L$468 
049F    89 CA                     MOV         DX,CX 
04A1    9A 00 00 00 00            CALL        fopen_ 
04A6    89 D1                     MOV         CX,DX 
04A8    89 C2                     MOV         DX,AX 
04AA    89 CB                     MOV         BX,CX 
04AC    85 C9                     TEST        CX,CX 
04AE    75 1C                     JNE         L$43 
04B0    85 C0                     TEST        AX,AX 
04B2    75 18                     JNE         L$43 
04B4    BB 7E 00                  MOV         BX,offset L$469 
04B7    B9 00 00                  MOV         CX,App_DATA2 
04BA    B8 80 00                  MOV         AX,offset L$470 
04BD    89 CA                     MOV         DX,CX 
04BF    9A 00 00 00 00            CALL        fopen_ 
04C4    89 C3                     MOV         BX,AX 
04C6    89 D0                     MOV         AX,DX 
04C8    89 DA                     MOV         DX,BX 
04CA    89 C3                     MOV         BX,AX 
04CC                          L$43:
04CC    85 DB                     TEST        BX,BX 
04CE    75 04                     JNE         L$44 
04D0    85 D2                     TEST        DX,DX 
04D2    74 1B                     JE          L$45 
04D4                          L$44:
04D4    B8 00 00                  MOV         AX,App_DATA2 
04D7    50                        PUSH        AX 
04D8    B8 8F 00                  MOV         AX,offset L$471 
04DB    50                        PUSH        AX 
04DC    53                        PUSH        BX 
04DD    52                        PUSH        DX 
04DE    9A 00 00 00 00            CALL        fprintf_ 
04E3    83 C4 08                  ADD         SP,0x0008 
04E6    89 D0                     MOV         AX,DX 
04E8    89 DA                     MOV         DX,BX 
04EA    9A 00 00 00 00            CALL        fclose_ 
04EF                          L$45:
04EF    5A                        POP         DX 
04F0    59                        POP         CX 
04F1    5B                        POP         BX 
04F2    C3                        RET         
04F3                          void far NetworkStatsVLog( char const far *, char far * far * ):
04F3    56                        PUSH        SI 
04F4    57                        PUSH        DI 
04F5    55                        PUSH        BP 
04F6    89 E5                     MOV         BP,SP 
04F8    50                        PUSH        AX 
04F9    52                        PUSH        DX 
04FA    53                        PUSH        BX 
04FB    51                        PUSH        CX 
04FC    BB A0 00                  MOV         BX,offset L$472 
04FF    B9 00 00                  MOV         CX,App_DATA2 
0502    B8 A2 00                  MOV         AX,offset L$473 
0505    89 CA                     MOV         DX,CX 
0507    9A 00 00 00 00            CALL        fopen_ 
050C    89 C7                     MOV         DI,AX 
050E    89 D6                     MOV         SI,DX 
0510    85 D2                     TEST        DX,DX 
0512    75 18                     JNE         L$46 
0514    85 C0                     TEST        AX,AX 
0516    75 14                     JNE         L$46 
0518    BB AE 00                  MOV         BX,offset L$474 
051B    B9 00 00                  MOV         CX,App_DATA2 
051E    B8 B0 00                  MOV         AX,offset L$475 
0521    89 CA                     MOV         DX,CX 
0523    9A 00 00 00 00            CALL        fopen_ 
0528    89 C7                     MOV         DI,AX 
052A    89 D6                     MOV         SI,DX 
052C                          L$46:
052C    85 F6                     TEST        SI,SI 
052E    75 04                     JNE         L$47 
0530    85 FF                     TEST        DI,DI 
0532    74 30                     JE          L$48 
0534                          L$47:
0534    FF 76 F8                  PUSH        word ptr -0x8[BP] 
0537    FF 76 FA                  PUSH        word ptr -0x6[BP] 
053A    8B 5E FE                  MOV         BX,word ptr -0x2[BP] 
053D    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
0540    89 F8                     MOV         AX,DI 
0542    89 F2                     MOV         DX,SI 
0544    9A 00 00 00 00            CALL        vfprintf_ 
0549    B8 00 00                  MOV         AX,App_DATA2 
054C    50                        PUSH        AX 
054D    B8 BF 00                  MOV         AX,offset L$476 
0550    50                        PUSH        AX 
0551    56                        PUSH        SI 
0552    57                        PUSH        DI 
0553    9A 00 00 00 00            CALL        fprintf_ 
0558    83 C4 08                  ADD         SP,0x0008 
055B    89 F8                     MOV         AX,DI 
055D    89 F2                     MOV         DX,SI 
055F    9A 00 00 00 00            CALL        fclose_ 
0564                          L$48:
0564    89 EC                     MOV         SP,BP 
0566    5D                        POP         BP 
0567    5F                        POP         DI 
0568    5E                        POP         SI 
0569    C3                        RET         

Routine Size: 540 bytes,    Routine Base: App_TEXT + 034E

056A                          void far App::LogNetworkStats( char const far *, ... ):
056A    53                        PUSH        BX 
056B    51                        PUSH        CX 
056C    52                        PUSH        DX 
056D    55                        PUSH        BP 
056E    89 E5                     MOV         BP,SP 
0570    50                        PUSH        AX 
0571    50                        PUSH        AX 
0572    8D 5E 10                  LEA         BX,0x10[BP] 
0575    89 5E FC                  MOV         word ptr -0x4[BP],BX 
0578    8C 56 FE                  MOV         word ptr -0x2[BP],SS 
057B    8C D1                     MOV         CX,SS 
057D    8D 5E FC                  LEA         BX,-0x4[BP] 
0580    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
0583    8B 56 0E                  MOV         DX,word ptr 0xe[BP] 
0586    E8 00 00                  CALL        void far NetworkStatsVLog( char const far *, char far * far * ) 
0589    31 C0                     XOR         AX,AX 
058B    89 46 FC                  MOV         word ptr -0x4[BP],AX 
058E    89 46 FE                  MOV         word ptr -0x2[BP],AX 
0591    89 EC                     MOV         SP,BP 
0593    5D                        POP         BP 
0594    5A                        POP         DX 
0595    59                        POP         CX 
0596    5B                        POP         BX 
0597    CB                        RETF        
0598                          void far NetworkStatsLog( char const far *, ... ):
0598    53                        PUSH        BX 
0599    51                        PUSH        CX 
059A    52                        PUSH        DX 
059B    55                        PUSH        BP 
059C    89 E5                     MOV         BP,SP 
059E    50                        PUSH        AX 
059F    50                        PUSH        AX 
05A0    8D 5E 0E                  LEA         BX,0xe[BP] 
05A3    89 5E FC                  MOV         word ptr -0x4[BP],BX 
05A6    8C 56 FE                  MOV         word ptr -0x2[BP],SS 
05A9    8C D1                     MOV         CX,SS 
05AB    8D 5E FC                  LEA         BX,-0x4[BP] 
05AE    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
05B1    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
05B4    E8 00 00                  CALL        void far NetworkStatsVLog( char const far *, char far * far * ) 
05B7    31 C0                     XOR         AX,AX 
05B9    89 46 FC                  MOV         word ptr -0x4[BP],AX 
05BC    89 46 FE                  MOV         word ptr -0x2[BP],AX 
05BF    89 EC                     MOV         SP,BP 
05C1    5D                        POP         BP 
05C2    E9 2A FF                  JMP         L$45 
05C5                          char const far * far NetworkStatsTaskName( LoadTask far * ):
05C5    53                        PUSH        BX 
05C6    51                        PUSH        CX 
05C7    56                        PUSH        SI 
05C8    36 8B 0E 00 00            MOV         CX,word ptr SS:App far * far App::app 
05CD    36 8B 1E 02 00            MOV         BX,word ptr SS:App far * far App::app+0x2 
05D2    89 CE                     MOV         SI,CX 
05D4    81 C6 E0 1F               ADD         SI,0x1fe0 
05D8    39 DA                     CMP         DX,BX 
05DA    75 09                     JNE         L$49 
05DC    39 F0                     CMP         AX,SI 
05DE    75 05                     JNE         L$49 
05E0    B8 C1 00                  MOV         AX,offset L$477 
05E3    EB 14                     JMP         L$51 
05E5                          L$49:
05E5    81 C1 F8 21               ADD         CX,0x21f8 
05E9    39 DA                     CMP         DX,BX 
05EB    75 09                     JNE         L$50 
05ED    39 C8                     CMP         AX,CX 
05EF    75 05                     JNE         L$50 
05F1    B8 C6 00                  MOV         AX,offset L$478 
05F4    EB 03                     JMP         L$51 
05F6                          L$50:
05F6    B8 CE 00                  MOV         AX,offset L$479 
05F9                          L$51:
05F9    BA 00 00                  MOV         DX,App_DATA2 
05FC    E9 50 FE                  JMP         L$35 
05FF                          void far PumpNetwork():
05FF    53                        PUSH        BX 
0600    52                        PUSH        DX 
0601    56                        PUSH        SI 
0602    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
0606    24 01                     AND         AL,0x01 
0608    75 27                     JNE         L$53 
060A    36 C5 1E 00 00            LDS         BX,dword ptr SS:App far * far App::app 
060F    80 BF 12 24 00            CMP         byte ptr 0x2412[BX],0x00 
0614    75 1B                     JNE         L$53 
0616    36 8B 1E 00 00            MOV         BX,word ptr SS:NetworkDriver far * far Platform::network 
061B    36 8B 16 02 00            MOV         DX,word ptr SS:NetworkDriver far * far Platform::network+0x2 
0620    85 D2                     TEST        DX,DX 
0622    75 04                     JNE         L$52 
0624    85 DB                     TEST        BX,BX 
0626    74 09                     JE          L$53 
0628                          L$52:
0628    8E DA                     MOV         DS,DX 
062A    C5 37                     LDS         SI,dword ptr [BX] 
062C    89 D8                     MOV         AX,BX 
062E    FF 5C 08                  CALL        dword ptr 0x8[SI] 
0631                          L$53:
0631    5E                        POP         SI 
0632    5A                        POP         DX 
0633    5B                        POP         BX 
0634    C3                        RET         

Routine Size: 203 bytes,    Routine Base: App_TEXT + 056A

0635                          void far App::DebugPumpNetwork():
0635    53                        PUSH        BX 
0636    51                        PUSH        CX 
0637    89 C1                     MOV         CX,AX 
0639    89 D3                     MOV         BX,DX 
063B    E8 00 00                  CALL        void far PumpNetwork() 
063E    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
0642    D0 E8                     SHR         AL,0x01 
0644    D0 E8                     SHR         AL,0x01 
0646    24 01                     AND         AL,0x01 
0648    74 2F                     JE          L$54 
064A    89 C8                     MOV         AX,CX 
064C    05 F8 21                  ADD         AX,0x21f8 
064F    0E                        PUSH        CS 
0650    E8 00 00                  CALL        bool far LoadTask::IsBusy() 
0653    30 E4                     XOR         AH,AH 
0655    50                        PUSH        AX 
0656    89 C8                     MOV         AX,CX 
0658    05 E0 1F                  ADD         AX,0x1fe0 
065B    89 DA                     MOV         DX,BX 
065D    0E                        PUSH        CS 
065E    E8 00 00                  CALL        bool far LoadTask::IsBusy() 
0661    30 E4                     XOR         AH,AH 
0663    50                        PUSH        AX 
0664    9A 00 00 00 00            CALL        clock_ 
0669    52                        PUSH        DX 
066A    50                        PUSH        AX 
066B    B8 00 00                  MOV         AX,App_DATA2 
066E    50                        PUSH        AX 
066F    B8 D3 00                  MOV         AX,offset L$480 
0672    50                        PUSH        AX 
0673    E8 00 00                  CALL        void far NetworkStatsLog( char const far *, ... ) 
0676    83 C4 0C                  ADD         SP,0x000c 
0679                          L$54:
0679    59                        POP         CX 
067A    5B                        POP         BX 
067B    CB                        RETF        

Routine Size: 71 bytes,    Routine Base: App_TEXT + 0635

067C                          far App::App():
067C    53                        PUSH        BX 
067D    51                        PUSH        CX 
067E    56                        PUSH        SI 
067F    57                        PUSH        DI 
0680    55                        PUSH        BP 
0681    89 E5                     MOV         BP,SP 
0683    50                        PUSH        AX 
0684    50                        PUSH        AX 
0685    89 C6                     MOV         SI,AX 
0687    89 56 FE                  MOV         word ptr -0x2[BP],DX 
068A    89 C3                     MOV         BX,AX 
068C    89 D1                     MOV         CX,DX 
068E    9A 00 00 00 00            CALL        far Page::Page( App far & ) 
0693    89 C6                     MOV         SI,AX 
0695    81 C6 E0 02               ADD         SI,0x02e0 
0699    89 C3                     MOV         BX,AX 
069B    89 D1                     MOV         CX,DX 
069D    89 F0                     MOV         AX,SI 
069F    9A 00 00 00 00            CALL        far PageRenderer::PageRenderer( App far & ) 
06A4    89 C3                     MOV         BX,AX 
06A6    81 EB E0 02               SUB         BX,0x02e0 
06AA    05 10 10                  ADD         AX,0x1010 
06AD    89 D1                     MOV         CX,DX 
06AF    9A 00 00 00 00            CALL        far HTMLParser::HTMLParser( Page far & ) 
06B4    89 C3                     MOV         BX,AX 
06B6    81 EB F0 12               SUB         BX,0x12f0 
06BA    05 32 0A                  ADD         AX,0x0a32 
06BD    89 D1                     MOV         CX,DX 
06BF    9A 00 00 00 00            CALL        far AppInterface::AppInterface( App far & ) 
06C4    89 D7                     MOV         DI,DX 
06C6    8E DA                     MOV         DS,DX 
06C8    89 C6                     MOV         SI,AX 
06CA    81 C6 BE 02               ADD         SI,0x02be 
06CE    C6 04 00                  MOV         byte ptr [SI],0x00 
06D1    C6 84 00 02 00            MOV         byte ptr 0x200[SI],0x00 
06D6    C7 84 02 02 00 00         MOV         word ptr 0x202[SI],0x0000 
06DC    C7 84 04 02 00 00         MOV         word ptr 0x204[SI],0x0000 
06E2    C7 84 06 02 00 00         MOV         word ptr 0x206[SI],0x0000 
06E8    C7 84 08 02 00 00         MOV         word ptr 0x208[SI],0x0000 
06EE    C7 84 0A 02 00 00         MOV         word ptr 0x20a[SI],0x0000 
06F4    C7 84 0C 02 00 00         MOV         word ptr 0x20c[SI],0x0000 
06FA    C7 84 0E 02 00 00         MOV         word ptr 0x20e[SI],0x0000 
0700    C7 84 10 02 00 00         MOV         word ptr 0x210[SI],0x0000 
0706    C7 84 12 02 00 00         MOV         word ptr 0x212[SI],0x0000 
070C    C7 84 14 02 00 00         MOV         word ptr 0x214[SI],0x0000 
0712    C6 84 16 02 00            MOV         byte ptr 0x216[SI],0x00 
0717    81 C6 18 02               ADD         SI,0x0218 
071B    C6 04 00                  MOV         byte ptr [SI],0x00 
071E    C6 84 00 02 00            MOV         byte ptr 0x200[SI],0x00 
0723    C7 84 02 02 00 00         MOV         word ptr 0x202[SI],0x0000 
0729    C7 84 04 02 00 00         MOV         word ptr 0x204[SI],0x0000 
072F    C7 84 06 02 00 00         MOV         word ptr 0x206[SI],0x0000 
0735    C7 84 08 02 00 00         MOV         word ptr 0x208[SI],0x0000 
073B    C7 84 0A 02 00 00         MOV         word ptr 0x20a[SI],0x0000 
0741    C7 84 0C 02 00 00         MOV         word ptr 0x20c[SI],0x0000 
0747    C7 84 0E 02 00 00         MOV         word ptr 0x20e[SI],0x0000 
074D    C7 84 10 02 00 00         MOV         word ptr 0x210[SI],0x0000 
0753    C7 84 12 02 00 00         MOV         word ptr 0x212[SI],0x0000 
0759    C7 84 14 02 00 00         MOV         word ptr 0x214[SI],0x0000 
075F    C6 84 16 02 00            MOV         byte ptr 0x216[SI],0x00 
0764    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0767    81 EE F8 21               SUB         SI,0x21f8 
076B    36 89 36 00 00            MOV         word ptr SS:App far * far App::app,SI 
0770    36 89 16 02 00            MOV         word ptr SS:App far * far App::app+0x2,DX 
0775    C7 84 10 24 00 00         MOV         word ptr 0x2410[SI],0x0000 
077B    C7 84 12 24 00 00         MOV         word ptr 0x2412[SI],0x0000 
0781    C7 84 14 24 00 00         MOV         word ptr 0x2414[SI],0x0000 
0787    C7 84 16 24 00 00         MOV         word ptr 0x2416[SI],0x0000 
078D    C6 84 18 24 00            MOV         byte ptr 0x2418[SI],0x00 
0792    C7 84 1E 26 00 00         MOV         word ptr 0x261e[SI],0x0000 
0798    C7 84 20 26 00 00         MOV         word ptr 0x2620[SI],0x0000 
079E    C7 84 22 26 00 00         MOV         word ptr 0x2622[SI],0x0000 
07A4    C7 84 24 26 00 00         MOV         word ptr 0x2624[SI],0x0000 
07AA    C7 84 26 26 00 00         MOV         word ptr 0x2626[SI],0x0000 
07B0    C7 84 28 26 00 00         MOV         word ptr 0x2628[SI],0x0000 
07B6    C7 84 2A 26 00 00         MOV         word ptr 0x262a[SI],0x0000 
07BC    C7 84 2C 26 00 00         MOV         word ptr 0x262c[SI],0x0000 
07C2    C7 84 2E 26 00 00         MOV         word ptr 0x262e[SI],0x0000 
07C8    C7 84 30 26 00 00         MOV         word ptr 0x2630[SI],0x0000 
07CE    C7 84 32 26 00 00         MOV         word ptr 0x2632[SI],0x0000 
07D4    C7 84 34 26 00 00         MOV         word ptr 0x2634[SI],0x0000 
07DA    C7 84 36 26 00 00         MOV         word ptr 0x2636[SI],0x0000 
07E0    C7 84 38 26 00 00         MOV         word ptr 0x2638[SI],0x0000 
07E6    C7 84 3A 26 00 00         MOV         word ptr 0x263a[SI],0x0000 
07EC    C7 84 3C 26 00 00         MOV         word ptr 0x263c[SI],0x0000 
07F2    C7 84 3E 26 FF FF         MOV         word ptr 0x263e[SI],0xffff 
07F8    C7 84 40 26 FF FF         MOV         word ptr 0x2640[SI],0xffff 
07FE    C6 84 42 26 00            MOV         byte ptr 0x2642[SI],0x00 
0803    C6 84 72 26 00            MOV         byte ptr 0x2672[SI],0x00 
0808    C7 84 A2 26 FF FF         MOV         word ptr 0x26a2[SI],0xffff 
080E    C7 84 A4 26 FF FF         MOV         word ptr 0x26a4[SI],0xffff 
0814    C7 84 A6 26 FF FF         MOV         word ptr 0x26a6[SI],0xffff 
081A    C7 84 A8 26 FF FF         MOV         word ptr 0x26a8[SI],0xffff 
0820    C7 84 AA 26 00 00         MOV         word ptr 0x26aa[SI],0x0000 
0826    C7 84 AC 26 00 00         MOV         word ptr 0x26ac[SI],0x0000 
082C    C7 84 AE 26 00 00         MOV         word ptr 0x26ae[SI],0x0000 
0832    C7 84 B0 26 00 00         MOV         word ptr 0x26b0[SI],0x0000 
0838    C7 84 B2 26 00 00         MOV         word ptr 0x26b2[SI],0x0000 
083E    C7 84 B4 26 00 00         MOV         word ptr 0x26b4[SI],0x0000 
0844    8D 84 19 24               LEA         AX,0x2419[SI] 
0848    89 46 FC                  MOV         word ptr -0x4[BP],AX 
084B    B9 00 02                  MOV         CX,0x0200 
084E    31 DB                     XOR         BX,BX 
0850    9A 00 00 00 00            CALL        memset_ 
0855    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
0858    8E DF                     MOV         DS,DI 
085A    89 84 1A 26               MOV         word ptr 0x261a[SI],AX 
085E    89 BC 1C 26               MOV         word ptr 0x261c[SI],DI 
0862    89 F0                     MOV         AX,SI 
0864    89 FA                     MOV         DX,DI 
0866                          L$55:
0866    89 EC                     MOV         SP,BP 
0868                          L$56:
0868    5D                        POP         BP 
0869                          L$57:
0869    5F                        POP         DI 
086A                          L$58:
086A    5E                        POP         SI 
086B    59                        POP         CX 
086C    5B                        POP         BX 
086D    CB                        RETF        

Routine Size: 498 bytes,    Routine Base: App_TEXT + 067C

086E                          far App::~App():
086E    36 C7 06 00 00 00 00      MOV         word ptr SS:App far * far App::app,0x0000 
0875    36 C7 06 02 00 00 00      MOV         word ptr SS:App far * far App::app+0x2,0x0000 
087C    CB                        RETF        

Routine Size: 15 bytes,    Routine Base: App_TEXT + 086E

087D                          void far App::ResetPage():
087D    53                        PUSH        BX 
087E    51                        PUSH        CX 
087F    56                        PUSH        SI 
0880    89 C3                     MOV         BX,AX 
0882    89 D1                     MOV         CX,DX 
0884    8E DA                     MOV         DS,DX 
0886    C7 87 14 24 00 00         MOV         word ptr 0x2414[BX],0x0000 
088C    C7 87 16 24 00 00         MOV         word ptr 0x2416[BX],0x0000 
0892    C6 87 13 24 00            MOV         byte ptr 0x2413[BX],0x00 
0897    9A 00 00 00 00            CALL        StylePool far & far StylePool::Get() 
089C    89 C6                     MOV         SI,AX 
089E    8E DA                     MOV         DS,DX 
08A0    8B 44 1A                  MOV         AX,word ptr 0x1a[SI] 
08A3    89 44 18                  MOV         word ptr 0x18[SI],AX 
08A6    89 D8                     MOV         AX,BX 
08A8    89 CA                     MOV         DX,CX 
08AA    9A 00 00 00 00            CALL        void far Page::Reset() 
08AF    8D 87 F0 12               LEA         AX,0x12f0[BX] 
08B3    89 CA                     MOV         DX,CX 
08B5    9A 00 00 00 00            CALL        void far HTMLParser::Reset() 
08BA    8D B7 E0 02               LEA         SI,0x2e0[BX] 
08BE    89 F0                     MOV         AX,SI 
08C0    89 CA                     MOV         DX,CX 
08C2    9A 00 00 00 00            CALL        void far PageRenderer::Reset() 
08C7    8D 87 22 1D               LEA         AX,0x1d22[BX] 
08CB    89 CA                     MOV         DX,CX 
08CD    9A 00 00 00 00            CALL        void far AppInterface::Reset() 
08D2    89 F0                     MOV         AX,SI 
08D4    89 CA                     MOV         DX,CX 
08D6    9A 00 00 00 00            CALL        void far PageRenderer::RefreshAll() 
08DB    EB 8D                     JMP         L$58 

Routine Size: 96 bytes,    Routine Base: App_TEXT + 087D

08DD                          void far App::Run( int, char far * far * ):
08DD    51                        PUSH        CX 
08DE    56                        PUSH        SI 
08DF    57                        PUSH        DI 
08E0    55                        PUSH        BP 
08E1    89 E5                     MOV         BP,SP 
08E3    81 EC D2 02               SUB         SP,0x02d2 
08E7    83 ED 7C                  SUB         BP,0x007c 
08EA    89 C6                     MOV         SI,AX 
08EC    89 56 78                  MOV         word ptr 0x78[BP],DX 
08EF    89 5E 64                  MOV         word ptr 0x64[BP],BX 
08F2    8E DA                     MOV         DS,DX 
08F4    C6 84 18 24 01            MOV         byte ptr 0x2418[SI],0x01 
08F9    31 C0                     XOR         AX,AX 
08FB    89 46 6C                  MOV         word ptr 0x6c[BP],AX 
08FE    89 46 6E                  MOV         word ptr 0x6e[BP],AX 
0901    36 80 0E 00 00 31         OR          byte ptr SS:AppConfig far App::config,0x31 
0907    36 80 26 00 00 35         AND         byte ptr SS:AppConfig far App::config,0x35 
090D    36 80 26 01 00 E0         AND         byte ptr SS:AppConfig far App::config+0x1,0xe0 
0913    36 80 0E 01 00 18         OR          byte ptr SS:AppConfig far App::config+0x1,0x18 
0919    36 A3 04 00               MOV         word ptr SS:AppConfig far App::config+0x4,AX 
091D    36 A3 06 00               MOV         word ptr SS:AppConfig far App::config+0x6,AX 
0921    36 C7 06 02 00 00 40      MOV         word ptr SS:AppConfig far App::config+0x2,0x4000 
0928    83 FB 01                  CMP         BX,0x0001 
092B    7E 08                     JLE         L$59 
092D    C7 46 74 01 00            MOV         word ptr 0x74[BP],0x0001 
0932    E9 69 04                  JMP         L$90 
0935                          L$59:
0935    B1 06                     MOV         CL,0x06 
0937    36 A0 00 00               MOV         AL,byte ptr SS:AppConfig far App::config 
093B    D2 E8                     SHR         AL,CL 
093D    24 01                     AND         AL,0x01 
093F    74 02                     JE          L$60 
0941    B0 01                     MOV         AL,0x01 
0943                          L$60:
0943    30 E4                     XOR         AH,AH 
0945    9A 00 00 00 00            CALL        void far MemoryDebugLogSetEnabled( bool ) 
094A    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
094E    D0 E8                     SHR         AL,0x01 
0950    D0 E8                     SHR         AL,0x01 
0952    24 01                     AND         AL,0x01 
0954    75 03                     JNE         L$61 
0956    E9 A7 00                  JMP         L$62 
0959                          L$61:
0959    E8 00 00                  CALL        void far NetworkStatsReset() 
095C    31 C0                     XOR         AX,AX 
095E    50                        PUSH        AX 
095F    B8 E8 03                  MOV         AX,0x03e8 
0962    50                        PUSH        AX 
0963    36 FF 36 06 00            PUSH        word ptr SS:AppConfig far App::config+0x6 
0968    36 FF 36 04 00            PUSH        word ptr SS:AppConfig far App::config+0x4 
096D    B1 04                     MOV         CL,0x04 
096F    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
0973    D2 E8                     SHR         AL,CL 
0975    24 01                     AND         AL,0x01 
0977    30 E4                     XOR         AH,AH 
0979    50                        PUSH        AX 
097A    B1 03                     MOV         CL,0x03 
097C    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
0980    D2 E8                     SHR         AL,CL 
0982    24 01                     AND         AL,0x01 
0984    50                        PUSH        AX 
0985    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
0989    D0 E8                     SHR         AL,0x01 
098B    24 01                     AND         AL,0x01 
098D    50                        PUSH        AX 
098E    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
0992    24 01                     AND         AL,0x01 
0994    50                        PUSH        AX 
0995    B8 00 00                  MOV         AX,App_DATA2 
0998    50                        PUSH        AX 
0999    B8 F0 01                  MOV         AX,offset L$507 
099C    50                        PUSH        AX 
099D    E8 00 00                  CALL        void far NetworkStatsLog( char const far *, ... ) 
09A0    83 C4 14                  ADD         SP,0x0014 
09A3    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
09A6    C7 84 3E 26 FF FF         MOV         word ptr 0x263e[SI],0xffff 
09AC    C7 84 40 26 FF FF         MOV         word ptr 0x2640[SI],0xffff 
09B2    C6 84 42 26 00            MOV         byte ptr 0x2642[SI],0x00 
09B7    C6 84 72 26 00            MOV         byte ptr 0x2672[SI],0x00 
09BC    C7 84 A2 26 FF FF         MOV         word ptr 0x26a2[SI],0xffff 
09C2    C7 84 A4 26 FF FF         MOV         word ptr 0x26a4[SI],0xffff 
09C8    C7 84 A6 26 FF FF         MOV         word ptr 0x26a6[SI],0xffff 
09CE    C7 84 A8 26 FF FF         MOV         word ptr 0x26a8[SI],0xffff 
09D4    9A 00 00 00 00            CALL        clock_ 
09D9    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
09DC    89 84 AA 26               MOV         word ptr 0x26aa[SI],AX 
09E0    89 94 AC 26               MOV         word ptr 0x26ac[SI],DX 
09E4    8B 84 AA 26               MOV         AX,word ptr 0x26aa[SI] 
09E8    89 84 AE 26               MOV         word ptr 0x26ae[SI],AX 
09EC    89 94 B0 26               MOV         word ptr 0x26b0[SI],DX 
09F0    8B 94 AA 26               MOV         DX,word ptr 0x26aa[SI] 
09F4    8B 84 AC 26               MOV         AX,word ptr 0x26ac[SI] 
09F8    89 94 B2 26               MOV         word ptr 0x26b2[SI],DX 
09FC    89 84 B4 26               MOV         word ptr 0x26b4[SI],AX 
0A00                          L$62:
0A00    36 FF 36 06 00            PUSH        word ptr SS:AppConfig far App::config+0x6 
0A05    36 FF 36 04 00            PUSH        word ptr SS:AppConfig far App::config+0x4 
0A0A    B1 04                     MOV         CL,0x04 
0A0C    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
0A10    D2 E8                     SHR         AL,CL 
0A12    24 01                     AND         AL,0x01 
0A14    30 E4                     XOR         AH,AH 
0A16    50                        PUSH        AX 
0A17    B1 03                     MOV         CL,0x03 
0A19    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
0A1D    D2 E8                     SHR         AL,CL 
0A1F    24 01                     AND         AL,0x01 
0A21    50                        PUSH        AX 
0A22    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
0A26    D0 E8                     SHR         AL,0x01 
0A28    D0 E8                     SHR         AL,0x01 
0A2A    24 01                     AND         AL,0x01 
0A2C    50                        PUSH        AX 
0A2D    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
0A31    D0 E8                     SHR         AL,0x01 
0A33    24 01                     AND         AL,0x01 
0A35    50                        PUSH        AX 
0A36    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
0A3A    24 01                     AND         AL,0x01 
0A3C    50                        PUSH        AX 
0A3D    36 A0 00 00               MOV         AL,byte ptr SS:AppConfig far App::config 
0A41    D2 E8                     SHR         AL,CL 
0A43    24 01                     AND         AL,0x01 
0A45    50                        PUSH        AX 
0A46    B1 05                     MOV         CL,0x05 
0A48    36 A0 00 00               MOV         AL,byte ptr SS:AppConfig far App::config 
0A4C    D2 E8                     SHR         AL,CL 
0A4E    24 01                     AND         AL,0x01 
0A50    50                        PUSH        AX 
0A51    B1 04                     MOV         CL,0x04 
0A53    36 A0 00 00               MOV         AL,byte ptr SS:AppConfig far App::config 
0A57    D2 E8                     SHR         AL,CL 
0A59    24 01                     AND         AL,0x01 
0A5B    50                        PUSH        AX 
0A5C    36 A0 00 00               MOV         AL,byte ptr SS:AppConfig far App::config 
0A60    24 01                     AND         AL,0x01 
0A62    50                        PUSH        AX 
0A63    B8 00 00                  MOV         AX,App_DATA2 
0A66    50                        PUSH        AX 
0A67    B8 43 02                  MOV         AX,offset L$508 
0A6A    50                        PUSH        AX 
0A6B    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0A70    83 C4 1A                  ADD         SP,0x001a 
0A73    36 8B 16 02 00            MOV         DX,word ptr SS:AppConfig far App::config+0x2 
0A78    89 D0                     MOV         AX,DX 
0A7A    81 FA 00 04               CMP         DX,0x0400 
0A7E    73 59                     JAE         L$65 
0A80    B8 00 04                  MOV         AX,0x0400 
0A83    E9 86 03                  JMP         L$94 
0A86                          L$63:
0A86    8E 5E 72                  MOV         DS,word ptr 0x72[BP] 
0A89    C5 1D                     LDS         BX,dword ptr [DI] 
0A8B    8A 07                     MOV         AL,byte ptr [BX] 
0A8D    3C 2D                     CMP         AL,0x2d 
0A8F    74 18                     JE          L$64 
0A91    3C 2F                     CMP         AL,0x2f 
0A93    74 14                     JE          L$64 
0A95    83 7E 6E 00               CMP         word ptr 0x6e[BP],0x0000 
0A99    75 5C                     JNE         L$67 
0A9B    83 7E 6C 00               CMP         word ptr 0x6c[BP],0x0000 
0A9F    75 56                     JNE         L$67 
0AA1    89 5E 6C                  MOV         word ptr 0x6c[BP],BX 
0AA4    8C 5E 6E                  MOV         word ptr 0x6e[BP],DS 
0AA7    EB 4E                     JMP         L$67 
0AA9                          L$64:
0AA9    8B 46 74                  MOV         AX,word ptr 0x74[BP] 
0AAC    D1 E0                     SHL         AX,0x01 
0AAE    D1 E0                     SHL         AX,0x01 
0AB0    8B 96 8A 00               MOV         DX,word ptr 0x8a[BP] 
0AB4    89 56 76                  MOV         word ptr 0x76[BP],DX 
0AB7    8B BE 88 00               MOV         DI,word ptr 0x88[BP] 
0ABB    01 C7                     ADD         DI,AX 
0ABD    8E DA                     MOV         DS,DX 
0ABF    8B 05                     MOV         AX,word ptr [DI] 
0AC1    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0AC4    BB 23 01                  MOV         BX,offset L$484 
0AC7    B9 00 00                  MOV         CX,App_DATA2 
0ACA    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0ACD    84 C0                     TEST        AL,AL 
0ACF    74 0B                     JE          L$66 
0AD1    36 80 26 00 00 FE         AND         byte ptr SS:AppConfig far App::config,0xfe 
0AD7    EB 1E                     JMP         L$67 
0AD9                          L$65:
0AD9    E9 27 03                  JMP         L$93 
0ADC                          L$66:
0ADC    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0ADF    8B 05                     MOV         AX,word ptr [DI] 
0AE1    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0AE4    BB 2C 01                  MOV         BX,offset L$485 
0AE7    B9 00 00                  MOV         CX,App_DATA2 
0AEA    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0AED    84 C0                     TEST        AL,AL 
0AEF    74 09                     JE          L$68 
0AF1    36 80 0E 00 00 02         OR          byte ptr SS:AppConfig far App::config,0x02 
0AF7                          L$67:
0AF7    E9 A1 02                  JMP         L$89 
0AFA                          L$68:
0AFA    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0AFD    8B 05                     MOV         AX,word ptr [DI] 
0AFF    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0B02    BB 35 01                  MOV         BX,offset L$486 
0B05    B9 00 00                  MOV         CX,App_DATA2 
0B08    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0B0B    84 C0                     TEST        AL,AL 
0B0D    74 08                     JE          L$69 
0B0F    36 80 0E 00 00 04         OR          byte ptr SS:AppConfig far App::config,0x04 
0B15    EB E0                     JMP         L$67 
0B17                          L$69:
0B17    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0B1A    8B 05                     MOV         AX,word ptr [DI] 
0B1C    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0B1F    BB 3C 01                  MOV         BX,offset L$487 
0B22    B9 00 00                  MOV         CX,App_DATA2 
0B25    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0B28    84 C0                     TEST        AL,AL 
0B2A    74 08                     JE          L$70 
0B2C    36 80 0E 00 00 08         OR          byte ptr SS:AppConfig far App::config,0x08 
0B32    EB C3                     JMP         L$67 
0B34                          L$70:
0B34    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0B37    8B 05                     MOV         AX,word ptr [DI] 
0B39    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0B3C    BB 44 01                  MOV         BX,offset L$488 
0B3F    B9 00 00                  MOV         CX,App_DATA2 
0B42    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0B45    84 C0                     TEST        AL,AL 
0B47    74 08                     JE          L$71 
0B49    36 80 26 00 00 EF         AND         byte ptr SS:AppConfig far App::config,0xef 
0B4F    EB A6                     JMP         L$67 
0B51                          L$71:
0B51    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0B54    8B 05                     MOV         AX,word ptr [DI] 
0B56    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0B59    BB 4A 01                  MOV         BX,offset L$489 
0B5C    B9 00 00                  MOV         CX,App_DATA2 
0B5F    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0B62    84 C0                     TEST        AL,AL 
0B64    74 08                     JE          L$72 
0B66    36 80 26 00 00 DF         AND         byte ptr SS:AppConfig far App::config,0xdf 
0B6C    EB 89                     JMP         L$67 
0B6E                          L$72:
0B6E    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0B71    8B 05                     MOV         AX,word ptr [DI] 
0B73    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0B76    BB 50 01                  MOV         BX,offset L$490 
0B79    B9 00 00                  MOV         CX,App_DATA2 
0B7C    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0B7F    84 C0                     TEST        AL,AL 
0B81    75 3F                     JNE         L$73 
0B83    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0B86    8B 05                     MOV         AX,word ptr [DI] 
0B88    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0B8B    BB 56 01                  MOV         BX,offset L$491 
0B8E    B9 00 00                  MOV         CX,App_DATA2 
0B91    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0B94    84 C0                     TEST        AL,AL 
0B96    75 2A                     JNE         L$73 
0B98    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0B9B    8B 05                     MOV         AX,word ptr [DI] 
0B9D    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0BA0    BB 5F 01                  MOV         BX,offset L$492 
0BA3    B9 00 00                  MOV         CX,App_DATA2 
0BA6    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0BA9    84 C0                     TEST        AL,AL 
0BAB    75 15                     JNE         L$73 
0BAD    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0BB0    8B 05                     MOV         AX,word ptr [DI] 
0BB2    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0BB5    BB 66 01                  MOV         BX,offset L$493 
0BB8    B9 00 00                  MOV         CX,App_DATA2 
0BBB    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0BBE    84 C0                     TEST        AL,AL 
0BC0    74 09                     JE          L$74 
0BC2                          L$73:
0BC2    36 80 0E 00 00 40         OR          byte ptr SS:AppConfig far App::config,0x40 
0BC8    E9 D0 01                  JMP         L$89 
0BCB                          L$74:
0BCB    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0BCE    8B 05                     MOV         AX,word ptr [DI] 
0BD0    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0BD3    BB 6E 01                  MOV         BX,offset L$494 
0BD6    B9 00 00                  MOV         CX,App_DATA2 
0BD9    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0BDC    84 C0                     TEST        AL,AL 
0BDE    75 15                     JNE         L$75 
0BE0    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0BE3    8B 05                     MOV         AX,word ptr [DI] 
0BE5    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0BE8    BB 77 01                  MOV         BX,offset L$495 
0BEB    B9 00 00                  MOV         CX,App_DATA2 
0BEE    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0BF1    84 C0                     TEST        AL,AL 
0BF3    74 09                     JE          L$76 
0BF5                          L$75:
0BF5    36 80 0E 00 00 80         OR          byte ptr SS:AppConfig far App::config,0x80 
0BFB    E9 9D 01                  JMP         L$89 
0BFE                          L$76:
0BFE    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0C01    8B 05                     MOV         AX,word ptr [DI] 
0C03    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0C06    BB 85 01                  MOV         BX,offset L$496 
0C09    B9 00 00                  MOV         CX,App_DATA2 
0C0C    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0C0F    84 C0                     TEST        AL,AL 
0C11    74 09                     JE          L$77 
0C13    36 80 0E 01 00 01         OR          byte ptr SS:AppConfig far App::config+0x1,0x01 
0C19    E9 7F 01                  JMP         L$89 
0C1C                          L$77:
0C1C    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0C1F    8B 05                     MOV         AX,word ptr [DI] 
0C21    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0C24    BB 8F 01                  MOV         BX,offset L$497 
0C27    B9 00 00                  MOV         CX,App_DATA2 
0C2A    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0C2D    84 C0                     TEST        AL,AL 
0C2F    74 09                     JE          L$78 
0C31    36 80 0E 01 00 02         OR          byte ptr SS:AppConfig far App::config+0x1,0x02 
0C37    E9 61 01                  JMP         L$89 
0C3A                          L$78:
0C3A    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0C3D    8B 05                     MOV         AX,word ptr [DI] 
0C3F    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0C42    BB 99 01                  MOV         BX,offset L$498 
0C45    B9 00 00                  MOV         CX,App_DATA2 
0C48    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0C4B    84 C0                     TEST        AL,AL 
0C4D    75 15                     JNE         L$79 
0C4F    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0C52    8B 05                     MOV         AX,word ptr [DI] 
0C54    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0C57    BB A2 01                  MOV         BX,offset L$499 
0C5A    B9 00 00                  MOV         CX,App_DATA2 
0C5D    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0C60    84 C0                     TEST        AL,AL 
0C62    74 09                     JE          L$80 
0C64                          L$79:
0C64    36 80 0E 01 00 10         OR          byte ptr SS:AppConfig far App::config+0x1,0x10 
0C6A    E9 2E 01                  JMP         L$89 
0C6D                          L$80:
0C6D    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0C70    8B 05                     MOV         AX,word ptr [DI] 
0C72    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0C75    BB AA 01                  MOV         BX,offset L$500 
0C78    B9 00 00                  MOV         CX,App_DATA2 
0C7B    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0C7E    84 C0                     TEST        AL,AL 
0C80    75 15                     JNE         L$81 
0C82    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0C85    8B 05                     MOV         AX,word ptr [DI] 
0C87    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0C8A    BB B3 01                  MOV         BX,offset L$501 
0C8D    B9 00 00                  MOV         CX,App_DATA2 
0C90    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0C93    84 C0                     TEST        AL,AL 
0C95    74 09                     JE          L$82 
0C97                          L$81:
0C97    36 80 26 01 00 EF         AND         byte ptr SS:AppConfig far App::config+0x1,0xef 
0C9D    E9 FB 00                  JMP         L$89 
0CA0                          L$82:
0CA0    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0CA3    8B 05                     MOV         AX,word ptr [DI] 
0CA5    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0CA8    BB BB 01                  MOV         BX,offset L$502 
0CAB    B9 00 00                  MOV         CX,App_DATA2 
0CAE    9A 00 00 00 00            CALL        strstr_ 
0CB3    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0CB6    8B 0D                     MOV         CX,word ptr [DI] 
0CB8    8B 5D 02                  MOV         BX,word ptr 0x2[DI] 
0CBB    39 DA                     CMP         DX,BX 
0CBD    75 04                     JNE         L$83 
0CBF    39 C8                     CMP         AX,CX 
0CC1    74 1F                     JE          L$84 
0CC3                          L$83:
0CC3    89 C8                     MOV         AX,CX 
0CC5    89 DA                     MOV         DX,BX 
0CC7    BB C6 01                  MOV         BX,offset L$503 
0CCA    B9 00 00                  MOV         CX,App_DATA2 
0CCD    9A 00 00 00 00            CALL        strstr_ 
0CD2    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0CD5    8B 0D                     MOV         CX,word ptr [DI] 
0CD7    8B 5D 02                  MOV         BX,word ptr 0x2[DI] 
0CDA    39 DA                     CMP         DX,BX 
0CDC    75 2A                     JNE         L$85 
0CDE    39 C8                     CMP         AX,CX 
0CE0    75 26                     JNE         L$85 
0CE2                          L$84:
0CE2    8B 5E 74                  MOV         BX,word ptr 0x74[BP] 
0CE5    D1 E3                     SHL         BX,0x01 
0CE7    D1 E3                     SHL         BX,0x01 
0CE9    8E 9E 8A 00               MOV         DS,word ptr 0x8a[BP] 
0CED    03 9E 88 00               ADD         BX,word ptr 0x88[BP] 
0CF1    8B 07                     MOV         AX,word ptr [BX] 
0CF3    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
0CF6    05 0A 00                  ADD         AX,0x000a 
0CF9    E8 00 00                  CALL        long unsigned far ParseByteSize( char const far * ) 
0CFC    36 A3 04 00               MOV         word ptr SS:AppConfig far App::config+0x4,AX 
0D00    36 89 16 06 00            MOV         word ptr SS:AppConfig far App::config+0x6,DX 
0D05    E9 93 00                  JMP         L$89 
0D08                          L$85:
0D08    89 C8                     MOV         AX,CX 
0D0A    89 DA                     MOV         DX,BX 
0D0C    BB D1 01                  MOV         BX,offset L$504 
0D0F    B9 00 00                  MOV         CX,App_DATA2 
0D12    9A 00 00 00 00            CALL        strstr_ 
0D17    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0D1A    8B 0D                     MOV         CX,word ptr [DI] 
0D1C    8B 5D 02                  MOV         BX,word ptr 0x2[DI] 
0D1F    39 DA                     CMP         DX,BX 
0D21    75 04                     JNE         L$86 
0D23    39 C8                     CMP         AX,CX 
0D25    74 1F                     JE          L$87 
0D27                          L$86:
0D27    89 C8                     MOV         AX,CX 
0D29    89 DA                     MOV         DX,BX 
0D2B    BB DC 01                  MOV         BX,offset L$505 
0D2E    B9 00 00                  MOV         CX,App_DATA2 
0D31    9A 00 00 00 00            CALL        strstr_ 
0D36    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0D39    8B 1D                     MOV         BX,word ptr [DI] 
0D3B    8B 4D 02                  MOV         CX,word ptr 0x2[DI] 
0D3E    39 CA                     CMP         DX,CX 
0D40    75 28                     JNE         L$88 
0D42    39 D8                     CMP         AX,BX 
0D44    75 24                     JNE         L$88 
0D46                          L$87:
0D46    8B 5E 74                  MOV         BX,word ptr 0x74[BP] 
0D49    D1 E3                     SHL         BX,0x01 
0D4B    D1 E3                     SHL         BX,0x01 
0D4D    8E 9E 8A 00               MOV         DS,word ptr 0x8a[BP] 
0D51    03 9E 88 00               ADD         BX,word ptr 0x88[BP] 
0D55    8B 07                     MOV         AX,word ptr [BX] 
0D57    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
0D5A    05 0A 00                  ADD         AX,0x000a 
0D5D    E8 00 00                  CALL        long unsigned far ParseByteSize( char const far * ) 
0D60    85 C0                     TEST        AX,AX 
0D62    74 37                     JE          L$89 
0D64    36 A3 02 00               MOV         word ptr SS:AppConfig far App::config+0x2,AX 
0D68    EB 31                     JMP         L$89 
0D6A                          L$88:
0D6A    89 D8                     MOV         AX,BX 
0D6C    89 CA                     MOV         DX,CX 
0D6E    BB E7 01                  MOV         BX,offset L$506 
0D71    B9 00 00                  MOV         CX,App_DATA2 
0D74    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0D77    84 C0                     TEST        AL,AL 
0D79    74 20                     JE          L$89 
0D7B    8B 5E 74                  MOV         BX,word ptr 0x74[BP] 
0D7E    43                        INC         BX 
0D7F    3B 5E 64                  CMP         BX,word ptr 0x64[BP] 
0D82    7D 17                     JGE         L$89 
0D84    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0D87    8B 45 04                  MOV         AX,word ptr 0x4[DI] 
0D8A    8B 55 06                  MOV         DX,word ptr 0x6[DI] 
0D8D    E8 00 00                  CALL        long unsigned far ParseByteSize( char const far * ) 
0D90    85 C0                     TEST        AX,AX 
0D92    74 07                     JE          L$89 
0D94    36 A3 02 00               MOV         word ptr SS:AppConfig far App::config+0x2,AX 
0D98    89 5E 74                  MOV         word ptr 0x74[BP],BX 
0D9B                          L$89:
0D9B    FF 46 74                  INC         word ptr 0x74[BP] 
0D9E                          L$90:
0D9E    8B 46 74                  MOV         AX,word ptr 0x74[BP] 
0DA1    3B 46 64                  CMP         AX,word ptr 0x64[BP] 
0DA4    7C 03                     JL          L$91 
0DA6    E9 8C FB                  JMP         L$59 
0DA9                          L$91:
0DA9    D1 E0                     SHL         AX,0x01 
0DAB    D1 E0                     SHL         AX,0x01 
0DAD    8B 96 8A 00               MOV         DX,word ptr 0x8a[BP] 
0DB1    89 56 72                  MOV         word ptr 0x72[BP],DX 
0DB4    8B BE 88 00               MOV         DI,word ptr 0x88[BP] 
0DB8    01 C7                     ADD         DI,AX 
0DBA    8E DA                     MOV         DS,DX 
0DBC    8B 05                     MOV         AX,word ptr [DI] 
0DBE    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0DC1    BB 04 01                  MOV         BX,offset L$481 
0DC4    B9 00 00                  MOV         CX,App_DATA2 
0DC7    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0DCA    84 C0                     TEST        AL,AL 
0DCC    75 2D                     JNE         L$92 
0DCE    8E 5E 72                  MOV         DS,word ptr 0x72[BP] 
0DD1    8B 05                     MOV         AX,word ptr [DI] 
0DD3    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0DD6    BB 0D 01                  MOV         BX,offset L$482 
0DD9    B9 00 00                  MOV         CX,App_DATA2 
0DDC    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0DDF    84 C0                     TEST        AL,AL 
0DE1    75 18                     JNE         L$92 
0DE3    8E 5E 72                  MOV         DS,word ptr 0x72[BP] 
0DE6    8B 05                     MOV         AX,word ptr [DI] 
0DE8    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0DEB    BB 15 01                  MOV         BX,offset L$483 
0DEE    B9 00 00                  MOV         CX,App_DATA2 
0DF1    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0DF4    84 C0                     TEST        AL,AL 
0DF6    75 03                     JNE         L$92 
0DF8    E9 8B FC                  JMP         L$63 
0DFB                          L$92:
0DFB    36 80 0E 01 00 04         OR          byte ptr SS:AppConfig far App::config+0x1,0x04 
0E01    EB 98                     JMP         L$89 
0E03                          L$93:
0E03    81 FA 00 40               CMP         DX,0x4000 
0E07    76 03                     JBE         L$94 
0E09    B8 00 40                  MOV         AX,0x4000 
0E0C                          L$94:
0E0C    36 A3 0E 00               MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0xe,AX 
0E10    50                        PUSH        AX 
0E11    B8 00 00                  MOV         AX,App_DATA2 
0E14    50                        PUSH        AX 
0E15    B8 C1 02                  MOV         AX,offset L$509 
0E18    50                        PUSH        AX 
0E19    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0E1E    83 C4 06                  ADD         SP,0x0006 
0E21    B8 00 00                  MOV         AX,App_DATA2 
0E24    50                        PUSH        AX 
0E25    B8 DA 02                  MOV         AX,offset L$510 
0E28    50                        PUSH        AX 
0E29    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0E2E    83 C4 04                  ADD         SP,0x0004 
0E31    B8 00 00                  MOV         AX,offset MemBlockAllocator far MemoryManager::pageBlockAllocator 
0E34    8C D2                     MOV         DX,SS 
0E36    9A 00 00 00 00            CALL        void far MemBlockAllocator::Init() 
0E3B    B8 00 00                  MOV         AX,App_DATA2 
0E3E    50                        PUSH        AX 
0E3F    B8 F3 02                  MOV         AX,offset L$511 
0E42    50                        PUSH        AX 
0E43    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0E48    83 C4 04                  ADD         SP,0x0004 
0E4B    36 A0 00 00               MOV         AL,byte ptr SS:AppConfig far App::config 
0E4F    24 01                     AND         AL,0x01 
0E51    74 25                     JE          L$95 
0E53    B8 00 00                  MOV         AX,App_DATA2 
0E56    50                        PUSH        AX 
0E57    B8 0B 03                  MOV         AX,offset L$512 
0E5A    50                        PUSH        AX 
0E5B    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0E60    83 C4 04                  ADD         SP,0x0004 
0E63    9A 00 00 00 00            CALL        void far ImageDecoder::Allocate() 
0E68    B8 00 00                  MOV         AX,App_DATA2 
0E6B    50                        PUSH        AX 
0E6C    B8 2D 03                  MOV         AX,offset L$513 
0E6F    50                        PUSH        AX 
0E70    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0E75    83 C4 04                  ADD         SP,0x0004 
0E78                          L$95:
0E78    B8 00 00                  MOV         AX,App_DATA2 
0E7B    50                        PUSH        AX 
0E7C    B8 4E 03                  MOV         AX,offset L$514 
0E7F    50                        PUSH        AX 
0E80    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0E85    83 C4 04                  ADD         SP,0x0004 
0E88    9A 00 00 00 00            CALL        StylePool far & far StylePool::Get() 
0E8D    9A 00 00 00 00            CALL        void far StylePool::Init() 
0E92    B8 00 00                  MOV         AX,App_DATA2 
0E95    50                        PUSH        AX 
0E96    B8 69 03                  MOV         AX,offset L$515 
0E99    50                        PUSH        AX 
0E9A    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0E9F    83 C4 04                  ADD         SP,0x0004 
0EA2    B8 00 00                  MOV         AX,App_DATA2 
0EA5    50                        PUSH        AX 
0EA6    B8 83 03                  MOV         AX,offset L$516 
0EA9    50                        PUSH        AX 
0EAA    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0EAF    83 C4 04                  ADD         SP,0x0004 
0EB2    8D BC 22 1D               LEA         DI,0x1d22[SI] 
0EB6    89 F8                     MOV         AX,DI 
0EB8    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
0EBB    9A 00 00 00 00            CALL        void far AppInterface::Init() 
0EC0    B8 00 00                  MOV         AX,App_DATA2 
0EC3    50                        PUSH        AX 
0EC4    B8 96 03                  MOV         AX,offset L$517 
0EC7    50                        PUSH        AX 
0EC8    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0ECD    83 C4 04                  ADD         SP,0x0004 
0ED0    B8 00 00                  MOV         AX,App_DATA2 
0ED3    50                        PUSH        AX 
0ED4    B8 A8 03                  MOV         AX,offset L$518 
0ED7    50                        PUSH        AX 
0ED8    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0EDD    83 C4 04                  ADD         SP,0x0004 
0EE0    89 F0                     MOV         AX,SI 
0EE2    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
0EE5    9A 00 00 00 00            CALL        void far Page::Reset() 
0EEA    B8 00 00                  MOV         AX,App_DATA2 
0EED    50                        PUSH        AX 
0EEE    B8 BE 03                  MOV         AX,offset L$519 
0EF1    50                        PUSH        AX 
0EF2    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0EF7    83 C4 04                  ADD         SP,0x0004 
0EFA    B8 00 00                  MOV         AX,App_DATA2 
0EFD    50                        PUSH        AX 
0EFE    B8 D3 03                  MOV         AX,offset L$520 
0F01    50                        PUSH        AX 
0F02    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0F07    83 C4 04                  ADD         SP,0x0004 
0F0A    8D 84 E0 02               LEA         AX,0x2e0[SI] 
0F0E    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
0F11    9A 00 00 00 00            CALL        void far PageRenderer::Init() 
0F16    B8 00 00                  MOV         AX,App_DATA2 
0F19    50                        PUSH        AX 
0F1A    B8 F1 03                  MOV         AX,offset L$521 
0F1D    50                        PUSH        AX 
0F1E    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0F23    83 C4 04                  ADD         SP,0x0004 
0F26    83 7E 6E 00               CMP         word ptr 0x6e[BP],0x0000 
0F2A    75 06                     JNE         L$96 
0F2C    83 7E 6C 00               CMP         word ptr 0x6c[BP],0x0000 
0F30    74 2E                     JE          L$97 
0F32                          L$96:
0F32    B8 00 00                  MOV         AX,App_DATA2 
0F35    50                        PUSH        AX 
0F36    B8 0E 04                  MOV         AX,offset L$522 
0F39    50                        PUSH        AX 
0F3A    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0F3F    83 C4 04                  ADD         SP,0x0004 
0F42    31 C0                     XOR         AX,AX 
0F44    50                        PUSH        AX 
0F45    50                        PUSH        AX 
0F46    FF 76 6E                  PUSH        word ptr 0x6e[BP] 
0F49    FF 76 6C                  PUSH        word ptr 0x6c[BP] 
0F4C    31 DB                     XOR         BX,BX 
0F4E    89 F0                     MOV         AX,SI 
0F50    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
0F53    0E                        PUSH        CS 
0F54    E8 00 00                  CALL        void far App::OpenURL( HTTPRequest::RequestType, char const far *, HTTPOptions far * ) 
0F57    B8 00 00                  MOV         AX,App_DATA2 
0F5A    50                        PUSH        AX 
0F5B    B8 2A 04                  MOV         AX,offset L$523 
0F5E    EB 2B                     JMP         L$98 
0F60                          L$97:
0F60    B8 00 00                  MOV         AX,App_DATA2 
0F63    50                        PUSH        AX 
0F64    B8 45 04                  MOV         AX,offset L$524 
0F67    50                        PUSH        AX 
0F68    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0F6D    83 C4 04                  ADD         SP,0x0004 
0F70    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
0F73    8B 9C 22 1D               MOV         BX,word ptr 0x1d22[SI] 
0F77    8B 8C 24 1D               MOV         CX,word ptr 0x1d24[SI] 
0F7B    89 F8                     MOV         AX,DI 
0F7D    8C DA                     MOV         DX,DS 
0F7F    9A 00 00 00 00            CALL        bool far AppInterface::FocusNode( Node far * ) 
0F84    B8 00 00                  MOV         AX,App_DATA2 
0F87    50                        PUSH        AX 
0F88    B8 66 04                  MOV         AX,offset L$525 
0F8B                          L$98:
0F8B    50                        PUSH        AX 
0F8C    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0F91    83 C4 04                  ADD         SP,0x0004 
0F94    C6 46 7A 01               MOV         byte ptr 0x7a[BP],0x01 
0F98    B8 00 00                  MOV         AX,App_DATA2 
0F9B    50                        PUSH        AX 
0F9C    B8 86 04                  MOV         AX,offset L$526 
0F9F    50                        PUSH        AX 
0FA0    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0FA5    83 C4 04                  ADD         SP,0x0004 
0FA8                          L$99:
0FA8    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
0FAB    80 BC 18 24 00            CMP         byte ptr 0x2418[SI],0x00 
0FB0    75 03                     JNE         L$100 
0FB2    E9 59 0C                  JMP         L$213 
0FB5                          L$100:
0FB5    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
0FB9    74 10                     JE          L$101 
0FBB    B8 00 00                  MOV         AX,App_DATA2 
0FBE    50                        PUSH        AX 
0FBF    B8 9F 04                  MOV         AX,offset L$527 
0FC2    50                        PUSH        AX 
0FC3    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0FC8    83 C4 04                  ADD         SP,0x0004 
0FCB                          L$101:
0FCB    9A 00 00 00 00            CALL        void far Platform::Update() 
0FD0    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
0FD4    74 20                     JE          L$102 
0FD6    B8 00 00                  MOV         AX,App_DATA2 
0FD9    50                        PUSH        AX 
0FDA    B8 C5 04                  MOV         AX,offset L$528 
0FDD    50                        PUSH        AX 
0FDE    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0FE3    83 C4 04                  ADD         SP,0x0004 
0FE6    B8 00 00                  MOV         AX,App_DATA2 
0FE9    50                        PUSH        AX 
0FEA    B8 EA 04                  MOV         AX,offset L$529 
0FED    50                        PUSH        AX 
0FEE    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0FF3    83 C4 04                  ADD         SP,0x0004 
0FF6                          L$102:
0FF6    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
0FFB    C4 3F                     LES         DI,dword ptr [BX] 
0FFD    89 D8                     MOV         AX,BX 
0FFF    8C DA                     MOV         DX,DS 
1001    26 FF 5D 28               CALL        dword ptr ES:0x28[DI] 
1005    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
1009    74 10                     JE          L$103 
100B    B8 00 00                  MOV         AX,App_DATA2 
100E    50                        PUSH        AX 
100F    B8 0E 05                  MOV         AX,offset L$530 
1012    50                        PUSH        AX 
1013    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
1018    83 C4 04                  ADD         SP,0x0004 
101B                          L$103:
101B    31 C0                     XOR         AX,AX 
101D    50                        PUSH        AX 
101E    8D BC E0 1F               LEA         DI,0x1fe0[SI] 
1022    FF 76 78                  PUSH        word ptr 0x78[BP] 
1025    57                        PUSH        DI 
1026    BB 31 05                  MOV         BX,offset L$531 
1029    B9 00 00                  MOV         CX,App_DATA2 
102C    89 F0                     MOV         AX,SI 
102E    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
1031    0E                        PUSH        CS 
1032    E8 00 00                  CALL        void far App::LogLoadTaskNetStats( char const far *, LoadTask far &, bool ) 
1035    31 C0                     XOR         AX,AX 
1037    50                        PUSH        AX 
1038    8D 84 F8 21               LEA         AX,0x21f8[SI] 
103C    FF 76 78                  PUSH        word ptr 0x78[BP] 
103F    50                        PUSH        AX 
1040    BB 36 05                  MOV         BX,offset L$532 
1043    B9 00 00                  MOV         CX,App_DATA2 
1046    89 F0                     MOV         AX,SI 
1048    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
104B    0E                        PUSH        CS 
104C    E8 00 00                  CALL        void far App::LogLoadTaskNetStats( char const far *, LoadTask far &, bool ) 
104F    89 F8                     MOV         AX,DI 
1051    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
1054    0E                        PUSH        CS 
1055    E8 00 00                  CALL        bool far LoadTask::HasContent() 
1058    84 C0                     TEST        AL,AL 
105A    74 02                     JE          L$104 
105C    B0 01                     MOV         AL,0x01 
105E                          L$104:
105E    88 C2                     MOV         DL,AL 
1060    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
1064    74 4C                     JE          L$110 
1066    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
1069    8B 9C EA 21               MOV         BX,word ptr 0x21ea[SI] 
106D    8B 84 EC 21               MOV         AX,word ptr 0x21ec[SI] 
1071    85 C0                     TEST        AX,AX 
1073    75 04                     JNE         L$105 
1075    85 DB                     TEST        BX,BX 
1077    74 05                     JE          L$106 
1079                          L$105:
1079    B8 01 00                  MOV         AX,0x0001 
107C    EB 02                     JMP         L$107 
107E                          L$106:
107E    31 C0                     XOR         AX,AX 
1080                          L$107:
1080    50                        PUSH        AX 
1081    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
1084    8D 9C F0 12               LEA         BX,0x12f0[SI] 
1088    80 7F 04 05               CMP         byte ptr 0x4[BX],0x05 
108C    75 04                     JNE         L$108 
108E    B0 01                     MOV         AL,0x01 
1090    EB 02                     JMP         L$109 
1092                          L$108:
1092    30 C0                     XOR         AL,AL 
1094                          L$109:
1094    30 E4                     XOR         AH,AH 
1096    50                        PUSH        AX 
1097    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
109A    8A 84 10 24               MOV         AL,byte ptr 0x2410[SI] 
109E    50                        PUSH        AX 
109F    88 D0                     MOV         AL,DL 
10A1    50                        PUSH        AX 
10A2    B8 00 00                  MOV         AX,App_DATA2 
10A5    50                        PUSH        AX 
10A6    B8 3E 05                  MOV         AX,offset L$533 
10A9    50                        PUSH        AX 
10AA    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
10AF    83 C4 0C                  ADD         SP,0x000c 
10B2                          L$110:
10B2    84 D2                     TEST        DL,DL 
10B4    74 62                     JE          L$114 
10B6    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
10BA    74 10                     JE          L$111 
10BC    B8 00 00                  MOV         AX,App_DATA2 
10BF    50                        PUSH        AX 
10C0    B8 90 05                  MOV         AX,offset L$534 
10C3    50                        PUSH        AX 
10C4    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
10C9    83 C4 04                  ADD         SP,0x0004 
10CC                          L$111:
10CC    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
10CF    80 BC 10 24 00            CMP         byte ptr 0x2410[SI],0x00 
10D4    74 45                     JE          L$115 
10D6    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
10DA    74 10                     JE          L$112 
10DC    B8 00 00                  MOV         AX,App_DATA2 
10DF    50                        PUSH        AX 
10E0    B8 B8 05                  MOV         AX,offset L$535 
10E3    50                        PUSH        AX 
10E4    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
10E9    83 C4 04                  ADD         SP,0x0004 
10EC                          L$112:
10EC    8D BC 22 1D               LEA         DI,0x1d22[SI] 
10F0    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
10F3    8B 84 EA 21               MOV         AX,word ptr 0x21ea[SI] 
10F7    8B 94 EC 21               MOV         DX,word ptr 0x21ec[SI] 
10FB    85 D2                     TEST        DX,DX 
10FD    75 04                     JNE         L$113 
10FF    85 C0                     TEST        AX,AX 
1101    74 1B                     JE          L$116 
1103                          L$113:
1103    31 C0                     XOR         AX,AX 
1105    50                        PUSH        AX 
1106    BB E2 05                  MOV         BX,offset L$536 
1109    B9 00 00                  MOV         CX,App_DATA2 
110C    89 F8                     MOV         AX,DI 
110E    8C DA                     MOV         DX,DS 
1110    9A 00 00 00 00            CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
1115    E9 E9 00                  JMP         L$122 
1118                          L$114:
1118    E9 65 04                  JMP         L$156 
111B                          L$115:
111B    E9 01 01                  JMP         L$123 
111E                          L$116:
111E    80 BC 11 24 00            CMP         byte ptr 0x2411[SI],0x00 
1123    74 3B                     JE          L$120 
1125    80 BC E0 21 01            CMP         byte ptr 0x21e0[SI],0x01 
112A    75 1A                     JNE         L$118 
112C    8B 84 E2 21               MOV         AX,word ptr 0x21e2[SI] 
1130    8B 94 E4 21               MOV         DX,word ptr 0x21e4[SI] 
1134    85 D2                     TEST        DX,DX 
1136    75 04                     JNE         L$117 
1138    85 C0                     TEST        AX,AX 
113A    74 0A                     JE          L$118 
113C                          L$117:
113C    89 F0                     MOV         AX,SI 
113E    8C DA                     MOV         DX,DS 
1140    0E                        PUSH        CS 
1141    E8 00 00                  CALL        void far App::ShowRequestedDownloadDialogPage() 
1144    EB 0F                     JMP         L$119 
1146                          L$118:
1146    BB F9 05                  MOV         BX,offset L$537 
1149    B9 00 00                  MOV         CX,App_DATA2 
114C    89 F0                     MOV         AX,SI 
114E    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
1151    0E                        PUSH        CS 
1152    E8 00 00                  CALL        void far App::ShowErrorPage( char const far * ) 
1155                          L$119:
1155    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
1158    C6 84 11 24 00            MOV         byte ptr 0x2411[SI],0x00 
115D    E9 A1 00                  JMP         L$122 
1160                          L$120:
1160    89 F0                     MOV         AX,SI 
1162    8C DA                     MOV         DX,DS 
1164    0E                        PUSH        CS 
1165    E8 00 00                  CALL        void far App::ResetPage() 
1168    8D 84 E0 1F               LEA         AX,0x1fe0[SI] 
116C    89 46 50                  MOV         word ptr 0x50[BP],AX 
116F    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
1172    0E                        PUSH        CS 
1173    E8 00 00                  CALL        char const far * far LoadTask::GetURL() 
1176    8D 5C 42                  LEA         BX,0x42[SI] 
1179    89 5E 4E                  MOV         word ptr 0x4e[BP],BX 
117C    89 C3                     MOV         BX,AX 
117E    89 D1                     MOV         CX,DX 
1180    8B 46 4E                  MOV         AX,word ptr 0x4e[BP] 
1183    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
1186    9A 00 00 00 00            CALL        strcpy_ 
118B    8B 5E 4E                  MOV         BX,word ptr 0x4e[BP] 
118E    8B 4E 78                  MOV         CX,word ptr 0x78[BP] 
1191    89 F8                     MOV         AX,DI 
1193    89 CA                     MOV         DX,CX 
1195    9A 00 00 00 00            CALL        void far AppInterface::UpdateAddressBar( URL const far & ) 
119A    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
119D    8B 94 5A 02               MOV         DX,word ptr 0x25a[SI] 
11A1    8B 84 5C 02               MOV         AX,word ptr 0x25c[SI] 
11A5    89 94 14 24               MOV         word ptr 0x2414[SI],DX 
11A9    89 84 16 24               MOV         word ptr 0x2416[SI],AX 
11AD    31 C0                     XOR         AX,AX 
11AF    50                        PUSH        AX 
11B0    BB 24 06                  MOV         BX,offset L$538 
11B3    B9 00 00                  MOV         CX,App_DATA2 
11B6    89 F8                     MOV         AX,DI 
11B8    8C DA                     MOV         DX,DS 
11BA    9A 00 00 00 00            CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
11BF    8B 46 50                  MOV         AX,word ptr 0x50[BP] 
11C2    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
11C5    0E                        PUSH        CS 
11C6    E8 00 00                  CALL        char const far * far LoadTask::GetContentType() 
11C9    8D BC F0 12               LEA         DI,0x12f0[SI] 
11CD    89 C3                     MOV         BX,AX 
11CF    89 D1                     MOV         CX,DX 
11D1    89 F8                     MOV         AX,DI 
11D3    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
11D6    9A 00 00 00 00            CALL        bool far HTMLParser::SetContentType( char const far * ) 
11DB    84 C0                     TEST        AL,AL 
11DD    75 22                     JNE         L$122 
11DF    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
11E2    80 BC E0 21 01            CMP         byte ptr 0x21e0[SI],0x01 
11E7    75 0A                     JNE         L$121 
11E9    89 F0                     MOV         AX,SI 
11EB    8C DA                     MOV         DX,DS 
11ED    0E                        PUSH        CS 
11EE    E8 00 00                  CALL        void far App::ShowDownloadDialogPage() 
11F1    EB 0E                     JMP         L$122 
11F3                          L$121:
11F3    BB 3C 06                  MOV         BX,offset L$539 
11F6    B9 00 00                  MOV         CX,App_DATA2 
11F9    89 F0                     MOV         AX,SI 
11FB    8C DA                     MOV         DX,DS 
11FD    0E                        PUSH        CS 
11FE    E8 00 00                  CALL        void far App::ShowErrorPage( char const far * ) 
1201                          L$122:
1201    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
1204    C6 84 10 24 00            MOV         byte ptr 0x2410[SI],0x00 
1209    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
120D    74 10                     JE          L$123 
120F    B8 00 00                  MOV         AX,App_DATA2 
1212    50                        PUSH        AX 
1213    B8 54 06                  MOV         AX,offset L$540 
1216    50                        PUSH        AX 
1217    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
121C    83 C4 04                  ADD         SP,0x0004 
121F                          L$123:
121F    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
1223    74 10                     JE          L$124 
1225    B8 00 00                  MOV         AX,App_DATA2 
1228    50                        PUSH        AX 
1229    B8 7D 06                  MOV         AX,offset L$541 
122C    50                        PUSH        AX 
122D    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
1232    83 C4 04                  ADD         SP,0x0004 
1235                          L$124:
1235    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
1239    D0 E8                     SHR         AL,0x01 
123B    24 01                     AND         AL,0x01 
123D    74 1F                     JE          L$125 
123F    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
1242    8B 84 EA 21               MOV         AX,word ptr 0x21ea[SI] 
1246    8B 94 EC 21               MOV         DX,word ptr 0x21ec[SI] 
124A    85 D2                     TEST        DX,DX 
124C    75 10                     JNE         L$125 
124E    85 C0                     TEST        AX,AX 
1250    75 0C                     JNE         L$125 
1252    8A 84 E0 21               MOV         AL,byte ptr 0x21e0[SI] 
1256    3C 01                     CMP         AL,0x01 
1258    75 04                     JNE         L$125 
125A    88 C3                     MOV         BL,AL 
125C    EB 02                     JMP         L$126 
125E                          L$125:
125E    30 DB                     XOR         BL,BL 
1260                          L$126:
1260    9A 00 00 00 00            CALL        clock_ 
1265    05 C8 00                  ADD         AX,0x00c8 
1268    89 46 56                  MOV         word ptr 0x56[BP],AX 
126B    83 D2 00                  ADC         DX,0x0000 
126E    89 56 62                  MOV         word ptr 0x62[BP],DX 
1271    31 C0                     XOR         AX,AX 
1273    89 46 68                  MOV         word ptr 0x68[BP],AX 
1276    89 46 6A                  MOV         word ptr 0x6a[BP],AX 
1279    89 46 70                  MOV         word ptr 0x70[BP],AX 
127C    84 DB                     TEST        BL,BL 
127E    74 03                     JE          L$127 
1280    E8 00 00                  CALL        void far PumpNetwork() 
1283                          L$127:
1283    B8 00 02                  MOV         AX,0x0200 
1286    50                        PUSH        AX 
1287    8D 84 B6 26               LEA         AX,0x26b6[SI] 
128B    89 46 4A                  MOV         word ptr 0x4a[BP],AX 
128E    8D BC E0 1F               LEA         DI,0x1fe0[SI] 
1292    89 C3                     MOV         BX,AX 
1294    8B 4E 78                  MOV         CX,word ptr 0x78[BP] 
1297    89 F8                     MOV         AX,DI 
1299    89 CA                     MOV         DX,CX 
129B    0E                        PUSH        CS 
129C    E8 00 00                  CALL        int unsigned far LoadTask::GetContent( char far *, int unsigned ) 
129F    89 46 66                  MOV         word ptr 0x66[BP],AX 
12A2    85 C0                     TEST        AX,AX 
12A4    75 03                     JNE         L$128 
12A6    E9 BB 01                  JMP         L$141 
12A9                          L$128:
12A9    01 46 68                  ADD         word ptr 0x68[BP],AX 
12AC    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
12AF    8B 94 EA 21               MOV         DX,word ptr 0x21ea[SI] 
12B3    8B 9C EC 21               MOV         BX,word ptr 0x21ec[SI] 
12B7    85 DB                     TEST        BX,BX 
12B9    75 07                     JNE         L$129 
12BB    85 D2                     TEST        DX,DX 
12BD    75 03                     JNE         L$129 
12BF    E9 CD 00                  JMP         L$132 
12C2                          L$129:
12C2    8B 84 24 26               MOV         AX,word ptr 0x2624[SI] 
12C6    0B 84 22 26               OR          AX,word ptr 0x2622[SI] 
12CA    75 5D                     JNE         L$130 
12CC    9A 00 00 00 00            CALL        clock_ 
12D1    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
12D4    89 84 22 26               MOV         word ptr 0x2622[SI],AX 
12D8    89 94 24 26               MOV         word ptr 0x2624[SI],DX 
12DC    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
12E0    D0 E8                     SHR         AL,0x01 
12E2    D0 E8                     SHR         AL,0x01 
12E4    24 01                     AND         AL,0x01 
12E6    74 41                     JE          L$130 
12E8    8B 84 22 26               MOV         AX,word ptr 0x2622[SI] 
12EC    89 46 52                  MOV         word ptr 0x52[BP],AX 
12EF    89 D7                     MOV         DI,DX 
12F1    8B 84 1E 26               MOV         AX,word ptr 0x261e[SI] 
12F5    29 46 52                  SUB         word ptr 0x52[BP],AX 
12F8    1B BC 20 26               SBB         DI,word ptr 0x2620[SI] 
12FC    8B 46 52                  MOV         AX,word ptr 0x52[BP] 
12FF    89 FA                     MOV         DX,DI 
1301    BB E8 03                  MOV         BX,0x03e8 
1304    31 C9                     XOR         CX,CX 
1306    9A 00 00 00 00            CALL        __I4M 
130B    BB E8 03                  MOV         BX,0x03e8 
130E    31 C9                     XOR         CX,CX 
1310    9A 00 00 00 00            CALL        __I4D 
1315    52                        PUSH        DX 
1316    50                        PUSH        AX 
1317    57                        PUSH        DI 
1318    FF 76 52                  PUSH        word ptr 0x52[BP] 
131B    B8 00 00                  MOV         AX,App_DATA2 
131E    50                        PUSH        AX 
131F    B8 A2 06                  MOV         AX,offset L$542 
1322    50                        PUSH        AX 
1323    E8 00 00                  CALL        void far NetworkStatsLog( char const far *, ... ) 
1326    83 C4 0C                  ADD         SP,0x000c 
1329                          L$130:
1329    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
132C    FF B4 EC 21               PUSH        word ptr 0x21ec[SI] 
1330    FF B4 EA 21               PUSH        word ptr 0x21ea[SI] 
1334    8D 84 B6 26               LEA         AX,0x26b6[SI] 
1338    8B 4E 66                  MOV         CX,word ptr 0x66[BP] 
133B    BB 01 00                  MOV         BX,0x0001 
133E    8C DA                     MOV         DX,DS 
1340    9A 00 00 00 00            CALL        fwrite_ 
1345    31 C0                     XOR         AX,AX 
1347    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
134A    83 84 32 26 01            ADD         word ptr 0x2632[SI],0x0001 
134F    11 84 34 26               ADC         word ptr 0x2634[SI],AX 
1353    8B 56 66                  MOV         DX,word ptr 0x66[BP] 
1356    01 56 6A                  ADD         word ptr 0x6a[BP],DX 
1359    11 46 70                  ADC         word ptr 0x70[BP],AX 
135C    36 A1 06 00               MOV         AX,word ptr SS:AppConfig far App::config+0x6 
1360    36 0B 06 04 00            OR          AX,word ptr SS:AppConfig far App::config+0x4 
1365    74 5E                     JE          L$135 
1367    8B 46 70                  MOV         AX,word ptr 0x70[BP] 
136A    36 3B 06 06 00            CMP         AX,word ptr SS:AppConfig far App::config+0x6 
136F    77 0C                     JA          L$131 
1371    75 52                     JNE         L$135 
1373    8B 46 6A                  MOV         AX,word ptr 0x6a[BP] 
1376    36 3B 06 04 00            CMP         AX,word ptr SS:AppConfig far App::config+0x4 
137B    72 48                     JB          L$135 
137D                          L$131:
137D    89 F0                     MOV         AX,SI 
137F    8C DA                     MOV         DX,DS 
1381    0E                        PUSH        CS 
1382    E8 00 00                  CALL        void far App::PumpBulkTransfer() 
1385    31 C0                     XOR         AX,AX 
1387    89 46 6A                  MOV         word ptr 0x6a[BP],AX 
138A    89 46 70                  MOV         word ptr 0x70[BP],AX 
138D    EB 36                     JMP         L$135 
138F                          L$132:
138F    8B 9C E6 21               MOV         BX,word ptr 0x21e6[SI] 
1393    8B 94 E8 21               MOV         DX,word ptr 0x21e8[SI] 
1397    85 D2                     TEST        DX,DX 
1399    75 04                     JNE         L$133 
139B    85 DB                     TEST        BX,BX 
139D    74 11                     JE          L$134 
139F                          L$133:
139F    52                        PUSH        DX 
13A0    53                        PUSH        BX 
13A1    89 C1                     MOV         CX,AX 
13A3    BB 01 00                  MOV         BX,0x0001 
13A6    8B 46 4A                  MOV         AX,word ptr 0x4a[BP] 
13A9    8C DA                     MOV         DX,DS 
13AB    9A 00 00 00 00            CALL        fwrite_ 
13B0                          L$134:
13B0    FF 76 66                  PUSH        word ptr 0x66[BP] 
13B3    8D 9C B6 26               LEA         BX,0x26b6[SI] 
13B7    8D 84 F0 12               LEA         AX,0x12f0[SI] 
13BB    8B 4E 78                  MOV         CX,word ptr 0x78[BP] 
13BE    89 CA                     MOV         DX,CX 
13C0    9A 00 00 00 00            CALL        void far HTMLParser::Parse( char far *, int unsigned ) 
13C5                          L$135:
13C5    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
13C8    8B 94 EA 21               MOV         DX,word ptr 0x21ea[SI] 
13CC    8B 84 EC 21               MOV         AX,word ptr 0x21ec[SI] 
13D0    85 C0                     TEST        AX,AX 
13D2    75 07                     JNE         L$136 
13D4    85 D2                     TEST        DX,DX 
13D6    75 03                     JNE         L$136 
13D8    E8 00 00                  CALL        void far PumpNetwork() 
13DB                          L$136:
13DB    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
13E0    C4 3F                     LES         DI,dword ptr [BX] 
13E2    89 D8                     MOV         AX,BX 
13E4    8C DA                     MOV         DX,DS 
13E6    26 FF 5D 28               CALL        dword ptr ES:0x28[DI] 
13EA    9A 00 00 00 00            CALL        clock_ 
13EF    3B 56 62                  CMP         DX,word ptr 0x62[BP] 
13F2    72 07                     JB          L$137 
13F4    75 1B                     JNE         L$138 
13F6    3B 46 56                  CMP         AX,word ptr 0x56[BP] 
13F9    73 16                     JAE         L$138 
13FB                          L$137:
13FB    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
1400    C4 3F                     LES         DI,dword ptr [BX] 
1402    89 D8                     MOV         AX,BX 
1404    8C DA                     MOV         DX,DS 
1406    26 FF 5D 30               CALL        dword ptr ES:0x30[DI] 
140A    84 C0                     TEST        AL,AL 
140C    75 03                     JNE         L$138 
140E    E9 72 FE                  JMP         L$127 
1411                          L$138:
1411    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
1415    74 13                     JE          L$139 
1417    FF 76 68                  PUSH        word ptr 0x68[BP] 
141A    B8 00 00                  MOV         AX,App_DATA2 
141D    50                        PUSH        AX 
141E    B8 C7 06                  MOV         AX,offset L$544 
1421    50                        PUSH        AX 
1422    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
1427    83 C4 06                  ADD         SP,0x0006 
142A                          L$139:
142A    83 7E 68 00               CMP         word ptr 0x68[BP],0x0000 
142E    74 5E                     JE          L$143 
1430    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
1433    80 BC E0 21 01            CMP         byte ptr 0x21e0[SI],0x01 
1438    75 54                     JNE         L$143 
143A    8B 94 EA 21               MOV         DX,word ptr 0x21ea[SI] 
143E    8B 84 EC 21               MOV         AX,word ptr 0x21ec[SI] 
1442    85 C0                     TEST        AX,AX 
1444    75 04                     JNE         L$140 
1446    85 D2                     TEST        DX,DX 
1448    74 6C                     JE          L$145 
144A                          L$140:
144A    8D 84 E0 1F               LEA         AX,0x1fe0[SI] 
144E    8C DA                     MOV         DX,DS 
1450    0E                        PUSH        CS 
1451    E8 00 00                  CALL        bool far LoadTask::IsDownloadComplete() 
1454    84 C0                     TEST        AL,AL 
1456    74 5E                     JE          L$145 
1458    89 F0                     MOV         AX,SI 
145A    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
145D    0E                        PUSH        CS 
145E    E8 00 00                  CALL        void far App::FinishFileDownload() 
1461    E9 FC 00                  JMP         L$153 
1464                          L$141:
1464    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
1467    8B 94 EA 21               MOV         DX,word ptr 0x21ea[SI] 
146B    8B 84 EC 21               MOV         AX,word ptr 0x21ec[SI] 
146F    85 C0                     TEST        AX,AX 
1471    75 04                     JNE         L$142 
1473    85 D2                     TEST        DX,DX 
1475    74 1A                     JE          L$144 
1477                          L$142:
1477    89 F8                     MOV         AX,DI 
1479    8C DA                     MOV         DX,DS 
147B    0E                        PUSH        CS 
147C    E8 00 00                  CALL        bool far LoadTask::IsDownloadComplete() 
147F    84 C0                     TEST        AL,AL 
1481    74 0E                     JE          L$144 
1483    89 F0                     MOV         AX,SI 
1485    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
1488    0E                        PUSH        CS 
1489    E8 00 00                  CALL        void far App::FinishFileDownload() 
148C    EB 83                     JMP         L$138 
148E                          L$143:
148E    E9 7E 02                  JMP         L$176 
1491                          L$144:
1491    31 C0                     XOR         AX,AX 
1493    50                        PUSH        AX 
1494    8D 84 AA 26               LEA         AX,0x26aa[SI] 
1498    FF 76 78                  PUSH        word ptr 0x78[BP] 
149B    50                        PUSH        AX 
149C    8D 84 E0 1F               LEA         AX,0x1fe0[SI] 
14A0    FF 76 78                  PUSH        word ptr 0x78[BP] 
14A3    50                        PUSH        AX 
14A4    BB C2 06                  MOV         BX,offset L$543 
14A7    B9 00 00                  MOV         CX,App_DATA2 
14AA    89 F0                     MOV         AX,SI 
14AC    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
14AF    0E                        PUSH        CS 
14B0    E8 00 00                  CALL        void far App::HandleEmptyRead( char const far *, LoadTask far &, long unsigned far &, bool ) 
14B3    E9 5B FF                  JMP         L$138 
14B6                          L$145:
14B6    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
14B9    8B 94 EA 21               MOV         DX,word ptr 0x21ea[SI] 
14BD    8B 84 EC 21               MOV         AX,word ptr 0x21ec[SI] 
14C1    85 C0                     TEST        AX,AX 
14C3    75 21                     JNE         L$146 
14C5    85 D2                     TEST        DX,DX 
14C7    75 1D                     JNE         L$146 
14C9    8D 84 E0 1F               LEA         AX,0x1fe0[SI] 
14CD    8C DA                     MOV         DX,DS 
14CF    0E                        PUSH        CS 
14D0    E8 00 00                  CALL        bool far LoadTask::IsDownloadComplete() 
14D3    84 C0                     TEST        AL,AL 
14D5    74 0F                     JE          L$146 
14D7    31 C0                     XOR         AX,AX 
14D9    50                        PUSH        AX 
14DA    8D 84 22 1D               LEA         AX,0x1d22[SI] 
14DE    BB F4 06                  MOV         BX,offset L$545 
14E1    B9 00 00                  MOV         CX,App_DATA2 
14E4    EB 72                     JMP         L$152 
14E6                          L$146:
14E6    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
14E9    8B 94 EA 21               MOV         DX,word ptr 0x21ea[SI] 
14ED    8B 84 EC 21               MOV         AX,word ptr 0x21ec[SI] 
14F1    85 C0                     TEST        AX,AX 
14F3    75 04                     JNE         L$147 
14F5    85 D2                     TEST        DX,DX 
14F7    74 3A                     JE          L$150 
14F9                          L$147:
14F9    8B 84 24 26               MOV         AX,word ptr 0x2624[SI] 
14FD    0B 84 22 26               OR          AX,word ptr 0x2622[SI] 
1501    74 0A                     JE          L$148 
1503    8B BC 22 26               MOV         DI,word ptr 0x2622[SI] 
1507    8B 9C 24 26               MOV         BX,word ptr 0x2624[SI] 
150B    EB 08                     JMP         L$149 
150D                          L$148:
150D    8B BC 1E 26               MOV         DI,word ptr 0x261e[SI] 
1511    8B 9C 20 26               MOV         BX,word ptr 0x2620[SI] 
1515                          L$149:
1515    9A 00 00 00 00            CALL        clock_ 
151A    52                        PUSH        DX 
151B    50                        PUSH        AX 
151C    53                        PUSH        BX 
151D    57                        PUSH        DI 
151E    8D 84 E0 1F               LEA         AX,0x1fe0[SI] 
1522    FF 76 78                  PUSH        word ptr 0x78[BP] 
1525    50                        PUSH        AX 
1526    BB 60 00                  MOV         BX,0x0060 
1529    8C D2                     MOV         DX,SS 
152B    8D 46 AA                  LEA         AX,-0x56[BP] 
152E    E8 00 00                  CALL        void far FormatDownloadProgress( char far *, int, LoadTask far &, long unsigned, long unsigned ) 
1531    EB 19                     JMP         L$151 
1533                          L$150:
1533    8D 84 E0 1F               LEA         AX,0x1fe0[SI] 
1537    1E                        PUSH        DS 
1538    50                        PUSH        AX 
1539    B8 00 00                  MOV         AX,App_DATA2 
153C    50                        PUSH        AX 
153D    B8 05 07                  MOV         AX,offset L$546 
1540    50                        PUSH        AX 
1541    BB 60 00                  MOV         BX,0x0060 
1544    8C D2                     MOV         DX,SS 
1546    8D 46 AA                  LEA         AX,-0x56[BP] 
1549    E8 00 00                  CALL        void far FormatLoadProgress( char far *, int, char const far *, LoadTask far & ) 
154C                          L$151:
154C    31 C0                     XOR         AX,AX 
154E    50                        PUSH        AX 
154F    8D 84 22 1D               LEA         AX,0x1d22[SI] 
1553    8C D1                     MOV         CX,SS 
1555    8D 5E AA                  LEA         BX,-0x56[BP] 
1558                          L$152:
1558    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
155B    9A 00 00 00 00            CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
1560                          L$153:
1560    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
1563    8B 94 EA 21               MOV         DX,word ptr 0x21ea[SI] 
1567    8B 84 EC 21               MOV         AX,word ptr 0x21ec[SI] 
156B    85 C0                     TEST        AX,AX 
156D    75 04                     JNE         L$154 
156F    85 D2                     TEST        DX,DX 
1571    74 0A                     JE          L$155 
1573                          L$154:
1573    31 DB                     XOR         BX,BX 
1575    89 F0                     MOV         AX,SI 
1577    8C DA                     MOV         DX,DS 
1579    0E                        PUSH        CS 
157A    E8 00 00                  CALL        void far App::MaybeLogBulkTransferStats( bool ) 
157D                          L$155:
157D    E9 8F 01                  JMP         L$176 
1580                          L$156:
1580    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
1584    74 3C                     JE          L$159 
1586    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
1589    8D 9C F0 12               LEA         BX,0x12f0[SI] 
158D    80 7F 04 05               CMP         byte ptr 0x4[BX],0x05 
1591    75 04                     JNE         L$157 
1593    B0 01                     MOV         AL,0x01 
1595    EB 02                     JMP         L$158 
1597                          L$157:
1597    30 C0                     XOR         AL,AL 
1599                          L$158:
1599    30 E4                     XOR         AH,AH 
159B    50                        PUSH        AX 
159C    8D 84 E0 1F               LEA         AX,0x1fe0[SI] 
15A0    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
15A3    0E                        PUSH        CS 
15A4    E8 00 00                  CALL        bool far LoadTask::IsBusy() 
15A7    30 E4                     XOR         AH,AH 
15A9    50                        PUSH        AX 
15AA    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
15AD    8A 84 10 24               MOV         AL,byte ptr 0x2410[SI] 
15B1    50                        PUSH        AX 
15B2    B8 00 00                  MOV         AX,App_DATA2 
15B5    50                        PUSH        AX 
15B6    B8 0D 07                  MOV         AX,offset L$547 
15B9    50                        PUSH        AX 
15BA    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
15BF    83 C4 0A                  ADD         SP,0x000a 
15C2                          L$159:
15C2    8D 84 E0 1F               LEA         AX,0x1fe0[SI] 
15C6    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
15C9    80 BC 10 24 00            CMP         byte ptr 0x2410[SI],0x00 
15CE    74 63                     JE          L$165 
15D0    80 BC E0 21 01            CMP         byte ptr 0x21e0[SI],0x01 
15D5    75 5E                     JNE         L$166 
15D7    8B 94 E2 21               MOV         DX,word ptr 0x21e2[SI] 
15DB    8B 84 E4 21               MOV         AX,word ptr 0x21e4[SI] 
15DF    85 C0                     TEST        AX,AX 
15E1    75 37                     JNE         L$164 
15E3    85 D2                     TEST        DX,DX 
15E5    75 33                     JNE         L$164 
15E7    36 C5 1E 00 00            LDS         BX,dword ptr SS:NetworkDriver far * far Platform::network 
15EC    C4 3F                     LES         DI,dword ptr [BX] 
15EE    89 D8                     MOV         AX,BX 
15F0    8C DA                     MOV         DX,DS 
15F2    26 FF 5D 14               CALL        dword ptr ES:0x14[DI] 
15F6    84 C0                     TEST        AL,AL 
15F8    74 05                     JE          L$160 
15FA    BB 5A 07                  MOV         BX,offset L$548 
15FD    EB 03                     JMP         L$161 
15FF                          L$160:
15FF    BB 79 07                  MOV         BX,offset L$549 
1602                          L$161:
1602    B9 00 00                  MOV         CX,App_DATA2 
1605                          L$162:
1605    89 F0                     MOV         AX,SI 
1607    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
160A    0E                        PUSH        CS 
160B    E8 00 00                  CALL        void far App::ShowErrorPage( char const far * ) 
160E                          L$163:
160E    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
1611    C7 84 10 24 00 00         MOV         word ptr 0x2410[SI],0x0000 
1617    E9 DF 00                  JMP         L$175 
161A                          L$164:
161A    89 D3                     MOV         BX,DX 
161C    8E D8                     MOV         DS,AX 
161E    8A 07                     MOV         AL,byte ptr [BX] 
1620    3C 04                     CMP         AL,0x04 
1622    75 13                     JNE         L$167 
1624    89 D0                     MOV         AX,DX 
1626    8C DA                     MOV         DX,DS 
1628    9A 00 00 00 00            CALL        char const far * far HTTPRequest::GetStatusString() 
162D    89 C3                     MOV         BX,AX 
162F    89 D1                     MOV         CX,DX 
1631    EB D2                     JMP         L$162 
1633                          L$165:
1633    EB 5D                     JMP         L$170 
1635                          L$166:
1635    EB 27                     JMP         L$169 
1637                          L$167:
1637    3C 05                     CMP         AL,0x05 
1639    75 0B                     JNE         L$168 
163B    89 F0                     MOV         AX,SI 
163D    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
1640    0E                        PUSH        CS 
1641    E8 00 00                  CALL        void far App::ShowNoHTTPSPage() 
1644    EB C8                     JMP         L$163 
1646                          L$168:
1646    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
1649    80 BC 11 24 00            CMP         byte ptr 0x2411[SI],0x00 
164E    74 65                     JE          L$172 
1650    3C 03                     CMP         AL,0x03 
1652    75 61                     JNE         L$172 
1654    89 F0                     MOV         AX,SI 
1656    8C DA                     MOV         DX,DS 
1658    0E                        PUSH        CS 
1659    E8 00 00                  CALL        void far App::ShowRequestedDownloadDialogPage() 
165C    EB B0                     JMP         L$163 
165E                          L$169:
165E    80 BC E0 21 00            CMP         byte ptr 0x21e0[SI],0x00 
1663    75 50                     JNE         L$172 
1665    8C DA                     MOV         DX,DS 
1667    0E                        PUSH        CS 
1668    E8 00 00                  CALL        char const far * far LoadTask::GetURL() 
166B    89 C3                     MOV         BX,AX 
166D    89 D1                     MOV         CX,DX 
166F    8C D2                     MOV         DX,SS 
1671    8D 86 AA FD               LEA         AX,-0x256[BP] 
1675    9A 00 00 00 00            CALL        strcpy_ 
167A    8D 84 22 1D               LEA         AX,0x1d22[SI] 
167E    8C D1                     MOV         CX,SS 
1680    8D 9E AA FD               LEA         BX,-0x256[BP] 
1684    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
1687    9A 00 00 00 00            CALL        void far AppInterface::UpdateAddressBar( URL const far & ) 
168C    BB 98 07                  MOV         BX,offset L$550 
168F    E9 70 FF                  JMP         L$161 
1692                          L$170:
1692    8B 94 EA 21               MOV         DX,word ptr 0x21ea[SI] 
1696    8B 9C EC 21               MOV         BX,word ptr 0x21ec[SI] 
169A    85 DB                     TEST        BX,BX 
169C    75 04                     JNE         L$171 
169E    85 D2                     TEST        DX,DX 
16A0    74 15                     JE          L$173 
16A2                          L$171:
16A2    8C DA                     MOV         DX,DS 
16A4    0E                        PUSH        CS 
16A5    E8 00 00                  CALL        bool far LoadTask::IsBusy() 
16A8    84 C0                     TEST        AL,AL 
16AA    75 4D                     JNE         L$175 
16AC    89 F0                     MOV         AX,SI 
16AE    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
16B1    0E                        PUSH        CS 
16B2    E8 00 00                  CALL        void far App::FinishFileDownload() 
16B5                          L$172:
16B5    EB 42                     JMP         L$175 
16B7                          L$173:
16B7    8D 9C F0 12               LEA         BX,0x12f0[SI] 
16BB    80 7F 04 05               CMP         byte ptr 0x4[BX],0x05 
16BF    74 38                     JE          L$175 
16C1    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
16C5    74 10                     JE          L$174 
16C7    B8 00 00                  MOV         AX,App_DATA2 
16CA    50                        PUSH        AX 
16CB    B8 A7 07                  MOV         AX,offset L$551 
16CE    50                        PUSH        AX 
16CF    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
16D4    83 C4 04                  ADD         SP,0x0004 
16D7                          L$174:
16D7    8D 84 F0 12               LEA         AX,0x12f0[SI] 
16DB    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
16DE    9A 00 00 00 00            CALL        void far HTMLParser::Finish() 
16E3    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
16E7    74 10                     JE          L$175 
16E9    B8 00 00                  MOV         AX,App_DATA2 
16EC    50                        PUSH        AX 
16ED    B8 D0 07                  MOV         AX,offset L$552 
16F0    50                        PUSH        AX 
16F1    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
16F6    83 C4 04                  ADD         SP,0x0004 
16F9                          L$175:
16F9    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
16FD    74 10                     JE          L$176 
16FF    B8 00 00                  MOV         AX,App_DATA2 
1702    50                        PUSH        AX 
1703    B8 F8 07                  MOV         AX,offset L$553 
1706    50                        PUSH        AX 
1707    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
170C    83 C4 04                  ADD         SP,0x0004 
170F                          L$176:
170F    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
1713    74 10                     JE          L$177 
1715    B8 00 00                  MOV         AX,App_DATA2 
1718    50                        PUSH        AX 
1719    B8 1D 08                  MOV         AX,offset L$554 
171C    50                        PUSH        AX 
171D    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
1722    83 C4 04                  ADD         SP,0x0004 
1725                          L$177:
1725    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
1728    80 BC 12 24 00            CMP         byte ptr 0x2412[SI],0x00 
172D    74 1A                     JE          L$178 
172F    8B 94 EA 21               MOV         DX,word ptr 0x21ea[SI] 
1733    8B 84 EC 21               MOV         AX,word ptr 0x21ec[SI] 
1737    85 C0                     TEST        AX,AX 
1739    75 0E                     JNE         L$178 
173B    85 D2                     TEST        DX,DX 
173D    75 0A                     JNE         L$178 
173F    31 DB                     XOR         BX,BX 
1741    89 F0                     MOV         AX,SI 
1743    8C DA                     MOV         DX,DS 
1745    0E                        PUSH        CS 
1746    E8 00 00                  CALL        void far App::SetBulkTransferActive( bool ) 
1749                          L$178:
1749    8D 84 F8 21               LEA         AX,0x21f8[SI] 
174D    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
1750    0E                        PUSH        CS 
1751    E8 00 00                  CALL        bool far LoadTask::HasContent() 
1754    84 C0                     TEST        AL,AL 
1756    74 04                     JE          L$179 
1758    B3 01                     MOV         BL,0x01 
175A    EB 02                     JMP         L$180 
175C                          L$179:
175C    30 DB                     XOR         BL,BL 
175E                          L$180:
175E    88 D9                     MOV         CL,BL 
1760    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
1764    74 2B                     JE          L$181 
1766    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
1769    FF B4 16 24               PUSH        word ptr 0x2416[SI] 
176D    FF B4 14 24               PUSH        word ptr 0x2414[SI] 
1771    8D 84 F8 21               LEA         AX,0x21f8[SI] 
1775    8C DA                     MOV         DX,DS 
1777    0E                        PUSH        CS 
1778    E8 00 00                  CALL        bool far LoadTask::IsBusy() 
177B    30 E4                     XOR         AH,AH 
177D    50                        PUSH        AX 
177E    30 FF                     XOR         BH,BH 
1780    53                        PUSH        BX 
1781    B8 00 00                  MOV         AX,App_DATA2 
1784    50                        PUSH        AX 
1785    B8 3C 08                  MOV         AX,offset L$555 
1788    50                        PUSH        AX 
1789    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
178E    83 C4 0C                  ADD         SP,0x000c 
1791                          L$181:
1791    84 C9                     TEST        CL,CL 
1793    75 03                     JNE         L$182 
1795    E9 B1 01                  JMP         L$194 
1798                          L$182:
1798    9A 00 00 00 00            CALL        clock_ 
179D    05 C8 00                  ADD         AX,0x00c8 
17A0    89 46 58                  MOV         word ptr 0x58[BP],AX 
17A3    83 D2 00                  ADC         DX,0x0000 
17A6    89 56 54                  MOV         word ptr 0x54[BP],DX 
17A9    C7 46 4C 00 00            MOV         word ptr 0x4c[BP],0x0000 
17AE                          L$183:
17AE    B8 00 02                  MOV         AX,0x0200 
17B1    50                        PUSH        AX 
17B2    8D 84 B6 26               LEA         AX,0x26b6[SI] 
17B6    89 46 60                  MOV         word ptr 0x60[BP],AX 
17B9    8D BC F8 21               LEA         DI,0x21f8[SI] 
17BD    89 C3                     MOV         BX,AX 
17BF    8B 4E 78                  MOV         CX,word ptr 0x78[BP] 
17C2    89 F8                     MOV         AX,DI 
17C4    89 CA                     MOV         DX,CX 
17C6    0E                        PUSH        CS 
17C7    E8 00 00                  CALL        int unsigned far LoadTask::GetContent( char far *, int unsigned ) 
17CA    89 C2                     MOV         DX,AX 
17CC    85 C0                     TEST        AX,AX 
17CE    74 56                     JE          L$184 
17D0    01 46 4C                  ADD         word ptr 0x4c[BP],AX 
17D3    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
17D6    C4 8C 14 24               LES         CX,dword ptr 0x2414[SI] 
17DA    89 CB                     MOV         BX,CX 
17DC    26 8A 47 02               MOV         AL,byte ptr ES:0x2[BX] 
17E0    24 7F                     AND         AL,0x7f 
17E2    34 C0                     XOR         AL,0xc0 
17E4    04 40                     ADD         AL,0x40 
17E6    98                        CBW         
17E7    89 C3                     MOV         BX,AX 
17E9    D1 E3                     SHL         BX,0x01 
17EB    D1 E3                     SHL         BX,0x01 
17ED    36 C5 BF 00 00            LDS         DI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
17F2    8B 1D                     MOV         BX,word ptr [DI] 
17F4    89 5E 4E                  MOV         word ptr 0x4e[BP],BX 
17F7    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
17FA    89 46 52                  MOV         word ptr 0x52[BP],AX 
17FD    52                        PUSH        DX 
17FE    FF 76 78                  PUSH        word ptr 0x78[BP] 
1801    FF 76 60                  PUSH        word ptr 0x60[BP] 
1804    89 CB                     MOV         BX,CX 
1806    8C C1                     MOV         CX,ES 
1808    89 F8                     MOV         AX,DI 
180A    8C DA                     MOV         DX,DS 
180C    8E 5E 52                  MOV         DS,word ptr 0x52[BP] 
180F    8B 7E 4E                  MOV         DI,word ptr 0x4e[BP] 
1812    FF 5D 24                  CALL        dword ptr 0x24[DI] 
1815    84 C0                     TEST        AL,AL 
1817    75 2E                     JNE         L$185 
1819    8D 84 F8 21               LEA         AX,0x21f8[SI] 
181D    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
1820    0E                        PUSH        CS 
1821    E8 00 00                  CALL        void far LoadTask::Stop() 
1824    EB 21                     JMP         L$185 
1826                          L$184:
1826    B8 01 00                  MOV         AX,0x0001 
1829    50                        PUSH        AX 
182A    8D 84 AE 26               LEA         AX,0x26ae[SI] 
182E    FF 76 78                  PUSH        word ptr 0x78[BP] 
1831    50                        PUSH        AX 
1832    FF 76 78                  PUSH        word ptr 0x78[BP] 
1835    57                        PUSH        DI 
1836    BB 78 08                  MOV         BX,offset L$556 
1839    B9 00 00                  MOV         CX,App_DATA2 
183C    89 F0                     MOV         AX,SI 
183E    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
1841    0E                        PUSH        CS 
1842    E8 00 00                  CALL        void far App::HandleEmptyRead( char const far *, LoadTask far &, long unsigned far &, bool ) 
1845    EB 39                     JMP         L$187 
1847                          L$185:
1847    E8 00 00                  CALL        void far PumpNetwork() 
184A    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
184F    C4 3F                     LES         DI,dword ptr [BX] 
1851    89 D8                     MOV         AX,BX 
1853    8C DA                     MOV         DX,DS 
1855    26 FF 5D 28               CALL        dword ptr ES:0x28[DI] 
1859    9A 00 00 00 00            CALL        clock_ 
185E    3B 56 54                  CMP         DX,word ptr 0x54[BP] 
1861    72 07                     JB          L$186 
1863    75 1B                     JNE         L$187 
1865    3B 46 58                  CMP         AX,word ptr 0x58[BP] 
1868    73 16                     JAE         L$187 
186A                          L$186:
186A    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
186F    C4 3F                     LES         DI,dword ptr [BX] 
1871    89 D8                     MOV         AX,BX 
1873    8C DA                     MOV         DX,DS 
1875    26 FF 5D 30               CALL        dword ptr ES:0x30[DI] 
1879    84 C0                     TEST        AL,AL 
187B    75 03                     JNE         L$187 
187D    E9 2E FF                  JMP         L$183 
1880                          L$187:
1880    83 7E 4C 00               CMP         word ptr 0x4c[BP],0x0000 
1884    74 37                     JE          L$190 
1886    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
1889    80 BC F8 23 01            CMP         byte ptr 0x23f8[SI],0x01 
188E    75 2D                     JNE         L$190 
1890    9A 00 00 00 00            CALL        ImageDecoder far * far ImageDecoder::Get() 
1895    89 C3                     MOV         BX,AX 
1897    85 D2                     TEST        DX,DX 
1899    75 04                     JNE         L$188 
189B    85 C0                     TEST        AX,AX 
189D    74 21                     JE          L$191 
189F                          L$188:
189F    8E DA                     MOV         DS,DX 
18A1    8A 47 08                  MOV         AL,byte ptr 0x8[BX] 
18A4    3C 04                     CMP         AL,0x04 
18A6    75 18                     JNE         L$191 
18A8    31 C0                     XOR         AX,AX 
18AA    50                        PUSH        AX 
18AB    8D 84 22 1D               LEA         AX,0x1d22[SI] 
18AF    BB 80 08                  MOV         BX,offset L$557 
18B2    B9 00 00                  MOV         CX,App_DATA2 
18B5                          L$189:
18B5    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
18B8    9A 00 00 00 00            CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
18BD                          L$190:
18BD    E9 6C 02                  JMP         L$206 
18C0                          L$191:
18C0    8D BC F8 21               LEA         DI,0x21f8[SI] 
18C4    89 F8                     MOV         AX,DI 
18C6    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
18C9    0E                        PUSH        CS 
18CA    E8 00 00                  CALL        bool far LoadTask::IsDownloadComplete() 
18CD    8D 94 22 1D               LEA         DX,0x1d22[SI] 
18D1    89 56 5A                  MOV         word ptr 0x5a[BP],DX 
18D4    84 C0                     TEST        AL,AL 
18D6    74 4C                     JE          L$193 
18D8    31 C0                     XOR         AX,AX 
18DA    50                        PUSH        AX 
18DB    BB 96 08                  MOV         BX,offset L$558 
18DE    B9 00 00                  MOV         CX,App_DATA2 
18E1    89 D0                     MOV         AX,DX 
18E3    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
18E6    9A 00 00 00 00            CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
18EB    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
18EF    D0 E8                     SHR         AL,0x01 
18F1    D0 E8                     SHR         AL,0x01 
18F3    24 01                     AND         AL,0x01 
18F5    74 2A                     JE          L$192 
18F7    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
18FA    FF B4 16 24               PUSH        word ptr 0x2416[SI] 
18FE    FF B4 14 24               PUSH        word ptr 0x2414[SI] 
1902    89 F8                     MOV         AX,DI 
1904    8C DA                     MOV         DX,DS 
1906    0E                        PUSH        CS 
1907    E8 00 00                  CALL        long far LoadTask::GetBytesDownloaded() 
190A    52                        PUSH        DX 
190B    50                        PUSH        AX 
190C    9A 00 00 00 00            CALL        clock_ 
1911    52                        PUSH        DX 
1912    50                        PUSH        AX 
1913    B8 00 00                  MOV         AX,App_DATA2 
1916    50                        PUSH        AX 
1917    B8 A3 08                  MOV         AX,offset L$559 
191A    50                        PUSH        AX 
191B    E8 00 00                  CALL        void far NetworkStatsLog( char const far *, ... ) 
191E    83 C4 10                  ADD         SP,0x0010 
1921                          L$192:
1921    E9 08 02                  JMP         L$206 
1924                          L$193:
1924    FF 76 78                  PUSH        word ptr 0x78[BP] 
1927    57                        PUSH        DI 
1928    B8 00 00                  MOV         AX,App_DATA2 
192B    50                        PUSH        AX 
192C    B8 D6 08                  MOV         AX,offset L$560 
192F    50                        PUSH        AX 
1930    BB 40 00                  MOV         BX,0x0040 
1933    8C D2                     MOV         DX,SS 
1935    8D 46 0A                  LEA         AX,0xa[BP] 
1938    E8 00 00                  CALL        void far FormatLoadProgress( char far *, int, char const far *, LoadTask far & ) 
193B    31 C0                     XOR         AX,AX 
193D    50                        PUSH        AX 
193E    8C D1                     MOV         CX,SS 
1940    8D 5E 0A                  LEA         BX,0xa[BP] 
1943    8B 46 5A                  MOV         AX,word ptr 0x5a[BP] 
1946    E9 6C FF                  JMP         L$189 
1949                          L$194:
1949    8D 84 F8 21               LEA         AX,0x21f8[SI] 
194D    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
1950    0E                        PUSH        CS 
1951    E8 00 00                  CALL        bool far LoadTask::IsBusy() 
1954    84 C0                     TEST        AL,AL 
1956    75 C9                     JNE         L$192 
1958    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
195C    74 1B                     JE          L$195 
195E    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
1961    FF B4 16 24               PUSH        word ptr 0x2416[SI] 
1965    FF B4 14 24               PUSH        word ptr 0x2414[SI] 
1969    B8 00 00                  MOV         AX,App_DATA2 
196C    50                        PUSH        AX 
196D    B8 E4 08                  MOV         AX,offset L$561 
1970    50                        PUSH        AX 
1971    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
1976    83 C4 08                  ADD         SP,0x0008 
1979                          L$195:
1979    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
197C    8B 94 14 24               MOV         DX,word ptr 0x2414[SI] 
1980    8B 84 16 24               MOV         AX,word ptr 0x2416[SI] 
1984    85 C0                     TEST        AX,AX 
1986    75 04                     JNE         L$196 
1988    85 D2                     TEST        DX,DX 
198A    74 4F                     JE          L$199 
198C                          L$196:
198C    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
1990    D0 E8                     SHR         AL,0x01 
1992    D0 E8                     SHR         AL,0x01 
1994    24 01                     AND         AL,0x01 
1996    74 2C                     JE          L$198 
1998    8A 44 40                  MOV         AL,byte ptr 0x40[SI] 
199B    84 C0                     TEST        AL,AL 
199D    74 02                     JE          L$197 
199F    B0 01                     MOV         AL,0x01 
19A1                          L$197:
19A1    30 E4                     XOR         AH,AH 
19A3    50                        PUSH        AX 
19A4    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
19A7    FF B4 16 24               PUSH        word ptr 0x2416[SI] 
19AB    FF B4 14 24               PUSH        word ptr 0x2414[SI] 
19AF    9A 00 00 00 00            CALL        clock_ 
19B4    52                        PUSH        DX 
19B5    50                        PUSH        AX 
19B6    B8 00 00                  MOV         AX,App_DATA2 
19B9    50                        PUSH        AX 
19BA    B8 16 09                  MOV         AX,offset L$562 
19BD    50                        PUSH        AX 
19BE    E8 00 00                  CALL        void far NetworkStatsLog( char const far *, ... ) 
19C1    83 C4 0E                  ADD         SP,0x000e 
19C4                          L$198:
19C4    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
19C7    80 BC 13 24 00            CMP         byte ptr 0x2413[SI],0x00 
19CC    74 10                     JE          L$200 
19CE    8B 94 5A 02               MOV         DX,word ptr 0x25a[SI] 
19D2    8B 84 5C 02               MOV         AX,word ptr 0x25c[SI] 
19D6    89 56 5C                  MOV         word ptr 0x5c[BP],DX 
19D9    EB 0E                     JMP         L$201 
19DB                          L$199:
19DB    E9 38 01                  JMP         L$205 
19DE                          L$200:
19DE    8B 84 14 24               MOV         AX,word ptr 0x2414[SI] 
19E2    89 46 5C                  MOV         word ptr 0x5c[BP],AX 
19E5    8B 84 16 24               MOV         AX,word ptr 0x2416[SI] 
19E9                          L$201:
19E9    89 46 5E                  MOV         word ptr 0x5e[BP],AX 
19EC    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
19EF    C6 84 13 24 00            MOV         byte ptr 0x2413[SI],0x00 
19F4    C4 94 14 24               LES         DX,dword ptr 0x2414[SI] 
19F8    89 D3                     MOV         BX,DX 
19FA    26 8A 47 02               MOV         AL,byte ptr ES:0x2[BX] 
19FE    24 7F                     AND         AL,0x7f 
1A00    34 C0                     XOR         AL,0xc0 
1A02    04 40                     ADD         AL,0x40 
1A04    98                        CBW         
1A05    89 C3                     MOV         BX,AX 
1A07    D1 E3                     SHL         BX,0x01 
1A09    D1 E3                     SHL         BX,0x01 
1A0B    36 C5 BF 00 00            LDS         DI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
1A10    8B 1D                     MOV         BX,word ptr [DI] 
1A12    89 5E 4E                  MOV         word ptr 0x4e[BP],BX 
1A15    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
1A18    89 46 50                  MOV         word ptr 0x50[BP],AX 
1A1B    8D 84 F8 21               LEA         AX,0x21f8[SI] 
1A1F    89 46 52                  MOV         word ptr 0x52[BP],AX 
1A22    FF 76 78                  PUSH        word ptr 0x78[BP] 
1A25    50                        PUSH        AX 
1A26    89 D3                     MOV         BX,DX 
1A28    8C C1                     MOV         CX,ES 
1A2A    89 F8                     MOV         AX,DI 
1A2C    8C DA                     MOV         DX,DS 
1A2E    C5 7E 4E                  LDS         DI,dword ptr 0x4e[BP] 
1A31    FF 5D 28                  CALL        dword ptr 0x28[DI] 
1A34    8B 46 52                  MOV         AX,word ptr 0x52[BP] 
1A37    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
1A3A    E8 00 00                  CALL        long far GetNetworkStatusTaskBytes( LoadTask far & ) 
1A3D    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
1A40    01 84 2E 26               ADD         word ptr 0x262e[SI],AX 
1A44    11 94 30 26               ADC         word ptr 0x2630[SI],DX 
1A48    8B 46 52                  MOV         AX,word ptr 0x52[BP] 
1A4B    8C DA                     MOV         DX,DS 
1A4D    0E                        PUSH        CS 
1A4E    E8 00 00                  CALL        void far LoadTask::Stop() 
1A51    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
1A54    C7 84 06 24 00 00         MOV         word ptr 0x2406[SI],0x0000 
1A5A    C7 84 08 24 00 00         MOV         word ptr 0x2408[SI],0x0000 
1A60    C7 84 0A 24 00 00         MOV         word ptr 0x240a[SI],0x0000 
1A66    C7 84 0C 24 00 00         MOV         word ptr 0x240c[SI],0x0000 
1A6C    1E                        PUSH        DS 
1A6D    FF 76 52                  PUSH        word ptr 0x52[BP] 
1A70    8B 5E 5C                  MOV         BX,word ptr 0x5c[BP] 
1A73    8B 4E 5E                  MOV         CX,word ptr 0x5e[BP] 
1A76    89 F0                     MOV         AX,SI 
1A78    8C DA                     MOV         DX,DS 
1A7A    9A 00 00 00 00            CALL        Node far * far Page::ProcessNextLoadTask( Node far *, LoadTask far & ) 
1A7F    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
1A82    89 84 14 24               MOV         word ptr 0x2414[SI],AX 
1A86    89 94 16 24               MOV         word ptr 0x2416[SI],DX 
1A8A    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
1A8E    D0 E8                     SHR         AL,0x01 
1A90    D0 E8                     SHR         AL,0x01 
1A92    24 01                     AND         AL,0x01 
1A94    74 32                     JE          L$203 
1A96    36 A0 1C 00               MOV         AL,byte ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x1c 
1A9A    98                        CBW         
1A9B    50                        PUSH        AX 
1A9C    8A 44 40                  MOV         AL,byte ptr 0x40[SI] 
1A9F    84 C0                     TEST        AL,AL 
1AA1    74 02                     JE          L$202 
1AA3    B0 01                     MOV         AL,0x01 
1AA5                          L$202:
1AA5    30 E4                     XOR         AH,AH 
1AA7    50                        PUSH        AX 
1AA8    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
1AAB    FF B4 16 24               PUSH        word ptr 0x2416[SI] 
1AAF    FF B4 14 24               PUSH        word ptr 0x2414[SI] 
1AB3    9A 00 00 00 00            CALL        clock_ 
1AB8    52                        PUSH        DX 
1AB9    50                        PUSH        AX 
1ABA    B8 00 00                  MOV         AX,App_DATA2 
1ABD    50                        PUSH        AX 
1ABE    B8 51 09                  MOV         AX,offset L$563 
1AC1    50                        PUSH        AX 
1AC2    E8 00 00                  CALL        void far NetworkStatsLog( char const far *, ... ) 
1AC5    83 C4 10                  ADD         SP,0x0010 
1AC8                          L$203:
1AC8    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
1ACB    8B 94 14 24               MOV         DX,word ptr 0x2414[SI] 
1ACF    8B 84 16 24               MOV         AX,word ptr 0x2416[SI] 
1AD3    85 C0                     TEST        AX,AX 
1AD5    75 3F                     JNE         L$205 
1AD7    85 D2                     TEST        DX,DX 
1AD9    75 3B                     JNE         L$205 
1ADB    80 7C 40 00               CMP         byte ptr 0x40[SI],0x00 
1ADF    74 35                     JE          L$205 
1AE1    36 A0 1C 00               MOV         AL,byte ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x1c 
1AE5    84 C0                     TEST        AL,AL 
1AE7    74 1B                     JE          L$204 
1AE9    31 C0                     XOR         AX,AX 
1AEB    50                        PUSH        AX 
1AEC    8B 84 46 02               MOV         AX,word ptr 0x246[SI] 
1AF0    8B 94 48 02               MOV         DX,word ptr 0x248[SI] 
1AF4    05 22 1D                  ADD         AX,0x1d22 
1AF7    BB 97 09                  MOV         BX,offset L$564 
1AFA    B9 00 00                  MOV         CX,App_DATA2 
1AFD    9A 00 00 00 00            CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
1B02    EB 12                     JMP         L$205 
1B04                          L$204:
1B04    8B 84 46 02               MOV         AX,word ptr 0x246[SI] 
1B08    8B 94 48 02               MOV         DX,word ptr 0x248[SI] 
1B0C    05 22 1D                  ADD         AX,0x1d22 
1B0F    31 DB                     XOR         BX,BX 
1B11    9A 00 00 00 00            CALL        void far AppInterface::ClearStatusMessage( StatusBarNode::StatusType ) 
1B16                          L$205:
1B16    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
1B1A    74 10                     JE          L$206 
1B1C    B8 00 00                  MOV         AX,App_DATA2 
1B1F    50                        PUSH        AX 
1B20    B8 B7 09                  MOV         AX,offset L$565 
1B23    50                        PUSH        AX 
1B24    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
1B29    83 C4 04                  ADD         SP,0x0004 
1B2C                          L$206:
1B2C    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
1B30    74 10                     JE          L$207 
1B32    B8 00 00                  MOV         AX,App_DATA2 
1B35    50                        PUSH        AX 
1B36    B8 DE 09                  MOV         AX,offset L$566 
1B39    50                        PUSH        AX 
1B3A    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
1B3F    83 C4 04                  ADD         SP,0x0004 
1B42                          L$207:
1B42    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
1B46    74 10                     JE          L$208 
1B48    B8 00 00                  MOV         AX,App_DATA2 
1B4B    50                        PUSH        AX 
1B4C    B8 00 0A                  MOV         AX,offset L$567 
1B4F    50                        PUSH        AX 
1B50    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
1B55    83 C4 04                  ADD         SP,0x0004 
1B58                          L$208:
1B58    E8 00 00                  CALL        void far PumpNetwork() 
1B5B    89 F0                     MOV         AX,SI 
1B5D    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
1B60    9A 00 00 00 00            CALL        void far Layout::Update() 
1B65    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
1B69    74 20                     JE          L$209 
1B6B    B8 00 00                  MOV         AX,App_DATA2 
1B6E    50                        PUSH        AX 
1B6F    B8 24 0A                  MOV         AX,offset L$568 
1B72    50                        PUSH        AX 
1B73    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
1B78    83 C4 04                  ADD         SP,0x0004 
1B7B    B8 00 00                  MOV         AX,App_DATA2 
1B7E    50                        PUSH        AX 
1B7F    B8 47 0A                  MOV         AX,offset L$569 
1B82    50                        PUSH        AX 
1B83    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
1B88    83 C4 04                  ADD         SP,0x0004 
1B8B                          L$209:
1B8B    E8 00 00                  CALL        void far PumpNetwork() 
1B8E    8D 84 E0 02               LEA         AX,0x2e0[SI] 
1B92    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
1B95    9A 00 00 00 00            CALL        void far PageRenderer::Update() 
1B9A    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
1B9E    74 20                     JE          L$210 
1BA0    B8 00 00                  MOV         AX,App_DATA2 
1BA3    50                        PUSH        AX 
1BA4    B8 6D 0A                  MOV         AX,offset L$570 
1BA7    50                        PUSH        AX 
1BA8    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
1BAD    83 C4 04                  ADD         SP,0x0004 
1BB0    B8 00 00                  MOV         AX,App_DATA2 
1BB3    50                        PUSH        AX 
1BB4    B8 92 0A                  MOV         AX,offset L$571 
1BB7    50                        PUSH        AX 
1BB8    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
1BBD    83 C4 04                  ADD         SP,0x0004 
1BC0                          L$210:
1BC0    E8 00 00                  CALL        void far PumpNetwork() 
1BC3    8D BC 22 1D               LEA         DI,0x1d22[SI] 
1BC7    89 F8                     MOV         AX,DI 
1BC9    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
1BCC    9A 00 00 00 00            CALL        void far AppInterface::Update() 
1BD1    89 F0                     MOV         AX,SI 
1BD3    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
1BD6    0E                        PUSH        CS 
1BD7    E8 00 00                  CALL        void far App::UpdateIdleNetwork() 
1BDA    31 DB                     XOR         BX,BX 
1BDC    89 F0                     MOV         AX,SI 
1BDE    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
1BE1    0E                        PUSH        CS 
1BE2    E8 00 00                  CALL        void far App::MaybeLogLoopNetStats( bool ) 
1BE5    89 F8                     MOV         AX,DI 
1BE7    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
1BEA    9A 00 00 00 00            CALL        void far AppInterface::UpdateStatusBarNetwork() 
1BEF    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
1BF3    75 03                     JNE         L$212 
1BF5                          L$211:
1BF5    E9 B0 F3                  JMP         L$99 
1BF8                          L$212:
1BF8    B8 00 00                  MOV         AX,App_DATA2 
1BFB    50                        PUSH        AX 
1BFC    B8 B2 0A                  MOV         AX,offset L$572 
1BFF    50                        PUSH        AX 
1C00    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
1C05    83 C4 04                  ADD         SP,0x0004 
1C08    C6 46 7A 00               MOV         byte ptr 0x7a[BP],0x00 
1C0C    EB E7                     JMP         L$211 
1C0E                          L$213:
1C0E    8D 66 7C                  LEA         SP,0x7c[BP] 
1C11    5D                        POP         BP 
1C12    5F                        POP         DI 
1C13    5E                        POP         SI 
1C14    59                        POP         CX 
1C15    CA 04 00                  RETF        0x0004 

Routine Size: 4923 bytes,    Routine Base: App_TEXT + 08DD

1C18                          void far LoadTask::Load( HTTPRequest::RequestType, char const far *, HTTPOptions far *, int ):
1C18    51                        PUSH        CX 
1C19    56                        PUSH        SI 
1C1A    57                        PUSH        DI 
1C1B    55                        PUSH        BP 
1C1C    89 E5                     MOV         BP,SP 
1C1E    83 EC 16                  SUB         SP,0x0016 
1C21    50                        PUSH        AX 
1C22    52                        PUSH        DX 
1C23    88 5E FE                  MOV         byte ptr -0x2[BP],BL 
1C26    8B 76 0C                  MOV         SI,word ptr 0xc[BP] 
1C29    0E                        PUSH        CS 
1C2A    E8 00 00                  CALL        void far LoadTask::Stop() 
1C2D    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
1C30    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
1C33    C7 87 0E 02 00 00         MOV         word ptr 0x20e[BX],0x0000 
1C39    C7 87 10 02 00 00         MOV         word ptr 0x210[BX],0x0000 
1C3F    C7 87 12 02 00 00         MOV         word ptr 0x212[BX],0x0000 
1C45    C7 87 14 02 00 00         MOV         word ptr 0x214[BX],0x0000 
1C4B    C6 87 16 02 00            MOV         byte ptr 0x216[BX],0x00 
1C50    89 F3                     MOV         BX,SI 
1C52    8B 4E 0E                  MOV         CX,word ptr 0xe[BP] 
1C55    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
1C58    8C DA                     MOV         DX,DS 
1C5A    9A 00 00 00 00            CALL        strcpy_ 
1C5F    BB D1 0A                  MOV         BX,offset L$573 
1C62    B9 00 00                  MOV         CX,App_DATA2 
1C65    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
1C68    8B 56 E6                  MOV         DX,word ptr -0x1a[BP] 
1C6B    9A 00 00 00 00            CALL        strstr_ 
1C70    3B 56 E6                  CMP         DX,word ptr -0x1a[BP] 
1C73    75 13                     JNE         L$215 
1C75    3B 46 E8                  CMP         AX,word ptr -0x18[BP] 
1C78    75 0E                     JNE         L$215 
1C7A                          L$214:
1C7A    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
1C7D    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
1C80    C6 87 00 02 01            MOV         byte ptr 0x200[BX],0x01 
1C85    E9 4C 01                  JMP         L$224 
1C88                          L$215:
1C88    BB D9 0A                  MOV         BX,offset L$574 
1C8B    B9 00 00                  MOV         CX,App_DATA2 
1C8E    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
1C91    8B 56 E6                  MOV         DX,word ptr -0x1a[BP] 
1C94    9A 00 00 00 00            CALL        strstr_ 
1C99    8B 7E E8                  MOV         DI,word ptr -0x18[BP] 
1C9C    83 C7 07                  ADD         DI,0x0007 
1C9F    3B 56 E6                  CMP         DX,word ptr -0x1a[BP] 
1CA2    75 30                     JNE         L$216 
1CA4    3B 46 E8                  CMP         AX,word ptr -0x18[BP] 
1CA7    75 2B                     JNE         L$216 
1CA9    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
1CAC    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
1CAF    C6 87 00 02 00            MOV         byte ptr 0x200[BX],0x00 
1CB4    BB E1 0A                  MOV         BX,offset L$575 
1CB7    B9 00 00                  MOV         CX,App_DATA2 
1CBA    89 F8                     MOV         AX,DI 
1CBC    8C DA                     MOV         DX,DS 
1CBE    9A 00 00 00 00            CALL        fopen_ 
1CC3    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
1CC6    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
1CC9    89 87 02 02               MOV         word ptr 0x202[BX],AX 
1CCD    89 97 04 02               MOV         word ptr 0x204[BX],DX 
1CD1    E9 00 01                  JMP         L$224 
1CD4                          L$216:
1CD4    BB E4 0A                  MOV         BX,offset L$576 
1CD7    B9 00 00                  MOV         CX,App_DATA2 
1CDA    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
1CDD    8B 56 E6                  MOV         DX,word ptr -0x1a[BP] 
1CE0    9A 00 00 00 00            CALL        strstr_ 
1CE5    3B 56 E6                  CMP         DX,word ptr -0x1a[BP] 
1CE8    75 20                     JNE         L$217 
1CEA    3B 46 E8                  CMP         AX,word ptr -0x18[BP] 
1CED    75 1B                     JNE         L$217 
1CEF    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
1CF2    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
1CF5    C6 87 00 02 01            MOV         byte ptr 0x200[BX],0x01 
1CFA    83 C3 05                  ADD         BX,0x0005 
1CFD    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
1D00    05 04 00                  ADD         AX,0x0004 
1D03    8C D9                     MOV         CX,DS 
1D05    8C DA                     MOV         DX,DS 
1D07    E9 C5 00                  JMP         L$223 
1D0A                          L$217:
1D0A    BB ED 0A                  MOV         BX,offset L$577 
1D0D    B9 00 00                  MOV         CX,App_DATA2 
1D10    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
1D13    8B 56 E6                  MOV         DX,word ptr -0x1a[BP] 
1D16    9A 00 00 00 00            CALL        strstr_ 
1D1B    85 D2                     TEST        DX,DX 
1D1D    74 03                     JE          L$219 
1D1F                          L$218:
1D1F    E9 58 FF                  JMP         L$214 
1D22                          L$219:
1D22    85 C0                     TEST        AX,AX 
1D24    75 F9                     JNE         L$218 
1D26    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
1D29    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
1D2C    C6 87 00 02 00            MOV         byte ptr 0x200[BX],0x00 
1D31    BB F1 0A                  MOV         BX,offset L$578 
1D34    B9 00 00                  MOV         CX,App_DATA2 
1D37    89 F0                     MOV         AX,SI 
1D39    8B 56 0E                  MOV         DX,word ptr 0xe[BP] 
1D3C    9A 00 00 00 00            CALL        fopen_ 
1D41    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
1D44    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
1D47    89 87 02 02               MOV         word ptr 0x202[BX],AX 
1D4B    89 97 04 02               MOV         word ptr 0x204[BX],DX 
1D4F    8B 87 02 02               MOV         AX,word ptr 0x202[BX] 
1D53    85 D2                     TEST        DX,DX 
1D55    75 04                     JNE         L$220 
1D57    85 C0                     TEST        AX,AX 
1D59    74 1C                     JE          L$221 
1D5B                          L$220:
1D5B    BB F4 0A                  MOV         BX,offset L$579 
1D5E    B9 00 00                  MOV         CX,App_DATA2 
1D61    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
1D64    8C DA                     MOV         DX,DS 
1D66    9A 00 00 00 00            CALL        strcpy_ 
1D6B    89 F3                     MOV         BX,SI 
1D6D    8B 4E 0E                  MOV         CX,word ptr 0xe[BP] 
1D70    89 F8                     MOV         AX,DI 
1D72    8B 56 E6                  MOV         DX,word ptr -0x1a[BP] 
1D75    EB 58                     JMP         L$223 
1D77                          L$221:
1D77    8E 5E 0E                  MOV         DS,word ptr 0xe[BP] 
1D7A    8A 04                     MOV         AL,byte ptr [SI] 
1D7C    3C 41                     CMP         AL,0x41 
1D7E    72 26                     JB          L$222 
1D80    3C 7A                     CMP         AL,0x7a 
1D82    77 22                     JA          L$222 
1D84    80 7C 01 3A               CMP         byte ptr 0x1[SI],0x3a 
1D88    75 1C                     JNE         L$222 
1D8A    80 7C 02 5C               CMP         byte ptr 0x2[SI],0x5c 
1D8E    75 16                     JNE         L$222 
1D90    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
1D93    C6 87 00 02 00            MOV         byte ptr 0x200[BX],0x00 
1D98    C7 87 02 02 00 00         MOV         word ptr 0x202[BX],0x0000 
1D9E    C7 87 04 02 00 00         MOV         word ptr 0x204[BX],0x0000 
1DA4    EB 2E                     JMP         L$224 
1DA6                          L$222:
1DA6    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
1DA9    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
1DAC    C6 87 00 02 01            MOV         byte ptr 0x200[BX],0x01 
1DB1    BB FC 0A                  MOV         BX,offset L$580 
1DB4    B9 00 00                  MOV         CX,App_DATA2 
1DB7    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
1DBA    8C DA                     MOV         DX,DS 
1DBC    9A 00 00 00 00            CALL        strcpy_ 
1DC1    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
1DC4    05 07 00                  ADD         AX,0x0007 
1DC7    89 F3                     MOV         BX,SI 
1DC9    8B 4E 0E                  MOV         CX,word ptr 0xe[BP] 
1DCC    8B 56 E6                  MOV         DX,word ptr -0x1a[BP] 
1DCF                          L$223:
1DCF    9A 00 00 00 00            CALL        strcpy_ 
1DD4                          L$224:
1DD4    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
1DD7    89 5E FC                  MOV         word ptr -0x4[BP],BX 
1DDA    8B 46 E6                  MOV         AX,word ptr -0x1a[BP] 
1DDD    89 46 F8                  MOV         word ptr -0x8[BP],AX 
1DE0    8E D8                     MOV         DS,AX 
1DE2    EB 01                     JMP         L$226 
1DE4                          L$225:
1DE4    43                        INC         BX 
1DE5                          L$226:
1DE5    8A 07                     MOV         AL,byte ptr [BX] 
1DE7    84 C0                     TEST        AL,AL 
1DE9    74 09                     JE          L$227 
1DEB    3C 5C                     CMP         AL,0x5c 
1DED    75 F5                     JNE         L$225 
1DEF    C6 07 2F                  MOV         byte ptr [BX],0x2f 
1DF2    EB F0                     JMP         L$225 
1DF4                          L$227:
1DF4    BB 04 0B                  MOV         BX,offset L$581 
1DF7    B9 00 00                  MOV         CX,App_DATA2 
1DFA    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
1DFD    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
1E00    9A 00 00 00 00            CALL        strstr_ 
1E05    85 D2                     TEST        DX,DX 
1E07    75 04                     JNE         L$228 
1E09    85 C0                     TEST        AX,AX 
1E0B    74 0D                     JE          L$229 
1E0D                          L$228:
1E0D    89 C3                     MOV         BX,AX 
1E0F    43                        INC         BX 
1E10    43                        INC         BX 
1E11    89 D1                     MOV         CX,DX 
1E13    9A 00 00 00 00            CALL        strcpy_ 
1E18    EB DA                     JMP         L$227 
1E1A                          L$229:
1E1A    BB 08 0B                  MOV         BX,offset L$582 
1E1D    B9 00 00                  MOV         CX,App_DATA2 
1E20    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
1E23    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
1E26    9A 00 00 00 00            CALL        strstr_ 
1E2B    89 46 F0                  MOV         word ptr -0x10[BP],AX 
1E2E    89 D7                     MOV         DI,DX 
1E30    BB 0D 0B                  MOV         BX,offset L$583 
1E33    B9 00 00                  MOV         CX,App_DATA2 
1E36    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
1E39    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
1E3C    9A 00 00 00 00            CALL        strstr_ 
1E41    89 46 F6                  MOV         word ptr -0xa[BP],AX 
1E44    85 D2                     TEST        DX,DX 
1E46    75 04                     JNE         L$230 
1E48    85 C0                     TEST        AX,AX 
1E4A    74 06                     JE          L$231 
1E4C                          L$230:
1E4C    05 03 00                  ADD         AX,0x0003 
1E4F    89 46 F6                  MOV         word ptr -0xa[BP],AX 
1E52                          L$231:
1E52    85 FF                     TEST        DI,DI 
1E54    75 06                     JNE         L$232 
1E56    83 7E F0 00               CMP         word ptr -0x10[BP],0x0000 
1E5A    74 23                     JE          L$234 
1E5C                          L$232:
1E5C    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
1E5F    3B 46 FC                  CMP         AX,word ptr -0x4[BP] 
1E62    76 1B                     JBE         L$234 
1E64    89 7E F2                  MOV         word ptr -0xe[BP],DI 
1E67    89 C6                     MOV         SI,AX 
1E69    4E                        DEC         SI 
1E6A    8E 5E F2                  MOV         DS,word ptr -0xe[BP] 
1E6D                          L$233:
1E6D    3B 76 FC                  CMP         SI,word ptr -0x4[BP] 
1E70    76 0F                     JBE         L$235 
1E72    80 3C 2F                  CMP         byte ptr [SI],0x2f 
1E75    74 0A                     JE          L$235 
1E77    3B 76 F6                  CMP         SI,word ptr -0xa[BP] 
1E7A    76 05                     JBE         L$235 
1E7C    4E                        DEC         SI 
1E7D    EB EE                     JMP         L$233 
1E7F                          L$234:
1E7F    EB 6A                     JMP         L$239 
1E81                          L$235:
1E81    8E 5E F2                  MOV         DS,word ptr -0xe[BP] 
1E84    80 3C 2F                  CMP         byte ptr [SI],0x2f 
1E87    75 05                     JNE         L$236 
1E89    3B 76 FC                  CMP         SI,word ptr -0x4[BP] 
1E8C    77 34                     JA          L$238 
1E8E                          L$236:
1E8E    85 FF                     TEST        DI,DI 
1E90    75 06                     JNE         L$237 
1E92    83 7E F0 00               CMP         word ptr -0x10[BP],0x0000 
1E96    74 53                     JE          L$239 
1E98                          L$237:
1E98    8B 5E F0                  MOV         BX,word ptr -0x10[BP] 
1E9B    83 C3 03                  ADD         BX,0x0003 
1E9E    89 F9                     MOV         CX,DI 
1EA0    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
1EA3    89 FA                     MOV         DX,DI 
1EA5    9A 00 00 00 00            CALL        strcpy_ 
1EAA    BB 16 0B                  MOV         BX,offset L$585 
1EAD    B9 00 00                  MOV         CX,App_DATA2 
1EB0    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
1EB3    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
1EB6    9A 00 00 00 00            CALL        strstr_ 
1EBB    89 46 F0                  MOV         word ptr -0x10[BP],AX 
1EBE    89 D7                     MOV         DI,DX 
1EC0    EB CC                     JMP         L$236 
1EC2                          L$238:
1EC2    8B 5E F0                  MOV         BX,word ptr -0x10[BP] 
1EC5    83 C3 03                  ADD         BX,0x0003 
1EC8    89 F9                     MOV         CX,DI 
1ECA    89 F0                     MOV         AX,SI 
1ECC    8C DA                     MOV         DX,DS 
1ECE    9A 00 00 00 00            CALL        strcpy_ 
1ED3    BB 11 0B                  MOV         BX,offset L$584 
1ED6    B9 00 00                  MOV         CX,App_DATA2 
1ED9    89 F0                     MOV         AX,SI 
1EDB    8B 56 F2                  MOV         DX,word ptr -0xe[BP] 
1EDE    9A 00 00 00 00            CALL        strstr_ 
1EE3    89 46 F0                  MOV         word ptr -0x10[BP],AX 
1EE6    89 D7                     MOV         DI,DX 
1EE8    E9 67 FF                  JMP         L$231 
1EEB                          L$239:
1EEB    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
1EEE    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
1EF1    89 46 FA                  MOV         word ptr -0x6[BP],AX 
1EF4    16                        PUSH        SS 
1EF5    07                        POP         ES 
1EF6    EB 01                     JMP         L$241 
1EF8                          L$240:
1EF8    43                        INC         BX 
1EF9                          L$241:
1EF9    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
1EFC    80 3F 00                  CMP         byte ptr [BX],0x00 
1EFF    74 4B                     JE          L$245 
1F01    89 D9                     MOV         CX,BX 
1F03    8C D8                     MOV         AX,DS 
1F05    8C 5E F4                  MOV         word ptr -0xc[BP],DS 
1F08    8D 7E EA                  LEA         DI,-0x16[BP] 
1F0B    16                        PUSH        SS 
1F0C    1F                        POP         DS 
1F0D    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
1F10    A5                        MOVSW       
1F11    A5                        MOVSW       
1F12    A4                        MOVSB       
1F13    8E D8                     MOV         DS,AX 
1F15    80 3F 26                  CMP         byte ptr [BX],0x26 
1F18    75 DE                     JNE         L$240 
1F1A    31 F6                     XOR         SI,SI 
1F1C    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
1F1F    EB 0F                     JMP         L$244 
1F21                          L$242:
1F21    30 E4                     XOR         AH,AH 
1F23    89 C2                     MOV         DX,AX 
1F25                          L$243:
1F25    3A 52 EA                  CMP         DL,byte ptr -0x16[BP+SI] 
1F28    75 CE                     JNE         L$240 
1F2A    46                        INC         SI 
1F2B    83 FE 04                  CMP         SI,0x0004 
1F2E    7D 1E                     JGE         L$246 
1F30                          L$244:
1F30    89 CF                     MOV         DI,CX 
1F32    01 F7                     ADD         DI,SI 
1F34    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
1F37    84 C0                     TEST        AL,AL 
1F39    74 BD                     JE          L$240 
1F3B    3C 41                     CMP         AL,0x41 
1F3D    72 E2                     JB          L$242 
1F3F    3C 5A                     CMP         AL,0x5a 
1F41    77 DE                     JA          L$242 
1F43    30 E4                     XOR         AH,AH 
1F45    89 C2                     MOV         DX,AX 
1F47    83 C2 20                  ADD         DX,0x0020 
1F4A    EB D9                     JMP         L$243 
1F4C                          L$245:
1F4C    EB 21                     JMP         L$247 
1F4E                          L$246:
1F4E    8D 77 05                  LEA         SI,0x5[BX] 
1F51    89 F0                     MOV         AX,SI 
1F53    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
1F56    9A 00 00 00 00            CALL        strlen_ 
1F5B    40                        INC         AX 
1F5C    50                        PUSH        AX 
1F5D    8D 47 01                  LEA         AX,0x1[BX] 
1F60    89 F3                     MOV         BX,SI 
1F62    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
1F65    89 CA                     MOV         DX,CX 
1F67    9A 00 00 00 00            CALL        memmove_ 
1F6C    E9 7C FF                  JMP         L$239 
1F6F                          L$247:
1F6F    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
1F73    D0 E8                     SHR         AL,0x01 
1F75    D0 E8                     SHR         AL,0x01 
1F77    24 01                     AND         AL,0x01 
1F79    74 31                     JE          L$248 
1F7B    FF 76 E6                  PUSH        word ptr -0x1a[BP] 
1F7E    FF 76 E8                  PUSH        word ptr -0x18[BP] 
1F81    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
1F84    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
1F87    8A 87 00 02               MOV         AL,byte ptr 0x200[BX] 
1F8B    98                        CBW         
1F8C    50                        PUSH        AX 
1F8D    9A 00 00 00 00            CALL        clock_ 
1F92    52                        PUSH        DX 
1F93    50                        PUSH        AX 
1F94    89 D8                     MOV         AX,BX 
1F96    8B 56 E6                  MOV         DX,word ptr -0x1a[BP] 
1F99    E8 00 00                  CALL        char const far * far NetworkStatsTaskName( LoadTask far * ) 
1F9C    52                        PUSH        DX 
1F9D    50                        PUSH        AX 
1F9E    B8 00 00                  MOV         AX,App_DATA2 
1FA1    50                        PUSH        AX 
1FA2    B8 1B 0B                  MOV         AX,offset L$586 
1FA5    50                        PUSH        AX 
1FA6    E8 00 00                  CALL        void far NetworkStatsLog( char const far *, ... ) 
1FA9    83 C4 12                  ADD         SP,0x0012 
1FAC                          L$248:
1FAC    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
1FAF    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
1FB2    80 BF 00 02 01            CMP         byte ptr 0x200[BX],0x01 
1FB7    75 46                     JNE         L$250 
1FB9    36 C5 1E 00 00            LDS         BX,dword ptr SS:NetworkDriver far * far Platform::network 
1FBE    C4 37                     LES         SI,dword ptr [BX] 
1FC0    89 D8                     MOV         AX,BX 
1FC2    8C DA                     MOV         DX,DS 
1FC4    26 FF 5C 24               CALL        dword ptr ES:0x24[SI] 
1FC8    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
1FCB    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
1FCE    89 87 02 02               MOV         word ptr 0x202[BX],AX 
1FD2    89 97 04 02               MOV         word ptr 0x204[BX],DX 
1FD6    8B 97 02 02               MOV         DX,word ptr 0x202[BX] 
1FDA    8B 87 04 02               MOV         AX,word ptr 0x204[BX] 
1FDE    85 C0                     TEST        AX,AX 
1FE0    75 04                     JNE         L$249 
1FE2    85 D2                     TEST        DX,DX 
1FE4    74 19                     JE          L$250 
1FE6                          L$249:
1FE6    36 A1 00 00               MOV         AX,word ptr SS:App far * far App::app 
1FEA    36 8B 16 02 00            MOV         DX,word ptr SS:App far * far App::app+0x2 
1FEF    05 F8 21                  ADD         AX,0x21f8 
1FF2    3B 56 E6                  CMP         DX,word ptr -0x1a[BP] 
1FF5    75 0B                     JNE         L$251 
1FF7    39 D8                     CMP         AX,BX 
1FF9    75 07                     JNE         L$251 
1FFB    B3 01                     MOV         BL,0x01 
1FFD    EB 05                     JMP         L$252 
1FFF                          L$250:
1FFF    E9 B8 00                  JMP         L$256 
2002                          L$251:
2002    30 DB                     XOR         BL,BL 
2004                          L$252:
2004    30 FF                     XOR         BH,BH 
2006    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
2009    8B 76 E8                  MOV         SI,word ptr -0x18[BP] 
200C    8B 84 02 02               MOV         AX,word ptr 0x202[SI] 
2010    8B 94 04 02               MOV         DX,word ptr 0x204[SI] 
2014    9A 00 00 00 00            CALL        void far HTTPRequest::SetRejectHTTPSRedirects( bool ) 
2019    83 7E 14 00               CMP         word ptr 0x14[BP],0x0000 
201D    7F 20                     JG          L$255 
201F    36 A1 00 00               MOV         AX,word ptr SS:App far * far App::app 
2023    36 8B 16 02 00            MOV         DX,word ptr SS:App far * far App::app+0x2 
2028    05 F8 21                  ADD         AX,0x21f8 
202B    3B 56 E6                  CMP         DX,word ptr -0x1a[BP] 
202E    75 09                     JNE         L$253 
2030    39 F0                     CMP         AX,SI 
2032    75 05                     JNE         L$253 
2034    B9 08 00                  MOV         CX,0x0008 
2037    EB 03                     JMP         L$254 
2039                          L$253:
2039    B9 14 00                  MOV         CX,0x0014 
203C                          L$254:
203C    89 4E 14                  MOV         word ptr 0x14[BP],CX 
203F                          L$255:
203F    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
2042    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
2045    8B 87 02 02               MOV         AX,word ptr 0x202[BX] 
2049    8B 97 04 02               MOV         DX,word ptr 0x204[BX] 
204D    8B 5E 14                  MOV         BX,word ptr 0x14[BP] 
2050    9A 00 00 00 00            CALL        void far HTTPRequest::SetResponseTimeoutSeconds( int ) 
2055    FF 76 12                  PUSH        word ptr 0x12[BP] 
2058    FF 76 10                  PUSH        word ptr 0x10[BP] 
205B    FF 76 E6                  PUSH        word ptr -0x1a[BP] 
205E    FF 76 E8                  PUSH        word ptr -0x18[BP] 
2061    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
2064    98                        CBW         
2065    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
2068    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
206B    8B 8F 02 02               MOV         CX,word ptr 0x202[BX] 
206F    8B 97 04 02               MOV         DX,word ptr 0x204[BX] 
2073    89 C3                     MOV         BX,AX 
2075    89 C8                     MOV         AX,CX 
2077    9A 00 00 00 00            CALL        void far HTTPRequest::Open( HTTPRequest::RequestType, char far *, HTTPOptions far * ) 
207C    36 A0 00 00               MOV         AL,byte ptr SS:AppConfig far App::config 
2080    D0 E8                     SHR         AL,0x01 
2082    24 01                     AND         AL,0x01 
2084    74 34                     JE          L$256 
2086    36 A1 00 00               MOV         AX,word ptr SS:App far * far App::app 
208A    36 8B 16 02 00            MOV         DX,word ptr SS:App far * far App::app+0x2 
208F    05 E0 1F                  ADD         AX,0x1fe0 
2092    3B 56 E6                  CMP         DX,word ptr -0x1a[BP] 
2095    75 23                     JNE         L$256 
2097    3B 46 E8                  CMP         AX,word ptr -0x18[BP] 
209A    75 1E                     JNE         L$256 
209C    BB 47 0B                  MOV         BX,offset L$587 
209F    B9 00 00                  MOV         CX,App_DATA2 
20A2    B8 4A 0B                  MOV         AX,offset L$588 
20A5    89 CA                     MOV         DX,CX 
20A7    9A 00 00 00 00            CALL        fopen_ 
20AC    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
20AF    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
20B2    89 87 06 02               MOV         word ptr 0x206[BX],AX 
20B6    89 97 08 02               MOV         word ptr 0x208[BX],DX 
20BA                          L$256:
20BA    89 EC                     MOV         SP,BP 
20BC    5D                        POP         BP 
20BD    5F                        POP         DI 
20BE    5E                        POP         SI 
20BF    59                        POP         CX 
20C0    CA 0A 00                  RETF        0x000a 

Routine Size: 1195 bytes,    Routine Base: App_TEXT + 1C18

20C3                          void far LoadTask::Stop():
20C3    53                        PUSH        BX 
20C4    51                        PUSH        CX 
20C5    56                        PUSH        SI 
20C6    57                        PUSH        DI 
20C7    55                        PUSH        BP 
20C8    89 E5                     MOV         BP,SP 
20CA    83 EC 06                  SUB         SP,0x0006 
20CD    89 C6                     MOV         SI,AX 
20CF    89 56 FE                  MOV         word ptr -0x2[BP],DX 
20D2    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
20D6    D0 E8                     SHR         AL,0x01 
20D8    D0 E8                     SHR         AL,0x01 
20DA    24 01                     AND         AL,0x01 
20DC    74 72                     JE          L$260 
20DE    8E DA                     MOV         DS,DX 
20E0    80 BC 00 02 01            CMP         byte ptr 0x200[SI],0x01 
20E5    75 23                     JNE         L$258 
20E7    8B 94 02 02               MOV         DX,word ptr 0x202[SI] 
20EB    8B 84 04 02               MOV         AX,word ptr 0x204[SI] 
20EF    85 C0                     TEST        AX,AX 
20F1    75 04                     JNE         L$257 
20F3    85 D2                     TEST        DX,DX 
20F5    74 13                     JE          L$258 
20F7                          L$257:
20F7    89 D0                     MOV         AX,DX 
20F9    8B 94 04 02               MOV         DX,word ptr 0x204[SI] 
20FD    9A 00 00 00 00            CALL        char const far * far HTTPRequest::GetStatusString() 
2102    89 D7                     MOV         DI,DX 
2104    89 C2                     MOV         DX,AX 
2106    89 F8                     MOV         AX,DI 
2108    EB 06                     JMP         L$259 
210A                          L$258:
210A    BA 53 0B                  MOV         DX,offset L$589 
210D    B8 00 00                  MOV         AX,App_DATA2 
2110                          L$259:
2110    50                        PUSH        AX 
2111    52                        PUSH        DX 
2112    89 F0                     MOV         AX,SI 
2114    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
2117    0E                        PUSH        CS 
2118    E8 00 00                  CALL        long far LoadTask::GetContentSize() 
211B    52                        PUSH        DX 
211C    50                        PUSH        AX 
211D    89 F0                     MOV         AX,SI 
211F    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
2122    0E                        PUSH        CS 
2123    E8 00 00                  CALL        long far LoadTask::GetBytesDownloaded() 
2126    52                        PUSH        DX 
2127    50                        PUSH        AX 
2128    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
212B    8A 84 00 02               MOV         AL,byte ptr 0x200[SI] 
212F    98                        CBW         
2130    50                        PUSH        AX 
2131    9A 00 00 00 00            CALL        clock_ 
2136    52                        PUSH        DX 
2137    50                        PUSH        AX 
2138    89 F0                     MOV         AX,SI 
213A    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
213D    E8 00 00                  CALL        char const far * far NetworkStatsTaskName( LoadTask far * ) 
2140    52                        PUSH        DX 
2141    50                        PUSH        AX 
2142    B8 00 00                  MOV         AX,App_DATA2 
2145    50                        PUSH        AX 
2146    B8 59 0B                  MOV         AX,offset L$590 
2149    50                        PUSH        AX 
214A    E8 00 00                  CALL        void far NetworkStatsLog( char const far *, ... ) 
214D    83 C4 1A                  ADD         SP,0x001a 
2150                          L$260:
2150    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2153    80 BC 00 02 01            CMP         byte ptr 0x200[SI],0x01 
2158    74 03                     JE          L$262 
215A                          L$261:
215A    E9 7F 00                  JMP         L$268 
215D                          L$262:
215D    8B 84 02 02               MOV         AX,word ptr 0x202[SI] 
2161    8B 94 04 02               MOV         DX,word ptr 0x204[SI] 
2165    85 D2                     TEST        DX,DX 
2167    75 04                     JNE         L$263 
2169    85 C0                     TEST        AX,AX 
216B    74 ED                     JE          L$261 
216D                          L$263:
216D    89 C7                     MOV         DI,AX 
216F    8E DA                     MOV         DS,DX 
2171    8B 85 9A 08               MOV         AX,word ptr 0x89a[DI] 
2175    8B 95 9C 08               MOV         DX,word ptr 0x89c[DI] 
2179    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
217C    89 84 0E 02               MOV         word ptr 0x20e[SI],AX 
2180    89 94 10 02               MOV         word ptr 0x210[SI],DX 
2184    C5 BC 02 02               LDS         DI,dword ptr 0x202[SI] 
2188    8B 95 96 08               MOV         DX,word ptr 0x896[DI] 
218C    8B 85 98 08               MOV         AX,word ptr 0x898[DI] 
2190    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2193    89 94 12 02               MOV         word ptr 0x212[SI],DX 
2197    89 84 14 02               MOV         word ptr 0x214[SI],AX 
219B    C5 BC 02 02               LDS         DI,dword ptr 0x202[SI] 
219F    8A 05                     MOV         AL,byte ptr [DI] 
21A1    3C 03                     CMP         AL,0x03 
21A3    74 2A                     JE          L$265 
21A5    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
21A8    8B 84 14 02               MOV         AX,word ptr 0x214[SI] 
21AC    85 C0                     TEST        AX,AX 
21AE    7F 09                     JG          L$264 
21B0    75 21                     JNE         L$266 
21B2    83 BC 12 02 00            CMP         word ptr 0x212[SI],0x0000 
21B7    76 1A                     JBE         L$266 
21B9                          L$264:
21B9    8B 94 0E 02               MOV         DX,word ptr 0x20e[SI] 
21BD    8B 84 10 02               MOV         AX,word ptr 0x210[SI] 
21C1    3B 84 14 02               CMP         AX,word ptr 0x214[SI] 
21C5    7F 08                     JG          L$265 
21C7    75 0A                     JNE         L$266 
21C9    3B 94 12 02               CMP         DX,word ptr 0x212[SI] 
21CD    72 04                     JB          L$266 
21CF                          L$265:
21CF    B0 01                     MOV         AL,0x01 
21D1    EB 02                     JMP         L$267 
21D3                          L$266:
21D3    30 C0                     XOR         AL,AL 
21D5                          L$267:
21D5    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
21D8    88 84 16 02               MOV         byte ptr 0x216[SI],AL 
21DC                          L$268:
21DC    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
21DF    8B 94 06 02               MOV         DX,word ptr 0x206[SI] 
21E3    8B 84 08 02               MOV         AX,word ptr 0x208[SI] 
21E7    85 C0                     TEST        AX,AX 
21E9    75 04                     JNE         L$269 
21EB    85 D2                     TEST        DX,DX 
21ED    74 1A                     JE          L$270 
21EF                          L$269:
21EF    89 D0                     MOV         AX,DX 
21F1    8B 94 08 02               MOV         DX,word ptr 0x208[SI] 
21F5    9A 00 00 00 00            CALL        fclose_ 
21FA    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
21FD    C7 84 06 02 00 00         MOV         word ptr 0x206[SI],0x0000 
2203    C7 84 08 02 00 00         MOV         word ptr 0x208[SI],0x0000 
2209                          L$270:
2209    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
220C    8B 94 0A 02               MOV         DX,word ptr 0x20a[SI] 
2210    8B 84 0C 02               MOV         AX,word ptr 0x20c[SI] 
2214    85 C0                     TEST        AX,AX 
2216    75 04                     JNE         L$271 
2218    85 D2                     TEST        DX,DX 
221A    74 1A                     JE          L$272 
221C                          L$271:
221C    89 D0                     MOV         AX,DX 
221E    8B 94 0C 02               MOV         DX,word ptr 0x20c[SI] 
2222    9A 00 00 00 00            CALL        fclose_ 
2227    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
222A    C7 84 0A 02 00 00         MOV         word ptr 0x20a[SI],0x0000 
2230    C7 84 0C 02 00 00         MOV         word ptr 0x20c[SI],0x0000 
2236                          L$272:
2236    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2239    8A 84 00 02               MOV         AL,byte ptr 0x200[SI] 
223D    3C 01                     CMP         AL,0x01 
223F    74 2D                     JE          L$277 
2241    84 C0                     TEST        AL,AL 
2243    74 03                     JE          L$274 
2245                          L$273:
2245    E9 1E E6                  JMP         L$55 
2248                          L$274:
2248    8B 84 02 02               MOV         AX,word ptr 0x202[SI] 
224C    8B 94 04 02               MOV         DX,word ptr 0x204[SI] 
2250    85 D2                     TEST        DX,DX 
2252    75 04                     JNE         L$275 
2254    85 C0                     TEST        AX,AX 
2256    74 ED                     JE          L$273 
2258                          L$275:
2258    9A 00 00 00 00            CALL        fclose_ 
225D                          L$276:
225D    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2260    C7 84 02 02 00 00         MOV         word ptr 0x202[SI],0x0000 
2266    C7 84 04 02 00 00         MOV         word ptr 0x204[SI],0x0000 
226C    EB D7                     JMP         L$273 
226E                          L$277:
226E    8B 94 02 02               MOV         DX,word ptr 0x202[SI] 
2272    8B 84 04 02               MOV         AX,word ptr 0x204[SI] 
2276    85 C0                     TEST        AX,AX 
2278    75 04                     JNE         L$278 
227A    85 D2                     TEST        DX,DX 
227C    74 C7                     JE          L$273 
227E                          L$278:
227E    89 D0                     MOV         AX,DX 
2280    8B 94 04 02               MOV         DX,word ptr 0x204[SI] 
2284    9A 00 00 00 00            CALL        void far HTTPRequest::Stop() 
2289    36 C5 3E 00 00            LDS         DI,dword ptr SS:NetworkDriver far * far Platform::network 
228E    8B 05                     MOV         AX,word ptr [DI] 
2290    89 46 FA                  MOV         word ptr -0x6[BP],AX 
2293    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
2296    89 46 FC                  MOV         word ptr -0x4[BP],AX 
2299    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
229C    26 8B 9C 02 02            MOV         BX,word ptr ES:0x202[SI] 
22A1    26 8B 8C 04 02            MOV         CX,word ptr ES:0x204[SI] 
22A6    89 F8                     MOV         AX,DI 
22A8    8C DA                     MOV         DX,DS 
22AA    C5 7E FA                  LDS         DI,dword ptr -0x6[BP] 
22AD    FF 5D 28                  CALL        dword ptr 0x28[DI] 
22B0    EB AB                     JMP         L$276 

Routine Size: 495 bytes,    Routine Base: App_TEXT + 20C3

22B2                          char const far * far LoadTask::GetURL():
22B2    53                        PUSH        BX 
22B3    89 C3                     MOV         BX,AX 
22B5    8E DA                     MOV         DS,DX 
22B7    80 BF 00 02 01            CMP         byte ptr 0x200[BX],0x01 
22BC    75 1A                     JNE         L$280 
22BE    8B 97 02 02               MOV         DX,word ptr 0x202[BX] 
22C2    8B 87 04 02               MOV         AX,word ptr 0x204[BX] 
22C6    85 C0                     TEST        AX,AX 
22C8    75 04                     JNE         L$279 
22CA    85 D2                     TEST        DX,DX 
22CC    74 0A                     JE          L$280 
22CE                          L$279:
22CE    89 D0                     MOV         AX,DX 
22D0    8B 97 04 02               MOV         DX,word ptr 0x204[BX] 
22D4    40                        INC         AX 
22D5    40                        INC         AX 
22D6    5B                        POP         BX 
22D7    CB                        RETF        
22D8                          L$280:
22D8    89 D8                     MOV         AX,BX 
22DA    8C DA                     MOV         DX,DS 
22DC    5B                        POP         BX 
22DD    CB                        RETF        

Routine Size: 44 bytes,    Routine Base: App_TEXT + 22B2

22DE                          bool far LoadTask::IsBusy():
22DE    53                        PUSH        BX 
22DF    51                        PUSH        CX 
22E0    89 C1                     MOV         CX,AX 
22E2    89 D3                     MOV         BX,DX 
22E4    0E                        PUSH        CS 
22E5    E8 00 00                  CALL        bool far LoadTask::NeedsNetworkIdle() 
22E8    84 C0                     TEST        AL,AL 
22EA    75 0C                     JNE         L$281 
22EC    89 C8                     MOV         AX,CX 
22EE    89 DA                     MOV         DX,BX 
22F0    0E                        PUSH        CS 
22F1    E8 00 00                  CALL        bool far LoadTask::HasContent() 
22F4    84 C0                     TEST        AL,AL 
22F6    74 02                     JE          L$282 
22F8                          L$281:
22F8    B0 01                     MOV         AL,0x01 
22FA                          L$282:
22FA    59                        POP         CX 
22FB    5B                        POP         BX 
22FC    CB                        RETF        

Routine Size: 31 bytes,    Routine Base: App_TEXT + 22DE

22FD                          bool far LoadTask::NeedsNetworkIdle():
22FD    53                        PUSH        BX 
22FE    56                        PUSH        SI 
22FF    89 C3                     MOV         BX,AX 
2301    8E DA                     MOV         DS,DX 
2303    80 BF 00 02 01            CMP         byte ptr 0x200[BX],0x01 
2308    75 1A                     JNE         L$284 
230A    8B 87 02 02               MOV         AX,word ptr 0x202[BX] 
230E    8B 97 04 02               MOV         DX,word ptr 0x204[BX] 
2312    85 D2                     TEST        DX,DX 
2314    75 04                     JNE         L$283 
2316    85 C0                     TEST        AX,AX 
2318    74 0A                     JE          L$284 
231A                          L$283:
231A    89 C6                     MOV         SI,AX 
231C    8E DA                     MOV         DS,DX 
231E    8A 04                     MOV         AL,byte ptr [SI] 
2320    3C 01                     CMP         AL,0x01 
2322    74 02                     JE          L$285 
2324                          L$284:
2324    30 C0                     XOR         AL,AL 
2326                          L$285:
2326    5E                        POP         SI 
2327    5B                        POP         BX 
2328    CB                        RETF        

Routine Size: 44 bytes,    Routine Base: App_TEXT + 22FD

2329                          bool far LoadTask::HasContent():
2329    53                        PUSH        BX 
232A    56                        PUSH        SI 
232B    89 C3                     MOV         BX,AX 
232D    8E DA                     MOV         DS,DX 
232F    8A 87 00 02               MOV         AL,byte ptr 0x200[BX] 
2333    84 C0                     TEST        AL,AL 
2335    75 29                     JNE         L$289 
2337    8B 97 02 02               MOV         DX,word ptr 0x202[BX] 
233B    8B 87 04 02               MOV         AX,word ptr 0x204[BX] 
233F    85 C0                     TEST        AX,AX 
2341    75 04                     JNE         L$286 
2343    85 D2                     TEST        DX,DX 
2345    74 14                     JE          L$288 
2347                          L$286:
2347    89 D0                     MOV         AX,DX 
2349    8B 97 04 02               MOV         DX,word ptr 0x204[BX] 
234D    9A 00 00 00 00            CALL        feof_ 
2352    85 C0                     TEST        AX,AX 
2354    75 05                     JNE         L$288 
2356                          L$287:
2356    B0 01                     MOV         AL,0x01 
2358    5E                        POP         SI 
2359    5B                        POP         BX 
235A    CB                        RETF        
235B                          L$288:
235B    30 C0                     XOR         AL,AL 
235D    5E                        POP         SI 
235E    5B                        POP         BX 
235F    CB                        RETF        
2360                          L$289:
2360    3C 01                     CMP         AL,0x01 
2362    75 1F                     JNE         L$292 
2364    8B 97 02 02               MOV         DX,word ptr 0x202[BX] 
2368    8B 87 04 02               MOV         AX,word ptr 0x204[BX] 
236C    85 C0                     TEST        AX,AX 
236E    75 04                     JNE         L$290 
2370    85 D2                     TEST        DX,DX 
2372    74 0A                     JE          L$291 
2374                          L$290:
2374    89 D6                     MOV         SI,DX 
2376    8E D8                     MOV         DS,AX 
2378    8A 04                     MOV         AL,byte ptr [SI] 
237A    3C 02                     CMP         AL,0x02 
237C    74 D8                     JE          L$287 
237E                          L$291:
237E    30 C0                     XOR         AL,AL 
2380    5E                        POP         SI 
2381    5B                        POP         BX 
2382    CB                        RETF        
2383                          L$292:
2383    30 C0                     XOR         AL,AL 
2385    5E                        POP         SI 
2386    5B                        POP         BX 
2387    CB                        RETF        

Routine Size: 95 bytes,    Routine Base: App_TEXT + 2329

2388                          int unsigned far LoadTask::GetContent( char far *, int unsigned ):
2388    56                        PUSH        SI 
2389    57                        PUSH        DI 
238A    55                        PUSH        BP 
238B    89 E5                     MOV         BP,SP 
238D    83 EC 06                  SUB         SP,0x0006 
2390    89 C6                     MOV         SI,AX 
2392    89 56 FE                  MOV         word ptr -0x2[BP],DX 
2395    89 5E FA                  MOV         word ptr -0x6[BP],BX 
2398    89 4E FC                  MOV         word ptr -0x4[BP],CX 
239B    8E DA                     MOV         DS,DX 
239D    8A 84 00 02               MOV         AL,byte ptr 0x200[SI] 
23A1    84 C0                     TEST        AL,AL 
23A3    75 50                     JNE         L$295 
23A5    8B 94 02 02               MOV         DX,word ptr 0x202[SI] 
23A9    8B 84 04 02               MOV         AX,word ptr 0x204[SI] 
23AD    85 C0                     TEST        AX,AX 
23AF    75 04                     JNE         L$293 
23B1    85 D2                     TEST        DX,DX 
23B3    74 54                     JE          L$296 
23B5                          L$293:
23B5    89 D0                     MOV         AX,DX 
23B7    8B 94 04 02               MOV         DX,word ptr 0x204[SI] 
23BB    9A 00 00 00 00            CALL        feof_ 
23C0    85 C0                     TEST        AX,AX 
23C2    75 1F                     JNE         L$294 
23C4    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
23C7    FF B4 04 02               PUSH        word ptr 0x204[SI] 
23CB    FF B4 02 02               PUSH        word ptr 0x202[SI] 
23CF    8B 4E 0A                  MOV         CX,word ptr 0xa[BP] 
23D2    BB 01 00                  MOV         BX,0x0001 
23D5    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
23D8    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
23DB    9A 00 00 00 00            CALL        fread_ 
23E0    E9 6B 01                  JMP         L$314 
23E3                          L$294:
23E3    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
23E6    8B 84 02 02               MOV         AX,word ptr 0x202[SI] 
23EA    8B 94 04 02               MOV         DX,word ptr 0x204[SI] 
23EE    9A 00 00 00 00            CALL        fclose_ 
23F3    EB 14                     JMP         L$296 
23F5                          L$295:
23F5    3C 01                     CMP         AL,0x01 
23F7    75 10                     JNE         L$296 
23F9    8B 94 02 02               MOV         DX,word ptr 0x202[SI] 
23FD    8B 84 04 02               MOV         AX,word ptr 0x204[SI] 
2401    85 C0                     TEST        AX,AX 
2403    75 07                     JNE         L$297 
2405    85 D2                     TEST        DX,DX 
2407    75 03                     JNE         L$297 
2409                          L$296:
2409    E9 40 01                  JMP         L$313 
240C                          L$297:
240C    89 D7                     MOV         DI,DX 
240E    8E D8                     MOV         DS,AX 
2410    8A 1D                     MOV         BL,byte ptr [DI] 
2412    80 FB 02                  CMP         BL,0x02 
2415    72 0E                     JB          L$298 
2417    76 15                     JBE         L$301 
2419    80 FB 04                  CMP         BL,0x04 
241C    74 0A                     JE          L$299 
241E    80 FB 03                  CMP         BL,0x03 
2421    74 08                     JE          L$300 
2423    EB E4                     JMP         L$296 
2425                          L$298:
2425    E9 20 01                  JMP         L$312 
2428                          L$299:
2428    E9 8B 00                  JMP         L$306 
242B                          L$300:
242B    E9 94 00                  JMP         L$308 
242E                          L$301:
242E    FF 76 0A                  PUSH        word ptr 0xa[BP] 
2431    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
2434    89 D0                     MOV         AX,DX 
2436    8C DA                     MOV         DX,DS 
2438    9A 00 00 00 00            CALL        int unsigned far HTTPRequest::ReadData( char far *, int unsigned ) 
243D    89 C1                     MOV         CX,AX 
243F    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2442    C5 9C 02 02               LDS         BX,dword ptr 0x202[SI] 
2446    8B 87 9A 08               MOV         AX,word ptr 0x89a[BX] 
244A    8B 97 9C 08               MOV         DX,word ptr 0x89c[BX] 
244E    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2451    89 84 0E 02               MOV         word ptr 0x20e[SI],AX 
2455    89 94 10 02               MOV         word ptr 0x210[SI],DX 
2459    C5 9C 02 02               LDS         BX,dword ptr 0x202[SI] 
245D    8B 97 96 08               MOV         DX,word ptr 0x896[BX] 
2461    8B 87 98 08               MOV         AX,word ptr 0x898[BX] 
2465    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2468    89 94 12 02               MOV         word ptr 0x212[SI],DX 
246C    89 84 14 02               MOV         word ptr 0x214[SI],AX 
2470    C5 9C 02 02               LDS         BX,dword ptr 0x202[SI] 
2474    8A 07                     MOV         AL,byte ptr [BX] 
2476    3C 03                     CMP         AL,0x03 
2478    74 2A                     JE          L$303 
247A    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
247D    8B 84 14 02               MOV         AX,word ptr 0x214[SI] 
2481    85 C0                     TEST        AX,AX 
2483    7F 09                     JG          L$302 
2485    75 21                     JNE         L$304 
2487    83 BC 12 02 00            CMP         word ptr 0x212[SI],0x0000 
248C    76 1A                     JBE         L$304 
248E                          L$302:
248E    8B 94 0E 02               MOV         DX,word ptr 0x20e[SI] 
2492    8B 84 10 02               MOV         AX,word ptr 0x210[SI] 
2496    3B 84 14 02               CMP         AX,word ptr 0x214[SI] 
249A    7F 08                     JG          L$303 
249C    75 0A                     JNE         L$304 
249E    3B 94 12 02               CMP         DX,word ptr 0x212[SI] 
24A2    72 04                     JB          L$304 
24A4                          L$303:
24A4    B0 01                     MOV         AL,0x01 
24A6    EB 02                     JMP         L$305 
24A8                          L$304:
24A8    30 C0                     XOR         AL,AL 
24AA                          L$305:
24AA    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
24AD    88 84 16 02               MOV         byte ptr 0x216[SI],AL 
24B1    89 C8                     MOV         AX,CX 
24B3    E9 98 00                  JMP         L$314 
24B6                          L$306:
24B6    89 F0                     MOV         AX,SI 
24B8    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
24BB                          L$307:
24BB    0E                        PUSH        CS 
24BC    E8 00 00                  CALL        void far LoadTask::Stop() 
24BF    E9 8A 00                  JMP         L$313 
24C2                          L$308:
24C2    8B 85 9A 08               MOV         AX,word ptr 0x89a[DI] 
24C6    8B 95 9C 08               MOV         DX,word ptr 0x89c[DI] 
24CA    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
24CD    89 84 0E 02               MOV         word ptr 0x20e[SI],AX 
24D1    89 94 10 02               MOV         word ptr 0x210[SI],DX 
24D5    C5 9C 02 02               LDS         BX,dword ptr 0x202[SI] 
24D9    8B 87 96 08               MOV         AX,word ptr 0x896[BX] 
24DD    8B 97 98 08               MOV         DX,word ptr 0x898[BX] 
24E1    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
24E4    89 84 12 02               MOV         word ptr 0x212[SI],AX 
24E8    89 94 14 02               MOV         word ptr 0x214[SI],DX 
24EC    C6 84 16 02 01            MOV         byte ptr 0x216[SI],0x01 
24F1    8B 84 0A 02               MOV         AX,word ptr 0x20a[SI] 
24F5    8B 94 0C 02               MOV         DX,word ptr 0x20c[SI] 
24F9    85 D2                     TEST        DX,DX 
24FB    75 4F                     JNE         L$313 
24FD    85 C0                     TEST        AX,AX 
24FF    75 4B                     JNE         L$313 
2501                          L$309:
2501    89 F0                     MOV         AX,SI 
2503    8C DA                     MOV         DX,DS 
2505    EB B4                     JMP         L$307 
2507                          L$310:
2507    8B 85 9A 08               MOV         AX,word ptr 0x89a[DI] 
250B    8B 95 9C 08               MOV         DX,word ptr 0x89c[DI] 
250F    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2512    89 84 0E 02               MOV         word ptr 0x20e[SI],AX 
2516    89 94 10 02               MOV         word ptr 0x210[SI],DX 
251A    C5 9C 02 02               LDS         BX,dword ptr 0x202[SI] 
251E    8B 97 96 08               MOV         DX,word ptr 0x896[BX] 
2522    8B 87 98 08               MOV         AX,word ptr 0x898[BX] 
2526    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2529    89 94 12 02               MOV         word ptr 0x212[SI],DX 
252D    89 84 14 02               MOV         word ptr 0x214[SI],AX 
2531    8B 94 0A 02               MOV         DX,word ptr 0x20a[SI] 
2535    8B 84 0C 02               MOV         AX,word ptr 0x20c[SI] 
2539    85 C0                     TEST        AX,AX 
253B    75 04                     JNE         L$311 
253D    85 D2                     TEST        DX,DX 
253F    74 C0                     JE          L$309 
2541                          L$311:
2541    C6 84 16 02 01            MOV         byte ptr 0x216[SI],0x01 
2546    EB 04                     JMP         L$313 
2548                          L$312:
2548    84 DB                     TEST        BL,BL 
254A    74 BB                     JE          L$310 
254C                          L$313:
254C    31 C0                     XOR         AX,AX 
254E                          L$314:
254E    89 EC                     MOV         SP,BP 
2550    5D                        POP         BP 
2551    5F                        POP         DI 
2552    5E                        POP         SI 
2553    CA 02 00                  RETF        0x0002 

Routine Size: 462 bytes,    Routine Base: App_TEXT + 2388

2556                          void far LoadTask::RefreshReceiveWindow():
2556    53                        PUSH        BX 
2557    89 C3                     MOV         BX,AX 
2559    8E DA                     MOV         DS,DX 
255B    80 BF 00 02 01            CMP         byte ptr 0x200[BX],0x01 
2560    75 15                     JNE         L$316 
2562    8B 87 02 02               MOV         AX,word ptr 0x202[BX] 
2566    8B 97 04 02               MOV         DX,word ptr 0x204[BX] 
256A    85 D2                     TEST        DX,DX 
256C    75 04                     JNE         L$315 
256E    85 C0                     TEST        AX,AX 
2570    74 05                     JE          L$316 
2572                          L$315:
2572    9A 00 00 00 00            CALL        void far HTTPRequest::RefreshReceiveWindow() 
2577                          L$316:
2577    5B                        POP         BX 
2578    CB                        RETF        

Routine Size: 35 bytes,    Routine Base: App_TEXT + 2556

2579                          char const far * far LoadTask::GetContentType():
2579    53                        PUSH        BX 
257A    51                        PUSH        CX 
257B    56                        PUSH        SI 
257C    57                        PUSH        DI 
257D    89 C3                     MOV         BX,AX 
257F    89 D7                     MOV         DI,DX 
2581    8E DA                     MOV         DS,DX 
2583    80 BF 00 02 01            CMP         byte ptr 0x200[BX],0x01 
2588    75 0E                     JNE         L$317 
258A    8B 87 02 02               MOV         AX,word ptr 0x202[BX] 
258E    8B 97 04 02               MOV         DX,word ptr 0x204[BX] 
2592    05 5F 06                  ADD         AX,0x065f 
2595    E9 D1 E2                  JMP         L$57 
2598                          L$317:
2598    9A 00 00 00 00            CALL        strlen_ 
259D    89 DE                     MOV         SI,BX 
259F    01 C6                     ADD         SI,AX 
25A1    8E DF                     MOV         DS,DI 
25A3                          L$318:
25A3    39 DE                     CMP         SI,BX 
25A5    76 63                     JBE         L$322 
25A7    4E                        DEC         SI 
25A8    80 3C 2E                  CMP         byte ptr [SI],0x2e 
25AB    75 F6                     JNE         L$318 
25AD    46                        INC         SI 
25AE    BB 97 0B                  MOV         BX,offset L$591 
25B1    B9 00 00                  MOV         CX,App_DATA2 
25B4    89 F0                     MOV         AX,SI 
25B6    89 FA                     MOV         DX,DI 
25B8    9A 00 00 00 00            CALL        stricmp_ 
25BD    85 C0                     TEST        AX,AX 
25BF    75 06                     JNE         L$319 
25C1    B8 9B 0B                  MOV         AX,offset L$592 
25C4    E9 78 00                  JMP         L$327 
25C7                          L$319:
25C7    BB A5 0B                  MOV         BX,offset L$593 
25CA    B9 00 00                  MOV         CX,App_DATA2 
25CD    89 F0                     MOV         AX,SI 
25CF    89 FA                     MOV         DX,DI 
25D1    9A 00 00 00 00            CALL        stricmp_ 
25D6    85 C0                     TEST        AX,AX 
25D8    75 05                     JNE         L$320 
25DA    B8 A9 0B                  MOV         AX,offset L$594 
25DD    EB 60                     JMP         L$327 
25DF                          L$320:
25DF    BB B3 0B                  MOV         BX,offset L$595 
25E2    B9 00 00                  MOV         CX,App_DATA2 
25E5    89 F0                     MOV         AX,SI 
25E7    89 FA                     MOV         DX,DI 
25E9    9A 00 00 00 00            CALL        stricmp_ 
25EE    85 C0                     TEST        AX,AX 
25F0    74 13                     JE          L$321 
25F2    BB B8 0B                  MOV         BX,offset L$596 
25F5    B9 00 00                  MOV         CX,App_DATA2 
25F8    89 F0                     MOV         AX,SI 
25FA    89 FA                     MOV         DX,DI 
25FC    9A 00 00 00 00            CALL        stricmp_ 
2601    85 C0                     TEST        AX,AX 
2603    75 07                     JNE         L$323 
2605                          L$321:
2605    B8 BC 0B                  MOV         AX,offset L$597 
2608    EB 35                     JMP         L$327 
260A                          L$322:
260A    EB 30                     JMP         L$326 
260C                          L$323:
260C    BB C7 0B                  MOV         BX,offset L$598 
260F    B9 00 00                  MOV         CX,App_DATA2 
2612    89 F0                     MOV         AX,SI 
2614    89 FA                     MOV         DX,DI 
2616    9A 00 00 00 00            CALL        stricmp_ 
261B    85 C0                     TEST        AX,AX 
261D    74 13                     JE          L$324 
261F    BB CB 0B                  MOV         BX,offset L$599 
2622    B9 00 00                  MOV         CX,App_DATA2 
2625    89 F0                     MOV         AX,SI 
2627    89 FA                     MOV         DX,DI 
2629    9A 00 00 00 00            CALL        stricmp_ 
262E    85 C0                     TEST        AX,AX 
2630    75 05                     JNE         L$325 
2632                          L$324:
2632    B8 D0 0B                  MOV         AX,offset L$600 
2635    EB 08                     JMP         L$327 
2637                          L$325:
2637    B8 DA 0B                  MOV         AX,offset L$601 
263A    EB 03                     JMP         L$327 
263C                          L$326:
263C    B8 E5 0B                  MOV         AX,offset L$602 
263F                          L$327:
263F    BA 00 00                  MOV         DX,App_DATA2 
2642    E9 24 E2                  JMP         L$57 

Routine Size: 204 bytes,    Routine Base: App_TEXT + 2579

2645                          long far LoadTask::GetContentSize():
2645    53                        PUSH        BX 
2646    56                        PUSH        SI 
2647    89 C3                     MOV         BX,AX 
2649    8E DA                     MOV         DS,DX 
264B    80 BF 00 02 01            CMP         byte ptr 0x200[BX],0x01 
2650    75 1F                     JNE         L$329 
2652    8B 87 02 02               MOV         AX,word ptr 0x202[BX] 
2656    8B 97 04 02               MOV         DX,word ptr 0x204[BX] 
265A    85 D2                     TEST        DX,DX 
265C    75 04                     JNE         L$328 
265E    85 C0                     TEST        AX,AX 
2660    74 0F                     JE          L$329 
2662                          L$328:
2662    89 C6                     MOV         SI,AX 
2664    8E DA                     MOV         DS,DX 
2666    8B 84 96 08               MOV         AX,word ptr 0x896[SI] 
266A    8B 94 98 08               MOV         DX,word ptr 0x898[SI] 
266E    5E                        POP         SI 
266F    5B                        POP         BX 
2670    CB                        RETF        
2671                          L$329:
2671    8B 87 12 02               MOV         AX,word ptr 0x212[BX] 
2675    8B 97 14 02               MOV         DX,word ptr 0x214[BX] 
2679    5E                        POP         SI 
267A    5B                        POP         BX 
267B    CB                        RETF        

Routine Size: 55 bytes,    Routine Base: App_TEXT + 2645

267C                          long far LoadTask::GetBytesDownloaded():
267C    53                        PUSH        BX 
267D    56                        PUSH        SI 
267E    89 C3                     MOV         BX,AX 
2680    8E DA                     MOV         DS,DX 
2682    80 BF 00 02 01            CMP         byte ptr 0x200[BX],0x01 
2687    75 1F                     JNE         L$331 
2689    8B 87 02 02               MOV         AX,word ptr 0x202[BX] 
268D    8B 97 04 02               MOV         DX,word ptr 0x204[BX] 
2691    85 D2                     TEST        DX,DX 
2693    75 04                     JNE         L$330 
2695    85 C0                     TEST        AX,AX 
2697    74 0F                     JE          L$331 
2699                          L$330:
2699    89 C6                     MOV         SI,AX 
269B    8E DA                     MOV         DS,DX 
269D    8B 84 9A 08               MOV         AX,word ptr 0x89a[SI] 
26A1    8B 94 9C 08               MOV         DX,word ptr 0x89c[SI] 
26A5    5E                        POP         SI 
26A6    5B                        POP         BX 
26A7    CB                        RETF        
26A8                          L$331:
26A8    8B 87 0E 02               MOV         AX,word ptr 0x20e[BX] 
26AC    8B 97 10 02               MOV         DX,word ptr 0x210[BX] 
26B0    5E                        POP         SI 
26B1    5B                        POP         BX 
26B2    CB                        RETF        

Routine Size: 55 bytes,    Routine Base: App_TEXT + 267C

26B3                          bool far LoadTask::IsDownloadComplete():
26B3    53                        PUSH        BX 
26B4    51                        PUSH        CX 
26B5    56                        PUSH        SI 
26B6    57                        PUSH        DI 
26B7    89 C3                     MOV         BX,AX 
26B9    8E DA                     MOV         DS,DX 
26BB    80 BF 00 02 01            CMP         byte ptr 0x200[BX],0x01 
26C0    75 50                     JNE         L$335 
26C2    8B 97 02 02               MOV         DX,word ptr 0x202[BX] 
26C6    8B 87 04 02               MOV         AX,word ptr 0x204[BX] 
26CA    85 C0                     TEST        AX,AX 
26CC    75 04                     JNE         L$332 
26CE    85 D2                     TEST        DX,DX 
26D0    74 40                     JE          L$335 
26D2                          L$332:
26D2    89 D6                     MOV         SI,DX 
26D4    8E C0                     MOV         ES,AX 
26D6    26 8B 8C 96 08            MOV         CX,word ptr ES:0x896[SI] 
26DB    26 8B 84 98 08            MOV         AX,word ptr ES:0x898[SI] 
26E0    26 8B BC 9A 08            MOV         DI,word ptr ES:0x89a[SI] 
26E5    26 8B 94 9C 08            MOV         DX,word ptr ES:0x89c[SI] 
26EA    80 BF 16 02 00            CMP         byte ptr 0x216[BX],0x00 
26EF    75 2C                     JNE         L$337 
26F1    26 8A 1C                  MOV         BL,byte ptr ES:[SI] 
26F4    80 FB 03                  CMP         BL,0x03 
26F7    74 24                     JE          L$337 
26F9    85 C0                     TEST        AX,AX 
26FB    7F 06                     JG          L$333 
26FD    75 0E                     JNE         L$334 
26FF    85 C9                     TEST        CX,CX 
2701    76 0A                     JBE         L$334 
2703                          L$333:
2703    39 C2                     CMP         DX,AX 
2705    7F 16                     JG          L$337 
2707    75 04                     JNE         L$334 
2709    39 CF                     CMP         DI,CX 
270B    73 10                     JAE         L$337 
270D                          L$334:
270D    30 C0                     XOR         AL,AL 
270F    E9 57 E1                  JMP         L$57 
2712                          L$335:
2712    8A 87 16 02               MOV         AL,byte ptr 0x216[BX] 
2716    84 C0                     TEST        AL,AL 
2718    75 03                     JNE         L$337 
271A                          L$336:
271A    E9 4C E1                  JMP         L$57 
271D                          L$337:
271D    B0 01                     MOV         AL,0x01 
271F    EB F9                     JMP         L$336 

Routine Size: 110 bytes,    Routine Base: App_TEXT + 26B3

2721                          void far App::RequestNewPage( HTTPRequest::RequestType, char const far *, HTTPOptions far * ):
2721    51                        PUSH        CX 
2722    56                        PUSH        SI 
2723    57                        PUSH        DI 
2724    55                        PUSH        BP 
2725    89 E5                     MOV         BP,SP 
2727    50                        PUSH        AX 
2728    89 C6                     MOV         SI,AX 
272A    89 56 FE                  MOV         word ptr -0x2[BP],DX 
272D    8B 7E 0C                  MOV         DI,word ptr 0xc[BP] 
2730    8B 46 0E                  MOV         AX,word ptr 0xe[BP] 
2733    85 C0                     TEST        AX,AX 
2735    75 07                     JNE         L$339 
2737    85 FF                     TEST        DI,DI 
2739    75 03                     JNE         L$339 
273B                          L$338:
273B    E9 7E 00                  JMP         L$341 
273E                          L$339:
273E    8E D8                     MOV         DS,AX 
2740    80 3D 00                  CMP         byte ptr [DI],0x00 
2743    74 F6                     JE          L$338 
2745    89 F0                     MOV         AX,SI 
2747    0E                        PUSH        CS 
2748    E8 00 00                  CALL        void far App::StopLoad() 
274B    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
274E    C7 84 2E 26 00 00         MOV         word ptr 0x262e[SI],0x0000 
2754    C7 84 30 26 00 00         MOV         word ptr 0x2630[SI],0x0000 
275A    C6 84 11 24 00            MOV         byte ptr 0x2411[SI],0x00 
275F    31 C0                     XOR         AX,AX 
2761    50                        PUSH        AX 
2762    FF 76 12                  PUSH        word ptr 0x12[BP] 
2765    FF 76 10                  PUSH        word ptr 0x10[BP] 
2768    FF 76 0E                  PUSH        word ptr 0xe[BP] 
276B    57                        PUSH        DI 
276C    88 D8                     MOV         AL,BL 
276E    98                        CBW         
276F    8D 94 E0 1F               LEA         DX,0x1fe0[SI] 
2773    89 C3                     MOV         BX,AX 
2775    89 D0                     MOV         AX,DX 
2777    8C DA                     MOV         DX,DS 
2779    0E                        PUSH        CS 
277A    E8 00 00                  CALL        void far LoadTask::Load( HTTPRequest::RequestType, char const far *, HTTPOptions far *, int ) 
277D    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2780    C6 84 10 24 01            MOV         byte ptr 0x2410[SI],0x01 
2785    C7 84 14 24 00 00         MOV         word ptr 0x2414[SI],0x0000 
278B    C7 84 16 24 00 00         MOV         word ptr 0x2416[SI],0x0000 
2791    80 BC E0 21 01            CMP         byte ptr 0x21e0[SI],0x01 
2796    75 24                     JNE         L$341 
2798    8B 94 E2 21               MOV         DX,word ptr 0x21e2[SI] 
279C    8B 84 E4 21               MOV         AX,word ptr 0x21e4[SI] 
27A0    85 C0                     TEST        AX,AX 
27A2    75 04                     JNE         L$340 
27A4    85 D2                     TEST        DX,DX 
27A6    74 14                     JE          L$341 
27A8                          L$340:
27A8    31 C0                     XOR         AX,AX 
27AA    50                        PUSH        AX 
27AB    8D 84 22 1D               LEA         AX,0x1d22[SI] 
27AF    BB EF 0B                  MOV         BX,offset L$603 
27B2    B9 00 00                  MOV         CX,App_DATA2 
27B5    8C DA                     MOV         DX,DS 
27B7    9A 00 00 00 00            CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
27BC                          L$341:
27BC    89 EC                     MOV         SP,BP 
27BE                          L$342:
27BE    5D                        POP         BP 
27BF    5F                        POP         DI 
27C0    5E                        POP         SI 
27C1    59                        POP         CX 
27C2    CA 08 00                  RETF        0x0008 

Routine Size: 164 bytes,    Routine Base: App_TEXT + 2721

27C5                          void far App::OpenURL( HTTPRequest::RequestType, char const far *, HTTPOptions far * ):
27C5    51                        PUSH        CX 
27C6    56                        PUSH        SI 
27C7    57                        PUSH        DI 
27C8    55                        PUSH        BP 
27C9    89 E5                     MOV         BP,SP 
27CB    89 C7                     MOV         DI,AX 
27CD    89 D6                     MOV         SI,DX 
27CF    88 D8                     MOV         AL,BL 
27D1    FF 76 12                  PUSH        word ptr 0x12[BP] 
27D4    FF 76 10                  PUSH        word ptr 0x10[BP] 
27D7    FF 76 0E                  PUSH        word ptr 0xe[BP] 
27DA    FF 76 0C                  PUSH        word ptr 0xc[BP] 
27DD    98                        CBW         
27DE    89 C3                     MOV         BX,AX 
27E0    89 F8                     MOV         AX,DI 
27E2    0E                        PUSH        CS 
27E3    E8 00 00                  CALL        void far App::RequestNewPage( HTTPRequest::RequestType, char const far *, HTTPOptions far * ) 
27E6    8B 5E 0C                  MOV         BX,word ptr 0xc[BP] 
27E9    8B 4E 0E                  MOV         CX,word ptr 0xe[BP] 
27EC    89 F8                     MOV         AX,DI 
27EE    89 F2                     MOV         DX,SI 
27F0    0E                        PUSH        CS 
27F1    E8 00 00                  CALL        void far App::AddPageHistoryEntry( char const far * ) 
27F4    EB C8                     JMP         L$342 

Routine Size: 49 bytes,    Routine Base: App_TEXT + 27C5

27F6                          void far App::AddPageHistoryEntry( char const far * ):
27F6    56                        PUSH        SI 
27F7    57                        PUSH        DI 
27F8    55                        PUSH        BP 
27F9    89 E5                     MOV         BP,SP 
27FB    83 EC 0A                  SUB         SP,0x000a 
27FE    89 C6                     MOV         SI,AX 
2800    89 56 FE                  MOV         word ptr -0x2[BP],DX 
2803    89 DF                     MOV         DI,BX 
2805    89 4E FC                  MOV         word ptr -0x4[BP],CX 
2808    85 C9                     TEST        CX,CX 
280A    75 04                     JNE         L$343 
280C    85 DB                     TEST        BX,BX 
280E    74 68                     JE          L$345 
2810                          L$343:
2810    8E D9                     MOV         DS,CX 
2812    80 3D 00                  CMP         byte ptr [DI],0x00 
2815    74 61                     JE          L$345 
2817    89 D8                     MOV         AX,BX 
2819    89 CA                     MOV         DX,CX 
281B    9A 00 00 00 00            CALL        strlen_ 
2820    40                        INC         AX 
2821    89 46 F6                  MOV         word ptr -0xa[BP],AX 
2824    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2827    C5 9C 1A 26               LDS         BX,dword ptr 0x261a[SI] 
282B    80 3F 00                  CMP         byte ptr [BX],0x00 
282E    74 11                     JE          L$344 
2830    89 D8                     MOV         AX,BX 
2832    8C DA                     MOV         DX,DS 
2834    9A 00 00 00 00            CALL        strlen_ 
2839    40                        INC         AX 
283A    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
283D    01 84 1A 26               ADD         word ptr 0x261a[SI],AX 
2841                          L$344:
2841    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2844    8B 94 1A 26               MOV         DX,word ptr 0x261a[SI] 
2848    03 56 F6                  ADD         DX,word ptr -0xa[BP] 
284B    8D 84 19 26               LEA         AX,0x2619[SI] 
284F    39 C2                     CMP         DX,AX 
2851    76 51                     JBE         L$347 
2853    8D 84 19 24               LEA         AX,0x2419[SI] 
2857    89 46 FA                  MOV         word ptr -0x6[BP],AX 
285A    8C DA                     MOV         DX,DS 
285C    9A 00 00 00 00            CALL        strlen_ 
2861    89 46 F8                  MOV         word ptr -0x8[BP],AX 
2864    85 C0                     TEST        AX,AX 
2866    75 13                     JNE         L$346 
2868    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
286B    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
286E    89 84 1A 26               MOV         word ptr 0x261a[SI],AX 
2872    8C 9C 1C 26               MOV         word ptr 0x261c[SI],DS 
2876    EB 2C                     JMP         L$347 
2878                          L$345:
2878    E9 10 0B                  JMP         L$421 
287B                          L$346:
287B    B8 00 02                  MOV         AX,0x0200 
287E    2B 46 F8                  SUB         AX,word ptr -0x8[BP] 
2881    48                        DEC         AX 
2882    50                        PUSH        AX 
2883    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
2886    03 5E F8                  ADD         BX,word ptr -0x8[BP] 
2889    43                        INC         BX 
288A    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
288D    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
2890    89 CA                     MOV         DX,CX 
2892    9A 00 00 00 00            CALL        memmove_ 
2897    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
289A    40                        INC         AX 
289B    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
289E    29 84 1A 26               SUB         word ptr 0x261a[SI],AX 
28A2    EB 9D                     JMP         L$344 
28A4                          L$347:
28A4    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
28A7    8B 84 1A 26               MOV         AX,word ptr 0x261a[SI] 
28AB    8B 94 1C 26               MOV         DX,word ptr 0x261c[SI] 
28AF    89 FB                     MOV         BX,DI 
28B1    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
28B4    9A 00 00 00 00            CALL        strcpy_ 
28B9    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
28BC    8B 84 1A 26               MOV         AX,word ptr 0x261a[SI] 
28C0    8B 94 1C 26               MOV         DX,word ptr 0x261c[SI] 
28C4    03 46 F6                  ADD         AX,word ptr -0xa[BP] 
28C7    8D 9C 19 24               LEA         BX,0x2419[SI] 
28CB    89 C1                     MOV         CX,AX 
28CD    29 D9                     SUB         CX,BX 
28CF    BB 00 02                  MOV         BX,0x0200 
28D2    29 CB                     SUB         BX,CX 
28D4    89 D9                     MOV         CX,BX 
28D6    31 DB                     XOR         BX,BX 
28D8    9A 00 00 00 00            CALL        memset_ 
28DD    EB 99                     JMP         L$345 

Routine Size: 233 bytes,    Routine Base: App_TEXT + 27F6

28DF                          void far App::DownloadURL( char const far * ):
28DF    56                        PUSH        SI 
28E0    57                        PUSH        DI 
28E1    89 C6                     MOV         SI,AX 
28E3    89 D7                     MOV         DI,DX 
28E5    85 C9                     TEST        CX,CX 
28E7    75 04                     JNE         L$348 
28E9    85 DB                     TEST        BX,BX 
28EB    74 07                     JE          L$349 
28ED                          L$348:
28ED    8E D9                     MOV         DS,CX 
28EF    80 3F 00                  CMP         byte ptr [BX],0x00 
28F2    75 17                     JNE         L$350 
28F4                          L$349:
28F4    31 C0                     XOR         AX,AX 
28F6    50                        PUSH        AX 
28F7    8D 84 22 1D               LEA         AX,0x1d22[SI] 
28FB    BB 07 0C                  MOV         BX,offset L$604 
28FE    B9 00 00                  MOV         CX,App_DATA2 
2901    89 FA                     MOV         DX,DI 
2903    9A 00 00 00 00            CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
2908    5F                        POP         DI 
2909    5E                        POP         SI 
290A    CB                        RETF        
290B                          L$350:
290B    31 C0                     XOR         AX,AX 
290D    50                        PUSH        AX 
290E    50                        PUSH        AX 
290F    51                        PUSH        CX 
2910    53                        PUSH        BX 
2911    31 DB                     XOR         BX,BX 
2913    89 F0                     MOV         AX,SI 
2915    0E                        PUSH        CS 
2916    E8 00 00                  CALL        void far App::RequestNewPage( HTTPRequest::RequestType, char const far *, HTTPOptions far * ) 
2919    8E DF                     MOV         DS,DI 
291B    C6 84 11 24 01            MOV         byte ptr 0x2411[SI],0x01 
2920    8D 84 E0 1F               LEA         AX,0x1fe0[SI] 
2924    89 FA                     MOV         DX,DI 
2926    0E                        PUSH        CS 
2927    E8 00 00                  CALL        char const far * far LoadTask::GetURL() 
292A    89 C3                     MOV         BX,AX 
292C    89 D1                     MOV         CX,DX 
292E    89 F0                     MOV         AX,SI 
2930    89 FA                     MOV         DX,DI 
2932    0E                        PUSH        CS 
2933    E8 00 00                  CALL        void far App::AddPageHistoryEntry( char const far * ) 
2936    5F                        POP         DI 
2937    5E                        POP         SI 
2938    CB                        RETF        

Routine Size: 90 bytes,    Routine Base: App_TEXT + 28DF

2939                          void far App::StopLoad():
2939    53                        PUSH        BX 
293A    51                        PUSH        CX 
293B    56                        PUSH        SI 
293C    89 C6                     MOV         SI,AX 
293E    89 D1                     MOV         CX,DX 
2940    31 DB                     XOR         BX,BX 
2942    0E                        PUSH        CS 
2943    E8 00 00                  CALL        void far App::SetBulkTransferActive( bool ) 
2946    8E D9                     MOV         DS,CX 
2948    C6 84 11 24 00            MOV         byte ptr 0x2411[SI],0x00 
294D    C6 84 13 24 00            MOV         byte ptr 0x2413[SI],0x00 
2952    C7 84 14 24 00 00         MOV         word ptr 0x2414[SI],0x0000 
2958    C7 84 16 24 00 00         MOV         word ptr 0x2416[SI],0x0000 
295E    8D 84 E0 1F               LEA         AX,0x1fe0[SI] 
2962    89 CA                     MOV         DX,CX 
2964    0E                        PUSH        CS 
2965    E8 00 00                  CALL        void far LoadTask::Stop() 
2968    8D 84 F8 21               LEA         AX,0x21f8[SI] 
296C    89 CA                     MOV         DX,CX 
296E    0E                        PUSH        CS 
296F    E8 00 00                  CALL        void far LoadTask::Stop() 
2972    E9 F5 DE                  JMP         L$58 

Routine Size: 60 bytes,    Routine Base: App_TEXT + 2939

2975                          void far App::FinishFileDownload():
2975    53                        PUSH        BX 
2976    51                        PUSH        CX 
2977    56                        PUSH        SI 
2978    57                        PUSH        DI 
2979    55                        PUSH        BP 
297A    89 E5                     MOV         BP,SP 
297C    83 EC 68                  SUB         SP,0x0068 
297F    89 C6                     MOV         SI,AX 
2981    89 56 FE                  MOV         word ptr -0x2[BP],DX 
2984    8E DA                     MOV         DS,DX 
2986    8B 84 EA 21               MOV         AX,word ptr 0x21ea[SI] 
298A    8B 94 EC 21               MOV         DX,word ptr 0x21ec[SI] 
298E    85 D2                     TEST        DX,DX 
2990    75 07                     JNE         L$351 
2992    85 C0                     TEST        AX,AX 
2994    75 03                     JNE         L$351 
2996    E9 CD DE                  JMP         L$55 
2999                          L$351:
2999    8D 84 E0 1F               LEA         AX,0x1fe0[SI] 
299D    8C DA                     MOV         DX,DS 
299F    0E                        PUSH        CS 
29A0    E8 00 00                  CALL        long far LoadTask::GetBytesDownloaded() 
29A3    89 46 F8                  MOV         word ptr -0x8[BP],AX 
29A6    89 56 FA                  MOV         word ptr -0x6[BP],DX 
29A9    9A 00 00 00 00            CALL        clock_ 
29AE    89 C7                     MOV         DI,AX 
29B0    89 D3                     MOV         BX,DX 
29B2    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
29B5    8B 84 24 26               MOV         AX,word ptr 0x2624[SI] 
29B9    0B 84 22 26               OR          AX,word ptr 0x2622[SI] 
29BD    74 0A                     JE          L$352 
29BF    8B 84 22 26               MOV         AX,word ptr 0x2622[SI] 
29C3    8B 94 24 26               MOV         DX,word ptr 0x2624[SI] 
29C7    EB 08                     JMP         L$353 
29C9                          L$352:
29C9    8B 84 1E 26               MOV         AX,word ptr 0x261e[SI] 
29CD    8B 94 20 26               MOV         DX,word ptr 0x2620[SI] 
29D1                          L$353:
29D1    89 D1                     MOV         CX,DX 
29D3    09 C1                     OR          CX,AX 
29D5    74 0B                     JE          L$354 
29D7    29 C7                     SUB         DI,AX 
29D9    89 7E FC                  MOV         word ptr -0x4[BP],DI 
29DC    89 DF                     MOV         DI,BX 
29DE    19 D7                     SBB         DI,DX 
29E0    EB 05                     JMP         L$355 
29E2                          L$354:
29E2    89 4E FC                  MOV         word ptr -0x4[BP],CX 
29E5    31 FF                     XOR         DI,DI 
29E7                          L$355:
29E7    57                        PUSH        DI 
29E8    FF 76 FC                  PUSH        word ptr -0x4[BP] 
29EB    FF 76 FA                  PUSH        word ptr -0x6[BP] 
29EE    FF 76 F8                  PUSH        word ptr -0x8[BP] 
29F1    BB 60 00                  MOV         BX,0x0060 
29F4    8C D2                     MOV         DX,SS 
29F6    8D 46 98                  LEA         AX,-0x68[BP] 
29F9    E8 00 00                  CALL        void far FormatDownloadResult( char far *, int, long, long unsigned ) 
29FC    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
2A00    D0 E8                     SHR         AL,0x01 
2A02    D0 E8                     SHR         AL,0x01 
2A04    24 01                     AND         AL,0x01 
2A06    74 33                     JE          L$356 
2A08    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
2A0B    89 FA                     MOV         DX,DI 
2A0D    BB E8 03                  MOV         BX,0x03e8 
2A10    31 C9                     XOR         CX,CX 
2A12    9A 00 00 00 00            CALL        __I4M 
2A17    BB E8 03                  MOV         BX,0x03e8 
2A1A    31 C9                     XOR         CX,CX 
2A1C    9A 00 00 00 00            CALL        __I4D 
2A21    52                        PUSH        DX 
2A22    50                        PUSH        AX 
2A23    57                        PUSH        DI 
2A24    FF 76 FC                  PUSH        word ptr -0x4[BP] 
2A27    FF 76 FA                  PUSH        word ptr -0x6[BP] 
2A2A    FF 76 F8                  PUSH        word ptr -0x8[BP] 
2A2D    B8 00 00                  MOV         AX,App_DATA2 
2A30    50                        PUSH        AX 
2A31    B8 1A 0C                  MOV         AX,offset L$605 
2A34    50                        PUSH        AX 
2A35    E8 00 00                  CALL        void far NetworkStatsLog( char const far *, ... ) 
2A38    83 C4 10                  ADD         SP,0x0010 
2A3B                          L$356:
2A3B    31 DB                     XOR         BX,BX 
2A3D    89 F0                     MOV         AX,SI 
2A3F    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
2A42    0E                        PUSH        CS 
2A43    E8 00 00                  CALL        void far App::SetBulkTransferActive( bool ) 
2A46    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2A49    8B 84 EA 21               MOV         AX,word ptr 0x21ea[SI] 
2A4D    8B 94 EC 21               MOV         DX,word ptr 0x21ec[SI] 
2A51    C7 84 EA 21 00 00         MOV         word ptr 0x21ea[SI],0x0000 
2A57    C7 84 EC 21 00 00         MOV         word ptr 0x21ec[SI],0x0000 
2A5D    9A 00 00 00 00            CALL        fclose_ 
2A62    8D 84 E0 1F               LEA         AX,0x1fe0[SI] 
2A66    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
2A69    0E                        PUSH        CS 
2A6A    E8 00 00                  CALL        void far LoadTask::Stop() 
2A6D    31 C0                     XOR         AX,AX 
2A6F    50                        PUSH        AX 
2A70    8D 84 22 1D               LEA         AX,0x1d22[SI] 
2A74    8C D1                     MOV         CX,SS 
2A76    8D 5E 98                  LEA         BX,-0x68[BP] 
2A79    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
2A7C    9A 00 00 00 00            CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
2A81    E9 E2 DD                  JMP         L$55 

Routine Size: 271 bytes,    Routine Base: App_TEXT + 2975

2A84                          void far App::SetBulkTransferActive( bool ):
2A84    51                        PUSH        CX 
2A85    56                        PUSH        SI 
2A86    57                        PUSH        DI 
2A87    55                        PUSH        BP 
2A88    89 E5                     MOV         BP,SP 
2A8A    50                        PUSH        AX 
2A8B    89 C6                     MOV         SI,AX 
2A8D    89 56 FE                  MOV         word ptr -0x2[BP],DX 
2A90    88 D9                     MOV         CL,BL 
2A92    8E DA                     MOV         DS,DX 
2A94    3A 9C 12 24               CMP         BL,byte ptr 0x2412[SI] 
2A98    74 08                     JE          L$357 
2A9A    84 DB                     TEST        BL,BL 
2A9C    74 07                     JE          L$358 
2A9E    B0 01                     MOV         AL,0x01 
2AA0    EB 05                     JMP         L$359 
2AA2                          L$357:
2AA2    E9 02 01                  JMP         L$366 
2AA5                          L$358:
2AA5    30 C0                     XOR         AL,AL 
2AA7                          L$359:
2AA7    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2AAA    88 84 12 24               MOV         byte ptr 0x2412[SI],AL 
2AAE    8D BC E0 1F               LEA         DI,0x1fe0[SI] 
2AB2    84 C9                     TEST        CL,CL 
2AB4    75 03                     JNE         L$360 
2AB6    E9 91 00                  JMP         L$361 
2AB9                          L$360:
2AB9    9A 00 00 00 00            CALL        clock_ 
2ABE    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2AC1    89 84 1E 26               MOV         word ptr 0x261e[SI],AX 
2AC5    89 94 20 26               MOV         word ptr 0x2620[SI],DX 
2AC9    C7 84 22 26 00 00         MOV         word ptr 0x2622[SI],0x0000 
2ACF    C7 84 24 26 00 00         MOV         word ptr 0x2624[SI],0x0000 
2AD5    8B 84 1E 26               MOV         AX,word ptr 0x261e[SI] 
2AD9    8B 94 20 26               MOV         DX,word ptr 0x2620[SI] 
2ADD    89 84 26 26               MOV         word ptr 0x2626[SI],AX 
2AE1    89 94 28 26               MOV         word ptr 0x2628[SI],DX 
2AE5    89 F8                     MOV         AX,DI 
2AE7    8C DA                     MOV         DX,DS 
2AE9    0E                        PUSH        CS 
2AEA    E8 00 00                  CALL        long far LoadTask::GetBytesDownloaded() 
2AED    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2AF0    89 84 2A 26               MOV         word ptr 0x262a[SI],AX 
2AF4    89 94 2C 26               MOV         word ptr 0x262c[SI],DX 
2AF8    C7 84 32 26 00 00         MOV         word ptr 0x2632[SI],0x0000 
2AFE    C7 84 34 26 00 00         MOV         word ptr 0x2634[SI],0x0000 
2B04    C7 84 36 26 00 00         MOV         word ptr 0x2636[SI],0x0000 
2B0A    C7 84 38 26 00 00         MOV         word ptr 0x2638[SI],0x0000 
2B10    C7 84 3A 26 00 00         MOV         word ptr 0x263a[SI],0x0000 
2B16    C7 84 3C 26 00 00         MOV         word ptr 0x263c[SI],0x0000 
2B1C    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
2B20    D0 E8                     SHR         AL,0x01 
2B22    D0 E8                     SHR         AL,0x01 
2B24    24 01                     AND         AL,0x01 
2B26    74 52                     JE          L$362 
2B28    36 FF 36 06 00            PUSH        word ptr SS:AppConfig far App::config+0x6 
2B2D    36 FF 36 04 00            PUSH        word ptr SS:AppConfig far App::config+0x4 
2B32    FF B4 2C 26               PUSH        word ptr 0x262c[SI] 
2B36    FF B4 2A 26               PUSH        word ptr 0x262a[SI] 
2B3A    B8 00 00                  MOV         AX,App_DATA2 
2B3D    50                        PUSH        AX 
2B3E    B8 3E 0C                  MOV         AX,offset L$606 
2B41    50                        PUSH        AX 
2B42    E8 00 00                  CALL        void far NetworkStatsLog( char const far *, ... ) 
2B45    83 C4 0C                  ADD         SP,0x000c 
2B48    EB 30                     JMP         L$362 
2B4A                          L$361:
2B4A    BB 01 00                  MOV         BX,0x0001 
2B4D    89 F0                     MOV         AX,SI 
2B4F    8C DA                     MOV         DX,DS 
2B51    0E                        PUSH        CS 
2B52    E8 00 00                  CALL        void far App::MaybeLogBulkTransferStats( bool ) 
2B55    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
2B59    D0 E8                     SHR         AL,0x01 
2B5B    D0 E8                     SHR         AL,0x01 
2B5D    24 01                     AND         AL,0x01 
2B5F    74 19                     JE          L$362 
2B61    89 F8                     MOV         AX,DI 
2B63    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
2B66    0E                        PUSH        CS 
2B67    E8 00 00                  CALL        long far LoadTask::GetBytesDownloaded() 
2B6A    52                        PUSH        DX 
2B6B    50                        PUSH        AX 
2B6C    B8 00 00                  MOV         AX,App_DATA2 
2B6F    50                        PUSH        AX 
2B70    B8 5B 0C                  MOV         AX,offset L$607 
2B73    50                        PUSH        AX 
2B74    E8 00 00                  CALL        void far NetworkStatsLog( char const far *, ... ) 
2B77    83 C4 08                  ADD         SP,0x0008 
2B7A                          L$362:
2B7A    36 8B 1E 00 00            MOV         BX,word ptr SS:NetworkDriver far * far Platform::network 
2B7F    36 A1 02 00               MOV         AX,word ptr SS:NetworkDriver far * far Platform::network+0x2 
2B83    85 C0                     TEST        AX,AX 
2B85    75 04                     JNE         L$363 
2B87    85 DB                     TEST        BX,BX 
2B89    74 1C                     JE          L$366 
2B8B                          L$363:
2B8B    8E D8                     MOV         DS,AX 
2B8D    C5 37                     LDS         SI,dword ptr [BX] 
2B8F    84 C9                     TEST        CL,CL 
2B91    74 04                     JE          L$364 
2B93    B3 01                     MOV         BL,0x01 
2B95    EB 02                     JMP         L$365 
2B97                          L$364:
2B97    30 DB                     XOR         BL,BL 
2B99                          L$365:
2B99    30 FF                     XOR         BH,BH 
2B9B    36 A1 00 00               MOV         AX,word ptr SS:NetworkDriver far * far Platform::network 
2B9F    36 8B 16 02 00            MOV         DX,word ptr SS:NetworkDriver far * far Platform::network+0x2 
2BA4    FF 5C 10                  CALL        dword ptr 0x10[SI] 
2BA7                          L$366:
2BA7    89 EC                     MOV         SP,BP 
2BA9    5D                        POP         BP 
2BAA    5F                        POP         DI 
2BAB    5E                        POP         SI 
2BAC    59                        POP         CX 
2BAD    CB                        RETF        

Routine Size: 298 bytes,    Routine Base: App_TEXT + 2A84

2BAE                          void far App::PumpBulkTransfer():
2BAE    53                        PUSH        BX 
2BAF    51                        PUSH        CX 
2BB0    56                        PUSH        SI 
2BB1    57                        PUSH        DI 
2BB2    89 C3                     MOV         BX,AX 
2BB4    89 D1                     MOV         CX,DX 
2BB6    36 8B 36 00 00            MOV         SI,word ptr SS:NetworkDriver far * far Platform::network 
2BBB    36 8B 16 02 00            MOV         DX,word ptr SS:NetworkDriver far * far Platform::network+0x2 
2BC0    85 D2                     TEST        DX,DX 
2BC2    75 07                     JNE         L$368 
2BC4    85 F6                     TEST        SI,SI 
2BC6    75 03                     JNE         L$368 
2BC8                          L$367:
2BC8    E9 9E DC                  JMP         L$57 
2BCB                          L$368:
2BCB    8E DA                     MOV         DS,DX 
2BCD    C5 3C                     LDS         DI,dword ptr [SI] 
2BCF    89 F0                     MOV         AX,SI 
2BD1    FF 5D 08                  CALL        dword ptr 0x8[DI] 
2BD4    8E D9                     MOV         DS,CX 
2BD6    83 87 3A 26 01            ADD         word ptr 0x263a[BX],0x0001 
2BDB    83 97 3C 26 00            ADC         word ptr 0x263c[BX],0x0000 
2BE0    EB E6                     JMP         L$367 

Routine Size: 52 bytes,    Routine Base: App_TEXT + 2BAE

2BE2                          bool far App::LogZeroReadNetStats( char const far *, LoadTask far &, long unsigned far &, bool ):
2BE2    56                        PUSH        SI 
2BE3    57                        PUSH        DI 
2BE4    55                        PUSH        BP 
2BE5    89 E5                     MOV         BP,SP 
2BE7    83 EC 0C                  SUB         SP,0x000c 
2BEA    89 C7                     MOV         DI,AX 
2BEC    89 56 FE                  MOV         word ptr -0x2[BP],DX 
2BEF    89 5E F8                  MOV         word ptr -0x8[BP],BX 
2BF2    89 4E FA                  MOV         word ptr -0x6[BP],CX 
2BF5    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
2BF8    8B 76 0E                  MOV         SI,word ptr 0xe[BP] 
2BFB    9A 00 00 00 00            CALL        clock_ 
2C00    89 46 F6                  MOV         word ptr -0xa[BP],AX 
2C03    89 56 FC                  MOV         word ptr -0x4[BP],DX 
2C06    89 C1                     MOV         CX,AX 
2C08    8E 5E 10                  MOV         DS,word ptr 0x10[BP] 
2C0B    2B 0C                     SUB         CX,word ptr [SI] 
2C0D    89 4E F4                  MOV         word ptr -0xc[BP],CX 
2C10    89 D1                     MOV         CX,DX 
2C12    1B 4C 02                  SBB         CX,word ptr 0x2[SI] 
2C15    75 0C                     JNE         L$369 
2C17    81 7E F4 F4 01            CMP         word ptr -0xc[BP],0x01f4 
2C1C    73 05                     JAE         L$369 
2C1E    30 C0                     XOR         AL,AL 
2C20    E9 9D 00                  JMP         L$375 
2C23                          L$369:
2C23    89 04                     MOV         word ptr [SI],AX 
2C25    89 54 02                  MOV         word ptr 0x2[SI],DX 
2C28    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
2C2C    D0 E8                     SHR         AL,0x01 
2C2E    D0 E8                     SHR         AL,0x01 
2C30    24 01                     AND         AL,0x01 
2C32    74 61                     JE          L$372 
2C34    B8 69 0C                  MOV         AX,offset L$608 
2C37    BA 00 00                  MOV         DX,App_DATA2 
2C3A    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
2C3D    80 BF 00 02 01            CMP         byte ptr 0x200[BX],0x01 
2C42    75 19                     JNE         L$371 
2C44    8B 8F 02 02               MOV         CX,word ptr 0x202[BX] 
2C48    8B B7 04 02               MOV         SI,word ptr 0x204[BX] 
2C4C    85 F6                     TEST        SI,SI 
2C4E    75 04                     JNE         L$370 
2C50    85 C9                     TEST        CX,CX 
2C52    74 09                     JE          L$371 
2C54                          L$370:
2C54    89 C8                     MOV         AX,CX 
2C56    89 F2                     MOV         DX,SI 
2C58    9A 00 00 00 00            CALL        char const far * far HTTPRequest::GetStatusString() 
2C5D                          L$371:
2C5D    80 7E 12 00               CMP         byte ptr 0x12[BP],0x00 
2C61    74 34                     JE          L$373 
2C63    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2C66    FF B5 16 24               PUSH        word ptr 0x2416[DI] 
2C6A    FF B5 14 24               PUSH        word ptr 0x2414[DI] 
2C6E    52                        PUSH        DX 
2C6F    50                        PUSH        AX 
2C70    89 D8                     MOV         AX,BX 
2C72    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
2C75    0E                        PUSH        CS 
2C76    E8 00 00                  CALL        long far LoadTask::GetBytesDownloaded() 
2C79    52                        PUSH        DX 
2C7A    50                        PUSH        AX 
2C7B    FF 76 FC                  PUSH        word ptr -0x4[BP] 
2C7E    FF 76 F6                  PUSH        word ptr -0xa[BP] 
2C81    FF 76 FA                  PUSH        word ptr -0x6[BP] 
2C84    FF 76 F8                  PUSH        word ptr -0x8[BP] 
2C87    B8 00 00                  MOV         AX,App_DATA2 
2C8A    50                        PUSH        AX 
2C8B    B8 6F 0C                  MOV         AX,offset L$609 
2C8E    50                        PUSH        AX 
2C8F    E8 00 00                  CALL        void far NetworkStatsLog( char const far *, ... ) 
2C92    83 C4 18                  ADD         SP,0x0018 
2C95                          L$372:
2C95    EB 27                     JMP         L$374 
2C97                          L$373:
2C97    52                        PUSH        DX 
2C98    50                        PUSH        AX 
2C99    89 D8                     MOV         AX,BX 
2C9B    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
2C9E    0E                        PUSH        CS 
2C9F    E8 00 00                  CALL        long far LoadTask::GetBytesDownloaded() 
2CA2    52                        PUSH        DX 
2CA3    50                        PUSH        AX 
2CA4    FF 76 FC                  PUSH        word ptr -0x4[BP] 
2CA7    FF 76 F6                  PUSH        word ptr -0xa[BP] 
2CAA    FF 76 FA                  PUSH        word ptr -0x6[BP] 
2CAD    FF 76 F8                  PUSH        word ptr -0x8[BP] 
2CB0    B8 00 00                  MOV         AX,App_DATA2 
2CB3    50                        PUSH        AX 
2CB4    B8 AB 0C                  MOV         AX,offset L$610 
2CB7    50                        PUSH        AX 
2CB8    E8 00 00                  CALL        void far NetworkStatsLog( char const far *, ... ) 
2CBB    83 C4 14                  ADD         SP,0x0014 
2CBE                          L$374:
2CBE    B0 01                     MOV         AL,0x01 
2CC0                          L$375:
2CC0    89 EC                     MOV         SP,BP 
2CC2    5D                        POP         BP 
2CC3    5F                        POP         DI 
2CC4    5E                        POP         SI 
2CC5    CA 0A 00                  RETF        0x000a 

Routine Size: 230 bytes,    Routine Base: App_TEXT + 2BE2

2CC8                          void far App::HandleEmptyRead( char const far *, LoadTask far &, long unsigned far &, bool ):
2CC8    56                        PUSH        SI 
2CC9    57                        PUSH        DI 
2CCA    55                        PUSH        BP 
2CCB    89 E5                     MOV         BP,SP 
2CCD    83 EC 06                  SUB         SP,0x0006 
2CD0    89 C6                     MOV         SI,AX 
2CD2    89 56 FE                  MOV         word ptr -0x2[BP],DX 
2CD5    89 5E FA                  MOV         word ptr -0x6[BP],BX 
2CD8    89 4E FC                  MOV         word ptr -0x4[BP],CX 
2CDB    8B 7E 0A                  MOV         DI,word ptr 0xa[BP] 
2CDE    89 F8                     MOV         AX,DI 
2CE0    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
2CE3    0E                        PUSH        CS 
2CE4    E8 00 00                  CALL        bool far LoadTask::HasContent() 
2CE7    84 C0                     TEST        AL,AL 
2CE9    74 D5                     JE          L$375 
2CEB    89 F8                     MOV         AX,DI 
2CED    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
2CF0    0E                        PUSH        CS 
2CF1    E8 00 00                  CALL        bool far LoadTask::IsDownloadComplete() 
2CF4    84 C0                     TEST        AL,AL 
2CF6    75 C8                     JNE         L$375 
2CF8    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
2CFB    8B 95 0A 02               MOV         DX,word ptr 0x20a[DI] 
2CFF    8B 85 0C 02               MOV         AX,word ptr 0x20c[DI] 
2D03    85 C0                     TEST        AX,AX 
2D05    75 04                     JNE         L$376 
2D07    85 D2                     TEST        DX,DX 
2D09    74 0F                     JE          L$377 
2D0B                          L$376:
2D0B    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2D0E    83 84 36 26 01            ADD         word ptr 0x2636[SI],0x0001 
2D13    83 94 38 26 00            ADC         word ptr 0x2638[SI],0x0000 
2D18    EB A6                     JMP         L$375 
2D1A                          L$377:
2D1A    36 8B 1E 00 00            MOV         BX,word ptr SS:NetworkDriver far * far Platform::network 
2D1F    36 8B 16 02 00            MOV         DX,word ptr SS:NetworkDriver far * far Platform::network+0x2 
2D24    85 D2                     TEST        DX,DX 
2D26    75 04                     JNE         L$378 
2D28    85 DB                     TEST        BX,BX 
2D2A    74 0B                     JE          L$379 
2D2C                          L$378:
2D2C    8E DA                     MOV         DS,DX 
2D2E    C5 0F                     LDS         CX,dword ptr [BX] 
2D30    89 D8                     MOV         AX,BX 
2D32    89 CB                     MOV         BX,CX 
2D34    FF 5F 0C                  CALL        dword ptr 0xc[BX] 
2D37                          L$379:
2D37    8A 46 12                  MOV         AL,byte ptr 0x12[BP] 
2D3A    84 C0                     TEST        AL,AL 
2D3C    74 02                     JE          L$380 
2D3E    B0 01                     MOV         AL,0x01 
2D40                          L$380:
2D40    30 E4                     XOR         AH,AH 
2D42    50                        PUSH        AX 
2D43    FF 76 10                  PUSH        word ptr 0x10[BP] 
2D46    FF 76 0E                  PUSH        word ptr 0xe[BP] 
2D49    FF 76 0C                  PUSH        word ptr 0xc[BP] 
2D4C    57                        PUSH        DI 
2D4D    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
2D50    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
2D53    89 F0                     MOV         AX,SI 
2D55    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
2D58    0E                        PUSH        CS 
2D59    E8 00 00                  CALL        bool far App::LogZeroReadNetStats( char const far *, LoadTask far &, long unsigned far &, bool ) 
2D5C    84 C0                     TEST        AL,AL 
2D5E    75 03                     JNE         L$382 
2D60                          L$381:
2D60    E9 5D FF                  JMP         L$375 
2D63                          L$382:
2D63    89 F8                     MOV         AX,DI 
2D65    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
2D68    0E                        PUSH        CS 
2D69    E8 00 00                  CALL        void far LoadTask::RefreshReceiveWindow() 
2D6C    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
2D70    D0 E8                     SHR         AL,0x01 
2D72    D0 E8                     SHR         AL,0x01 
2D74    24 01                     AND         AL,0x01 
2D76    74 E8                     JE          L$381 
2D78    36 8B 36 00 00            MOV         SI,word ptr SS:NetworkDriver far * far Platform::network 
2D7D    36 8B 16 02 00            MOV         DX,word ptr SS:NetworkDriver far * far Platform::network+0x2 
2D82    85 D2                     TEST        DX,DX 
2D84    75 04                     JNE         L$383 
2D86    85 F6                     TEST        SI,SI 
2D88    74 D6                     JE          L$381 
2D8A                          L$383:
2D8A    8E DA                     MOV         DS,DX 
2D8C    C5 3C                     LDS         DI,dword ptr [SI] 
2D8E    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
2D91    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
2D94    89 F0                     MOV         AX,SI 
2D96    FF 5D 2C                  CALL        dword ptr 0x2c[DI] 
2D99    EB C5                     JMP         L$381 

Routine Size: 211 bytes,    Routine Base: App_TEXT + 2CC8

2D9B                          void far App::UpdateIdleNetwork():
2D9B    53                        PUSH        BX 
2D9C    51                        PUSH        CX 
2D9D    56                        PUSH        SI 
2D9E    55                        PUSH        BP 
2D9F    31 ED                     XOR         BP,BP 
2DA1    89 C3                     MOV         BX,AX 
2DA3    89 D1                     MOV         CX,DX 
2DA5    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
2DA9    24 01                     AND         AL,0x01 
2DAB    74 03                     JE          L$385 
2DAD                          L$384:
2DAD    E9 84 00                  JMP         L$390 
2DB0                          L$385:
2DB0    8B 96 00 00               MOV         DX,word ptr NetworkDriver far * far Platform::network[BP] 
2DB4    36 A1 02 00               MOV         AX,word ptr SS:NetworkDriver far * far Platform::network+0x2 
2DB8    85 C0                     TEST        AX,AX 
2DBA    75 04                     JNE         L$386 
2DBC    85 D2                     TEST        DX,DX 
2DBE    74 ED                     JE          L$384 
2DC0                          L$386:
2DC0    8D 87 E0 1F               LEA         AX,0x1fe0[BX] 
2DC4    89 CA                     MOV         DX,CX 
2DC6    0E                        PUSH        CS 
2DC7    E8 00 00                  CALL        bool far LoadTask::NeedsNetworkIdle() 
2DCA    84 C0                     TEST        AL,AL 
2DCC    75 0E                     JNE         L$387 
2DCE    8D 87 F8 21               LEA         AX,0x21f8[BX] 
2DD2    89 CA                     MOV         DX,CX 
2DD4    0E                        PUSH        CS 
2DD5    E8 00 00                  CALL        bool far LoadTask::NeedsNetworkIdle() 
2DD8    84 C0                     TEST        AL,AL 
2DDA    74 0F                     JE          L$388 
2DDC                          L$387:
2DDC    8E D9                     MOV         DS,CX 
2DDE    8D B7 E4 02               LEA         SI,0x2e4[BX] 
2DE2    8B 44 02                  MOV         AX,word ptr 0x2[SI] 
2DE5    2B 04                     SUB         AX,word ptr [SI] 
2DE7    85 C0                     TEST        AX,AX 
2DE9    7E 3B                     JLE         L$389 
2DEB                          L$388:
2DEB    8D 87 E0 1F               LEA         AX,0x1fe0[BX] 
2DEF    89 CA                     MOV         DX,CX 
2DF1    0E                        PUSH        CS 
2DF2    E8 00 00                  CALL        bool far LoadTask::IsBusy() 
2DF5    84 C0                     TEST        AL,AL 
2DF7    75 3B                     JNE         L$390 
2DF9    8D 87 F8 21               LEA         AX,0x21f8[BX] 
2DFD    89 CA                     MOV         DX,CX 
2DFF    0E                        PUSH        CS 
2E00    E8 00 00                  CALL        bool far LoadTask::IsBusy() 
2E03    84 C0                     TEST        AL,AL 
2E05    75 2D                     JNE         L$390 
2E07    8E D9                     MOV         DS,CX 
2E09    8D B7 F0 12               LEA         SI,0x12f0[BX] 
2E0D    80 7C 04 05               CMP         byte ptr 0x4[SI],0x05 
2E11    75 21                     JNE         L$390 
2E13    80 7F 40 00               CMP         byte ptr 0x40[BX],0x00 
2E17    74 1B                     JE          L$390 
2E19    81 C3 E4 02               ADD         BX,0x02e4 
2E1D    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
2E20    2B 07                     SUB         AX,word ptr [BX] 
2E22    85 C0                     TEST        AX,AX 
2E24    7F 0E                     JG          L$390 
2E26                          L$389:
2E26    C5 9E 00 00               LDS         BX,dword ptr NetworkDriver far * far Platform::network[BP] 
2E2A    C4 37                     LES         SI,dword ptr [BX] 
2E2C    89 D8                     MOV         AX,BX 
2E2E    8C DA                     MOV         DX,DS 
2E30    26 FF 5C 0C               CALL        dword ptr ES:0xc[SI] 
2E34                          L$390:
2E34    5D                        POP         BP 
2E35    E9 32 DA                  JMP         L$58 

Routine Size: 157 bytes,    Routine Base: App_TEXT + 2D9B

2E38                          void far App::MaybeLogBulkTransferStats( bool ):
2E38    51                        PUSH        CX 
2E39    56                        PUSH        SI 
2E3A    57                        PUSH        DI 
2E3B    55                        PUSH        BP 
2E3C    89 E5                     MOV         BP,SP 
2E3E    83 EC 18                  SUB         SP,0x0018 
2E41    89 C6                     MOV         SI,AX 
2E43    89 56 FE                  MOV         word ptr -0x2[BP],DX 
2E46    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
2E4A    D0 E8                     SHR         AL,0x01 
2E4C    D0 E8                     SHR         AL,0x01 
2E4E    24 01                     AND         AL,0x01 
2E50    75 03                     JNE         L$392 
2E52                          L$391:
2E52    E9 52 FD                  JMP         L$366 
2E55                          L$392:
2E55    9A 00 00 00 00            CALL        clock_ 
2E5A    89 46 F6                  MOV         word ptr -0xa[BP],AX 
2E5D    89 56 F8                  MOV         word ptr -0x8[BP],DX 
2E60    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2E63    2B 84 26 26               SUB         AX,word ptr 0x2626[SI] 
2E67    89 46 FA                  MOV         word ptr -0x6[BP],AX 
2E6A    1B 94 28 26               SBB         DX,word ptr 0x2628[SI] 
2E6E    89 56 FC                  MOV         word ptr -0x4[BP],DX 
2E71    84 DB                     TEST        BL,BL 
2E73    75 09                     JNE         L$393 
2E75    85 D2                     TEST        DX,DX 
2E77    75 05                     JNE         L$393 
2E79    3D F4 01                  CMP         AX,0x01f4 
2E7C    72 D4                     JB          L$391 
2E7E                          L$393:
2E7E    8D 84 E0 1F               LEA         AX,0x1fe0[SI] 
2E82    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
2E85    0E                        PUSH        CS 
2E86    E8 00 00                  CALL        long far LoadTask::GetBytesDownloaded() 
2E89    89 46 EE                  MOV         word ptr -0x12[BP],AX 
2E8C    89 D7                     MOV         DI,DX 
2E8E    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2E91    2B 84 2A 26               SUB         AX,word ptr 0x262a[SI] 
2E95    89 46 EA                  MOV         word ptr -0x16[BP],AX 
2E98    89 D0                     MOV         AX,DX 
2E9A    1B 84 2C 26               SBB         AX,word ptr 0x262c[SI] 
2E9E    89 46 EC                  MOV         word ptr -0x14[BP],AX 
2EA1    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
2EA4    2B 84 1E 26               SUB         AX,word ptr 0x261e[SI] 
2EA8    89 46 F0                  MOV         word ptr -0x10[BP],AX 
2EAB    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
2EAE    1B 84 20 26               SBB         AX,word ptr 0x2620[SI] 
2EB2    89 46 F2                  MOV         word ptr -0xe[BP],AX 
2EB5    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
2EB8    8B 56 F2                  MOV         DX,word ptr -0xe[BP] 
2EBB    BB E8 03                  MOV         BX,0x03e8 
2EBE    31 C9                     XOR         CX,CX 
2EC0    9A 00 00 00 00            CALL        __I4M 
2EC5    BB E8 03                  MOV         BX,0x03e8 
2EC8    31 C9                     XOR         CX,CX 
2ECA    9A 00 00 00 00            CALL        __I4D 
2ECF    89 46 F4                  MOV         word ptr -0xc[BP],AX 
2ED2    89 56 E8                  MOV         word ptr -0x18[BP],DX 
2ED5    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
2ED8    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
2EDB    BB E8 03                  MOV         BX,0x03e8 
2EDE    31 C9                     XOR         CX,CX 
2EE0    9A 00 00 00 00            CALL        __I4M 
2EE5    BB E8 03                  MOV         BX,0x03e8 
2EE8    31 C9                     XOR         CX,CX 
2EEA    9A 00 00 00 00            CALL        __I4D 
2EEF    36 FF 36 06 00            PUSH        word ptr SS:AppConfig far App::config+0x6 
2EF4    36 FF 36 04 00            PUSH        word ptr SS:AppConfig far App::config+0x4 
2EF9    FF B4 3C 26               PUSH        word ptr 0x263c[SI] 
2EFD    FF B4 3A 26               PUSH        word ptr 0x263a[SI] 
2F01    FF B4 38 26               PUSH        word ptr 0x2638[SI] 
2F05    FF B4 36 26               PUSH        word ptr 0x2636[SI] 
2F09    FF B4 34 26               PUSH        word ptr 0x2634[SI] 
2F0D    FF B4 32 26               PUSH        word ptr 0x2632[SI] 
2F11    FF 76 EC                  PUSH        word ptr -0x14[BP] 
2F14    FF 76 EA                  PUSH        word ptr -0x16[BP] 
2F17    57                        PUSH        DI 
2F18    FF 76 EE                  PUSH        word ptr -0x12[BP] 
2F1B    52                        PUSH        DX 
2F1C    50                        PUSH        AX 
2F1D    FF 76 FC                  PUSH        word ptr -0x4[BP] 
2F20    FF 76 FA                  PUSH        word ptr -0x6[BP] 
2F23    FF 76 E8                  PUSH        word ptr -0x18[BP] 
2F26    FF 76 F4                  PUSH        word ptr -0xc[BP] 
2F29    FF 76 F2                  PUSH        word ptr -0xe[BP] 
2F2C    FF 76 F0                  PUSH        word ptr -0x10[BP] 
2F2F    B8 00 00                  MOV         AX,App_DATA2 
2F32    50                        PUSH        AX 
2F33    B8 DD 0C                  MOV         AX,offset L$611 
2F36    50                        PUSH        AX 
2F37    E8 00 00                  CALL        void far NetworkStatsLog( char const far *, ... ) 
2F3A    83 C4 2C                  ADD         SP,0x002c 
2F3D    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
2F40    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2F43    89 84 26 26               MOV         word ptr 0x2626[SI],AX 
2F47    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
2F4A    89 84 28 26               MOV         word ptr 0x2628[SI],AX 
2F4E    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
2F51    89 84 2A 26               MOV         word ptr 0x262a[SI],AX 
2F55    89 BC 2C 26               MOV         word ptr 0x262c[SI],DI 
2F59    C7 84 32 26 00 00         MOV         word ptr 0x2632[SI],0x0000 
2F5F    C7 84 34 26 00 00         MOV         word ptr 0x2634[SI],0x0000 
2F65    C7 84 36 26 00 00         MOV         word ptr 0x2636[SI],0x0000 
2F6B    C7 84 38 26 00 00         MOV         word ptr 0x2638[SI],0x0000 
2F71    C7 84 3A 26 00 00         MOV         word ptr 0x263a[SI],0x0000 
2F77    C7 84 3C 26 00 00         MOV         word ptr 0x263c[SI],0x0000 
2F7D    E9 27 FC                  JMP         L$366 

Routine Size: 328 bytes,    Routine Base: App_TEXT + 2E38

2F80                          void far App::LogLoadTaskNetStats( char const far *, LoadTask far &, bool ):
2F80    56                        PUSH        SI 
2F81    57                        PUSH        DI 
2F82    55                        PUSH        BP 
2F83    89 E5                     MOV         BP,SP 
2F85    83 EC 28                  SUB         SP,0x0028 
2F88    89 C7                     MOV         DI,AX 
2F8A    89 56 FE                  MOV         word ptr -0x2[BP],DX 
2F8D    89 5E DE                  MOV         word ptr -0x22[BP],BX 
2F90    89 4E E0                  MOV         word ptr -0x20[BP],CX 
2F93    8B 76 0A                  MOV         SI,word ptr 0xa[BP] 
2F96    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
2F9A    D0 E8                     SHR         AL,0x01 
2F9C    D0 E8                     SHR         AL,0x01 
2F9E    24 01                     AND         AL,0x01 
2FA0    75 03                     JNE         L$394 
2FA2    E9 48 02                  JMP         L$411 
2FA5                          L$394:
2FA5    89 56 E6                  MOV         word ptr -0x1a[BP],DX 
2FA8    89 FB                     MOV         BX,DI 
2FAA    81 C3 3E 26               ADD         BX,0x263e 
2FAE    89 5E EC                  MOV         word ptr -0x14[BP],BX 
2FB1    89 56 F2                  MOV         word ptr -0xe[BP],DX 
2FB4    89 FB                     MOV         BX,DI 
2FB6    81 C3 42 26               ADD         BX,0x2642 
2FBA    89 5E F0                  MOV         word ptr -0x10[BP],BX 
2FBD    89 56 F8                  MOV         word ptr -0x8[BP],DX 
2FC0    89 FB                     MOV         BX,DI 
2FC2    81 C3 A2 26               ADD         BX,0x26a2 
2FC6    89 5E F6                  MOV         word ptr -0xa[BP],BX 
2FC9    89 56 FA                  MOV         word ptr -0x6[BP],DX 
2FCC    89 FB                     MOV         BX,DI 
2FCE    81 C3 AA 26               ADD         BX,0x26aa 
2FD2    89 5E F4                  MOV         word ptr -0xc[BP],BX 
2FD5    8D 85 F8 21               LEA         AX,0x21f8[DI] 
2FD9    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
2FDC    3B 56 FE                  CMP         DX,word ptr -0x2[BP] 
2FDF    75 37                     JNE         L$395 
2FE1    39 C6                     CMP         SI,AX 
2FE3    75 33                     JNE         L$395 
2FE5    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
2FE8    89 46 E6                  MOV         word ptr -0x1a[BP],AX 
2FEB    89 FB                     MOV         BX,DI 
2FED    81 C3 40 26               ADD         BX,0x2640 
2FF1    89 5E EC                  MOV         word ptr -0x14[BP],BX 
2FF4    89 46 F2                  MOV         word ptr -0xe[BP],AX 
2FF7    89 FB                     MOV         BX,DI 
2FF9    81 C3 72 26               ADD         BX,0x2672 
2FFD    89 5E F0                  MOV         word ptr -0x10[BP],BX 
3000    89 46 F8                  MOV         word ptr -0x8[BP],AX 
3003    89 FB                     MOV         BX,DI 
3005    81 C3 A6 26               ADD         BX,0x26a6 
3009    89 5E F6                  MOV         word ptr -0xa[BP],BX 
300C    89 46 FA                  MOV         word ptr -0x6[BP],AX 
300F    89 FB                     MOV         BX,DI 
3011    81 C3 AE 26               ADD         BX,0x26ae 
3015    89 5E F4                  MOV         word ptr -0xc[BP],BX 
3018                          L$395:
3018    C7 46 EE FF FF            MOV         word ptr -0x12[BP],0xffff 
301D    C7 46 DC 53 0D            MOV         word ptr -0x24[BP],offset L$612 
3022    C7 46 FC 00 00            MOV         word ptr -0x4[BP],App_DATA2 
3027    89 F0                     MOV         AX,SI 
3029    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
302C    0E                        PUSH        CS 
302D    E8 00 00                  CALL        char const far * far LoadTask::GetURL() 
3030    89 46 DA                  MOV         word ptr -0x26[BP],AX 
3033    89 56 D8                  MOV         word ptr -0x28[BP],DX 
3036    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
3039    80 BC 00 02 01            CMP         byte ptr 0x200[SI],0x01 
303E    75 45                     JNE         L$398 
3040    8B 94 02 02               MOV         DX,word ptr 0x202[SI] 
3044    8B 84 04 02               MOV         AX,word ptr 0x204[SI] 
3048    85 C0                     TEST        AX,AX 
304A    75 04                     JNE         L$396 
304C    85 D2                     TEST        DX,DX 
304E    74 2E                     JE          L$397 
3050                          L$396:
3050    89 D3                     MOV         BX,DX 
3052    8E D8                     MOV         DS,AX 
3054    8A 07                     MOV         AL,byte ptr [BX] 
3056    98                        CBW         
3057    89 46 EE                  MOV         word ptr -0x12[BP],AX 
305A    89 D0                     MOV         AX,DX 
305C    8C DA                     MOV         DX,DS 
305E    9A 00 00 00 00            CALL        char const far * far HTTPRequest::GetStatusString() 
3063    89 46 DC                  MOV         word ptr -0x24[BP],AX 
3066    89 56 FC                  MOV         word ptr -0x4[BP],DX 
3069    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
306C    8B 84 02 02               MOV         AX,word ptr 0x202[SI] 
3070    8B 94 04 02               MOV         DX,word ptr 0x204[SI] 
3074    40                        INC         AX 
3075    40                        INC         AX 
3076    89 46 DA                  MOV         word ptr -0x26[BP],AX 
3079    89 56 D8                  MOV         word ptr -0x28[BP],DX 
307C    EB 21                     JMP         L$400 
307E                          L$397:
307E    C7 46 DC 59 0D            MOV         word ptr -0x24[BP],offset L$613 
3083    EB 15                     JMP         L$399 
3085                          L$398:
3085    8B 94 02 02               MOV         DX,word ptr 0x202[SI] 
3089    8B 84 04 02               MOV         AX,word ptr 0x204[SI] 
308D    85 C0                     TEST        AX,AX 
308F    75 0E                     JNE         L$400 
3091    85 D2                     TEST        DX,DX 
3093    75 0A                     JNE         L$400 
3095    C7 46 DC 64 0D            MOV         word ptr -0x24[BP],offset L$614 
309A                          L$399:
309A    C7 46 FC 00 00            MOV         word ptr -0x4[BP],App_DATA2 
309F                          L$400:
309F    89 F0                     MOV         AX,SI 
30A1    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
30A4    0E                        PUSH        CS 
30A5    E8 00 00                  CALL        long far LoadTask::GetBytesDownloaded() 
30A8    89 46 E2                  MOV         word ptr -0x1e[BP],AX 
30AB    89 56 EA                  MOV         word ptr -0x16[BP],DX 
30AE    9A 00 00 00 00            CALL        clock_ 
30B3    89 46 E4                  MOV         word ptr -0x1c[BP],AX 
30B6    89 56 E8                  MOV         word ptr -0x18[BP],DX 
30B9    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
30BC    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
30BF    8B 5E EC                  MOV         BX,word ptr -0x14[BP] 
30C2    3B 07                     CMP         AX,word ptr [BX] 
30C4    75 15                     JNE         L$401 
30C6    8B 5E F0                  MOV         BX,word ptr -0x10[BP] 
30C9    8B 4E F2                  MOV         CX,word ptr -0xe[BP] 
30CC    8B 46 DC                  MOV         AX,word ptr -0x24[BP] 
30CF    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
30D2    9A 00 00 00 00            CALL        strcmp_ 
30D7    85 C0                     TEST        AX,AX 
30D9    74 02                     JE          L$402 
30DB                          L$401:
30DB    B0 01                     MOV         AL,0x01 
30DD                          L$402:
30DD    88 C4                     MOV         AH,AL 
30DF    8B 56 EA                  MOV         DX,word ptr -0x16[BP] 
30E2    C5 5E F6                  LDS         BX,dword ptr -0xa[BP] 
30E5    3B 57 02                  CMP         DX,word ptr 0x2[BX] 
30E8    75 07                     JNE         L$403 
30EA    8B 56 E2                  MOV         DX,word ptr -0x1e[BP] 
30ED    3B 17                     CMP         DX,word ptr [BX] 
30EF    74 04                     JE          L$404 
30F1                          L$403:
30F1    B0 01                     MOV         AL,0x01 
30F3    EB 02                     JMP         L$405 
30F5                          L$404:
30F5    30 C0                     XOR         AL,AL 
30F7                          L$405:
30F7    80 7E 0E 00               CMP         byte ptr 0xe[BP],0x00 
30FB    75 21                     JNE         L$406 
30FD    84 E4                     TEST        AH,AH 
30FF    75 1D                     JNE         L$406 
3101    84 C0                     TEST        AL,AL 
3103    74 2D                     JE          L$408 
3105    8B 56 E4                  MOV         DX,word ptr -0x1c[BP] 
3108    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
310B    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
310E    2B 17                     SUB         DX,word ptr [BX] 
3110    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
3113    1B 47 02                  SBB         AX,word ptr 0x2[BX] 
3116    75 06                     JNE         L$406 
3118    81 FA F4 01               CMP         DX,0x01f4 
311C    72 14                     JB          L$408 
311E                          L$406:
311E    83 7E D8 00               CMP         word ptr -0x28[BP],0x0000 
3122    75 06                     JNE         L$407 
3124    83 7E DA 00               CMP         word ptr -0x26[BP],0x0000 
3128    74 0B                     JE          L$409 
312A                          L$407:
312A    8B 46 DA                  MOV         AX,word ptr -0x26[BP] 
312D    8B 56 D8                  MOV         DX,word ptr -0x28[BP] 
3130    EB 09                     JMP         L$410 
3132                          L$408:
3132    E9 B8 00                  JMP         L$411 
3135                          L$409:
3135    B8 69 0D                  MOV         AX,offset L$615 
3138    BA 00 00                  MOV         DX,App_DATA2 
313B                          L$410:
313B    52                        PUSH        DX 
313C    50                        PUSH        AX 
313D    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
3140    FF B5 16 24               PUSH        word ptr 0x2416[DI] 
3144    FF B5 14 24               PUSH        word ptr 0x2414[DI] 
3148    8A 9D 10 24               MOV         BL,byte ptr 0x2410[DI] 
314C    30 FF                     XOR         BH,BH 
314E    53                        PUSH        BX 
314F    89 F0                     MOV         AX,SI 
3151    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
3154    0E                        PUSH        CS 
3155    E8 00 00                  CALL        bool far LoadTask::IsDownloadComplete() 
3158    30 E4                     XOR         AH,AH 
315A    50                        PUSH        AX 
315B    89 F0                     MOV         AX,SI 
315D    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
3160    0E                        PUSH        CS 
3161    E8 00 00                  CALL        bool far LoadTask::IsBusy() 
3164    88 C3                     MOV         BL,AL 
3166    53                        PUSH        BX 
3167    89 F0                     MOV         AX,SI 
3169    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
316C    0E                        PUSH        CS 
316D    E8 00 00                  CALL        bool far LoadTask::HasContent() 
3170    30 E4                     XOR         AH,AH 
3172    50                        PUSH        AX 
3173    89 F0                     MOV         AX,SI 
3175    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
3178    0E                        PUSH        CS 
3179    E8 00 00                  CALL        long far LoadTask::GetContentSize() 
317C    52                        PUSH        DX 
317D    50                        PUSH        AX 
317E    FF 76 EA                  PUSH        word ptr -0x16[BP] 
3181    FF 76 E2                  PUSH        word ptr -0x1e[BP] 
3184    FF 76 FC                  PUSH        word ptr -0x4[BP] 
3187    FF 76 DC                  PUSH        word ptr -0x24[BP] 
318A    FF 76 EE                  PUSH        word ptr -0x12[BP] 
318D    FF 76 E8                  PUSH        word ptr -0x18[BP] 
3190    FF 76 E4                  PUSH        word ptr -0x1c[BP] 
3193    FF 76 E0                  PUSH        word ptr -0x20[BP] 
3196    FF 76 DE                  PUSH        word ptr -0x22[BP] 
3199    B8 00 00                  MOV         AX,App_DATA2 
319C    50                        PUSH        AX 
319D    B8 6A 0D                  MOV         AX,offset L$616 
31A0    50                        PUSH        AX 
31A1    E8 00 00                  CALL        void far NetworkStatsLog( char const far *, ... ) 
31A4    83 C4 2A                  ADD         SP,0x002a 
31A7    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
31AA    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
31AD    8B 5E EC                  MOV         BX,word ptr -0x14[BP] 
31B0    89 07                     MOV         word ptr [BX],AX 
31B2    B8 2F 00                  MOV         AX,0x002f 
31B5    50                        PUSH        AX 
31B6    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
31B9    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
31BC    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
31BF    8B 56 F2                  MOV         DX,word ptr -0xe[BP] 
31C2    9A 00 00 00 00            CALL        strncpy_ 
31C7    C5 5E F0                  LDS         BX,dword ptr -0x10[BP] 
31CA    C6 47 2F 00               MOV         byte ptr 0x2f[BX],0x00 
31CE    8B 46 E2                  MOV         AX,word ptr -0x1e[BP] 
31D1    C5 5E F6                  LDS         BX,dword ptr -0xa[BP] 
31D4    89 07                     MOV         word ptr [BX],AX 
31D6    8B 46 EA                  MOV         AX,word ptr -0x16[BP] 
31D9    89 47 02                  MOV         word ptr 0x2[BX],AX 
31DC    8B 46 E4                  MOV         AX,word ptr -0x1c[BP] 
31DF    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
31E2    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
31E5    89 07                     MOV         word ptr [BX],AX 
31E7    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
31EA    89 47 02                  MOV         word ptr 0x2[BX],AX 
31ED                          L$411:
31ED    89 EC                     MOV         SP,BP 
31EF    5D                        POP         BP 
31F0    5F                        POP         DI 
31F1    5E                        POP         SI 
31F2    CA 06 00                  RETF        0x0006 

Routine Size: 629 bytes,    Routine Base: App_TEXT + 2F80

31F5                          void far App::MaybeLogLoopNetStats( bool ):
31F5    51                        PUSH        CX 
31F6    56                        PUSH        SI 
31F7    57                        PUSH        DI 
31F8    55                        PUSH        BP 
31F9    89 E5                     MOV         BP,SP 
31FB    50                        PUSH        AX 
31FC    89 C6                     MOV         SI,AX 
31FE    89 56 FE                  MOV         word ptr -0x2[BP],DX 
3201    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
3205    D0 E8                     SHR         AL,0x01 
3207    D0 E8                     SHR         AL,0x01 
3209    24 01                     AND         AL,0x01 
320B    75 03                     JNE         L$413 
320D                          L$412:
320D    E9 97 F9                  JMP         L$366 
3210                          L$413:
3210    9A 00 00 00 00            CALL        clock_ 
3215    89 C7                     MOV         DI,AX 
3217    89 D1                     MOV         CX,DX 
3219    84 DB                     TEST        BL,BL 
321B    75 12                     JNE         L$414 
321D    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
3220    2B 84 B2 26               SUB         AX,word ptr 0x26b2[SI] 
3224    1B 94 B4 26               SBB         DX,word ptr 0x26b4[SI] 
3228    75 05                     JNE         L$414 
322A    3D F4 01                  CMP         AX,0x01f4 
322D    72 DE                     JB          L$412 
322F                          L$414:
322F    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
3232    89 BC B2 26               MOV         word ptr 0x26b2[SI],DI 
3236    89 8C B4 26               MOV         word ptr 0x26b4[SI],CX 
323A    8A 84 12 24               MOV         AL,byte ptr 0x2412[SI] 
323E    30 E4                     XOR         AH,AH 
3240    50                        PUSH        AX 
3241    FF B4 16 24               PUSH        word ptr 0x2416[SI] 
3245    FF B4 14 24               PUSH        word ptr 0x2414[SI] 
3249    8D 9C E4 02               LEA         BX,0x2e4[SI] 
324D    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
3250    2B 17                     SUB         DX,word ptr [BX] 
3252    85 D2                     TEST        DX,DX 
3254    7E 04                     JLE         L$415 
3256    B0 01                     MOV         AL,0x01 
3258    EB 02                     JMP         L$416 
325A                          L$415:
325A    30 C0                     XOR         AL,AL 
325C                          L$416:
325C    30 E4                     XOR         AH,AH 
325E    50                        PUSH        AX 
325F    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
3262    8A 44 40                  MOV         AL,byte ptr 0x40[SI] 
3265    84 C0                     TEST        AL,AL 
3267    74 02                     JE          L$417 
3269    B0 01                     MOV         AL,0x01 
326B                          L$417:
326B    30 E4                     XOR         AH,AH 
326D    50                        PUSH        AX 
326E    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
3271    8D 9C F0 12               LEA         BX,0x12f0[SI] 
3275    80 7F 04 05               CMP         byte ptr 0x4[BX],0x05 
3279    75 04                     JNE         L$418 
327B    B0 01                     MOV         AL,0x01 
327D    EB 02                     JMP         L$419 
327F                          L$418:
327F    30 C0                     XOR         AL,AL 
3281                          L$419:
3281    30 E4                     XOR         AH,AH 
3283    50                        PUSH        AX 
3284    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
3287    8A 84 10 24               MOV         AL,byte ptr 0x2410[SI] 
328B    50                        PUSH        AX 
328C    8D 9C F8 21               LEA         BX,0x21f8[SI] 
3290    89 D8                     MOV         AX,BX 
3292    8C DA                     MOV         DX,DS 
3294    0E                        PUSH        CS 
3295    E8 00 00                  CALL        bool far LoadTask::HasContent() 
3298    30 E4                     XOR         AH,AH 
329A    50                        PUSH        AX 
329B    89 D8                     MOV         AX,BX 
329D    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
32A0    0E                        PUSH        CS 
32A1    E8 00 00                  CALL        bool far LoadTask::IsBusy() 
32A4    30 E4                     XOR         AH,AH 
32A6    50                        PUSH        AX 
32A7    8D 9C E0 1F               LEA         BX,0x1fe0[SI] 
32AB    89 D8                     MOV         AX,BX 
32AD    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
32B0    0E                        PUSH        CS 
32B1    E8 00 00                  CALL        bool far LoadTask::HasContent() 
32B4    30 E4                     XOR         AH,AH 
32B6    50                        PUSH        AX 
32B7    89 D8                     MOV         AX,BX 
32B9    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
32BC    0E                        PUSH        CS 
32BD    E8 00 00                  CALL        bool far LoadTask::IsBusy() 
32C0    30 E4                     XOR         AH,AH 
32C2    50                        PUSH        AX 
32C3    51                        PUSH        CX 
32C4    57                        PUSH        DI 
32C5    B8 00 00                  MOV         AX,App_DATA2 
32C8    50                        PUSH        AX 
32C9    B8 DD 0D                  MOV         AX,offset L$617 
32CC    50                        PUSH        AX 
32CD    E8 00 00                  CALL        void far NetworkStatsLog( char const far *, ... ) 
32D0    83 C4 1E                  ADD         SP,0x001e 
32D3    E9 D1 F8                  JMP         L$366 

Routine Size: 225 bytes,    Routine Base: App_TEXT + 31F5

32D6                          void far App::ShowErrorPage( char const far * ):
32D6    56                        PUSH        SI 
32D7    57                        PUSH        DI 
32D8    55                        PUSH        BP 
32D9    89 E5                     MOV         BP,SP 
32DB    83 EC 06                  SUB         SP,0x0006 
32DE    89 C7                     MOV         DI,AX 
32E0    89 D6                     MOV         SI,DX 
32E2    89 5E FC                  MOV         word ptr -0x4[BP],BX 
32E5    89 4E FE                  MOV         word ptr -0x2[BP],CX 
32E8    0E                        PUSH        CS 
32E9    E8 00 00                  CALL        void far App::StopLoad() 
32EC    89 F8                     MOV         AX,DI 
32EE    89 F2                     MOV         DX,SI 
32F0    0E                        PUSH        CS 
32F1    E8 00 00                  CALL        void far App::ResetPage() 
32F4    BB 70 0E                  MOV         BX,offset L$618 
32F7    B9 00 00                  MOV         CX,App_DATA2 
32FA    89 F8                     MOV         AX,DI 
32FC    89 F2                     MOV         DX,SI 
32FE    9A 00 00 00 00            CALL        void far Page::SetTitle( char const far * ) 
3303    8D 85 E0 1F               LEA         AX,0x1fe0[DI] 
3307    89 F2                     MOV         DX,SI 
3309    0E                        PUSH        CS 
330A    E8 00 00                  CALL        char const far * far LoadTask::GetURL() 
330D    89 FB                     MOV         BX,DI 
330F    83 C3 42                  ADD         BX,0x0042 
3312    89 5E FA                  MOV         word ptr -0x6[BP],BX 
3315    89 C3                     MOV         BX,AX 
3317    89 D1                     MOV         CX,DX 
3319    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
331C    89 F2                     MOV         DX,SI 
331E    9A 00 00 00 00            CALL        strcpy_ 
3323    8D 85 22 1D               LEA         AX,0x1d22[DI] 
3327    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
332A    89 F1                     MOV         CX,SI 
332C    89 F2                     MOV         DX,SI 
332E    9A 00 00 00 00            CALL        void far AppInterface::UpdateAddressBar( URL const far & ) 
3333    81 C7 F0 12               ADD         DI,0x12f0 
3337    BB 76 0E                  MOV         BX,offset L$619 
333A    B9 00 00                  MOV         CX,App_DATA2 
333D    89 F8                     MOV         AX,DI 
333F    89 F2                     MOV         DX,SI 
3341    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
3346    BB 7D 0E                  MOV         BX,offset L$620 
3349    B9 00 00                  MOV         CX,App_DATA2 
334C    89 F8                     MOV         AX,DI 
334E    89 F2                     MOV         DX,SI 
3350    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
3355    BB 99 0E                  MOV         BX,offset L$621 
3358    B9 00 00                  MOV         CX,App_DATA2 
335B    89 F8                     MOV         AX,DI 
335D    89 F2                     MOV         DX,SI 
335F    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
3364    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
3367    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
336A    89 F8                     MOV         AX,DI 
336C    89 F2                     MOV         DX,SI 
336E    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
3373    BB 9E 0E                  MOV         BX,offset L$622 
3376                          L$420:
3376    B9 00 00                  MOV         CX,App_DATA2 
3379    89 F8                     MOV         AX,DI 
337B    89 F2                     MOV         DX,SI 
337D    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
3382    89 F8                     MOV         AX,DI 
3384    89 F2                     MOV         DX,SI 
3386    9A 00 00 00 00            CALL        void far HTMLParser::Finish() 
338B                          L$421:
338B    89 EC                     MOV         SP,BP 
338D    5D                        POP         BP 
338E    5F                        POP         DI 
338F    5E                        POP         SI 
3390    CB                        RETF        

Routine Size: 187 bytes,    Routine Base: App_TEXT + 32D6

3391                          void far App::ShowNoHTTPSPage():
3391    53                        PUSH        BX 
3392    51                        PUSH        CX 
3393    56                        PUSH        SI 
3394    57                        PUSH        DI 
3395    55                        PUSH        BP 
3396    89 E5                     MOV         BP,SP 
3398    83 EC 06                  SUB         SP,0x0006 
339B    89 C7                     MOV         DI,AX 
339D    89 D6                     MOV         SI,DX 
339F    0E                        PUSH        CS 
33A0    E8 00 00                  CALL        void far App::ResetPage() 
33A3    BB A6 0E                  MOV         BX,offset L$623 
33A6    B9 00 00                  MOV         CX,App_DATA2 
33A9    89 F8                     MOV         AX,DI 
33AB    89 F2                     MOV         DX,SI 
33AD    9A 00 00 00 00            CALL        void far Page::SetTitle( char const far * ) 
33B2    89 F8                     MOV         AX,DI 
33B4    05 E0 1F                  ADD         AX,0x1fe0 
33B7    89 46 FE                  MOV         word ptr -0x2[BP],AX 
33BA    89 F2                     MOV         DX,SI 
33BC    0E                        PUSH        CS 
33BD    E8 00 00                  CALL        char const far * far LoadTask::GetURL() 
33C0    89 FB                     MOV         BX,DI 
33C2    83 C3 42                  ADD         BX,0x0042 
33C5    89 5E FC                  MOV         word ptr -0x4[BP],BX 
33C8    89 C3                     MOV         BX,AX 
33CA    89 D1                     MOV         CX,DX 
33CC    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
33CF    89 F2                     MOV         DX,SI 
33D1    9A 00 00 00 00            CALL        strcpy_ 
33D6    8D 85 22 1D               LEA         AX,0x1d22[DI] 
33DA    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
33DD    89 F1                     MOV         CX,SI 
33DF    89 F2                     MOV         DX,SI 
33E1    9A 00 00 00 00            CALL        void far AppInterface::UpdateAddressBar( URL const far & ) 
33E6    89 F8                     MOV         AX,DI 
33E8    89 F2                     MOV         DX,SI 
33EA    0E                        PUSH        CS 
33EB    E8 00 00                  CALL        void far App::StopLoad() 
33EE    36 8B 1E 00 00            MOV         BX,word ptr SS:char const far * far frogFindURL 
33F3    36 8B 0E 02 00            MOV         CX,word ptr SS:char const far * far frogFindURL+0x2 
33F8    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
33FB    89 F2                     MOV         DX,SI 
33FD    9A 00 00 00 00            CALL        strcpy_ 
3402    B8 E1 01                  MOV         AX,0x01e1 
3405    50                        PUSH        AX 
3406    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
3409    89 F2                     MOV         DX,SI 
340B    0E                        PUSH        CS 
340C    E8 00 00                  CALL        char const far * far LoadTask::GetURL() 
340F    89 FB                     MOV         BX,DI 
3411    83 C3 61                  ADD         BX,0x0061 
3414    89 5E FA                  MOV         word ptr -0x6[BP],BX 
3417    89 C3                     MOV         BX,AX 
3419    89 D1                     MOV         CX,DX 
341B    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
341E    89 F2                     MOV         DX,SI 
3420    9A 00 00 00 00            CALL        strncpy_ 
3425    81 C7 F0 12               ADD         DI,0x12f0 
3429    BB B8 0E                  MOV         BX,offset L$624 
342C    B9 00 00                  MOV         CX,App_DATA2 
342F    89 F8                     MOV         AX,DI 
3431    89 F2                     MOV         DX,SI 
3433    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
3438    BB BF 0E                  MOV         BX,offset L$625 
343B    B9 00 00                  MOV         CX,App_DATA2 
343E    89 F8                     MOV         AX,DI 
3440    89 F2                     MOV         DX,SI 
3442    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
3447    BB DA 0E                  MOV         BX,offset L$626 
344A    B9 00 00                  MOV         CX,App_DATA2 
344D    89 F8                     MOV         AX,DI 
344F    89 F2                     MOV         DX,SI 
3451    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
3456    BB DF 0E                  MOV         BX,offset L$627 
3459    B9 00 00                  MOV         CX,App_DATA2 
345C    89 F8                     MOV         AX,DI 
345E    89 F2                     MOV         DX,SI 
3460    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
3465    BB 0E 0F                  MOV         BX,offset L$628 
3468    B9 00 00                  MOV         CX,App_DATA2 
346B    89 F8                     MOV         AX,DI 
346D    89 F2                     MOV         DX,SI 
346F    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
3474    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
3477    89 F1                     MOV         CX,SI 
3479    89 F8                     MOV         AX,DI 
347B    89 F2                     MOV         DX,SI 
347D    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
3482    BB 18 0F                  MOV         BX,offset L$629 
3485    B9 00 00                  MOV         CX,App_DATA2 
3488    89 F8                     MOV         AX,DI 
348A    89 F2                     MOV         DX,SI 
348C    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
3491    BB 3B 0F                  MOV         BX,offset L$630 
3494    B9 00 00                  MOV         CX,App_DATA2 
3497    89 F8                     MOV         AX,DI 
3499    89 F2                     MOV         DX,SI 
349B    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
34A0    89 F8                     MOV         AX,DI 
34A2    89 F2                     MOV         DX,SI 
34A4    9A 00 00 00 00            CALL        void far HTMLParser::Finish() 
34A9    E9 BA D3                  JMP         L$55 

Routine Size: 283 bytes,    Routine Base: App_TEXT + 3391

34AC                          void far App::PreviousPage():
34AC    53                        PUSH        BX 
34AD    56                        PUSH        SI 
34AE    89 C6                     MOV         SI,AX 
34B0    8E DA                     MOV         DS,DX 
34B2    05 19 24                  ADD         AX,0x2419 
34B5    3B 84 1A 26               CMP         AX,word ptr 0x261a[SI] 
34B9    73 2F                     JAE         L$424 
34BB    8D 84 19 24               LEA         AX,0x2419[SI] 
34BF                          L$422:
34BF    FF 8C 1A 26               DEC         word ptr 0x261a[SI] 
34C3    3B 84 1A 26               CMP         AX,word ptr 0x261a[SI] 
34C7    73 0B                     JAE         L$423 
34C9    C4 9C 1A 26               LES         BX,dword ptr 0x261a[SI] 
34CD    26 80 7F FF 00            CMP         byte ptr ES:-0x1[BX],0x00 
34D2    75 EB                     JNE         L$422 
34D4                          L$423:
34D4    31 C0                     XOR         AX,AX 
34D6    50                        PUSH        AX 
34D7    50                        PUSH        AX 
34D8    FF B4 1C 26               PUSH        word ptr 0x261c[SI] 
34DC    FF B4 1A 26               PUSH        word ptr 0x261a[SI] 
34E0    31 DB                     XOR         BX,BX 
34E2    89 F0                     MOV         AX,SI 
34E4    8C DA                     MOV         DX,DS 
34E6    0E                        PUSH        CS 
34E7    E8 00 00                  CALL        void far App::RequestNewPage( HTTPRequest::RequestType, char const far *, HTTPOptions far * ) 
34EA                          L$424:
34EA    5E                        POP         SI 
34EB    5B                        POP         BX 
34EC    CB                        RETF        

Routine Size: 65 bytes,    Routine Base: App_TEXT + 34AC

34ED                          void far App::NextPage():
34ED    53                        PUSH        BX 
34EE    51                        PUSH        CX 
34EF    56                        PUSH        SI 
34F0    89 C6                     MOV         SI,AX 
34F2    89 D1                     MOV         CX,DX 
34F4    8E DA                     MOV         DS,DX 
34F6    C5 9C 1A 26               LDS         BX,dword ptr 0x261a[SI] 
34FA    80 3F 00                  CMP         byte ptr [BX],0x00 
34FD    75 03                     JNE         L$426 
34FF                          L$425:
34FF    E9 68 D3                  JMP         L$58 
3502                          L$426:
3502    89 D8                     MOV         AX,BX 
3504    8C DA                     MOV         DX,DS 
3506    9A 00 00 00 00            CALL        strlen_ 
350B    8E D9                     MOV         DS,CX 
350D    C5 94 1A 26               LDS         DX,dword ptr 0x261a[SI] 
3511    89 C3                     MOV         BX,AX 
3513    01 D3                     ADD         BX,DX 
3515    1E                        PUSH        DS 
3516    07                        POP         ES 
3517    43                        INC         BX 
3518    8D 84 19 26               LEA         AX,0x2619[SI] 
351C    39 C3                     CMP         BX,AX 
351E    73 DF                     JAE         L$425 
3520    80 3F 00                  CMP         byte ptr [BX],0x00 
3523    74 DA                     JE          L$425 
3525    8E C1                     MOV         ES,CX 
3527    26 89 9C 1A 26            MOV         word ptr ES:0x261a[SI],BX 
352C    26 8C 9C 1C 26            MOV         word ptr ES:0x261c[SI],DS 
3531    31 C0                     XOR         AX,AX 
3533    50                        PUSH        AX 
3534    50                        PUSH        AX 
3535    8E D9                     MOV         DS,CX 
3537    FF B4 1C 26               PUSH        word ptr 0x261c[SI] 
353B    FF B4 1A 26               PUSH        word ptr 0x261a[SI] 
353F    31 DB                     XOR         BX,BX 
3541    89 F0                     MOV         AX,SI 
3543    89 CA                     MOV         DX,CX 
3545    0E                        PUSH        CS 
3546    E8 00 00                  CALL        void far App::RequestNewPage( HTTPRequest::RequestType, char const far *, HTTPOptions far * ) 
3549    EB B4                     JMP         L$425 

Routine Size: 94 bytes,    Routine Base: App_TEXT + 34ED

354B                          void far App::ReloadPage():
354B    53                        PUSH        BX 
354C    56                        PUSH        SI 
354D    89 C6                     MOV         SI,AX 
354F    8E DA                     MOV         DS,DX 
3551    C4 9C 1A 26               LES         BX,dword ptr 0x261a[SI] 
3555    26 80 3F 00               CMP         byte ptr ES:[BX],0x00 
3559    74 0E                     JE          L$427 
355B    31 C0                     XOR         AX,AX 
355D    50                        PUSH        AX 
355E    50                        PUSH        AX 
355F    06                        PUSH        ES 
3560    53                        PUSH        BX 
3561    31 DB                     XOR         BX,BX 
3563    89 F0                     MOV         AX,SI 
3565    0E                        PUSH        CS 
3566    E8 00 00                  CALL        void far App::RequestNewPage( HTTPRequest::RequestType, char const far *, HTTPOptions far * ) 
3569                          L$427:
3569    5E                        POP         SI 
356A    5B                        POP         BX 
356B    CB                        RETF        

Routine Size: 33 bytes,    Routine Base: App_TEXT + 354B

356C                          void far App::LoadImageNodeContent( Node far * ):
356C    56                        PUSH        SI 
356D    57                        PUSH        DI 
356E    55                        PUSH        BP 
356F    89 E5                     MOV         BP,SP 
3571    50                        PUSH        AX 
3572    50                        PUSH        AX 
3573    89 C6                     MOV         SI,AX 
3575    8E DA                     MOV         DS,DX 
3577    89 DA                     MOV         DX,BX 
3579    8B 9C 14 24               MOV         BX,word ptr 0x2414[SI] 
357D    8B 84 16 24               MOV         AX,word ptr 0x2416[SI] 
3581    85 C0                     TEST        AX,AX 
3583    75 04                     JNE         L$428 
3585    85 DB                     TEST        BX,BX 
3587    74 1A                     JE          L$431 
3589                          L$428:
3589    8B 84 5A 02               MOV         AX,word ptr 0x25a[SI] 
358D    8B 9C 5C 02               MOV         BX,word ptr 0x25c[SI] 
3591    39 D9                     CMP         CX,BX 
3593    74 03                     JE          L$430 
3595                          L$429:
3595    E9 F3 FD                  JMP         L$421 
3598                          L$430:
3598    39 C2                     CMP         DX,AX 
359A    75 F9                     JNE         L$429 
359C    C6 84 13 24 01            MOV         byte ptr 0x2413[SI],0x01 
35A1    EB F2                     JMP         L$429 
35A3                          L$431:
35A3    89 94 14 24               MOV         word ptr 0x2414[SI],DX 
35A7    89 8C 16 24               MOV         word ptr 0x2416[SI],CX 
35AB    8E C1                     MOV         ES,CX 
35AD    89 D3                     MOV         BX,DX 
35AF    26 8A 47 02               MOV         AL,byte ptr ES:0x2[BX] 
35B3    24 7F                     AND         AL,0x7f 
35B5    34 C0                     XOR         AL,0xc0 
35B7    04 40                     ADD         AL,0x40 
35B9    98                        CBW         
35BA    89 C3                     MOV         BX,AX 
35BC    D1 E3                     SHL         BX,0x01 
35BE    D1 E3                     SHL         BX,0x01 
35C0    36 C4 BF 00 00            LES         DI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
35C5    26 8B 1D                  MOV         BX,word ptr ES:[DI] 
35C8    89 5E FC                  MOV         word ptr -0x4[BP],BX 
35CB    26 8B 45 02               MOV         AX,word ptr ES:0x2[DI] 
35CF    89 46 FE                  MOV         word ptr -0x2[BP],AX 
35D2    8D 84 F8 21               LEA         AX,0x21f8[SI] 
35D6    1E                        PUSH        DS 
35D7    50                        PUSH        AX 
35D8    89 D3                     MOV         BX,DX 
35DA    89 F8                     MOV         AX,DI 
35DC    8C C2                     MOV         DX,ES 
35DE    C5 76 FC                  LDS         SI,dword ptr -0x4[BP] 
35E1    FF 5C 20                  CALL        dword ptr 0x20[SI] 
35E4    EB AF                     JMP         L$429 

Routine Size: 122 bytes,    Routine Base: App_TEXT + 356C

35E6                          void far VideoDriver::InvertVideoOutput():
35E6    53                        PUSH        BX 
35E7    51                        PUSH        CX 
35E8    56                        PUSH        SI 
35E9    57                        PUSH        DI 
35EA    55                        PUSH        BP 
35EB    89 E5                     MOV         BP,SP 
35ED    83 EC 10                  SUB         SP,0x0010 
35F0    89 C3                     MOV         BX,AX 
35F2    89 D1                     MOV         CX,DX 
35F4    8E DA                     MOV         DS,DX 
35F6    C5 77 04                  LDS         SI,dword ptr 0x4[BX] 
35F9    80 7C 08 00               CMP         byte ptr 0x8[SI],0x00 
35FD    74 03                     JE          L$432 
35FF    E9 64 D2                  JMP         L$55 
3602                          L$432:
3602    36 A0 00 00               MOV         AL,byte ptr SS:AppConfig far App::config 
3606    D0 E8                     SHR         AL,0x01 
3608    D0 E8                     SHR         AL,0x01 
360A    24 01                     AND         AL,0x01 
360C    75 04                     JNE         L$433 
360E    B0 01                     MOV         AL,0x01 
3610    EB 02                     JMP         L$434 
3612                          L$433:
3612    30 C0                     XOR         AL,AL 
3614                          L$434:
3614    24 01                     AND         AL,0x01 
3616    36 80 26 00 00 FB         AND         byte ptr SS:AppConfig far App::config,0xfb 
361C    D0 E0                     SHL         AL,0x01 
361E    D0 E0                     SHL         AL,0x01 
3620    36 08 06 00 00            OR          byte ptr SS:AppConfig far App::config,AL 
3625    8E D9                     MOV         DS,CX 
3627    8B 77 04                  MOV         SI,word ptr 0x4[BX] 
362A    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
362D    8B 3F                     MOV         DI,word ptr [BX] 
362F    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
3632    89 76 F0                  MOV         word ptr -0x10[BP],SI 
3635    89 46 F2                  MOV         word ptr -0xe[BP],AX 
3638    31 C0                     XOR         AX,AX 
363A    89 46 F4                  MOV         word ptr -0xc[BP],AX 
363D    89 46 F6                  MOV         word ptr -0xa[BP],AX 
3640    89 7E F8                  MOV         word ptr -0x8[BP],DI 
3643    89 56 FA                  MOV         word ptr -0x6[BP],DX 
3646    89 46 FC                  MOV         word ptr -0x4[BP],AX 
3649    89 46 FE                  MOV         word ptr -0x2[BP],AX 
364C    36 C5 36 00 00            LDS         SI,dword ptr SS:InputDriver far * far Platform::input 
3651    C4 3C                     LES         DI,dword ptr [SI] 
3653    89 F0                     MOV         AX,SI 
3655    8C DA                     MOV         DX,DS 
3657    26 FF 5D 0C               CALL        dword ptr ES:0xc[DI] 
365B    C5 76 F0                  LDS         SI,dword ptr -0x10[BP] 
365E    8B 74 0A                  MOV         SI,word ptr 0xa[SI] 
3661    8B 7E F0                  MOV         DI,word ptr -0x10[BP] 
3664    8E 5D 0C                  MOV         DS,word ptr 0xc[DI] 
3667    8E C1                     MOV         ES,CX 
3669    26 FF 77 02               PUSH        word ptr ES:0x2[BX] 
366D    26 FF 37                  PUSH        word ptr ES:[BX] 
3670    31 C0                     XOR         AX,AX 
3672    50                        PUSH        AX 
3673    50                        PUSH        AX 
3674    8C D1                     MOV         CX,SS 
3676    8D 5E F0                  LEA         BX,-0x10[BP] 
3679    89 F8                     MOV         AX,DI 
367B    8B 56 F2                  MOV         DX,word ptr -0xe[BP] 
367E    FF 5C 10                  CALL        dword ptr 0x10[SI] 
3681    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
3686    C4 37                     LES         SI,dword ptr [BX] 
3688    89 D8                     MOV         AX,BX 
368A    8C DA                     MOV         DX,DS 
368C    26 FF 5C 10               CALL        dword ptr ES:0x10[SI] 
3690    E9 D3 D1                  JMP         L$55 

Routine Size: 173 bytes,    Routine Base: App_TEXT + 35E6

3693                          void far App::ShowDownloadProgressPage( char const far * ):
3693    56                        PUSH        SI 
3694    57                        PUSH        DI 
3695    55                        PUSH        BP 
3696    89 E5                     MOV         BP,SP 
3698    50                        PUSH        AX 
3699    50                        PUSH        AX 
369A    50                        PUSH        AX 
369B    89 D6                     MOV         SI,DX 
369D    89 5E FC                  MOV         word ptr -0x4[BP],BX 
36A0    89 4E FE                  MOV         word ptr -0x2[BP],CX 
36A3    0E                        PUSH        CS 
36A4    E8 00 00                  CALL        void far App::ResetPage() 
36A7    8B 7E FA                  MOV         DI,word ptr -0x6[BP] 
36AA    81 C7 F0 12               ADD         DI,0x12f0 
36AE    BB 43 0F                  MOV         BX,offset L$631 
36B1    B9 00 00                  MOV         CX,App_DATA2 
36B4    89 F8                     MOV         AX,DI 
36B6    89 F2                     MOV         DX,SI 
36B8    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
36BD    BB 58 0F                  MOV         BX,offset L$632 
36C0    B9 00 00                  MOV         CX,App_DATA2 
36C3    89 F8                     MOV         AX,DI 
36C5    89 F2                     MOV         DX,SI 
36C7    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
36CC    BB 6D 0F                  MOV         BX,offset L$633 
36CF    B9 00 00                  MOV         CX,App_DATA2 
36D2    89 F8                     MOV         AX,DI 
36D4    89 F2                     MOV         DX,SI 
36D6    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
36DB    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
36DE    83 C3 42                  ADD         BX,0x0042 
36E1    89 F1                     MOV         CX,SI 
36E3    89 F8                     MOV         AX,DI 
36E5    89 F2                     MOV         DX,SI 
36E7    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
36EC    BB 72 0F                  MOV         BX,offset L$634 
36EF    B9 00 00                  MOV         CX,App_DATA2 
36F2    89 F8                     MOV         AX,DI 
36F4    89 F2                     MOV         DX,SI 
36F6    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
36FB    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
36FE    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
3701    89 F8                     MOV         AX,DI 
3703    89 F2                     MOV         DX,SI 
3705    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
370A    BB 7B 0F                  MOV         BX,offset L$635 
370D    B9 00 00                  MOV         CX,App_DATA2 
3710    89 F8                     MOV         AX,DI 
3712    89 F2                     MOV         DX,SI 
3714    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
3719    BB 80 0F                  MOV         BX,offset L$636 
371C    B9 00 00                  MOV         CX,App_DATA2 
371F    89 F8                     MOV         AX,DI 
3721    89 F2                     MOV         DX,SI 
3723    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
3728    BB 9A 0F                  MOV         BX,offset L$637 
372B    B9 00 00                  MOV         CX,App_DATA2 
372E    89 F8                     MOV         AX,DI 
3730    89 F2                     MOV         DX,SI 
3732    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
3737    BB C0 0F                  MOV         BX,offset L$638 
373A    B9 00 00                  MOV         CX,App_DATA2 
373D    89 F8                     MOV         AX,DI 
373F    89 F2                     MOV         DX,SI 
3741    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
3746    BB C8 0F                  MOV         BX,offset L$639 
3749    E9 2A FC                  JMP         L$420 

Routine Size: 185 bytes,    Routine Base: App_TEXT + 3693

374C                          void far App::ShowDownloadDialogPage():
374C    53                        PUSH        BX 
374D    51                        PUSH        CX 
374E    56                        PUSH        SI 
374F    57                        PUSH        DI 
3750    55                        PUSH        BP 
3751    89 E5                     MOV         BP,SP 
3753    81 EC C2 00               SUB         SP,0x00c2 
3757    50                        PUSH        AX 
3758    52                        PUSH        DX 
3759    81 ED 80 00               SUB         BP,0x0080 
375D    89 C6                     MOV         SI,AX 
375F    81 C6 F0 12               ADD         SI,0x12f0 
3763    BB E0 0F                  MOV         BX,offset L$640 
3766    B9 00 00                  MOV         CX,App_DATA2 
3769    89 F0                     MOV         AX,SI 
376B    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
3770    BB F5 0F                  MOV         BX,offset L$641 
3773    B9 00 00                  MOV         CX,App_DATA2 
3776    89 F0                     MOV         AX,SI 
3778    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
377B    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
3780    BB 21 10                  MOV         BX,offset L$642 
3783    B9 00 00                  MOV         CX,App_DATA2 
3786    89 F0                     MOV         AX,SI 
3788    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
378B    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
3790    8B 7E BC                  MOV         DI,word ptr -0x44[BP] 
3793    81 C7 E0 1F               ADD         DI,0x1fe0 
3797    89 FB                     MOV         BX,DI 
3799    8B 4E BA                  MOV         CX,word ptr -0x46[BP] 
379C    89 F0                     MOV         AX,SI 
379E    89 CA                     MOV         DX,CX 
37A0    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
37A5    BB 26 10                  MOV         BX,offset L$643 
37A8    B9 00 00                  MOV         CX,App_DATA2 
37AB    89 F0                     MOV         AX,SI 
37AD    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
37B0    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
37B5    89 F8                     MOV         AX,DI 
37B7    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
37BA    0E                        PUSH        CS 
37BB    E8 00 00                  CALL        char const far * far LoadTask::GetContentType() 
37BE    89 C3                     MOV         BX,AX 
37C0    89 D1                     MOV         CX,DX 
37C2    89 F0                     MOV         AX,SI 
37C4    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
37C7    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
37CC    8E 5E BA                  MOV         DS,word ptr -0x46[BP] 
37CF    8B 7E BC                  MOV         DI,word ptr -0x44[BP] 
37D2    8B BD E2 21               MOV         DI,word ptr 0x21e2[DI] 
37D6    8B 5E BC                  MOV         BX,word ptr -0x44[BP] 
37D9    8E 9F E4 21               MOV         DS,word ptr 0x21e4[BX] 
37DD    8B 85 96 08               MOV         AX,word ptr 0x896[DI] 
37E1    89 46 7E                  MOV         word ptr 0x7e[BP],AX 
37E4    8B BD 98 08               MOV         DI,word ptr 0x898[DI] 
37E8    09 F8                     OR          AX,DI 
37EA    74 52                     JE          L$438 
37EC    BB 3C 10                  MOV         BX,offset L$644 
37EF    B9 00 00                  MOV         CX,App_DATA2 
37F2    89 F0                     MOV         AX,SI 
37F4    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
37F7    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
37FC    85 FF                     TEST        DI,DI 
37FE    7C 09                     JL          L$435 
3800    75 14                     JNE         L$436 
3802    81 7E 7E E8 03            CMP         word ptr 0x7e[BP],0x03e8 
3807    73 0D                     JAE         L$436 
3809                          L$435:
3809    57                        PUSH        DI 
380A    FF 76 7E                  PUSH        word ptr 0x7e[BP] 
380D    B8 00 00                  MOV         AX,App_DATA2 
3810    50                        PUSH        AX 
3811    B8 47 10                  MOV         AX,offset L$645 
3814    EB 43                     JMP         L$440 
3816                          L$436:
3816    83 FF 0F                  CMP         DI,0x000f 
3819    7C 09                     JL          L$437 
381B    75 23                     JNE         L$439 
381D    81 7E 7E 40 42            CMP         word ptr 0x7e[BP],0x4240 
3822    73 1C                     JAE         L$439 
3824                          L$437:
3824    8B 46 7E                  MOV         AX,word ptr 0x7e[BP] 
3827    89 FA                     MOV         DX,DI 
3829    BB E8 03                  MOV         BX,0x03e8 
382C    31 C9                     XOR         CX,CX 
382E    9A 00 00 00 00            CALL        __I4D 
3833    52                        PUSH        DX 
3834    50                        PUSH        AX 
3835    B8 00 00                  MOV         AX,App_DATA2 
3838    50                        PUSH        AX 
3839    B8 50 10                  MOV         AX,offset L$646 
383C    EB 1B                     JMP         L$440 
383E                          L$438:
383E    EB 3E                     JMP         L$441 
3840                          L$439:
3840    8B 46 7E                  MOV         AX,word ptr 0x7e[BP] 
3843    89 FA                     MOV         DX,DI 
3845    BB 40 42                  MOV         BX,0x4240 
3848    B9 0F 00                  MOV         CX,0x000f 
384B    9A 00 00 00 00            CALL        __I4D 
3850    52                        PUSH        DX 
3851    50                        PUSH        AX 
3852    B8 00 00                  MOV         AX,App_DATA2 
3855    50                        PUSH        AX 
3856    B8 56 10                  MOV         AX,offset L$647 
3859                          L$440:
3859    50                        PUSH        AX 
385A    B8 20 00                  MOV         AX,0x0020 
385D    50                        PUSH        AX 
385E    8D 56 4E                  LEA         DX,0x4e[BP] 
3861    16                        PUSH        SS 
3862    52                        PUSH        DX 
3863    9A 00 00 00 00            CALL        snprintf_ 
3868    83 C4 0E                  ADD         SP,0x000e 
386B    8B 46 BC                  MOV         AX,word ptr -0x44[BP] 
386E    05 F0 12                  ADD         AX,0x12f0 
3871    8C D1                     MOV         CX,SS 
3873    8D 5E 4E                  LEA         BX,0x4e[BP] 
3876    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
3879    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
387E                          L$441:
387E    8B 4E BA                  MOV         CX,word ptr -0x46[BP] 
3881    8B 46 BC                  MOV         AX,word ptr -0x44[BP] 
3884    05 E0 1F                  ADD         AX,0x1fe0 
3887                          L$442:
3887    89 46 7C                  MOV         word ptr 0x7c[BP],AX 
388A    BB 2F 00                  MOV         BX,0x002f 
388D    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
3890    89 CA                     MOV         DX,CX 
3892    9A 00 00 00 00            CALL        strchr_ 
3897    85 D2                     TEST        DX,DX 
3899    75 04                     JNE         L$443 
389B    85 C0                     TEST        AX,AX 
389D    74 05                     JE          L$444 
389F                          L$443:
389F    89 D1                     MOV         CX,DX 
38A1    40                        INC         AX 
38A2    EB E3                     JMP         L$442 
38A4                          L$444:
38A4    31 F6                     XOR         SI,SI 
38A6    31 D2                     XOR         DX,DX 
38A8    8E D9                     MOV         DS,CX 
38AA    EB 0C                     JMP         L$446 
38AC                          L$445:
38AC    89 D7                     MOV         DI,DX 
38AE    88 43 6E                  MOV         byte ptr 0x6e[BP+DI],AL 
38B1    46                        INC         SI 
38B2    42                        INC         DX 
38B3    83 FA 08                  CMP         DX,0x0008 
38B6    7D 0F                     JGE         L$447 
38B8                          L$446:
38B8    8B 7E 7C                  MOV         DI,word ptr 0x7c[BP] 
38BB    01 D7                     ADD         DI,DX 
38BD    8A 05                     MOV         AL,byte ptr [DI] 
38BF    84 C0                     TEST        AL,AL 
38C1    74 04                     JE          L$447 
38C3    3C 2E                     CMP         AL,0x2e 
38C5    75 E5                     JNE         L$445 
38C7                          L$447:
38C7    BB 2E 00                  MOV         BX,0x002e 
38CA    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
38CD    89 CA                     MOV         DX,CX 
38CF    9A 00 00 00 00            CALL        strchr_ 
38D4    89 C3                     MOV         BX,AX 
38D6    8E C2                     MOV         ES,DX 
38D8    85 D2                     TEST        DX,DX 
38DA    75 04                     JNE         L$448 
38DC    85 C0                     TEST        AX,AX 
38DE    74 14                     JE          L$450 
38E0                          L$448:
38E0    31 C0                     XOR         AX,AX 
38E2    06                        PUSH        ES 
38E3    1F                        POP         DS 
38E4                          L$449:
38E4    89 DF                     MOV         DI,BX 
38E6    01 C7                     ADD         DI,AX 
38E8    8A 15                     MOV         DL,byte ptr [DI] 
38EA    88 52 6E                  MOV         byte ptr 0x6e[BP+SI],DL 
38ED    46                        INC         SI 
38EE    40                        INC         AX 
38EF    3D 04 00                  CMP         AX,0x0004 
38F2    7C F0                     JL          L$449 
38F4                          L$450:
38F4    C6 42 6E 00               MOV         byte ptr 0x6e[BP+SI],0x00 
38F8    8B 76 BC                  MOV         SI,word ptr -0x44[BP] 
38FB    81 C6 F0 12               ADD         SI,0x12f0 
38FF    BB 5C 10                  MOV         BX,offset L$648 
3902    B9 00 00                  MOV         CX,App_DATA2 
3905    89 F0                     MOV         AX,SI 
3907    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
390A    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
390F    BB 65 10                  MOV         BX,offset L$649 
3912    B9 00 00                  MOV         CX,App_DATA2 
3915    89 F0                     MOV         AX,SI 
3917    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
391A    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
391F    BB 81 10                  MOV         BX,offset L$650 
3922    B9 00 00                  MOV         CX,App_DATA2 
3925    89 F0                     MOV         AX,SI 
3927    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
392A    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
392F    BB 90 00                  MOV         BX,0x0090 
3932    8C D2                     MOV         DX,SS 
3934    8D 46 BE                  LEA         AX,-0x42[BP] 
3937    9A 00 00 00 00            CALL        getcwd_ 
393C    85 D2                     TEST        DX,DX 
393E    75 2C                     JNE         L$451 
3940    85 C0                     TEST        AX,AX 
3942    75 28                     JNE         L$451 
3944    BB B4 10                  MOV         BX,offset L$651 
3947    B9 00 00                  MOV         CX,App_DATA2 
394A    89 F0                     MOV         AX,SI 
394C    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
394F    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
3954    9A 00 00 00 00            CALL        __get_errno_ptr_ 
3959    89 C7                     MOV         DI,AX 
395B    8E DA                     MOV         DS,DX 
395D    8B 05                     MOV         AX,word ptr [DI] 
395F    9A 00 00 00 00            CALL        strerror_ 
3964    89 C3                     MOV         BX,AX 
3966    89 D1                     MOV         CX,DX 
3968    89 F0                     MOV         AX,SI 
396A    EB 3C                     JMP         L$453 
396C                          L$451:
396C    8C D1                     MOV         CX,SS 
396E    8D 5E BE                  LEA         BX,-0x42[BP] 
3971    89 F0                     MOV         AX,SI 
3973    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
3976    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
397B    8C D2                     MOV         DX,SS 
397D    8D 46 BE                  LEA         AX,-0x42[BP] 
3980    9A 00 00 00 00            CALL        strlen_ 
3985    89 C7                     MOV         DI,AX 
3987    80 7B BD 5C               CMP         byte ptr -0x43[BP+DI],0x5c 
398B    74 10                     JE          L$452 
398D    BB CD 10                  MOV         BX,offset L$652 
3990    B9 00 00                  MOV         CX,App_DATA2 
3993    89 F0                     MOV         AX,SI 
3995    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
3998    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
399D                          L$452:
399D    8B 46 BC                  MOV         AX,word ptr -0x44[BP] 
39A0    05 F0 12                  ADD         AX,0x12f0 
39A3    8C D1                     MOV         CX,SS 
39A5    8D 5E 6E                  LEA         BX,0x6e[BP] 
39A8                          L$453:
39A8    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
39AB    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
39B0    8B 76 BC                  MOV         SI,word ptr -0x44[BP] 
39B3    81 C6 F0 12               ADD         SI,0x12f0 
39B7    BB CF 10                  MOV         BX,offset L$653 
39BA    B9 00 00                  MOV         CX,App_DATA2 
39BD    89 F0                     MOV         AX,SI 
39BF    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
39C2    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
39C7    BB D7 10                  MOV         BX,offset L$654 
39CA    B9 00 00                  MOV         CX,App_DATA2 
39CD    89 F0                     MOV         AX,SI 
39CF    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
39D2    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
39D7    BB DC 10                  MOV         BX,offset L$655 
39DA    B9 00 00                  MOV         CX,App_DATA2 
39DD    89 F0                     MOV         AX,SI 
39DF    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
39E2    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
39E7    BB 04 11                  MOV         BX,offset L$656 
39EA    B9 00 00                  MOV         CX,App_DATA2 
39ED    89 F0                     MOV         AX,SI 
39EF    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
39F2    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
39F7    BB 0C 11                  MOV         BX,offset L$657 
39FA    B9 00 00                  MOV         CX,App_DATA2 
39FD    89 F0                     MOV         AX,SI 
39FF    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
3A02    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
3A07    89 F0                     MOV         AX,SI 
3A09    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
3A0C    9A 00 00 00 00            CALL        void far HTMLParser::Finish() 
3A11    8D A6 80 00               LEA         SP,0x80[BP] 
3A15    E9 50 CE                  JMP         L$56 

Routine Size: 716 bytes,    Routine Base: App_TEXT + 374C

3A18                          void far App::ShowRequestedDownloadDialogPage():
3A18    53                        PUSH        BX 
3A19    51                        PUSH        CX 
3A1A    56                        PUSH        SI 
3A1B    57                        PUSH        DI 
3A1C    55                        PUSH        BP 
3A1D    89 E5                     MOV         BP,SP 
3A1F    83 EC 06                  SUB         SP,0x0006 
3A22    89 C6                     MOV         SI,AX 
3A24    89 56 FE                  MOV         word ptr -0x2[BP],DX 
3A27    0E                        PUSH        CS 
3A28    E8 00 00                  CALL        void far App::ResetPage() 
3A2B    8D BC E0 1F               LEA         DI,0x1fe0[SI] 
3A2F    89 F8                     MOV         AX,DI 
3A31    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
3A34    0E                        PUSH        CS 
3A35    E8 00 00                  CALL        char const far * far LoadTask::GetURL() 
3A38    89 F3                     MOV         BX,SI 
3A3A    83 C3 42                  ADD         BX,0x0042 
3A3D    89 5E FA                  MOV         word ptr -0x6[BP],BX 
3A40    89 C3                     MOV         BX,AX 
3A42    89 D1                     MOV         CX,DX 
3A44    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
3A47    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
3A4A    9A 00 00 00 00            CALL        strcpy_ 
3A4F    89 F0                     MOV         AX,SI 
3A51    05 22 1D                  ADD         AX,0x1d22 
3A54    89 46 FC                  MOV         word ptr -0x4[BP],AX 
3A57    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
3A5A    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
3A5D    89 CA                     MOV         DX,CX 
3A5F    9A 00 00 00 00            CALL        void far AppInterface::UpdateAddressBar( URL const far & ) 
3A64    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
3A67    C7 84 14 24 00 00         MOV         word ptr 0x2414[SI],0x0000 
3A6D    C7 84 16 24 00 00         MOV         word ptr 0x2416[SI],0x0000 
3A73    31 C0                     XOR         AX,AX 
3A75    50                        PUSH        AX 
3A76    BB 24 11                  MOV         BX,offset L$658 
3A79    B9 00 00                  MOV         CX,App_DATA2 
3A7C    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
3A7F    8C DA                     MOV         DX,DS 
3A81    9A 00 00 00 00            CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
3A86    89 F0                     MOV         AX,SI 
3A88    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
3A8B    0E                        PUSH        CS 
3A8C    E8 00 00                  CALL        void far App::ShowDownloadDialogPage() 
3A8F    89 F8                     MOV         AX,DI 
3A91    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
3A94    0E                        PUSH        CS 
3A95    E8 00 00                  CALL        void far LoadTask::Stop() 
3A98    E9 CB CD                  JMP         L$55 

Routine Size: 131 bytes,    Routine Base: App_TEXT + 3A18

3A9B                          void far App::BeginFileDownload( char const far * ):
3A9B    56                        PUSH        SI 
3A9C    57                        PUSH        DI 
3A9D    55                        PUSH        BP 
3A9E    89 E5                     MOV         BP,SP 
3AA0    83 EC 08                  SUB         SP,0x0008 
3AA3    89 C6                     MOV         SI,AX 
3AA5    89 56 FE                  MOV         word ptr -0x2[BP],DX 
3AA8    89 DF                     MOV         DI,BX 
3AAA    89 4E F8                  MOV         word ptr -0x8[BP],CX 
3AAD    BB 39 11                  MOV         BX,offset L$659 
3AB0    B9 00 00                  MOV         CX,App_DATA2 
3AB3    89 F8                     MOV         AX,DI 
3AB5    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
3AB8    9A 00 00 00 00            CALL        fopen_ 
3ABD    89 46 FA                  MOV         word ptr -0x6[BP],AX 
3AC0    89 56 FC                  MOV         word ptr -0x4[BP],DX 
3AC3    85 D2                     TEST        DX,DX 
3AC5    75 07                     JNE         L$455 
3AC7    85 C0                     TEST        AX,AX 
3AC9    75 03                     JNE         L$455 
3ACB                          L$454:
3ACB    E9 BD F8                  JMP         L$421 
3ACE                          L$455:
3ACE    89 FB                     MOV         BX,DI 
3AD0    8B 4E F8                  MOV         CX,word ptr -0x8[BP] 
3AD3    89 F0                     MOV         AX,SI 
3AD5    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
3AD8    0E                        PUSH        CS 
3AD9    E8 00 00                  CALL        void far App::ShowDownloadProgressPage( char const far * ) 
3ADC    31 C0                     XOR         AX,AX 
3ADE    50                        PUSH        AX 
3ADF    50                        PUSH        AX 
3AE0    50                        PUSH        AX 
3AE1    8D 84 E0 1F               LEA         AX,0x1fe0[SI] 
3AE5    FF 76 FE                  PUSH        word ptr -0x2[BP] 
3AE8    50                        PUSH        AX 
3AE9    31 DB                     XOR         BX,BX 
3AEB    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
3AEE    0E                        PUSH        CS 
3AEF    E8 00 00                  CALL        void far LoadTask::Load( HTTPRequest::RequestType, char const far *, HTTPOptions far *, int ) 
3AF2    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
3AF5    C6 84 10 24 01            MOV         byte ptr 0x2410[SI],0x01 
3AFA    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
3AFD    89 84 EA 21               MOV         word ptr 0x21ea[SI],AX 
3B01    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
3B04    89 84 EC 21               MOV         word ptr 0x21ec[SI],AX 
3B08    BB 01 00                  MOV         BX,0x0001 
3B0B    89 F0                     MOV         AX,SI 
3B0D    8C DA                     MOV         DX,DS 
3B0F    0E                        PUSH        CS 
3B10    E8 00 00                  CALL        void far App::SetBulkTransferActive( bool ) 
3B13    31 C0                     XOR         AX,AX 
3B15    50                        PUSH        AX 
3B16    8D 84 22 1D               LEA         AX,0x1d22[SI] 
3B1A    BB 3C 11                  MOV         BX,offset L$660 
3B1D    B9 00 00                  MOV         CX,App_DATA2 
3B20    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
3B23    9A 00 00 00 00            CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
3B28    EB A1                     JMP         L$454 

Routine Size: 143 bytes,    Routine Base: App_TEXT + 3A9B

3B2A                          void far App::CancelFileDownload():
3B2A    53                        PUSH        BX 
3B2B    51                        PUSH        CX 
3B2C    56                        PUSH        SI 
3B2D    89 C3                     MOV         BX,AX 
3B2F    89 D6                     MOV         SI,DX 
3B31    8E DA                     MOV         DS,DX 
3B33    8B 87 EA 21               MOV         AX,word ptr 0x21ea[BX] 
3B37    8B 97 EC 21               MOV         DX,word ptr 0x21ec[BX] 
3B3B    85 D2                     TEST        DX,DX 
3B3D    75 07                     JNE         L$457 
3B3F    85 C0                     TEST        AX,AX 
3B41    75 03                     JNE         L$457 
3B43                          L$456:
3B43    E9 24 CD                  JMP         L$58 
3B46                          L$457:
3B46    89 D8                     MOV         AX,BX 
3B48    89 F2                     MOV         DX,SI 
3B4A    0E                        PUSH        CS 
3B4B    E8 00 00                  CALL        void far App::StopLoad() 
3B4E    31 C0                     XOR         AX,AX 
3B50    50                        PUSH        AX 
3B51    8D 87 22 1D               LEA         AX,0x1d22[BX] 
3B55    BB 54 11                  MOV         BX,offset L$661 
3B58    B9 00 00                  MOV         CX,App_DATA2 
3B5B    89 F2                     MOV         DX,SI 
3B5D    9A 00 00 00 00            CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
3B62    EB DF                     JMP         L$456 

Routine Size: 58 bytes,    Routine Base: App_TEXT + 3B2A

No disassembly errors

List of external references

SYMBOL
-------
__get_errno_ptr_	3955 
__I4D			003B 0053 0134 0147 0231 0252 0266 0274 1311 2A1D 2ECB 2EEB 382F 384C 
__I4M			013E 0227 1307 2A13 2EC1 2EE1 
App far * far App::app	05CB 05D0 060D 076E 0773 0871 0878 1FE8 1FED 2021 2026 2088 208D 
AppConfig far App::config
			0604 0640 0904 090A 0910 0916 091B 091F 0924 0939 094C 0966 096B 0971 097E 0987 0990 0A03 0A08 0A0E 0A1B 0A24 0A2F 0A38 0A3F 0A4A 0A55 0A5E 0A76 0AD4 0AF4 0B12 0B2F 0B4C 0B69 0BC5 0BF8 0C16 0C34 0C67 0C9A 0CFE 0D03 0D66 0D96 0DFE 0E4D 1237 12DE 135E 1363 136D 1379 18ED 198E 1A8C 1F71 207E 20D4 29FE 2B1E 2B2B 2B30 2B57 2C2A 2D6E 2DA7 2E48 2EF2 2EF7 2F98 3203 3604 3619 3623 
bool far App::LogZeroReadNetStats( char const far *, LoadTask far &, long unsigned far &, bool )
			2D5A 
bool far AppInterface::FocusNode( Node far * )
			0F80 
bool far HTMLParser::SetContentType( char const far * )
			11D7 
bool far HTTPRequest::IsReceiving() const
			02FA 
bool far HTTPRequest::IsSending() const
			02E2 
bool far IsCommandLineArg( char const far *, char const far * )
			0ACB 0AEB 0B09 0B26 0B43 0B60 0B7D 0B92 0BA7 0BBC 0BDA 0BEF 0C0D 0C2B 0C49 0C5E 0C7C 0C91 0D75 0DC8 0DDD 0DF2 
bool far LoadTask::HasContent()
			1056 1752 22F2 2CE5 316E 3296 32B2 
bool far LoadTask::IsBusy()
			0651 065F 15A5 16A6 1779 1952 2DF3 2E01 3162 32A2 32BE 
bool far LoadTask::IsDownloadComplete()
			1452 147D 14D1 18CB 2CF2 3156 
bool far LoadTask::NeedsNetworkIdle()
			22E6 2DC8 2DD6 
char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[]
			1F0E 
char const far * far frogFindURL
			33F1 33F6 
char const far * far HTTPRequest::GetStatusString()
			1629 20FE 2C59 305F 
char const far * far LoadTask::GetContentType()
			11C7 37BC 
char const far * far LoadTask::GetURL()
			1174 1669 2928 302E 330B 33BE 340D 3A36 
char const far * far NetworkStatsTaskName( LoadTask far * )
			1F9A 213E 
clock_			0665 09D5 1261 12CD 13EB 1516 1799 185A 190D 19B0 1AB4 1F8E 2132 29AA 2ABA 2BFC 2E56 30AF 3211 
far AppInterface::AppInterface( App far & )
			06C0 
far HTMLParser::HTMLParser( Page far & )
			06B0 
far Page::Page( App far & )
			068F 
far PageRenderer::PageRenderer( App far & )
			06A0 
fclose_			04EB 0560 21F6 2223 2259 23EF 2A5E 
feof_			234E 23BC 
fopen_			04A2 04C0 0508 0524 1CBF 1D3D 20A8 3AB9 
fprintf_		04DF 0554 
fread_			23DC 
fwrite_			1341 13AC 
getcwd_			3938 
ImageDecoder far * far ImageDecoder::Get()
			1891 
InputDriver far * far Platform::input
			0FF9 13DE 13FE 184D 186D 364F 3684 
int unsigned far HTTPRequest::ReadData( char far *, int unsigned )
			2439 
int unsigned far LoadTask::GetContent( char far *, int unsigned )
			129D 17C8 
LinearAllocator far MemoryManager::pageAllocator
			0E0E 1A98 1AE3 
long far CalculateTransferSpeedKbps( long, long unsigned )
			019C 0289 
long far GetNetworkStatusTaskBytes( LoadTask far & )
			0367 037B 1A3B 
long far LoadTask::GetBytesDownloaded()
			009F 0199 0344 1908 2124 29A1 2AEB 2B68 2C77 2CA0 2E87 30A6 
long far LoadTask::GetContentSize()
			0091 2119 317A 
long unsigned far ParseByteSize( char const far * )
			0CFA 0D5E 0D8E 
MemBlockAllocator far MemoryManager::pageBlockAllocator
			0E32 
memmove_		1F68 2893 
memset_			0851 28D9 
NetworkDriver far * far Platform::network
			0619 061E 15EA 1FBC 228C 2B7D 2B81 2B9D 2BA2 2BB9 2BBE 2D1D 2D22 2D7B 2D80 2DB2 2DB6 2E28 
Node far * far Page::ProcessNextLoadTask( Node far *, LoadTask far & )
			1A7B 
NodeHandler far * far Node::nodeHandlers[]
			17F0 1A0E 35C3 
snprintf_		0067 00E7 0109 01BD 01D9 02AC 3864 
strchr_			3893 38D0 
strcmp_			30D3 
strcpy_			1187 1676 1C5B 1D67 1DBD 1DD0 1E14 1EA6 1ECF 28B5 331F 33D2 33FE 3A4B 
strerror_		3960 
stricmp_		0483 25B9 25D2 25EA 25FD 2617 262A 
strlen_			1F57 2599 281C 2835 285D 3507 3981 
strncpy_		31C3 3421 
strstr_			0CAF 0CCE 0D13 0D32 1C6C 1C95 1CE1 1D17 1E01 1E27 1E3D 1EB7 1EDF 
strtoul_		0416 
StylePool far & far StylePool::Get()
			0898 0E89 
vfprintf_		0545 
void far App::AddPageHistoryEntry( char const far * )
			27F2 2934 
void far App::FinishFileDownload()
			145F 148A 16B3 
void far App::HandleEmptyRead( char const far *, LoadTask far &, long unsigned far &, bool )
			14B1 1843 
void far App::LogLoadTaskNetStats( char const far *, LoadTask far &, bool )
			1033 104D 
void far App::MaybeLogBulkTransferStats( bool )
			157B 2B53 
void far App::MaybeLogLoopNetStats( bool )
			1BE3 
void far App::OpenURL( HTTPRequest::RequestType, char const far *, HTTPOptions far * )
			0F55 
void far App::PumpBulkTransfer()
			1383 
void far App::RequestNewPage( HTTPRequest::RequestType, char const far *, HTTPOptions far * )
			27E4 2917 34E8 3547 3567 
void far App::ResetPage()
			1166 32F2 33A1 36A5 3A29 
void far App::SetBulkTransferActive( bool )
			1747 2944 2A44 3B11 
void far App::ShowDownloadDialogPage()
			11EF 3A8D 
void far App::ShowDownloadProgressPage( char const far * )
			3ADA 
void far App::ShowErrorPage( char const far * )
			1153 11FF 160C 
void far App::ShowNoHTTPSPage()
			1642 
void far App::ShowRequestedDownloadDialogPage()
			1142 165A 
void far App::StopLoad()2749 32EA 33EC 3B4C 
void far App::UpdateIdleNetwork()
			1BD8 
void far AppInterface::ClearStatusMessage( StatusBarNode::StatusType )
			1B12 
void far AppInterface::Init()
			0EBC 
void far AppInterface::Reset()
			08CE 
void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType )
			1111 11BB 155C 18B9 18E7 1AFE 27B8 2904 2A7D 3A82 3B24 3B5E 
void far AppInterface::Update()
			1BCD 
void far AppInterface::UpdateAddressBar( URL const far & )
			1196 1688 332F 33E2 3A60 
void far AppInterface::UpdateStatusBarNetwork()
			1BEB 
void far FormatByteCount( char far *, int, long )
			00AC 00C7 0204 
void far FormatDownloadProgress( char far *, int, LoadTask far &, long unsigned, long unsigned )
			152F 
void far FormatDownloadResult( char far *, int, long, long unsigned )
			29FA 
void far FormatLoadProgress( char far *, int, char const far *, LoadTask far & )
			0175 154A 1939 
void far HTMLParser::Finish()
			16DF 3387 34A5 3A0D 
void far HTMLParser::Parse( char far *, int unsigned )
			13C1 
void far HTMLParser::Reset()
			08B6 
void far HTMLParser::Write( char const far * )
			3342 3351 3360 336F 337E 3434 3443 3452 3461 3470 347E 348D 349C 36B9 36C8 36D7 36E8 36F7 3706 3715 3724 3733 3742 376C 377C 378C 37A1 37B1 37C8 37F8 387A 390B 391B 392B 3950 3977 3999 39AC 39C3 39D3 39E3 39F3 3A03 
void far HTTPRequest::Open( HTTPRequest::RequestType, char far *, HTTPOptions far * )
			2078 
void far HTTPRequest::RefreshReceiveWindow()
			2573 
void far HTTPRequest::SetRejectHTTPSRedirects( bool )
			2015 
void far HTTPRequest::SetResponseTimeoutSeconds( int )
			2051 
void far HTTPRequest::Stop()
			2285 
void far ImageDecoder::Allocate()
			0E64 
void far Layout::Update()
			1B61 
void far LoadTask::Load( HTTPRequest::RequestType, char const far *, HTTPOptions far *, int )
			277B 3AF0 
void far LoadTask::RefreshReceiveWindow()
			2D6A 
void far LoadTask::Stop()
			1822 1A4F 1C2B 24BD 2966 2970 2A6B 3A96 
void far MemBlockAllocator::Init()
			0E37 
void far MemoryDebugLog( char const far *, ... )
			0A6C 0E1A 0E2A 0E44 0E5C 0E71 0E81 0E9B 0EAB 0EC9 0ED9 0EF3 0F03 0F1F 0F3B 0F69 0F8D 0FA1 0FC4 0FDF 0FEF 1014 10AB 10C5 10E5 1218 122E 1423 15BB 16D0 16F2 1708 171E 178A 1972 1B25 1B3B 1B51 1B74 1B84 1BA9 1BB9 1C01 
void far MemoryDebugLogSetEnabled( bool )
			0946 
void far NetworkStatsLog( char const far *, ... )
			0674 099E 1324 191C 19BF 1AC3 1FA7 214B 2A36 2B43 2B75 2C90 2CB9 2F38 31A2 32CE 
void far NetworkStatsReset()
			095A 
void far NetworkStatsVLog( char const far *, char far * far * )
			0587 05B5 
void far Page::Reset()	08AB 0EE6 
void far Page::SetTitle( char const far * )
			32FF 33AE 
void far PageRenderer::Init()
			0F12 
void far PageRenderer::RefreshAll()
			08D7 
void far PageRenderer::Reset()
			08C3 
void far PageRenderer::Update()
			1B96 
void far Platform::Update()
			0FCC 
void far PumpNetwork()	063C 1281 13D9 1848 1B59 1B8C 1BC1 
void far StylePool::Init()
			0E8E 
void far UpdateNetworkStatusTaskActivity( LoadTask far &, bool far &, bool far & )
			039E 03B3 

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 BYTE USE16 00000000 bytes

Segment: _DATA PARA USE16 00000004 bytes
0000                          char const far * far frogFindURL:
0000    67 11 00 00                                     DD	L$662

Segment: _BSS PARA USE16 0000000C bytes
0000                          App far * far App::app:
0004                          AppConfig far App::config:

BSS Size: 12 bytes

Segment: App_DATA1 PARA USE16 00000000 bytes

Segment: App_DATA2 BYTE USE16 00001187 bytes
0000                          L$458:
0000    25 6C 64 20 42 00                               %ld B.
0006                          L$459:
0006    25 6C 64 20 4B 42 00                            %ld KB.
000D                          L$460:
000D    25 6C 64 20 4D 42 00                            %ld MB.
0014                          L$461:
0014    25 73 20 25 73 2F 25 73 00                      %s %s/%s.
001D                          L$462:
001D    25 73 20 25 73 00                               %s %s.
0023                          L$463:
0023    44 6F 77 6E 6C 6F 61 64 69 6E 67 00             Downloading.
002F                          L$464:
002F    25 73 20 5B 25 6C 64 20 4B 42 2F 73 5D 00       %s [%ld KB/s].
003D                          L$465:
003D    25 73 00                                        %s.
0040                          L$466:
0040    44 6F 77 6E 6C 6F 61 64 20 63 6F 6D 70 6C 65 74 Download complet
0050    65 3A 20 25 73 20 69 6E 20 25 6C 64 2E 25 6C 64 e: %s in %ld.%ld
0060    20 73 65 63 20 28 25 6C 64 20 4B 42 2F 73 29 00  sec (%ld KB/s).
0070                          L$467:
0070    77 00                                           w.
0072                          L$468:
0072    4E 45 54 53 54 41 54 2E 54 58 54 00             NETSTAT.TXT.
007E                          L$469:
007E    77 00                                           w.
0080                          L$470:
0080    43 3A 5C 4E 45 54 53 54 41 54 2E 54 58 54 00    C:\NETSTAT.TXT.
008F                          L$471:
008F    4E 45 54 53 54 41 54 20 65 6E 61 62 6C 65 64 0A NETSTAT enabled.
009F    00                                              .
00A0                          L$472:
00A0    61 00                                           a.
00A2                          L$473:
00A2    4E 45 54 53 54 41 54 2E 54 58 54 00             NETSTAT.TXT.
00AE                          L$474:
00AE    61 00                                           a.
00B0                          L$475:
00B0    43 3A 5C 4E 45 54 53 54 41 54 2E 54 58 54 00    C:\NETSTAT.TXT.
00BF                          L$476:
00BF    0A 00                                           ..
00C1                          L$477:
00C1    70 61 67 65 00                                  page.
00C6                          L$478:
00C6    63 6F 6E 74 65 6E 74 00                         content.
00CE                          L$479:
00CE    74 61 73 6B 00                                  task.
00D3                          L$480:
00D3    6D 61 6E 75 61 6C 2D 70 75 6D 70 20 74 69 63 6B manual-pump tick
00E3    73 3D 25 6C 64 20 70 61 67 65 42 75 73 79 3D 25 s=%ld pageBusy=%
00F3    64 20 63 6F 6E 74 65 6E 74 42 75 73 79 3D 25 64 d contentBusy=%d
0103    00                                              .
0104                          L$481:
0104    6E 65 74 73 74 61 74 73 00                      netstats.
010D                          L$482:
010D    6E 65 74 73 74 61 74 00                         netstat.
0115                          L$483:
0115    64 6F 77 6E 6C 6F 61 64 73 74 61 74 73 00       downloadstats.
0123                          L$484:
0123    6E 6F 69 6D 61 67 65 73 00                      noimages.
012C                          L$485:
012C    64 75 6D 70 70 61 67 65 00                      dumppage.
0135                          L$486:
0135    69 6E 76 65 72 74 00                            invert.
013C                          L$487:
013C    75 73 65 73 77 61 70 00                         useswap.
0144                          L$488:
0144    6E 6F 65 6D 73 00                               noems.
014A                          L$489:
014A    6E 6F 78 6D 73 00                               noxms.
0150                          L$490:
0150    64 65 62 75 67 00                               debug.
0156                          L$491:
0156    64 65 62 75 67 6D 65 6D 00                      debugmem.
015F                          L$492:
015F    6D 65 6D 6C 6F 67 00                            memlog.
0166                          L$493:
0166    62 6F 6F 74 6C 6F 67 00                         bootlog.
016E                          L$494:
016E    74 72 61 6E 73 6C 69 74 00                      translit.
0177                          L$495:
0177    74 72 61 6E 73 6C 69 74 65 72 61 74 65 00       transliterate.
0185                          L$496:
0185    6E 65 74 6C 65 67 61 63 79 00                   netlegacy.
018F                          L$497:
018F    70 61 67 65 64 72 61 69 6E 00                   pagedrain.
0199                          L$498:
0199    6A 70 65 67 66 61 73 74 00                      jpegfast.
01A2                          L$499:
01A2    6A 70 67 66 61 73 74 00                         jpgfast.
01AA                          L$500:
01AA    6A 70 65 67 62 65 73 74 00                      jpegbest.
01B3                          L$501:
01B3    6A 70 67 62 65 73 74 00                         jpgbest.
01BB                          L$502:
01BB    2D 62 75 6C 6B 70 75 6D 70 3D 00                -bulkpump=.
01C6                          L$503:
01C6    2F 62 75 6C 6B 70 75 6D 70 3D 00                /bulkpump=.
01D1                          L$504:
01D1    2D 6C 69 6E 61 6C 6C 6F 63 3D 00                -linalloc=.
01DC                          L$505:
01DC    2F 6C 69 6E 61 6C 6C 6F 63 3D 00                /linalloc=.
01E7                          L$506:
01E7    6C 69 6E 61 6C 6C 6F 63 00                      linalloc.
01F0                          L$507:
01F0    63 6F 6E 66 69 67 20 6E 65 74 6C 65 67 61 63 79 config netlegacy
0200    3D 25 64 20 70 61 67 65 64 72 61 69 6E 3D 25 64 =%d pagedrain=%d
0210    20 6A 70 65 67 3D 25 64 20 6A 70 65 67 66 61 73  jpeg=%d jpegfas
0220    74 3D 25 64 20 62 75 6C 6B 70 75 6D 70 3D 25 6C t=%d bulkpump=%l
0230    75 20 63 6C 6F 63 6B 73 50 65 72 53 65 63 3D 25 u clocksPerSec=%
0240    6C 64 00                                        ld.
0243                          L$508:
0243    42 4F 4F 54 20 61 70 70 20 63 6F 6E 66 69 67 20 BOOT app config 
0253    70 61 72 73 65 64 20 69 6D 61 67 65 73 3D 25 64 parsed images=%d
0263    20 65 6D 73 3D 25 64 20 78 6D 73 3D 25 64 20 73  ems=%d xms=%d s
0273    77 61 70 3D 25 64 20 6E 65 74 6C 65 67 61 63 79 wap=%d netlegacy
0283    3D 25 64 20 70 61 67 65 64 72 61 69 6E 3D 25 64 =%d pagedrain=%d
0293    20 6E 65 74 73 74 61 74 73 3D 25 64 20 6A 70 65  netstats=%d jpe
02A3    67 3D 25 64 20 6A 70 65 67 66 61 73 74 3D 25 64 g=%d jpegfast=%d
02B3    20 62 75 6C 6B 70 75 6D 70 3D 25 6C 75 00        bulkpump=%lu.
02C1                          L$509:
02C1    4C 49 4E 41 4C 4C 4F 43 20 63 6F 6E 66 69 67 20 LINALLOC config 
02D1    63 68 75 6E 6B 3D 25 75 00                      chunk=%u.
02DA                          L$510:
02DA    42 4F 4F 54 20 6D 65 6D 62 6C 6F 63 6B 20 69 6E BOOT memblock in
02EA    69 74 20 62 65 67 69 6E 00                      it begin.
02F3                          L$511:
02F3    42 4F 4F 54 20 6D 65 6D 62 6C 6F 63 6B 20 69 6E BOOT memblock in
0303    69 74 20 64 6F 6E 65 00                         it done.
030B                          L$512:
030B    42 4F 4F 54 20 69 6D 61 67 65 20 64 65 63 6F 64 BOOT image decod
031B    65 72 20 61 6C 6C 6F 63 61 74 65 20 62 65 67 69 er allocate begi
032B    6E 00                                           n.
032D                          L$513:
032D    42 4F 4F 54 20 69 6D 61 67 65 20 64 65 63 6F 64 BOOT image decod
033D    65 72 20 61 6C 6C 6F 63 61 74 65 20 64 6F 6E 65 er allocate done
034D    00                                              .
034E                          L$514:
034E    42 4F 4F 54 20 73 74 79 6C 65 20 70 6F 6F 6C 20 BOOT style pool 
035E    69 6E 69 74 20 62 65 67 69 6E 00                init begin.
0369                          L$515:
0369    42 4F 4F 54 20 73 74 79 6C 65 20 70 6F 6F 6C 20 BOOT style pool 
0379    69 6E 69 74 20 64 6F 6E 65 00                   init done.
0383                          L$516:
0383    42 4F 4F 54 20 75 69 20 69 6E 69 74 20 62 65 67 BOOT ui init beg
0393    69 6E 00                                        in.
0396                          L$517:
0396    42 4F 4F 54 20 75 69 20 69 6E 69 74 20 64 6F 6E BOOT ui init don
03A6    65 00                                           e.
03A8                          L$518:
03A8    42 4F 4F 54 20 70 61 67 65 20 72 65 73 65 74 20 BOOT page reset 
03B8    62 65 67 69 6E 00                               begin.
03BE                          L$519:
03BE    42 4F 4F 54 20 70 61 67 65 20 72 65 73 65 74 20 BOOT page reset 
03CE    64 6F 6E 65 00                                  done.
03D3                          L$520:
03D3    42 4F 4F 54 20 70 61 67 65 20 72 65 6E 64 65 72 BOOT page render
03E3    65 72 20 69 6E 69 74 20 62 65 67 69 6E 00       er init begin.
03F1                          L$521:
03F1    42 4F 4F 54 20 70 61 67 65 20 72 65 6E 64 65 72 BOOT page render
0401    65 72 20 69 6E 69 74 20 64 6F 6E 65 00          er init done.
040E                          L$522:
040E    42 4F 4F 54 20 69 6E 69 74 69 61 6C 20 6F 70 65 BOOT initial ope
041E    6E 20 75 72 6C 20 62 65 67 69 6E 00             n url begin.
042A                          L$523:
042A    42 4F 4F 54 20 69 6E 69 74 69 61 6C 20 6F 70 65 BOOT initial ope
043A    6E 20 75 72 6C 20 64 6F 6E 65 00                n url done.
0445                          L$524:
0445    42 4F 4F 54 20 69 6E 69 74 69 61 6C 20 66 6F 63 BOOT initial foc
0455    75 73 20 61 64 64 72 65 73 73 20 62 65 67 69 6E us address begin
0465    00                                              .
0466                          L$525:
0466    42 4F 4F 54 20 69 6E 69 74 69 61 6C 20 66 6F 63 BOOT initial foc
0476    75 73 20 61 64 64 72 65 73 73 20 64 6F 6E 65 00 us address done.
0486                          L$526:
0486    42 4F 4F 54 20 61 70 70 20 6D 61 69 6E 20 6C 6F BOOT app main lo
0496    6F 70 20 62 65 67 69 6E 00                      op begin.
049F                          L$527:
049F    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
04AF    70 6C 61 74 66 6F 72 6D 20 75 70 64 61 74 65 20 platform update 
04BF    62 65 67 69 6E 00                               begin.
04C5                          L$528:
04C5    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
04D5    70 6C 61 74 66 6F 72 6D 20 75 70 64 61 74 65 20 platform update 
04E5    64 6F 6E 65 00                                  done.
04EA                          L$529:
04EA    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
04FA    6D 6F 75 73 65 20 72 65 66 72 65 73 68 20 62 65 mouse refresh be
050A    67 69 6E 00                                     gin.
050E                          L$530:
050E    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
051E    6D 6F 75 73 65 20 72 65 66 72 65 73 68 20 64 6F mouse refresh do
052E    6E 65 00                                        ne.
0531                          L$531:
0531    70 61 67 65 00                                  page.
0536                          L$532:
0536    63 6F 6E 74 65 6E 74 00                         content.
053E                          L$533:
053E    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
054E    70 61 67 65 20 6C 6F 61 64 20 62 65 67 69 6E 20 page load begin 
055E    68 61 73 3D 25 64 20 72 65 71 75 65 73 74 65 64 has=%d requested
056E    3D 25 64 20 70 61 72 73 65 72 46 69 6E 69 73 68 =%d parserFinish
057E    65 64 3D 25 64 20 64 6F 77 6E 6C 6F 61 64 3D 25 ed=%d download=%
058E    64 00                                           d.
0590                          L$534:
0590    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
05A0    70 61 67 65 20 6C 6F 61 64 20 63 6F 6E 74 65 6E page load conten
05B0    74 20 62 65 67 69 6E 00                         t begin.
05B8                          L$535:
05B8    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
05C8    70 61 67 65 20 6C 6F 61 64 20 72 65 71 75 65 73 page load reques
05D8    74 65 64 20 62 65 67 69 6E 00                   ted begin.
05E2                          L$536:
05E2    44 6F 77 6E 6C 6F 61 64 69 6E 67 20 63 6F 6E 74 Downloading cont
05F2    65 6E 74 2E 2E 2E 00                            ent....
05F9                          L$537:
05F9    44 6F 77 6E 6C 6F 61 64 20 69 73 20 6F 6E 6C 79 Download is only
0609    20 61 76 61 69 6C 61 62 6C 65 20 66 6F 72 20 72  available for r
0619    65 6D 6F 74 65 20 55 52 4C 73 00                emote URLs.
0624                          L$538:
0624    50 61 72 73 69 6E 67 20 70 61 67 65 20 63 6F 6E Parsing page con
0634    74 65 6E 74 2E 2E 2E 00                         tent....
063C                          L$539:
063C    55 6E 73 75 70 70 6F 72 74 65 64 20 66 69 6C 65 Unsupported file
064C    20 66 6F 72 6D 61 74 00                          format.
0654                          L$540:
0654    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
0664    70 61 67 65 20 6C 6F 61 64 20 72 65 71 75 65 73 page load reques
0674    74 65 64 20 64 6F 6E 65 00                      ted done.
067D                          L$541:
067D    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
068D    70 61 67 65 20 6C 6F 61 64 20 72 65 61 64 20 62 page load read b
069D    65 67 69 6E 00                                  egin.
06A2                          L$542:
06A2    66 69 72 73 74 42 79 74 65 20 74 69 63 6B 73 3D firstByte ticks=
06B2    25 6C 64 20 73 65 74 75 70 4D 73 3D 25 6C 64 00 %ld setupMs=%ld.
06C2                          L$543:
06C2    70 61 67 65 00                                  page.
06C7                          L$544:
06C7    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
06D7    70 61 67 65 20 6C 6F 61 64 20 72 65 61 64 20 64 page load read d
06E7    6F 6E 65 20 62 79 74 65 73 3D 25 75 00          one bytes=%u.
06F4                          L$545:
06F4    4C 6F 61 64 69 6E 67 20 63 6F 6D 70 6C 65 74 65 Loading complete
0704    00                                              .
0705                          L$546:
0705    4C 6F 61 64 69 6E 67 00                         Loading.
070D                          L$547:
070D    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
071D    70 61 67 65 20 6C 6F 61 64 20 65 6D 70 74 79 20 page load empty 
072D    62 65 67 69 6E 20 72 65 71 75 65 73 74 65 64 3D begin requested=
073D    25 64 20 62 75 73 79 3D 25 64 20 70 61 72 73 65 %d busy=%d parse
074D    72 46 69 6E 69 73 68 65 64 3D 25 64 00          rFinished=%d.
075A                          L$548:
075A    46 61 69 6C 65 64 20 74 6F 20 6D 61 6B 65 20 6E Failed to make n
076A    65 74 77 6F 72 6B 20 72 65 71 75 65 73 74 00    etwork request.
0779                          L$549:
0779    4E 6F 20 6E 65 74 77 6F 72 6B 20 69 6E 74 65 72 No network inter
0789    66 61 63 65 20 61 76 61 69 6C 61 62 6C 65 00    face available.
0798                          L$550:
0798    46 69 6C 65 20 6E 6F 74 20 66 6F 75 6E 64 00    File not found.
07A7                          L$551:
07A7    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
07B7    70 61 72 73 65 72 20 66 69 6E 69 73 68 20 63 61 parser finish ca
07C7    6C 6C 20 62 65 67 69 6E 00                      ll begin.
07D0                          L$552:
07D0    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
07E0    70 61 72 73 65 72 20 66 69 6E 69 73 68 20 63 61 parser finish ca
07F0    6C 6C 20 64 6F 6E 65 00                         ll done.
07F8                          L$553:
07F8    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
0808    70 61 67 65 20 6C 6F 61 64 20 65 6D 70 74 79 20 page load empty 
0818    64 6F 6E 65 00                                  done.
081D                          L$554:
081D    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
082D    70 61 67 65 20 6C 6F 61 64 20 64 6F 6E 65 00    page load done.
083C                          L$555:
083C    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
084C    63 6F 6E 74 65 6E 74 20 6C 6F 61 64 20 62 65 67 content load beg
085C    69 6E 20 68 61 73 3D 25 64 20 62 75 73 79 3D 25 in has=%d busy=%
086C    64 20 74 61 72 67 65 74 3D 25 70 00             d target=%p.
0878                          L$556:
0878    63 6F 6E 74 65 6E 74 00                         content.
0880                          L$557:
0880    4A 50 45 47 20 64 65 63 6F 64 65 20 63 61 6E 63 JPEG decode canc
0890    65 6C 6C 65 64 00                               elled.
0896                          L$558:
0896    49 6D 61 67 65 20 6C 6F 61 64 65 64 00          Image loaded.
08A3                          L$559:
08A3    63 6F 6E 74 65 6E 74 20 69 6D 61 67 65 2D 6C 6F content image-lo
08B3    61 64 65 64 20 74 69 63 6B 73 3D 25 6C 64 20 62 aded ticks=%ld b
08C3    79 74 65 73 3D 25 6C 64 20 74 61 72 67 65 74 3D ytes=%ld target=
08D3    25 70 00                                        %p.
08D6                          L$560:
08D6    4C 6F 61 64 69 6E 67 20 69 6D 61 67 65 00       Loading image.
08E4                          L$561:
08E4    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
08F4    63 6F 6E 74 65 6E 74 20 6C 6F 61 64 20 69 64 6C content load idl
0904    65 20 62 65 67 69 6E 20 74 61 72 67 65 74 3D 25 e begin target=%
0914    70 00                                           p.
0916                          L$562:
0916    63 6F 6E 74 65 6E 74 20 66 69 6E 69 73 68 20 62 content finish b
0926    65 67 69 6E 20 74 69 63 6B 73 3D 25 6C 64 20 74 egin ticks=%ld t
0936    61 72 67 65 74 3D 25 70 20 6C 61 79 6F 75 74 46 arget=%p layoutF
0946    69 6E 69 73 68 65 64 3D 25 64 00                inished=%d.
0951                          L$563:
0951    63 6F 6E 74 65 6E 74 20 66 69 6E 69 73 68 20 64 content finish d
0961    6F 6E 65 20 74 69 63 6B 73 3D 25 6C 64 20 6E 65 one ticks=%ld ne
0971    78 74 3D 25 70 20 6C 61 79 6F 75 74 46 69 6E 69 xt=%p layoutFini
0981    73 68 65 64 3D 25 64 20 70 61 67 65 4D 65 6D 45 shed=%d pageMemE
0991    72 72 3D 25 64 00                               rr=%d.
0997                          L$564:
0997    4F 75 74 20 6F 66 20 6D 65 6D 6F 72 79 20 77 68 Out of memory wh
09A7    65 6E 20 6C 6F 61 64 69 6E 67 20 70 61 67 65 00 en loading page.
09B7                          L$565:
09B7    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
09C7    63 6F 6E 74 65 6E 74 20 6C 6F 61 64 20 69 64 6C content load idl
09D7    65 20 64 6F 6E 65 00                            e done.
09DE                          L$566:
09DE    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
09EE    63 6F 6E 74 65 6E 74 20 6C 6F 61 64 20 64 6F 6E content load don
09FE    65 00                                           e.
0A00                          L$567:
0A00    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
0A10    6C 61 79 6F 75 74 20 75 70 64 61 74 65 20 62 65 layout update be
0A20    67 69 6E 00                                     gin.
0A24                          L$568:
0A24    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
0A34    6C 61 79 6F 75 74 20 75 70 64 61 74 65 20 64 6F layout update do
0A44    6E 65 00                                        ne.
0A47                          L$569:
0A47    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
0A57    72 65 6E 64 65 72 65 72 20 75 70 64 61 74 65 20 renderer update 
0A67    62 65 67 69 6E 00                               begin.
0A6D                          L$570:
0A6D    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
0A7D    72 65 6E 64 65 72 65 72 20 75 70 64 61 74 65 20 renderer update 
0A8D    64 6F 6E 65 00                                  done.
0A92                          L$571:
0A92    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
0AA2    75 69 20 75 70 64 61 74 65 20 62 65 67 69 6E 00 ui update begin.
0AB2                          L$572:
0AB2    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
0AC2    75 69 20 75 70 64 61 74 65 20 64 6F 6E 65 00    ui update done.
0AD1                          L$573:
0AD1    68 74 74 70 3A 2F 2F 00                         http://.
0AD9                          L$574:
0AD9    66 69 6C 65 3A 2F 2F 00                         file://.
0AE1                          L$575:
0AE1    72 62 00                                        rb.
0AE4                          L$576:
0AE4    68 74 74 70 73 3A 2F 2F 00                      https://.
0AED                          L$577:
0AED    3A 2F 2F 00                                     ://.
0AF1                          L$578:
0AF1    72 62 00                                        rb.
0AF4                          L$579:
0AF4    66 69 6C 65 3A 2F 2F 00                         file://.
0AFC                          L$580:
0AFC    68 74 74 70 3A 2F 2F 00                         http://.
0B04                          L$581:
0B04    2F 2E 2F 00                                     /./.
0B08                          L$582:
0B08    2F 2E 2E 2F 00                                  /../.
0B0D                          L$583:
0B0D    3A 2F 2F 00                                     ://.
0B11                          L$584:
0B11    2F 2E 2E 2F 00                                  /../.
0B16                          L$585:
0B16    2F 2E 2E 2F 00                                  /../.
0B1B                          L$586:
0B1B    74 61 73 6B 2D 6F 70 65 6E 20 25 73 20 74 69 63 task-open %s tic
0B2B    6B 73 3D 25 6C 64 20 74 79 70 65 3D 25 64 20 75 ks=%ld type=%d u
0B3B    72 6C 3D 22 25 2E 31 32 30 73 22 00             rl="%.120s".
0B47                          L$587:
0B47    77 62 00                                        wb.
0B4A                          L$588:
0B4A    64 75 6D 70 2E 68 74 6D 00                      dump.htm.
0B53                          L$589:
0B53    6C 6F 63 61 6C 00                               local.
0B59                          L$590:
0B59    74 61 73 6B 2D 73 74 6F 70 20 25 73 20 74 69 63 task-stop %s tic
0B69    6B 73 3D 25 6C 64 20 74 79 70 65 3D 25 64 20 62 ks=%ld type=%d b
0B79    79 74 65 73 3D 25 6C 64 20 73 69 7A 65 3D 25 6C ytes=%ld size=%l
0B89    64 20 73 74 61 74 75 73 3D 22 25 73 22 00       d status="%s".
0B97                          L$591:
0B97    67 69 66 00                                     gif.
0B9B                          L$592:
0B9B    69 6D 61 67 65 2F 67 69 66 00                   image/gif.
0BA5                          L$593:
0BA5    70 6E 67 00                                     png.
0BA9                          L$594:
0BA9    69 6D 61 67 65 2F 70 6E 67 00                   image/png.
0BB3                          L$595:
0BB3    6A 70 65 67 00                                  jpeg.
0BB8                          L$596:
0BB8    6A 70 67 00                                     jpg.
0BBC                          L$597:
0BBC    69 6D 61 67 65 2F 6A 70 65 67 00                image/jpeg.
0BC7                          L$598:
0BC7    68 74 6D 00                                     htm.
0BCB                          L$599:
0BCB    68 74 6D 6C 00                                  html.
0BD0                          L$600:
0BD0    74 65 78 74 2F 68 74 6D 6C 00                   text/html.
0BDA                          L$601:
0BDA    74 65 78 74 2F 70 6C 61 69 6E 00                text/plain.
0BE5                          L$602:
0BE5    74 65 78 74 2F 68 74 6D 6C 00                   text/html.
0BEF                          L$603:
0BEF    43 6F 6E 6E 65 63 74 69 6E 67 20 74 6F 20 73 65 Connecting to se
0BFF    72 76 65 72 2E 2E 2E 00                         rver....
0C07                          L$604:
0C07    4E 6F 20 55 52 4C 20 74 6F 20 64 6F 77 6E 6C 6F No URL to downlo
0C17    61 64 00                                        ad.
0C1A                          L$605:
0C1A    63 6F 6D 70 6C 65 74 65 20 62 79 74 65 73 3D 25 complete bytes=%
0C2A    6C 64 20 74 69 63 6B 73 3D 25 6C 64 20 6D 73 3D ld ticks=%ld ms=
0C3A    25 6C 64 00                                     %ld.
0C3E                          L$606:
0C3E    62 65 67 69 6E 20 62 79 74 65 73 3D 25 6C 64 20 begin bytes=%ld 
0C4E    62 75 6C 6B 70 75 6D 70 3D 25 6C 75 00          bulkpump=%lu.
0C5B                          L$607:
0C5B    65 6E 64 20 62 79 74 65 73 3D 25 6C 64 00       end bytes=%ld.
0C69                          L$608:
0C69    6C 6F 63 61 6C 00                               local.
0C6F                          L$609:
0C6F    72 65 61 64 2D 7A 65 72 6F 20 74 61 73 6B 3D 25 read-zero task=%
0C7F    73 20 74 69 63 6B 73 3D 25 6C 64 20 62 79 74 65 s ticks=%ld byte
0C8F    73 3D 25 6C 64 20 73 74 61 74 75 73 3D 22 25 73 s=%ld status="%s
0C9F    22 20 74 61 72 67 65 74 3D 25 70 00             " target=%p.
0CAB                          L$610:
0CAB    72 65 61 64 2D 7A 65 72 6F 20 74 61 73 6B 3D 25 read-zero task=%
0CBB    73 20 74 69 63 6B 73 3D 25 6C 64 20 62 79 74 65 s ticks=%ld byte
0CCB    73 3D 25 6C 64 20 73 74 61 74 75 73 3D 22 25 73 s=%ld status="%s
0CDB    22 00                                           ".
0CDD                          L$611:
0CDD    64 6F 77 6E 6C 6F 61 64 20 74 69 63 6B 73 3D 25 download ticks=%
0CED    6C 64 20 6D 73 3D 25 6C 64 20 73 61 6D 70 6C 65 ld ms=%ld sample
0CFD    54 69 63 6B 73 3D 25 6C 64 20 73 61 6D 70 6C 65 Ticks=%ld sample
0D0D    4D 73 3D 25 6C 64 20 62 79 74 65 73 3D 25 6C 64 Ms=%ld bytes=%ld
0D1D    20 73 61 6D 70 6C 65 3D 25 6C 64 20 72 65 61 64  sample=%ld read
0D2D    73 3D 25 6C 75 20 7A 65 72 6F 3D 25 6C 75 20 70 s=%lu zero=%lu p
0D3D    75 6D 70 73 3D 25 6C 75 20 62 75 6C 6B 70 75 6D umps=%lu bulkpum
0D4D    70 3D 25 6C 75 00                               p=%lu.
0D53                          L$612:
0D53    6C 6F 63 61 6C 00                               local.
0D59                          L$613:
0D59    6E 6F 2D 72 65 71 75 65 73 74 00                no-request.
0D64                          L$614:
0D64    69 64 6C 65 00                                  idle.
0D69                          L$615:
0D69    00                                              .
0D6A                          L$616:
0D6A    74 61 73 6B 20 25 73 20 74 69 63 6B 73 3D 25 6C task %s ticks=%l
0D7A    64 20 73 74 61 74 75 73 3D 25 64 20 74 65 78 74 d status=%d text
0D8A    3D 22 25 73 22 20 62 79 74 65 73 3D 25 6C 64 20 ="%s" bytes=%ld 
0D9A    73 69 7A 65 3D 25 6C 64 20 68 61 73 3D 25 64 20 size=%ld has=%d 
0DAA    62 75 73 79 3D 25 64 20 64 6F 6E 65 3D 25 64 20 busy=%d done=%d 
0DBA    72 65 71 75 65 73 74 65 64 3D 25 64 20 74 61 72 requested=%d tar
0DCA    67 65 74 3D 25 70 20 75 72 6C 3D 22 25 2E 39 36 get=%p url="%.96
0DDA    73 22 00                                        s".
0DDD                          L$617:
0DDD    6C 6F 6F 70 20 74 69 63 6B 73 3D 25 6C 64 20 70 loop ticks=%ld p
0DED    61 67 65 42 75 73 79 3D 25 64 20 70 61 67 65 48 ageBusy=%d pageH
0DFD    61 73 3D 25 64 20 63 6F 6E 74 65 6E 74 42 75 73 as=%d contentBus
0E0D    79 3D 25 64 20 63 6F 6E 74 65 6E 74 48 61 73 3D y=%d contentHas=
0E1D    25 64 20 72 65 71 75 65 73 74 65 64 3D 25 64 20 %d requested=%d 
0E2D    70 61 72 73 65 72 46 69 6E 69 73 68 65 64 3D 25 parserFinished=%
0E3D    64 20 6C 61 79 6F 75 74 46 69 6E 69 73 68 65 64 d layoutFinished
0E4D    3D 25 64 20 72 65 6E 64 65 72 69 6E 67 3D 25 64 =%d rendering=%d
0E5D    20 74 61 72 67 65 74 3D 25 70 20 62 75 6C 6B 3D  target=%p bulk=
0E6D    25 64 00                                        %d.
0E70                          L$618:
0E70    45 72 72 6F 72 00                               Error.
0E76                          L$619:
0E76    3C 68 74 6D 6C 3E 00                            <html>.
0E7D                          L$620:
0E7D    3C 68 31 3E 45 72 72 6F 72 20 6C 6F 61 64 69 6E <h1>Error loadin
0E8D    67 20 70 61 67 65 3C 2F 68 31 3E 00             g page</h1>.
0E99                          L$621:
0E99    3C 68 72 3E 00                                  <hr>.
0E9E                          L$622:
0E9E    3C 2F 68 74 6D 6C 3E 00                         </html>.
0EA6                          L$623:
0EA6    48 54 54 50 53 20 75 6E 73 75 70 70 6F 72 74 65 HTTPS unsupporte
0EB6    64 00                                           d.
0EB8                          L$624:
0EB8    3C 68 74 6D 6C 3E 00                            <html>.
0EBF                          L$625:
0EBF    3C 68 31 3E 48 54 54 50 53 20 75 6E 73 75 70 70 <h1>HTTPS unsupp
0ECF    6F 72 74 65 64 3C 2F 68 31 3E 00                orted</h1>.
0EDA                          L$626:
0EDA    3C 68 72 3E 00                                  <hr>.
0EDF                          L$627:
0EDF    53 6F 72 72 79 20 74 68 69 73 20 62 72 6F 77 73 Sorry this brows
0EEF    65 72 20 64 6F 65 73 20 6E 6F 74 20 73 75 70 70 er does not supp
0EFF    6F 72 74 20 48 54 54 50 53 21 3C 62 72 3E 00    ort HTTPS!<br>.
0F0E                          L$628:
0F0E    3C 61 20 68 72 65 66 3D 22 00                   <a href=".
0F18                          L$629:
0F18    22 3E 56 69 73 69 74 20 74 68 69 73 20 73 69 74 ">Visit this sit
0F28    65 20 76 69 61 20 46 72 6F 67 46 69 6E 64 3C 2F e via FrogFind</
0F38    61 3E 00                                        a>.
0F3B                          L$630:
0F3B    3C 2F 68 74 6D 6C 3E 00                         </html>.
0F43                          L$631:
0F43    3C 68 74 6D 6C 3E 3C 62 6F 64 79 3E 3C 63 65 6E <html><body><cen
0F53    74 65 72 3E 00                                  ter>.
0F58                          L$632:
0F58    3C 68 31 3E 44 6F 77 6E 6C 6F 61 64 69 6E 67 3C <h1>Downloading<
0F68    2F 68 31 3E 00                                  /h1>.
0F6D                          L$633:
0F6D    3C 68 72 3E 00                                  <hr>.
0F72                          L$634:
0F72    3C 62 72 3E 20 74 6F 20 00                      <br> to .
0F7B                          L$635:
0F7B    3C 68 72 3E 00                                  <hr>.
0F80                          L$636:
0F80    3C 66 6F 72 6D 20 61 63 74 69 6F 6E 3D 22 63 61 <form action="ca
0F90    6E 63 65 6C 3A 2F 2F 22 3E 00                   ncel://">.
0F9A                          L$637:
0F9A    3C 69 6E 70 75 74 20 74 79 70 65 3D 22 62 75 74 <input type="but
0FAA    74 6F 6E 22 20 76 61 6C 75 65 3D 22 43 61 6E 63 ton" value="Canc
0FBA    65 6C 22 2F 3E 00                               el"/>.
0FC0                          L$638:
0FC0    3C 2F 66 6F 72 6D 3E 00                         </form>.
0FC8                          L$639:
0FC8    3C 2F 63 65 6E 74 65 72 3E 3C 2F 62 6F 64 79 3E </center></body>
0FD8    3C 2F 68 74 6D 6C 3E 00                         </html>.
0FE0                          L$640:
0FE0    3C 68 74 6D 6C 3E 3C 62 6F 64 79 3E 3C 63 65 6E <html><body><cen
0FF0    74 65 72 3E 00                                  ter>.
0FF5                          L$641:
0FF5    3C 68 31 3E 44 6F 20 79 6F 75 20 77 61 6E 74 20 <h1>Do you want 
1005    74 6F 20 64 6F 77 6E 6C 6F 61 64 20 74 68 69 73 to download this
1015    20 66 69 6C 65 3F 3C 2F 68 31 3E 00              file?</h1>.
1021                          L$642:
1021    3C 68 72 3E 00                                  <hr>.
1026                          L$643:
1026    3C 62 72 3E 3C 62 3E 43 6F 6E 74 65 6E 74 20 74 <br><b>Content t
1036    79 70 65 3A 20 00                               ype: .
103C                          L$644:
103C    3C 62 72 3E 53 69 7A 65 3A 20 00                <br>Size: .
1047                          L$645:
1047    25 64 20 62 79 74 65 73 00                      %d bytes.
1050                          L$646:
1050    25 64 20 4B 42 00                               %d KB.
1056                          L$647:
1056    25 64 20 4D 42 00                               %d MB.
105C                          L$648:
105C    3C 2F 62 3E 3C 68 72 3E 00                      </b><hr>.
1065                          L$649:
1065    3C 66 6F 72 6D 20 61 63 74 69 6F 6E 3D 22 64 6F <form action="do
1075    77 6E 6C 6F 61 64 3A 2F 2F 22 3E 00             wnload://">.
1081                          L$650:
1081    3C 69 6E 70 75 74 20 6E 61 6D 65 3D 22 70 61 74 <input name="pat
1091    68 22 20 74 79 70 65 3D 22 74 65 78 74 22 20 77 h" type="text" w
10A1    69 64 74 68 3D 22 37 35 25 22 20 76 61 6C 75 65 idth="75%" value
10B1    3D 22 00                                        =".
10B4                          L$651:
10B4    43 61 6E 27 74 20 67 65 74 20 63 75 72 72 65 6E Can't get curren
10C4    74 20 70 61 74 68 3A 20 00                      t path: .
10CD                          L$652:
10CD    5C 00                                           \.
10CF                          L$653:
10CF    22 2F 3E 3C 62 72 3E 00                         "/><br>.
10D7                          L$654:
10D7    3C 62 72 3E 00                                  <br>.
10DC                          L$655:
10DC    3C 69 6E 70 75 74 20 74 79 70 65 3D 22 62 75 74 <input type="but
10EC    74 6F 6E 22 20 76 61 6C 75 65 3D 22 44 6F 77 6E ton" value="Down
10FC    6C 6F 61 64 22 2F 3E 00                         load"/>.
1104                          L$656:
1104    3C 2F 66 6F 72 6D 3E 00                         </form>.
110C                          L$657:
110C    3C 2F 63 65 6E 74 65 72 3E 3C 2F 62 6F 64 79 3E </center></body>
111C    3C 2F 68 74 6D 6C 3E 00                         </html>.
1124                          L$658:
1124    43 68 6F 6F 73 65 20 64 6F 77 6E 6C 6F 61 64 20 Choose download 
1134    70 61 74 68 00                                  path.
1139                          L$659:
1139    77 62 00                                        wb.
113C                          L$660:
113C    43 6F 6E 6E 65 63 74 69 6E 67 20 74 6F 20 73 65 Connecting to se
114C    72 76 65 72 2E 2E 2E 00                         rver....
1154                          L$661:
1154    44 6F 77 6E 6C 6F 61 64 20 63 61 6E 63 65 6C 6C Download cancell
1164    65 64 00                                        ed.
1167                          L$662:
1167    68 74 74 70 3A 2F 2F 66 72 6F 67 66 69 6E 64 2E http://frogfind.
1177    63 6F 6D 2F 72 65 61 64 2E 70 68 70 3F 61 3D 00 com/read.php?a=.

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
0012    75 04                     JNE         L$663 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$664 
0018                          L$663:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$665 
0026                          L$664:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$665:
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
0012    75 04                     JNE         L$666 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$667 
0018                          L$666:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$668 
0026                          L$667:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$668:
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
bool far App::LogZeroReadNetStats( char const far *, LoadTask far &, long unsigned far &, bool )
			App_TEXT		00002BE2
bool far LoadTask::HasContent()
			App_TEXT		00002329
bool far LoadTask::IsBusy()
			App_TEXT		000022DE
bool far LoadTask::IsDownloadComplete()
			App_TEXT		000026B3
bool far LoadTask::NeedsNetworkIdle()
			App_TEXT		000022FD
char const far * far LoadTask::GetContentType()
			App_TEXT		00002579
char const far * far LoadTask::GetURL()
			App_TEXT		000022B2
far App::App()		App_TEXT		0000067C
far App::~App()		App_TEXT		0000086E
int unsigned far LoadTask::GetContent( char far *, int unsigned )
			App_TEXT		00002388
long far LoadTask::GetBytesDownloaded()
			App_TEXT		0000267C
long far LoadTask::GetContentSize()
			App_TEXT		00002645
void far App::AddPageHistoryEntry( char const far * )
			App_TEXT		000027F6
void far App::BeginFileDownload( char const far * )
			App_TEXT		00003A9B
void far App::CancelFileDownload()
			App_TEXT		00003B2A
void far App::DebugPumpNetwork()
			App_TEXT		00000635
void far App::DownloadURL( char const far * )
			App_TEXT		000028DF
void far App::FinishFileDownload()
			App_TEXT		00002975
void far App::GetNetworkStatusBarInfo( long far &, bool far &, bool far & )
			App_TEXT		0000034E
void far App::HandleEmptyRead( char const far *, LoadTask far &, long unsigned far &, bool )
			App_TEXT		00002CC8
void far App::LoadImageNodeContent( Node far * )
			App_TEXT		0000356C
void far App::LogLoadTaskNetStats( char const far *, LoadTask far &, bool )
			App_TEXT		00002F80
void far App::LogNetworkStats( char const far *, ... )
			App_TEXT		0000056A
void far App::MaybeLogBulkTransferStats( bool )
			App_TEXT		00002E38
void far App::MaybeLogLoopNetStats( bool )
			App_TEXT		000031F5
void far App::NextPage()App_TEXT		000034ED
void far App::OpenURL( HTTPRequest::RequestType, char const far *, HTTPOptions far * )
			App_TEXT		000027C5
void far App::PreviousPage()
			App_TEXT		000034AC
void far App::PumpBulkTransfer()
			App_TEXT		00002BAE
void far App::ReloadPage()
			App_TEXT		0000354B
void far App::RequestNewPage( HTTPRequest::RequestType, char const far *, HTTPOptions far * )
			App_TEXT		00002721
void far App::ResetPage()
			App_TEXT		0000087D
void far App::Run( int, char far * far * )
			App_TEXT		000008DD
void far App::SetBulkTransferActive( bool )
			App_TEXT		00002A84
void far App::ShowDownloadDialogPage()
			App_TEXT		0000374C
void far App::ShowDownloadProgressPage( char const far * )
			App_TEXT		00003693
void far App::ShowErrorPage( char const far * )
			App_TEXT		000032D6
void far App::ShowNoHTTPSPage()
			App_TEXT		00003391
void far App::ShowRequestedDownloadDialogPage()
			App_TEXT		00003A18
void far App::StopLoad()App_TEXT		00002939
void far App::UpdateIdleNetwork()
			App_TEXT		00002D9B
void far LoadTask::Load( HTTPRequest::RequestType, char const far *, HTTPOptions far *, int )
			App_TEXT		00001C18
void far LoadTask::RefreshReceiveWindow()
			App_TEXT		00002556
void far LoadTask::Stop()
			App_TEXT		000020C3
void far VideoDriver::InvertVideoOutput()
			App_TEXT		000035E6
