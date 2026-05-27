Module: F:\DOS\MICROWEB\dev\src\App.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: App_TEXT BYTE USE16 00002A93 bytes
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
0022    B8 00 00                  MOV         AX,offset L$357 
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
0045    B8 06 00                  MOV         AX,offset L$358 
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
005D    B8 0D 00                  MOV         AX,offset L$359 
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
00DD    B8 14 00                  MOV         AX,offset L$360 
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
00FF    B8 1D 00                  MOV         AX,offset L$361 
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
0168    B8 23 00                  MOV         AX,offset L$362 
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
01B3    B8 2F 00                  MOV         AX,offset L$363 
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
01CF    B8 3D 00                  MOV         AX,offset L$364 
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
029E    B8 40 00                  MOV         AX,offset L$365 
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
03B8    8B 84 26 26               MOV         AX,word ptr 0x2626[SI] 
03BC    03 46 F6                  ADD         AX,word ptr -0xa[BP] 
03BF    8B 94 28 26               MOV         DX,word ptr 0x2628[SI] 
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
044F    5E                        POP         SI 
0450    59                        POP         CX 
0451    5B                        POP         BX 
0452    C3                        RET         
0453                          bool far IsCommandLineArg( char const far *, char const far * ):
0453    56                        PUSH        SI 
0454    89 C6                     MOV         SI,AX 
0456    85 D2                     TEST        DX,DX 
0458    75 04                     JNE         L$35 
045A    85 C0                     TEST        AX,AX 
045C    74 31                     JE          L$41 
045E                          L$35:
045E    85 C9                     TEST        CX,CX 
0460    75 04                     JNE         L$36 
0462    85 DB                     TEST        BX,BX 
0464    74 29                     JE          L$41 
0466                          L$36:
0466    8E DA                     MOV         DS,DX 
0468    8A 04                     MOV         AL,byte ptr [SI] 
046A    3C 2D                     CMP         AL,0x2d 
046C    74 04                     JE          L$37 
046E    3C 2F                     CMP         AL,0x2f 
0470    75 01                     JNE         L$38 
0472                          L$37:
0472    46                        INC         SI 
0473                          L$38:
0473    8E D9                     MOV         DS,CX 
0475    8A 07                     MOV         AL,byte ptr [BX] 
0477    3C 2D                     CMP         AL,0x2d 
0479    74 04                     JE          L$39 
047B    3C 2F                     CMP         AL,0x2f 
047D    75 01                     JNE         L$40 
047F                          L$39:
047F    43                        INC         BX 
0480                          L$40:
0480    89 F0                     MOV         AX,SI 
0482    9A 00 00 00 00            CALL        stricmp_ 
0487    85 C0                     TEST        AX,AX 
0489    75 04                     JNE         L$41 
048B    B0 01                     MOV         AL,0x01 
048D    5E                        POP         SI 
048E    C3                        RET         
048F                          L$41:
048F    30 C0                     XOR         AL,AL 
0491    5E                        POP         SI 
0492    C3                        RET         

Routine Size: 325 bytes,    Routine Base: App_TEXT + 034E

0493                          void far App::LogNetworkStats( char const far *, ... ):
0493    55                        PUSH        BP 
0494    89 E5                     MOV         BP,SP 
0496    5D                        POP         BP 
0497    CB                        RETF        
0498                          void far PumpNetwork():
0498    53                        PUSH        BX 
0499    52                        PUSH        DX 
049A    56                        PUSH        SI 
049B    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
049F    24 01                     AND         AL,0x01 
04A1    75 27                     JNE         L$43 
04A3    36 C5 1E 00 00            LDS         BX,dword ptr SS:App far * far App::app 
04A8    80 BF 12 24 00            CMP         byte ptr 0x2412[BX],0x00 
04AD    75 1B                     JNE         L$43 
04AF    36 8B 1E 00 00            MOV         BX,word ptr SS:NetworkDriver far * far Platform::network 
04B4    36 8B 16 02 00            MOV         DX,word ptr SS:NetworkDriver far * far Platform::network+0x2 
04B9    85 D2                     TEST        DX,DX 
04BB    75 04                     JNE         L$42 
04BD    85 DB                     TEST        BX,BX 
04BF    74 09                     JE          L$43 
04C1                          L$42:
04C1    8E DA                     MOV         DS,DX 
04C3    C5 37                     LDS         SI,dword ptr [BX] 
04C5    89 D8                     MOV         AX,BX 
04C7    FF 5C 08                  CALL        dword ptr 0x8[SI] 
04CA                          L$43:
04CA    5E                        POP         SI 
04CB    5A                        POP         DX 
04CC    5B                        POP         BX 
04CD    C3                        RET         

Routine Size: 59 bytes,    Routine Base: App_TEXT + 0493

04CE                          void far App::DebugPumpNetwork():
04CE    E8 00 00                  CALL        void far PumpNetwork() 
04D1    CB                        RETF        

Routine Size: 4 bytes,    Routine Base: App_TEXT + 04CE

04D2                          far App::App():
04D2    53                        PUSH        BX 
04D3    51                        PUSH        CX 
04D4    56                        PUSH        SI 
04D5    57                        PUSH        DI 
04D6    55                        PUSH        BP 
04D7    89 E5                     MOV         BP,SP 
04D9    50                        PUSH        AX 
04DA    50                        PUSH        AX 
04DB    89 C6                     MOV         SI,AX 
04DD    89 56 FE                  MOV         word ptr -0x2[BP],DX 
04E0    89 C3                     MOV         BX,AX 
04E2    89 D1                     MOV         CX,DX 
04E4    9A 00 00 00 00            CALL        far Page::Page( App far & ) 
04E9    89 C6                     MOV         SI,AX 
04EB    81 C6 E0 02               ADD         SI,0x02e0 
04EF    89 C3                     MOV         BX,AX 
04F1    89 D1                     MOV         CX,DX 
04F3    89 F0                     MOV         AX,SI 
04F5    9A 00 00 00 00            CALL        far PageRenderer::PageRenderer( App far & ) 
04FA    89 C3                     MOV         BX,AX 
04FC    81 EB E0 02               SUB         BX,0x02e0 
0500    05 10 10                  ADD         AX,0x1010 
0503    89 D1                     MOV         CX,DX 
0505    9A 00 00 00 00            CALL        far HTMLParser::HTMLParser( Page far & ) 
050A    89 C3                     MOV         BX,AX 
050C    81 EB F0 12               SUB         BX,0x12f0 
0510    05 32 0A                  ADD         AX,0x0a32 
0513    89 D1                     MOV         CX,DX 
0515    9A 00 00 00 00            CALL        far AppInterface::AppInterface( App far & ) 
051A    89 D7                     MOV         DI,DX 
051C    8E DA                     MOV         DS,DX 
051E    89 C6                     MOV         SI,AX 
0520    81 C6 BE 02               ADD         SI,0x02be 
0524    C6 04 00                  MOV         byte ptr [SI],0x00 
0527    C6 84 00 02 00            MOV         byte ptr 0x200[SI],0x00 
052C    C7 84 02 02 00 00         MOV         word ptr 0x202[SI],0x0000 
0532    C7 84 04 02 00 00         MOV         word ptr 0x204[SI],0x0000 
0538    C7 84 06 02 00 00         MOV         word ptr 0x206[SI],0x0000 
053E    C7 84 08 02 00 00         MOV         word ptr 0x208[SI],0x0000 
0544    C7 84 0A 02 00 00         MOV         word ptr 0x20a[SI],0x0000 
054A    C7 84 0C 02 00 00         MOV         word ptr 0x20c[SI],0x0000 
0550    C7 84 0E 02 00 00         MOV         word ptr 0x20e[SI],0x0000 
0556    C7 84 10 02 00 00         MOV         word ptr 0x210[SI],0x0000 
055C    C7 84 12 02 00 00         MOV         word ptr 0x212[SI],0x0000 
0562    C7 84 14 02 00 00         MOV         word ptr 0x214[SI],0x0000 
0568    C6 84 16 02 00            MOV         byte ptr 0x216[SI],0x00 
056D    81 C6 18 02               ADD         SI,0x0218 
0571    C6 04 00                  MOV         byte ptr [SI],0x00 
0574    C6 84 00 02 00            MOV         byte ptr 0x200[SI],0x00 
0579    C7 84 02 02 00 00         MOV         word ptr 0x202[SI],0x0000 
057F    C7 84 04 02 00 00         MOV         word ptr 0x204[SI],0x0000 
0585    C7 84 06 02 00 00         MOV         word ptr 0x206[SI],0x0000 
058B    C7 84 08 02 00 00         MOV         word ptr 0x208[SI],0x0000 
0591    C7 84 0A 02 00 00         MOV         word ptr 0x20a[SI],0x0000 
0597    C7 84 0C 02 00 00         MOV         word ptr 0x20c[SI],0x0000 
059D    C7 84 0E 02 00 00         MOV         word ptr 0x20e[SI],0x0000 
05A3    C7 84 10 02 00 00         MOV         word ptr 0x210[SI],0x0000 
05A9    C7 84 12 02 00 00         MOV         word ptr 0x212[SI],0x0000 
05AF    C7 84 14 02 00 00         MOV         word ptr 0x214[SI],0x0000 
05B5    C6 84 16 02 00            MOV         byte ptr 0x216[SI],0x00 
05BA    89 56 FE                  MOV         word ptr -0x2[BP],DX 
05BD    81 EE F8 21               SUB         SI,0x21f8 
05C1    36 89 36 00 00            MOV         word ptr SS:App far * far App::app,SI 
05C6    36 89 16 02 00            MOV         word ptr SS:App far * far App::app+0x2,DX 
05CB    C7 84 10 24 00 00         MOV         word ptr 0x2410[SI],0x0000 
05D1    C7 84 12 24 00 00         MOV         word ptr 0x2412[SI],0x0000 
05D7    C7 84 14 24 00 00         MOV         word ptr 0x2414[SI],0x0000 
05DD    C7 84 16 24 00 00         MOV         word ptr 0x2416[SI],0x0000 
05E3    C6 84 18 24 00            MOV         byte ptr 0x2418[SI],0x00 
05E8    C7 84 1E 26 00 00         MOV         word ptr 0x261e[SI],0x0000 
05EE    C7 84 20 26 00 00         MOV         word ptr 0x2620[SI],0x0000 
05F4    C7 84 22 26 00 00         MOV         word ptr 0x2622[SI],0x0000 
05FA    C7 84 24 26 00 00         MOV         word ptr 0x2624[SI],0x0000 
0600    C7 84 26 26 00 00         MOV         word ptr 0x2626[SI],0x0000 
0606    C7 84 28 26 00 00         MOV         word ptr 0x2628[SI],0x0000 
060C    C7 84 2A 26 00 00         MOV         word ptr 0x262a[SI],0x0000 
0612    C7 84 2C 26 00 00         MOV         word ptr 0x262c[SI],0x0000 
0618    C7 84 2E 26 00 00         MOV         word ptr 0x262e[SI],0x0000 
061E    C7 84 30 26 00 00         MOV         word ptr 0x2630[SI],0x0000 
0624    8D 84 19 24               LEA         AX,0x2419[SI] 
0628    89 46 FC                  MOV         word ptr -0x4[BP],AX 
062B    B9 00 02                  MOV         CX,0x0200 
062E    31 DB                     XOR         BX,BX 
0630    9A 00 00 00 00            CALL        memset_ 
0635    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
0638    8E DF                     MOV         DS,DI 
063A    89 84 1A 26               MOV         word ptr 0x261a[SI],AX 
063E    89 BC 1C 26               MOV         word ptr 0x261c[SI],DI 
0642    89 F0                     MOV         AX,SI 
0644    89 FA                     MOV         DX,DI 
0646                          L$44:
0646    89 EC                     MOV         SP,BP 
0648                          L$45:
0648    5D                        POP         BP 
0649                          L$46:
0649    5F                        POP         DI 
064A                          L$47:
064A    5E                        POP         SI 
064B    59                        POP         CX 
064C    5B                        POP         BX 
064D    CB                        RETF        

Routine Size: 380 bytes,    Routine Base: App_TEXT + 04D2

064E                          far App::~App():
064E    36 C7 06 00 00 00 00      MOV         word ptr SS:App far * far App::app,0x0000 
0655    36 C7 06 02 00 00 00      MOV         word ptr SS:App far * far App::app+0x2,0x0000 
065C    CB                        RETF        

Routine Size: 15 bytes,    Routine Base: App_TEXT + 064E

065D                          void far App::ResetPage():
065D    53                        PUSH        BX 
065E    51                        PUSH        CX 
065F    56                        PUSH        SI 
0660    89 C3                     MOV         BX,AX 
0662    89 D1                     MOV         CX,DX 
0664    8E DA                     MOV         DS,DX 
0666    C7 87 14 24 00 00         MOV         word ptr 0x2414[BX],0x0000 
066C    C7 87 16 24 00 00         MOV         word ptr 0x2416[BX],0x0000 
0672    C6 87 13 24 00            MOV         byte ptr 0x2413[BX],0x00 
0677    9A 00 00 00 00            CALL        StylePool far & far StylePool::Get() 
067C    89 C6                     MOV         SI,AX 
067E    8E DA                     MOV         DS,DX 
0680    8B 44 1A                  MOV         AX,word ptr 0x1a[SI] 
0683    89 44 18                  MOV         word ptr 0x18[SI],AX 
0686    89 D8                     MOV         AX,BX 
0688    89 CA                     MOV         DX,CX 
068A    9A 00 00 00 00            CALL        void far Page::Reset() 
068F    8D 87 F0 12               LEA         AX,0x12f0[BX] 
0693    89 CA                     MOV         DX,CX 
0695    9A 00 00 00 00            CALL        void far HTMLParser::Reset() 
069A    8D B7 E0 02               LEA         SI,0x2e0[BX] 
069E    89 F0                     MOV         AX,SI 
06A0    89 CA                     MOV         DX,CX 
06A2    9A 00 00 00 00            CALL        void far PageRenderer::Reset() 
06A7    8D 87 22 1D               LEA         AX,0x1d22[BX] 
06AB    89 CA                     MOV         DX,CX 
06AD    9A 00 00 00 00            CALL        void far AppInterface::Reset() 
06B2    89 F0                     MOV         AX,SI 
06B4    89 CA                     MOV         DX,CX 
06B6    9A 00 00 00 00            CALL        void far PageRenderer::RefreshAll() 
06BB    EB 8D                     JMP         L$47 

Routine Size: 96 bytes,    Routine Base: App_TEXT + 065D

06BD                          void far App::Run( int, char far * far * ):
06BD    51                        PUSH        CX 
06BE    56                        PUSH        SI 
06BF    57                        PUSH        DI 
06C0    55                        PUSH        BP 
06C1    89 E5                     MOV         BP,SP 
06C3    81 EC CE 02               SUB         SP,0x02ce 
06C7    83 ED 7C                  SUB         BP,0x007c 
06CA    89 C6                     MOV         SI,AX 
06CC    89 56 78                  MOV         word ptr 0x78[BP],DX 
06CF    89 5E 6A                  MOV         word ptr 0x6a[BP],BX 
06D2    8E DA                     MOV         DS,DX 
06D4    C6 84 18 24 01            MOV         byte ptr 0x2418[SI],0x01 
06D9    31 C0                     XOR         AX,AX 
06DB    89 46 72                  MOV         word ptr 0x72[BP],AX 
06DE    89 46 50                  MOV         word ptr 0x50[BP],AX 
06E1    36 80 0E 00 00 31         OR          byte ptr SS:AppConfig far App::config,0x31 
06E7    36 80 26 00 00 35         AND         byte ptr SS:AppConfig far App::config,0x35 
06ED    36 80 26 01 00 E4         AND         byte ptr SS:AppConfig far App::config+0x1,0xe4 
06F3    36 80 0E 01 00 18         OR          byte ptr SS:AppConfig far App::config+0x1,0x18 
06F9    36 A3 04 00               MOV         word ptr SS:AppConfig far App::config+0x4,AX 
06FD    36 A3 06 00               MOV         word ptr SS:AppConfig far App::config+0x6,AX 
0701    36 C7 06 02 00 00 40      MOV         word ptr SS:AppConfig far App::config+0x2,0x4000 
0708    83 FB 01                  CMP         BX,0x0001 
070B    7E 08                     JLE         L$48 
070D    C7 46 74 01 00            MOV         word ptr 0x74[BP],0x0001 
0712    E9 0B 03                  JMP         L$74 
0715                          L$48:
0715    36 A1 02 00               MOV         AX,word ptr SS:AppConfig far App::config+0x2 
0719    89 C2                     MOV         DX,AX 
071B    3D 00 04                  CMP         AX,0x0400 
071E    73 73                     JAE         L$52 
0720    BA 00 04                  MOV         DX,0x0400 
0723    E9 3A 03                  JMP         L$79 
0726                          L$49:
0726    8B 46 74                  MOV         AX,word ptr 0x74[BP] 
0729    D1 E0                     SHL         AX,0x01 
072B    D1 E0                     SHL         AX,0x01 
072D    8B 96 8A 00               MOV         DX,word ptr 0x8a[BP] 
0731    89 56 76                  MOV         word ptr 0x76[BP],DX 
0734    8B BE 88 00               MOV         DI,word ptr 0x88[BP] 
0738    01 C7                     ADD         DI,AX 
073A    8E DA                     MOV         DS,DX 
073C    8B 05                     MOV         AX,word ptr [DI] 
073E    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0741    BB 70 00                  MOV         BX,offset L$366 
0744    B9 00 00                  MOV         CX,App_DATA2 
0747    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
074A    84 C0                     TEST        AL,AL 
074C    74 09                     JE          L$50 
074E    36 80 26 00 00 FE         AND         byte ptr SS:AppConfig far App::config,0xfe 
0754    E9 C6 02                  JMP         L$73 
0757                          L$50:
0757    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
075A    8B 05                     MOV         AX,word ptr [DI] 
075C    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
075F    BB 79 00                  MOV         BX,offset L$367 
0762    B9 00 00                  MOV         CX,App_DATA2 
0765    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0768    84 C0                     TEST        AL,AL 
076A    74 09                     JE          L$51 
076C    36 80 0E 00 00 02         OR          byte ptr SS:AppConfig far App::config,0x02 
0772    E9 A8 02                  JMP         L$73 
0775                          L$51:
0775    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0778    8B 05                     MOV         AX,word ptr [DI] 
077A    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
077D    BB 82 00                  MOV         BX,offset L$368 
0780    B9 00 00                  MOV         CX,App_DATA2 
0783    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0786    84 C0                     TEST        AL,AL 
0788    74 0C                     JE          L$53 
078A    36 80 0E 00 00 04         OR          byte ptr SS:AppConfig far App::config,0x04 
0790    E9 8A 02                  JMP         L$73 
0793                          L$52:
0793    E9 C2 02                  JMP         L$78 
0796                          L$53:
0796    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0799    8B 05                     MOV         AX,word ptr [DI] 
079B    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
079E    BB 89 00                  MOV         BX,offset L$369 
07A1    B9 00 00                  MOV         CX,App_DATA2 
07A4    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
07A7    84 C0                     TEST        AL,AL 
07A9    74 09                     JE          L$54 
07AB    36 80 0E 00 00 08         OR          byte ptr SS:AppConfig far App::config,0x08 
07B1    E9 69 02                  JMP         L$73 
07B4                          L$54:
07B4    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
07B7    8B 05                     MOV         AX,word ptr [DI] 
07B9    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
07BC    BB 91 00                  MOV         BX,offset L$370 
07BF    B9 00 00                  MOV         CX,App_DATA2 
07C2    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
07C5    84 C0                     TEST        AL,AL 
07C7    74 09                     JE          L$55 
07C9    36 80 26 00 00 EF         AND         byte ptr SS:AppConfig far App::config,0xef 
07CF    E9 4B 02                  JMP         L$73 
07D2                          L$55:
07D2    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
07D5    8B 05                     MOV         AX,word ptr [DI] 
07D7    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
07DA    BB 97 00                  MOV         BX,offset L$371 
07DD    B9 00 00                  MOV         CX,App_DATA2 
07E0    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
07E3    84 C0                     TEST        AL,AL 
07E5    74 09                     JE          L$56 
07E7    36 80 26 00 00 DF         AND         byte ptr SS:AppConfig far App::config,0xdf 
07ED    E9 2D 02                  JMP         L$73 
07F0                          L$56:
07F0    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
07F3    8B 05                     MOV         AX,word ptr [DI] 
07F5    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
07F8    BB 9D 00                  MOV         BX,offset L$372 
07FB    B9 00 00                  MOV         CX,App_DATA2 
07FE    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0801    84 C0                     TEST        AL,AL 
0803    75 3F                     JNE         L$57 
0805    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0808    8B 05                     MOV         AX,word ptr [DI] 
080A    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
080D    BB A3 00                  MOV         BX,offset L$373 
0810    B9 00 00                  MOV         CX,App_DATA2 
0813    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0816    84 C0                     TEST        AL,AL 
0818    75 2A                     JNE         L$57 
081A    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
081D    8B 05                     MOV         AX,word ptr [DI] 
081F    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0822    BB AC 00                  MOV         BX,offset L$374 
0825    B9 00 00                  MOV         CX,App_DATA2 
0828    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
082B    84 C0                     TEST        AL,AL 
082D    75 15                     JNE         L$57 
082F    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0832    8B 05                     MOV         AX,word ptr [DI] 
0834    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0837    BB B3 00                  MOV         BX,offset L$375 
083A    B9 00 00                  MOV         CX,App_DATA2 
083D    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0840    84 C0                     TEST        AL,AL 
0842    74 09                     JE          L$58 
0844                          L$57:
0844    36 80 0E 00 00 40         OR          byte ptr SS:AppConfig far App::config,0x40 
084A    E9 D0 01                  JMP         L$73 
084D                          L$58:
084D    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0850    8B 05                     MOV         AX,word ptr [DI] 
0852    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0855    BB BB 00                  MOV         BX,offset L$376 
0858    B9 00 00                  MOV         CX,App_DATA2 
085B    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
085E    84 C0                     TEST        AL,AL 
0860    75 15                     JNE         L$59 
0862    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0865    8B 05                     MOV         AX,word ptr [DI] 
0867    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
086A    BB C4 00                  MOV         BX,offset L$377 
086D    B9 00 00                  MOV         CX,App_DATA2 
0870    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0873    84 C0                     TEST        AL,AL 
0875    74 09                     JE          L$60 
0877                          L$59:
0877    36 80 0E 00 00 80         OR          byte ptr SS:AppConfig far App::config,0x80 
087D    E9 9D 01                  JMP         L$73 
0880                          L$60:
0880    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0883    8B 05                     MOV         AX,word ptr [DI] 
0885    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0888    BB D2 00                  MOV         BX,offset L$378 
088B    B9 00 00                  MOV         CX,App_DATA2 
088E    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0891    84 C0                     TEST        AL,AL 
0893    74 09                     JE          L$61 
0895    36 80 0E 01 00 01         OR          byte ptr SS:AppConfig far App::config+0x1,0x01 
089B    E9 7F 01                  JMP         L$73 
089E                          L$61:
089E    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
08A1    8B 05                     MOV         AX,word ptr [DI] 
08A3    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
08A6    BB DC 00                  MOV         BX,offset L$379 
08A9    B9 00 00                  MOV         CX,App_DATA2 
08AC    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
08AF    84 C0                     TEST        AL,AL 
08B1    74 09                     JE          L$62 
08B3    36 80 0E 01 00 02         OR          byte ptr SS:AppConfig far App::config+0x1,0x02 
08B9    E9 61 01                  JMP         L$73 
08BC                          L$62:
08BC    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
08BF    8B 05                     MOV         AX,word ptr [DI] 
08C1    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
08C4    BB E6 00                  MOV         BX,offset L$380 
08C7    B9 00 00                  MOV         CX,App_DATA2 
08CA    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
08CD    84 C0                     TEST        AL,AL 
08CF    75 15                     JNE         L$63 
08D1    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
08D4    8B 05                     MOV         AX,word ptr [DI] 
08D6    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
08D9    BB EF 00                  MOV         BX,offset L$381 
08DC    B9 00 00                  MOV         CX,App_DATA2 
08DF    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
08E2    84 C0                     TEST        AL,AL 
08E4    74 09                     JE          L$64 
08E6                          L$63:
08E6    36 80 0E 01 00 10         OR          byte ptr SS:AppConfig far App::config+0x1,0x10 
08EC    E9 2E 01                  JMP         L$73 
08EF                          L$64:
08EF    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
08F2    8B 05                     MOV         AX,word ptr [DI] 
08F4    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
08F7    BB F7 00                  MOV         BX,offset L$382 
08FA    B9 00 00                  MOV         CX,App_DATA2 
08FD    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0900    84 C0                     TEST        AL,AL 
0902    75 15                     JNE         L$65 
0904    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0907    8B 05                     MOV         AX,word ptr [DI] 
0909    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
090C    BB 00 01                  MOV         BX,offset L$383 
090F    B9 00 00                  MOV         CX,App_DATA2 
0912    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0915    84 C0                     TEST        AL,AL 
0917    74 09                     JE          L$66 
0919                          L$65:
0919    36 80 26 01 00 EF         AND         byte ptr SS:AppConfig far App::config+0x1,0xef 
091F    E9 FB 00                  JMP         L$73 
0922                          L$66:
0922    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0925    8B 05                     MOV         AX,word ptr [DI] 
0927    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
092A    BB 08 01                  MOV         BX,offset L$384 
092D    B9 00 00                  MOV         CX,App_DATA2 
0930    9A 00 00 00 00            CALL        strstr_ 
0935    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0938    8B 0D                     MOV         CX,word ptr [DI] 
093A    8B 5D 02                  MOV         BX,word ptr 0x2[DI] 
093D    39 DA                     CMP         DX,BX 
093F    75 04                     JNE         L$67 
0941    39 C8                     CMP         AX,CX 
0943    74 1F                     JE          L$68 
0945                          L$67:
0945    89 C8                     MOV         AX,CX 
0947    89 DA                     MOV         DX,BX 
0949    BB 13 01                  MOV         BX,offset L$385 
094C    B9 00 00                  MOV         CX,App_DATA2 
094F    9A 00 00 00 00            CALL        strstr_ 
0954    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0957    8B 1D                     MOV         BX,word ptr [DI] 
0959    8B 4D 02                  MOV         CX,word ptr 0x2[DI] 
095C    39 CA                     CMP         DX,CX 
095E    75 2A                     JNE         L$69 
0960    39 D8                     CMP         AX,BX 
0962    75 26                     JNE         L$69 
0964                          L$68:
0964    8B 5E 74                  MOV         BX,word ptr 0x74[BP] 
0967    D1 E3                     SHL         BX,0x01 
0969    D1 E3                     SHL         BX,0x01 
096B    8E 9E 8A 00               MOV         DS,word ptr 0x8a[BP] 
096F    03 9E 88 00               ADD         BX,word ptr 0x88[BP] 
0973    8B 07                     MOV         AX,word ptr [BX] 
0975    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
0978    05 0A 00                  ADD         AX,0x000a 
097B    E8 00 00                  CALL        long unsigned far ParseByteSize( char const far * ) 
097E    36 A3 04 00               MOV         word ptr SS:AppConfig far App::config+0x4,AX 
0982    36 89 16 06 00            MOV         word ptr SS:AppConfig far App::config+0x6,DX 
0987    E9 93 00                  JMP         L$73 
098A                          L$69:
098A    89 D8                     MOV         AX,BX 
098C    89 CA                     MOV         DX,CX 
098E    BB 1E 01                  MOV         BX,offset L$386 
0991    B9 00 00                  MOV         CX,App_DATA2 
0994    9A 00 00 00 00            CALL        strstr_ 
0999    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
099C    8B 1D                     MOV         BX,word ptr [DI] 
099E    8B 4D 02                  MOV         CX,word ptr 0x2[DI] 
09A1    39 CA                     CMP         DX,CX 
09A3    75 04                     JNE         L$70 
09A5    39 D8                     CMP         AX,BX 
09A7    74 1F                     JE          L$71 
09A9                          L$70:
09A9    89 D8                     MOV         AX,BX 
09AB    89 CA                     MOV         DX,CX 
09AD    BB 29 01                  MOV         BX,offset L$387 
09B0    B9 00 00                  MOV         CX,App_DATA2 
09B3    9A 00 00 00 00            CALL        strstr_ 
09B8    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
09BB    8B 1D                     MOV         BX,word ptr [DI] 
09BD    8B 4D 02                  MOV         CX,word ptr 0x2[DI] 
09C0    39 CA                     CMP         DX,CX 
09C2    75 28                     JNE         L$72 
09C4    39 D8                     CMP         AX,BX 
09C6    75 24                     JNE         L$72 
09C8                          L$71:
09C8    8B 5E 74                  MOV         BX,word ptr 0x74[BP] 
09CB    D1 E3                     SHL         BX,0x01 
09CD    D1 E3                     SHL         BX,0x01 
09CF    8E 9E 8A 00               MOV         DS,word ptr 0x8a[BP] 
09D3    03 9E 88 00               ADD         BX,word ptr 0x88[BP] 
09D7    8B 07                     MOV         AX,word ptr [BX] 
09D9    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
09DC    05 0A 00                  ADD         AX,0x000a 
09DF    E8 00 00                  CALL        long unsigned far ParseByteSize( char const far * ) 
09E2    85 C0                     TEST        AX,AX 
09E4    74 37                     JE          L$73 
09E6    36 A3 02 00               MOV         word ptr SS:AppConfig far App::config+0x2,AX 
09EA    EB 31                     JMP         L$73 
09EC                          L$72:
09EC    89 D8                     MOV         AX,BX 
09EE    89 CA                     MOV         DX,CX 
09F0    BB 34 01                  MOV         BX,offset L$388 
09F3    B9 00 00                  MOV         CX,App_DATA2 
09F6    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
09F9    84 C0                     TEST        AL,AL 
09FB    74 20                     JE          L$73 
09FD    8B 5E 74                  MOV         BX,word ptr 0x74[BP] 
0A00    43                        INC         BX 
0A01    3B 5E 6A                  CMP         BX,word ptr 0x6a[BP] 
0A04    7D 17                     JGE         L$73 
0A06    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0A09    8B 45 04                  MOV         AX,word ptr 0x4[DI] 
0A0C    8B 55 06                  MOV         DX,word ptr 0x6[DI] 
0A0F    E8 00 00                  CALL        long unsigned far ParseByteSize( char const far * ) 
0A12    85 C0                     TEST        AX,AX 
0A14    74 07                     JE          L$73 
0A16    36 A3 02 00               MOV         word ptr SS:AppConfig far App::config+0x2,AX 
0A1A    89 5E 74                  MOV         word ptr 0x74[BP],BX 
0A1D                          L$73:
0A1D    FF 46 74                  INC         word ptr 0x74[BP] 
0A20                          L$74:
0A20    8B 46 74                  MOV         AX,word ptr 0x74[BP] 
0A23    3B 46 6A                  CMP         AX,word ptr 0x6a[BP] 
0A26    7C 03                     JL          L$75 
0A28    E9 EA FC                  JMP         L$48 
0A2B                          L$75:
0A2B    D1 E0                     SHL         AX,0x01 
0A2D    D1 E0                     SHL         AX,0x01 
0A2F    C5 BE 88 00               LDS         DI,dword ptr 0x88[BP] 
0A33    01 C7                     ADD         DI,AX 
0A35    C5 1D                     LDS         BX,dword ptr [DI] 
0A37    8A 07                     MOV         AL,byte ptr [BX] 
0A39    3C 2D                     CMP         AL,0x2d 
0A3B    75 03                     JNE         L$77 
0A3D                          L$76:
0A3D    E9 E6 FC                  JMP         L$49 
0A40                          L$77:
0A40    3C 2F                     CMP         AL,0x2f 
0A42    74 F9                     JE          L$76 
0A44    83 7E 50 00               CMP         word ptr 0x50[BP],0x0000 
0A48    75 D3                     JNE         L$73 
0A4A    83 7E 72 00               CMP         word ptr 0x72[BP],0x0000 
0A4E    75 CD                     JNE         L$73 
0A50    89 5E 72                  MOV         word ptr 0x72[BP],BX 
0A53    8C 5E 50                  MOV         word ptr 0x50[BP],DS 
0A56    EB C5                     JMP         L$73 
0A58                          L$78:
0A58    3D 00 40                  CMP         AX,0x4000 
0A5B    76 03                     JBE         L$79 
0A5D    BA 00 40                  MOV         DX,0x4000 
0A60                          L$79:
0A60    36 89 16 0E 00            MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0xe,DX 
0A65    B8 00 00                  MOV         AX,offset MemBlockAllocator far MemoryManager::pageBlockAllocator 
0A68    8C D2                     MOV         DX,SS 
0A6A    9A 00 00 00 00            CALL        void far MemBlockAllocator::Init() 
0A6F    36 A0 00 00               MOV         AL,byte ptr SS:AppConfig far App::config 
0A73    24 01                     AND         AL,0x01 
0A75    74 05                     JE          L$80 
0A77    9A 00 00 00 00            CALL        void far ImageDecoder::Allocate() 
0A7C                          L$80:
0A7C    9A 00 00 00 00            CALL        StylePool far & far StylePool::Get() 
0A81    9A 00 00 00 00            CALL        void far StylePool::Init() 
0A86    8D BC 22 1D               LEA         DI,0x1d22[SI] 
0A8A    89 F8                     MOV         AX,DI 
0A8C    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
0A8F    9A 00 00 00 00            CALL        void far AppInterface::Init() 
0A94    89 F0                     MOV         AX,SI 
0A96    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
0A99    9A 00 00 00 00            CALL        void far Page::Reset() 
0A9E    8D 84 E0 02               LEA         AX,0x2e0[SI] 
0AA2    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
0AA5    9A 00 00 00 00            CALL        void far PageRenderer::Init() 
0AAA    83 7E 50 00               CMP         word ptr 0x50[BP],0x0000 
0AAE    75 06                     JNE         L$81 
0AB0    83 7E 72 00               CMP         word ptr 0x72[BP],0x0000 
0AB4    74 17                     JE          L$82 
0AB6                          L$81:
0AB6    31 C0                     XOR         AX,AX 
0AB8    50                        PUSH        AX 
0AB9    50                        PUSH        AX 
0ABA    FF 76 50                  PUSH        word ptr 0x50[BP] 
0ABD    FF 76 72                  PUSH        word ptr 0x72[BP] 
0AC0    31 DB                     XOR         BX,BX 
0AC2    89 F0                     MOV         AX,SI 
0AC4    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
0AC7    0E                        PUSH        CS 
0AC8    E8 00 00                  CALL        void far App::OpenURL( HTTPRequest::RequestType, char const far *, HTTPOptions far * ) 
0ACB    EB 14                     JMP         L$83 
0ACD                          L$82:
0ACD    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
0AD0    8B 9C 22 1D               MOV         BX,word ptr 0x1d22[SI] 
0AD4    8B 8C 24 1D               MOV         CX,word ptr 0x1d24[SI] 
0AD8    89 F8                     MOV         AX,DI 
0ADA    8C DA                     MOV         DX,DS 
0ADC    9A 00 00 00 00            CALL        bool far AppInterface::FocusNode( Node far * ) 
0AE1                          L$83:
0AE1    C6 46 7A 01               MOV         byte ptr 0x7a[BP],0x01 
0AE5                          L$84:
0AE5    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
0AE8    80 BC 18 24 00            CMP         byte ptr 0x2418[SI],0x00 
0AED    74 56                     JE          L$86 
0AEF    9A 00 00 00 00            CALL        void far Platform::Update() 
0AF4    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
0AF9    C4 3F                     LES         DI,dword ptr [BX] 
0AFB    89 D8                     MOV         AX,BX 
0AFD    8C DA                     MOV         DX,DS 
0AFF    26 FF 5D 28               CALL        dword ptr ES:0x28[DI] 
0B03    8D 84 E0 1F               LEA         AX,0x1fe0[SI] 
0B07    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
0B0A    0E                        PUSH        CS 
0B0B    E8 00 00                  CALL        bool far LoadTask::HasContent() 
0B0E    84 C0                     TEST        AL,AL 
0B10    74 5E                     JE          L$89 
0B12    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
0B15    80 BC 10 24 00            CMP         byte ptr 0x2410[SI],0x00 
0B1A    74 57                     JE          L$90 
0B1C    8C DA                     MOV         DX,DS 
0B1E    8D BC 22 1D               LEA         DI,0x1d22[SI] 
0B22    8B 9C EA 21               MOV         BX,word ptr 0x21ea[SI] 
0B26    8B 84 EC 21               MOV         AX,word ptr 0x21ec[SI] 
0B2A    85 C0                     TEST        AX,AX 
0B2C    75 04                     JNE         L$85 
0B2E    85 DB                     TEST        BX,BX 
0B30    74 16                     JE          L$87 
0B32                          L$85:
0B32    31 C0                     XOR         AX,AX 
0B34    50                        PUSH        AX 
0B35    BB CF 04                  MOV         BX,offset L$389 
0B38    B9 00 00                  MOV         CX,App_DATA2 
0B3B    89 F8                     MOV         AX,DI 
0B3D    9A 00 00 00 00            CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
0B42    E9 EA 00                  JMP         L$95 
0B45                          L$86:
0B45    E9 BB 07                  JMP         L$162 
0B48                          L$87:
0B48    80 BC 11 24 00            CMP         byte ptr 0x2411[SI],0x00 
0B4D    74 41                     JE          L$93 
0B4F    80 BC E0 21 01            CMP         byte ptr 0x21e0[SI],0x01 
0B54    75 20                     JNE         L$91 
0B56    8B 84 E2 21               MOV         AX,word ptr 0x21e2[SI] 
0B5A    8B 94 E4 21               MOV         DX,word ptr 0x21e4[SI] 
0B5E    85 D2                     TEST        DX,DX 
0B60    75 04                     JNE         L$88 
0B62    85 C0                     TEST        AX,AX 
0B64    74 10                     JE          L$91 
0B66                          L$88:
0B66    89 F0                     MOV         AX,SI 
0B68    8C DA                     MOV         DX,DS 
0B6A    0E                        PUSH        CS 
0B6B    E8 00 00                  CALL        void far App::ShowRequestedDownloadDialogPage() 
0B6E    EB 15                     JMP         L$92 
0B70                          L$89:
0B70    E9 80 03                  JMP         L$125 
0B73                          L$90:
0B73    E9 C1 00                  JMP         L$96 
0B76                          L$91:
0B76    BB E6 04                  MOV         BX,offset L$390 
0B79    B9 00 00                  MOV         CX,App_DATA2 
0B7C    89 F0                     MOV         AX,SI 
0B7E    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
0B81    0E                        PUSH        CS 
0B82    E8 00 00                  CALL        void far App::ShowErrorPage( char const far * ) 
0B85                          L$92:
0B85    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
0B88    C6 84 11 24 00            MOV         byte ptr 0x2411[SI],0x00 
0B8D    E9 9F 00                  JMP         L$95 
0B90                          L$93:
0B90    89 F0                     MOV         AX,SI 
0B92    0E                        PUSH        CS 
0B93    E8 00 00                  CALL        void far App::ResetPage() 
0B96    8D 84 E0 1F               LEA         AX,0x1fe0[SI] 
0B9A    89 46 56                  MOV         word ptr 0x56[BP],AX 
0B9D    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
0BA0    0E                        PUSH        CS 
0BA1    E8 00 00                  CALL        char const far * far LoadTask::GetURL() 
0BA4    8D 5C 42                  LEA         BX,0x42[SI] 
0BA7    89 5E 5A                  MOV         word ptr 0x5a[BP],BX 
0BAA    89 C3                     MOV         BX,AX 
0BAC    89 D1                     MOV         CX,DX 
0BAE    8B 46 5A                  MOV         AX,word ptr 0x5a[BP] 
0BB1    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
0BB4    9A 00 00 00 00            CALL        strcpy_ 
0BB9    8B 5E 5A                  MOV         BX,word ptr 0x5a[BP] 
0BBC    8B 4E 78                  MOV         CX,word ptr 0x78[BP] 
0BBF    89 F8                     MOV         AX,DI 
0BC1    89 CA                     MOV         DX,CX 
0BC3    9A 00 00 00 00            CALL        void far AppInterface::UpdateAddressBar( URL const far & ) 
0BC8    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
0BCB    8B 84 5A 02               MOV         AX,word ptr 0x25a[SI] 
0BCF    8B 94 5C 02               MOV         DX,word ptr 0x25c[SI] 
0BD3    89 84 14 24               MOV         word ptr 0x2414[SI],AX 
0BD7    89 94 16 24               MOV         word ptr 0x2416[SI],DX 
0BDB    31 C0                     XOR         AX,AX 
0BDD    50                        PUSH        AX 
0BDE    BB 11 05                  MOV         BX,offset L$391 
0BE1    B9 00 00                  MOV         CX,App_DATA2 
0BE4    89 F8                     MOV         AX,DI 
0BE6    8C DA                     MOV         DX,DS 
0BE8    9A 00 00 00 00            CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
0BED    8B 46 56                  MOV         AX,word ptr 0x56[BP] 
0BF0    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
0BF3    0E                        PUSH        CS 
0BF4    E8 00 00                  CALL        char const far * far LoadTask::GetContentType() 
0BF7    8D BC F0 12               LEA         DI,0x12f0[SI] 
0BFB    89 C3                     MOV         BX,AX 
0BFD    89 D1                     MOV         CX,DX 
0BFF    89 F8                     MOV         AX,DI 
0C01    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
0C04    9A 00 00 00 00            CALL        bool far HTMLParser::SetContentType( char const far * ) 
0C09    84 C0                     TEST        AL,AL 
0C0B    75 22                     JNE         L$95 
0C0D    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
0C10    80 BC E0 21 01            CMP         byte ptr 0x21e0[SI],0x01 
0C15    75 0A                     JNE         L$94 
0C17    89 F0                     MOV         AX,SI 
0C19    8C DA                     MOV         DX,DS 
0C1B    0E                        PUSH        CS 
0C1C    E8 00 00                  CALL        void far App::ShowDownloadDialogPage() 
0C1F    EB 0E                     JMP         L$95 
0C21                          L$94:
0C21    BB 29 05                  MOV         BX,offset L$392 
0C24    B9 00 00                  MOV         CX,App_DATA2 
0C27    89 F0                     MOV         AX,SI 
0C29    8C DA                     MOV         DX,DS 
0C2B    0E                        PUSH        CS 
0C2C    E8 00 00                  CALL        void far App::ShowErrorPage( char const far * ) 
0C2F                          L$95:
0C2F    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
0C32    C6 84 10 24 00            MOV         byte ptr 0x2410[SI],0x00 
0C37                          L$96:
0C37    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
0C3B    D0 E8                     SHR         AL,0x01 
0C3D    24 01                     AND         AL,0x01 
0C3F    74 1F                     JE          L$97 
0C41    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
0C44    8B 94 EA 21               MOV         DX,word ptr 0x21ea[SI] 
0C48    8B 84 EC 21               MOV         AX,word ptr 0x21ec[SI] 
0C4C    85 C0                     TEST        AX,AX 
0C4E    75 10                     JNE         L$97 
0C50    85 D2                     TEST        DX,DX 
0C52    75 0C                     JNE         L$97 
0C54    8A 84 E0 21               MOV         AL,byte ptr 0x21e0[SI] 
0C58    3C 01                     CMP         AL,0x01 
0C5A    75 04                     JNE         L$97 
0C5C    88 C3                     MOV         BL,AL 
0C5E    EB 02                     JMP         L$98 
0C60                          L$97:
0C60    30 DB                     XOR         BL,BL 
0C62                          L$98:
0C62    9A 00 00 00 00            CALL        clock_ 
0C67    05 C8 00                  ADD         AX,0x00c8 
0C6A    89 46 5E                  MOV         word ptr 0x5e[BP],AX 
0C6D    83 D2 00                  ADC         DX,0x0000 
0C70    89 56 66                  MOV         word ptr 0x66[BP],DX 
0C73    31 C0                     XOR         AX,AX 
0C75    89 46 68                  MOV         word ptr 0x68[BP],AX 
0C78    89 46 70                  MOV         word ptr 0x70[BP],AX 
0C7B    31 FF                     XOR         DI,DI 
0C7D    84 DB                     TEST        BL,BL 
0C7F    74 03                     JE          L$99 
0C81    E8 00 00                  CALL        void far PumpNetwork() 
0C84                          L$99:
0C84    B8 00 02                  MOV         AX,0x0200 
0C87    50                        PUSH        AX 
0C88    8D 84 32 26               LEA         AX,0x2632[SI] 
0C8C    89 46 4E                  MOV         word ptr 0x4e[BP],AX 
0C8F    8D 84 E0 1F               LEA         AX,0x1fe0[SI] 
0C93    89 46 64                  MOV         word ptr 0x64[BP],AX 
0C96    8B 5E 4E                  MOV         BX,word ptr 0x4e[BP] 
0C99    8B 4E 78                  MOV         CX,word ptr 0x78[BP] 
0C9C    89 CA                     MOV         DX,CX 
0C9E    0E                        PUSH        CS 
0C9F    E8 00 00                  CALL        int unsigned far LoadTask::GetContent( char far *, int unsigned ) 
0CA2    89 46 6E                  MOV         word ptr 0x6e[BP],AX 
0CA5    85 C0                     TEST        AX,AX 
0CA7    75 03                     JNE         L$100 
0CA9    E9 4A 01                  JMP         L$114 
0CAC                          L$100:
0CAC    01 46 68                  ADD         word ptr 0x68[BP],AX 
0CAF    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
0CB2    8B 9C EA 21               MOV         BX,word ptr 0x21ea[SI] 
0CB6    8B 94 EC 21               MOV         DX,word ptr 0x21ec[SI] 
0CBA    85 D2                     TEST        DX,DX 
0CBC    75 07                     JNE         L$101 
0CBE    85 DB                     TEST        BX,BX 
0CC0    75 03                     JNE         L$101 
0CC2    E9 71 00                  JMP         L$104 
0CC5                          L$101:
0CC5    8B 84 24 26               MOV         AX,word ptr 0x2624[SI] 
0CC9    0B 84 22 26               OR          AX,word ptr 0x2622[SI] 
0CCD    75 10                     JNE         L$102 
0CCF    9A 00 00 00 00            CALL        clock_ 
0CD4    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
0CD7    89 84 22 26               MOV         word ptr 0x2622[SI],AX 
0CDB    89 94 24 26               MOV         word ptr 0x2624[SI],DX 
0CDF                          L$102:
0CDF    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
0CE2    FF B4 EC 21               PUSH        word ptr 0x21ec[SI] 
0CE6    FF B4 EA 21               PUSH        word ptr 0x21ea[SI] 
0CEA    8D 84 32 26               LEA         AX,0x2632[SI] 
0CEE    8B 4E 6E                  MOV         CX,word ptr 0x6e[BP] 
0CF1    BB 01 00                  MOV         BX,0x0001 
0CF4    8C DA                     MOV         DX,DS 
0CF6    9A 00 00 00 00            CALL        fwrite_ 
0CFB    31 C0                     XOR         AX,AX 
0CFD    8B 56 6E                  MOV         DX,word ptr 0x6e[BP] 
0D00    01 56 70                  ADD         word ptr 0x70[BP],DX 
0D03    11 C7                     ADC         DI,AX 
0D05    36 A1 06 00               MOV         AX,word ptr SS:AppConfig far App::config+0x6 
0D09    36 0B 06 04 00            OR          AX,word ptr SS:AppConfig far App::config+0x4 
0D0E    74 5C                     JE          L$107 
0D10    36 A1 06 00               MOV         AX,word ptr SS:AppConfig far App::config+0x6 
0D14    39 C7                     CMP         DI,AX 
0D16    77 0C                     JA          L$103 
0D18    75 52                     JNE         L$107 
0D1A    8B 46 70                  MOV         AX,word ptr 0x70[BP] 
0D1D    36 3B 06 04 00            CMP         AX,word ptr SS:AppConfig far App::config+0x4 
0D22    72 48                     JB          L$107 
0D24                          L$103:
0D24    89 F0                     MOV         AX,SI 
0D26    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
0D29    0E                        PUSH        CS 
0D2A    E8 00 00                  CALL        void far App::PumpBulkTransfer() 
0D2D    C7 46 70 00 00            MOV         word ptr 0x70[BP],0x0000 
0D32    31 FF                     XOR         DI,DI 
0D34    EB 36                     JMP         L$107 
0D36                          L$104:
0D36    8B 9C E6 21               MOV         BX,word ptr 0x21e6[SI] 
0D3A    8B 94 E8 21               MOV         DX,word ptr 0x21e8[SI] 
0D3E    85 D2                     TEST        DX,DX 
0D40    75 04                     JNE         L$105 
0D42    85 DB                     TEST        BX,BX 
0D44    74 11                     JE          L$106 
0D46                          L$105:
0D46    52                        PUSH        DX 
0D47    53                        PUSH        BX 
0D48    89 C1                     MOV         CX,AX 
0D4A    BB 01 00                  MOV         BX,0x0001 
0D4D    8B 46 4E                  MOV         AX,word ptr 0x4e[BP] 
0D50    8C DA                     MOV         DX,DS 
0D52    9A 00 00 00 00            CALL        fwrite_ 
0D57                          L$106:
0D57    FF 76 6E                  PUSH        word ptr 0x6e[BP] 
0D5A    8D 9C 32 26               LEA         BX,0x2632[SI] 
0D5E    8D 84 F0 12               LEA         AX,0x12f0[SI] 
0D62    8B 4E 78                  MOV         CX,word ptr 0x78[BP] 
0D65    89 CA                     MOV         DX,CX 
0D67    9A 00 00 00 00            CALL        void far HTMLParser::Parse( char far *, int unsigned ) 
0D6C                          L$107:
0D6C    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
0D6F    8B 84 EA 21               MOV         AX,word ptr 0x21ea[SI] 
0D73    8B 94 EC 21               MOV         DX,word ptr 0x21ec[SI] 
0D77    85 D2                     TEST        DX,DX 
0D79    75 07                     JNE         L$108 
0D7B    85 C0                     TEST        AX,AX 
0D7D    75 03                     JNE         L$108 
0D7F    E8 00 00                  CALL        void far PumpNetwork() 
0D82                          L$108:
0D82    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
0D87    C4 0F                     LES         CX,dword ptr [BX] 
0D89    89 D8                     MOV         AX,BX 
0D8B    8C DA                     MOV         DX,DS 
0D8D    89 CB                     MOV         BX,CX 
0D8F    26 FF 5F 28               CALL        dword ptr ES:0x28[BX] 
0D93    9A 00 00 00 00            CALL        clock_ 
0D98    3B 56 66                  CMP         DX,word ptr 0x66[BP] 
0D9B    72 07                     JB          L$109 
0D9D    75 1D                     JNE         L$110 
0D9F    3B 46 5E                  CMP         AX,word ptr 0x5e[BP] 
0DA2    73 18                     JAE         L$110 
0DA4                          L$109:
0DA4    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
0DA9    C4 0F                     LES         CX,dword ptr [BX] 
0DAB    89 D8                     MOV         AX,BX 
0DAD    8C DA                     MOV         DX,DS 
0DAF    89 CB                     MOV         BX,CX 
0DB1    26 FF 5F 30               CALL        dword ptr ES:0x30[BX] 
0DB5    84 C0                     TEST        AL,AL 
0DB7    75 03                     JNE         L$110 
0DB9    E9 C8 FE                  JMP         L$99 
0DBC                          L$110:
0DBC    83 7E 68 00               CMP         word ptr 0x68[BP],0x0000 
0DC0    74 31                     JE          L$113 
0DC2    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
0DC5    80 BC E0 21 01            CMP         byte ptr 0x21e0[SI],0x01 
0DCA    75 27                     JNE         L$113 
0DCC    8B 94 EA 21               MOV         DX,word ptr 0x21ea[SI] 
0DD0    8B 84 EC 21               MOV         AX,word ptr 0x21ec[SI] 
0DD4    85 C0                     TEST        AX,AX 
0DD6    75 04                     JNE         L$111 
0DD8    85 D2                     TEST        DX,DX 
0DDA    74 6A                     JE          L$117 
0DDC                          L$111:
0DDC    8D 84 E0 1F               LEA         AX,0x1fe0[SI] 
0DE0    8C DA                     MOV         DX,DS 
0DE2    0E                        PUSH        CS 
0DE3    E8 00 00                  CALL        bool far LoadTask::IsDownloadComplete() 
0DE6    84 C0                     TEST        AL,AL 
0DE8    74 5C                     JE          L$117 
0DEA                          L$112:
0DEA    89 F0                     MOV         AX,SI 
0DEC    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
0DEF    0E                        PUSH        CS 
0DF0    E8 00 00                  CALL        void far App::FinishFileDownload() 
0DF3                          L$113:
0DF3    E9 01 02                  JMP         L$140 
0DF6                          L$114:
0DF6    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
0DF9    8B 94 EA 21               MOV         DX,word ptr 0x21ea[SI] 
0DFD    8B 84 EC 21               MOV         AX,word ptr 0x21ec[SI] 
0E01    85 C0                     TEST        AX,AX 
0E03    75 04                     JNE         L$115 
0E05    85 D2                     TEST        DX,DX 
0E07    74 18                     JE          L$116 
0E09                          L$115:
0E09    8B 46 64                  MOV         AX,word ptr 0x64[BP] 
0E0C    8C DA                     MOV         DX,DS 
0E0E    0E                        PUSH        CS 
0E0F    E8 00 00                  CALL        bool far LoadTask::IsDownloadComplete() 
0E12    84 C0                     TEST        AL,AL 
0E14    74 0B                     JE          L$116 
0E16    89 F0                     MOV         AX,SI 
0E18    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
0E1B    0E                        PUSH        CS 
0E1C    E8 00 00                  CALL        void far App::FinishFileDownload() 
0E1F    EB 9B                     JMP         L$110 
0E21                          L$116:
0E21    31 C0                     XOR         AX,AX 
0E23    50                        PUSH        AX 
0E24    8D 84 2A 26               LEA         AX,0x262a[SI] 
0E28    FF 76 78                  PUSH        word ptr 0x78[BP] 
0E2B    50                        PUSH        AX 
0E2C    8D 84 E0 1F               LEA         AX,0x1fe0[SI] 
0E30    FF 76 78                  PUSH        word ptr 0x78[BP] 
0E33    50                        PUSH        AX 
0E34    BB 8F 05                  MOV         BX,offset L$393 
0E37    B9 00 00                  MOV         CX,App_DATA2 
0E3A    89 F0                     MOV         AX,SI 
0E3C    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
0E3F    0E                        PUSH        CS 
0E40    E8 00 00                  CALL        void far App::HandleEmptyRead( char const far *, LoadTask far &, long unsigned far &, bool ) 
0E43    E9 76 FF                  JMP         L$110 
0E46                          L$117:
0E46    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
0E49    8B 84 EA 21               MOV         AX,word ptr 0x21ea[SI] 
0E4D    8B 94 EC 21               MOV         DX,word ptr 0x21ec[SI] 
0E51    85 D2                     TEST        DX,DX 
0E53    75 2A                     JNE         L$119 
0E55    85 C0                     TEST        AX,AX 
0E57    75 26                     JNE         L$119 
0E59    8D 84 E0 1F               LEA         AX,0x1fe0[SI] 
0E5D    8C DA                     MOV         DX,DS 
0E5F    0E                        PUSH        CS 
0E60    E8 00 00                  CALL        bool far LoadTask::IsDownloadComplete() 
0E63    84 C0                     TEST        AL,AL 
0E65    74 18                     JE          L$119 
0E67    31 C0                     XOR         AX,AX 
0E69    50                        PUSH        AX 
0E6A    8D 84 22 1D               LEA         AX,0x1d22[SI] 
0E6E    BB C1 05                  MOV         BX,offset L$394 
0E71    B9 00 00                  MOV         CX,App_DATA2 
0E74                          L$118:
0E74    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
0E77    9A 00 00 00 00            CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
0E7C    E9 78 01                  JMP         L$140 
0E7F                          L$119:
0E7F    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
0E82    8B 94 EA 21               MOV         DX,word ptr 0x21ea[SI] 
0E86    8B 84 EC 21               MOV         AX,word ptr 0x21ec[SI] 
0E8A    85 C0                     TEST        AX,AX 
0E8C    75 04                     JNE         L$120 
0E8E    85 D2                     TEST        DX,DX 
0E90    74 3A                     JE          L$123 
0E92                          L$120:
0E92    8B 84 24 26               MOV         AX,word ptr 0x2624[SI] 
0E96    0B 84 22 26               OR          AX,word ptr 0x2622[SI] 
0E9A    74 0A                     JE          L$121 
0E9C    8B BC 22 26               MOV         DI,word ptr 0x2622[SI] 
0EA0    8B 9C 24 26               MOV         BX,word ptr 0x2624[SI] 
0EA4    EB 08                     JMP         L$122 
0EA6                          L$121:
0EA6    8B BC 1E 26               MOV         DI,word ptr 0x261e[SI] 
0EAA    8B 9C 20 26               MOV         BX,word ptr 0x2620[SI] 
0EAE                          L$122:
0EAE    9A 00 00 00 00            CALL        clock_ 
0EB3    52                        PUSH        DX 
0EB4    50                        PUSH        AX 
0EB5    53                        PUSH        BX 
0EB6    57                        PUSH        DI 
0EB7    8D 84 E0 1F               LEA         AX,0x1fe0[SI] 
0EBB    FF 76 78                  PUSH        word ptr 0x78[BP] 
0EBE    50                        PUSH        AX 
0EBF    BB 60 00                  MOV         BX,0x0060 
0EC2    8C D2                     MOV         DX,SS 
0EC4    8D 46 AE                  LEA         AX,-0x52[BP] 
0EC7    E8 00 00                  CALL        void far FormatDownloadProgress( char far *, int, LoadTask far &, long unsigned, long unsigned ) 
0ECA    EB 19                     JMP         L$124 
0ECC                          L$123:
0ECC    8D 84 E0 1F               LEA         AX,0x1fe0[SI] 
0ED0    1E                        PUSH        DS 
0ED1    50                        PUSH        AX 
0ED2    B8 00 00                  MOV         AX,App_DATA2 
0ED5    50                        PUSH        AX 
0ED6    B8 D2 05                  MOV         AX,offset L$395 
0ED9    50                        PUSH        AX 
0EDA    BB 60 00                  MOV         BX,0x0060 
0EDD    8C D2                     MOV         DX,SS 
0EDF    8D 46 AE                  LEA         AX,-0x52[BP] 
0EE2    E8 00 00                  CALL        void far FormatLoadProgress( char far *, int, char const far *, LoadTask far & ) 
0EE5                          L$124:
0EE5    31 C0                     XOR         AX,AX 
0EE7    50                        PUSH        AX 
0EE8    8D 84 22 1D               LEA         AX,0x1d22[SI] 
0EEC    8C D1                     MOV         CX,SS 
0EEE    8D 5E AE                  LEA         BX,-0x52[BP] 
0EF1    EB 81                     JMP         L$118 
0EF3                          L$125:
0EF3    8D 84 E0 1F               LEA         AX,0x1fe0[SI] 
0EF7    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
0EFA    80 BC 10 24 00            CMP         byte ptr 0x2410[SI],0x00 
0EFF    74 63                     JE          L$131 
0F01    80 BC E0 21 01            CMP         byte ptr 0x21e0[SI],0x01 
0F06    75 5E                     JNE         L$132 
0F08    8B 94 E2 21               MOV         DX,word ptr 0x21e2[SI] 
0F0C    8B 84 E4 21               MOV         AX,word ptr 0x21e4[SI] 
0F10    85 C0                     TEST        AX,AX 
0F12    75 37                     JNE         L$130 
0F14    85 D2                     TEST        DX,DX 
0F16    75 33                     JNE         L$130 
0F18    36 C5 1E 00 00            LDS         BX,dword ptr SS:NetworkDriver far * far Platform::network 
0F1D    C4 3F                     LES         DI,dword ptr [BX] 
0F1F    89 D8                     MOV         AX,BX 
0F21    8C DA                     MOV         DX,DS 
0F23    26 FF 5D 14               CALL        dword ptr ES:0x14[DI] 
0F27    84 C0                     TEST        AL,AL 
0F29    74 05                     JE          L$126 
0F2B    BB 27 06                  MOV         BX,offset L$396 
0F2E    EB 03                     JMP         L$127 
0F30                          L$126:
0F30    BB 46 06                  MOV         BX,offset L$397 
0F33                          L$127:
0F33    B9 00 00                  MOV         CX,App_DATA2 
0F36                          L$128:
0F36    89 F0                     MOV         AX,SI 
0F38    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
0F3B    0E                        PUSH        CS 
0F3C    E8 00 00                  CALL        void far App::ShowErrorPage( char const far * ) 
0F3F                          L$129:
0F3F    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
0F42    C7 84 10 24 00 00         MOV         word ptr 0x2410[SI],0x0000 
0F48    E9 AC 00                  JMP         L$140 
0F4B                          L$130:
0F4B    89 D3                     MOV         BX,DX 
0F4D    8E D8                     MOV         DS,AX 
0F4F    8A 07                     MOV         AL,byte ptr [BX] 
0F51    3C 04                     CMP         AL,0x04 
0F53    75 13                     JNE         L$133 
0F55    89 D0                     MOV         AX,DX 
0F57    8C DA                     MOV         DX,DS 
0F59    9A 00 00 00 00            CALL        char const far * far HTTPRequest::GetStatusString() 
0F5E    89 C3                     MOV         BX,AX 
0F60    89 D1                     MOV         CX,DX 
0F62    EB D2                     JMP         L$128 
0F64                          L$131:
0F64    EB 5D                     JMP         L$136 
0F66                          L$132:
0F66    EB 27                     JMP         L$135 
0F68                          L$133:
0F68    3C 05                     CMP         AL,0x05 
0F6A    75 0B                     JNE         L$134 
0F6C    89 F0                     MOV         AX,SI 
0F6E    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
0F71    0E                        PUSH        CS 
0F72    E8 00 00                  CALL        void far App::ShowNoHTTPSPage() 
0F75    EB C8                     JMP         L$129 
0F77                          L$134:
0F77    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
0F7A    80 BC 11 24 00            CMP         byte ptr 0x2411[SI],0x00 
0F7F    74 5F                     JE          L$138 
0F81    3C 03                     CMP         AL,0x03 
0F83    75 5B                     JNE         L$138 
0F85    89 F0                     MOV         AX,SI 
0F87    8C DA                     MOV         DX,DS 
0F89    0E                        PUSH        CS 
0F8A    E8 00 00                  CALL        void far App::ShowRequestedDownloadDialogPage() 
0F8D    EB B0                     JMP         L$129 
0F8F                          L$135:
0F8F    80 BC E0 21 00            CMP         byte ptr 0x21e0[SI],0x00 
0F94    75 61                     JNE         L$140 
0F96    8C DA                     MOV         DX,DS 
0F98    0E                        PUSH        CS 
0F99    E8 00 00                  CALL        char const far * far LoadTask::GetURL() 
0F9C    89 C3                     MOV         BX,AX 
0F9E    89 D1                     MOV         CX,DX 
0FA0    8C D2                     MOV         DX,SS 
0FA2    8D 86 AE FD               LEA         AX,-0x252[BP] 
0FA6    9A 00 00 00 00            CALL        strcpy_ 
0FAB    8D 84 22 1D               LEA         AX,0x1d22[SI] 
0FAF    8C D1                     MOV         CX,SS 
0FB1    8D 9E AE FD               LEA         BX,-0x252[BP] 
0FB5    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
0FB8    9A 00 00 00 00            CALL        void far AppInterface::UpdateAddressBar( URL const far & ) 
0FBD    BB 65 06                  MOV         BX,offset L$398 
0FC0    E9 70 FF                  JMP         L$127 
0FC3                          L$136:
0FC3    8B 9C EA 21               MOV         BX,word ptr 0x21ea[SI] 
0FC7    8B 94 EC 21               MOV         DX,word ptr 0x21ec[SI] 
0FCB    85 D2                     TEST        DX,DX 
0FCD    75 04                     JNE         L$137 
0FCF    85 DB                     TEST        BX,BX 
0FD1    74 0F                     JE          L$139 
0FD3                          L$137:
0FD3    8C DA                     MOV         DX,DS 
0FD5    0E                        PUSH        CS 
0FD6    E8 00 00                  CALL        bool far LoadTask::IsBusy() 
0FD9    84 C0                     TEST        AL,AL 
0FDB    75 1A                     JNE         L$140 
0FDD    E9 0A FE                  JMP         L$112 
0FE0                          L$138:
0FE0    EB 15                     JMP         L$140 
0FE2                          L$139:
0FE2    8D 9C F0 12               LEA         BX,0x12f0[SI] 
0FE6    80 7F 04 05               CMP         byte ptr 0x4[BX],0x05 
0FEA    74 0B                     JE          L$140 
0FEC    8D 84 F0 12               LEA         AX,0x12f0[SI] 
0FF0    8C DA                     MOV         DX,DS 
0FF2    9A 00 00 00 00            CALL        void far HTMLParser::Finish() 
0FF7                          L$140:
0FF7    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
0FFA    80 BC 12 24 00            CMP         byte ptr 0x2412[SI],0x00 
0FFF    74 1A                     JE          L$141 
1001    8B 94 EA 21               MOV         DX,word ptr 0x21ea[SI] 
1005    8B 84 EC 21               MOV         AX,word ptr 0x21ec[SI] 
1009    85 C0                     TEST        AX,AX 
100B    75 0E                     JNE         L$141 
100D    85 D2                     TEST        DX,DX 
100F    75 0A                     JNE         L$141 
1011    31 DB                     XOR         BX,BX 
1013    89 F0                     MOV         AX,SI 
1015    8C DA                     MOV         DX,DS 
1017    0E                        PUSH        CS 
1018    E8 00 00                  CALL        void far App::SetBulkTransferActive( bool ) 
101B                          L$141:
101B    8D 84 F8 21               LEA         AX,0x21f8[SI] 
101F    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
1022    0E                        PUSH        CS 
1023    E8 00 00                  CALL        bool far LoadTask::HasContent() 
1026    84 C0                     TEST        AL,AL 
1028    75 03                     JNE         L$142 
102A    E9 6B 01                  JMP         L$155 
102D                          L$142:
102D    9A 00 00 00 00            CALL        clock_ 
1032    05 C8 00                  ADD         AX,0x00c8 
1035    89 46 54                  MOV         word ptr 0x54[BP],AX 
1038    83 D2 00                  ADC         DX,0x0000 
103B    89 56 60                  MOV         word ptr 0x60[BP],DX 
103E    C7 46 6C 00 00            MOV         word ptr 0x6c[BP],0x0000 
1043                          L$143:
1043    B8 00 02                  MOV         AX,0x0200 
1046    50                        PUSH        AX 
1047    8D 84 32 26               LEA         AX,0x2632[SI] 
104B    89 46 52                  MOV         word ptr 0x52[BP],AX 
104E    8D BC F8 21               LEA         DI,0x21f8[SI] 
1052    89 C3                     MOV         BX,AX 
1054    8B 4E 78                  MOV         CX,word ptr 0x78[BP] 
1057    89 F8                     MOV         AX,DI 
1059    89 CA                     MOV         DX,CX 
105B    0E                        PUSH        CS 
105C    E8 00 00                  CALL        int unsigned far LoadTask::GetContent( char far *, int unsigned ) 
105F    89 C2                     MOV         DX,AX 
1061    85 C0                     TEST        AX,AX 
1063    74 56                     JE          L$144 
1065    01 46 6C                  ADD         word ptr 0x6c[BP],AX 
1068    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
106B    C4 8C 14 24               LES         CX,dword ptr 0x2414[SI] 
106F    89 CB                     MOV         BX,CX 
1071    26 8A 47 02               MOV         AL,byte ptr ES:0x2[BX] 
1075    24 7F                     AND         AL,0x7f 
1077    34 C0                     XOR         AL,0xc0 
1079    04 40                     ADD         AL,0x40 
107B    98                        CBW         
107C    89 C3                     MOV         BX,AX 
107E    D1 E3                     SHL         BX,0x01 
1080    D1 E3                     SHL         BX,0x01 
1082    36 C5 BF 00 00            LDS         DI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
1087    8B 1D                     MOV         BX,word ptr [DI] 
1089    89 5E 58                  MOV         word ptr 0x58[BP],BX 
108C    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
108F    89 46 56                  MOV         word ptr 0x56[BP],AX 
1092    52                        PUSH        DX 
1093    FF 76 78                  PUSH        word ptr 0x78[BP] 
1096    FF 76 52                  PUSH        word ptr 0x52[BP] 
1099    89 CB                     MOV         BX,CX 
109B    8C C1                     MOV         CX,ES 
109D    89 F8                     MOV         AX,DI 
109F    8C DA                     MOV         DX,DS 
10A1    8E 5E 56                  MOV         DS,word ptr 0x56[BP] 
10A4    8B 7E 58                  MOV         DI,word ptr 0x58[BP] 
10A7    FF 5D 24                  CALL        dword ptr 0x24[DI] 
10AA    84 C0                     TEST        AL,AL 
10AC    75 2E                     JNE         L$145 
10AE    8D 84 F8 21               LEA         AX,0x21f8[SI] 
10B2    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
10B5    0E                        PUSH        CS 
10B6    E8 00 00                  CALL        void far LoadTask::Stop() 
10B9    EB 21                     JMP         L$145 
10BB                          L$144:
10BB    B8 01 00                  MOV         AX,0x0001 
10BE    50                        PUSH        AX 
10BF    8D 84 2E 26               LEA         AX,0x262e[SI] 
10C3    FF 76 78                  PUSH        word ptr 0x78[BP] 
10C6    50                        PUSH        AX 
10C7    FF 76 78                  PUSH        word ptr 0x78[BP] 
10CA    57                        PUSH        DI 
10CB    BB 45 07                  MOV         BX,offset L$399 
10CE    B9 00 00                  MOV         CX,App_DATA2 
10D1    89 F0                     MOV         AX,SI 
10D3    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
10D6    0E                        PUSH        CS 
10D7    E8 00 00                  CALL        void far App::HandleEmptyRead( char const far *, LoadTask far &, long unsigned far &, bool ) 
10DA    EB 39                     JMP         L$147 
10DC                          L$145:
10DC    E8 00 00                  CALL        void far PumpNetwork() 
10DF    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
10E4    C4 3F                     LES         DI,dword ptr [BX] 
10E6    89 D8                     MOV         AX,BX 
10E8    8C DA                     MOV         DX,DS 
10EA    26 FF 5D 28               CALL        dword ptr ES:0x28[DI] 
10EE    9A 00 00 00 00            CALL        clock_ 
10F3    3B 56 60                  CMP         DX,word ptr 0x60[BP] 
10F6    72 07                     JB          L$146 
10F8    75 1B                     JNE         L$147 
10FA    3B 46 54                  CMP         AX,word ptr 0x54[BP] 
10FD    73 16                     JAE         L$147 
10FF                          L$146:
10FF    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
1104    C4 3F                     LES         DI,dword ptr [BX] 
1106    89 D8                     MOV         AX,BX 
1108    8C DA                     MOV         DX,DS 
110A    26 FF 5D 30               CALL        dword ptr ES:0x30[DI] 
110E    84 C0                     TEST        AL,AL 
1110    75 03                     JNE         L$147 
1112    E9 2E FF                  JMP         L$143 
1115                          L$147:
1115    83 7E 6C 00               CMP         word ptr 0x6c[BP],0x0000 
1119    74 59                     JE          L$153 
111B    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
111E    80 BC F8 23 01            CMP         byte ptr 0x23f8[SI],0x01 
1123    75 4F                     JNE         L$153 
1125    9A 00 00 00 00            CALL        ImageDecoder far * far ImageDecoder::Get() 
112A    89 C3                     MOV         BX,AX 
112C    85 D2                     TEST        DX,DX 
112E    75 04                     JNE         L$148 
1130    85 C0                     TEST        AX,AX 
1132    74 18                     JE          L$149 
1134                          L$148:
1134    8E DA                     MOV         DS,DX 
1136    8A 47 08                  MOV         AL,byte ptr 0x8[BX] 
1139    3C 04                     CMP         AL,0x04 
113B    75 0F                     JNE         L$149 
113D    31 C0                     XOR         AX,AX 
113F    50                        PUSH        AX 
1140    8D 84 22 1D               LEA         AX,0x1d22[SI] 
1144    BB 4D 07                  MOV         BX,offset L$400 
1147    B9 00 00                  MOV         CX,App_DATA2 
114A    EB 20                     JMP         L$151 
114C                          L$149:
114C    8D 9C F8 21               LEA         BX,0x21f8[SI] 
1150    89 D8                     MOV         AX,BX 
1152    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
1155    0E                        PUSH        CS 
1156    E8 00 00                  CALL        bool far LoadTask::IsDownloadComplete() 
1159    8D BC 22 1D               LEA         DI,0x1d22[SI] 
115D    84 C0                     TEST        AL,AL 
115F    74 16                     JE          L$154 
1161    31 C0                     XOR         AX,AX 
1163    50                        PUSH        AX 
1164    BB 63 07                  MOV         BX,offset L$401 
1167    B9 00 00                  MOV         CX,App_DATA2 
116A                          L$150:
116A    89 F8                     MOV         AX,DI 
116C                          L$151:
116C    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
116F                          L$152:
116F    9A 00 00 00 00            CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
1174                          L$153:
1174    E9 3D 01                  JMP         L$159 
1177                          L$154:
1177    FF 76 78                  PUSH        word ptr 0x78[BP] 
117A    53                        PUSH        BX 
117B    B8 00 00                  MOV         AX,App_DATA2 
117E    50                        PUSH        AX 
117F    B8 70 07                  MOV         AX,offset L$402 
1182    50                        PUSH        AX 
1183    BB 40 00                  MOV         BX,0x0040 
1186    8C D2                     MOV         DX,SS 
1188    8D 46 0E                  LEA         AX,0xe[BP] 
118B    E8 00 00                  CALL        void far FormatLoadProgress( char far *, int, char const far *, LoadTask far & ) 
118E    31 C0                     XOR         AX,AX 
1190    50                        PUSH        AX 
1191    8C D1                     MOV         CX,SS 
1193    8D 5E 0E                  LEA         BX,0xe[BP] 
1196    EB D2                     JMP         L$150 
1198                          L$155:
1198    8D 84 F8 21               LEA         AX,0x21f8[SI] 
119C    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
119F    0E                        PUSH        CS 
11A0    E8 00 00                  CALL        bool far LoadTask::IsBusy() 
11A3    84 C0                     TEST        AL,AL 
11A5    75 CD                     JNE         L$153 
11A7    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
11AA    8B 84 14 24               MOV         AX,word ptr 0x2414[SI] 
11AE    8B 94 16 24               MOV         DX,word ptr 0x2416[SI] 
11B2    85 D2                     TEST        DX,DX 
11B4    75 04                     JNE         L$156 
11B6    85 C0                     TEST        AX,AX 
11B8    74 BA                     JE          L$153 
11BA                          L$156:
11BA    80 BC 13 24 00            CMP         byte ptr 0x2413[SI],0x00 
11BF    74 08                     JE          L$157 
11C1    8B 84 5A 02               MOV         AX,word ptr 0x25a[SI] 
11C5    8B 94 5C 02               MOV         DX,word ptr 0x25c[SI] 
11C9                          L$157:
11C9    89 46 62                  MOV         word ptr 0x62[BP],AX 
11CC    89 56 5C                  MOV         word ptr 0x5c[BP],DX 
11CF    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
11D2    C6 84 13 24 00            MOV         byte ptr 0x2413[SI],0x00 
11D7    C4 94 14 24               LES         DX,dword ptr 0x2414[SI] 
11DB    89 D3                     MOV         BX,DX 
11DD    26 8A 47 02               MOV         AL,byte ptr ES:0x2[BX] 
11E1    24 7F                     AND         AL,0x7f 
11E3    34 C0                     XOR         AL,0xc0 
11E5    04 40                     ADD         AL,0x40 
11E7    98                        CBW         
11E8    89 C3                     MOV         BX,AX 
11EA    D1 E3                     SHL         BX,0x01 
11EC    D1 E3                     SHL         BX,0x01 
11EE    36 C5 BF 00 00            LDS         DI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
11F3    8B 1D                     MOV         BX,word ptr [DI] 
11F5    89 5E 56                  MOV         word ptr 0x56[BP],BX 
11F8    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
11FB    89 46 58                  MOV         word ptr 0x58[BP],AX 
11FE    8D 84 F8 21               LEA         AX,0x21f8[SI] 
1202    89 46 5A                  MOV         word ptr 0x5a[BP],AX 
1205    FF 76 78                  PUSH        word ptr 0x78[BP] 
1208    50                        PUSH        AX 
1209    89 D3                     MOV         BX,DX 
120B    8C C1                     MOV         CX,ES 
120D    89 F8                     MOV         AX,DI 
120F    8C DA                     MOV         DX,DS 
1211    C5 7E 56                  LDS         DI,dword ptr 0x56[BP] 
1214    FF 5D 28                  CALL        dword ptr 0x28[DI] 
1217    8B 46 5A                  MOV         AX,word ptr 0x5a[BP] 
121A    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
121D    E8 00 00                  CALL        long far GetNetworkStatusTaskBytes( LoadTask far & ) 
1220    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
1223    01 84 26 26               ADD         word ptr 0x2626[SI],AX 
1227    11 94 28 26               ADC         word ptr 0x2628[SI],DX 
122B    8B 46 5A                  MOV         AX,word ptr 0x5a[BP] 
122E    8C DA                     MOV         DX,DS 
1230    0E                        PUSH        CS 
1231    E8 00 00                  CALL        void far LoadTask::Stop() 
1234    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
1237    C7 84 06 24 00 00         MOV         word ptr 0x2406[SI],0x0000 
123D    C7 84 08 24 00 00         MOV         word ptr 0x2408[SI],0x0000 
1243    C7 84 0A 24 00 00         MOV         word ptr 0x240a[SI],0x0000 
1249    C7 84 0C 24 00 00         MOV         word ptr 0x240c[SI],0x0000 
124F    1E                        PUSH        DS 
1250    FF 76 5A                  PUSH        word ptr 0x5a[BP] 
1253    8B 5E 62                  MOV         BX,word ptr 0x62[BP] 
1256    8B 4E 5C                  MOV         CX,word ptr 0x5c[BP] 
1259    89 F0                     MOV         AX,SI 
125B    8C DA                     MOV         DX,DS 
125D    9A 00 00 00 00            CALL        Node far * far Page::ProcessNextLoadTask( Node far *, LoadTask far & ) 
1262    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
1265    89 84 14 24               MOV         word ptr 0x2414[SI],AX 
1269    89 94 16 24               MOV         word ptr 0x2416[SI],DX 
126D    8B 94 14 24               MOV         DX,word ptr 0x2414[SI] 
1271    8B 84 16 24               MOV         AX,word ptr 0x2416[SI] 
1275    85 C0                     TEST        AX,AX 
1277    75 3B                     JNE         L$159 
1279    85 D2                     TEST        DX,DX 
127B    75 37                     JNE         L$159 
127D    80 7C 40 00               CMP         byte ptr 0x40[SI],0x00 
1281    74 31                     JE          L$159 
1283    36 A0 1C 00               MOV         AL,byte ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x1c 
1287    84 C0                     TEST        AL,AL 
1289    74 17                     JE          L$158 
128B    31 C0                     XOR         AX,AX 
128D    50                        PUSH        AX 
128E    8B 84 46 02               MOV         AX,word ptr 0x246[SI] 
1292    8B 94 48 02               MOV         DX,word ptr 0x248[SI] 
1296    05 22 1D                  ADD         AX,0x1d22 
1299    BB B0 07                  MOV         BX,offset L$403 
129C    B9 00 00                  MOV         CX,App_DATA2 
129F    E9 CD FE                  JMP         L$152 
12A2                          L$158:
12A2    8B 84 46 02               MOV         AX,word ptr 0x246[SI] 
12A6    8B 94 48 02               MOV         DX,word ptr 0x248[SI] 
12AA    05 22 1D                  ADD         AX,0x1d22 
12AD    31 DB                     XOR         BX,BX 
12AF    9A 00 00 00 00            CALL        void far AppInterface::ClearStatusMessage( StatusBarNode::StatusType ) 
12B4                          L$159:
12B4    E8 00 00                  CALL        void far PumpNetwork() 
12B7    89 F0                     MOV         AX,SI 
12B9    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
12BC    9A 00 00 00 00            CALL        void far Layout::Update() 
12C1    E8 00 00                  CALL        void far PumpNetwork() 
12C4    8D 84 E0 02               LEA         AX,0x2e0[SI] 
12C8    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
12CB    9A 00 00 00 00            CALL        void far PageRenderer::Update() 
12D0    E8 00 00                  CALL        void far PumpNetwork() 
12D3    8D 9C 22 1D               LEA         BX,0x1d22[SI] 
12D7    89 D8                     MOV         AX,BX 
12D9    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
12DC    9A 00 00 00 00            CALL        void far AppInterface::Update() 
12E1    89 F0                     MOV         AX,SI 
12E3    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
12E6    0E                        PUSH        CS 
12E7    E8 00 00                  CALL        void far App::UpdateIdleNetwork() 
12EA    89 D8                     MOV         AX,BX 
12EC    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
12EF    9A 00 00 00 00            CALL        void far AppInterface::UpdateStatusBarNetwork() 
12F4    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
12F8    75 03                     JNE         L$161 
12FA                          L$160:
12FA    E9 E8 F7                  JMP         L$84 
12FD                          L$161:
12FD    C6 46 7A 00               MOV         byte ptr 0x7a[BP],0x00 
1301    EB F7                     JMP         L$160 
1303                          L$162:
1303    8D 66 7C                  LEA         SP,0x7c[BP] 
1306    5D                        POP         BP 
1307    5F                        POP         DI 
1308    5E                        POP         SI 
1309    59                        POP         CX 
130A    CA 04 00                  RETF        0x0004 

Routine Size: 3152 bytes,    Routine Base: App_TEXT + 06BD

130D                          void far LoadTask::Load( HTTPRequest::RequestType, char const far *, HTTPOptions far *, int ):
130D    51                        PUSH        CX 
130E    56                        PUSH        SI 
130F    57                        PUSH        DI 
1310    55                        PUSH        BP 
1311    89 E5                     MOV         BP,SP 
1313    83 EC 16                  SUB         SP,0x0016 
1316    50                        PUSH        AX 
1317    52                        PUSH        DX 
1318    88 5E FE                  MOV         byte ptr -0x2[BP],BL 
131B    8B 76 0C                  MOV         SI,word ptr 0xc[BP] 
131E    0E                        PUSH        CS 
131F    E8 00 00                  CALL        void far LoadTask::Stop() 
1322    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
1325    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
1328    C7 87 0E 02 00 00         MOV         word ptr 0x20e[BX],0x0000 
132E    C7 87 10 02 00 00         MOV         word ptr 0x210[BX],0x0000 
1334    C7 87 12 02 00 00         MOV         word ptr 0x212[BX],0x0000 
133A    C7 87 14 02 00 00         MOV         word ptr 0x214[BX],0x0000 
1340    C6 87 16 02 00            MOV         byte ptr 0x216[BX],0x00 
1345    89 F3                     MOV         BX,SI 
1347    8B 4E 0E                  MOV         CX,word ptr 0xe[BP] 
134A    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
134D    8C DA                     MOV         DX,DS 
134F    9A 00 00 00 00            CALL        strcpy_ 
1354    BB EA 08                  MOV         BX,offset L$404 
1357    B9 00 00                  MOV         CX,App_DATA2 
135A    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
135D    8B 56 E6                  MOV         DX,word ptr -0x1a[BP] 
1360    9A 00 00 00 00            CALL        strstr_ 
1365    3B 56 E6                  CMP         DX,word ptr -0x1a[BP] 
1368    75 13                     JNE         L$164 
136A    3B 46 E8                  CMP         AX,word ptr -0x18[BP] 
136D    75 0E                     JNE         L$164 
136F                          L$163:
136F    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
1372    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
1375    C6 87 00 02 01            MOV         byte ptr 0x200[BX],0x01 
137A    E9 50 01                  JMP         L$173 
137D                          L$164:
137D    BB F2 08                  MOV         BX,offset L$405 
1380    B9 00 00                  MOV         CX,App_DATA2 
1383    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
1386    8B 56 E6                  MOV         DX,word ptr -0x1a[BP] 
1389    9A 00 00 00 00            CALL        strstr_ 
138E    8B 7E E8                  MOV         DI,word ptr -0x18[BP] 
1391    83 C7 07                  ADD         DI,0x0007 
1394    3B 56 E6                  CMP         DX,word ptr -0x1a[BP] 
1397    75 30                     JNE         L$165 
1399    3B 46 E8                  CMP         AX,word ptr -0x18[BP] 
139C    75 2B                     JNE         L$165 
139E    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
13A1    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
13A4    C6 87 00 02 00            MOV         byte ptr 0x200[BX],0x00 
13A9    BB FA 08                  MOV         BX,offset L$406 
13AC    B9 00 00                  MOV         CX,App_DATA2 
13AF    89 F8                     MOV         AX,DI 
13B1    8C DA                     MOV         DX,DS 
13B3    9A 00 00 00 00            CALL        fopen_ 
13B8    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
13BB    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
13BE    89 87 02 02               MOV         word ptr 0x202[BX],AX 
13C2    89 97 04 02               MOV         word ptr 0x204[BX],DX 
13C6    E9 04 01                  JMP         L$173 
13C9                          L$165:
13C9    BB FD 08                  MOV         BX,offset L$407 
13CC    B9 00 00                  MOV         CX,App_DATA2 
13CF    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
13D2    8B 56 E6                  MOV         DX,word ptr -0x1a[BP] 
13D5    9A 00 00 00 00            CALL        strstr_ 
13DA    3B 56 E6                  CMP         DX,word ptr -0x1a[BP] 
13DD    75 20                     JNE         L$166 
13DF    3B 46 E8                  CMP         AX,word ptr -0x18[BP] 
13E2    75 1B                     JNE         L$166 
13E4    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
13E7    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
13EA    C6 87 00 02 01            MOV         byte ptr 0x200[BX],0x01 
13EF    83 C3 05                  ADD         BX,0x0005 
13F2    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
13F5    05 04 00                  ADD         AX,0x0004 
13F8    8C D9                     MOV         CX,DS 
13FA    8C DA                     MOV         DX,DS 
13FC    E9 C9 00                  JMP         L$172 
13FF                          L$166:
13FF    BB 06 09                  MOV         BX,offset L$408 
1402    B9 00 00                  MOV         CX,App_DATA2 
1405    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
1408    8B 56 E6                  MOV         DX,word ptr -0x1a[BP] 
140B    9A 00 00 00 00            CALL        strstr_ 
1410    85 D2                     TEST        DX,DX 
1412    74 03                     JE          L$168 
1414                          L$167:
1414    E9 58 FF                  JMP         L$163 
1417                          L$168:
1417    85 C0                     TEST        AX,AX 
1419    75 F9                     JNE         L$167 
141B    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
141E    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
1421    C6 87 00 02 00            MOV         byte ptr 0x200[BX],0x00 
1426    BB 0A 09                  MOV         BX,offset L$409 
1429    B9 00 00                  MOV         CX,App_DATA2 
142C    89 F0                     MOV         AX,SI 
142E    8B 56 0E                  MOV         DX,word ptr 0xe[BP] 
1431    9A 00 00 00 00            CALL        fopen_ 
1436    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
1439    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
143C    89 87 02 02               MOV         word ptr 0x202[BX],AX 
1440    89 97 04 02               MOV         word ptr 0x204[BX],DX 
1444    8B 97 02 02               MOV         DX,word ptr 0x202[BX] 
1448    8B 87 04 02               MOV         AX,word ptr 0x204[BX] 
144C    85 C0                     TEST        AX,AX 
144E    75 04                     JNE         L$169 
1450    85 D2                     TEST        DX,DX 
1452    74 1C                     JE          L$170 
1454                          L$169:
1454    BB 0D 09                  MOV         BX,offset L$410 
1457    B9 00 00                  MOV         CX,App_DATA2 
145A    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
145D    8C DA                     MOV         DX,DS 
145F    9A 00 00 00 00            CALL        strcpy_ 
1464    89 F3                     MOV         BX,SI 
1466    8B 4E 0E                  MOV         CX,word ptr 0xe[BP] 
1469    89 F8                     MOV         AX,DI 
146B    8B 56 E6                  MOV         DX,word ptr -0x1a[BP] 
146E    EB 58                     JMP         L$172 
1470                          L$170:
1470    8E 5E 0E                  MOV         DS,word ptr 0xe[BP] 
1473    8A 04                     MOV         AL,byte ptr [SI] 
1475    3C 41                     CMP         AL,0x41 
1477    72 26                     JB          L$171 
1479    3C 7A                     CMP         AL,0x7a 
147B    77 22                     JA          L$171 
147D    80 7C 01 3A               CMP         byte ptr 0x1[SI],0x3a 
1481    75 1C                     JNE         L$171 
1483    80 7C 02 5C               CMP         byte ptr 0x2[SI],0x5c 
1487    75 16                     JNE         L$171 
1489    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
148C    C6 87 00 02 00            MOV         byte ptr 0x200[BX],0x00 
1491    C7 87 02 02 00 00         MOV         word ptr 0x202[BX],0x0000 
1497    C7 87 04 02 00 00         MOV         word ptr 0x204[BX],0x0000 
149D    EB 2E                     JMP         L$173 
149F                          L$171:
149F    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
14A2    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
14A5    C6 87 00 02 01            MOV         byte ptr 0x200[BX],0x01 
14AA    BB 15 09                  MOV         BX,offset L$411 
14AD    B9 00 00                  MOV         CX,App_DATA2 
14B0    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
14B3    8C DA                     MOV         DX,DS 
14B5    9A 00 00 00 00            CALL        strcpy_ 
14BA    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
14BD    05 07 00                  ADD         AX,0x0007 
14C0    89 F3                     MOV         BX,SI 
14C2    8B 4E 0E                  MOV         CX,word ptr 0xe[BP] 
14C5    8B 56 E6                  MOV         DX,word ptr -0x1a[BP] 
14C8                          L$172:
14C8    9A 00 00 00 00            CALL        strcpy_ 
14CD                          L$173:
14CD    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
14D0    89 5E F6                  MOV         word ptr -0xa[BP],BX 
14D3    8B 46 E6                  MOV         AX,word ptr -0x1a[BP] 
14D6    89 46 FA                  MOV         word ptr -0x6[BP],AX 
14D9    8E D8                     MOV         DS,AX 
14DB    EB 01                     JMP         L$175 
14DD                          L$174:
14DD    43                        INC         BX 
14DE                          L$175:
14DE    8A 07                     MOV         AL,byte ptr [BX] 
14E0    84 C0                     TEST        AL,AL 
14E2    74 09                     JE          L$176 
14E4    3C 5C                     CMP         AL,0x5c 
14E6    75 F5                     JNE         L$174 
14E8    C6 07 2F                  MOV         byte ptr [BX],0x2f 
14EB    EB F0                     JMP         L$174 
14ED                          L$176:
14ED    BB 1D 09                  MOV         BX,offset L$412 
14F0    B9 00 00                  MOV         CX,App_DATA2 
14F3    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
14F6    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
14F9    9A 00 00 00 00            CALL        strstr_ 
14FE    85 D2                     TEST        DX,DX 
1500    75 04                     JNE         L$177 
1502    85 C0                     TEST        AX,AX 
1504    74 0D                     JE          L$178 
1506                          L$177:
1506    89 C3                     MOV         BX,AX 
1508    43                        INC         BX 
1509    43                        INC         BX 
150A    89 D1                     MOV         CX,DX 
150C    9A 00 00 00 00            CALL        strcpy_ 
1511    EB DA                     JMP         L$176 
1513                          L$178:
1513    BB 21 09                  MOV         BX,offset L$413 
1516    B9 00 00                  MOV         CX,App_DATA2 
1519    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
151C    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
151F    9A 00 00 00 00            CALL        strstr_ 
1524    89 46 FC                  MOV         word ptr -0x4[BP],AX 
1527    89 D7                     MOV         DI,DX 
1529    BB 26 09                  MOV         BX,offset L$414 
152C    B9 00 00                  MOV         CX,App_DATA2 
152F    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
1532    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
1535    9A 00 00 00 00            CALL        strstr_ 
153A    89 46 F2                  MOV         word ptr -0xe[BP],AX 
153D    85 D2                     TEST        DX,DX 
153F    75 04                     JNE         L$179 
1541    85 C0                     TEST        AX,AX 
1543    74 06                     JE          L$180 
1545                          L$179:
1545    05 03 00                  ADD         AX,0x0003 
1548    89 46 F2                  MOV         word ptr -0xe[BP],AX 
154B                          L$180:
154B    85 FF                     TEST        DI,DI 
154D    75 06                     JNE         L$181 
154F    83 7E FC 00               CMP         word ptr -0x4[BP],0x0000 
1553    74 23                     JE          L$183 
1555                          L$181:
1555    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
1558    3B 46 F6                  CMP         AX,word ptr -0xa[BP] 
155B    76 1B                     JBE         L$183 
155D    89 7E F4                  MOV         word ptr -0xc[BP],DI 
1560    89 C6                     MOV         SI,AX 
1562    4E                        DEC         SI 
1563    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
1566                          L$182:
1566    3B 76 F6                  CMP         SI,word ptr -0xa[BP] 
1569    76 0F                     JBE         L$184 
156B    80 3C 2F                  CMP         byte ptr [SI],0x2f 
156E    74 0A                     JE          L$184 
1570    3B 76 F2                  CMP         SI,word ptr -0xe[BP] 
1573    76 05                     JBE         L$184 
1575    4E                        DEC         SI 
1576    EB EE                     JMP         L$182 
1578                          L$183:
1578    EB 6A                     JMP         L$188 
157A                          L$184:
157A    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
157D    80 3C 2F                  CMP         byte ptr [SI],0x2f 
1580    75 05                     JNE         L$185 
1582    3B 76 F6                  CMP         SI,word ptr -0xa[BP] 
1585    77 34                     JA          L$187 
1587                          L$185:
1587    85 FF                     TEST        DI,DI 
1589    75 06                     JNE         L$186 
158B    83 7E FC 00               CMP         word ptr -0x4[BP],0x0000 
158F    74 53                     JE          L$188 
1591                          L$186:
1591    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
1594    83 C3 03                  ADD         BX,0x0003 
1597    89 F9                     MOV         CX,DI 
1599    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
159C    89 FA                     MOV         DX,DI 
159E    9A 00 00 00 00            CALL        strcpy_ 
15A3    BB 2F 09                  MOV         BX,offset L$416 
15A6    B9 00 00                  MOV         CX,App_DATA2 
15A9    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
15AC    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
15AF    9A 00 00 00 00            CALL        strstr_ 
15B4    89 46 FC                  MOV         word ptr -0x4[BP],AX 
15B7    89 D7                     MOV         DI,DX 
15B9    EB CC                     JMP         L$185 
15BB                          L$187:
15BB    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
15BE    83 C3 03                  ADD         BX,0x0003 
15C1    89 F9                     MOV         CX,DI 
15C3    89 F0                     MOV         AX,SI 
15C5    8C DA                     MOV         DX,DS 
15C7    9A 00 00 00 00            CALL        strcpy_ 
15CC    BB 2A 09                  MOV         BX,offset L$415 
15CF    B9 00 00                  MOV         CX,App_DATA2 
15D2    89 F0                     MOV         AX,SI 
15D4    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
15D7    9A 00 00 00 00            CALL        strstr_ 
15DC    89 46 FC                  MOV         word ptr -0x4[BP],AX 
15DF    89 D7                     MOV         DI,DX 
15E1    E9 67 FF                  JMP         L$180 
15E4                          L$188:
15E4    8B 5E F6                  MOV         BX,word ptr -0xa[BP] 
15E7    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
15EA    89 46 F8                  MOV         word ptr -0x8[BP],AX 
15ED    16                        PUSH        SS 
15EE    07                        POP         ES 
15EF    EB 01                     JMP         L$190 
15F1                          L$189:
15F1    43                        INC         BX 
15F2                          L$190:
15F2    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
15F5    80 3F 00                  CMP         byte ptr [BX],0x00 
15F8    74 49                     JE          L$194 
15FA    89 5E F0                  MOV         word ptr -0x10[BP],BX 
15FD    8C D9                     MOV         CX,DS 
15FF    8D 7E EA                  LEA         DI,-0x16[BP] 
1602    16                        PUSH        SS 
1603    1F                        POP         DS 
1604    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
1607    A5                        MOVSW       
1608    A5                        MOVSW       
1609    A4                        MOVSB       
160A    8E D9                     MOV         DS,CX 
160C    80 3F 26                  CMP         byte ptr [BX],0x26 
160F    75 E0                     JNE         L$189 
1611    31 F6                     XOR         SI,SI 
1613    8E D9                     MOV         DS,CX 
1615    EB 0F                     JMP         L$193 
1617                          L$191:
1617    30 E4                     XOR         AH,AH 
1619    89 C2                     MOV         DX,AX 
161B                          L$192:
161B    3A 52 EA                  CMP         DL,byte ptr -0x16[BP+SI] 
161E    75 D1                     JNE         L$189 
1620    46                        INC         SI 
1621    83 FE 04                  CMP         SI,0x0004 
1624    7D 1F                     JGE         L$195 
1626                          L$193:
1626    8B 7E F0                  MOV         DI,word ptr -0x10[BP] 
1629    01 F7                     ADD         DI,SI 
162B    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
162E    84 C0                     TEST        AL,AL 
1630    74 BF                     JE          L$189 
1632    3C 41                     CMP         AL,0x41 
1634    72 E1                     JB          L$191 
1636    3C 5A                     CMP         AL,0x5a 
1638    77 DD                     JA          L$191 
163A    30 E4                     XOR         AH,AH 
163C    89 C2                     MOV         DX,AX 
163E    83 C2 20                  ADD         DX,0x0020 
1641    EB D8                     JMP         L$192 
1643                          L$194:
1643    EB 21                     JMP         L$196 
1645                          L$195:
1645    8D 77 05                  LEA         SI,0x5[BX] 
1648    89 F0                     MOV         AX,SI 
164A    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
164D    9A 00 00 00 00            CALL        strlen_ 
1652    40                        INC         AX 
1653    50                        PUSH        AX 
1654    8D 47 01                  LEA         AX,0x1[BX] 
1657    89 F3                     MOV         BX,SI 
1659    8B 4E F8                  MOV         CX,word ptr -0x8[BP] 
165C    89 CA                     MOV         DX,CX 
165E    9A 00 00 00 00            CALL        memmove_ 
1663    E9 7E FF                  JMP         L$188 
1666                          L$196:
1666    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
1669    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
166C    80 BF 00 02 01            CMP         byte ptr 0x200[BX],0x01 
1671    75 42                     JNE         L$198 
1673    36 C5 1E 00 00            LDS         BX,dword ptr SS:NetworkDriver far * far Platform::network 
1678    C4 37                     LES         SI,dword ptr [BX] 
167A    89 D8                     MOV         AX,BX 
167C    8C DA                     MOV         DX,DS 
167E    26 FF 5C 24               CALL        dword ptr ES:0x24[SI] 
1682    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
1685    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
1688    89 87 02 02               MOV         word ptr 0x202[BX],AX 
168C    89 97 04 02               MOV         word ptr 0x204[BX],DX 
1690    8B 87 02 02               MOV         AX,word ptr 0x202[BX] 
1694    85 D2                     TEST        DX,DX 
1696    75 04                     JNE         L$197 
1698    85 C0                     TEST        AX,AX 
169A    74 19                     JE          L$198 
169C                          L$197:
169C    36 A1 00 00               MOV         AX,word ptr SS:App far * far App::app 
16A0    36 8B 16 02 00            MOV         DX,word ptr SS:App far * far App::app+0x2 
16A5    05 F8 21                  ADD         AX,0x21f8 
16A8    3B 56 E6                  CMP         DX,word ptr -0x1a[BP] 
16AB    75 0B                     JNE         L$199 
16AD    39 D8                     CMP         AX,BX 
16AF    75 07                     JNE         L$199 
16B1    B3 01                     MOV         BL,0x01 
16B3    EB 05                     JMP         L$200 
16B5                          L$198:
16B5    E9 BB 00                  JMP         L$204 
16B8                          L$199:
16B8    30 DB                     XOR         BL,BL 
16BA                          L$200:
16BA    30 FF                     XOR         BH,BH 
16BC    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
16BF    8B 76 E8                  MOV         SI,word ptr -0x18[BP] 
16C2    8B 84 02 02               MOV         AX,word ptr 0x202[SI] 
16C6    8B 94 04 02               MOV         DX,word ptr 0x204[SI] 
16CA    9A 00 00 00 00            CALL        void far HTTPRequest::SetRejectHTTPSRedirects( bool ) 
16CF    83 7E 14 00               CMP         word ptr 0x14[BP],0x0000 
16D3    7F 20                     JG          L$203 
16D5    36 A1 00 00               MOV         AX,word ptr SS:App far * far App::app 
16D9    36 8B 16 02 00            MOV         DX,word ptr SS:App far * far App::app+0x2 
16DE    05 F8 21                  ADD         AX,0x21f8 
16E1    3B 56 E6                  CMP         DX,word ptr -0x1a[BP] 
16E4    75 09                     JNE         L$201 
16E6    39 F0                     CMP         AX,SI 
16E8    75 05                     JNE         L$201 
16EA    B9 08 00                  MOV         CX,0x0008 
16ED    EB 03                     JMP         L$202 
16EF                          L$201:
16EF    B9 14 00                  MOV         CX,0x0014 
16F2                          L$202:
16F2    89 4E 14                  MOV         word ptr 0x14[BP],CX 
16F5                          L$203:
16F5    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
16F8    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
16FB    8B 87 02 02               MOV         AX,word ptr 0x202[BX] 
16FF    8B 97 04 02               MOV         DX,word ptr 0x204[BX] 
1703    8B 5E 14                  MOV         BX,word ptr 0x14[BP] 
1706    9A 00 00 00 00            CALL        void far HTTPRequest::SetResponseTimeoutSeconds( int ) 
170B    FF 76 12                  PUSH        word ptr 0x12[BP] 
170E    FF 76 10                  PUSH        word ptr 0x10[BP] 
1711    FF 76 E6                  PUSH        word ptr -0x1a[BP] 
1714    FF 76 E8                  PUSH        word ptr -0x18[BP] 
1717    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
171A    98                        CBW         
171B    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
171E    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
1721    8B 97 02 02               MOV         DX,word ptr 0x202[BX] 
1725    8B B7 04 02               MOV         SI,word ptr 0x204[BX] 
1729    89 C3                     MOV         BX,AX 
172B    89 D0                     MOV         AX,DX 
172D    89 F2                     MOV         DX,SI 
172F    9A 00 00 00 00            CALL        void far HTTPRequest::Open( HTTPRequest::RequestType, char far *, HTTPOptions far * ) 
1734    36 A0 00 00               MOV         AL,byte ptr SS:AppConfig far App::config 
1738    D0 E8                     SHR         AL,0x01 
173A    24 01                     AND         AL,0x01 
173C    74 35                     JE          L$204 
173E    36 8B 16 00 00            MOV         DX,word ptr SS:App far * far App::app 
1743    36 A1 02 00               MOV         AX,word ptr SS:App far * far App::app+0x2 
1747    81 C2 E0 1F               ADD         DX,0x1fe0 
174B    3B 46 E6                  CMP         AX,word ptr -0x1a[BP] 
174E    75 23                     JNE         L$204 
1750    3B 56 E8                  CMP         DX,word ptr -0x18[BP] 
1753    75 1E                     JNE         L$204 
1755    BB 34 09                  MOV         BX,offset L$417 
1758    B9 00 00                  MOV         CX,App_DATA2 
175B    B8 37 09                  MOV         AX,offset L$418 
175E    89 CA                     MOV         DX,CX 
1760    9A 00 00 00 00            CALL        fopen_ 
1765    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
1768    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
176B    89 87 06 02               MOV         word ptr 0x206[BX],AX 
176F    89 97 08 02               MOV         word ptr 0x208[BX],DX 
1773                          L$204:
1773    89 EC                     MOV         SP,BP 
1775    5D                        POP         BP 
1776    5F                        POP         DI 
1777    5E                        POP         SI 
1778    59                        POP         CX 
1779    CA 0A 00                  RETF        0x000a 

Routine Size: 1135 bytes,    Routine Base: App_TEXT + 130D

177C                          void far LoadTask::Stop():
177C    53                        PUSH        BX 
177D    51                        PUSH        CX 
177E    56                        PUSH        SI 
177F    57                        PUSH        DI 
1780    55                        PUSH        BP 
1781    89 E5                     MOV         BP,SP 
1783    83 EC 06                  SUB         SP,0x0006 
1786    89 C6                     MOV         SI,AX 
1788    89 56 FE                  MOV         word ptr -0x2[BP],DX 
178B    8E DA                     MOV         DS,DX 
178D    80 BC 00 02 01            CMP         byte ptr 0x200[SI],0x01 
1792    74 03                     JE          L$206 
1794                          L$205:
1794    E9 7F 00                  JMP         L$212 
1797                          L$206:
1797    8B 94 02 02               MOV         DX,word ptr 0x202[SI] 
179B    8B 84 04 02               MOV         AX,word ptr 0x204[SI] 
179F    85 C0                     TEST        AX,AX 
17A1    75 04                     JNE         L$207 
17A3    85 D2                     TEST        DX,DX 
17A5    74 ED                     JE          L$205 
17A7                          L$207:
17A7    89 D7                     MOV         DI,DX 
17A9    8E D8                     MOV         DS,AX 
17AB    8B 85 9A 08               MOV         AX,word ptr 0x89a[DI] 
17AF    8B 95 9C 08               MOV         DX,word ptr 0x89c[DI] 
17B3    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
17B6    89 84 0E 02               MOV         word ptr 0x20e[SI],AX 
17BA    89 94 10 02               MOV         word ptr 0x210[SI],DX 
17BE    C5 BC 02 02               LDS         DI,dword ptr 0x202[SI] 
17C2    8B 85 96 08               MOV         AX,word ptr 0x896[DI] 
17C6    8B 95 98 08               MOV         DX,word ptr 0x898[DI] 
17CA    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
17CD    89 84 12 02               MOV         word ptr 0x212[SI],AX 
17D1    89 94 14 02               MOV         word ptr 0x214[SI],DX 
17D5    C5 BC 02 02               LDS         DI,dword ptr 0x202[SI] 
17D9    8A 05                     MOV         AL,byte ptr [DI] 
17DB    3C 03                     CMP         AL,0x03 
17DD    74 2A                     JE          L$209 
17DF    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
17E2    8B 84 14 02               MOV         AX,word ptr 0x214[SI] 
17E6    85 C0                     TEST        AX,AX 
17E8    7F 09                     JG          L$208 
17EA    75 21                     JNE         L$210 
17EC    83 BC 12 02 00            CMP         word ptr 0x212[SI],0x0000 
17F1    76 1A                     JBE         L$210 
17F3                          L$208:
17F3    8B 94 0E 02               MOV         DX,word ptr 0x20e[SI] 
17F7    8B 84 10 02               MOV         AX,word ptr 0x210[SI] 
17FB    3B 84 14 02               CMP         AX,word ptr 0x214[SI] 
17FF    7F 08                     JG          L$209 
1801    75 0A                     JNE         L$210 
1803    3B 94 12 02               CMP         DX,word ptr 0x212[SI] 
1807    72 04                     JB          L$210 
1809                          L$209:
1809    B2 01                     MOV         DL,0x01 
180B    EB 02                     JMP         L$211 
180D                          L$210:
180D    30 D2                     XOR         DL,DL 
180F                          L$211:
180F    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1812    88 94 16 02               MOV         byte ptr 0x216[SI],DL 
1816                          L$212:
1816    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1819    8B 84 06 02               MOV         AX,word ptr 0x206[SI] 
181D    8B 94 08 02               MOV         DX,word ptr 0x208[SI] 
1821    85 D2                     TEST        DX,DX 
1823    75 04                     JNE         L$213 
1825    85 C0                     TEST        AX,AX 
1827    74 14                     JE          L$214 
1829                          L$213:
1829    9A 00 00 00 00            CALL        fclose_ 
182E    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1831    C7 84 06 02 00 00         MOV         word ptr 0x206[SI],0x0000 
1837    C7 84 08 02 00 00         MOV         word ptr 0x208[SI],0x0000 
183D                          L$214:
183D    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1840    8B 94 0A 02               MOV         DX,word ptr 0x20a[SI] 
1844    8B 84 0C 02               MOV         AX,word ptr 0x20c[SI] 
1848    85 C0                     TEST        AX,AX 
184A    75 04                     JNE         L$215 
184C    85 D2                     TEST        DX,DX 
184E    74 1A                     JE          L$216 
1850                          L$215:
1850    89 D0                     MOV         AX,DX 
1852    8B 94 0C 02               MOV         DX,word ptr 0x20c[SI] 
1856    9A 00 00 00 00            CALL        fclose_ 
185B    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
185E    C7 84 0A 02 00 00         MOV         word ptr 0x20a[SI],0x0000 
1864    C7 84 0C 02 00 00         MOV         word ptr 0x20c[SI],0x0000 
186A                          L$216:
186A    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
186D    8A 84 00 02               MOV         AL,byte ptr 0x200[SI] 
1871    3C 01                     CMP         AL,0x01 
1873    74 33                     JE          L$221 
1875    84 C0                     TEST        AL,AL 
1877    74 03                     JE          L$218 
1879                          L$217:
1879    E9 CA ED                  JMP         L$44 
187C                          L$218:
187C    8B 94 02 02               MOV         DX,word ptr 0x202[SI] 
1880    8B 84 04 02               MOV         AX,word ptr 0x204[SI] 
1884    85 C0                     TEST        AX,AX 
1886    75 04                     JNE         L$219 
1888    85 D2                     TEST        DX,DX 
188A    74 ED                     JE          L$217 
188C                          L$219:
188C    89 D0                     MOV         AX,DX 
188E    8B 94 04 02               MOV         DX,word ptr 0x204[SI] 
1892    9A 00 00 00 00            CALL        fclose_ 
1897                          L$220:
1897    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
189A    C7 84 02 02 00 00         MOV         word ptr 0x202[SI],0x0000 
18A0    C7 84 04 02 00 00         MOV         word ptr 0x204[SI],0x0000 
18A6    EB D1                     JMP         L$217 
18A8                          L$221:
18A8    8B 84 02 02               MOV         AX,word ptr 0x202[SI] 
18AC    8B 94 04 02               MOV         DX,word ptr 0x204[SI] 
18B0    85 D2                     TEST        DX,DX 
18B2    75 04                     JNE         L$222 
18B4    85 C0                     TEST        AX,AX 
18B6    74 C1                     JE          L$217 
18B8                          L$222:
18B8    9A 00 00 00 00            CALL        void far HTTPRequest::Stop() 
18BD    36 C5 3E 00 00            LDS         DI,dword ptr SS:NetworkDriver far * far Platform::network 
18C2    8B 05                     MOV         AX,word ptr [DI] 
18C4    89 46 FC                  MOV         word ptr -0x4[BP],AX 
18C7    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
18CA    89 46 FA                  MOV         word ptr -0x6[BP],AX 
18CD    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
18D0    26 8B 9C 02 02            MOV         BX,word ptr ES:0x202[SI] 
18D5    26 8B 8C 04 02            MOV         CX,word ptr ES:0x204[SI] 
18DA    89 F8                     MOV         AX,DI 
18DC    8C DA                     MOV         DX,DS 
18DE    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
18E1    8B 7E FC                  MOV         DI,word ptr -0x4[BP] 
18E4    FF 5D 28                  CALL        dword ptr 0x28[DI] 
18E7    EB AE                     JMP         L$220 

Routine Size: 365 bytes,    Routine Base: App_TEXT + 177C

18E9                          char const far * far LoadTask::GetURL():
18E9    53                        PUSH        BX 
18EA    89 C3                     MOV         BX,AX 
18EC    8E DA                     MOV         DS,DX 
18EE    80 BF 00 02 01            CMP         byte ptr 0x200[BX],0x01 
18F3    75 1A                     JNE         L$224 
18F5    8B 97 02 02               MOV         DX,word ptr 0x202[BX] 
18F9    8B 87 04 02               MOV         AX,word ptr 0x204[BX] 
18FD    85 C0                     TEST        AX,AX 
18FF    75 04                     JNE         L$223 
1901    85 D2                     TEST        DX,DX 
1903    74 0A                     JE          L$224 
1905                          L$223:
1905    89 D0                     MOV         AX,DX 
1907    8B 97 04 02               MOV         DX,word ptr 0x204[BX] 
190B    40                        INC         AX 
190C    40                        INC         AX 
190D    5B                        POP         BX 
190E    CB                        RETF        
190F                          L$224:
190F    89 D8                     MOV         AX,BX 
1911    8C DA                     MOV         DX,DS 
1913    5B                        POP         BX 
1914    CB                        RETF        

Routine Size: 44 bytes,    Routine Base: App_TEXT + 18E9

1915                          bool far LoadTask::IsBusy():
1915    53                        PUSH        BX 
1916    51                        PUSH        CX 
1917    89 C1                     MOV         CX,AX 
1919    89 D3                     MOV         BX,DX 
191B    0E                        PUSH        CS 
191C    E8 00 00                  CALL        bool far LoadTask::NeedsNetworkIdle() 
191F    84 C0                     TEST        AL,AL 
1921    75 0C                     JNE         L$225 
1923    89 C8                     MOV         AX,CX 
1925    89 DA                     MOV         DX,BX 
1927    0E                        PUSH        CS 
1928    E8 00 00                  CALL        bool far LoadTask::HasContent() 
192B    84 C0                     TEST        AL,AL 
192D    74 02                     JE          L$226 
192F                          L$225:
192F    B0 01                     MOV         AL,0x01 
1931                          L$226:
1931    59                        POP         CX 
1932    5B                        POP         BX 
1933    CB                        RETF        

Routine Size: 31 bytes,    Routine Base: App_TEXT + 1915

1934                          bool far LoadTask::NeedsNetworkIdle():
1934    53                        PUSH        BX 
1935    56                        PUSH        SI 
1936    89 C3                     MOV         BX,AX 
1938    8E DA                     MOV         DS,DX 
193A    80 BF 00 02 01            CMP         byte ptr 0x200[BX],0x01 
193F    75 1A                     JNE         L$228 
1941    8B 87 02 02               MOV         AX,word ptr 0x202[BX] 
1945    8B 97 04 02               MOV         DX,word ptr 0x204[BX] 
1949    85 D2                     TEST        DX,DX 
194B    75 04                     JNE         L$227 
194D    85 C0                     TEST        AX,AX 
194F    74 0A                     JE          L$228 
1951                          L$227:
1951    89 C6                     MOV         SI,AX 
1953    8E DA                     MOV         DS,DX 
1955    8A 04                     MOV         AL,byte ptr [SI] 
1957    3C 01                     CMP         AL,0x01 
1959    74 02                     JE          L$229 
195B                          L$228:
195B    30 C0                     XOR         AL,AL 
195D                          L$229:
195D    5E                        POP         SI 
195E    5B                        POP         BX 
195F    CB                        RETF        

Routine Size: 44 bytes,    Routine Base: App_TEXT + 1934

1960                          bool far LoadTask::HasContent():
1960    53                        PUSH        BX 
1961    56                        PUSH        SI 
1962    89 C3                     MOV         BX,AX 
1964    8E DA                     MOV         DS,DX 
1966    8A 87 00 02               MOV         AL,byte ptr 0x200[BX] 
196A    84 C0                     TEST        AL,AL 
196C    75 29                     JNE         L$233 
196E    8B 97 02 02               MOV         DX,word ptr 0x202[BX] 
1972    8B 87 04 02               MOV         AX,word ptr 0x204[BX] 
1976    85 C0                     TEST        AX,AX 
1978    75 04                     JNE         L$230 
197A    85 D2                     TEST        DX,DX 
197C    74 14                     JE          L$232 
197E                          L$230:
197E    89 D0                     MOV         AX,DX 
1980    8B 97 04 02               MOV         DX,word ptr 0x204[BX] 
1984    9A 00 00 00 00            CALL        feof_ 
1989    85 C0                     TEST        AX,AX 
198B    75 05                     JNE         L$232 
198D                          L$231:
198D    B0 01                     MOV         AL,0x01 
198F    5E                        POP         SI 
1990    5B                        POP         BX 
1991    CB                        RETF        
1992                          L$232:
1992    30 C0                     XOR         AL,AL 
1994    5E                        POP         SI 
1995    5B                        POP         BX 
1996    CB                        RETF        
1997                          L$233:
1997    3C 01                     CMP         AL,0x01 
1999    75 1F                     JNE         L$236 
199B    8B 97 02 02               MOV         DX,word ptr 0x202[BX] 
199F    8B 87 04 02               MOV         AX,word ptr 0x204[BX] 
19A3    85 C0                     TEST        AX,AX 
19A5    75 04                     JNE         L$234 
19A7    85 D2                     TEST        DX,DX 
19A9    74 0A                     JE          L$235 
19AB                          L$234:
19AB    89 D6                     MOV         SI,DX 
19AD    8E D8                     MOV         DS,AX 
19AF    8A 04                     MOV         AL,byte ptr [SI] 
19B1    3C 02                     CMP         AL,0x02 
19B3    74 D8                     JE          L$231 
19B5                          L$235:
19B5    30 C0                     XOR         AL,AL 
19B7    5E                        POP         SI 
19B8    5B                        POP         BX 
19B9    CB                        RETF        
19BA                          L$236:
19BA    30 C0                     XOR         AL,AL 
19BC    5E                        POP         SI 
19BD    5B                        POP         BX 
19BE    CB                        RETF        

Routine Size: 95 bytes,    Routine Base: App_TEXT + 1960

19BF                          int unsigned far LoadTask::GetContent( char far *, int unsigned ):
19BF    56                        PUSH        SI 
19C0    57                        PUSH        DI 
19C1    55                        PUSH        BP 
19C2    89 E5                     MOV         BP,SP 
19C4    83 EC 06                  SUB         SP,0x0006 
19C7    89 C6                     MOV         SI,AX 
19C9    89 56 FE                  MOV         word ptr -0x2[BP],DX 
19CC    89 5E FA                  MOV         word ptr -0x6[BP],BX 
19CF    89 4E FC                  MOV         word ptr -0x4[BP],CX 
19D2    8E DA                     MOV         DS,DX 
19D4    8A 84 00 02               MOV         AL,byte ptr 0x200[SI] 
19D8    84 C0                     TEST        AL,AL 
19DA    75 50                     JNE         L$239 
19DC    8B 94 02 02               MOV         DX,word ptr 0x202[SI] 
19E0    8B 84 04 02               MOV         AX,word ptr 0x204[SI] 
19E4    85 C0                     TEST        AX,AX 
19E6    75 04                     JNE         L$237 
19E8    85 D2                     TEST        DX,DX 
19EA    74 54                     JE          L$240 
19EC                          L$237:
19EC    89 D0                     MOV         AX,DX 
19EE    8B 94 04 02               MOV         DX,word ptr 0x204[SI] 
19F2    9A 00 00 00 00            CALL        feof_ 
19F7    85 C0                     TEST        AX,AX 
19F9    75 1F                     JNE         L$238 
19FB    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
19FE    FF B4 04 02               PUSH        word ptr 0x204[SI] 
1A02    FF B4 02 02               PUSH        word ptr 0x202[SI] 
1A06    8B 4E 0A                  MOV         CX,word ptr 0xa[BP] 
1A09    BB 01 00                  MOV         BX,0x0001 
1A0C    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
1A0F    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
1A12    9A 00 00 00 00            CALL        fread_ 
1A17    E9 6B 01                  JMP         L$258 
1A1A                          L$238:
1A1A    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1A1D    8B 84 02 02               MOV         AX,word ptr 0x202[SI] 
1A21    8B 94 04 02               MOV         DX,word ptr 0x204[SI] 
1A25    9A 00 00 00 00            CALL        fclose_ 
1A2A    EB 14                     JMP         L$240 
1A2C                          L$239:
1A2C    3C 01                     CMP         AL,0x01 
1A2E    75 10                     JNE         L$240 
1A30    8B 94 02 02               MOV         DX,word ptr 0x202[SI] 
1A34    8B 84 04 02               MOV         AX,word ptr 0x204[SI] 
1A38    85 C0                     TEST        AX,AX 
1A3A    75 07                     JNE         L$241 
1A3C    85 D2                     TEST        DX,DX 
1A3E    75 03                     JNE         L$241 
1A40                          L$240:
1A40    E9 40 01                  JMP         L$257 
1A43                          L$241:
1A43    89 D7                     MOV         DI,DX 
1A45    8E D8                     MOV         DS,AX 
1A47    8A 1D                     MOV         BL,byte ptr [DI] 
1A49    80 FB 02                  CMP         BL,0x02 
1A4C    72 0E                     JB          L$242 
1A4E    76 15                     JBE         L$245 
1A50    80 FB 04                  CMP         BL,0x04 
1A53    74 0A                     JE          L$243 
1A55    80 FB 03                  CMP         BL,0x03 
1A58    74 08                     JE          L$244 
1A5A    EB E4                     JMP         L$240 
1A5C                          L$242:
1A5C    E9 20 01                  JMP         L$256 
1A5F                          L$243:
1A5F    E9 8B 00                  JMP         L$250 
1A62                          L$244:
1A62    E9 94 00                  JMP         L$252 
1A65                          L$245:
1A65    FF 76 0A                  PUSH        word ptr 0xa[BP] 
1A68    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
1A6B    89 D0                     MOV         AX,DX 
1A6D    8C DA                     MOV         DX,DS 
1A6F    9A 00 00 00 00            CALL        int unsigned far HTTPRequest::ReadData( char far *, int unsigned ) 
1A74    89 C1                     MOV         CX,AX 
1A76    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1A79    C5 9C 02 02               LDS         BX,dword ptr 0x202[SI] 
1A7D    8B 87 9A 08               MOV         AX,word ptr 0x89a[BX] 
1A81    8B 97 9C 08               MOV         DX,word ptr 0x89c[BX] 
1A85    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1A88    89 84 0E 02               MOV         word ptr 0x20e[SI],AX 
1A8C    89 94 10 02               MOV         word ptr 0x210[SI],DX 
1A90    C5 9C 02 02               LDS         BX,dword ptr 0x202[SI] 
1A94    8B 97 96 08               MOV         DX,word ptr 0x896[BX] 
1A98    8B 87 98 08               MOV         AX,word ptr 0x898[BX] 
1A9C    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1A9F    89 94 12 02               MOV         word ptr 0x212[SI],DX 
1AA3    89 84 14 02               MOV         word ptr 0x214[SI],AX 
1AA7    C5 9C 02 02               LDS         BX,dword ptr 0x202[SI] 
1AAB    8A 07                     MOV         AL,byte ptr [BX] 
1AAD    3C 03                     CMP         AL,0x03 
1AAF    74 2A                     JE          L$247 
1AB1    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1AB4    8B 84 14 02               MOV         AX,word ptr 0x214[SI] 
1AB8    85 C0                     TEST        AX,AX 
1ABA    7F 09                     JG          L$246 
1ABC    75 21                     JNE         L$248 
1ABE    83 BC 12 02 00            CMP         word ptr 0x212[SI],0x0000 
1AC3    76 1A                     JBE         L$248 
1AC5                          L$246:
1AC5    8B 94 0E 02               MOV         DX,word ptr 0x20e[SI] 
1AC9    8B 84 10 02               MOV         AX,word ptr 0x210[SI] 
1ACD    3B 84 14 02               CMP         AX,word ptr 0x214[SI] 
1AD1    7F 08                     JG          L$247 
1AD3    75 0A                     JNE         L$248 
1AD5    3B 94 12 02               CMP         DX,word ptr 0x212[SI] 
1AD9    72 04                     JB          L$248 
1ADB                          L$247:
1ADB    B0 01                     MOV         AL,0x01 
1ADD    EB 02                     JMP         L$249 
1ADF                          L$248:
1ADF    30 C0                     XOR         AL,AL 
1AE1                          L$249:
1AE1    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1AE4    88 84 16 02               MOV         byte ptr 0x216[SI],AL 
1AE8    89 C8                     MOV         AX,CX 
1AEA    E9 98 00                  JMP         L$258 
1AED                          L$250:
1AED    89 F0                     MOV         AX,SI 
1AEF    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
1AF2                          L$251:
1AF2    0E                        PUSH        CS 
1AF3    E8 00 00                  CALL        void far LoadTask::Stop() 
1AF6    E9 8A 00                  JMP         L$257 
1AF9                          L$252:
1AF9    8B 85 9A 08               MOV         AX,word ptr 0x89a[DI] 
1AFD    8B 95 9C 08               MOV         DX,word ptr 0x89c[DI] 
1B01    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1B04    89 84 0E 02               MOV         word ptr 0x20e[SI],AX 
1B08    89 94 10 02               MOV         word ptr 0x210[SI],DX 
1B0C    C5 9C 02 02               LDS         BX,dword ptr 0x202[SI] 
1B10    8B 87 96 08               MOV         AX,word ptr 0x896[BX] 
1B14    8B 97 98 08               MOV         DX,word ptr 0x898[BX] 
1B18    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1B1B    89 84 12 02               MOV         word ptr 0x212[SI],AX 
1B1F    89 94 14 02               MOV         word ptr 0x214[SI],DX 
1B23    C6 84 16 02 01            MOV         byte ptr 0x216[SI],0x01 
1B28    8B 84 0A 02               MOV         AX,word ptr 0x20a[SI] 
1B2C    8B 94 0C 02               MOV         DX,word ptr 0x20c[SI] 
1B30    85 D2                     TEST        DX,DX 
1B32    75 4F                     JNE         L$257 
1B34    85 C0                     TEST        AX,AX 
1B36    75 4B                     JNE         L$257 
1B38                          L$253:
1B38    89 F0                     MOV         AX,SI 
1B3A    8C DA                     MOV         DX,DS 
1B3C    EB B4                     JMP         L$251 
1B3E                          L$254:
1B3E    8B 85 9A 08               MOV         AX,word ptr 0x89a[DI] 
1B42    8B 95 9C 08               MOV         DX,word ptr 0x89c[DI] 
1B46    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1B49    89 84 0E 02               MOV         word ptr 0x20e[SI],AX 
1B4D    89 94 10 02               MOV         word ptr 0x210[SI],DX 
1B51    C5 9C 02 02               LDS         BX,dword ptr 0x202[SI] 
1B55    8B 97 96 08               MOV         DX,word ptr 0x896[BX] 
1B59    8B 87 98 08               MOV         AX,word ptr 0x898[BX] 
1B5D    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1B60    89 94 12 02               MOV         word ptr 0x212[SI],DX 
1B64    89 84 14 02               MOV         word ptr 0x214[SI],AX 
1B68    8B 94 0A 02               MOV         DX,word ptr 0x20a[SI] 
1B6C    8B 84 0C 02               MOV         AX,word ptr 0x20c[SI] 
1B70    85 C0                     TEST        AX,AX 
1B72    75 04                     JNE         L$255 
1B74    85 D2                     TEST        DX,DX 
1B76    74 C0                     JE          L$253 
1B78                          L$255:
1B78    C6 84 16 02 01            MOV         byte ptr 0x216[SI],0x01 
1B7D    EB 04                     JMP         L$257 
1B7F                          L$256:
1B7F    84 DB                     TEST        BL,BL 
1B81    74 BB                     JE          L$254 
1B83                          L$257:
1B83    31 C0                     XOR         AX,AX 
1B85                          L$258:
1B85    89 EC                     MOV         SP,BP 
1B87    5D                        POP         BP 
1B88    5F                        POP         DI 
1B89    5E                        POP         SI 
1B8A    CA 02 00                  RETF        0x0002 

Routine Size: 462 bytes,    Routine Base: App_TEXT + 19BF

1B8D                          void far LoadTask::RefreshReceiveWindow():
1B8D    53                        PUSH        BX 
1B8E    89 C3                     MOV         BX,AX 
1B90    8E DA                     MOV         DS,DX 
1B92    80 BF 00 02 01            CMP         byte ptr 0x200[BX],0x01 
1B97    75 15                     JNE         L$260 
1B99    8B 87 02 02               MOV         AX,word ptr 0x202[BX] 
1B9D    8B 97 04 02               MOV         DX,word ptr 0x204[BX] 
1BA1    85 D2                     TEST        DX,DX 
1BA3    75 04                     JNE         L$259 
1BA5    85 C0                     TEST        AX,AX 
1BA7    74 05                     JE          L$260 
1BA9                          L$259:
1BA9    9A 00 00 00 00            CALL        void far HTTPRequest::RefreshReceiveWindow() 
1BAE                          L$260:
1BAE    5B                        POP         BX 
1BAF    CB                        RETF        

Routine Size: 35 bytes,    Routine Base: App_TEXT + 1B8D

1BB0                          char const far * far LoadTask::GetContentType():
1BB0    53                        PUSH        BX 
1BB1    51                        PUSH        CX 
1BB2    56                        PUSH        SI 
1BB3    57                        PUSH        DI 
1BB4    89 C3                     MOV         BX,AX 
1BB6    89 D7                     MOV         DI,DX 
1BB8    8E DA                     MOV         DS,DX 
1BBA    80 BF 00 02 01            CMP         byte ptr 0x200[BX],0x01 
1BBF    75 0E                     JNE         L$261 
1BC1    8B 87 02 02               MOV         AX,word ptr 0x202[BX] 
1BC5    8B 97 04 02               MOV         DX,word ptr 0x204[BX] 
1BC9    05 5F 06                  ADD         AX,0x065f 
1BCC    E9 7A EA                  JMP         L$46 
1BCF                          L$261:
1BCF    9A 00 00 00 00            CALL        strlen_ 
1BD4    89 DE                     MOV         SI,BX 
1BD6    01 C6                     ADD         SI,AX 
1BD8    8E DF                     MOV         DS,DI 
1BDA                          L$262:
1BDA    39 DE                     CMP         SI,BX 
1BDC    76 63                     JBE         L$266 
1BDE    4E                        DEC         SI 
1BDF    80 3C 2E                  CMP         byte ptr [SI],0x2e 
1BE2    75 F6                     JNE         L$262 
1BE4    46                        INC         SI 
1BE5    BB 40 09                  MOV         BX,offset L$419 
1BE8    B9 00 00                  MOV         CX,App_DATA2 
1BEB    89 F0                     MOV         AX,SI 
1BED    89 FA                     MOV         DX,DI 
1BEF    9A 00 00 00 00            CALL        stricmp_ 
1BF4    85 C0                     TEST        AX,AX 
1BF6    75 06                     JNE         L$263 
1BF8    B8 44 09                  MOV         AX,offset L$420 
1BFB    E9 78 00                  JMP         L$271 
1BFE                          L$263:
1BFE    BB 4E 09                  MOV         BX,offset L$421 
1C01    B9 00 00                  MOV         CX,App_DATA2 
1C04    89 F0                     MOV         AX,SI 
1C06    89 FA                     MOV         DX,DI 
1C08    9A 00 00 00 00            CALL        stricmp_ 
1C0D    85 C0                     TEST        AX,AX 
1C0F    75 05                     JNE         L$264 
1C11    B8 52 09                  MOV         AX,offset L$422 
1C14    EB 60                     JMP         L$271 
1C16                          L$264:
1C16    BB 5C 09                  MOV         BX,offset L$423 
1C19    B9 00 00                  MOV         CX,App_DATA2 
1C1C    89 F0                     MOV         AX,SI 
1C1E    89 FA                     MOV         DX,DI 
1C20    9A 00 00 00 00            CALL        stricmp_ 
1C25    85 C0                     TEST        AX,AX 
1C27    74 13                     JE          L$265 
1C29    BB 61 09                  MOV         BX,offset L$424 
1C2C    B9 00 00                  MOV         CX,App_DATA2 
1C2F    89 F0                     MOV         AX,SI 
1C31    89 FA                     MOV         DX,DI 
1C33    9A 00 00 00 00            CALL        stricmp_ 
1C38    85 C0                     TEST        AX,AX 
1C3A    75 07                     JNE         L$267 
1C3C                          L$265:
1C3C    B8 65 09                  MOV         AX,offset L$425 
1C3F    EB 35                     JMP         L$271 
1C41                          L$266:
1C41    EB 30                     JMP         L$270 
1C43                          L$267:
1C43    BB 70 09                  MOV         BX,offset L$426 
1C46    B9 00 00                  MOV         CX,App_DATA2 
1C49    89 F0                     MOV         AX,SI 
1C4B    89 FA                     MOV         DX,DI 
1C4D    9A 00 00 00 00            CALL        stricmp_ 
1C52    85 C0                     TEST        AX,AX 
1C54    74 13                     JE          L$268 
1C56    BB 74 09                  MOV         BX,offset L$427 
1C59    B9 00 00                  MOV         CX,App_DATA2 
1C5C    89 F0                     MOV         AX,SI 
1C5E    89 FA                     MOV         DX,DI 
1C60    9A 00 00 00 00            CALL        stricmp_ 
1C65    85 C0                     TEST        AX,AX 
1C67    75 05                     JNE         L$269 
1C69                          L$268:
1C69    B8 79 09                  MOV         AX,offset L$428 
1C6C    EB 08                     JMP         L$271 
1C6E                          L$269:
1C6E    B8 83 09                  MOV         AX,offset L$429 
1C71    EB 03                     JMP         L$271 
1C73                          L$270:
1C73    B8 8E 09                  MOV         AX,offset L$430 
1C76                          L$271:
1C76    BA 00 00                  MOV         DX,App_DATA2 
1C79    E9 CD E9                  JMP         L$46 

Routine Size: 204 bytes,    Routine Base: App_TEXT + 1BB0

1C7C                          long far LoadTask::GetContentSize():
1C7C    53                        PUSH        BX 
1C7D    56                        PUSH        SI 
1C7E    89 C3                     MOV         BX,AX 
1C80    8E DA                     MOV         DS,DX 
1C82    80 BF 00 02 01            CMP         byte ptr 0x200[BX],0x01 
1C87    75 1F                     JNE         L$273 
1C89    8B 87 02 02               MOV         AX,word ptr 0x202[BX] 
1C8D    8B 97 04 02               MOV         DX,word ptr 0x204[BX] 
1C91    85 D2                     TEST        DX,DX 
1C93    75 04                     JNE         L$272 
1C95    85 C0                     TEST        AX,AX 
1C97    74 0F                     JE          L$273 
1C99                          L$272:
1C99    89 C6                     MOV         SI,AX 
1C9B    8E DA                     MOV         DS,DX 
1C9D    8B 84 96 08               MOV         AX,word ptr 0x896[SI] 
1CA1    8B 94 98 08               MOV         DX,word ptr 0x898[SI] 
1CA5    5E                        POP         SI 
1CA6    5B                        POP         BX 
1CA7    CB                        RETF        
1CA8                          L$273:
1CA8    8B 87 12 02               MOV         AX,word ptr 0x212[BX] 
1CAC    8B 97 14 02               MOV         DX,word ptr 0x214[BX] 
1CB0    5E                        POP         SI 
1CB1    5B                        POP         BX 
1CB2    CB                        RETF        

Routine Size: 55 bytes,    Routine Base: App_TEXT + 1C7C

1CB3                          long far LoadTask::GetBytesDownloaded():
1CB3    53                        PUSH        BX 
1CB4    56                        PUSH        SI 
1CB5    89 C3                     MOV         BX,AX 
1CB7    8E DA                     MOV         DS,DX 
1CB9    80 BF 00 02 01            CMP         byte ptr 0x200[BX],0x01 
1CBE    75 1F                     JNE         L$275 
1CC0    8B 87 02 02               MOV         AX,word ptr 0x202[BX] 
1CC4    8B 97 04 02               MOV         DX,word ptr 0x204[BX] 
1CC8    85 D2                     TEST        DX,DX 
1CCA    75 04                     JNE         L$274 
1CCC    85 C0                     TEST        AX,AX 
1CCE    74 0F                     JE          L$275 
1CD0                          L$274:
1CD0    89 C6                     MOV         SI,AX 
1CD2    8E DA                     MOV         DS,DX 
1CD4    8B 84 9A 08               MOV         AX,word ptr 0x89a[SI] 
1CD8    8B 94 9C 08               MOV         DX,word ptr 0x89c[SI] 
1CDC    5E                        POP         SI 
1CDD    5B                        POP         BX 
1CDE    CB                        RETF        
1CDF                          L$275:
1CDF    8B 87 0E 02               MOV         AX,word ptr 0x20e[BX] 
1CE3    8B 97 10 02               MOV         DX,word ptr 0x210[BX] 
1CE7    5E                        POP         SI 
1CE8    5B                        POP         BX 
1CE9    CB                        RETF        

Routine Size: 55 bytes,    Routine Base: App_TEXT + 1CB3

1CEA                          bool far LoadTask::IsDownloadComplete():
1CEA    53                        PUSH        BX 
1CEB    51                        PUSH        CX 
1CEC    56                        PUSH        SI 
1CED    57                        PUSH        DI 
1CEE    89 C3                     MOV         BX,AX 
1CF0    8E DA                     MOV         DS,DX 
1CF2    80 BF 00 02 01            CMP         byte ptr 0x200[BX],0x01 
1CF7    75 50                     JNE         L$279 
1CF9    8B 97 02 02               MOV         DX,word ptr 0x202[BX] 
1CFD    8B 87 04 02               MOV         AX,word ptr 0x204[BX] 
1D01    85 C0                     TEST        AX,AX 
1D03    75 04                     JNE         L$276 
1D05    85 D2                     TEST        DX,DX 
1D07    74 40                     JE          L$279 
1D09                          L$276:
1D09    89 D6                     MOV         SI,DX 
1D0B    8E C0                     MOV         ES,AX 
1D0D    26 8B 8C 96 08            MOV         CX,word ptr ES:0x896[SI] 
1D12    26 8B 84 98 08            MOV         AX,word ptr ES:0x898[SI] 
1D17    26 8B BC 9A 08            MOV         DI,word ptr ES:0x89a[SI] 
1D1C    26 8B 94 9C 08            MOV         DX,word ptr ES:0x89c[SI] 
1D21    80 BF 16 02 00            CMP         byte ptr 0x216[BX],0x00 
1D26    75 2C                     JNE         L$281 
1D28    26 8A 1C                  MOV         BL,byte ptr ES:[SI] 
1D2B    80 FB 03                  CMP         BL,0x03 
1D2E    74 24                     JE          L$281 
1D30    85 C0                     TEST        AX,AX 
1D32    7F 06                     JG          L$277 
1D34    75 0E                     JNE         L$278 
1D36    85 C9                     TEST        CX,CX 
1D38    76 0A                     JBE         L$278 
1D3A                          L$277:
1D3A    39 C2                     CMP         DX,AX 
1D3C    7F 16                     JG          L$281 
1D3E    75 04                     JNE         L$278 
1D40    39 CF                     CMP         DI,CX 
1D42    73 10                     JAE         L$281 
1D44                          L$278:
1D44    30 C0                     XOR         AL,AL 
1D46    E9 00 E9                  JMP         L$46 
1D49                          L$279:
1D49    8A 87 16 02               MOV         AL,byte ptr 0x216[BX] 
1D4D    84 C0                     TEST        AL,AL 
1D4F    75 03                     JNE         L$281 
1D51                          L$280:
1D51    E9 F5 E8                  JMP         L$46 
1D54                          L$281:
1D54    B0 01                     MOV         AL,0x01 
1D56    EB F9                     JMP         L$280 

Routine Size: 110 bytes,    Routine Base: App_TEXT + 1CEA

1D58                          void far App::RequestNewPage( HTTPRequest::RequestType, char const far *, HTTPOptions far * ):
1D58    51                        PUSH        CX 
1D59    56                        PUSH        SI 
1D5A    57                        PUSH        DI 
1D5B    55                        PUSH        BP 
1D5C    89 E5                     MOV         BP,SP 
1D5E    50                        PUSH        AX 
1D5F    89 C6                     MOV         SI,AX 
1D61    89 56 FE                  MOV         word ptr -0x2[BP],DX 
1D64    8B 7E 0C                  MOV         DI,word ptr 0xc[BP] 
1D67    8B 46 0E                  MOV         AX,word ptr 0xe[BP] 
1D6A    85 C0                     TEST        AX,AX 
1D6C    75 07                     JNE         L$283 
1D6E    85 FF                     TEST        DI,DI 
1D70    75 03                     JNE         L$283 
1D72                          L$282:
1D72    E9 7E 00                  JMP         L$285 
1D75                          L$283:
1D75    8E D8                     MOV         DS,AX 
1D77    80 3D 00                  CMP         byte ptr [DI],0x00 
1D7A    74 F6                     JE          L$282 
1D7C    89 F0                     MOV         AX,SI 
1D7E    0E                        PUSH        CS 
1D7F    E8 00 00                  CALL        void far App::StopLoad() 
1D82    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1D85    C7 84 26 26 00 00         MOV         word ptr 0x2626[SI],0x0000 
1D8B    C7 84 28 26 00 00         MOV         word ptr 0x2628[SI],0x0000 
1D91    C6 84 11 24 00            MOV         byte ptr 0x2411[SI],0x00 
1D96    31 C0                     XOR         AX,AX 
1D98    50                        PUSH        AX 
1D99    FF 76 12                  PUSH        word ptr 0x12[BP] 
1D9C    FF 76 10                  PUSH        word ptr 0x10[BP] 
1D9F    FF 76 0E                  PUSH        word ptr 0xe[BP] 
1DA2    57                        PUSH        DI 
1DA3    88 D8                     MOV         AL,BL 
1DA5    98                        CBW         
1DA6    8D 94 E0 1F               LEA         DX,0x1fe0[SI] 
1DAA    89 C3                     MOV         BX,AX 
1DAC    89 D0                     MOV         AX,DX 
1DAE    8C DA                     MOV         DX,DS 
1DB0    0E                        PUSH        CS 
1DB1    E8 00 00                  CALL        void far LoadTask::Load( HTTPRequest::RequestType, char const far *, HTTPOptions far *, int ) 
1DB4    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1DB7    C6 84 10 24 01            MOV         byte ptr 0x2410[SI],0x01 
1DBC    C7 84 14 24 00 00         MOV         word ptr 0x2414[SI],0x0000 
1DC2    C7 84 16 24 00 00         MOV         word ptr 0x2416[SI],0x0000 
1DC8    80 BC E0 21 01            CMP         byte ptr 0x21e0[SI],0x01 
1DCD    75 24                     JNE         L$285 
1DCF    8B 94 E2 21               MOV         DX,word ptr 0x21e2[SI] 
1DD3    8B 84 E4 21               MOV         AX,word ptr 0x21e4[SI] 
1DD7    85 C0                     TEST        AX,AX 
1DD9    75 04                     JNE         L$284 
1DDB    85 D2                     TEST        DX,DX 
1DDD    74 14                     JE          L$285 
1DDF                          L$284:
1DDF    31 C0                     XOR         AX,AX 
1DE1    50                        PUSH        AX 
1DE2    8D 84 22 1D               LEA         AX,0x1d22[SI] 
1DE6    BB 98 09                  MOV         BX,offset L$431 
1DE9    B9 00 00                  MOV         CX,App_DATA2 
1DEC    8C DA                     MOV         DX,DS 
1DEE    9A 00 00 00 00            CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
1DF3                          L$285:
1DF3    89 EC                     MOV         SP,BP 
1DF5                          L$286:
1DF5    5D                        POP         BP 
1DF6    5F                        POP         DI 
1DF7    5E                        POP         SI 
1DF8    59                        POP         CX 
1DF9    CA 08 00                  RETF        0x0008 

Routine Size: 164 bytes,    Routine Base: App_TEXT + 1D58

1DFC                          void far App::OpenURL( HTTPRequest::RequestType, char const far *, HTTPOptions far * ):
1DFC    51                        PUSH        CX 
1DFD    56                        PUSH        SI 
1DFE    57                        PUSH        DI 
1DFF    55                        PUSH        BP 
1E00    89 E5                     MOV         BP,SP 
1E02    89 C7                     MOV         DI,AX 
1E04    89 D6                     MOV         SI,DX 
1E06    88 D8                     MOV         AL,BL 
1E08    FF 76 12                  PUSH        word ptr 0x12[BP] 
1E0B    FF 76 10                  PUSH        word ptr 0x10[BP] 
1E0E    FF 76 0E                  PUSH        word ptr 0xe[BP] 
1E11    FF 76 0C                  PUSH        word ptr 0xc[BP] 
1E14    98                        CBW         
1E15    89 C3                     MOV         BX,AX 
1E17    89 F8                     MOV         AX,DI 
1E19    0E                        PUSH        CS 
1E1A    E8 00 00                  CALL        void far App::RequestNewPage( HTTPRequest::RequestType, char const far *, HTTPOptions far * ) 
1E1D    8B 5E 0C                  MOV         BX,word ptr 0xc[BP] 
1E20    8B 4E 0E                  MOV         CX,word ptr 0xe[BP] 
1E23    89 F8                     MOV         AX,DI 
1E25    89 F2                     MOV         DX,SI 
1E27    0E                        PUSH        CS 
1E28    E8 00 00                  CALL        void far App::AddPageHistoryEntry( char const far * ) 
1E2B    EB C8                     JMP         L$286 

Routine Size: 49 bytes,    Routine Base: App_TEXT + 1DFC

1E2D                          void far App::AddPageHistoryEntry( char const far * ):
1E2D    56                        PUSH        SI 
1E2E    57                        PUSH        DI 
1E2F    55                        PUSH        BP 
1E30    89 E5                     MOV         BP,SP 
1E32    83 EC 0A                  SUB         SP,0x000a 
1E35    89 C6                     MOV         SI,AX 
1E37    89 56 FE                  MOV         word ptr -0x2[BP],DX 
1E3A    89 DF                     MOV         DI,BX 
1E3C    89 4E FC                  MOV         word ptr -0x4[BP],CX 
1E3F    85 C9                     TEST        CX,CX 
1E41    75 04                     JNE         L$287 
1E43    85 DB                     TEST        BX,BX 
1E45    74 68                     JE          L$289 
1E47                          L$287:
1E47    8E D9                     MOV         DS,CX 
1E49    80 3D 00                  CMP         byte ptr [DI],0x00 
1E4C    74 61                     JE          L$289 
1E4E    89 D8                     MOV         AX,BX 
1E50    89 CA                     MOV         DX,CX 
1E52    9A 00 00 00 00            CALL        strlen_ 
1E57    40                        INC         AX 
1E58    89 46 F6                  MOV         word ptr -0xa[BP],AX 
1E5B    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1E5E    C5 9C 1A 26               LDS         BX,dword ptr 0x261a[SI] 
1E62    80 3F 00                  CMP         byte ptr [BX],0x00 
1E65    74 11                     JE          L$288 
1E67    89 D8                     MOV         AX,BX 
1E69    8C DA                     MOV         DX,DS 
1E6B    9A 00 00 00 00            CALL        strlen_ 
1E70    40                        INC         AX 
1E71    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1E74    01 84 1A 26               ADD         word ptr 0x261a[SI],AX 
1E78                          L$288:
1E78    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1E7B    8B 94 1A 26               MOV         DX,word ptr 0x261a[SI] 
1E7F    03 56 F6                  ADD         DX,word ptr -0xa[BP] 
1E82    8D 84 19 26               LEA         AX,0x2619[SI] 
1E86    39 C2                     CMP         DX,AX 
1E88    76 51                     JBE         L$291 
1E8A    8D 84 19 24               LEA         AX,0x2419[SI] 
1E8E    89 46 FA                  MOV         word ptr -0x6[BP],AX 
1E91    8C DA                     MOV         DX,DS 
1E93    9A 00 00 00 00            CALL        strlen_ 
1E98    89 46 F8                  MOV         word ptr -0x8[BP],AX 
1E9B    85 C0                     TEST        AX,AX 
1E9D    75 13                     JNE         L$290 
1E9F    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
1EA2    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1EA5    89 84 1A 26               MOV         word ptr 0x261a[SI],AX 
1EA9    8C 9C 1C 26               MOV         word ptr 0x261c[SI],DS 
1EAD    EB 2C                     JMP         L$291 
1EAF                          L$289:
1EAF    E9 08 04                  JMP         L$320 
1EB2                          L$290:
1EB2    B8 00 02                  MOV         AX,0x0200 
1EB5    2B 46 F8                  SUB         AX,word ptr -0x8[BP] 
1EB8    48                        DEC         AX 
1EB9    50                        PUSH        AX 
1EBA    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
1EBD    03 5E F8                  ADD         BX,word ptr -0x8[BP] 
1EC0    43                        INC         BX 
1EC1    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
1EC4    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
1EC7    89 CA                     MOV         DX,CX 
1EC9    9A 00 00 00 00            CALL        memmove_ 
1ECE    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
1ED1    40                        INC         AX 
1ED2    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1ED5    29 84 1A 26               SUB         word ptr 0x261a[SI],AX 
1ED9    EB 9D                     JMP         L$288 
1EDB                          L$291:
1EDB    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1EDE    8B 84 1A 26               MOV         AX,word ptr 0x261a[SI] 
1EE2    8B 94 1C 26               MOV         DX,word ptr 0x261c[SI] 
1EE6    89 FB                     MOV         BX,DI 
1EE8    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
1EEB    9A 00 00 00 00            CALL        strcpy_ 
1EF0    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1EF3    8B 84 1A 26               MOV         AX,word ptr 0x261a[SI] 
1EF7    8B 94 1C 26               MOV         DX,word ptr 0x261c[SI] 
1EFB    03 46 F6                  ADD         AX,word ptr -0xa[BP] 
1EFE    8D 9C 19 24               LEA         BX,0x2419[SI] 
1F02    89 C1                     MOV         CX,AX 
1F04    29 D9                     SUB         CX,BX 
1F06    BB 00 02                  MOV         BX,0x0200 
1F09    29 CB                     SUB         BX,CX 
1F0B    89 D9                     MOV         CX,BX 
1F0D    31 DB                     XOR         BX,BX 
1F0F    9A 00 00 00 00            CALL        memset_ 
1F14    EB 99                     JMP         L$289 

Routine Size: 233 bytes,    Routine Base: App_TEXT + 1E2D

1F16                          void far App::DownloadURL( char const far * ):
1F16    56                        PUSH        SI 
1F17    57                        PUSH        DI 
1F18    89 C6                     MOV         SI,AX 
1F1A    89 D7                     MOV         DI,DX 
1F1C    85 C9                     TEST        CX,CX 
1F1E    75 04                     JNE         L$292 
1F20    85 DB                     TEST        BX,BX 
1F22    74 07                     JE          L$293 
1F24                          L$292:
1F24    8E D9                     MOV         DS,CX 
1F26    80 3F 00                  CMP         byte ptr [BX],0x00 
1F29    75 17                     JNE         L$294 
1F2B                          L$293:
1F2B    31 C0                     XOR         AX,AX 
1F2D    50                        PUSH        AX 
1F2E    8D 84 22 1D               LEA         AX,0x1d22[SI] 
1F32    BB B0 09                  MOV         BX,offset L$432 
1F35    B9 00 00                  MOV         CX,App_DATA2 
1F38    89 FA                     MOV         DX,DI 
1F3A    9A 00 00 00 00            CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
1F3F    5F                        POP         DI 
1F40    5E                        POP         SI 
1F41    CB                        RETF        
1F42                          L$294:
1F42    31 C0                     XOR         AX,AX 
1F44    50                        PUSH        AX 
1F45    50                        PUSH        AX 
1F46    51                        PUSH        CX 
1F47    53                        PUSH        BX 
1F48    31 DB                     XOR         BX,BX 
1F4A    89 F0                     MOV         AX,SI 
1F4C    0E                        PUSH        CS 
1F4D    E8 00 00                  CALL        void far App::RequestNewPage( HTTPRequest::RequestType, char const far *, HTTPOptions far * ) 
1F50    8E DF                     MOV         DS,DI 
1F52    C6 84 11 24 01            MOV         byte ptr 0x2411[SI],0x01 
1F57    8D 84 E0 1F               LEA         AX,0x1fe0[SI] 
1F5B    89 FA                     MOV         DX,DI 
1F5D    0E                        PUSH        CS 
1F5E    E8 00 00                  CALL        char const far * far LoadTask::GetURL() 
1F61    89 C3                     MOV         BX,AX 
1F63    89 D1                     MOV         CX,DX 
1F65    89 F0                     MOV         AX,SI 
1F67    89 FA                     MOV         DX,DI 
1F69    0E                        PUSH        CS 
1F6A    E8 00 00                  CALL        void far App::AddPageHistoryEntry( char const far * ) 
1F6D    5F                        POP         DI 
1F6E    5E                        POP         SI 
1F6F    CB                        RETF        

Routine Size: 90 bytes,    Routine Base: App_TEXT + 1F16

1F70                          void far App::StopLoad():
1F70    53                        PUSH        BX 
1F71    51                        PUSH        CX 
1F72    56                        PUSH        SI 
1F73    89 C6                     MOV         SI,AX 
1F75    89 D1                     MOV         CX,DX 
1F77    31 DB                     XOR         BX,BX 
1F79    0E                        PUSH        CS 
1F7A    E8 00 00                  CALL        void far App::SetBulkTransferActive( bool ) 
1F7D    8E D9                     MOV         DS,CX 
1F7F    C6 84 11 24 00            MOV         byte ptr 0x2411[SI],0x00 
1F84    C6 84 13 24 00            MOV         byte ptr 0x2413[SI],0x00 
1F89    C7 84 14 24 00 00         MOV         word ptr 0x2414[SI],0x0000 
1F8F    C7 84 16 24 00 00         MOV         word ptr 0x2416[SI],0x0000 
1F95    8D 84 E0 1F               LEA         AX,0x1fe0[SI] 
1F99    89 CA                     MOV         DX,CX 
1F9B    0E                        PUSH        CS 
1F9C    E8 00 00                  CALL        void far LoadTask::Stop() 
1F9F    8D 84 F8 21               LEA         AX,0x21f8[SI] 
1FA3    89 CA                     MOV         DX,CX 
1FA5    0E                        PUSH        CS 
1FA6    E8 00 00                  CALL        void far LoadTask::Stop() 
1FA9    E9 9E E6                  JMP         L$47 

Routine Size: 60 bytes,    Routine Base: App_TEXT + 1F70

1FAC                          void far App::FinishFileDownload():
1FAC    53                        PUSH        BX 
1FAD    51                        PUSH        CX 
1FAE    56                        PUSH        SI 
1FAF    57                        PUSH        DI 
1FB0    55                        PUSH        BP 
1FB1    89 E5                     MOV         BP,SP 
1FB3    83 EC 66                  SUB         SP,0x0066 
1FB6    89 C6                     MOV         SI,AX 
1FB8    89 56 FE                  MOV         word ptr -0x2[BP],DX 
1FBB    8E DA                     MOV         DS,DX 
1FBD    8B 94 EA 21               MOV         DX,word ptr 0x21ea[SI] 
1FC1    8B 84 EC 21               MOV         AX,word ptr 0x21ec[SI] 
1FC5    85 C0                     TEST        AX,AX 
1FC7    75 07                     JNE         L$295 
1FC9    85 D2                     TEST        DX,DX 
1FCB    75 03                     JNE         L$295 
1FCD    E9 76 E6                  JMP         L$44 
1FD0                          L$295:
1FD0    8D 84 E0 1F               LEA         AX,0x1fe0[SI] 
1FD4    8C DA                     MOV         DX,DS 
1FD6    0E                        PUSH        CS 
1FD7    E8 00 00                  CALL        long far LoadTask::GetBytesDownloaded() 
1FDA    89 46 FA                  MOV         word ptr -0x6[BP],AX 
1FDD    89 56 FC                  MOV         word ptr -0x4[BP],DX 
1FE0    9A 00 00 00 00            CALL        clock_ 
1FE5    89 C3                     MOV         BX,AX 
1FE7    89 D1                     MOV         CX,DX 
1FE9    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1FEC    8B 94 24 26               MOV         DX,word ptr 0x2624[SI] 
1FF0    0B 94 22 26               OR          DX,word ptr 0x2622[SI] 
1FF4    74 0A                     JE          L$296 
1FF6    8B 84 22 26               MOV         AX,word ptr 0x2622[SI] 
1FFA    8B 94 24 26               MOV         DX,word ptr 0x2624[SI] 
1FFE    EB 08                     JMP         L$297 
2000                          L$296:
2000    8B 84 1E 26               MOV         AX,word ptr 0x261e[SI] 
2004    8B 94 20 26               MOV         DX,word ptr 0x2620[SI] 
2008                          L$297:
2008    89 D7                     MOV         DI,DX 
200A    09 C7                     OR          DI,AX 
200C    74 0A                     JE          L$298 
200E    29 C3                     SUB         BX,AX 
2010    89 D8                     MOV         AX,BX 
2012    19 D1                     SBB         CX,DX 
2014    89 CA                     MOV         DX,CX 
2016    EB 04                     JMP         L$299 
2018                          L$298:
2018    31 C0                     XOR         AX,AX 
201A    31 D2                     XOR         DX,DX 
201C                          L$299:
201C    52                        PUSH        DX 
201D    50                        PUSH        AX 
201E    FF 76 FC                  PUSH        word ptr -0x4[BP] 
2021    FF 76 FA                  PUSH        word ptr -0x6[BP] 
2024    BB 60 00                  MOV         BX,0x0060 
2027    8C D2                     MOV         DX,SS 
2029    8D 46 9A                  LEA         AX,-0x66[BP] 
202C    E8 00 00                  CALL        void far FormatDownloadResult( char far *, int, long, long unsigned ) 
202F    31 DB                     XOR         BX,BX 
2031    89 F0                     MOV         AX,SI 
2033    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
2036    0E                        PUSH        CS 
2037    E8 00 00                  CALL        void far App::SetBulkTransferActive( bool ) 
203A    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
203D    8B 84 EA 21               MOV         AX,word ptr 0x21ea[SI] 
2041    8B 94 EC 21               MOV         DX,word ptr 0x21ec[SI] 
2045    C7 84 EA 21 00 00         MOV         word ptr 0x21ea[SI],0x0000 
204B    C7 84 EC 21 00 00         MOV         word ptr 0x21ec[SI],0x0000 
2051    9A 00 00 00 00            CALL        fclose_ 
2056    8D 84 E0 1F               LEA         AX,0x1fe0[SI] 
205A    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
205D    0E                        PUSH        CS 
205E    E8 00 00                  CALL        void far LoadTask::Stop() 
2061    31 C0                     XOR         AX,AX 
2063    50                        PUSH        AX 
2064    8D 84 22 1D               LEA         AX,0x1d22[SI] 
2068    8C D1                     MOV         CX,SS 
206A    8D 5E 9A                  LEA         BX,-0x66[BP] 
206D    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
2070    9A 00 00 00 00            CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
2075    E9 CE E5                  JMP         L$44 

Routine Size: 204 bytes,    Routine Base: App_TEXT + 1FAC

2078                          void far App::SetBulkTransferActive( bool ):
2078    51                        PUSH        CX 
2079    56                        PUSH        SI 
207A    57                        PUSH        DI 
207B    89 C6                     MOV         SI,AX 
207D    89 D7                     MOV         DI,DX 
207F    88 D9                     MOV         CL,BL 
2081    8E DA                     MOV         DS,DX 
2083    3A 9C 12 24               CMP         BL,byte ptr 0x2412[SI] 
2087    74 5D                     JE          L$306 
2089    84 DB                     TEST        BL,BL 
208B    74 04                     JE          L$300 
208D    B0 01                     MOV         AL,0x01 
208F    EB 02                     JMP         L$301 
2091                          L$300:
2091    30 C0                     XOR         AL,AL 
2093                          L$301:
2093    8E DF                     MOV         DS,DI 
2095    88 84 12 24               MOV         byte ptr 0x2412[SI],AL 
2099    84 C9                     TEST        CL,CL 
209B    74 1B                     JE          L$302 
209D    9A 00 00 00 00            CALL        clock_ 
20A2    8E DF                     MOV         DS,DI 
20A4    89 84 1E 26               MOV         word ptr 0x261e[SI],AX 
20A8    89 94 20 26               MOV         word ptr 0x2620[SI],DX 
20AC    C7 84 22 26 00 00         MOV         word ptr 0x2622[SI],0x0000 
20B2    C7 84 24 26 00 00         MOV         word ptr 0x2624[SI],0x0000 
20B8                          L$302:
20B8    36 8B 1E 00 00            MOV         BX,word ptr SS:NetworkDriver far * far Platform::network 
20BD    36 8B 16 02 00            MOV         DX,word ptr SS:NetworkDriver far * far Platform::network+0x2 
20C2    85 D2                     TEST        DX,DX 
20C4    75 04                     JNE         L$303 
20C6    85 DB                     TEST        BX,BX 
20C8    74 1C                     JE          L$306 
20CA                          L$303:
20CA    8E DA                     MOV         DS,DX 
20CC    C5 37                     LDS         SI,dword ptr [BX] 
20CE    84 C9                     TEST        CL,CL 
20D0    74 04                     JE          L$304 
20D2    B3 01                     MOV         BL,0x01 
20D4    EB 02                     JMP         L$305 
20D6                          L$304:
20D6    30 DB                     XOR         BL,BL 
20D8                          L$305:
20D8    30 FF                     XOR         BH,BH 
20DA    36 A1 00 00               MOV         AX,word ptr SS:NetworkDriver far * far Platform::network 
20DE    36 8B 16 02 00            MOV         DX,word ptr SS:NetworkDriver far * far Platform::network+0x2 
20E3    FF 5C 10                  CALL        dword ptr 0x10[SI] 
20E6                          L$306:
20E6    5F                        POP         DI 
20E7    5E                        POP         SI 
20E8    59                        POP         CX 
20E9    CB                        RETF        

Routine Size: 114 bytes,    Routine Base: App_TEXT + 2078

20EA                          void far App::PumpBulkTransfer():
20EA    53                        PUSH        BX 
20EB    56                        PUSH        SI 
20EC    36 8B 1E 00 00            MOV         BX,word ptr SS:NetworkDriver far * far Platform::network 
20F1    36 8B 16 02 00            MOV         DX,word ptr SS:NetworkDriver far * far Platform::network+0x2 
20F6    85 D2                     TEST        DX,DX 
20F8    75 04                     JNE         L$307 
20FA    85 DB                     TEST        BX,BX 
20FC    74 09                     JE          L$308 
20FE                          L$307:
20FE    8E DA                     MOV         DS,DX 
2100    C5 37                     LDS         SI,dword ptr [BX] 
2102    89 D8                     MOV         AX,BX 
2104    FF 5C 08                  CALL        dword ptr 0x8[SI] 
2107                          L$308:
2107    5E                        POP         SI 
2108    5B                        POP         BX 
2109    CB                        RETF        

Routine Size: 32 bytes,    Routine Base: App_TEXT + 20EA

210A                          void far App::HandleEmptyRead( char const far *, LoadTask far &, long unsigned far &, bool ):
210A    56                        PUSH        SI 
210B    57                        PUSH        DI 
210C    55                        PUSH        BP 
210D    89 E5                     MOV         BP,SP 
210F    8B 76 0A                  MOV         SI,word ptr 0xa[BP] 
2112    8B 4E 0C                  MOV         CX,word ptr 0xc[BP] 
2115    89 F0                     MOV         AX,SI 
2117    89 CA                     MOV         DX,CX 
2119    0E                        PUSH        CS 
211A    E8 00 00                  CALL        bool far LoadTask::HasContent() 
211D    84 C0                     TEST        AL,AL 
211F    74 41                     JE          L$311 
2121    89 F0                     MOV         AX,SI 
2123    89 CA                     MOV         DX,CX 
2125    0E                        PUSH        CS 
2126    E8 00 00                  CALL        bool far LoadTask::IsDownloadComplete() 
2129    84 C0                     TEST        AL,AL 
212B    75 35                     JNE         L$311 
212D    8E D9                     MOV         DS,CX 
212F    8B 9C 0A 02               MOV         BX,word ptr 0x20a[SI] 
2133    8B 94 0C 02               MOV         DX,word ptr 0x20c[SI] 
2137    85 D2                     TEST        DX,DX 
2139    75 27                     JNE         L$311 
213B    85 DB                     TEST        BX,BX 
213D    75 23                     JNE         L$311 
213F    36 8B 1E 00 00            MOV         BX,word ptr SS:NetworkDriver far * far Platform::network 
2144    36 8B 16 02 00            MOV         DX,word ptr SS:NetworkDriver far * far Platform::network+0x2 
2149    85 D2                     TEST        DX,DX 
214B    75 04                     JNE         L$309 
214D    85 DB                     TEST        BX,BX 
214F    74 09                     JE          L$310 
2151                          L$309:
2151    8E DA                     MOV         DS,DX 
2153    C5 3F                     LDS         DI,dword ptr [BX] 
2155    89 D8                     MOV         AX,BX 
2157    FF 5D 0C                  CALL        dword ptr 0xc[DI] 
215A                          L$310:
215A    89 F0                     MOV         AX,SI 
215C    89 CA                     MOV         DX,CX 
215E    0E                        PUSH        CS 
215F    E8 00 00                  CALL        void far LoadTask::RefreshReceiveWindow() 
2162                          L$311:
2162    5D                        POP         BP 
2163    5F                        POP         DI 
2164    5E                        POP         SI 
2165    CA 0A 00                  RETF        0x000a 

Routine Size: 94 bytes,    Routine Base: App_TEXT + 210A

2168                          void far App::UpdateIdleNetwork():
2168    53                        PUSH        BX 
2169    51                        PUSH        CX 
216A    56                        PUSH        SI 
216B    55                        PUSH        BP 
216C    31 ED                     XOR         BP,BP 
216E    89 C3                     MOV         BX,AX 
2170    89 D1                     MOV         CX,DX 
2172    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
2176    24 01                     AND         AL,0x01 
2178    74 03                     JE          L$313 
217A                          L$312:
217A    E9 84 00                  JMP         L$318 
217D                          L$313:
217D    8B 96 00 00               MOV         DX,word ptr NetworkDriver far * far Platform::network[BP] 
2181    36 A1 02 00               MOV         AX,word ptr SS:NetworkDriver far * far Platform::network+0x2 
2185    85 C0                     TEST        AX,AX 
2187    75 04                     JNE         L$314 
2189    85 D2                     TEST        DX,DX 
218B    74 ED                     JE          L$312 
218D                          L$314:
218D    8D 87 E0 1F               LEA         AX,0x1fe0[BX] 
2191    89 CA                     MOV         DX,CX 
2193    0E                        PUSH        CS 
2194    E8 00 00                  CALL        bool far LoadTask::NeedsNetworkIdle() 
2197    84 C0                     TEST        AL,AL 
2199    75 0E                     JNE         L$315 
219B    8D 87 F8 21               LEA         AX,0x21f8[BX] 
219F    89 CA                     MOV         DX,CX 
21A1    0E                        PUSH        CS 
21A2    E8 00 00                  CALL        bool far LoadTask::NeedsNetworkIdle() 
21A5    84 C0                     TEST        AL,AL 
21A7    74 0F                     JE          L$316 
21A9                          L$315:
21A9    8E D9                     MOV         DS,CX 
21AB    8D B7 E4 02               LEA         SI,0x2e4[BX] 
21AF    8B 44 02                  MOV         AX,word ptr 0x2[SI] 
21B2    2B 04                     SUB         AX,word ptr [SI] 
21B4    85 C0                     TEST        AX,AX 
21B6    7E 3B                     JLE         L$317 
21B8                          L$316:
21B8    8D 87 E0 1F               LEA         AX,0x1fe0[BX] 
21BC    89 CA                     MOV         DX,CX 
21BE    0E                        PUSH        CS 
21BF    E8 00 00                  CALL        bool far LoadTask::IsBusy() 
21C2    84 C0                     TEST        AL,AL 
21C4    75 3B                     JNE         L$318 
21C6    8D 87 F8 21               LEA         AX,0x21f8[BX] 
21CA    89 CA                     MOV         DX,CX 
21CC    0E                        PUSH        CS 
21CD    E8 00 00                  CALL        bool far LoadTask::IsBusy() 
21D0    84 C0                     TEST        AL,AL 
21D2    75 2D                     JNE         L$318 
21D4    8E D9                     MOV         DS,CX 
21D6    8D B7 F0 12               LEA         SI,0x12f0[BX] 
21DA    80 7C 04 05               CMP         byte ptr 0x4[SI],0x05 
21DE    75 21                     JNE         L$318 
21E0    80 7F 40 00               CMP         byte ptr 0x40[BX],0x00 
21E4    74 1B                     JE          L$318 
21E6    81 C3 E4 02               ADD         BX,0x02e4 
21EA    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
21ED    2B 07                     SUB         AX,word ptr [BX] 
21EF    85 C0                     TEST        AX,AX 
21F1    7F 0E                     JG          L$318 
21F3                          L$317:
21F3    C5 9E 00 00               LDS         BX,dword ptr NetworkDriver far * far Platform::network[BP] 
21F7    C4 37                     LES         SI,dword ptr [BX] 
21F9    89 D8                     MOV         AX,BX 
21FB    8C DA                     MOV         DX,DS 
21FD    26 FF 5C 0C               CALL        dword ptr ES:0xc[SI] 
2201                          L$318:
2201    5D                        POP         BP 
2202    E9 45 E4                  JMP         L$47 

Routine Size: 157 bytes,    Routine Base: App_TEXT + 2168

2205                          void far App::ShowErrorPage( char const far * ):
2205    56                        PUSH        SI 
2206    57                        PUSH        DI 
2207    55                        PUSH        BP 
2208    89 E5                     MOV         BP,SP 
220A    83 EC 06                  SUB         SP,0x0006 
220D    89 C7                     MOV         DI,AX 
220F    89 D6                     MOV         SI,DX 
2211    89 5E FC                  MOV         word ptr -0x4[BP],BX 
2214    89 4E FE                  MOV         word ptr -0x2[BP],CX 
2217    0E                        PUSH        CS 
2218    E8 00 00                  CALL        void far App::StopLoad() 
221B    89 F8                     MOV         AX,DI 
221D    89 F2                     MOV         DX,SI 
221F    0E                        PUSH        CS 
2220    E8 00 00                  CALL        void far App::ResetPage() 
2223    BB C3 09                  MOV         BX,offset L$433 
2226    B9 00 00                  MOV         CX,App_DATA2 
2229    89 F8                     MOV         AX,DI 
222B    89 F2                     MOV         DX,SI 
222D    9A 00 00 00 00            CALL        void far Page::SetTitle( char const far * ) 
2232    8D 85 E0 1F               LEA         AX,0x1fe0[DI] 
2236    89 F2                     MOV         DX,SI 
2238    0E                        PUSH        CS 
2239    E8 00 00                  CALL        char const far * far LoadTask::GetURL() 
223C    89 FB                     MOV         BX,DI 
223E    83 C3 42                  ADD         BX,0x0042 
2241    89 5E FA                  MOV         word ptr -0x6[BP],BX 
2244    89 C3                     MOV         BX,AX 
2246    89 D1                     MOV         CX,DX 
2248    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
224B    89 F2                     MOV         DX,SI 
224D    9A 00 00 00 00            CALL        strcpy_ 
2252    8D 85 22 1D               LEA         AX,0x1d22[DI] 
2256    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
2259    89 F1                     MOV         CX,SI 
225B    89 F2                     MOV         DX,SI 
225D    9A 00 00 00 00            CALL        void far AppInterface::UpdateAddressBar( URL const far & ) 
2262    81 C7 F0 12               ADD         DI,0x12f0 
2266    BB C9 09                  MOV         BX,offset L$434 
2269    B9 00 00                  MOV         CX,App_DATA2 
226C    89 F8                     MOV         AX,DI 
226E    89 F2                     MOV         DX,SI 
2270    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
2275    BB D0 09                  MOV         BX,offset L$435 
2278    B9 00 00                  MOV         CX,App_DATA2 
227B    89 F8                     MOV         AX,DI 
227D    89 F2                     MOV         DX,SI 
227F    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
2284    BB EC 09                  MOV         BX,offset L$436 
2287    B9 00 00                  MOV         CX,App_DATA2 
228A    89 F8                     MOV         AX,DI 
228C    89 F2                     MOV         DX,SI 
228E    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
2293    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
2296    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
2299    89 F8                     MOV         AX,DI 
229B    89 F2                     MOV         DX,SI 
229D    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
22A2    BB F1 09                  MOV         BX,offset L$437 
22A5                          L$319:
22A5    B9 00 00                  MOV         CX,App_DATA2 
22A8    89 F8                     MOV         AX,DI 
22AA    89 F2                     MOV         DX,SI 
22AC    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
22B1    89 F8                     MOV         AX,DI 
22B3    89 F2                     MOV         DX,SI 
22B5    9A 00 00 00 00            CALL        void far HTMLParser::Finish() 
22BA                          L$320:
22BA    89 EC                     MOV         SP,BP 
22BC    5D                        POP         BP 
22BD    5F                        POP         DI 
22BE    5E                        POP         SI 
22BF    CB                        RETF        

Routine Size: 187 bytes,    Routine Base: App_TEXT + 2205

22C0                          void far App::ShowNoHTTPSPage():
22C0    53                        PUSH        BX 
22C1    51                        PUSH        CX 
22C2    56                        PUSH        SI 
22C3    57                        PUSH        DI 
22C4    55                        PUSH        BP 
22C5    89 E5                     MOV         BP,SP 
22C7    83 EC 06                  SUB         SP,0x0006 
22CA    89 C7                     MOV         DI,AX 
22CC    89 D6                     MOV         SI,DX 
22CE    0E                        PUSH        CS 
22CF    E8 00 00                  CALL        void far App::ResetPage() 
22D2    BB F9 09                  MOV         BX,offset L$438 
22D5    B9 00 00                  MOV         CX,App_DATA2 
22D8    89 F8                     MOV         AX,DI 
22DA    89 F2                     MOV         DX,SI 
22DC    9A 00 00 00 00            CALL        void far Page::SetTitle( char const far * ) 
22E1    89 F8                     MOV         AX,DI 
22E3    05 E0 1F                  ADD         AX,0x1fe0 
22E6    89 46 FE                  MOV         word ptr -0x2[BP],AX 
22E9    89 F2                     MOV         DX,SI 
22EB    0E                        PUSH        CS 
22EC    E8 00 00                  CALL        char const far * far LoadTask::GetURL() 
22EF    89 FB                     MOV         BX,DI 
22F1    83 C3 42                  ADD         BX,0x0042 
22F4    89 5E FC                  MOV         word ptr -0x4[BP],BX 
22F7    89 C3                     MOV         BX,AX 
22F9    89 D1                     MOV         CX,DX 
22FB    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
22FE    89 F2                     MOV         DX,SI 
2300    9A 00 00 00 00            CALL        strcpy_ 
2305    8D 85 22 1D               LEA         AX,0x1d22[DI] 
2309    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
230C    89 F1                     MOV         CX,SI 
230E    89 F2                     MOV         DX,SI 
2310    9A 00 00 00 00            CALL        void far AppInterface::UpdateAddressBar( URL const far & ) 
2315    89 F8                     MOV         AX,DI 
2317    89 F2                     MOV         DX,SI 
2319    0E                        PUSH        CS 
231A    E8 00 00                  CALL        void far App::StopLoad() 
231D    36 8B 1E 00 00            MOV         BX,word ptr SS:char const far * far frogFindURL 
2322    36 8B 0E 02 00            MOV         CX,word ptr SS:char const far * far frogFindURL+0x2 
2327    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
232A    89 F2                     MOV         DX,SI 
232C    9A 00 00 00 00            CALL        strcpy_ 
2331    B8 E1 01                  MOV         AX,0x01e1 
2334    50                        PUSH        AX 
2335    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
2338    89 F2                     MOV         DX,SI 
233A    0E                        PUSH        CS 
233B    E8 00 00                  CALL        char const far * far LoadTask::GetURL() 
233E    89 FB                     MOV         BX,DI 
2340    83 C3 61                  ADD         BX,0x0061 
2343    89 5E FA                  MOV         word ptr -0x6[BP],BX 
2346    89 C3                     MOV         BX,AX 
2348    89 D1                     MOV         CX,DX 
234A    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
234D    89 F2                     MOV         DX,SI 
234F    9A 00 00 00 00            CALL        strncpy_ 
2354    81 C7 F0 12               ADD         DI,0x12f0 
2358    BB 0B 0A                  MOV         BX,offset L$439 
235B    B9 00 00                  MOV         CX,App_DATA2 
235E    89 F8                     MOV         AX,DI 
2360    89 F2                     MOV         DX,SI 
2362    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
2367    BB 12 0A                  MOV         BX,offset L$440 
236A    B9 00 00                  MOV         CX,App_DATA2 
236D    89 F8                     MOV         AX,DI 
236F    89 F2                     MOV         DX,SI 
2371    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
2376    BB 2D 0A                  MOV         BX,offset L$441 
2379    B9 00 00                  MOV         CX,App_DATA2 
237C    89 F8                     MOV         AX,DI 
237E    89 F2                     MOV         DX,SI 
2380    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
2385    BB 32 0A                  MOV         BX,offset L$442 
2388    B9 00 00                  MOV         CX,App_DATA2 
238B    89 F8                     MOV         AX,DI 
238D    89 F2                     MOV         DX,SI 
238F    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
2394    BB 61 0A                  MOV         BX,offset L$443 
2397    B9 00 00                  MOV         CX,App_DATA2 
239A    89 F8                     MOV         AX,DI 
239C    89 F2                     MOV         DX,SI 
239E    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
23A3    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
23A6    89 F1                     MOV         CX,SI 
23A8    89 F8                     MOV         AX,DI 
23AA    89 F2                     MOV         DX,SI 
23AC    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
23B1    BB 6B 0A                  MOV         BX,offset L$444 
23B4    B9 00 00                  MOV         CX,App_DATA2 
23B7    89 F8                     MOV         AX,DI 
23B9    89 F2                     MOV         DX,SI 
23BB    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
23C0    BB 8E 0A                  MOV         BX,offset L$445 
23C3    B9 00 00                  MOV         CX,App_DATA2 
23C6    89 F8                     MOV         AX,DI 
23C8    89 F2                     MOV         DX,SI 
23CA    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
23CF    89 F8                     MOV         AX,DI 
23D1    89 F2                     MOV         DX,SI 
23D3    9A 00 00 00 00            CALL        void far HTMLParser::Finish() 
23D8    E9 6B E2                  JMP         L$44 

Routine Size: 283 bytes,    Routine Base: App_TEXT + 22C0

23DB                          void far App::PreviousPage():
23DB    53                        PUSH        BX 
23DC    56                        PUSH        SI 
23DD    89 C6                     MOV         SI,AX 
23DF    8E DA                     MOV         DS,DX 
23E1    05 19 24                  ADD         AX,0x2419 
23E4    3B 84 1A 26               CMP         AX,word ptr 0x261a[SI] 
23E8    73 2F                     JAE         L$323 
23EA    8D 84 19 24               LEA         AX,0x2419[SI] 
23EE                          L$321:
23EE    FF 8C 1A 26               DEC         word ptr 0x261a[SI] 
23F2    3B 84 1A 26               CMP         AX,word ptr 0x261a[SI] 
23F6    73 0B                     JAE         L$322 
23F8    C4 9C 1A 26               LES         BX,dword ptr 0x261a[SI] 
23FC    26 80 7F FF 00            CMP         byte ptr ES:-0x1[BX],0x00 
2401    75 EB                     JNE         L$321 
2403                          L$322:
2403    31 C0                     XOR         AX,AX 
2405    50                        PUSH        AX 
2406    50                        PUSH        AX 
2407    FF B4 1C 26               PUSH        word ptr 0x261c[SI] 
240B    FF B4 1A 26               PUSH        word ptr 0x261a[SI] 
240F    31 DB                     XOR         BX,BX 
2411    89 F0                     MOV         AX,SI 
2413    8C DA                     MOV         DX,DS 
2415    0E                        PUSH        CS 
2416    E8 00 00                  CALL        void far App::RequestNewPage( HTTPRequest::RequestType, char const far *, HTTPOptions far * ) 
2419                          L$323:
2419    5E                        POP         SI 
241A    5B                        POP         BX 
241B    CB                        RETF        

Routine Size: 65 bytes,    Routine Base: App_TEXT + 23DB

241C                          void far App::NextPage():
241C    53                        PUSH        BX 
241D    51                        PUSH        CX 
241E    56                        PUSH        SI 
241F    89 C6                     MOV         SI,AX 
2421    89 D1                     MOV         CX,DX 
2423    8E DA                     MOV         DS,DX 
2425    C5 9C 1A 26               LDS         BX,dword ptr 0x261a[SI] 
2429    80 3F 00                  CMP         byte ptr [BX],0x00 
242C    75 03                     JNE         L$325 
242E                          L$324:
242E    E9 19 E2                  JMP         L$47 
2431                          L$325:
2431    89 D8                     MOV         AX,BX 
2433    8C DA                     MOV         DX,DS 
2435    9A 00 00 00 00            CALL        strlen_ 
243A    8E D9                     MOV         DS,CX 
243C    C5 94 1A 26               LDS         DX,dword ptr 0x261a[SI] 
2440    89 C3                     MOV         BX,AX 
2442    01 D3                     ADD         BX,DX 
2444    1E                        PUSH        DS 
2445    07                        POP         ES 
2446    43                        INC         BX 
2447    8D 84 19 26               LEA         AX,0x2619[SI] 
244B    39 C3                     CMP         BX,AX 
244D    73 DF                     JAE         L$324 
244F    80 3F 00                  CMP         byte ptr [BX],0x00 
2452    74 DA                     JE          L$324 
2454    8E C1                     MOV         ES,CX 
2456    26 89 9C 1A 26            MOV         word ptr ES:0x261a[SI],BX 
245B    26 8C 9C 1C 26            MOV         word ptr ES:0x261c[SI],DS 
2460    31 C0                     XOR         AX,AX 
2462    50                        PUSH        AX 
2463    50                        PUSH        AX 
2464    8E D9                     MOV         DS,CX 
2466    FF B4 1C 26               PUSH        word ptr 0x261c[SI] 
246A    FF B4 1A 26               PUSH        word ptr 0x261a[SI] 
246E    31 DB                     XOR         BX,BX 
2470    89 F0                     MOV         AX,SI 
2472    89 CA                     MOV         DX,CX 
2474    0E                        PUSH        CS 
2475    E8 00 00                  CALL        void far App::RequestNewPage( HTTPRequest::RequestType, char const far *, HTTPOptions far * ) 
2478    EB B4                     JMP         L$324 

Routine Size: 94 bytes,    Routine Base: App_TEXT + 241C

247A                          void far App::ReloadPage():
247A    53                        PUSH        BX 
247B    56                        PUSH        SI 
247C    89 C6                     MOV         SI,AX 
247E    8E DA                     MOV         DS,DX 
2480    C4 9C 1A 26               LES         BX,dword ptr 0x261a[SI] 
2484    26 80 3F 00               CMP         byte ptr ES:[BX],0x00 
2488    74 0E                     JE          L$326 
248A    31 C0                     XOR         AX,AX 
248C    50                        PUSH        AX 
248D    50                        PUSH        AX 
248E    06                        PUSH        ES 
248F    53                        PUSH        BX 
2490    31 DB                     XOR         BX,BX 
2492    89 F0                     MOV         AX,SI 
2494    0E                        PUSH        CS 
2495    E8 00 00                  CALL        void far App::RequestNewPage( HTTPRequest::RequestType, char const far *, HTTPOptions far * ) 
2498                          L$326:
2498    5E                        POP         SI 
2499    5B                        POP         BX 
249A    CB                        RETF        

Routine Size: 33 bytes,    Routine Base: App_TEXT + 247A

249B                          void far App::LoadImageNodeContent( Node far * ):
249B    56                        PUSH        SI 
249C    57                        PUSH        DI 
249D    55                        PUSH        BP 
249E    89 E5                     MOV         BP,SP 
24A0    50                        PUSH        AX 
24A1    50                        PUSH        AX 
24A2    89 C6                     MOV         SI,AX 
24A4    8E DA                     MOV         DS,DX 
24A6    89 DA                     MOV         DX,BX 
24A8    8B 9C 14 24               MOV         BX,word ptr 0x2414[SI] 
24AC    8B 84 16 24               MOV         AX,word ptr 0x2416[SI] 
24B0    85 C0                     TEST        AX,AX 
24B2    75 04                     JNE         L$327 
24B4    85 DB                     TEST        BX,BX 
24B6    74 1A                     JE          L$330 
24B8                          L$327:
24B8    8B 84 5A 02               MOV         AX,word ptr 0x25a[SI] 
24BC    8B 9C 5C 02               MOV         BX,word ptr 0x25c[SI] 
24C0    39 D9                     CMP         CX,BX 
24C2    74 03                     JE          L$329 
24C4                          L$328:
24C4    E9 F3 FD                  JMP         L$320 
24C7                          L$329:
24C7    39 C2                     CMP         DX,AX 
24C9    75 F9                     JNE         L$328 
24CB    C6 84 13 24 01            MOV         byte ptr 0x2413[SI],0x01 
24D0    EB F2                     JMP         L$328 
24D2                          L$330:
24D2    89 94 14 24               MOV         word ptr 0x2414[SI],DX 
24D6    89 8C 16 24               MOV         word ptr 0x2416[SI],CX 
24DA    8E C1                     MOV         ES,CX 
24DC    89 D3                     MOV         BX,DX 
24DE    26 8A 47 02               MOV         AL,byte ptr ES:0x2[BX] 
24E2    24 7F                     AND         AL,0x7f 
24E4    34 C0                     XOR         AL,0xc0 
24E6    04 40                     ADD         AL,0x40 
24E8    98                        CBW         
24E9    89 C3                     MOV         BX,AX 
24EB    D1 E3                     SHL         BX,0x01 
24ED    D1 E3                     SHL         BX,0x01 
24EF    36 C4 BF 00 00            LES         DI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
24F4    26 8B 1D                  MOV         BX,word ptr ES:[DI] 
24F7    89 5E FC                  MOV         word ptr -0x4[BP],BX 
24FA    26 8B 45 02               MOV         AX,word ptr ES:0x2[DI] 
24FE    89 46 FE                  MOV         word ptr -0x2[BP],AX 
2501    8D 84 F8 21               LEA         AX,0x21f8[SI] 
2505    1E                        PUSH        DS 
2506    50                        PUSH        AX 
2507    89 D3                     MOV         BX,DX 
2509    89 F8                     MOV         AX,DI 
250B    8C C2                     MOV         DX,ES 
250D    C5 76 FC                  LDS         SI,dword ptr -0x4[BP] 
2510    FF 5C 20                  CALL        dword ptr 0x20[SI] 
2513    EB AF                     JMP         L$328 

Routine Size: 122 bytes,    Routine Base: App_TEXT + 249B

2515                          void far VideoDriver::InvertVideoOutput():
2515    53                        PUSH        BX 
2516    51                        PUSH        CX 
2517    56                        PUSH        SI 
2518    57                        PUSH        DI 
2519    55                        PUSH        BP 
251A    89 E5                     MOV         BP,SP 
251C    83 EC 10                  SUB         SP,0x0010 
251F    89 C3                     MOV         BX,AX 
2521    89 D1                     MOV         CX,DX 
2523    8E DA                     MOV         DS,DX 
2525    C5 77 04                  LDS         SI,dword ptr 0x4[BX] 
2528    80 7C 08 00               CMP         byte ptr 0x8[SI],0x00 
252C    74 03                     JE          L$331 
252E    E9 15 E1                  JMP         L$44 
2531                          L$331:
2531    36 A0 00 00               MOV         AL,byte ptr SS:AppConfig far App::config 
2535    D0 E8                     SHR         AL,0x01 
2537    D0 E8                     SHR         AL,0x01 
2539    24 01                     AND         AL,0x01 
253B    75 04                     JNE         L$332 
253D    B0 01                     MOV         AL,0x01 
253F    EB 02                     JMP         L$333 
2541                          L$332:
2541    30 C0                     XOR         AL,AL 
2543                          L$333:
2543    24 01                     AND         AL,0x01 
2545    36 80 26 00 00 FB         AND         byte ptr SS:AppConfig far App::config,0xfb 
254B    D0 E0                     SHL         AL,0x01 
254D    D0 E0                     SHL         AL,0x01 
254F    36 08 06 00 00            OR          byte ptr SS:AppConfig far App::config,AL 
2554    8E D9                     MOV         DS,CX 
2556    8B 77 04                  MOV         SI,word ptr 0x4[BX] 
2559    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
255C    8B 3F                     MOV         DI,word ptr [BX] 
255E    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
2561    89 76 F0                  MOV         word ptr -0x10[BP],SI 
2564    89 46 F2                  MOV         word ptr -0xe[BP],AX 
2567    31 C0                     XOR         AX,AX 
2569    89 46 F4                  MOV         word ptr -0xc[BP],AX 
256C    89 46 F6                  MOV         word ptr -0xa[BP],AX 
256F    89 7E F8                  MOV         word ptr -0x8[BP],DI 
2572    89 56 FA                  MOV         word ptr -0x6[BP],DX 
2575    89 46 FC                  MOV         word ptr -0x4[BP],AX 
2578    89 46 FE                  MOV         word ptr -0x2[BP],AX 
257B    36 C5 36 00 00            LDS         SI,dword ptr SS:InputDriver far * far Platform::input 
2580    C4 3C                     LES         DI,dword ptr [SI] 
2582    89 F0                     MOV         AX,SI 
2584    8C DA                     MOV         DX,DS 
2586    26 FF 5D 0C               CALL        dword ptr ES:0xc[DI] 
258A    C5 76 F0                  LDS         SI,dword ptr -0x10[BP] 
258D    8B 74 0A                  MOV         SI,word ptr 0xa[SI] 
2590    8B 7E F0                  MOV         DI,word ptr -0x10[BP] 
2593    8E 5D 0C                  MOV         DS,word ptr 0xc[DI] 
2596    8E C1                     MOV         ES,CX 
2598    26 FF 77 02               PUSH        word ptr ES:0x2[BX] 
259C    26 FF 37                  PUSH        word ptr ES:[BX] 
259F    31 C0                     XOR         AX,AX 
25A1    50                        PUSH        AX 
25A2    50                        PUSH        AX 
25A3    8C D1                     MOV         CX,SS 
25A5    8D 5E F0                  LEA         BX,-0x10[BP] 
25A8    89 F8                     MOV         AX,DI 
25AA    8B 56 F2                  MOV         DX,word ptr -0xe[BP] 
25AD    FF 5C 10                  CALL        dword ptr 0x10[SI] 
25B0    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
25B5    C4 37                     LES         SI,dword ptr [BX] 
25B7    89 D8                     MOV         AX,BX 
25B9    8C DA                     MOV         DX,DS 
25BB    26 FF 5C 10               CALL        dword ptr ES:0x10[SI] 
25BF    E9 84 E0                  JMP         L$44 

Routine Size: 173 bytes,    Routine Base: App_TEXT + 2515

25C2                          void far App::ShowDownloadProgressPage( char const far * ):
25C2    56                        PUSH        SI 
25C3    57                        PUSH        DI 
25C4    55                        PUSH        BP 
25C5    89 E5                     MOV         BP,SP 
25C7    50                        PUSH        AX 
25C8    50                        PUSH        AX 
25C9    50                        PUSH        AX 
25CA    89 D6                     MOV         SI,DX 
25CC    89 5E FC                  MOV         word ptr -0x4[BP],BX 
25CF    89 4E FE                  MOV         word ptr -0x2[BP],CX 
25D2    0E                        PUSH        CS 
25D3    E8 00 00                  CALL        void far App::ResetPage() 
25D6    8B 7E FA                  MOV         DI,word ptr -0x6[BP] 
25D9    81 C7 F0 12               ADD         DI,0x12f0 
25DD    BB 96 0A                  MOV         BX,offset L$446 
25E0    B9 00 00                  MOV         CX,App_DATA2 
25E3    89 F8                     MOV         AX,DI 
25E5    89 F2                     MOV         DX,SI 
25E7    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
25EC    BB AB 0A                  MOV         BX,offset L$447 
25EF    B9 00 00                  MOV         CX,App_DATA2 
25F2    89 F8                     MOV         AX,DI 
25F4    89 F2                     MOV         DX,SI 
25F6    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
25FB    BB C0 0A                  MOV         BX,offset L$448 
25FE    B9 00 00                  MOV         CX,App_DATA2 
2601    89 F8                     MOV         AX,DI 
2603    89 F2                     MOV         DX,SI 
2605    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
260A    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
260D    83 C3 42                  ADD         BX,0x0042 
2610    89 F1                     MOV         CX,SI 
2612    89 F8                     MOV         AX,DI 
2614    89 F2                     MOV         DX,SI 
2616    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
261B    BB C5 0A                  MOV         BX,offset L$449 
261E    B9 00 00                  MOV         CX,App_DATA2 
2621    89 F8                     MOV         AX,DI 
2623    89 F2                     MOV         DX,SI 
2625    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
262A    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
262D    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
2630    89 F8                     MOV         AX,DI 
2632    89 F2                     MOV         DX,SI 
2634    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
2639    BB CE 0A                  MOV         BX,offset L$450 
263C    B9 00 00                  MOV         CX,App_DATA2 
263F    89 F8                     MOV         AX,DI 
2641    89 F2                     MOV         DX,SI 
2643    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
2648    BB D3 0A                  MOV         BX,offset L$451 
264B    B9 00 00                  MOV         CX,App_DATA2 
264E    89 F8                     MOV         AX,DI 
2650    89 F2                     MOV         DX,SI 
2652    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
2657    BB ED 0A                  MOV         BX,offset L$452 
265A    B9 00 00                  MOV         CX,App_DATA2 
265D    89 F8                     MOV         AX,DI 
265F    89 F2                     MOV         DX,SI 
2661    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
2666    BB 13 0B                  MOV         BX,offset L$453 
2669    B9 00 00                  MOV         CX,App_DATA2 
266C    89 F8                     MOV         AX,DI 
266E    89 F2                     MOV         DX,SI 
2670    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
2675    BB 1B 0B                  MOV         BX,offset L$454 
2678    E9 2A FC                  JMP         L$319 

Routine Size: 185 bytes,    Routine Base: App_TEXT + 25C2

267B                          void far App::ShowDownloadDialogPage():
267B    53                        PUSH        BX 
267C    51                        PUSH        CX 
267D    56                        PUSH        SI 
267E    57                        PUSH        DI 
267F    55                        PUSH        BP 
2680    89 E5                     MOV         BP,SP 
2682    81 EC C2 00               SUB         SP,0x00c2 
2686    50                        PUSH        AX 
2687    52                        PUSH        DX 
2688    81 ED 80 00               SUB         BP,0x0080 
268C    89 C6                     MOV         SI,AX 
268E    81 C6 F0 12               ADD         SI,0x12f0 
2692    BB 33 0B                  MOV         BX,offset L$455 
2695    B9 00 00                  MOV         CX,App_DATA2 
2698    89 F0                     MOV         AX,SI 
269A    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
269F    BB 48 0B                  MOV         BX,offset L$456 
26A2    B9 00 00                  MOV         CX,App_DATA2 
26A5    89 F0                     MOV         AX,SI 
26A7    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
26AA    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
26AF    BB 74 0B                  MOV         BX,offset L$457 
26B2    B9 00 00                  MOV         CX,App_DATA2 
26B5    89 F0                     MOV         AX,SI 
26B7    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
26BA    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
26BF    8B 7E BC                  MOV         DI,word ptr -0x44[BP] 
26C2    81 C7 E0 1F               ADD         DI,0x1fe0 
26C6    89 FB                     MOV         BX,DI 
26C8    8B 4E BA                  MOV         CX,word ptr -0x46[BP] 
26CB    89 F0                     MOV         AX,SI 
26CD    89 CA                     MOV         DX,CX 
26CF    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
26D4    BB 79 0B                  MOV         BX,offset L$458 
26D7    B9 00 00                  MOV         CX,App_DATA2 
26DA    89 F0                     MOV         AX,SI 
26DC    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
26DF    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
26E4    89 F8                     MOV         AX,DI 
26E6    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
26E9    0E                        PUSH        CS 
26EA    E8 00 00                  CALL        char const far * far LoadTask::GetContentType() 
26ED    89 C3                     MOV         BX,AX 
26EF    89 D1                     MOV         CX,DX 
26F1    89 F0                     MOV         AX,SI 
26F3    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
26F6    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
26FB    8E 5E BA                  MOV         DS,word ptr -0x46[BP] 
26FE    8B 7E BC                  MOV         DI,word ptr -0x44[BP] 
2701    8B BD E2 21               MOV         DI,word ptr 0x21e2[DI] 
2705    8B 5E BC                  MOV         BX,word ptr -0x44[BP] 
2708    8E 9F E4 21               MOV         DS,word ptr 0x21e4[BX] 
270C    8B 85 96 08               MOV         AX,word ptr 0x896[DI] 
2710    89 46 7E                  MOV         word ptr 0x7e[BP],AX 
2713    8B BD 98 08               MOV         DI,word ptr 0x898[DI] 
2717    09 F8                     OR          AX,DI 
2719    74 52                     JE          L$337 
271B    BB 8F 0B                  MOV         BX,offset L$459 
271E    B9 00 00                  MOV         CX,App_DATA2 
2721    89 F0                     MOV         AX,SI 
2723    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
2726    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
272B    85 FF                     TEST        DI,DI 
272D    7C 09                     JL          L$334 
272F    75 14                     JNE         L$335 
2731    81 7E 7E E8 03            CMP         word ptr 0x7e[BP],0x03e8 
2736    73 0D                     JAE         L$335 
2738                          L$334:
2738    57                        PUSH        DI 
2739    FF 76 7E                  PUSH        word ptr 0x7e[BP] 
273C    B8 00 00                  MOV         AX,App_DATA2 
273F    50                        PUSH        AX 
2740    B8 9A 0B                  MOV         AX,offset L$460 
2743    EB 43                     JMP         L$339 
2745                          L$335:
2745    83 FF 0F                  CMP         DI,0x000f 
2748    7C 09                     JL          L$336 
274A    75 23                     JNE         L$338 
274C    81 7E 7E 40 42            CMP         word ptr 0x7e[BP],0x4240 
2751    73 1C                     JAE         L$338 
2753                          L$336:
2753    8B 46 7E                  MOV         AX,word ptr 0x7e[BP] 
2756    89 FA                     MOV         DX,DI 
2758    BB E8 03                  MOV         BX,0x03e8 
275B    31 C9                     XOR         CX,CX 
275D    9A 00 00 00 00            CALL        __I4D 
2762    52                        PUSH        DX 
2763    50                        PUSH        AX 
2764    B8 00 00                  MOV         AX,App_DATA2 
2767    50                        PUSH        AX 
2768    B8 A3 0B                  MOV         AX,offset L$461 
276B    EB 1B                     JMP         L$339 
276D                          L$337:
276D    EB 3E                     JMP         L$340 
276F                          L$338:
276F    8B 46 7E                  MOV         AX,word ptr 0x7e[BP] 
2772    89 FA                     MOV         DX,DI 
2774    BB 40 42                  MOV         BX,0x4240 
2777    B9 0F 00                  MOV         CX,0x000f 
277A    9A 00 00 00 00            CALL        __I4D 
277F    52                        PUSH        DX 
2780    50                        PUSH        AX 
2781    B8 00 00                  MOV         AX,App_DATA2 
2784    50                        PUSH        AX 
2785    B8 A9 0B                  MOV         AX,offset L$462 
2788                          L$339:
2788    50                        PUSH        AX 
2789    B8 20 00                  MOV         AX,0x0020 
278C    50                        PUSH        AX 
278D    8D 56 4E                  LEA         DX,0x4e[BP] 
2790    16                        PUSH        SS 
2791    52                        PUSH        DX 
2792    9A 00 00 00 00            CALL        snprintf_ 
2797    83 C4 0E                  ADD         SP,0x000e 
279A    8B 46 BC                  MOV         AX,word ptr -0x44[BP] 
279D    05 F0 12                  ADD         AX,0x12f0 
27A0    8C D1                     MOV         CX,SS 
27A2    8D 5E 4E                  LEA         BX,0x4e[BP] 
27A5    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
27A8    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
27AD                          L$340:
27AD    8B 4E BA                  MOV         CX,word ptr -0x46[BP] 
27B0    8B 46 BC                  MOV         AX,word ptr -0x44[BP] 
27B3    05 E0 1F                  ADD         AX,0x1fe0 
27B6                          L$341:
27B6    89 46 7C                  MOV         word ptr 0x7c[BP],AX 
27B9    BB 2F 00                  MOV         BX,0x002f 
27BC    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
27BF    89 CA                     MOV         DX,CX 
27C1    9A 00 00 00 00            CALL        strchr_ 
27C6    85 D2                     TEST        DX,DX 
27C8    75 04                     JNE         L$342 
27CA    85 C0                     TEST        AX,AX 
27CC    74 05                     JE          L$343 
27CE                          L$342:
27CE    89 D1                     MOV         CX,DX 
27D0    40                        INC         AX 
27D1    EB E3                     JMP         L$341 
27D3                          L$343:
27D3    31 F6                     XOR         SI,SI 
27D5    31 D2                     XOR         DX,DX 
27D7    8E D9                     MOV         DS,CX 
27D9    EB 0C                     JMP         L$345 
27DB                          L$344:
27DB    89 D7                     MOV         DI,DX 
27DD    88 43 6E                  MOV         byte ptr 0x6e[BP+DI],AL 
27E0    46                        INC         SI 
27E1    42                        INC         DX 
27E2    83 FA 08                  CMP         DX,0x0008 
27E5    7D 0F                     JGE         L$346 
27E7                          L$345:
27E7    8B 7E 7C                  MOV         DI,word ptr 0x7c[BP] 
27EA    01 D7                     ADD         DI,DX 
27EC    8A 05                     MOV         AL,byte ptr [DI] 
27EE    84 C0                     TEST        AL,AL 
27F0    74 04                     JE          L$346 
27F2    3C 2E                     CMP         AL,0x2e 
27F4    75 E5                     JNE         L$344 
27F6                          L$346:
27F6    BB 2E 00                  MOV         BX,0x002e 
27F9    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
27FC    89 CA                     MOV         DX,CX 
27FE    9A 00 00 00 00            CALL        strchr_ 
2803    89 C3                     MOV         BX,AX 
2805    8E C2                     MOV         ES,DX 
2807    85 D2                     TEST        DX,DX 
2809    75 04                     JNE         L$347 
280B    85 C0                     TEST        AX,AX 
280D    74 14                     JE          L$349 
280F                          L$347:
280F    31 C0                     XOR         AX,AX 
2811    06                        PUSH        ES 
2812    1F                        POP         DS 
2813                          L$348:
2813    89 DF                     MOV         DI,BX 
2815    01 C7                     ADD         DI,AX 
2817    8A 15                     MOV         DL,byte ptr [DI] 
2819    88 52 6E                  MOV         byte ptr 0x6e[BP+SI],DL 
281C    46                        INC         SI 
281D    40                        INC         AX 
281E    3D 04 00                  CMP         AX,0x0004 
2821    7C F0                     JL          L$348 
2823                          L$349:
2823    C6 42 6E 00               MOV         byte ptr 0x6e[BP+SI],0x00 
2827    8B 76 BC                  MOV         SI,word ptr -0x44[BP] 
282A    81 C6 F0 12               ADD         SI,0x12f0 
282E    BB AF 0B                  MOV         BX,offset L$463 
2831    B9 00 00                  MOV         CX,App_DATA2 
2834    89 F0                     MOV         AX,SI 
2836    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
2839    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
283E    BB B8 0B                  MOV         BX,offset L$464 
2841    B9 00 00                  MOV         CX,App_DATA2 
2844    89 F0                     MOV         AX,SI 
2846    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
2849    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
284E    BB D4 0B                  MOV         BX,offset L$465 
2851    B9 00 00                  MOV         CX,App_DATA2 
2854    89 F0                     MOV         AX,SI 
2856    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
2859    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
285E    BB 90 00                  MOV         BX,0x0090 
2861    8C D2                     MOV         DX,SS 
2863    8D 46 BE                  LEA         AX,-0x42[BP] 
2866    9A 00 00 00 00            CALL        getcwd_ 
286B    85 D2                     TEST        DX,DX 
286D    75 2C                     JNE         L$350 
286F    85 C0                     TEST        AX,AX 
2871    75 28                     JNE         L$350 
2873    BB 07 0C                  MOV         BX,offset L$466 
2876    B9 00 00                  MOV         CX,App_DATA2 
2879    89 F0                     MOV         AX,SI 
287B    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
287E    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
2883    9A 00 00 00 00            CALL        __get_errno_ptr_ 
2888    89 C7                     MOV         DI,AX 
288A    8E DA                     MOV         DS,DX 
288C    8B 05                     MOV         AX,word ptr [DI] 
288E    9A 00 00 00 00            CALL        strerror_ 
2893    89 C3                     MOV         BX,AX 
2895    89 D1                     MOV         CX,DX 
2897    89 F0                     MOV         AX,SI 
2899    EB 3C                     JMP         L$352 
289B                          L$350:
289B    8C D1                     MOV         CX,SS 
289D    8D 5E BE                  LEA         BX,-0x42[BP] 
28A0    89 F0                     MOV         AX,SI 
28A2    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
28A5    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
28AA    8C D2                     MOV         DX,SS 
28AC    8D 46 BE                  LEA         AX,-0x42[BP] 
28AF    9A 00 00 00 00            CALL        strlen_ 
28B4    89 C7                     MOV         DI,AX 
28B6    80 7B BD 5C               CMP         byte ptr -0x43[BP+DI],0x5c 
28BA    74 10                     JE          L$351 
28BC    BB 20 0C                  MOV         BX,offset L$467 
28BF    B9 00 00                  MOV         CX,App_DATA2 
28C2    89 F0                     MOV         AX,SI 
28C4    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
28C7    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
28CC                          L$351:
28CC    8B 46 BC                  MOV         AX,word ptr -0x44[BP] 
28CF    05 F0 12                  ADD         AX,0x12f0 
28D2    8C D1                     MOV         CX,SS 
28D4    8D 5E 6E                  LEA         BX,0x6e[BP] 
28D7                          L$352:
28D7    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
28DA    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
28DF    8B 76 BC                  MOV         SI,word ptr -0x44[BP] 
28E2    81 C6 F0 12               ADD         SI,0x12f0 
28E6    BB 22 0C                  MOV         BX,offset L$468 
28E9    B9 00 00                  MOV         CX,App_DATA2 
28EC    89 F0                     MOV         AX,SI 
28EE    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
28F1    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
28F6    BB 2A 0C                  MOV         BX,offset L$469 
28F9    B9 00 00                  MOV         CX,App_DATA2 
28FC    89 F0                     MOV         AX,SI 
28FE    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
2901    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
2906    BB 2F 0C                  MOV         BX,offset L$470 
2909    B9 00 00                  MOV         CX,App_DATA2 
290C    89 F0                     MOV         AX,SI 
290E    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
2911    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
2916    BB 57 0C                  MOV         BX,offset L$471 
2919    B9 00 00                  MOV         CX,App_DATA2 
291C    89 F0                     MOV         AX,SI 
291E    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
2921    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
2926    BB 5F 0C                  MOV         BX,offset L$472 
2929    B9 00 00                  MOV         CX,App_DATA2 
292C    89 F0                     MOV         AX,SI 
292E    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
2931    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
2936    89 F0                     MOV         AX,SI 
2938    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
293B    9A 00 00 00 00            CALL        void far HTMLParser::Finish() 
2940    8D A6 80 00               LEA         SP,0x80[BP] 
2944    E9 01 DD                  JMP         L$45 

Routine Size: 716 bytes,    Routine Base: App_TEXT + 267B

2947                          void far App::ShowRequestedDownloadDialogPage():
2947    53                        PUSH        BX 
2948    51                        PUSH        CX 
2949    56                        PUSH        SI 
294A    57                        PUSH        DI 
294B    55                        PUSH        BP 
294C    89 E5                     MOV         BP,SP 
294E    83 EC 06                  SUB         SP,0x0006 
2951    89 C6                     MOV         SI,AX 
2953    89 56 FE                  MOV         word ptr -0x2[BP],DX 
2956    0E                        PUSH        CS 
2957    E8 00 00                  CALL        void far App::ResetPage() 
295A    8D BC E0 1F               LEA         DI,0x1fe0[SI] 
295E    89 F8                     MOV         AX,DI 
2960    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
2963    0E                        PUSH        CS 
2964    E8 00 00                  CALL        char const far * far LoadTask::GetURL() 
2967    89 F3                     MOV         BX,SI 
2969    83 C3 42                  ADD         BX,0x0042 
296C    89 5E FA                  MOV         word ptr -0x6[BP],BX 
296F    89 C3                     MOV         BX,AX 
2971    89 D1                     MOV         CX,DX 
2973    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
2976    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
2979    9A 00 00 00 00            CALL        strcpy_ 
297E    89 F0                     MOV         AX,SI 
2980    05 22 1D                  ADD         AX,0x1d22 
2983    89 46 FC                  MOV         word ptr -0x4[BP],AX 
2986    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
2989    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
298C    89 CA                     MOV         DX,CX 
298E    9A 00 00 00 00            CALL        void far AppInterface::UpdateAddressBar( URL const far & ) 
2993    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2996    C7 84 14 24 00 00         MOV         word ptr 0x2414[SI],0x0000 
299C    C7 84 16 24 00 00         MOV         word ptr 0x2416[SI],0x0000 
29A2    31 C0                     XOR         AX,AX 
29A4    50                        PUSH        AX 
29A5    BB 77 0C                  MOV         BX,offset L$473 
29A8    B9 00 00                  MOV         CX,App_DATA2 
29AB    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
29AE    8C DA                     MOV         DX,DS 
29B0    9A 00 00 00 00            CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
29B5    89 F0                     MOV         AX,SI 
29B7    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
29BA    0E                        PUSH        CS 
29BB    E8 00 00                  CALL        void far App::ShowDownloadDialogPage() 
29BE    89 F8                     MOV         AX,DI 
29C0    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
29C3    0E                        PUSH        CS 
29C4    E8 00 00                  CALL        void far LoadTask::Stop() 
29C7    E9 7C DC                  JMP         L$44 

Routine Size: 131 bytes,    Routine Base: App_TEXT + 2947

29CA                          void far App::BeginFileDownload( char const far * ):
29CA    56                        PUSH        SI 
29CB    57                        PUSH        DI 
29CC    55                        PUSH        BP 
29CD    89 E5                     MOV         BP,SP 
29CF    83 EC 08                  SUB         SP,0x0008 
29D2    89 C6                     MOV         SI,AX 
29D4    89 56 FE                  MOV         word ptr -0x2[BP],DX 
29D7    89 DF                     MOV         DI,BX 
29D9    89 4E F8                  MOV         word ptr -0x8[BP],CX 
29DC    BB 8C 0C                  MOV         BX,offset L$474 
29DF    B9 00 00                  MOV         CX,App_DATA2 
29E2    89 F8                     MOV         AX,DI 
29E4    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
29E7    9A 00 00 00 00            CALL        fopen_ 
29EC    89 46 FA                  MOV         word ptr -0x6[BP],AX 
29EF    89 56 FC                  MOV         word ptr -0x4[BP],DX 
29F2    85 D2                     TEST        DX,DX 
29F4    75 07                     JNE         L$354 
29F6    85 C0                     TEST        AX,AX 
29F8    75 03                     JNE         L$354 
29FA                          L$353:
29FA    E9 BD F8                  JMP         L$320 
29FD                          L$354:
29FD    89 FB                     MOV         BX,DI 
29FF    8B 4E F8                  MOV         CX,word ptr -0x8[BP] 
2A02    89 F0                     MOV         AX,SI 
2A04    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
2A07    0E                        PUSH        CS 
2A08    E8 00 00                  CALL        void far App::ShowDownloadProgressPage( char const far * ) 
2A0B    31 C0                     XOR         AX,AX 
2A0D    50                        PUSH        AX 
2A0E    50                        PUSH        AX 
2A0F    50                        PUSH        AX 
2A10    8D 84 E0 1F               LEA         AX,0x1fe0[SI] 
2A14    FF 76 FE                  PUSH        word ptr -0x2[BP] 
2A17    50                        PUSH        AX 
2A18    31 DB                     XOR         BX,BX 
2A1A    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
2A1D    0E                        PUSH        CS 
2A1E    E8 00 00                  CALL        void far LoadTask::Load( HTTPRequest::RequestType, char const far *, HTTPOptions far *, int ) 
2A21    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2A24    C6 84 10 24 01            MOV         byte ptr 0x2410[SI],0x01 
2A29    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
2A2C    89 84 EA 21               MOV         word ptr 0x21ea[SI],AX 
2A30    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
2A33    89 84 EC 21               MOV         word ptr 0x21ec[SI],AX 
2A37    BB 01 00                  MOV         BX,0x0001 
2A3A    89 F0                     MOV         AX,SI 
2A3C    8C DA                     MOV         DX,DS 
2A3E    0E                        PUSH        CS 
2A3F    E8 00 00                  CALL        void far App::SetBulkTransferActive( bool ) 
2A42    31 C0                     XOR         AX,AX 
2A44    50                        PUSH        AX 
2A45    8D 84 22 1D               LEA         AX,0x1d22[SI] 
2A49    BB 8F 0C                  MOV         BX,offset L$475 
2A4C    B9 00 00                  MOV         CX,App_DATA2 
2A4F    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
2A52    9A 00 00 00 00            CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
2A57    EB A1                     JMP         L$353 

Routine Size: 143 bytes,    Routine Base: App_TEXT + 29CA

2A59                          void far App::CancelFileDownload():
2A59    53                        PUSH        BX 
2A5A    51                        PUSH        CX 
2A5B    56                        PUSH        SI 
2A5C    89 C3                     MOV         BX,AX 
2A5E    89 D6                     MOV         SI,DX 
2A60    8E DA                     MOV         DS,DX 
2A62    8B 87 EA 21               MOV         AX,word ptr 0x21ea[BX] 
2A66    8B 97 EC 21               MOV         DX,word ptr 0x21ec[BX] 
2A6A    85 D2                     TEST        DX,DX 
2A6C    75 07                     JNE         L$356 
2A6E    85 C0                     TEST        AX,AX 
2A70    75 03                     JNE         L$356 
2A72                          L$355:
2A72    E9 D5 DB                  JMP         L$47 
2A75                          L$356:
2A75    89 D8                     MOV         AX,BX 
2A77    89 F2                     MOV         DX,SI 
2A79    0E                        PUSH        CS 
2A7A    E8 00 00                  CALL        void far App::StopLoad() 
2A7D    31 C0                     XOR         AX,AX 
2A7F    50                        PUSH        AX 
2A80    8D 87 22 1D               LEA         AX,0x1d22[BX] 
2A84    BB A7 0C                  MOV         BX,offset L$476 
2A87    B9 00 00                  MOV         CX,App_DATA2 
2A8A    89 F2                     MOV         DX,SI 
2A8C    9A 00 00 00 00            CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
2A91    EB DF                     JMP         L$355 

Routine Size: 58 bytes,    Routine Base: App_TEXT + 2A59

No disassembly errors

List of external references

SYMBOL
-------
__get_errno_ptr_	2884 
__I4D			003B 0053 0134 0147 0231 0252 0266 0274 275E 277B 
__I4M			013E 0227 
App far * far App::app	04A6 05C4 05C9 0651 0658 169E 16A3 16D7 16DC 1741 1745 
AppConfig far App::config
			049D 06E4 06EA 06F0 06F6 06FB 06FF 0704 0717 0751 076F 078D 07AE 07CC 07EA 0847 087A 0898 08B6 08E9 091C 0980 0985 09E8 0A18 0A71 0C39 0D07 0D0C 0D12 0D20 1736 2174 2533 2548 2552 
bool far AppInterface::FocusNode( Node far * )
			0ADD 
bool far HTMLParser::SetContentType( char const far * )
			0C05 
bool far HTTPRequest::IsReceiving() const
			02FA 
bool far HTTPRequest::IsSending() const
			02E2 
bool far IsCommandLineArg( char const far *, char const far * )
			0748 0766 0784 07A5 07C3 07E1 07FF 0814 0829 083E 085C 0871 088F 08AD 08CB 08E0 08FE 0913 09F7 
bool far LoadTask::HasContent()
			0B0C 1024 1929 211B 
bool far LoadTask::IsBusy()
			0FD7 11A1 21C0 21CE 
bool far LoadTask::IsDownloadComplete()
			0DE4 0E10 0E61 1157 2127 
bool far LoadTask::NeedsNetworkIdle()
			191D 2195 21A3 
char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[]
			1605 
char const far * far frogFindURL
			2320 2325 
char const far * far HTTPRequest::GetStatusString()
			0F5A 
char const far * far LoadTask::GetContentType()
			0BF5 26EB 
char const far * far LoadTask::GetURL()
			0BA2 0F9A 1F5F 223A 22ED 233C 2965 
clock_			0C63 0CD0 0D94 0EAF 102E 10EF 1FE1 209E 
far AppInterface::AppInterface( App far & )
			0516 
far HTMLParser::HTMLParser( Page far & )
			0506 
far Page::Page( App far & )
			04E5 
far PageRenderer::PageRenderer( App far & )
			04F6 
fclose_			182A 1857 1893 1A26 2052 
feof_			1985 19F3 
fopen_			13B4 1432 1761 29E8 
fread_			1A13 
fwrite_			0CF7 0D53 
getcwd_			2867 
ImageDecoder far * far ImageDecoder::Get()
			1126 
InputDriver far * far Platform::input
			0AF7 0D85 0DA7 10E2 1102 257E 25B3 
int unsigned far HTTPRequest::ReadData( char far *, int unsigned )
			1A70 
int unsigned far LoadTask::GetContent( char far *, int unsigned )
			0CA0 105D 
LinearAllocator far MemoryManager::pageAllocator
			0A63 1285 
long far CalculateTransferSpeedKbps( long, long unsigned )
			019C 0289 
long far GetNetworkStatusTaskBytes( LoadTask far & )
			0367 037B 121E 
long far LoadTask::GetBytesDownloaded()
			009F 0199 0344 1FD8 
long far LoadTask::GetContentSize()
			0091 
long unsigned far ParseByteSize( char const far * )
			097C 09E0 0A10 
MemBlockAllocator far MemoryManager::pageBlockAllocator
			0A66 
memmove_		165F 1ECA 
memset_			0631 1F10 
NetworkDriver far * far Platform::network
			04B2 04B7 0F1B 1676 18C0 20BB 20C0 20DC 20E1 20EF 20F4 2142 2147 217F 2183 21F5 
Node far * far Page::ProcessNextLoadTask( Node far *, LoadTask far & )
			125E 
NodeHandler far * far Node::nodeHandlers[]
			1085 11F1 24F2 
snprintf_		0067 00E7 0109 01BD 01D9 02AC 2793 
strchr_			27C2 27FF 
strcpy_			0BB5 0FA7 1350 1460 14B6 14C9 150D 159F 15C8 1EEC 224E 2301 232D 297A 
strerror_		288F 
stricmp_		0483 1BF0 1C09 1C21 1C34 1C4E 1C61 
strlen_			164E 1BD0 1E53 1E6C 1E94 2436 28B0 
strncpy_		2350 
strstr_			0931 0950 0995 09B4 1361 138A 13D6 140C 14FA 1520 1536 15B0 15D8 
strtoul_		0416 
StylePool far & far StylePool::Get()
			0678 0A7D 
void far App::AddPageHistoryEntry( char const far * )
			1E29 1F6B 
void far App::FinishFileDownload()
			0DF1 0E1D 
void far App::HandleEmptyRead( char const far *, LoadTask far &, long unsigned far &, bool )
			0E41 10D8 
void far App::OpenURL( HTTPRequest::RequestType, char const far *, HTTPOptions far * )
			0AC9 
void far App::PumpBulkTransfer()
			0D2B 
void far App::RequestNewPage( HTTPRequest::RequestType, char const far *, HTTPOptions far * )
			1E1B 1F4E 2417 2476 2496 
void far App::ResetPage()
			0B94 2221 22D0 25D4 2958 
void far App::SetBulkTransferActive( bool )
			1019 1F7B 2038 2A40 
void far App::ShowDownloadDialogPage()
			0C1D 29BC 
void far App::ShowDownloadProgressPage( char const far * )
			2A09 
void far App::ShowErrorPage( char const far * )
			0B83 0C2D 0F3D 
void far App::ShowNoHTTPSPage()
			0F73 
void far App::ShowRequestedDownloadDialogPage()
			0B6C 0F8B 
void far App::StopLoad()1D80 2219 231B 2A7B 
void far App::UpdateIdleNetwork()
			12E8 
void far AppInterface::ClearStatusMessage( StatusBarNode::StatusType )
			12B0 
void far AppInterface::Init()
			0A90 
void far AppInterface::Reset()
			06AE 
void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType )
			0B3E 0BE9 0E78 1170 1DEF 1F3B 2071 29B1 2A53 2A8D 
void far AppInterface::Update()
			12DD 
void far AppInterface::UpdateAddressBar( URL const far & )
			0BC4 0FB9 225E 2311 298F 
void far AppInterface::UpdateStatusBarNetwork()
			12F0 
void far FormatByteCount( char far *, int, long )
			00AC 00C7 0204 
void far FormatDownloadProgress( char far *, int, LoadTask far &, long unsigned, long unsigned )
			0EC8 
void far FormatDownloadResult( char far *, int, long, long unsigned )
			202D 
void far FormatLoadProgress( char far *, int, char const far *, LoadTask far & )
			0175 0EE3 118C 
void far HTMLParser::Finish()
			0FF3 22B6 23D4 293C 
void far HTMLParser::Parse( char far *, int unsigned )
			0D68 
void far HTMLParser::Reset()
			0696 
void far HTMLParser::Write( char const far * )
			2271 2280 228F 229E 22AD 2363 2372 2381 2390 239F 23AD 23BC 23CB 25E8 25F7 2606 2617 2626 2635 2644 2653 2662 2671 269B 26AB 26BB 26D0 26E0 26F7 2727 27A9 283A 284A 285A 287F 28A6 28C8 28DB 28F2 2902 2912 2922 2932 
void far HTTPRequest::Open( HTTPRequest::RequestType, char far *, HTTPOptions far * )
			1730 
void far HTTPRequest::RefreshReceiveWindow()
			1BAA 
void far HTTPRequest::SetRejectHTTPSRedirects( bool )
			16CB 
void far HTTPRequest::SetResponseTimeoutSeconds( int )
			1707 
void far HTTPRequest::Stop()
			18B9 
void far ImageDecoder::Allocate()
			0A78 
void far Layout::Update()
			12BD 
void far LoadTask::Load( HTTPRequest::RequestType, char const far *, HTTPOptions far *, int )
			1DB2 2A1F 
void far LoadTask::RefreshReceiveWindow()
			2160 
void far LoadTask::Stop()
			10B7 1232 1320 1AF4 1F9D 1FA7 205F 29C5 
void far MemBlockAllocator::Init()
			0A6B 
void far Page::Reset()	068B 0A9A 
void far Page::SetTitle( char const far * )
			222E 22DD 
void far PageRenderer::Init()
			0AA6 
void far PageRenderer::RefreshAll()
			06B7 
void far PageRenderer::Reset()
			06A3 
void far PageRenderer::Update()
			12CC 
void far Platform::Update()
			0AF0 
void far PumpNetwork()	04CF 0C82 0D80 10DD 12B5 12C2 12D1 
void far StylePool::Init()
			0A82 
void far UpdateNetworkStatusTaskActivity( LoadTask far &, bool far &, bool far & )
			039E 03B3 

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 BYTE USE16 00000000 bytes

Segment: _DATA PARA USE16 00000004 bytes
0000                          char const far * far frogFindURL:
0000    BA 0C 00 00                                     DD	L$477

Segment: _BSS PARA USE16 0000000C bytes
0000                          App far * far App::app:
0004                          AppConfig far App::config:

BSS Size: 12 bytes

Segment: App_DATA1 PARA USE16 00000000 bytes

Segment: App_DATA2 BYTE USE16 00000CDA bytes
0000                          L$357:
0000    25 6C 64 20 42 00                               %ld B.
0006                          L$358:
0006    25 6C 64 20 4B 42 00                            %ld KB.
000D                          L$359:
000D    25 6C 64 20 4D 42 00                            %ld MB.
0014                          L$360:
0014    25 73 20 25 73 2F 25 73 00                      %s %s/%s.
001D                          L$361:
001D    25 73 20 25 73 00                               %s %s.
0023                          L$362:
0023    44 6F 77 6E 6C 6F 61 64 69 6E 67 00             Downloading.
002F                          L$363:
002F    25 73 20 5B 25 6C 64 20 4B 42 2F 73 5D 00       %s [%ld KB/s].
003D                          L$364:
003D    25 73 00                                        %s.
0040                          L$365:
0040    44 6F 77 6E 6C 6F 61 64 20 63 6F 6D 70 6C 65 74 Download complet
0050    65 3A 20 25 73 20 69 6E 20 25 6C 64 2E 25 6C 64 e: %s in %ld.%ld
0060    20 73 65 63 20 28 25 6C 64 20 4B 42 2F 73 29 00  sec (%ld KB/s).
0070                          L$366:
0070    6E 6F 69 6D 61 67 65 73 00                      noimages.
0079                          L$367:
0079    64 75 6D 70 70 61 67 65 00                      dumppage.
0082                          L$368:
0082    69 6E 76 65 72 74 00                            invert.
0089                          L$369:
0089    75 73 65 73 77 61 70 00                         useswap.
0091                          L$370:
0091    6E 6F 65 6D 73 00                               noems.
0097                          L$371:
0097    6E 6F 78 6D 73 00                               noxms.
009D                          L$372:
009D    64 65 62 75 67 00                               debug.
00A3                          L$373:
00A3    64 65 62 75 67 6D 65 6D 00                      debugmem.
00AC                          L$374:
00AC    6D 65 6D 6C 6F 67 00                            memlog.
00B3                          L$375:
00B3    62 6F 6F 74 6C 6F 67 00                         bootlog.
00BB                          L$376:
00BB    74 72 61 6E 73 6C 69 74 00                      translit.
00C4                          L$377:
00C4    74 72 61 6E 73 6C 69 74 65 72 61 74 65 00       transliterate.
00D2                          L$378:
00D2    6E 65 74 6C 65 67 61 63 79 00                   netlegacy.
00DC                          L$379:
00DC    70 61 67 65 64 72 61 69 6E 00                   pagedrain.
00E6                          L$380:
00E6    6A 70 65 67 66 61 73 74 00                      jpegfast.
00EF                          L$381:
00EF    6A 70 67 66 61 73 74 00                         jpgfast.
00F7                          L$382:
00F7    6A 70 65 67 62 65 73 74 00                      jpegbest.
0100                          L$383:
0100    6A 70 67 62 65 73 74 00                         jpgbest.
0108                          L$384:
0108    2D 62 75 6C 6B 70 75 6D 70 3D 00                -bulkpump=.
0113                          L$385:
0113    2F 62 75 6C 6B 70 75 6D 70 3D 00                /bulkpump=.
011E                          L$386:
011E    2D 6C 69 6E 61 6C 6C 6F 63 3D 00                -linalloc=.
0129                          L$387:
0129    2F 6C 69 6E 61 6C 6C 6F 63 3D 00                /linalloc=.
0134                          L$388:
0134    6C 69 6E 61 6C 6C 6F 63 00 42 4F 4F 54 20 61 70 linalloc.BOOT ap
0144    70 20 63 6F 6E 66 69 67 20 70 61 72 73 65 64 20 p config parsed 
0154    69 6D 61 67 65 73 3D 25 64 20 65 6D 73 3D 25 64 images=%d ems=%d
0164    20 78 6D 73 3D 25 64 20 73 77 61 70 3D 25 64 20  xms=%d swap=%d 
0174    6E 65 74 6C 65 67 61 63 79 3D 25 64 20 70 61 67 netlegacy=%d pag
0184    65 64 72 61 69 6E 3D 25 64 20 6E 65 74 73 74 61 edrain=%d netsta
0194    74 73 3D 25 64 20 6A 70 65 67 3D 25 64 20 6A 70 ts=%d jpeg=%d jp
01A4    65 67 66 61 73 74 3D 25 64 20 62 75 6C 6B 70 75 egfast=%d bulkpu
01B4    6D 70 3D 25 6C 75 00 4C 49 4E 41 4C 4C 4F 43 20 mp=%lu.LINALLOC 
01C4    63 6F 6E 66 69 67 20 63 68 75 6E 6B 3D 25 75 00 config chunk=%u.
01D4    42 4F 4F 54 20 6D 65 6D 62 6C 6F 63 6B 20 69 6E BOOT memblock in
01E4    69 74 20 62 65 67 69 6E 00 42 4F 4F 54 20 6D 65 it begin.BOOT me
01F4    6D 62 6C 6F 63 6B 20 69 6E 69 74 20 64 6F 6E 65 mblock init done
0204    00 42 4F 4F 54 20 69 6D 61 67 65 20 64 65 63 6F .BOOT image deco
0214    64 65 72 20 61 6C 6C 6F 63 61 74 65 20 62 65 67 der allocate beg
0224    69 6E 00 42 4F 4F 54 20 69 6D 61 67 65 20 64 65 in.BOOT image de
0234    63 6F 64 65 72 20 61 6C 6C 6F 63 61 74 65 20 64 coder allocate d
0244    6F 6E 65 00 42 4F 4F 54 20 73 74 79 6C 65 20 70 one.BOOT style p
0254    6F 6F 6C 20 69 6E 69 74 20 62 65 67 69 6E 00 42 ool init begin.B
0264    4F 4F 54 20 73 74 79 6C 65 20 70 6F 6F 6C 20 69 OOT style pool i
0274    6E 69 74 20 64 6F 6E 65 00 42 4F 4F 54 20 75 69 nit done.BOOT ui
0284    20 69 6E 69 74 20 62 65 67 69 6E 00 42 4F 4F 54  init begin.BOOT
0294    20 75 69 20 69 6E 69 74 20 64 6F 6E 65 00 42 4F  ui init done.BO
02A4    4F 54 20 70 61 67 65 20 72 65 73 65 74 20 62 65 OT page reset be
02B4    67 69 6E 00 42 4F 4F 54 20 70 61 67 65 20 72 65 gin.BOOT page re
02C4    73 65 74 20 64 6F 6E 65 00 42 4F 4F 54 20 70 61 set done.BOOT pa
02D4    67 65 20 72 65 6E 64 65 72 65 72 20 69 6E 69 74 ge renderer init
02E4    20 62 65 67 69 6E 00 42 4F 4F 54 20 70 61 67 65  begin.BOOT page
02F4    20 72 65 6E 64 65 72 65 72 20 69 6E 69 74 20 64  renderer init d
0304    6F 6E 65 00 42 4F 4F 54 20 69 6E 69 74 69 61 6C one.BOOT initial
0314    20 6F 70 65 6E 20 75 72 6C 20 62 65 67 69 6E 00  open url begin.
0324    42 4F 4F 54 20 69 6E 69 74 69 61 6C 20 6F 70 65 BOOT initial ope
0334    6E 20 75 72 6C 20 64 6F 6E 65 00 42 4F 4F 54 20 n url done.BOOT 
0344    69 6E 69 74 69 61 6C 20 66 6F 63 75 73 20 61 64 initial focus ad
0354    64 72 65 73 73 20 62 65 67 69 6E 00 42 4F 4F 54 dress begin.BOOT
0364    20 69 6E 69 74 69 61 6C 20 66 6F 63 75 73 20 61  initial focus a
0374    64 64 72 65 73 73 20 64 6F 6E 65 00 42 4F 4F 54 ddress done.BOOT
0384    20 61 70 70 20 6D 61 69 6E 20 6C 6F 6F 70 20 62  app main loop b
0394    65 67 69 6E 00 42 4F 4F 54 20 66 69 72 73 74 20 egin.BOOT first 
03A4    6C 6F 6F 70 20 70 6C 61 74 66 6F 72 6D 20 75 70 loop platform up
03B4    64 61 74 65 20 62 65 67 69 6E 00 42 4F 4F 54 20 date begin.BOOT 
03C4    66 69 72 73 74 20 6C 6F 6F 70 20 70 6C 61 74 66 first loop platf
03D4    6F 72 6D 20 75 70 64 61 74 65 20 64 6F 6E 65 00 orm update done.
03E4    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
03F4    6D 6F 75 73 65 20 72 65 66 72 65 73 68 20 62 65 mouse refresh be
0404    67 69 6E 00 42 4F 4F 54 20 66 69 72 73 74 20 6C gin.BOOT first l
0414    6F 6F 70 20 6D 6F 75 73 65 20 72 65 66 72 65 73 oop mouse refres
0424    68 20 64 6F 6E 65 00 42 4F 4F 54 20 66 69 72 73 h done.BOOT firs
0434    74 20 6C 6F 6F 70 20 70 61 67 65 20 6C 6F 61 64 t loop page load
0444    20 62 65 67 69 6E 20 68 61 73 3D 25 64 20 72 65  begin has=%d re
0454    71 75 65 73 74 65 64 3D 25 64 20 70 61 72 73 65 quested=%d parse
0464    72 46 69 6E 69 73 68 65 64 3D 25 64 20 64 6F 77 rFinished=%d dow
0474    6E 6C 6F 61 64 3D 25 64 00 42 4F 4F 54 20 66 69 nload=%d.BOOT fi
0484    72 73 74 20 6C 6F 6F 70 20 70 61 67 65 20 6C 6F rst loop page lo
0494    61 64 20 63 6F 6E 74 65 6E 74 20 62 65 67 69 6E ad content begin
04A4    00 42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 .BOOT first loop
04B4    20 70 61 67 65 20 6C 6F 61 64 20 72 65 71 75 65  page load reque
04C4    73 74 65 64 20 62 65 67 69 6E 00                sted begin.
04CF                          L$389:
04CF    44 6F 77 6E 6C 6F 61 64 69 6E 67 20 63 6F 6E 74 Downloading cont
04DF    65 6E 74 2E 2E 2E 00                            ent....
04E6                          L$390:
04E6    44 6F 77 6E 6C 6F 61 64 20 69 73 20 6F 6E 6C 79 Download is only
04F6    20 61 76 61 69 6C 61 62 6C 65 20 66 6F 72 20 72  available for r
0506    65 6D 6F 74 65 20 55 52 4C 73 00                emote URLs.
0511                          L$391:
0511    50 61 72 73 69 6E 67 20 70 61 67 65 20 63 6F 6E Parsing page con
0521    74 65 6E 74 2E 2E 2E 00                         tent....
0529                          L$392:
0529    55 6E 73 75 70 70 6F 72 74 65 64 20 66 69 6C 65 Unsupported file
0539    20 66 6F 72 6D 61 74 00 42 4F 4F 54 20 66 69 72  format.BOOT fir
0549    73 74 20 6C 6F 6F 70 20 70 61 67 65 20 6C 6F 61 st loop page loa
0559    64 20 72 65 71 75 65 73 74 65 64 20 64 6F 6E 65 d requested done
0569    00 42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 .BOOT first loop
0579    20 70 61 67 65 20 6C 6F 61 64 20 72 65 61 64 20  page load read 
0589    62 65 67 69 6E 00                               begin.
058F                          L$393:
058F    70 61 67 65 00 42 4F 4F 54 20 66 69 72 73 74 20 page.BOOT first 
059F    6C 6F 6F 70 20 70 61 67 65 20 6C 6F 61 64 20 72 loop page load r
05AF    65 61 64 20 64 6F 6E 65 20 62 79 74 65 73 3D 25 ead done bytes=%
05BF    75 00                                           u.
05C1                          L$394:
05C1    4C 6F 61 64 69 6E 67 20 63 6F 6D 70 6C 65 74 65 Loading complete
05D1    00                                              .
05D2                          L$395:
05D2    4C 6F 61 64 69 6E 67 00 42 4F 4F 54 20 66 69 72 Loading.BOOT fir
05E2    73 74 20 6C 6F 6F 70 20 70 61 67 65 20 6C 6F 61 st loop page loa
05F2    64 20 65 6D 70 74 79 20 62 65 67 69 6E 20 72 65 d empty begin re
0602    71 75 65 73 74 65 64 3D 25 64 20 62 75 73 79 3D quested=%d busy=
0612    25 64 20 70 61 72 73 65 72 46 69 6E 69 73 68 65 %d parserFinishe
0622    64 3D 25 64 00                                  d=%d.
0627                          L$396:
0627    46 61 69 6C 65 64 20 74 6F 20 6D 61 6B 65 20 6E Failed to make n
0637    65 74 77 6F 72 6B 20 72 65 71 75 65 73 74 00    etwork request.
0646                          L$397:
0646    4E 6F 20 6E 65 74 77 6F 72 6B 20 69 6E 74 65 72 No network inter
0656    66 61 63 65 20 61 76 61 69 6C 61 62 6C 65 00    face available.
0665                          L$398:
0665    46 69 6C 65 20 6E 6F 74 20 66 6F 75 6E 64 00 42 File not found.B
0675    4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 70 OOT first loop p
0685    61 72 73 65 72 20 66 69 6E 69 73 68 20 63 61 6C arser finish cal
0695    6C 20 62 65 67 69 6E 00 42 4F 4F 54 20 66 69 72 l begin.BOOT fir
06A5    73 74 20 6C 6F 6F 70 20 70 61 72 73 65 72 20 66 st loop parser f
06B5    69 6E 69 73 68 20 63 61 6C 6C 20 64 6F 6E 65 00 inish call done.
06C5    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
06D5    70 61 67 65 20 6C 6F 61 64 20 65 6D 70 74 79 20 page load empty 
06E5    64 6F 6E 65 00 42 4F 4F 54 20 66 69 72 73 74 20 done.BOOT first 
06F5    6C 6F 6F 70 20 70 61 67 65 20 6C 6F 61 64 20 64 loop page load d
0705    6F 6E 65 00 42 4F 4F 54 20 66 69 72 73 74 20 6C one.BOOT first l
0715    6F 6F 70 20 63 6F 6E 74 65 6E 74 20 6C 6F 61 64 oop content load
0725    20 62 65 67 69 6E 20 68 61 73 3D 25 64 20 62 75  begin has=%d bu
0735    73 79 3D 25 64 20 74 61 72 67 65 74 3D 25 70 00 sy=%d target=%p.
0745                          L$399:
0745    63 6F 6E 74 65 6E 74 00                         content.
074D                          L$400:
074D    4A 50 45 47 20 64 65 63 6F 64 65 20 63 61 6E 63 JPEG decode canc
075D    65 6C 6C 65 64 00                               elled.
0763                          L$401:
0763    49 6D 61 67 65 20 6C 6F 61 64 65 64 00          Image loaded.
0770                          L$402:
0770    4C 6F 61 64 69 6E 67 20 69 6D 61 67 65 00 42 4F Loading image.BO
0780    4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 63 6F OT first loop co
0790    6E 74 65 6E 74 20 6C 6F 61 64 20 69 64 6C 65 20 ntent load idle 
07A0    62 65 67 69 6E 20 74 61 72 67 65 74 3D 25 70 00 begin target=%p.
07B0                          L$403:
07B0    4F 75 74 20 6F 66 20 6D 65 6D 6F 72 79 20 77 68 Out of memory wh
07C0    65 6E 20 6C 6F 61 64 69 6E 67 20 70 61 67 65 00 en loading page.
07D0    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
07E0    63 6F 6E 74 65 6E 74 20 6C 6F 61 64 20 69 64 6C content load idl
07F0    65 20 64 6F 6E 65 00 42 4F 4F 54 20 66 69 72 73 e done.BOOT firs
0800    74 20 6C 6F 6F 70 20 63 6F 6E 74 65 6E 74 20 6C t loop content l
0810    6F 61 64 20 64 6F 6E 65 00 42 4F 4F 54 20 66 69 oad done.BOOT fi
0820    72 73 74 20 6C 6F 6F 70 20 6C 61 79 6F 75 74 20 rst loop layout 
0830    75 70 64 61 74 65 20 62 65 67 69 6E 00 42 4F 4F update begin.BOO
0840    54 20 66 69 72 73 74 20 6C 6F 6F 70 20 6C 61 79 T first loop lay
0850    6F 75 74 20 75 70 64 61 74 65 20 64 6F 6E 65 00 out update done.
0860    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
0870    72 65 6E 64 65 72 65 72 20 75 70 64 61 74 65 20 renderer update 
0880    62 65 67 69 6E 00 42 4F 4F 54 20 66 69 72 73 74 begin.BOOT first
0890    20 6C 6F 6F 70 20 72 65 6E 64 65 72 65 72 20 75  loop renderer u
08A0    70 64 61 74 65 20 64 6F 6E 65 00 42 4F 4F 54 20 pdate done.BOOT 
08B0    66 69 72 73 74 20 6C 6F 6F 70 20 75 69 20 75 70 first loop ui up
08C0    64 61 74 65 20 62 65 67 69 6E 00 42 4F 4F 54 20 date begin.BOOT 
08D0    66 69 72 73 74 20 6C 6F 6F 70 20 75 69 20 75 70 first loop ui up
08E0    64 61 74 65 20 64 6F 6E 65 00                   date done.
08EA                          L$404:
08EA    68 74 74 70 3A 2F 2F 00                         http://.
08F2                          L$405:
08F2    66 69 6C 65 3A 2F 2F 00                         file://.
08FA                          L$406:
08FA    72 62 00                                        rb.
08FD                          L$407:
08FD    68 74 74 70 73 3A 2F 2F 00                      https://.
0906                          L$408:
0906    3A 2F 2F 00                                     ://.
090A                          L$409:
090A    72 62 00                                        rb.
090D                          L$410:
090D    66 69 6C 65 3A 2F 2F 00                         file://.
0915                          L$411:
0915    68 74 74 70 3A 2F 2F 00                         http://.
091D                          L$412:
091D    2F 2E 2F 00                                     /./.
0921                          L$413:
0921    2F 2E 2E 2F 00                                  /../.
0926                          L$414:
0926    3A 2F 2F 00                                     ://.
092A                          L$415:
092A    2F 2E 2E 2F 00                                  /../.
092F                          L$416:
092F    2F 2E 2E 2F 00                                  /../.
0934                          L$417:
0934    77 62 00                                        wb.
0937                          L$418:
0937    64 75 6D 70 2E 68 74 6D 00                      dump.htm.
0940                          L$419:
0940    67 69 66 00                                     gif.
0944                          L$420:
0944    69 6D 61 67 65 2F 67 69 66 00                   image/gif.
094E                          L$421:
094E    70 6E 67 00                                     png.
0952                          L$422:
0952    69 6D 61 67 65 2F 70 6E 67 00                   image/png.
095C                          L$423:
095C    6A 70 65 67 00                                  jpeg.
0961                          L$424:
0961    6A 70 67 00                                     jpg.
0965                          L$425:
0965    69 6D 61 67 65 2F 6A 70 65 67 00                image/jpeg.
0970                          L$426:
0970    68 74 6D 00                                     htm.
0974                          L$427:
0974    68 74 6D 6C 00                                  html.
0979                          L$428:
0979    74 65 78 74 2F 68 74 6D 6C 00                   text/html.
0983                          L$429:
0983    74 65 78 74 2F 70 6C 61 69 6E 00                text/plain.
098E                          L$430:
098E    74 65 78 74 2F 68 74 6D 6C 00                   text/html.
0998                          L$431:
0998    43 6F 6E 6E 65 63 74 69 6E 67 20 74 6F 20 73 65 Connecting to se
09A8    72 76 65 72 2E 2E 2E 00                         rver....
09B0                          L$432:
09B0    4E 6F 20 55 52 4C 20 74 6F 20 64 6F 77 6E 6C 6F No URL to downlo
09C0    61 64 00                                        ad.
09C3                          L$433:
09C3    45 72 72 6F 72 00                               Error.
09C9                          L$434:
09C9    3C 68 74 6D 6C 3E 00                            <html>.
09D0                          L$435:
09D0    3C 68 31 3E 45 72 72 6F 72 20 6C 6F 61 64 69 6E <h1>Error loadin
09E0    67 20 70 61 67 65 3C 2F 68 31 3E 00             g page</h1>.
09EC                          L$436:
09EC    3C 68 72 3E 00                                  <hr>.
09F1                          L$437:
09F1    3C 2F 68 74 6D 6C 3E 00                         </html>.
09F9                          L$438:
09F9    48 54 54 50 53 20 75 6E 73 75 70 70 6F 72 74 65 HTTPS unsupporte
0A09    64 00                                           d.
0A0B                          L$439:
0A0B    3C 68 74 6D 6C 3E 00                            <html>.
0A12                          L$440:
0A12    3C 68 31 3E 48 54 54 50 53 20 75 6E 73 75 70 70 <h1>HTTPS unsupp
0A22    6F 72 74 65 64 3C 2F 68 31 3E 00                orted</h1>.
0A2D                          L$441:
0A2D    3C 68 72 3E 00                                  <hr>.
0A32                          L$442:
0A32    53 6F 72 72 79 20 74 68 69 73 20 62 72 6F 77 73 Sorry this brows
0A42    65 72 20 64 6F 65 73 20 6E 6F 74 20 73 75 70 70 er does not supp
0A52    6F 72 74 20 48 54 54 50 53 21 3C 62 72 3E 00    ort HTTPS!<br>.
0A61                          L$443:
0A61    3C 61 20 68 72 65 66 3D 22 00                   <a href=".
0A6B                          L$444:
0A6B    22 3E 56 69 73 69 74 20 74 68 69 73 20 73 69 74 ">Visit this sit
0A7B    65 20 76 69 61 20 46 72 6F 67 46 69 6E 64 3C 2F e via FrogFind</
0A8B    61 3E 00                                        a>.
0A8E                          L$445:
0A8E    3C 2F 68 74 6D 6C 3E 00                         </html>.
0A96                          L$446:
0A96    3C 68 74 6D 6C 3E 3C 62 6F 64 79 3E 3C 63 65 6E <html><body><cen
0AA6    74 65 72 3E 00                                  ter>.
0AAB                          L$447:
0AAB    3C 68 31 3E 44 6F 77 6E 6C 6F 61 64 69 6E 67 3C <h1>Downloading<
0ABB    2F 68 31 3E 00                                  /h1>.
0AC0                          L$448:
0AC0    3C 68 72 3E 00                                  <hr>.
0AC5                          L$449:
0AC5    3C 62 72 3E 20 74 6F 20 00                      <br> to .
0ACE                          L$450:
0ACE    3C 68 72 3E 00                                  <hr>.
0AD3                          L$451:
0AD3    3C 66 6F 72 6D 20 61 63 74 69 6F 6E 3D 22 63 61 <form action="ca
0AE3    6E 63 65 6C 3A 2F 2F 22 3E 00                   ncel://">.
0AED                          L$452:
0AED    3C 69 6E 70 75 74 20 74 79 70 65 3D 22 62 75 74 <input type="but
0AFD    74 6F 6E 22 20 76 61 6C 75 65 3D 22 43 61 6E 63 ton" value="Canc
0B0D    65 6C 22 2F 3E 00                               el"/>.
0B13                          L$453:
0B13    3C 2F 66 6F 72 6D 3E 00                         </form>.
0B1B                          L$454:
0B1B    3C 2F 63 65 6E 74 65 72 3E 3C 2F 62 6F 64 79 3E </center></body>
0B2B    3C 2F 68 74 6D 6C 3E 00                         </html>.
0B33                          L$455:
0B33    3C 68 74 6D 6C 3E 3C 62 6F 64 79 3E 3C 63 65 6E <html><body><cen
0B43    74 65 72 3E 00                                  ter>.
0B48                          L$456:
0B48    3C 68 31 3E 44 6F 20 79 6F 75 20 77 61 6E 74 20 <h1>Do you want 
0B58    74 6F 20 64 6F 77 6E 6C 6F 61 64 20 74 68 69 73 to download this
0B68    20 66 69 6C 65 3F 3C 2F 68 31 3E 00              file?</h1>.
0B74                          L$457:
0B74    3C 68 72 3E 00                                  <hr>.
0B79                          L$458:
0B79    3C 62 72 3E 3C 62 3E 43 6F 6E 74 65 6E 74 20 74 <br><b>Content t
0B89    79 70 65 3A 20 00                               ype: .
0B8F                          L$459:
0B8F    3C 62 72 3E 53 69 7A 65 3A 20 00                <br>Size: .
0B9A                          L$460:
0B9A    25 64 20 62 79 74 65 73 00                      %d bytes.
0BA3                          L$461:
0BA3    25 64 20 4B 42 00                               %d KB.
0BA9                          L$462:
0BA9    25 64 20 4D 42 00                               %d MB.
0BAF                          L$463:
0BAF    3C 2F 62 3E 3C 68 72 3E 00                      </b><hr>.
0BB8                          L$464:
0BB8    3C 66 6F 72 6D 20 61 63 74 69 6F 6E 3D 22 64 6F <form action="do
0BC8    77 6E 6C 6F 61 64 3A 2F 2F 22 3E 00             wnload://">.
0BD4                          L$465:
0BD4    3C 69 6E 70 75 74 20 6E 61 6D 65 3D 22 70 61 74 <input name="pat
0BE4    68 22 20 74 79 70 65 3D 22 74 65 78 74 22 20 77 h" type="text" w
0BF4    69 64 74 68 3D 22 37 35 25 22 20 76 61 6C 75 65 idth="75%" value
0C04    3D 22 00                                        =".
0C07                          L$466:
0C07    43 61 6E 27 74 20 67 65 74 20 63 75 72 72 65 6E Can't get curren
0C17    74 20 70 61 74 68 3A 20 00                      t path: .
0C20                          L$467:
0C20    5C 00                                           \.
0C22                          L$468:
0C22    22 2F 3E 3C 62 72 3E 00                         "/><br>.
0C2A                          L$469:
0C2A    3C 62 72 3E 00                                  <br>.
0C2F                          L$470:
0C2F    3C 69 6E 70 75 74 20 74 79 70 65 3D 22 62 75 74 <input type="but
0C3F    74 6F 6E 22 20 76 61 6C 75 65 3D 22 44 6F 77 6E ton" value="Down
0C4F    6C 6F 61 64 22 2F 3E 00                         load"/>.
0C57                          L$471:
0C57    3C 2F 66 6F 72 6D 3E 00                         </form>.
0C5F                          L$472:
0C5F    3C 2F 63 65 6E 74 65 72 3E 3C 2F 62 6F 64 79 3E </center></body>
0C6F    3C 2F 68 74 6D 6C 3E 00                         </html>.
0C77                          L$473:
0C77    43 68 6F 6F 73 65 20 64 6F 77 6E 6C 6F 61 64 20 Choose download 
0C87    70 61 74 68 00                                  path.
0C8C                          L$474:
0C8C    77 62 00                                        wb.
0C8F                          L$475:
0C8F    43 6F 6E 6E 65 63 74 69 6E 67 20 74 6F 20 73 65 Connecting to se
0C9F    72 76 65 72 2E 2E 2E 00                         rver....
0CA7                          L$476:
0CA7    44 6F 77 6E 6C 6F 61 64 20 63 61 6E 63 65 6C 6C Download cancell
0CB7    65 64 00                                        ed.
0CBA                          L$477:
0CBA    68 74 74 70 3A 2F 2F 66 72 6F 67 66 69 6E 64 2E http://frogfind.
0CCA    63 6F 6D 2F 72 65 61 64 2E 70 68 70 3F 61 3D 00 com/read.php?a=.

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
0012    75 04                     JNE         L$478 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$479 
0018                          L$478:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$480 
0026                          L$479:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$480:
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
0012    75 04                     JNE         L$481 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$482 
0018                          L$481:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$483 
0026                          L$482:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$483:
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
			App_TEXT		00001960
bool far LoadTask::IsBusy()
			App_TEXT		00001915
bool far LoadTask::IsDownloadComplete()
			App_TEXT		00001CEA
bool far LoadTask::NeedsNetworkIdle()
			App_TEXT		00001934
char const far * far LoadTask::GetContentType()
			App_TEXT		00001BB0
char const far * far LoadTask::GetURL()
			App_TEXT		000018E9
far App::App()		App_TEXT		000004D2
far App::~App()		App_TEXT		0000064E
int unsigned far LoadTask::GetContent( char far *, int unsigned )
			App_TEXT		000019BF
long far LoadTask::GetBytesDownloaded()
			App_TEXT		00001CB3
long far LoadTask::GetContentSize()
			App_TEXT		00001C7C
void far App::AddPageHistoryEntry( char const far * )
			App_TEXT		00001E2D
void far App::BeginFileDownload( char const far * )
			App_TEXT		000029CA
void far App::CancelFileDownload()
			App_TEXT		00002A59
void far App::DebugPumpNetwork()
			App_TEXT		000004CE
void far App::DownloadURL( char const far * )
			App_TEXT		00001F16
void far App::FinishFileDownload()
			App_TEXT		00001FAC
void far App::GetNetworkStatusBarInfo( long far &, bool far &, bool far & )
			App_TEXT		0000034E
void far App::HandleEmptyRead( char const far *, LoadTask far &, long unsigned far &, bool )
			App_TEXT		0000210A
void far App::LoadImageNodeContent( Node far * )
			App_TEXT		0000249B
void far App::LogNetworkStats( char const far *, ... )
			App_TEXT		00000493
void far App::NextPage()App_TEXT		0000241C
void far App::OpenURL( HTTPRequest::RequestType, char const far *, HTTPOptions far * )
			App_TEXT		00001DFC
void far App::PreviousPage()
			App_TEXT		000023DB
void far App::PumpBulkTransfer()
			App_TEXT		000020EA
void far App::ReloadPage()
			App_TEXT		0000247A
void far App::RequestNewPage( HTTPRequest::RequestType, char const far *, HTTPOptions far * )
			App_TEXT		00001D58
void far App::ResetPage()
			App_TEXT		0000065D
void far App::Run( int, char far * far * )
			App_TEXT		000006BD
void far App::SetBulkTransferActive( bool )
			App_TEXT		00002078
void far App::ShowDownloadDialogPage()
			App_TEXT		0000267B
void far App::ShowDownloadProgressPage( char const far * )
			App_TEXT		000025C2
void far App::ShowErrorPage( char const far * )
			App_TEXT		00002205
void far App::ShowNoHTTPSPage()
			App_TEXT		000022C0
void far App::ShowRequestedDownloadDialogPage()
			App_TEXT		00002947
void far App::StopLoad()App_TEXT		00001F70
void far App::UpdateIdleNetwork()
			App_TEXT		00002168
void far LoadTask::Load( HTTPRequest::RequestType, char const far *, HTTPOptions far *, int )
			App_TEXT		0000130D
void far LoadTask::RefreshReceiveWindow()
			App_TEXT		00001B8D
void far LoadTask::Stop()
			App_TEXT		0000177C
void far VideoDriver::InvertVideoOutput()
			App_TEXT		00002515
