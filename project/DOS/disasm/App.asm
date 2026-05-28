Module: F:\DOS\MICROWEB\dev\src\App.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: App_TEXT BYTE USE16 00003B6C bytes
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
0022    B8 00 00                  MOV         AX,offset L$459 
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
0045    B8 06 00                  MOV         AX,offset L$460 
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
005D    B8 0D 00                  MOV         AX,offset L$461 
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
00DD    B8 14 00                  MOV         AX,offset L$462 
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
00FF    B8 1D 00                  MOV         AX,offset L$463 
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
0168    B8 23 00                  MOV         AX,offset L$464 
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
01B3    B8 2F 00                  MOV         AX,offset L$465 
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
01CF    B8 3D 00                  MOV         AX,offset L$466 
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
029E    B8 40 00                  MOV         AX,offset L$467 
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
0360    05 E4 1F                  ADD         AX,0x1fe4 
0363    89 46 F0                  MOV         word ptr -0x10[BP],AX 
0366    E8 00 00                  CALL        long far GetNetworkStatusTaskBytes( LoadTask far & ) 
0369    89 46 F6                  MOV         word ptr -0xa[BP],AX 
036C    89 56 F2                  MOV         word ptr -0xe[BP],DX 
036F    89 F0                     MOV         AX,SI 
0371    05 FC 21                  ADD         AX,0x21fc 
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
03B8    8B 84 2A 26               MOV         AX,word ptr 0x262a[SI] 
03BC    03 46 F6                  ADD         AX,word ptr -0xa[BP] 
03BF    8B 94 2C 26               MOV         DX,word ptr 0x262c[SI] 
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
0496    BB 70 00                  MOV         BX,offset L$468 
0499    B9 00 00                  MOV         CX,App_DATA2 
049C    B8 72 00                  MOV         AX,offset L$469 
049F    89 CA                     MOV         DX,CX 
04A1    9A 00 00 00 00            CALL        fopen_ 
04A6    89 D1                     MOV         CX,DX 
04A8    89 C2                     MOV         DX,AX 
04AA    89 CB                     MOV         BX,CX 
04AC    85 C9                     TEST        CX,CX 
04AE    75 1C                     JNE         L$43 
04B0    85 C0                     TEST        AX,AX 
04B2    75 18                     JNE         L$43 
04B4    BB 7E 00                  MOV         BX,offset L$470 
04B7    B9 00 00                  MOV         CX,App_DATA2 
04BA    B8 80 00                  MOV         AX,offset L$471 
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
04D8    B8 8F 00                  MOV         AX,offset L$472 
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
04FC    BB A0 00                  MOV         BX,offset L$473 
04FF    B9 00 00                  MOV         CX,App_DATA2 
0502    B8 A2 00                  MOV         AX,offset L$474 
0505    89 CA                     MOV         DX,CX 
0507    9A 00 00 00 00            CALL        fopen_ 
050C    89 C7                     MOV         DI,AX 
050E    89 D6                     MOV         SI,DX 
0510    85 D2                     TEST        DX,DX 
0512    75 18                     JNE         L$46 
0514    85 C0                     TEST        AX,AX 
0516    75 14                     JNE         L$46 
0518    BB AE 00                  MOV         BX,offset L$475 
051B    B9 00 00                  MOV         CX,App_DATA2 
051E    B8 B0 00                  MOV         AX,offset L$476 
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
054D    B8 BF 00                  MOV         AX,offset L$477 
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
05D4    81 C6 E4 1F               ADD         SI,0x1fe4 
05D8    39 DA                     CMP         DX,BX 
05DA    75 09                     JNE         L$49 
05DC    39 F0                     CMP         AX,SI 
05DE    75 05                     JNE         L$49 
05E0    B8 C1 00                  MOV         AX,offset L$478 
05E3    EB 14                     JMP         L$51 
05E5                          L$49:
05E5    81 C1 FC 21               ADD         CX,0x21fc 
05E9    39 DA                     CMP         DX,BX 
05EB    75 09                     JNE         L$50 
05ED    39 C8                     CMP         AX,CX 
05EF    75 05                     JNE         L$50 
05F1    B8 C6 00                  MOV         AX,offset L$479 
05F4    EB 03                     JMP         L$51 
05F6                          L$50:
05F6    B8 CE 00                  MOV         AX,offset L$480 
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
060F    80 BF 16 24 00            CMP         byte ptr 0x2416[BX],0x00 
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
064C    05 FC 21                  ADD         AX,0x21fc 
064F    0E                        PUSH        CS 
0650    E8 00 00                  CALL        bool far LoadTask::IsBusy() 
0653    30 E4                     XOR         AH,AH 
0655    50                        PUSH        AX 
0656    89 C8                     MOV         AX,CX 
0658    05 E4 1F                  ADD         AX,0x1fe4 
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
066F    B8 D3 00                  MOV         AX,offset L$481 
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
06CA    81 C6 C2 02               ADD         SI,0x02c2 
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
0767    81 EE FC 21               SUB         SI,0x21fc 
076B    36 89 36 00 00            MOV         word ptr SS:App far * far App::app,SI 
0770    36 89 16 02 00            MOV         word ptr SS:App far * far App::app+0x2,DX 
0775    C7 84 14 24 00 00         MOV         word ptr 0x2414[SI],0x0000 
077B    C7 84 16 24 00 00         MOV         word ptr 0x2416[SI],0x0000 
0781    C7 84 18 24 00 00         MOV         word ptr 0x2418[SI],0x0000 
0787    C7 84 1A 24 00 00         MOV         word ptr 0x241a[SI],0x0000 
078D    C6 84 1C 24 00            MOV         byte ptr 0x241c[SI],0x00 
0792    C7 84 22 26 00 00         MOV         word ptr 0x2622[SI],0x0000 
0798    C7 84 24 26 00 00         MOV         word ptr 0x2624[SI],0x0000 
079E    C7 84 26 26 00 00         MOV         word ptr 0x2626[SI],0x0000 
07A4    C7 84 28 26 00 00         MOV         word ptr 0x2628[SI],0x0000 
07AA    C7 84 2A 26 00 00         MOV         word ptr 0x262a[SI],0x0000 
07B0    C7 84 2C 26 00 00         MOV         word ptr 0x262c[SI],0x0000 
07B6    C7 84 B2 26 00 00         MOV         word ptr 0x26b2[SI],0x0000 
07BC    C7 84 B4 26 00 00         MOV         word ptr 0x26b4[SI],0x0000 
07C2    C7 84 B6 26 00 00         MOV         word ptr 0x26b6[SI],0x0000 
07C8    C7 84 B8 26 00 00         MOV         word ptr 0x26b8[SI],0x0000 
07CE    C7 84 2E 26 00 00         MOV         word ptr 0x262e[SI],0x0000 
07D4    C7 84 30 26 00 00         MOV         word ptr 0x2630[SI],0x0000 
07DA    C7 84 32 26 00 00         MOV         word ptr 0x2632[SI],0x0000 
07E0    C7 84 34 26 00 00         MOV         word ptr 0x2634[SI],0x0000 
07E6    C7 84 36 26 00 00         MOV         word ptr 0x2636[SI],0x0000 
07EC    C7 84 38 26 00 00         MOV         word ptr 0x2638[SI],0x0000 
07F2    C7 84 3A 26 00 00         MOV         word ptr 0x263a[SI],0x0000 
07F8    C7 84 3C 26 00 00         MOV         word ptr 0x263c[SI],0x0000 
07FE    C7 84 3E 26 00 00         MOV         word ptr 0x263e[SI],0x0000 
0804    C7 84 40 26 00 00         MOV         word ptr 0x2640[SI],0x0000 
080A    C7 84 42 26 FF FF         MOV         word ptr 0x2642[SI],0xffff 
0810    C7 84 44 26 FF FF         MOV         word ptr 0x2644[SI],0xffff 
0816    C6 84 46 26 00            MOV         byte ptr 0x2646[SI],0x00 
081B    C6 84 76 26 00            MOV         byte ptr 0x2676[SI],0x00 
0820    C7 84 A6 26 FF FF         MOV         word ptr 0x26a6[SI],0xffff 
0826    C7 84 A8 26 FF FF         MOV         word ptr 0x26a8[SI],0xffff 
082C    C7 84 AA 26 FF FF         MOV         word ptr 0x26aa[SI],0xffff 
0832    C7 84 AC 26 FF FF         MOV         word ptr 0x26ac[SI],0xffff 
0838    C7 84 AE 26 00 00         MOV         word ptr 0x26ae[SI],0x0000 
083E    C7 84 B0 26 00 00         MOV         word ptr 0x26b0[SI],0x0000 
0844    8D 84 1D 24               LEA         AX,0x241d[SI] 
0848    89 46 FC                  MOV         word ptr -0x4[BP],AX 
084B    B9 00 02                  MOV         CX,0x0200 
084E    31 DB                     XOR         BX,BX 
0850    9A 00 00 00 00            CALL        memset_ 
0855    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
0858    8E DF                     MOV         DS,DI 
085A    89 84 1E 26               MOV         word ptr 0x261e[SI],AX 
085E    89 BC 20 26               MOV         word ptr 0x2620[SI],DI 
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
0886    C7 87 18 24 00 00         MOV         word ptr 0x2418[BX],0x0000 
088C    C7 87 1A 24 00 00         MOV         word ptr 0x241a[BX],0x0000 
0892    C6 87 17 24 00            MOV         byte ptr 0x2417[BX],0x00 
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
08F4    C6 84 1C 24 01            MOV         byte ptr 0x241c[SI],0x01 
08F9    31 C0                     XOR         AX,AX 
08FB    89 46 52                  MOV         word ptr 0x52[BP],AX 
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
0932    E9 6F 04                  JMP         L$90 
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
0999    B8 F0 01                  MOV         AX,offset L$508 
099C    50                        PUSH        AX 
099D    E8 00 00                  CALL        void far NetworkStatsLog( char const far *, ... ) 
09A0    83 C4 14                  ADD         SP,0x0014 
09A3    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
09A6    C7 84 42 26 FF FF         MOV         word ptr 0x2642[SI],0xffff 
09AC    C7 84 44 26 FF FF         MOV         word ptr 0x2644[SI],0xffff 
09B2    C6 84 46 26 00            MOV         byte ptr 0x2646[SI],0x00 
09B7    C6 84 76 26 00            MOV         byte ptr 0x2676[SI],0x00 
09BC    C7 84 A6 26 FF FF         MOV         word ptr 0x26a6[SI],0xffff 
09C2    C7 84 A8 26 FF FF         MOV         word ptr 0x26a8[SI],0xffff 
09C8    C7 84 AA 26 FF FF         MOV         word ptr 0x26aa[SI],0xffff 
09CE    C7 84 AC 26 FF FF         MOV         word ptr 0x26ac[SI],0xffff 
09D4    9A 00 00 00 00            CALL        clock_ 
09D9    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
09DC    89 84 B2 26               MOV         word ptr 0x26b2[SI],AX 
09E0    89 94 B4 26               MOV         word ptr 0x26b4[SI],DX 
09E4    8B 84 B2 26               MOV         AX,word ptr 0x26b2[SI] 
09E8    89 84 B6 26               MOV         word ptr 0x26b6[SI],AX 
09EC    89 94 B8 26               MOV         word ptr 0x26b8[SI],DX 
09F0    8B 94 B2 26               MOV         DX,word ptr 0x26b2[SI] 
09F4    8B 84 B4 26               MOV         AX,word ptr 0x26b4[SI] 
09F8    89 94 AE 26               MOV         word ptr 0x26ae[SI],DX 
09FC    89 84 B0 26               MOV         word ptr 0x26b0[SI],AX 
0A00                          L$62:
0A00    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
0A04    D0 E8                     SHR         AL,0x01 
0A06    D0 E8                     SHR         AL,0x01 
0A08    24 01                     AND         AL,0x01 
0A0A    30 E4                     XOR         AH,AH 
0A0C    36 FF 36 06 00            PUSH        word ptr SS:AppConfig far App::config+0x6 
0A11    36 FF 36 04 00            PUSH        word ptr SS:AppConfig far App::config+0x4 
0A16    B1 04                     MOV         CL,0x04 
0A18    36 8A 16 01 00            MOV         DL,byte ptr SS:AppConfig far App::config+0x1 
0A1D    D2 EA                     SHR         DL,CL 
0A1F    80 E2 01                  AND         DL,0x01 
0A22    30 F6                     XOR         DH,DH 
0A24    52                        PUSH        DX 
0A25    B1 03                     MOV         CL,0x03 
0A27    36 8A 16 01 00            MOV         DL,byte ptr SS:AppConfig far App::config+0x1 
0A2C    D2 EA                     SHR         DL,CL 
0A2E    80 E2 01                  AND         DL,0x01 
0A31    52                        PUSH        DX 
0A32    50                        PUSH        AX 
0A33    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
0A37    D0 E8                     SHR         AL,0x01 
0A39    24 01                     AND         AL,0x01 
0A3B    50                        PUSH        AX 
0A3C    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
0A40    24 01                     AND         AL,0x01 
0A42    50                        PUSH        AX 
0A43    36 A0 00 00               MOV         AL,byte ptr SS:AppConfig far App::config 
0A47    D2 E8                     SHR         AL,CL 
0A49    24 01                     AND         AL,0x01 
0A4B    50                        PUSH        AX 
0A4C    B1 05                     MOV         CL,0x05 
0A4E    36 A0 00 00               MOV         AL,byte ptr SS:AppConfig far App::config 
0A52    D2 E8                     SHR         AL,CL 
0A54    24 01                     AND         AL,0x01 
0A56    50                        PUSH        AX 
0A57    B1 04                     MOV         CL,0x04 
0A59    36 A0 00 00               MOV         AL,byte ptr SS:AppConfig far App::config 
0A5D    D2 E8                     SHR         AL,CL 
0A5F    24 01                     AND         AL,0x01 
0A61    50                        PUSH        AX 
0A62    36 A0 00 00               MOV         AL,byte ptr SS:AppConfig far App::config 
0A66    24 01                     AND         AL,0x01 
0A68    50                        PUSH        AX 
0A69    B8 00 00                  MOV         AX,App_DATA2 
0A6C    50                        PUSH        AX 
0A6D    B8 43 02                  MOV         AX,offset L$509 
0A70    50                        PUSH        AX 
0A71    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0A76    83 C4 1A                  ADD         SP,0x001a 
0A79    36 8B 16 02 00            MOV         DX,word ptr SS:AppConfig far App::config+0x2 
0A7E    89 D0                     MOV         AX,DX 
0A80    81 FA 00 04               CMP         DX,0x0400 
0A84    73 59                     JAE         L$65 
0A86    B8 00 04                  MOV         AX,0x0400 
0A89    E9 86 03                  JMP         L$94 
0A8C                          L$63:
0A8C    8E 5E 72                  MOV         DS,word ptr 0x72[BP] 
0A8F    C5 1D                     LDS         BX,dword ptr [DI] 
0A91    8A 07                     MOV         AL,byte ptr [BX] 
0A93    3C 2D                     CMP         AL,0x2d 
0A95    74 18                     JE          L$64 
0A97    3C 2F                     CMP         AL,0x2f 
0A99    74 14                     JE          L$64 
0A9B    83 7E 6E 00               CMP         word ptr 0x6e[BP],0x0000 
0A9F    75 5C                     JNE         L$67 
0AA1    83 7E 52 00               CMP         word ptr 0x52[BP],0x0000 
0AA5    75 56                     JNE         L$67 
0AA7    89 5E 52                  MOV         word ptr 0x52[BP],BX 
0AAA    8C 5E 6E                  MOV         word ptr 0x6e[BP],DS 
0AAD    EB 4E                     JMP         L$67 
0AAF                          L$64:
0AAF    8B 46 74                  MOV         AX,word ptr 0x74[BP] 
0AB2    D1 E0                     SHL         AX,0x01 
0AB4    D1 E0                     SHL         AX,0x01 
0AB6    8B 96 8A 00               MOV         DX,word ptr 0x8a[BP] 
0ABA    89 56 76                  MOV         word ptr 0x76[BP],DX 
0ABD    8B BE 88 00               MOV         DI,word ptr 0x88[BP] 
0AC1    01 C7                     ADD         DI,AX 
0AC3    8E DA                     MOV         DS,DX 
0AC5    8B 05                     MOV         AX,word ptr [DI] 
0AC7    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0ACA    BB 23 01                  MOV         BX,offset L$485 
0ACD    B9 00 00                  MOV         CX,App_DATA2 
0AD0    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0AD3    84 C0                     TEST        AL,AL 
0AD5    74 0B                     JE          L$66 
0AD7    36 80 26 00 00 FE         AND         byte ptr SS:AppConfig far App::config,0xfe 
0ADD    EB 1E                     JMP         L$67 
0ADF                          L$65:
0ADF    E9 27 03                  JMP         L$93 
0AE2                          L$66:
0AE2    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0AE5    8B 05                     MOV         AX,word ptr [DI] 
0AE7    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0AEA    BB 2C 01                  MOV         BX,offset L$486 
0AED    B9 00 00                  MOV         CX,App_DATA2 
0AF0    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0AF3    84 C0                     TEST        AL,AL 
0AF5    74 09                     JE          L$68 
0AF7    36 80 0E 00 00 02         OR          byte ptr SS:AppConfig far App::config,0x02 
0AFD                          L$67:
0AFD    E9 A1 02                  JMP         L$89 
0B00                          L$68:
0B00    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0B03    8B 05                     MOV         AX,word ptr [DI] 
0B05    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0B08    BB 35 01                  MOV         BX,offset L$487 
0B0B    B9 00 00                  MOV         CX,App_DATA2 
0B0E    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0B11    84 C0                     TEST        AL,AL 
0B13    74 08                     JE          L$69 
0B15    36 80 0E 00 00 04         OR          byte ptr SS:AppConfig far App::config,0x04 
0B1B    EB E0                     JMP         L$67 
0B1D                          L$69:
0B1D    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0B20    8B 05                     MOV         AX,word ptr [DI] 
0B22    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0B25    BB 3C 01                  MOV         BX,offset L$488 
0B28    B9 00 00                  MOV         CX,App_DATA2 
0B2B    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0B2E    84 C0                     TEST        AL,AL 
0B30    74 08                     JE          L$70 
0B32    36 80 0E 00 00 08         OR          byte ptr SS:AppConfig far App::config,0x08 
0B38    EB C3                     JMP         L$67 
0B3A                          L$70:
0B3A    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0B3D    8B 05                     MOV         AX,word ptr [DI] 
0B3F    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0B42    BB 44 01                  MOV         BX,offset L$489 
0B45    B9 00 00                  MOV         CX,App_DATA2 
0B48    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0B4B    84 C0                     TEST        AL,AL 
0B4D    74 08                     JE          L$71 
0B4F    36 80 26 00 00 EF         AND         byte ptr SS:AppConfig far App::config,0xef 
0B55    EB A6                     JMP         L$67 
0B57                          L$71:
0B57    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0B5A    8B 05                     MOV         AX,word ptr [DI] 
0B5C    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0B5F    BB 4A 01                  MOV         BX,offset L$490 
0B62    B9 00 00                  MOV         CX,App_DATA2 
0B65    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0B68    84 C0                     TEST        AL,AL 
0B6A    74 08                     JE          L$72 
0B6C    36 80 26 00 00 DF         AND         byte ptr SS:AppConfig far App::config,0xdf 
0B72    EB 89                     JMP         L$67 
0B74                          L$72:
0B74    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0B77    8B 05                     MOV         AX,word ptr [DI] 
0B79    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0B7C    BB 50 01                  MOV         BX,offset L$491 
0B7F    B9 00 00                  MOV         CX,App_DATA2 
0B82    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0B85    84 C0                     TEST        AL,AL 
0B87    75 3F                     JNE         L$73 
0B89    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0B8C    8B 05                     MOV         AX,word ptr [DI] 
0B8E    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0B91    BB 56 01                  MOV         BX,offset L$492 
0B94    B9 00 00                  MOV         CX,App_DATA2 
0B97    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0B9A    84 C0                     TEST        AL,AL 
0B9C    75 2A                     JNE         L$73 
0B9E    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0BA1    8B 05                     MOV         AX,word ptr [DI] 
0BA3    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0BA6    BB 5F 01                  MOV         BX,offset L$493 
0BA9    B9 00 00                  MOV         CX,App_DATA2 
0BAC    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0BAF    84 C0                     TEST        AL,AL 
0BB1    75 15                     JNE         L$73 
0BB3    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0BB6    8B 05                     MOV         AX,word ptr [DI] 
0BB8    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0BBB    BB 66 01                  MOV         BX,offset L$494 
0BBE    B9 00 00                  MOV         CX,App_DATA2 
0BC1    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0BC4    84 C0                     TEST        AL,AL 
0BC6    74 09                     JE          L$74 
0BC8                          L$73:
0BC8    36 80 0E 00 00 40         OR          byte ptr SS:AppConfig far App::config,0x40 
0BCE    E9 D0 01                  JMP         L$89 
0BD1                          L$74:
0BD1    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0BD4    8B 05                     MOV         AX,word ptr [DI] 
0BD6    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0BD9    BB 6E 01                  MOV         BX,offset L$495 
0BDC    B9 00 00                  MOV         CX,App_DATA2 
0BDF    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0BE2    84 C0                     TEST        AL,AL 
0BE4    75 15                     JNE         L$75 
0BE6    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0BE9    8B 05                     MOV         AX,word ptr [DI] 
0BEB    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0BEE    BB 77 01                  MOV         BX,offset L$496 
0BF1    B9 00 00                  MOV         CX,App_DATA2 
0BF4    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0BF7    84 C0                     TEST        AL,AL 
0BF9    74 09                     JE          L$76 
0BFB                          L$75:
0BFB    36 80 0E 00 00 80         OR          byte ptr SS:AppConfig far App::config,0x80 
0C01    E9 9D 01                  JMP         L$89 
0C04                          L$76:
0C04    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0C07    8B 05                     MOV         AX,word ptr [DI] 
0C09    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0C0C    BB 85 01                  MOV         BX,offset L$497 
0C0F    B9 00 00                  MOV         CX,App_DATA2 
0C12    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0C15    84 C0                     TEST        AL,AL 
0C17    74 09                     JE          L$77 
0C19    36 80 0E 01 00 01         OR          byte ptr SS:AppConfig far App::config+0x1,0x01 
0C1F    E9 7F 01                  JMP         L$89 
0C22                          L$77:
0C22    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0C25    8B 05                     MOV         AX,word ptr [DI] 
0C27    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0C2A    BB 8F 01                  MOV         BX,offset L$498 
0C2D    B9 00 00                  MOV         CX,App_DATA2 
0C30    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0C33    84 C0                     TEST        AL,AL 
0C35    74 09                     JE          L$78 
0C37    36 80 0E 01 00 02         OR          byte ptr SS:AppConfig far App::config+0x1,0x02 
0C3D    E9 61 01                  JMP         L$89 
0C40                          L$78:
0C40    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0C43    8B 05                     MOV         AX,word ptr [DI] 
0C45    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0C48    BB 99 01                  MOV         BX,offset L$499 
0C4B    B9 00 00                  MOV         CX,App_DATA2 
0C4E    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0C51    84 C0                     TEST        AL,AL 
0C53    75 15                     JNE         L$79 
0C55    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0C58    8B 05                     MOV         AX,word ptr [DI] 
0C5A    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0C5D    BB A2 01                  MOV         BX,offset L$500 
0C60    B9 00 00                  MOV         CX,App_DATA2 
0C63    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0C66    84 C0                     TEST        AL,AL 
0C68    74 09                     JE          L$80 
0C6A                          L$79:
0C6A    36 80 0E 01 00 10         OR          byte ptr SS:AppConfig far App::config+0x1,0x10 
0C70    E9 2E 01                  JMP         L$89 
0C73                          L$80:
0C73    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0C76    8B 05                     MOV         AX,word ptr [DI] 
0C78    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0C7B    BB AA 01                  MOV         BX,offset L$501 
0C7E    B9 00 00                  MOV         CX,App_DATA2 
0C81    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0C84    84 C0                     TEST        AL,AL 
0C86    75 15                     JNE         L$81 
0C88    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0C8B    8B 05                     MOV         AX,word ptr [DI] 
0C8D    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0C90    BB B3 01                  MOV         BX,offset L$502 
0C93    B9 00 00                  MOV         CX,App_DATA2 
0C96    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0C99    84 C0                     TEST        AL,AL 
0C9B    74 09                     JE          L$82 
0C9D                          L$81:
0C9D    36 80 26 01 00 EF         AND         byte ptr SS:AppConfig far App::config+0x1,0xef 
0CA3    E9 FB 00                  JMP         L$89 
0CA6                          L$82:
0CA6    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0CA9    8B 05                     MOV         AX,word ptr [DI] 
0CAB    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0CAE    BB BB 01                  MOV         BX,offset L$503 
0CB1    B9 00 00                  MOV         CX,App_DATA2 
0CB4    9A 00 00 00 00            CALL        strstr_ 
0CB9    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0CBC    8B 0D                     MOV         CX,word ptr [DI] 
0CBE    8B 5D 02                  MOV         BX,word ptr 0x2[DI] 
0CC1    39 DA                     CMP         DX,BX 
0CC3    75 04                     JNE         L$83 
0CC5    39 C8                     CMP         AX,CX 
0CC7    74 1F                     JE          L$84 
0CC9                          L$83:
0CC9    89 C8                     MOV         AX,CX 
0CCB    89 DA                     MOV         DX,BX 
0CCD    BB C6 01                  MOV         BX,offset L$504 
0CD0    B9 00 00                  MOV         CX,App_DATA2 
0CD3    9A 00 00 00 00            CALL        strstr_ 
0CD8    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0CDB    8B 0D                     MOV         CX,word ptr [DI] 
0CDD    8B 5D 02                  MOV         BX,word ptr 0x2[DI] 
0CE0    39 DA                     CMP         DX,BX 
0CE2    75 2A                     JNE         L$85 
0CE4    39 C8                     CMP         AX,CX 
0CE6    75 26                     JNE         L$85 
0CE8                          L$84:
0CE8    8B 5E 74                  MOV         BX,word ptr 0x74[BP] 
0CEB    D1 E3                     SHL         BX,0x01 
0CED    D1 E3                     SHL         BX,0x01 
0CEF    8E 9E 8A 00               MOV         DS,word ptr 0x8a[BP] 
0CF3    03 9E 88 00               ADD         BX,word ptr 0x88[BP] 
0CF7    8B 07                     MOV         AX,word ptr [BX] 
0CF9    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
0CFC    05 0A 00                  ADD         AX,0x000a 
0CFF    E8 00 00                  CALL        long unsigned far ParseByteSize( char const far * ) 
0D02    36 A3 04 00               MOV         word ptr SS:AppConfig far App::config+0x4,AX 
0D06    36 89 16 06 00            MOV         word ptr SS:AppConfig far App::config+0x6,DX 
0D0B    E9 93 00                  JMP         L$89 
0D0E                          L$85:
0D0E    89 C8                     MOV         AX,CX 
0D10    89 DA                     MOV         DX,BX 
0D12    BB D1 01                  MOV         BX,offset L$505 
0D15    B9 00 00                  MOV         CX,App_DATA2 
0D18    9A 00 00 00 00            CALL        strstr_ 
0D1D    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0D20    8B 0D                     MOV         CX,word ptr [DI] 
0D22    8B 5D 02                  MOV         BX,word ptr 0x2[DI] 
0D25    39 DA                     CMP         DX,BX 
0D27    75 04                     JNE         L$86 
0D29    39 C8                     CMP         AX,CX 
0D2B    74 1F                     JE          L$87 
0D2D                          L$86:
0D2D    89 C8                     MOV         AX,CX 
0D2F    89 DA                     MOV         DX,BX 
0D31    BB DC 01                  MOV         BX,offset L$506 
0D34    B9 00 00                  MOV         CX,App_DATA2 
0D37    9A 00 00 00 00            CALL        strstr_ 
0D3C    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0D3F    8B 1D                     MOV         BX,word ptr [DI] 
0D41    8B 4D 02                  MOV         CX,word ptr 0x2[DI] 
0D44    39 CA                     CMP         DX,CX 
0D46    75 28                     JNE         L$88 
0D48    39 D8                     CMP         AX,BX 
0D4A    75 24                     JNE         L$88 
0D4C                          L$87:
0D4C    8B 5E 74                  MOV         BX,word ptr 0x74[BP] 
0D4F    D1 E3                     SHL         BX,0x01 
0D51    D1 E3                     SHL         BX,0x01 
0D53    8E 9E 8A 00               MOV         DS,word ptr 0x8a[BP] 
0D57    03 9E 88 00               ADD         BX,word ptr 0x88[BP] 
0D5B    8B 07                     MOV         AX,word ptr [BX] 
0D5D    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
0D60    05 0A 00                  ADD         AX,0x000a 
0D63    E8 00 00                  CALL        long unsigned far ParseByteSize( char const far * ) 
0D66    85 C0                     TEST        AX,AX 
0D68    74 37                     JE          L$89 
0D6A    36 A3 02 00               MOV         word ptr SS:AppConfig far App::config+0x2,AX 
0D6E    EB 31                     JMP         L$89 
0D70                          L$88:
0D70    89 D8                     MOV         AX,BX 
0D72    89 CA                     MOV         DX,CX 
0D74    BB E7 01                  MOV         BX,offset L$507 
0D77    B9 00 00                  MOV         CX,App_DATA2 
0D7A    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0D7D    84 C0                     TEST        AL,AL 
0D7F    74 20                     JE          L$89 
0D81    8B 5E 74                  MOV         BX,word ptr 0x74[BP] 
0D84    43                        INC         BX 
0D85    3B 5E 64                  CMP         BX,word ptr 0x64[BP] 
0D88    7D 17                     JGE         L$89 
0D8A    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0D8D    8B 45 04                  MOV         AX,word ptr 0x4[DI] 
0D90    8B 55 06                  MOV         DX,word ptr 0x6[DI] 
0D93    E8 00 00                  CALL        long unsigned far ParseByteSize( char const far * ) 
0D96    85 C0                     TEST        AX,AX 
0D98    74 07                     JE          L$89 
0D9A    36 A3 02 00               MOV         word ptr SS:AppConfig far App::config+0x2,AX 
0D9E    89 5E 74                  MOV         word ptr 0x74[BP],BX 
0DA1                          L$89:
0DA1    FF 46 74                  INC         word ptr 0x74[BP] 
0DA4                          L$90:
0DA4    8B 46 74                  MOV         AX,word ptr 0x74[BP] 
0DA7    3B 46 64                  CMP         AX,word ptr 0x64[BP] 
0DAA    7C 03                     JL          L$91 
0DAC    E9 86 FB                  JMP         L$59 
0DAF                          L$91:
0DAF    D1 E0                     SHL         AX,0x01 
0DB1    D1 E0                     SHL         AX,0x01 
0DB3    8B 96 8A 00               MOV         DX,word ptr 0x8a[BP] 
0DB7    89 56 72                  MOV         word ptr 0x72[BP],DX 
0DBA    8B BE 88 00               MOV         DI,word ptr 0x88[BP] 
0DBE    01 C7                     ADD         DI,AX 
0DC0    8E DA                     MOV         DS,DX 
0DC2    8B 05                     MOV         AX,word ptr [DI] 
0DC4    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0DC7    BB 04 01                  MOV         BX,offset L$482 
0DCA    B9 00 00                  MOV         CX,App_DATA2 
0DCD    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0DD0    84 C0                     TEST        AL,AL 
0DD2    75 2D                     JNE         L$92 
0DD4    8E 5E 72                  MOV         DS,word ptr 0x72[BP] 
0DD7    8B 05                     MOV         AX,word ptr [DI] 
0DD9    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0DDC    BB 0D 01                  MOV         BX,offset L$483 
0DDF    B9 00 00                  MOV         CX,App_DATA2 
0DE2    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0DE5    84 C0                     TEST        AL,AL 
0DE7    75 18                     JNE         L$92 
0DE9    8E 5E 72                  MOV         DS,word ptr 0x72[BP] 
0DEC    8B 05                     MOV         AX,word ptr [DI] 
0DEE    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0DF1    BB 15 01                  MOV         BX,offset L$484 
0DF4    B9 00 00                  MOV         CX,App_DATA2 
0DF7    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0DFA    84 C0                     TEST        AL,AL 
0DFC    75 03                     JNE         L$92 
0DFE    E9 8B FC                  JMP         L$63 
0E01                          L$92:
0E01    36 80 0E 01 00 04         OR          byte ptr SS:AppConfig far App::config+0x1,0x04 
0E07    EB 98                     JMP         L$89 
0E09                          L$93:
0E09    81 FA 00 40               CMP         DX,0x4000 
0E0D    76 03                     JBE         L$94 
0E0F    B8 00 40                  MOV         AX,0x4000 
0E12                          L$94:
0E12    36 A3 0E 00               MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0xe,AX 
0E16    50                        PUSH        AX 
0E17    B8 00 00                  MOV         AX,App_DATA2 
0E1A    50                        PUSH        AX 
0E1B    B8 C1 02                  MOV         AX,offset L$510 
0E1E    50                        PUSH        AX 
0E1F    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0E24    83 C4 06                  ADD         SP,0x0006 
0E27    B8 00 00                  MOV         AX,App_DATA2 
0E2A    50                        PUSH        AX 
0E2B    B8 DA 02                  MOV         AX,offset L$511 
0E2E    50                        PUSH        AX 
0E2F    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0E34    83 C4 04                  ADD         SP,0x0004 
0E37    B8 00 00                  MOV         AX,offset MemBlockAllocator far MemoryManager::pageBlockAllocator 
0E3A    8C D2                     MOV         DX,SS 
0E3C    9A 00 00 00 00            CALL        void far MemBlockAllocator::Init() 
0E41    B8 00 00                  MOV         AX,App_DATA2 
0E44    50                        PUSH        AX 
0E45    B8 F3 02                  MOV         AX,offset L$512 
0E48    50                        PUSH        AX 
0E49    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0E4E    83 C4 04                  ADD         SP,0x0004 
0E51    36 A0 00 00               MOV         AL,byte ptr SS:AppConfig far App::config 
0E55    24 01                     AND         AL,0x01 
0E57    74 25                     JE          L$95 
0E59    B8 00 00                  MOV         AX,App_DATA2 
0E5C    50                        PUSH        AX 
0E5D    B8 0B 03                  MOV         AX,offset L$513 
0E60    50                        PUSH        AX 
0E61    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0E66    83 C4 04                  ADD         SP,0x0004 
0E69    9A 00 00 00 00            CALL        void far ImageDecoder::Allocate() 
0E6E    B8 00 00                  MOV         AX,App_DATA2 
0E71    50                        PUSH        AX 
0E72    B8 2D 03                  MOV         AX,offset L$514 
0E75    50                        PUSH        AX 
0E76    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0E7B    83 C4 04                  ADD         SP,0x0004 
0E7E                          L$95:
0E7E    B8 00 00                  MOV         AX,App_DATA2 
0E81    50                        PUSH        AX 
0E82    B8 4E 03                  MOV         AX,offset L$515 
0E85    50                        PUSH        AX 
0E86    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0E8B    83 C4 04                  ADD         SP,0x0004 
0E8E    9A 00 00 00 00            CALL        StylePool far & far StylePool::Get() 
0E93    9A 00 00 00 00            CALL        void far StylePool::Init() 
0E98    B8 00 00                  MOV         AX,App_DATA2 
0E9B    50                        PUSH        AX 
0E9C    B8 69 03                  MOV         AX,offset L$516 
0E9F    50                        PUSH        AX 
0EA0    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0EA5    83 C4 04                  ADD         SP,0x0004 
0EA8    B8 00 00                  MOV         AX,App_DATA2 
0EAB    50                        PUSH        AX 
0EAC    B8 83 03                  MOV         AX,offset L$517 
0EAF    50                        PUSH        AX 
0EB0    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0EB5    83 C4 04                  ADD         SP,0x0004 
0EB8    8D BC 22 1D               LEA         DI,0x1d22[SI] 
0EBC    89 F8                     MOV         AX,DI 
0EBE    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
0EC1    9A 00 00 00 00            CALL        void far AppInterface::Init() 
0EC6    B8 00 00                  MOV         AX,App_DATA2 
0EC9    50                        PUSH        AX 
0ECA    B8 96 03                  MOV         AX,offset L$518 
0ECD    50                        PUSH        AX 
0ECE    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0ED3    83 C4 04                  ADD         SP,0x0004 
0ED6    B8 00 00                  MOV         AX,App_DATA2 
0ED9    50                        PUSH        AX 
0EDA    B8 A8 03                  MOV         AX,offset L$519 
0EDD    50                        PUSH        AX 
0EDE    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0EE3    83 C4 04                  ADD         SP,0x0004 
0EE6    89 F0                     MOV         AX,SI 
0EE8    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
0EEB    9A 00 00 00 00            CALL        void far Page::Reset() 
0EF0    B8 00 00                  MOV         AX,App_DATA2 
0EF3    50                        PUSH        AX 
0EF4    B8 BE 03                  MOV         AX,offset L$520 
0EF7    50                        PUSH        AX 
0EF8    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0EFD    83 C4 04                  ADD         SP,0x0004 
0F00    B8 00 00                  MOV         AX,App_DATA2 
0F03    50                        PUSH        AX 
0F04    B8 D3 03                  MOV         AX,offset L$521 
0F07    50                        PUSH        AX 
0F08    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0F0D    83 C4 04                  ADD         SP,0x0004 
0F10    8D 84 E0 02               LEA         AX,0x2e0[SI] 
0F14    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
0F17    9A 00 00 00 00            CALL        void far PageRenderer::Init() 
0F1C    B8 00 00                  MOV         AX,App_DATA2 
0F1F    50                        PUSH        AX 
0F20    B8 F1 03                  MOV         AX,offset L$522 
0F23    50                        PUSH        AX 
0F24    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0F29    83 C4 04                  ADD         SP,0x0004 
0F2C    83 7E 6E 00               CMP         word ptr 0x6e[BP],0x0000 
0F30    75 06                     JNE         L$96 
0F32    83 7E 52 00               CMP         word ptr 0x52[BP],0x0000 
0F36    74 2E                     JE          L$97 
0F38                          L$96:
0F38    B8 00 00                  MOV         AX,App_DATA2 
0F3B    50                        PUSH        AX 
0F3C    B8 0E 04                  MOV         AX,offset L$523 
0F3F    50                        PUSH        AX 
0F40    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0F45    83 C4 04                  ADD         SP,0x0004 
0F48    31 C0                     XOR         AX,AX 
0F4A    50                        PUSH        AX 
0F4B    50                        PUSH        AX 
0F4C    FF 76 6E                  PUSH        word ptr 0x6e[BP] 
0F4F    FF 76 52                  PUSH        word ptr 0x52[BP] 
0F52    31 DB                     XOR         BX,BX 
0F54    89 F0                     MOV         AX,SI 
0F56    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
0F59    0E                        PUSH        CS 
0F5A    E8 00 00                  CALL        void far App::OpenURL( HTTPRequest::RequestType, char const far *, HTTPOptions far * ) 
0F5D    B8 00 00                  MOV         AX,App_DATA2 
0F60    50                        PUSH        AX 
0F61    B8 2A 04                  MOV         AX,offset L$524 
0F64    EB 2B                     JMP         L$98 
0F66                          L$97:
0F66    B8 00 00                  MOV         AX,App_DATA2 
0F69    50                        PUSH        AX 
0F6A    B8 45 04                  MOV         AX,offset L$525 
0F6D    50                        PUSH        AX 
0F6E    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0F73    83 C4 04                  ADD         SP,0x0004 
0F76    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
0F79    8B 9C 22 1D               MOV         BX,word ptr 0x1d22[SI] 
0F7D    8B 8C 24 1D               MOV         CX,word ptr 0x1d24[SI] 
0F81    89 F8                     MOV         AX,DI 
0F83    8C DA                     MOV         DX,DS 
0F85    9A 00 00 00 00            CALL        bool far AppInterface::FocusNode( Node far * ) 
0F8A    B8 00 00                  MOV         AX,App_DATA2 
0F8D    50                        PUSH        AX 
0F8E    B8 66 04                  MOV         AX,offset L$526 
0F91                          L$98:
0F91    50                        PUSH        AX 
0F92    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0F97    83 C4 04                  ADD         SP,0x0004 
0F9A    C6 46 7A 01               MOV         byte ptr 0x7a[BP],0x01 
0F9E    B8 00 00                  MOV         AX,App_DATA2 
0FA1    50                        PUSH        AX 
0FA2    B8 86 04                  MOV         AX,offset L$527 
0FA5    50                        PUSH        AX 
0FA6    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0FAB    83 C4 04                  ADD         SP,0x0004 
0FAE                          L$99:
0FAE    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
0FB1    80 BC 1C 24 00            CMP         byte ptr 0x241c[SI],0x00 
0FB6    75 03                     JNE         L$100 
0FB8    E9 5B 0C                  JMP         L$214 
0FBB                          L$100:
0FBB    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
0FBF    74 10                     JE          L$101 
0FC1    B8 00 00                  MOV         AX,App_DATA2 
0FC4    50                        PUSH        AX 
0FC5    B8 9F 04                  MOV         AX,offset L$528 
0FC8    50                        PUSH        AX 
0FC9    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0FCE    83 C4 04                  ADD         SP,0x0004 
0FD1                          L$101:
0FD1    9A 00 00 00 00            CALL        void far Platform::Update() 
0FD6    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
0FDA    74 20                     JE          L$102 
0FDC    B8 00 00                  MOV         AX,App_DATA2 
0FDF    50                        PUSH        AX 
0FE0    B8 C5 04                  MOV         AX,offset L$529 
0FE3    50                        PUSH        AX 
0FE4    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0FE9    83 C4 04                  ADD         SP,0x0004 
0FEC    B8 00 00                  MOV         AX,App_DATA2 
0FEF    50                        PUSH        AX 
0FF0    B8 EA 04                  MOV         AX,offset L$530 
0FF3    50                        PUSH        AX 
0FF4    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0FF9    83 C4 04                  ADD         SP,0x0004 
0FFC                          L$102:
0FFC    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
1001    C4 3F                     LES         DI,dword ptr [BX] 
1003    89 D8                     MOV         AX,BX 
1005    8C DA                     MOV         DX,DS 
1007    26 FF 5D 28               CALL        dword ptr ES:0x28[DI] 
100B    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
100F    74 10                     JE          L$103 
1011    B8 00 00                  MOV         AX,App_DATA2 
1014    50                        PUSH        AX 
1015    B8 0E 05                  MOV         AX,offset L$531 
1018    50                        PUSH        AX 
1019    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
101E    83 C4 04                  ADD         SP,0x0004 
1021                          L$103:
1021    31 C0                     XOR         AX,AX 
1023    50                        PUSH        AX 
1024    8D BC E4 1F               LEA         DI,0x1fe4[SI] 
1028    FF 76 78                  PUSH        word ptr 0x78[BP] 
102B    57                        PUSH        DI 
102C    BB 31 05                  MOV         BX,offset L$532 
102F    B9 00 00                  MOV         CX,App_DATA2 
1032    89 F0                     MOV         AX,SI 
1034    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
1037    0E                        PUSH        CS 
1038    E8 00 00                  CALL        void far App::LogLoadTaskNetStats( char const far *, LoadTask far &, bool ) 
103B    31 C0                     XOR         AX,AX 
103D    50                        PUSH        AX 
103E    8D 84 FC 21               LEA         AX,0x21fc[SI] 
1042    FF 76 78                  PUSH        word ptr 0x78[BP] 
1045    50                        PUSH        AX 
1046    BB 36 05                  MOV         BX,offset L$533 
1049    B9 00 00                  MOV         CX,App_DATA2 
104C    89 F0                     MOV         AX,SI 
104E    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
1051    0E                        PUSH        CS 
1052    E8 00 00                  CALL        void far App::LogLoadTaskNetStats( char const far *, LoadTask far &, bool ) 
1055    89 F8                     MOV         AX,DI 
1057    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
105A    0E                        PUSH        CS 
105B    E8 00 00                  CALL        bool far LoadTask::HasContent() 
105E    84 C0                     TEST        AL,AL 
1060    74 04                     JE          L$104 
1062    B2 01                     MOV         DL,0x01 
1064    EB 02                     JMP         L$105 
1066                          L$104:
1066    30 D2                     XOR         DL,DL 
1068                          L$105:
1068    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
106C    74 4C                     JE          L$111 
106E    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
1071    8B 9C EE 21               MOV         BX,word ptr 0x21ee[SI] 
1075    8B 84 F0 21               MOV         AX,word ptr 0x21f0[SI] 
1079    85 C0                     TEST        AX,AX 
107B    75 04                     JNE         L$106 
107D    85 DB                     TEST        BX,BX 
107F    74 05                     JE          L$107 
1081                          L$106:
1081    B8 01 00                  MOV         AX,0x0001 
1084    EB 02                     JMP         L$108 
1086                          L$107:
1086    31 C0                     XOR         AX,AX 
1088                          L$108:
1088    50                        PUSH        AX 
1089    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
108C    8D 9C F0 12               LEA         BX,0x12f0[SI] 
1090    80 7F 04 05               CMP         byte ptr 0x4[BX],0x05 
1094    75 04                     JNE         L$109 
1096    B0 01                     MOV         AL,0x01 
1098    EB 02                     JMP         L$110 
109A                          L$109:
109A    30 C0                     XOR         AL,AL 
109C                          L$110:
109C    30 E4                     XOR         AH,AH 
109E    50                        PUSH        AX 
109F    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
10A2    8A 84 14 24               MOV         AL,byte ptr 0x2414[SI] 
10A6    50                        PUSH        AX 
10A7    88 D0                     MOV         AL,DL 
10A9    50                        PUSH        AX 
10AA    B8 00 00                  MOV         AX,App_DATA2 
10AD    50                        PUSH        AX 
10AE    B8 3E 05                  MOV         AX,offset L$534 
10B1    50                        PUSH        AX 
10B2    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
10B7    83 C4 0C                  ADD         SP,0x000c 
10BA                          L$111:
10BA    84 D2                     TEST        DL,DL 
10BC    74 62                     JE          L$115 
10BE    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
10C2    74 10                     JE          L$112 
10C4    B8 00 00                  MOV         AX,App_DATA2 
10C7    50                        PUSH        AX 
10C8    B8 90 05                  MOV         AX,offset L$535 
10CB    50                        PUSH        AX 
10CC    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
10D1    83 C4 04                  ADD         SP,0x0004 
10D4                          L$112:
10D4    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
10D7    80 BC 14 24 00            CMP         byte ptr 0x2414[SI],0x00 
10DC    74 45                     JE          L$116 
10DE    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
10E2    74 10                     JE          L$113 
10E4    B8 00 00                  MOV         AX,App_DATA2 
10E7    50                        PUSH        AX 
10E8    B8 B8 05                  MOV         AX,offset L$536 
10EB    50                        PUSH        AX 
10EC    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
10F1    83 C4 04                  ADD         SP,0x0004 
10F4                          L$113:
10F4    8D BC 22 1D               LEA         DI,0x1d22[SI] 
10F8    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
10FB    8B 84 EE 21               MOV         AX,word ptr 0x21ee[SI] 
10FF    8B 94 F0 21               MOV         DX,word ptr 0x21f0[SI] 
1103    85 D2                     TEST        DX,DX 
1105    75 04                     JNE         L$114 
1107    85 C0                     TEST        AX,AX 
1109    74 1B                     JE          L$117 
110B                          L$114:
110B    31 C0                     XOR         AX,AX 
110D    50                        PUSH        AX 
110E    BB E2 05                  MOV         BX,offset L$537 
1111    B9 00 00                  MOV         CX,App_DATA2 
1114    89 F8                     MOV         AX,DI 
1116    8C DA                     MOV         DX,DS 
1118    9A 00 00 00 00            CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
111D    E9 E9 00                  JMP         L$123 
1120                          L$115:
1120    E9 65 04                  JMP         L$157 
1123                          L$116:
1123    E9 01 01                  JMP         L$124 
1126                          L$117:
1126    80 BC 15 24 00            CMP         byte ptr 0x2415[SI],0x00 
112B    74 3B                     JE          L$121 
112D    80 BC E4 21 01            CMP         byte ptr 0x21e4[SI],0x01 
1132    75 1A                     JNE         L$119 
1134    8B 84 E6 21               MOV         AX,word ptr 0x21e6[SI] 
1138    8B 94 E8 21               MOV         DX,word ptr 0x21e8[SI] 
113C    85 D2                     TEST        DX,DX 
113E    75 04                     JNE         L$118 
1140    85 C0                     TEST        AX,AX 
1142    74 0A                     JE          L$119 
1144                          L$118:
1144    89 F0                     MOV         AX,SI 
1146    8C DA                     MOV         DX,DS 
1148    0E                        PUSH        CS 
1149    E8 00 00                  CALL        void far App::ShowRequestedDownloadDialogPage() 
114C    EB 0F                     JMP         L$120 
114E                          L$119:
114E    BB F9 05                  MOV         BX,offset L$538 
1151    B9 00 00                  MOV         CX,App_DATA2 
1154    89 F0                     MOV         AX,SI 
1156    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
1159    0E                        PUSH        CS 
115A    E8 00 00                  CALL        void far App::ShowErrorPage( char const far * ) 
115D                          L$120:
115D    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
1160    C6 84 15 24 00            MOV         byte ptr 0x2415[SI],0x00 
1165    E9 A1 00                  JMP         L$123 
1168                          L$121:
1168    89 F0                     MOV         AX,SI 
116A    8C DA                     MOV         DX,DS 
116C    0E                        PUSH        CS 
116D    E8 00 00                  CALL        void far App::ResetPage() 
1170    8D 84 E4 1F               LEA         AX,0x1fe4[SI] 
1174    89 46 4C                  MOV         word ptr 0x4c[BP],AX 
1177    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
117A    0E                        PUSH        CS 
117B    E8 00 00                  CALL        char const far * far LoadTask::GetURL() 
117E    8D 5C 42                  LEA         BX,0x42[SI] 
1181    89 5E 4A                  MOV         word ptr 0x4a[BP],BX 
1184    89 C3                     MOV         BX,AX 
1186    89 D1                     MOV         CX,DX 
1188    8B 46 4A                  MOV         AX,word ptr 0x4a[BP] 
118B    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
118E    9A 00 00 00 00            CALL        strcpy_ 
1193    8B 5E 4A                  MOV         BX,word ptr 0x4a[BP] 
1196    8B 4E 78                  MOV         CX,word ptr 0x78[BP] 
1199    89 F8                     MOV         AX,DI 
119B    89 CA                     MOV         DX,CX 
119D    9A 00 00 00 00            CALL        void far AppInterface::UpdateAddressBar( URL const far & ) 
11A2    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
11A5    8B 94 5A 02               MOV         DX,word ptr 0x25a[SI] 
11A9    8B 84 5C 02               MOV         AX,word ptr 0x25c[SI] 
11AD    89 94 18 24               MOV         word ptr 0x2418[SI],DX 
11B1    89 84 1A 24               MOV         word ptr 0x241a[SI],AX 
11B5    31 C0                     XOR         AX,AX 
11B7    50                        PUSH        AX 
11B8    BB 24 06                  MOV         BX,offset L$539 
11BB    B9 00 00                  MOV         CX,App_DATA2 
11BE    89 F8                     MOV         AX,DI 
11C0    8C DA                     MOV         DX,DS 
11C2    9A 00 00 00 00            CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
11C7    8B 46 4C                  MOV         AX,word ptr 0x4c[BP] 
11CA    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
11CD    0E                        PUSH        CS 
11CE    E8 00 00                  CALL        char const far * far LoadTask::GetContentType() 
11D1    8D BC F0 12               LEA         DI,0x12f0[SI] 
11D5    89 C3                     MOV         BX,AX 
11D7    89 D1                     MOV         CX,DX 
11D9    89 F8                     MOV         AX,DI 
11DB    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
11DE    9A 00 00 00 00            CALL        bool far HTMLParser::SetContentType( char const far * ) 
11E3    84 C0                     TEST        AL,AL 
11E5    75 22                     JNE         L$123 
11E7    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
11EA    80 BC E4 21 01            CMP         byte ptr 0x21e4[SI],0x01 
11EF    75 0A                     JNE         L$122 
11F1    89 F0                     MOV         AX,SI 
11F3    8C DA                     MOV         DX,DS 
11F5    0E                        PUSH        CS 
11F6    E8 00 00                  CALL        void far App::ShowDownloadDialogPage() 
11F9    EB 0E                     JMP         L$123 
11FB                          L$122:
11FB    BB 3C 06                  MOV         BX,offset L$540 
11FE    B9 00 00                  MOV         CX,App_DATA2 
1201    89 F0                     MOV         AX,SI 
1203    8C DA                     MOV         DX,DS 
1205    0E                        PUSH        CS 
1206    E8 00 00                  CALL        void far App::ShowErrorPage( char const far * ) 
1209                          L$123:
1209    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
120C    C6 84 14 24 00            MOV         byte ptr 0x2414[SI],0x00 
1211    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
1215    74 10                     JE          L$124 
1217    B8 00 00                  MOV         AX,App_DATA2 
121A    50                        PUSH        AX 
121B    B8 54 06                  MOV         AX,offset L$541 
121E    50                        PUSH        AX 
121F    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
1224    83 C4 04                  ADD         SP,0x0004 
1227                          L$124:
1227    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
122B    74 10                     JE          L$125 
122D    B8 00 00                  MOV         AX,App_DATA2 
1230    50                        PUSH        AX 
1231    B8 7D 06                  MOV         AX,offset L$542 
1234    50                        PUSH        AX 
1235    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
123A    83 C4 04                  ADD         SP,0x0004 
123D                          L$125:
123D    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
1241    D0 E8                     SHR         AL,0x01 
1243    24 01                     AND         AL,0x01 
1245    74 1F                     JE          L$126 
1247    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
124A    8B 84 EE 21               MOV         AX,word ptr 0x21ee[SI] 
124E    8B 94 F0 21               MOV         DX,word ptr 0x21f0[SI] 
1252    85 D2                     TEST        DX,DX 
1254    75 10                     JNE         L$126 
1256    85 C0                     TEST        AX,AX 
1258    75 0C                     JNE         L$126 
125A    8A 84 E4 21               MOV         AL,byte ptr 0x21e4[SI] 
125E    3C 01                     CMP         AL,0x01 
1260    75 04                     JNE         L$126 
1262    88 C3                     MOV         BL,AL 
1264    EB 02                     JMP         L$127 
1266                          L$126:
1266    30 DB                     XOR         BL,BL 
1268                          L$127:
1268    9A 00 00 00 00            CALL        clock_ 
126D    05 C8 00                  ADD         AX,0x00c8 
1270    89 46 54                  MOV         word ptr 0x54[BP],AX 
1273    83 D2 00                  ADC         DX,0x0000 
1276    89 56 62                  MOV         word ptr 0x62[BP],DX 
1279    31 C0                     XOR         AX,AX 
127B    89 46 6A                  MOV         word ptr 0x6a[BP],AX 
127E    89 46 6C                  MOV         word ptr 0x6c[BP],AX 
1281    89 46 70                  MOV         word ptr 0x70[BP],AX 
1284    84 DB                     TEST        BL,BL 
1286    74 03                     JE          L$128 
1288    E8 00 00                  CALL        void far PumpNetwork() 
128B                          L$128:
128B    B8 00 02                  MOV         AX,0x0200 
128E    50                        PUSH        AX 
128F    8D 84 BA 26               LEA         AX,0x26ba[SI] 
1293    89 46 4E                  MOV         word ptr 0x4e[BP],AX 
1296    8D BC E4 1F               LEA         DI,0x1fe4[SI] 
129A    89 C3                     MOV         BX,AX 
129C    8B 4E 78                  MOV         CX,word ptr 0x78[BP] 
129F    89 F8                     MOV         AX,DI 
12A1    89 CA                     MOV         DX,CX 
12A3    0E                        PUSH        CS 
12A4    E8 00 00                  CALL        int unsigned far LoadTask::GetContent( char far *, int unsigned ) 
12A7    89 46 68                  MOV         word ptr 0x68[BP],AX 
12AA    85 C0                     TEST        AX,AX 
12AC    75 03                     JNE         L$129 
12AE    E9 BB 01                  JMP         L$142 
12B1                          L$129:
12B1    01 46 6A                  ADD         word ptr 0x6a[BP],AX 
12B4    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
12B7    8B 94 EE 21               MOV         DX,word ptr 0x21ee[SI] 
12BB    8B 9C F0 21               MOV         BX,word ptr 0x21f0[SI] 
12BF    85 DB                     TEST        BX,BX 
12C1    75 07                     JNE         L$130 
12C3    85 D2                     TEST        DX,DX 
12C5    75 03                     JNE         L$130 
12C7    E9 CD 00                  JMP         L$133 
12CA                          L$130:
12CA    8B 84 28 26               MOV         AX,word ptr 0x2628[SI] 
12CE    0B 84 26 26               OR          AX,word ptr 0x2626[SI] 
12D2    75 5D                     JNE         L$131 
12D4    9A 00 00 00 00            CALL        clock_ 
12D9    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
12DC    89 84 26 26               MOV         word ptr 0x2626[SI],AX 
12E0    89 94 28 26               MOV         word ptr 0x2628[SI],DX 
12E4    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
12E8    D0 E8                     SHR         AL,0x01 
12EA    D0 E8                     SHR         AL,0x01 
12EC    24 01                     AND         AL,0x01 
12EE    74 41                     JE          L$131 
12F0    8B 84 26 26               MOV         AX,word ptr 0x2626[SI] 
12F4    89 46 50                  MOV         word ptr 0x50[BP],AX 
12F7    89 D7                     MOV         DI,DX 
12F9    8B 84 22 26               MOV         AX,word ptr 0x2622[SI] 
12FD    29 46 50                  SUB         word ptr 0x50[BP],AX 
1300    1B BC 24 26               SBB         DI,word ptr 0x2624[SI] 
1304    8B 46 50                  MOV         AX,word ptr 0x50[BP] 
1307    89 FA                     MOV         DX,DI 
1309    BB E8 03                  MOV         BX,0x03e8 
130C    31 C9                     XOR         CX,CX 
130E    9A 00 00 00 00            CALL        __I4M 
1313    BB E8 03                  MOV         BX,0x03e8 
1316    31 C9                     XOR         CX,CX 
1318    9A 00 00 00 00            CALL        __I4D 
131D    52                        PUSH        DX 
131E    50                        PUSH        AX 
131F    57                        PUSH        DI 
1320    FF 76 50                  PUSH        word ptr 0x50[BP] 
1323    B8 00 00                  MOV         AX,App_DATA2 
1326    50                        PUSH        AX 
1327    B8 A2 06                  MOV         AX,offset L$543 
132A    50                        PUSH        AX 
132B    E8 00 00                  CALL        void far NetworkStatsLog( char const far *, ... ) 
132E    83 C4 0C                  ADD         SP,0x000c 
1331                          L$131:
1331    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
1334    FF B4 F0 21               PUSH        word ptr 0x21f0[SI] 
1338    FF B4 EE 21               PUSH        word ptr 0x21ee[SI] 
133C    8D 84 BA 26               LEA         AX,0x26ba[SI] 
1340    8B 4E 68                  MOV         CX,word ptr 0x68[BP] 
1343    BB 01 00                  MOV         BX,0x0001 
1346    8C DA                     MOV         DX,DS 
1348    9A 00 00 00 00            CALL        fwrite_ 
134D    31 C0                     XOR         AX,AX 
134F    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
1352    83 84 36 26 01            ADD         word ptr 0x2636[SI],0x0001 
1357    11 84 38 26               ADC         word ptr 0x2638[SI],AX 
135B    8B 56 68                  MOV         DX,word ptr 0x68[BP] 
135E    01 56 6C                  ADD         word ptr 0x6c[BP],DX 
1361    11 46 70                  ADC         word ptr 0x70[BP],AX 
1364    36 A1 06 00               MOV         AX,word ptr SS:AppConfig far App::config+0x6 
1368    36 0B 06 04 00            OR          AX,word ptr SS:AppConfig far App::config+0x4 
136D    74 5E                     JE          L$136 
136F    8B 46 70                  MOV         AX,word ptr 0x70[BP] 
1372    36 3B 06 06 00            CMP         AX,word ptr SS:AppConfig far App::config+0x6 
1377    77 0C                     JA          L$132 
1379    75 52                     JNE         L$136 
137B    8B 46 6C                  MOV         AX,word ptr 0x6c[BP] 
137E    36 3B 06 04 00            CMP         AX,word ptr SS:AppConfig far App::config+0x4 
1383    72 48                     JB          L$136 
1385                          L$132:
1385    89 F0                     MOV         AX,SI 
1387    8C DA                     MOV         DX,DS 
1389    0E                        PUSH        CS 
138A    E8 00 00                  CALL        void far App::PumpBulkTransfer() 
138D    31 C0                     XOR         AX,AX 
138F    89 46 6C                  MOV         word ptr 0x6c[BP],AX 
1392    89 46 70                  MOV         word ptr 0x70[BP],AX 
1395    EB 36                     JMP         L$136 
1397                          L$133:
1397    8B 9C EA 21               MOV         BX,word ptr 0x21ea[SI] 
139B    8B 94 EC 21               MOV         DX,word ptr 0x21ec[SI] 
139F    85 D2                     TEST        DX,DX 
13A1    75 04                     JNE         L$134 
13A3    85 DB                     TEST        BX,BX 
13A5    74 11                     JE          L$135 
13A7                          L$134:
13A7    52                        PUSH        DX 
13A8    53                        PUSH        BX 
13A9    89 C1                     MOV         CX,AX 
13AB    BB 01 00                  MOV         BX,0x0001 
13AE    8B 46 4E                  MOV         AX,word ptr 0x4e[BP] 
13B1    8C DA                     MOV         DX,DS 
13B3    9A 00 00 00 00            CALL        fwrite_ 
13B8                          L$135:
13B8    FF 76 68                  PUSH        word ptr 0x68[BP] 
13BB    8D 9C BA 26               LEA         BX,0x26ba[SI] 
13BF    8D 84 F0 12               LEA         AX,0x12f0[SI] 
13C3    8B 4E 78                  MOV         CX,word ptr 0x78[BP] 
13C6    89 CA                     MOV         DX,CX 
13C8    9A 00 00 00 00            CALL        void far HTMLParser::Parse( char far *, int unsigned ) 
13CD                          L$136:
13CD    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
13D0    8B 94 EE 21               MOV         DX,word ptr 0x21ee[SI] 
13D4    8B 84 F0 21               MOV         AX,word ptr 0x21f0[SI] 
13D8    85 C0                     TEST        AX,AX 
13DA    75 07                     JNE         L$137 
13DC    85 D2                     TEST        DX,DX 
13DE    75 03                     JNE         L$137 
13E0    E8 00 00                  CALL        void far PumpNetwork() 
13E3                          L$137:
13E3    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
13E8    C4 3F                     LES         DI,dword ptr [BX] 
13EA    89 D8                     MOV         AX,BX 
13EC    8C DA                     MOV         DX,DS 
13EE    26 FF 5D 28               CALL        dword ptr ES:0x28[DI] 
13F2    9A 00 00 00 00            CALL        clock_ 
13F7    3B 56 62                  CMP         DX,word ptr 0x62[BP] 
13FA    72 07                     JB          L$138 
13FC    75 1B                     JNE         L$139 
13FE    3B 46 54                  CMP         AX,word ptr 0x54[BP] 
1401    73 16                     JAE         L$139 
1403                          L$138:
1403    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
1408    C4 3F                     LES         DI,dword ptr [BX] 
140A    89 D8                     MOV         AX,BX 
140C    8C DA                     MOV         DX,DS 
140E    26 FF 5D 30               CALL        dword ptr ES:0x30[DI] 
1412    84 C0                     TEST        AL,AL 
1414    75 03                     JNE         L$139 
1416    E9 72 FE                  JMP         L$128 
1419                          L$139:
1419    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
141D    74 13                     JE          L$140 
141F    FF 76 6A                  PUSH        word ptr 0x6a[BP] 
1422    B8 00 00                  MOV         AX,App_DATA2 
1425    50                        PUSH        AX 
1426    B8 C7 06                  MOV         AX,offset L$545 
1429    50                        PUSH        AX 
142A    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
142F    83 C4 06                  ADD         SP,0x0006 
1432                          L$140:
1432    83 7E 6A 00               CMP         word ptr 0x6a[BP],0x0000 
1436    74 5E                     JE          L$144 
1438    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
143B    80 BC E4 21 01            CMP         byte ptr 0x21e4[SI],0x01 
1440    75 54                     JNE         L$144 
1442    8B 94 EE 21               MOV         DX,word ptr 0x21ee[SI] 
1446    8B 84 F0 21               MOV         AX,word ptr 0x21f0[SI] 
144A    85 C0                     TEST        AX,AX 
144C    75 04                     JNE         L$141 
144E    85 D2                     TEST        DX,DX 
1450    74 6C                     JE          L$146 
1452                          L$141:
1452    8D 84 E4 1F               LEA         AX,0x1fe4[SI] 
1456    8C DA                     MOV         DX,DS 
1458    0E                        PUSH        CS 
1459    E8 00 00                  CALL        bool far LoadTask::IsDownloadComplete() 
145C    84 C0                     TEST        AL,AL 
145E    74 5E                     JE          L$146 
1460    89 F0                     MOV         AX,SI 
1462    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
1465    0E                        PUSH        CS 
1466    E8 00 00                  CALL        void far App::FinishFileDownload() 
1469    E9 FC 00                  JMP         L$154 
146C                          L$142:
146C    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
146F    8B 94 EE 21               MOV         DX,word ptr 0x21ee[SI] 
1473    8B 84 F0 21               MOV         AX,word ptr 0x21f0[SI] 
1477    85 C0                     TEST        AX,AX 
1479    75 04                     JNE         L$143 
147B    85 D2                     TEST        DX,DX 
147D    74 1A                     JE          L$145 
147F                          L$143:
147F    89 F8                     MOV         AX,DI 
1481    8C DA                     MOV         DX,DS 
1483    0E                        PUSH        CS 
1484    E8 00 00                  CALL        bool far LoadTask::IsDownloadComplete() 
1487    84 C0                     TEST        AL,AL 
1489    74 0E                     JE          L$145 
148B    89 F0                     MOV         AX,SI 
148D    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
1490    0E                        PUSH        CS 
1491    E8 00 00                  CALL        void far App::FinishFileDownload() 
1494    EB 83                     JMP         L$139 
1496                          L$144:
1496    E9 7E 02                  JMP         L$177 
1499                          L$145:
1499    31 C0                     XOR         AX,AX 
149B    50                        PUSH        AX 
149C    8D 84 B2 26               LEA         AX,0x26b2[SI] 
14A0    FF 76 78                  PUSH        word ptr 0x78[BP] 
14A3    50                        PUSH        AX 
14A4    8D 84 E4 1F               LEA         AX,0x1fe4[SI] 
14A8    FF 76 78                  PUSH        word ptr 0x78[BP] 
14AB    50                        PUSH        AX 
14AC    BB C2 06                  MOV         BX,offset L$544 
14AF    B9 00 00                  MOV         CX,App_DATA2 
14B2    89 F0                     MOV         AX,SI 
14B4    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
14B7    0E                        PUSH        CS 
14B8    E8 00 00                  CALL        void far App::HandleEmptyRead( char const far *, LoadTask far &, long unsigned far &, bool ) 
14BB    E9 5B FF                  JMP         L$139 
14BE                          L$146:
14BE    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
14C1    8B 94 EE 21               MOV         DX,word ptr 0x21ee[SI] 
14C5    8B 84 F0 21               MOV         AX,word ptr 0x21f0[SI] 
14C9    85 C0                     TEST        AX,AX 
14CB    75 21                     JNE         L$147 
14CD    85 D2                     TEST        DX,DX 
14CF    75 1D                     JNE         L$147 
14D1    8D 84 E4 1F               LEA         AX,0x1fe4[SI] 
14D5    8C DA                     MOV         DX,DS 
14D7    0E                        PUSH        CS 
14D8    E8 00 00                  CALL        bool far LoadTask::IsDownloadComplete() 
14DB    84 C0                     TEST        AL,AL 
14DD    74 0F                     JE          L$147 
14DF    31 C0                     XOR         AX,AX 
14E1    50                        PUSH        AX 
14E2    8D 84 22 1D               LEA         AX,0x1d22[SI] 
14E6    BB F4 06                  MOV         BX,offset L$546 
14E9    B9 00 00                  MOV         CX,App_DATA2 
14EC    EB 72                     JMP         L$153 
14EE                          L$147:
14EE    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
14F1    8B 94 EE 21               MOV         DX,word ptr 0x21ee[SI] 
14F5    8B 84 F0 21               MOV         AX,word ptr 0x21f0[SI] 
14F9    85 C0                     TEST        AX,AX 
14FB    75 04                     JNE         L$148 
14FD    85 D2                     TEST        DX,DX 
14FF    74 3A                     JE          L$151 
1501                          L$148:
1501    8B 84 28 26               MOV         AX,word ptr 0x2628[SI] 
1505    0B 84 26 26               OR          AX,word ptr 0x2626[SI] 
1509    74 0A                     JE          L$149 
150B    8B BC 26 26               MOV         DI,word ptr 0x2626[SI] 
150F    8B 9C 28 26               MOV         BX,word ptr 0x2628[SI] 
1513    EB 08                     JMP         L$150 
1515                          L$149:
1515    8B BC 22 26               MOV         DI,word ptr 0x2622[SI] 
1519    8B 9C 24 26               MOV         BX,word ptr 0x2624[SI] 
151D                          L$150:
151D    9A 00 00 00 00            CALL        clock_ 
1522    52                        PUSH        DX 
1523    50                        PUSH        AX 
1524    53                        PUSH        BX 
1525    57                        PUSH        DI 
1526    8D 84 E4 1F               LEA         AX,0x1fe4[SI] 
152A    FF 76 78                  PUSH        word ptr 0x78[BP] 
152D    50                        PUSH        AX 
152E    BB 60 00                  MOV         BX,0x0060 
1531    8C D2                     MOV         DX,SS 
1533    8D 46 AA                  LEA         AX,-0x56[BP] 
1536    E8 00 00                  CALL        void far FormatDownloadProgress( char far *, int, LoadTask far &, long unsigned, long unsigned ) 
1539    EB 19                     JMP         L$152 
153B                          L$151:
153B    8D 84 E4 1F               LEA         AX,0x1fe4[SI] 
153F    1E                        PUSH        DS 
1540    50                        PUSH        AX 
1541    B8 00 00                  MOV         AX,App_DATA2 
1544    50                        PUSH        AX 
1545    B8 05 07                  MOV         AX,offset L$547 
1548    50                        PUSH        AX 
1549    BB 60 00                  MOV         BX,0x0060 
154C    8C D2                     MOV         DX,SS 
154E    8D 46 AA                  LEA         AX,-0x56[BP] 
1551    E8 00 00                  CALL        void far FormatLoadProgress( char far *, int, char const far *, LoadTask far & ) 
1554                          L$152:
1554    31 C0                     XOR         AX,AX 
1556    50                        PUSH        AX 
1557    8D 84 22 1D               LEA         AX,0x1d22[SI] 
155B    8C D1                     MOV         CX,SS 
155D    8D 5E AA                  LEA         BX,-0x56[BP] 
1560                          L$153:
1560    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
1563    9A 00 00 00 00            CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
1568                          L$154:
1568    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
156B    8B 94 EE 21               MOV         DX,word ptr 0x21ee[SI] 
156F    8B 84 F0 21               MOV         AX,word ptr 0x21f0[SI] 
1573    85 C0                     TEST        AX,AX 
1575    75 04                     JNE         L$155 
1577    85 D2                     TEST        DX,DX 
1579    74 0A                     JE          L$156 
157B                          L$155:
157B    31 DB                     XOR         BX,BX 
157D    89 F0                     MOV         AX,SI 
157F    8C DA                     MOV         DX,DS 
1581    0E                        PUSH        CS 
1582    E8 00 00                  CALL        void far App::MaybeLogBulkTransferStats( bool ) 
1585                          L$156:
1585    E9 8F 01                  JMP         L$177 
1588                          L$157:
1588    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
158C    74 3C                     JE          L$160 
158E    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
1591    8D 9C F0 12               LEA         BX,0x12f0[SI] 
1595    80 7F 04 05               CMP         byte ptr 0x4[BX],0x05 
1599    75 04                     JNE         L$158 
159B    B0 01                     MOV         AL,0x01 
159D    EB 02                     JMP         L$159 
159F                          L$158:
159F    30 C0                     XOR         AL,AL 
15A1                          L$159:
15A1    30 E4                     XOR         AH,AH 
15A3    50                        PUSH        AX 
15A4    8D 84 E4 1F               LEA         AX,0x1fe4[SI] 
15A8    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
15AB    0E                        PUSH        CS 
15AC    E8 00 00                  CALL        bool far LoadTask::IsBusy() 
15AF    30 E4                     XOR         AH,AH 
15B1    50                        PUSH        AX 
15B2    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
15B5    8A 84 14 24               MOV         AL,byte ptr 0x2414[SI] 
15B9    50                        PUSH        AX 
15BA    B8 00 00                  MOV         AX,App_DATA2 
15BD    50                        PUSH        AX 
15BE    B8 0D 07                  MOV         AX,offset L$548 
15C1    50                        PUSH        AX 
15C2    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
15C7    83 C4 0A                  ADD         SP,0x000a 
15CA                          L$160:
15CA    8D 84 E4 1F               LEA         AX,0x1fe4[SI] 
15CE    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
15D1    80 BC 14 24 00            CMP         byte ptr 0x2414[SI],0x00 
15D6    74 63                     JE          L$166 
15D8    80 BC E4 21 01            CMP         byte ptr 0x21e4[SI],0x01 
15DD    75 5E                     JNE         L$167 
15DF    8B 94 E6 21               MOV         DX,word ptr 0x21e6[SI] 
15E3    8B 84 E8 21               MOV         AX,word ptr 0x21e8[SI] 
15E7    85 C0                     TEST        AX,AX 
15E9    75 37                     JNE         L$165 
15EB    85 D2                     TEST        DX,DX 
15ED    75 33                     JNE         L$165 
15EF    36 C5 1E 00 00            LDS         BX,dword ptr SS:NetworkDriver far * far Platform::network 
15F4    C4 3F                     LES         DI,dword ptr [BX] 
15F6    89 D8                     MOV         AX,BX 
15F8    8C DA                     MOV         DX,DS 
15FA    26 FF 5D 14               CALL        dword ptr ES:0x14[DI] 
15FE    84 C0                     TEST        AL,AL 
1600    74 05                     JE          L$161 
1602    BB 5A 07                  MOV         BX,offset L$549 
1605    EB 03                     JMP         L$162 
1607                          L$161:
1607    BB 79 07                  MOV         BX,offset L$550 
160A                          L$162:
160A    B9 00 00                  MOV         CX,App_DATA2 
160D                          L$163:
160D    89 F0                     MOV         AX,SI 
160F    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
1612    0E                        PUSH        CS 
1613    E8 00 00                  CALL        void far App::ShowErrorPage( char const far * ) 
1616                          L$164:
1616    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
1619    C7 84 14 24 00 00         MOV         word ptr 0x2414[SI],0x0000 
161F    E9 DF 00                  JMP         L$176 
1622                          L$165:
1622    89 D3                     MOV         BX,DX 
1624    8E D8                     MOV         DS,AX 
1626    8A 07                     MOV         AL,byte ptr [BX] 
1628    3C 04                     CMP         AL,0x04 
162A    75 13                     JNE         L$168 
162C    89 D0                     MOV         AX,DX 
162E    8C DA                     MOV         DX,DS 
1630    9A 00 00 00 00            CALL        char const far * far HTTPRequest::GetStatusString() 
1635    89 C3                     MOV         BX,AX 
1637    89 D1                     MOV         CX,DX 
1639    EB D2                     JMP         L$163 
163B                          L$166:
163B    EB 5D                     JMP         L$171 
163D                          L$167:
163D    EB 27                     JMP         L$170 
163F                          L$168:
163F    3C 05                     CMP         AL,0x05 
1641    75 0B                     JNE         L$169 
1643    89 F0                     MOV         AX,SI 
1645    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
1648    0E                        PUSH        CS 
1649    E8 00 00                  CALL        void far App::ShowNoHTTPSPage() 
164C    EB C8                     JMP         L$164 
164E                          L$169:
164E    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
1651    80 BC 15 24 00            CMP         byte ptr 0x2415[SI],0x00 
1656    74 65                     JE          L$173 
1658    3C 03                     CMP         AL,0x03 
165A    75 61                     JNE         L$173 
165C    89 F0                     MOV         AX,SI 
165E    8C DA                     MOV         DX,DS 
1660    0E                        PUSH        CS 
1661    E8 00 00                  CALL        void far App::ShowRequestedDownloadDialogPage() 
1664    EB B0                     JMP         L$164 
1666                          L$170:
1666    80 BC E4 21 00            CMP         byte ptr 0x21e4[SI],0x00 
166B    75 50                     JNE         L$173 
166D    8C DA                     MOV         DX,DS 
166F    0E                        PUSH        CS 
1670    E8 00 00                  CALL        char const far * far LoadTask::GetURL() 
1673    89 C3                     MOV         BX,AX 
1675    89 D1                     MOV         CX,DX 
1677    8C D2                     MOV         DX,SS 
1679    8D 86 AA FD               LEA         AX,-0x256[BP] 
167D    9A 00 00 00 00            CALL        strcpy_ 
1682    8D 84 22 1D               LEA         AX,0x1d22[SI] 
1686    8C D1                     MOV         CX,SS 
1688    8D 9E AA FD               LEA         BX,-0x256[BP] 
168C    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
168F    9A 00 00 00 00            CALL        void far AppInterface::UpdateAddressBar( URL const far & ) 
1694    BB 98 07                  MOV         BX,offset L$551 
1697    E9 70 FF                  JMP         L$162 
169A                          L$171:
169A    8B 94 EE 21               MOV         DX,word ptr 0x21ee[SI] 
169E    8B 9C F0 21               MOV         BX,word ptr 0x21f0[SI] 
16A2    85 DB                     TEST        BX,BX 
16A4    75 04                     JNE         L$172 
16A6    85 D2                     TEST        DX,DX 
16A8    74 15                     JE          L$174 
16AA                          L$172:
16AA    8C DA                     MOV         DX,DS 
16AC    0E                        PUSH        CS 
16AD    E8 00 00                  CALL        bool far LoadTask::IsBusy() 
16B0    84 C0                     TEST        AL,AL 
16B2    75 4D                     JNE         L$176 
16B4    89 F0                     MOV         AX,SI 
16B6    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
16B9    0E                        PUSH        CS 
16BA    E8 00 00                  CALL        void far App::FinishFileDownload() 
16BD                          L$173:
16BD    EB 42                     JMP         L$176 
16BF                          L$174:
16BF    8D 9C F0 12               LEA         BX,0x12f0[SI] 
16C3    80 7F 04 05               CMP         byte ptr 0x4[BX],0x05 
16C7    74 38                     JE          L$176 
16C9    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
16CD    74 10                     JE          L$175 
16CF    B8 00 00                  MOV         AX,App_DATA2 
16D2    50                        PUSH        AX 
16D3    B8 A7 07                  MOV         AX,offset L$552 
16D6    50                        PUSH        AX 
16D7    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
16DC    83 C4 04                  ADD         SP,0x0004 
16DF                          L$175:
16DF    8D 84 F0 12               LEA         AX,0x12f0[SI] 
16E3    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
16E6    9A 00 00 00 00            CALL        void far HTMLParser::Finish() 
16EB    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
16EF    74 10                     JE          L$176 
16F1    B8 00 00                  MOV         AX,App_DATA2 
16F4    50                        PUSH        AX 
16F5    B8 D0 07                  MOV         AX,offset L$553 
16F8    50                        PUSH        AX 
16F9    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
16FE    83 C4 04                  ADD         SP,0x0004 
1701                          L$176:
1701    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
1705    74 10                     JE          L$177 
1707    B8 00 00                  MOV         AX,App_DATA2 
170A    50                        PUSH        AX 
170B    B8 F8 07                  MOV         AX,offset L$554 
170E    50                        PUSH        AX 
170F    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
1714    83 C4 04                  ADD         SP,0x0004 
1717                          L$177:
1717    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
171B    74 10                     JE          L$178 
171D    B8 00 00                  MOV         AX,App_DATA2 
1720    50                        PUSH        AX 
1721    B8 1D 08                  MOV         AX,offset L$555 
1724    50                        PUSH        AX 
1725    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
172A    83 C4 04                  ADD         SP,0x0004 
172D                          L$178:
172D    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
1730    80 BC 16 24 00            CMP         byte ptr 0x2416[SI],0x00 
1735    74 1A                     JE          L$179 
1737    8B 94 EE 21               MOV         DX,word ptr 0x21ee[SI] 
173B    8B 84 F0 21               MOV         AX,word ptr 0x21f0[SI] 
173F    85 C0                     TEST        AX,AX 
1741    75 0E                     JNE         L$179 
1743    85 D2                     TEST        DX,DX 
1745    75 0A                     JNE         L$179 
1747    31 DB                     XOR         BX,BX 
1749    89 F0                     MOV         AX,SI 
174B    8C DA                     MOV         DX,DS 
174D    0E                        PUSH        CS 
174E    E8 00 00                  CALL        void far App::SetBulkTransferActive( bool ) 
1751                          L$179:
1751    8D 84 FC 21               LEA         AX,0x21fc[SI] 
1755    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
1758    0E                        PUSH        CS 
1759    E8 00 00                  CALL        bool far LoadTask::HasContent() 
175C    84 C0                     TEST        AL,AL 
175E    74 04                     JE          L$180 
1760    B3 01                     MOV         BL,0x01 
1762    EB 02                     JMP         L$181 
1764                          L$180:
1764    30 DB                     XOR         BL,BL 
1766                          L$181:
1766    88 D9                     MOV         CL,BL 
1768    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
176C    74 2B                     JE          L$182 
176E    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
1771    FF B4 1A 24               PUSH        word ptr 0x241a[SI] 
1775    FF B4 18 24               PUSH        word ptr 0x2418[SI] 
1779    8D 84 FC 21               LEA         AX,0x21fc[SI] 
177D    8C DA                     MOV         DX,DS 
177F    0E                        PUSH        CS 
1780    E8 00 00                  CALL        bool far LoadTask::IsBusy() 
1783    30 E4                     XOR         AH,AH 
1785    50                        PUSH        AX 
1786    30 FF                     XOR         BH,BH 
1788    53                        PUSH        BX 
1789    B8 00 00                  MOV         AX,App_DATA2 
178C    50                        PUSH        AX 
178D    B8 3C 08                  MOV         AX,offset L$556 
1790    50                        PUSH        AX 
1791    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
1796    83 C4 0C                  ADD         SP,0x000c 
1799                          L$182:
1799    84 C9                     TEST        CL,CL 
179B    75 03                     JNE         L$183 
179D    E9 B1 01                  JMP         L$195 
17A0                          L$183:
17A0    9A 00 00 00 00            CALL        clock_ 
17A5    05 C8 00                  ADD         AX,0x00c8 
17A8    89 46 56                  MOV         word ptr 0x56[BP],AX 
17AB    83 D2 00                  ADC         DX,0x0000 
17AE    89 56 58                  MOV         word ptr 0x58[BP],DX 
17B1    C7 46 66 00 00            MOV         word ptr 0x66[BP],0x0000 
17B6                          L$184:
17B6    B8 00 02                  MOV         AX,0x0200 
17B9    50                        PUSH        AX 
17BA    8D 84 BA 26               LEA         AX,0x26ba[SI] 
17BE    89 46 60                  MOV         word ptr 0x60[BP],AX 
17C1    8D BC FC 21               LEA         DI,0x21fc[SI] 
17C5    89 C3                     MOV         BX,AX 
17C7    8B 4E 78                  MOV         CX,word ptr 0x78[BP] 
17CA    89 F8                     MOV         AX,DI 
17CC    89 CA                     MOV         DX,CX 
17CE    0E                        PUSH        CS 
17CF    E8 00 00                  CALL        int unsigned far LoadTask::GetContent( char far *, int unsigned ) 
17D2    89 C2                     MOV         DX,AX 
17D4    85 C0                     TEST        AX,AX 
17D6    74 56                     JE          L$185 
17D8    01 46 66                  ADD         word ptr 0x66[BP],AX 
17DB    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
17DE    C4 8C 18 24               LES         CX,dword ptr 0x2418[SI] 
17E2    89 CB                     MOV         BX,CX 
17E4    26 8A 47 02               MOV         AL,byte ptr ES:0x2[BX] 
17E8    24 7F                     AND         AL,0x7f 
17EA    34 C0                     XOR         AL,0xc0 
17EC    04 40                     ADD         AL,0x40 
17EE    98                        CBW         
17EF    89 C3                     MOV         BX,AX 
17F1    D1 E3                     SHL         BX,0x01 
17F3    D1 E3                     SHL         BX,0x01 
17F5    36 C5 BF 00 00            LDS         DI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
17FA    8B 1D                     MOV         BX,word ptr [DI] 
17FC    89 5E 4A                  MOV         word ptr 0x4a[BP],BX 
17FF    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
1802    89 46 50                  MOV         word ptr 0x50[BP],AX 
1805    52                        PUSH        DX 
1806    FF 76 78                  PUSH        word ptr 0x78[BP] 
1809    FF 76 60                  PUSH        word ptr 0x60[BP] 
180C    89 CB                     MOV         BX,CX 
180E    8C C1                     MOV         CX,ES 
1810    89 F8                     MOV         AX,DI 
1812    8C DA                     MOV         DX,DS 
1814    8E 5E 50                  MOV         DS,word ptr 0x50[BP] 
1817    8B 7E 4A                  MOV         DI,word ptr 0x4a[BP] 
181A    FF 5D 24                  CALL        dword ptr 0x24[DI] 
181D    84 C0                     TEST        AL,AL 
181F    75 2E                     JNE         L$186 
1821    8D 84 FC 21               LEA         AX,0x21fc[SI] 
1825    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
1828    0E                        PUSH        CS 
1829    E8 00 00                  CALL        void far LoadTask::Stop() 
182C    EB 21                     JMP         L$186 
182E                          L$185:
182E    B8 01 00                  MOV         AX,0x0001 
1831    50                        PUSH        AX 
1832    8D 84 B6 26               LEA         AX,0x26b6[SI] 
1836    FF 76 78                  PUSH        word ptr 0x78[BP] 
1839    50                        PUSH        AX 
183A    FF 76 78                  PUSH        word ptr 0x78[BP] 
183D    57                        PUSH        DI 
183E    BB 78 08                  MOV         BX,offset L$557 
1841    B9 00 00                  MOV         CX,App_DATA2 
1844    89 F0                     MOV         AX,SI 
1846    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
1849    0E                        PUSH        CS 
184A    E8 00 00                  CALL        void far App::HandleEmptyRead( char const far *, LoadTask far &, long unsigned far &, bool ) 
184D    EB 39                     JMP         L$188 
184F                          L$186:
184F    E8 00 00                  CALL        void far PumpNetwork() 
1852    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
1857    C4 3F                     LES         DI,dword ptr [BX] 
1859    89 D8                     MOV         AX,BX 
185B    8C DA                     MOV         DX,DS 
185D    26 FF 5D 28               CALL        dword ptr ES:0x28[DI] 
1861    9A 00 00 00 00            CALL        clock_ 
1866    3B 56 58                  CMP         DX,word ptr 0x58[BP] 
1869    72 07                     JB          L$187 
186B    75 1B                     JNE         L$188 
186D    3B 46 56                  CMP         AX,word ptr 0x56[BP] 
1870    73 16                     JAE         L$188 
1872                          L$187:
1872    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
1877    C4 3F                     LES         DI,dword ptr [BX] 
1879    89 D8                     MOV         AX,BX 
187B    8C DA                     MOV         DX,DS 
187D    26 FF 5D 30               CALL        dword ptr ES:0x30[DI] 
1881    84 C0                     TEST        AL,AL 
1883    75 03                     JNE         L$188 
1885    E9 2E FF                  JMP         L$184 
1888                          L$188:
1888    83 7E 66 00               CMP         word ptr 0x66[BP],0x0000 
188C    74 37                     JE          L$191 
188E    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
1891    80 BC FC 23 01            CMP         byte ptr 0x23fc[SI],0x01 
1896    75 2D                     JNE         L$191 
1898    9A 00 00 00 00            CALL        ImageDecoder far * far ImageDecoder::Get() 
189D    89 C3                     MOV         BX,AX 
189F    85 D2                     TEST        DX,DX 
18A1    75 04                     JNE         L$189 
18A3    85 C0                     TEST        AX,AX 
18A5    74 21                     JE          L$192 
18A7                          L$189:
18A7    8E DA                     MOV         DS,DX 
18A9    8A 47 08                  MOV         AL,byte ptr 0x8[BX] 
18AC    3C 04                     CMP         AL,0x04 
18AE    75 18                     JNE         L$192 
18B0    31 C0                     XOR         AX,AX 
18B2    50                        PUSH        AX 
18B3    8D 84 22 1D               LEA         AX,0x1d22[SI] 
18B7    BB 80 08                  MOV         BX,offset L$558 
18BA    B9 00 00                  MOV         CX,App_DATA2 
18BD                          L$190:
18BD    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
18C0    9A 00 00 00 00            CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
18C5                          L$191:
18C5    E9 6C 02                  JMP         L$207 
18C8                          L$192:
18C8    8D BC FC 21               LEA         DI,0x21fc[SI] 
18CC    89 F8                     MOV         AX,DI 
18CE    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
18D1    0E                        PUSH        CS 
18D2    E8 00 00                  CALL        bool far LoadTask::IsDownloadComplete() 
18D5    8D 94 22 1D               LEA         DX,0x1d22[SI] 
18D9    89 56 5C                  MOV         word ptr 0x5c[BP],DX 
18DC    84 C0                     TEST        AL,AL 
18DE    74 4C                     JE          L$194 
18E0    31 C0                     XOR         AX,AX 
18E2    50                        PUSH        AX 
18E3    BB 96 08                  MOV         BX,offset L$559 
18E6    B9 00 00                  MOV         CX,App_DATA2 
18E9    89 D0                     MOV         AX,DX 
18EB    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
18EE    9A 00 00 00 00            CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
18F3    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
18F7    D0 E8                     SHR         AL,0x01 
18F9    D0 E8                     SHR         AL,0x01 
18FB    24 01                     AND         AL,0x01 
18FD    74 2A                     JE          L$193 
18FF    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
1902    FF B4 1A 24               PUSH        word ptr 0x241a[SI] 
1906    FF B4 18 24               PUSH        word ptr 0x2418[SI] 
190A    89 F8                     MOV         AX,DI 
190C    8C DA                     MOV         DX,DS 
190E    0E                        PUSH        CS 
190F    E8 00 00                  CALL        long far LoadTask::GetBytesDownloaded() 
1912    52                        PUSH        DX 
1913    50                        PUSH        AX 
1914    9A 00 00 00 00            CALL        clock_ 
1919    52                        PUSH        DX 
191A    50                        PUSH        AX 
191B    B8 00 00                  MOV         AX,App_DATA2 
191E    50                        PUSH        AX 
191F    B8 A3 08                  MOV         AX,offset L$560 
1922    50                        PUSH        AX 
1923    E8 00 00                  CALL        void far NetworkStatsLog( char const far *, ... ) 
1926    83 C4 10                  ADD         SP,0x0010 
1929                          L$193:
1929    E9 08 02                  JMP         L$207 
192C                          L$194:
192C    FF 76 78                  PUSH        word ptr 0x78[BP] 
192F    57                        PUSH        DI 
1930    B8 00 00                  MOV         AX,App_DATA2 
1933    50                        PUSH        AX 
1934    B8 D6 08                  MOV         AX,offset L$561 
1937    50                        PUSH        AX 
1938    BB 40 00                  MOV         BX,0x0040 
193B    8C D2                     MOV         DX,SS 
193D    8D 46 0A                  LEA         AX,0xa[BP] 
1940    E8 00 00                  CALL        void far FormatLoadProgress( char far *, int, char const far *, LoadTask far & ) 
1943    31 C0                     XOR         AX,AX 
1945    50                        PUSH        AX 
1946    8C D1                     MOV         CX,SS 
1948    8D 5E 0A                  LEA         BX,0xa[BP] 
194B    8B 46 5C                  MOV         AX,word ptr 0x5c[BP] 
194E    E9 6C FF                  JMP         L$190 
1951                          L$195:
1951    8D 84 FC 21               LEA         AX,0x21fc[SI] 
1955    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
1958    0E                        PUSH        CS 
1959    E8 00 00                  CALL        bool far LoadTask::IsBusy() 
195C    84 C0                     TEST        AL,AL 
195E    75 C9                     JNE         L$193 
1960    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
1964    74 1B                     JE          L$196 
1966    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
1969    FF B4 1A 24               PUSH        word ptr 0x241a[SI] 
196D    FF B4 18 24               PUSH        word ptr 0x2418[SI] 
1971    B8 00 00                  MOV         AX,App_DATA2 
1974    50                        PUSH        AX 
1975    B8 E4 08                  MOV         AX,offset L$562 
1978    50                        PUSH        AX 
1979    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
197E    83 C4 08                  ADD         SP,0x0008 
1981                          L$196:
1981    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
1984    8B 94 18 24               MOV         DX,word ptr 0x2418[SI] 
1988    8B 84 1A 24               MOV         AX,word ptr 0x241a[SI] 
198C    85 C0                     TEST        AX,AX 
198E    75 04                     JNE         L$197 
1990    85 D2                     TEST        DX,DX 
1992    74 4F                     JE          L$200 
1994                          L$197:
1994    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
1998    D0 E8                     SHR         AL,0x01 
199A    D0 E8                     SHR         AL,0x01 
199C    24 01                     AND         AL,0x01 
199E    74 2C                     JE          L$199 
19A0    8A 44 40                  MOV         AL,byte ptr 0x40[SI] 
19A3    84 C0                     TEST        AL,AL 
19A5    74 02                     JE          L$198 
19A7    B0 01                     MOV         AL,0x01 
19A9                          L$198:
19A9    30 E4                     XOR         AH,AH 
19AB    50                        PUSH        AX 
19AC    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
19AF    FF B4 1A 24               PUSH        word ptr 0x241a[SI] 
19B3    FF B4 18 24               PUSH        word ptr 0x2418[SI] 
19B7    9A 00 00 00 00            CALL        clock_ 
19BC    52                        PUSH        DX 
19BD    50                        PUSH        AX 
19BE    B8 00 00                  MOV         AX,App_DATA2 
19C1    50                        PUSH        AX 
19C2    B8 16 09                  MOV         AX,offset L$563 
19C5    50                        PUSH        AX 
19C6    E8 00 00                  CALL        void far NetworkStatsLog( char const far *, ... ) 
19C9    83 C4 0E                  ADD         SP,0x000e 
19CC                          L$199:
19CC    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
19CF    80 BC 17 24 00            CMP         byte ptr 0x2417[SI],0x00 
19D4    74 10                     JE          L$201 
19D6    8B 94 5A 02               MOV         DX,word ptr 0x25a[SI] 
19DA    8B 84 5C 02               MOV         AX,word ptr 0x25c[SI] 
19DE    89 56 5A                  MOV         word ptr 0x5a[BP],DX 
19E1    EB 0E                     JMP         L$202 
19E3                          L$200:
19E3    E9 38 01                  JMP         L$206 
19E6                          L$201:
19E6    8B 84 18 24               MOV         AX,word ptr 0x2418[SI] 
19EA    89 46 5A                  MOV         word ptr 0x5a[BP],AX 
19ED    8B 84 1A 24               MOV         AX,word ptr 0x241a[SI] 
19F1                          L$202:
19F1    89 46 5E                  MOV         word ptr 0x5e[BP],AX 
19F4    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
19F7    C6 84 17 24 00            MOV         byte ptr 0x2417[SI],0x00 
19FC    C4 94 18 24               LES         DX,dword ptr 0x2418[SI] 
1A00    89 D3                     MOV         BX,DX 
1A02    26 8A 47 02               MOV         AL,byte ptr ES:0x2[BX] 
1A06    24 7F                     AND         AL,0x7f 
1A08    34 C0                     XOR         AL,0xc0 
1A0A    04 40                     ADD         AL,0x40 
1A0C    98                        CBW         
1A0D    89 C3                     MOV         BX,AX 
1A0F    D1 E3                     SHL         BX,0x01 
1A11    D1 E3                     SHL         BX,0x01 
1A13    36 C5 BF 00 00            LDS         DI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
1A18    8B 1D                     MOV         BX,word ptr [DI] 
1A1A    89 5E 4A                  MOV         word ptr 0x4a[BP],BX 
1A1D    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
1A20    89 46 4C                  MOV         word ptr 0x4c[BP],AX 
1A23    8D 84 FC 21               LEA         AX,0x21fc[SI] 
1A27    89 46 50                  MOV         word ptr 0x50[BP],AX 
1A2A    FF 76 78                  PUSH        word ptr 0x78[BP] 
1A2D    50                        PUSH        AX 
1A2E    89 D3                     MOV         BX,DX 
1A30    8C C1                     MOV         CX,ES 
1A32    89 F8                     MOV         AX,DI 
1A34    8C DA                     MOV         DX,DS 
1A36    C5 7E 4A                  LDS         DI,dword ptr 0x4a[BP] 
1A39    FF 5D 28                  CALL        dword ptr 0x28[DI] 
1A3C    8B 46 50                  MOV         AX,word ptr 0x50[BP] 
1A3F    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
1A42    E8 00 00                  CALL        long far GetNetworkStatusTaskBytes( LoadTask far & ) 
1A45    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
1A48    01 84 2A 26               ADD         word ptr 0x262a[SI],AX 
1A4C    11 94 2C 26               ADC         word ptr 0x262c[SI],DX 
1A50    8B 46 50                  MOV         AX,word ptr 0x50[BP] 
1A53    8C DA                     MOV         DX,DS 
1A55    0E                        PUSH        CS 
1A56    E8 00 00                  CALL        void far LoadTask::Stop() 
1A59    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
1A5C    C7 84 0A 24 00 00         MOV         word ptr 0x240a[SI],0x0000 
1A62    C7 84 0C 24 00 00         MOV         word ptr 0x240c[SI],0x0000 
1A68    C7 84 0E 24 00 00         MOV         word ptr 0x240e[SI],0x0000 
1A6E    C7 84 10 24 00 00         MOV         word ptr 0x2410[SI],0x0000 
1A74    1E                        PUSH        DS 
1A75    FF 76 50                  PUSH        word ptr 0x50[BP] 
1A78    8B 5E 5A                  MOV         BX,word ptr 0x5a[BP] 
1A7B    8B 4E 5E                  MOV         CX,word ptr 0x5e[BP] 
1A7E    89 F0                     MOV         AX,SI 
1A80    8C DA                     MOV         DX,DS 
1A82    9A 00 00 00 00            CALL        Node far * far Page::ProcessNextLoadTask( Node far *, LoadTask far & ) 
1A87    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
1A8A    89 84 18 24               MOV         word ptr 0x2418[SI],AX 
1A8E    89 94 1A 24               MOV         word ptr 0x241a[SI],DX 
1A92    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
1A96    D0 E8                     SHR         AL,0x01 
1A98    D0 E8                     SHR         AL,0x01 
1A9A    24 01                     AND         AL,0x01 
1A9C    74 32                     JE          L$204 
1A9E    36 A0 1C 00               MOV         AL,byte ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x1c 
1AA2    98                        CBW         
1AA3    50                        PUSH        AX 
1AA4    8A 44 40                  MOV         AL,byte ptr 0x40[SI] 
1AA7    84 C0                     TEST        AL,AL 
1AA9    74 02                     JE          L$203 
1AAB    B0 01                     MOV         AL,0x01 
1AAD                          L$203:
1AAD    30 E4                     XOR         AH,AH 
1AAF    50                        PUSH        AX 
1AB0    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
1AB3    FF B4 1A 24               PUSH        word ptr 0x241a[SI] 
1AB7    FF B4 18 24               PUSH        word ptr 0x2418[SI] 
1ABB    9A 00 00 00 00            CALL        clock_ 
1AC0    52                        PUSH        DX 
1AC1    50                        PUSH        AX 
1AC2    B8 00 00                  MOV         AX,App_DATA2 
1AC5    50                        PUSH        AX 
1AC6    B8 51 09                  MOV         AX,offset L$564 
1AC9    50                        PUSH        AX 
1ACA    E8 00 00                  CALL        void far NetworkStatsLog( char const far *, ... ) 
1ACD    83 C4 10                  ADD         SP,0x0010 
1AD0                          L$204:
1AD0    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
1AD3    8B 94 18 24               MOV         DX,word ptr 0x2418[SI] 
1AD7    8B 84 1A 24               MOV         AX,word ptr 0x241a[SI] 
1ADB    85 C0                     TEST        AX,AX 
1ADD    75 3F                     JNE         L$206 
1ADF    85 D2                     TEST        DX,DX 
1AE1    75 3B                     JNE         L$206 
1AE3    80 7C 40 00               CMP         byte ptr 0x40[SI],0x00 
1AE7    74 35                     JE          L$206 
1AE9    36 A0 1C 00               MOV         AL,byte ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x1c 
1AED    84 C0                     TEST        AL,AL 
1AEF    74 1B                     JE          L$205 
1AF1    31 C0                     XOR         AX,AX 
1AF3    50                        PUSH        AX 
1AF4    8B 84 46 02               MOV         AX,word ptr 0x246[SI] 
1AF8    8B 94 48 02               MOV         DX,word ptr 0x248[SI] 
1AFC    05 22 1D                  ADD         AX,0x1d22 
1AFF    BB 97 09                  MOV         BX,offset L$565 
1B02    B9 00 00                  MOV         CX,App_DATA2 
1B05    9A 00 00 00 00            CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
1B0A    EB 12                     JMP         L$206 
1B0C                          L$205:
1B0C    8B 84 46 02               MOV         AX,word ptr 0x246[SI] 
1B10    8B 94 48 02               MOV         DX,word ptr 0x248[SI] 
1B14    05 22 1D                  ADD         AX,0x1d22 
1B17    31 DB                     XOR         BX,BX 
1B19    9A 00 00 00 00            CALL        void far AppInterface::ClearStatusMessage( StatusBarNode::StatusType ) 
1B1E                          L$206:
1B1E    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
1B22    74 10                     JE          L$207 
1B24    B8 00 00                  MOV         AX,App_DATA2 
1B27    50                        PUSH        AX 
1B28    B8 B7 09                  MOV         AX,offset L$566 
1B2B    50                        PUSH        AX 
1B2C    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
1B31    83 C4 04                  ADD         SP,0x0004 
1B34                          L$207:
1B34    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
1B38    74 10                     JE          L$208 
1B3A    B8 00 00                  MOV         AX,App_DATA2 
1B3D    50                        PUSH        AX 
1B3E    B8 DE 09                  MOV         AX,offset L$567 
1B41    50                        PUSH        AX 
1B42    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
1B47    83 C4 04                  ADD         SP,0x0004 
1B4A                          L$208:
1B4A    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
1B4E    74 10                     JE          L$209 
1B50    B8 00 00                  MOV         AX,App_DATA2 
1B53    50                        PUSH        AX 
1B54    B8 00 0A                  MOV         AX,offset L$568 
1B57    50                        PUSH        AX 
1B58    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
1B5D    83 C4 04                  ADD         SP,0x0004 
1B60                          L$209:
1B60    E8 00 00                  CALL        void far PumpNetwork() 
1B63    89 F0                     MOV         AX,SI 
1B65    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
1B68    9A 00 00 00 00            CALL        void far Layout::Update() 
1B6D    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
1B71    74 20                     JE          L$210 
1B73    B8 00 00                  MOV         AX,App_DATA2 
1B76    50                        PUSH        AX 
1B77    B8 24 0A                  MOV         AX,offset L$569 
1B7A    50                        PUSH        AX 
1B7B    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
1B80    83 C4 04                  ADD         SP,0x0004 
1B83    B8 00 00                  MOV         AX,App_DATA2 
1B86    50                        PUSH        AX 
1B87    B8 47 0A                  MOV         AX,offset L$570 
1B8A    50                        PUSH        AX 
1B8B    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
1B90    83 C4 04                  ADD         SP,0x0004 
1B93                          L$210:
1B93    E8 00 00                  CALL        void far PumpNetwork() 
1B96    8D 84 E0 02               LEA         AX,0x2e0[SI] 
1B9A    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
1B9D    9A 00 00 00 00            CALL        void far PageRenderer::Update() 
1BA2    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
1BA6    74 20                     JE          L$211 
1BA8    B8 00 00                  MOV         AX,App_DATA2 
1BAB    50                        PUSH        AX 
1BAC    B8 6D 0A                  MOV         AX,offset L$571 
1BAF    50                        PUSH        AX 
1BB0    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
1BB5    83 C4 04                  ADD         SP,0x0004 
1BB8    B8 00 00                  MOV         AX,App_DATA2 
1BBB    50                        PUSH        AX 
1BBC    B8 92 0A                  MOV         AX,offset L$572 
1BBF    50                        PUSH        AX 
1BC0    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
1BC5    83 C4 04                  ADD         SP,0x0004 
1BC8                          L$211:
1BC8    E8 00 00                  CALL        void far PumpNetwork() 
1BCB    8D BC 22 1D               LEA         DI,0x1d22[SI] 
1BCF    89 F8                     MOV         AX,DI 
1BD1    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
1BD4    9A 00 00 00 00            CALL        void far AppInterface::Update() 
1BD9    89 F0                     MOV         AX,SI 
1BDB    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
1BDE    0E                        PUSH        CS 
1BDF    E8 00 00                  CALL        void far App::UpdateIdleNetwork() 
1BE2    31 DB                     XOR         BX,BX 
1BE4    89 F0                     MOV         AX,SI 
1BE6    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
1BE9    0E                        PUSH        CS 
1BEA    E8 00 00                  CALL        void far App::MaybeLogLoopNetStats( bool ) 
1BED    89 F8                     MOV         AX,DI 
1BEF    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
1BF2    9A 00 00 00 00            CALL        void far AppInterface::UpdateStatusBarNetwork() 
1BF7    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
1BFB    75 03                     JNE         L$213 
1BFD                          L$212:
1BFD    E9 AE F3                  JMP         L$99 
1C00                          L$213:
1C00    B8 00 00                  MOV         AX,App_DATA2 
1C03    50                        PUSH        AX 
1C04    B8 B2 0A                  MOV         AX,offset L$573 
1C07    50                        PUSH        AX 
1C08    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
1C0D    83 C4 04                  ADD         SP,0x0004 
1C10    C6 46 7A 00               MOV         byte ptr 0x7a[BP],0x00 
1C14    EB E7                     JMP         L$212 
1C16                          L$214:
1C16    8D 66 7C                  LEA         SP,0x7c[BP] 
1C19    5D                        POP         BP 
1C1A    5F                        POP         DI 
1C1B    5E                        POP         SI 
1C1C    59                        POP         CX 
1C1D    CA 04 00                  RETF        0x0004 

Routine Size: 4931 bytes,    Routine Base: App_TEXT + 08DD

1C20                          void far LoadTask::Load( HTTPRequest::RequestType, char const far *, HTTPOptions far *, int ):
1C20    51                        PUSH        CX 
1C21    56                        PUSH        SI 
1C22    57                        PUSH        DI 
1C23    55                        PUSH        BP 
1C24    89 E5                     MOV         BP,SP 
1C26    83 EC 16                  SUB         SP,0x0016 
1C29    50                        PUSH        AX 
1C2A    52                        PUSH        DX 
1C2B    88 5E FE                  MOV         byte ptr -0x2[BP],BL 
1C2E    8B 76 0C                  MOV         SI,word ptr 0xc[BP] 
1C31    0E                        PUSH        CS 
1C32    E8 00 00                  CALL        void far LoadTask::Stop() 
1C35    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
1C38    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
1C3B    C7 87 0E 02 00 00         MOV         word ptr 0x20e[BX],0x0000 
1C41    C7 87 10 02 00 00         MOV         word ptr 0x210[BX],0x0000 
1C47    C7 87 12 02 00 00         MOV         word ptr 0x212[BX],0x0000 
1C4D    C7 87 14 02 00 00         MOV         word ptr 0x214[BX],0x0000 
1C53    C6 87 16 02 00            MOV         byte ptr 0x216[BX],0x00 
1C58    89 F3                     MOV         BX,SI 
1C5A    8B 4E 0E                  MOV         CX,word ptr 0xe[BP] 
1C5D    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
1C60    8C DA                     MOV         DX,DS 
1C62    9A 00 00 00 00            CALL        strcpy_ 
1C67    BB D1 0A                  MOV         BX,offset L$574 
1C6A    B9 00 00                  MOV         CX,App_DATA2 
1C6D    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
1C70    8B 56 E6                  MOV         DX,word ptr -0x1a[BP] 
1C73    9A 00 00 00 00            CALL        strstr_ 
1C78    3B 56 E6                  CMP         DX,word ptr -0x1a[BP] 
1C7B    75 13                     JNE         L$216 
1C7D    3B 46 E8                  CMP         AX,word ptr -0x18[BP] 
1C80    75 0E                     JNE         L$216 
1C82                          L$215:
1C82    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
1C85    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
1C88    C6 87 00 02 01            MOV         byte ptr 0x200[BX],0x01 
1C8D    E9 4C 01                  JMP         L$225 
1C90                          L$216:
1C90    BB D9 0A                  MOV         BX,offset L$575 
1C93    B9 00 00                  MOV         CX,App_DATA2 
1C96    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
1C99    8B 56 E6                  MOV         DX,word ptr -0x1a[BP] 
1C9C    9A 00 00 00 00            CALL        strstr_ 
1CA1    8B 7E E8                  MOV         DI,word ptr -0x18[BP] 
1CA4    83 C7 07                  ADD         DI,0x0007 
1CA7    3B 56 E6                  CMP         DX,word ptr -0x1a[BP] 
1CAA    75 30                     JNE         L$217 
1CAC    3B 46 E8                  CMP         AX,word ptr -0x18[BP] 
1CAF    75 2B                     JNE         L$217 
1CB1    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
1CB4    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
1CB7    C6 87 00 02 00            MOV         byte ptr 0x200[BX],0x00 
1CBC    BB E1 0A                  MOV         BX,offset L$576 
1CBF    B9 00 00                  MOV         CX,App_DATA2 
1CC2    89 F8                     MOV         AX,DI 
1CC4    8C DA                     MOV         DX,DS 
1CC6    9A 00 00 00 00            CALL        fopen_ 
1CCB    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
1CCE    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
1CD1    89 87 02 02               MOV         word ptr 0x202[BX],AX 
1CD5    89 97 04 02               MOV         word ptr 0x204[BX],DX 
1CD9    E9 00 01                  JMP         L$225 
1CDC                          L$217:
1CDC    BB E4 0A                  MOV         BX,offset L$577 
1CDF    B9 00 00                  MOV         CX,App_DATA2 
1CE2    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
1CE5    8B 56 E6                  MOV         DX,word ptr -0x1a[BP] 
1CE8    9A 00 00 00 00            CALL        strstr_ 
1CED    3B 56 E6                  CMP         DX,word ptr -0x1a[BP] 
1CF0    75 20                     JNE         L$218 
1CF2    3B 46 E8                  CMP         AX,word ptr -0x18[BP] 
1CF5    75 1B                     JNE         L$218 
1CF7    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
1CFA    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
1CFD    C6 87 00 02 01            MOV         byte ptr 0x200[BX],0x01 
1D02    83 C3 05                  ADD         BX,0x0005 
1D05    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
1D08    05 04 00                  ADD         AX,0x0004 
1D0B    8C D9                     MOV         CX,DS 
1D0D    8C DA                     MOV         DX,DS 
1D0F    E9 C5 00                  JMP         L$224 
1D12                          L$218:
1D12    BB ED 0A                  MOV         BX,offset L$578 
1D15    B9 00 00                  MOV         CX,App_DATA2 
1D18    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
1D1B    8B 56 E6                  MOV         DX,word ptr -0x1a[BP] 
1D1E    9A 00 00 00 00            CALL        strstr_ 
1D23    85 D2                     TEST        DX,DX 
1D25    74 03                     JE          L$220 
1D27                          L$219:
1D27    E9 58 FF                  JMP         L$215 
1D2A                          L$220:
1D2A    85 C0                     TEST        AX,AX 
1D2C    75 F9                     JNE         L$219 
1D2E    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
1D31    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
1D34    C6 87 00 02 00            MOV         byte ptr 0x200[BX],0x00 
1D39    BB F1 0A                  MOV         BX,offset L$579 
1D3C    B9 00 00                  MOV         CX,App_DATA2 
1D3F    89 F0                     MOV         AX,SI 
1D41    8B 56 0E                  MOV         DX,word ptr 0xe[BP] 
1D44    9A 00 00 00 00            CALL        fopen_ 
1D49    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
1D4C    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
1D4F    89 87 02 02               MOV         word ptr 0x202[BX],AX 
1D53    89 97 04 02               MOV         word ptr 0x204[BX],DX 
1D57    8B 87 02 02               MOV         AX,word ptr 0x202[BX] 
1D5B    85 D2                     TEST        DX,DX 
1D5D    75 04                     JNE         L$221 
1D5F    85 C0                     TEST        AX,AX 
1D61    74 1C                     JE          L$222 
1D63                          L$221:
1D63    BB F4 0A                  MOV         BX,offset L$580 
1D66    B9 00 00                  MOV         CX,App_DATA2 
1D69    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
1D6C    8C DA                     MOV         DX,DS 
1D6E    9A 00 00 00 00            CALL        strcpy_ 
1D73    89 F3                     MOV         BX,SI 
1D75    8B 4E 0E                  MOV         CX,word ptr 0xe[BP] 
1D78    89 F8                     MOV         AX,DI 
1D7A    8B 56 E6                  MOV         DX,word ptr -0x1a[BP] 
1D7D    EB 58                     JMP         L$224 
1D7F                          L$222:
1D7F    8E 5E 0E                  MOV         DS,word ptr 0xe[BP] 
1D82    8A 04                     MOV         AL,byte ptr [SI] 
1D84    3C 41                     CMP         AL,0x41 
1D86    72 26                     JB          L$223 
1D88    3C 7A                     CMP         AL,0x7a 
1D8A    77 22                     JA          L$223 
1D8C    80 7C 01 3A               CMP         byte ptr 0x1[SI],0x3a 
1D90    75 1C                     JNE         L$223 
1D92    80 7C 02 5C               CMP         byte ptr 0x2[SI],0x5c 
1D96    75 16                     JNE         L$223 
1D98    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
1D9B    C6 87 00 02 00            MOV         byte ptr 0x200[BX],0x00 
1DA0    C7 87 02 02 00 00         MOV         word ptr 0x202[BX],0x0000 
1DA6    C7 87 04 02 00 00         MOV         word ptr 0x204[BX],0x0000 
1DAC    EB 2E                     JMP         L$225 
1DAE                          L$223:
1DAE    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
1DB1    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
1DB4    C6 87 00 02 01            MOV         byte ptr 0x200[BX],0x01 
1DB9    BB FC 0A                  MOV         BX,offset L$581 
1DBC    B9 00 00                  MOV         CX,App_DATA2 
1DBF    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
1DC2    8C DA                     MOV         DX,DS 
1DC4    9A 00 00 00 00            CALL        strcpy_ 
1DC9    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
1DCC    05 07 00                  ADD         AX,0x0007 
1DCF    89 F3                     MOV         BX,SI 
1DD1    8B 4E 0E                  MOV         CX,word ptr 0xe[BP] 
1DD4    8B 56 E6                  MOV         DX,word ptr -0x1a[BP] 
1DD7                          L$224:
1DD7    9A 00 00 00 00            CALL        strcpy_ 
1DDC                          L$225:
1DDC    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
1DDF    89 5E FC                  MOV         word ptr -0x4[BP],BX 
1DE2    8B 46 E6                  MOV         AX,word ptr -0x1a[BP] 
1DE5    89 46 F8                  MOV         word ptr -0x8[BP],AX 
1DE8    8E D8                     MOV         DS,AX 
1DEA    EB 01                     JMP         L$227 
1DEC                          L$226:
1DEC    43                        INC         BX 
1DED                          L$227:
1DED    8A 07                     MOV         AL,byte ptr [BX] 
1DEF    84 C0                     TEST        AL,AL 
1DF1    74 09                     JE          L$228 
1DF3    3C 5C                     CMP         AL,0x5c 
1DF5    75 F5                     JNE         L$226 
1DF7    C6 07 2F                  MOV         byte ptr [BX],0x2f 
1DFA    EB F0                     JMP         L$226 
1DFC                          L$228:
1DFC    BB 04 0B                  MOV         BX,offset L$582 
1DFF    B9 00 00                  MOV         CX,App_DATA2 
1E02    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
1E05    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
1E08    9A 00 00 00 00            CALL        strstr_ 
1E0D    85 D2                     TEST        DX,DX 
1E0F    75 04                     JNE         L$229 
1E11    85 C0                     TEST        AX,AX 
1E13    74 0D                     JE          L$230 
1E15                          L$229:
1E15    89 C3                     MOV         BX,AX 
1E17    43                        INC         BX 
1E18    43                        INC         BX 
1E19    89 D1                     MOV         CX,DX 
1E1B    9A 00 00 00 00            CALL        strcpy_ 
1E20    EB DA                     JMP         L$228 
1E22                          L$230:
1E22    BB 08 0B                  MOV         BX,offset L$583 
1E25    B9 00 00                  MOV         CX,App_DATA2 
1E28    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
1E2B    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
1E2E    9A 00 00 00 00            CALL        strstr_ 
1E33    89 46 F0                  MOV         word ptr -0x10[BP],AX 
1E36    89 D7                     MOV         DI,DX 
1E38    BB 0D 0B                  MOV         BX,offset L$584 
1E3B    B9 00 00                  MOV         CX,App_DATA2 
1E3E    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
1E41    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
1E44    9A 00 00 00 00            CALL        strstr_ 
1E49    89 46 F6                  MOV         word ptr -0xa[BP],AX 
1E4C    85 D2                     TEST        DX,DX 
1E4E    75 04                     JNE         L$231 
1E50    85 C0                     TEST        AX,AX 
1E52    74 06                     JE          L$232 
1E54                          L$231:
1E54    05 03 00                  ADD         AX,0x0003 
1E57    89 46 F6                  MOV         word ptr -0xa[BP],AX 
1E5A                          L$232:
1E5A    85 FF                     TEST        DI,DI 
1E5C    75 06                     JNE         L$233 
1E5E    83 7E F0 00               CMP         word ptr -0x10[BP],0x0000 
1E62    74 23                     JE          L$235 
1E64                          L$233:
1E64    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
1E67    3B 46 FC                  CMP         AX,word ptr -0x4[BP] 
1E6A    76 1B                     JBE         L$235 
1E6C    89 7E F2                  MOV         word ptr -0xe[BP],DI 
1E6F    89 C6                     MOV         SI,AX 
1E71    4E                        DEC         SI 
1E72    8E 5E F2                  MOV         DS,word ptr -0xe[BP] 
1E75                          L$234:
1E75    3B 76 FC                  CMP         SI,word ptr -0x4[BP] 
1E78    76 0F                     JBE         L$236 
1E7A    80 3C 2F                  CMP         byte ptr [SI],0x2f 
1E7D    74 0A                     JE          L$236 
1E7F    3B 76 F6                  CMP         SI,word ptr -0xa[BP] 
1E82    76 05                     JBE         L$236 
1E84    4E                        DEC         SI 
1E85    EB EE                     JMP         L$234 
1E87                          L$235:
1E87    EB 6A                     JMP         L$240 
1E89                          L$236:
1E89    8E 5E F2                  MOV         DS,word ptr -0xe[BP] 
1E8C    80 3C 2F                  CMP         byte ptr [SI],0x2f 
1E8F    75 05                     JNE         L$237 
1E91    3B 76 FC                  CMP         SI,word ptr -0x4[BP] 
1E94    77 34                     JA          L$239 
1E96                          L$237:
1E96    85 FF                     TEST        DI,DI 
1E98    75 06                     JNE         L$238 
1E9A    83 7E F0 00               CMP         word ptr -0x10[BP],0x0000 
1E9E    74 53                     JE          L$240 
1EA0                          L$238:
1EA0    8B 5E F0                  MOV         BX,word ptr -0x10[BP] 
1EA3    83 C3 03                  ADD         BX,0x0003 
1EA6    89 F9                     MOV         CX,DI 
1EA8    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
1EAB    89 FA                     MOV         DX,DI 
1EAD    9A 00 00 00 00            CALL        strcpy_ 
1EB2    BB 16 0B                  MOV         BX,offset L$586 
1EB5    B9 00 00                  MOV         CX,App_DATA2 
1EB8    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
1EBB    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
1EBE    9A 00 00 00 00            CALL        strstr_ 
1EC3    89 46 F0                  MOV         word ptr -0x10[BP],AX 
1EC6    89 D7                     MOV         DI,DX 
1EC8    EB CC                     JMP         L$237 
1ECA                          L$239:
1ECA    8B 5E F0                  MOV         BX,word ptr -0x10[BP] 
1ECD    83 C3 03                  ADD         BX,0x0003 
1ED0    89 F9                     MOV         CX,DI 
1ED2    89 F0                     MOV         AX,SI 
1ED4    8C DA                     MOV         DX,DS 
1ED6    9A 00 00 00 00            CALL        strcpy_ 
1EDB    BB 11 0B                  MOV         BX,offset L$585 
1EDE    B9 00 00                  MOV         CX,App_DATA2 
1EE1    89 F0                     MOV         AX,SI 
1EE3    8B 56 F2                  MOV         DX,word ptr -0xe[BP] 
1EE6    9A 00 00 00 00            CALL        strstr_ 
1EEB    89 46 F0                  MOV         word ptr -0x10[BP],AX 
1EEE    89 D7                     MOV         DI,DX 
1EF0    E9 67 FF                  JMP         L$232 
1EF3                          L$240:
1EF3    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
1EF6    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
1EF9    89 46 FA                  MOV         word ptr -0x6[BP],AX 
1EFC    16                        PUSH        SS 
1EFD    07                        POP         ES 
1EFE    EB 01                     JMP         L$242 
1F00                          L$241:
1F00    43                        INC         BX 
1F01                          L$242:
1F01    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
1F04    80 3F 00                  CMP         byte ptr [BX],0x00 
1F07    74 4B                     JE          L$246 
1F09    89 D9                     MOV         CX,BX 
1F0B    8C D8                     MOV         AX,DS 
1F0D    8C 5E F4                  MOV         word ptr -0xc[BP],DS 
1F10    8D 7E EA                  LEA         DI,-0x16[BP] 
1F13    16                        PUSH        SS 
1F14    1F                        POP         DS 
1F15    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
1F18    A5                        MOVSW       
1F19    A5                        MOVSW       
1F1A    A4                        MOVSB       
1F1B    8E D8                     MOV         DS,AX 
1F1D    80 3F 26                  CMP         byte ptr [BX],0x26 
1F20    75 DE                     JNE         L$241 
1F22    31 F6                     XOR         SI,SI 
1F24    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
1F27    EB 0F                     JMP         L$245 
1F29                          L$243:
1F29    30 E4                     XOR         AH,AH 
1F2B    89 C2                     MOV         DX,AX 
1F2D                          L$244:
1F2D    3A 52 EA                  CMP         DL,byte ptr -0x16[BP+SI] 
1F30    75 CE                     JNE         L$241 
1F32    46                        INC         SI 
1F33    83 FE 04                  CMP         SI,0x0004 
1F36    7D 1E                     JGE         L$247 
1F38                          L$245:
1F38    89 CF                     MOV         DI,CX 
1F3A    01 F7                     ADD         DI,SI 
1F3C    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
1F3F    84 C0                     TEST        AL,AL 
1F41    74 BD                     JE          L$241 
1F43    3C 41                     CMP         AL,0x41 
1F45    72 E2                     JB          L$243 
1F47    3C 5A                     CMP         AL,0x5a 
1F49    77 DE                     JA          L$243 
1F4B    30 E4                     XOR         AH,AH 
1F4D    89 C2                     MOV         DX,AX 
1F4F    83 C2 20                  ADD         DX,0x0020 
1F52    EB D9                     JMP         L$244 
1F54                          L$246:
1F54    EB 21                     JMP         L$248 
1F56                          L$247:
1F56    8D 77 05                  LEA         SI,0x5[BX] 
1F59    89 F0                     MOV         AX,SI 
1F5B    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
1F5E    9A 00 00 00 00            CALL        strlen_ 
1F63    40                        INC         AX 
1F64    50                        PUSH        AX 
1F65    8D 47 01                  LEA         AX,0x1[BX] 
1F68    89 F3                     MOV         BX,SI 
1F6A    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
1F6D    89 CA                     MOV         DX,CX 
1F6F    9A 00 00 00 00            CALL        memmove_ 
1F74    E9 7C FF                  JMP         L$240 
1F77                          L$248:
1F77    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
1F7B    D0 E8                     SHR         AL,0x01 
1F7D    D0 E8                     SHR         AL,0x01 
1F7F    24 01                     AND         AL,0x01 
1F81    74 31                     JE          L$249 
1F83    FF 76 E6                  PUSH        word ptr -0x1a[BP] 
1F86    FF 76 E8                  PUSH        word ptr -0x18[BP] 
1F89    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
1F8C    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
1F8F    8A 87 00 02               MOV         AL,byte ptr 0x200[BX] 
1F93    98                        CBW         
1F94    50                        PUSH        AX 
1F95    9A 00 00 00 00            CALL        clock_ 
1F9A    52                        PUSH        DX 
1F9B    50                        PUSH        AX 
1F9C    89 D8                     MOV         AX,BX 
1F9E    8B 56 E6                  MOV         DX,word ptr -0x1a[BP] 
1FA1    E8 00 00                  CALL        char const far * far NetworkStatsTaskName( LoadTask far * ) 
1FA4    52                        PUSH        DX 
1FA5    50                        PUSH        AX 
1FA6    B8 00 00                  MOV         AX,App_DATA2 
1FA9    50                        PUSH        AX 
1FAA    B8 1B 0B                  MOV         AX,offset L$587 
1FAD    50                        PUSH        AX 
1FAE    E8 00 00                  CALL        void far NetworkStatsLog( char const far *, ... ) 
1FB1    83 C4 12                  ADD         SP,0x0012 
1FB4                          L$249:
1FB4    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
1FB7    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
1FBA    80 BF 00 02 01            CMP         byte ptr 0x200[BX],0x01 
1FBF    75 46                     JNE         L$251 
1FC1    36 C5 1E 00 00            LDS         BX,dword ptr SS:NetworkDriver far * far Platform::network 
1FC6    C4 37                     LES         SI,dword ptr [BX] 
1FC8    89 D8                     MOV         AX,BX 
1FCA    8C DA                     MOV         DX,DS 
1FCC    26 FF 5C 24               CALL        dword ptr ES:0x24[SI] 
1FD0    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
1FD3    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
1FD6    89 87 02 02               MOV         word ptr 0x202[BX],AX 
1FDA    89 97 04 02               MOV         word ptr 0x204[BX],DX 
1FDE    8B 97 02 02               MOV         DX,word ptr 0x202[BX] 
1FE2    8B 87 04 02               MOV         AX,word ptr 0x204[BX] 
1FE6    85 C0                     TEST        AX,AX 
1FE8    75 04                     JNE         L$250 
1FEA    85 D2                     TEST        DX,DX 
1FEC    74 19                     JE          L$251 
1FEE                          L$250:
1FEE    36 A1 00 00               MOV         AX,word ptr SS:App far * far App::app 
1FF2    36 8B 16 02 00            MOV         DX,word ptr SS:App far * far App::app+0x2 
1FF7    05 FC 21                  ADD         AX,0x21fc 
1FFA    3B 56 E6                  CMP         DX,word ptr -0x1a[BP] 
1FFD    75 0B                     JNE         L$252 
1FFF    39 D8                     CMP         AX,BX 
2001    75 07                     JNE         L$252 
2003    B3 01                     MOV         BL,0x01 
2005    EB 05                     JMP         L$253 
2007                          L$251:
2007    E9 B8 00                  JMP         L$257 
200A                          L$252:
200A    30 DB                     XOR         BL,BL 
200C                          L$253:
200C    30 FF                     XOR         BH,BH 
200E    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
2011    8B 76 E8                  MOV         SI,word ptr -0x18[BP] 
2014    8B 84 02 02               MOV         AX,word ptr 0x202[SI] 
2018    8B 94 04 02               MOV         DX,word ptr 0x204[SI] 
201C    9A 00 00 00 00            CALL        void far HTTPRequest::SetRejectHTTPSRedirects( bool ) 
2021    83 7E 14 00               CMP         word ptr 0x14[BP],0x0000 
2025    7F 20                     JG          L$256 
2027    36 A1 00 00               MOV         AX,word ptr SS:App far * far App::app 
202B    36 8B 16 02 00            MOV         DX,word ptr SS:App far * far App::app+0x2 
2030    05 FC 21                  ADD         AX,0x21fc 
2033    3B 56 E6                  CMP         DX,word ptr -0x1a[BP] 
2036    75 09                     JNE         L$254 
2038    39 F0                     CMP         AX,SI 
203A    75 05                     JNE         L$254 
203C    B9 08 00                  MOV         CX,0x0008 
203F    EB 03                     JMP         L$255 
2041                          L$254:
2041    B9 14 00                  MOV         CX,0x0014 
2044                          L$255:
2044    89 4E 14                  MOV         word ptr 0x14[BP],CX 
2047                          L$256:
2047    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
204A    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
204D    8B 87 02 02               MOV         AX,word ptr 0x202[BX] 
2051    8B 97 04 02               MOV         DX,word ptr 0x204[BX] 
2055    8B 5E 14                  MOV         BX,word ptr 0x14[BP] 
2058    9A 00 00 00 00            CALL        void far HTTPRequest::SetResponseTimeoutSeconds( int ) 
205D    FF 76 12                  PUSH        word ptr 0x12[BP] 
2060    FF 76 10                  PUSH        word ptr 0x10[BP] 
2063    FF 76 E6                  PUSH        word ptr -0x1a[BP] 
2066    FF 76 E8                  PUSH        word ptr -0x18[BP] 
2069    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
206C    98                        CBW         
206D    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
2070    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
2073    8B 8F 02 02               MOV         CX,word ptr 0x202[BX] 
2077    8B 97 04 02               MOV         DX,word ptr 0x204[BX] 
207B    89 C3                     MOV         BX,AX 
207D    89 C8                     MOV         AX,CX 
207F    9A 00 00 00 00            CALL        void far HTTPRequest::Open( HTTPRequest::RequestType, char far *, HTTPOptions far * ) 
2084    36 A0 00 00               MOV         AL,byte ptr SS:AppConfig far App::config 
2088    D0 E8                     SHR         AL,0x01 
208A    24 01                     AND         AL,0x01 
208C    74 34                     JE          L$257 
208E    36 A1 00 00               MOV         AX,word ptr SS:App far * far App::app 
2092    36 8B 16 02 00            MOV         DX,word ptr SS:App far * far App::app+0x2 
2097    05 E4 1F                  ADD         AX,0x1fe4 
209A    3B 56 E6                  CMP         DX,word ptr -0x1a[BP] 
209D    75 23                     JNE         L$257 
209F    3B 46 E8                  CMP         AX,word ptr -0x18[BP] 
20A2    75 1E                     JNE         L$257 
20A4    BB 47 0B                  MOV         BX,offset L$588 
20A7    B9 00 00                  MOV         CX,App_DATA2 
20AA    B8 4A 0B                  MOV         AX,offset L$589 
20AD    89 CA                     MOV         DX,CX 
20AF    9A 00 00 00 00            CALL        fopen_ 
20B4    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
20B7    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
20BA    89 87 06 02               MOV         word ptr 0x206[BX],AX 
20BE    89 97 08 02               MOV         word ptr 0x208[BX],DX 
20C2                          L$257:
20C2    89 EC                     MOV         SP,BP 
20C4    5D                        POP         BP 
20C5    5F                        POP         DI 
20C6    5E                        POP         SI 
20C7    59                        POP         CX 
20C8    CA 0A 00                  RETF        0x000a 

Routine Size: 1195 bytes,    Routine Base: App_TEXT + 1C20

20CB                          void far LoadTask::Stop():
20CB    53                        PUSH        BX 
20CC    51                        PUSH        CX 
20CD    56                        PUSH        SI 
20CE    57                        PUSH        DI 
20CF    55                        PUSH        BP 
20D0    89 E5                     MOV         BP,SP 
20D2    83 EC 06                  SUB         SP,0x0006 
20D5    89 C6                     MOV         SI,AX 
20D7    89 56 FE                  MOV         word ptr -0x2[BP],DX 
20DA    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
20DE    D0 E8                     SHR         AL,0x01 
20E0    D0 E8                     SHR         AL,0x01 
20E2    24 01                     AND         AL,0x01 
20E4    74 72                     JE          L$261 
20E6    8E DA                     MOV         DS,DX 
20E8    80 BC 00 02 01            CMP         byte ptr 0x200[SI],0x01 
20ED    75 23                     JNE         L$259 
20EF    8B 94 02 02               MOV         DX,word ptr 0x202[SI] 
20F3    8B 84 04 02               MOV         AX,word ptr 0x204[SI] 
20F7    85 C0                     TEST        AX,AX 
20F9    75 04                     JNE         L$258 
20FB    85 D2                     TEST        DX,DX 
20FD    74 13                     JE          L$259 
20FF                          L$258:
20FF    89 D0                     MOV         AX,DX 
2101    8B 94 04 02               MOV         DX,word ptr 0x204[SI] 
2105    9A 00 00 00 00            CALL        char const far * far HTTPRequest::GetStatusString() 
210A    89 D7                     MOV         DI,DX 
210C    89 C2                     MOV         DX,AX 
210E    89 F8                     MOV         AX,DI 
2110    EB 06                     JMP         L$260 
2112                          L$259:
2112    BA 53 0B                  MOV         DX,offset L$590 
2115    B8 00 00                  MOV         AX,App_DATA2 
2118                          L$260:
2118    50                        PUSH        AX 
2119    52                        PUSH        DX 
211A    89 F0                     MOV         AX,SI 
211C    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
211F    0E                        PUSH        CS 
2120    E8 00 00                  CALL        long far LoadTask::GetContentSize() 
2123    52                        PUSH        DX 
2124    50                        PUSH        AX 
2125    89 F0                     MOV         AX,SI 
2127    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
212A    0E                        PUSH        CS 
212B    E8 00 00                  CALL        long far LoadTask::GetBytesDownloaded() 
212E    52                        PUSH        DX 
212F    50                        PUSH        AX 
2130    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2133    8A 84 00 02               MOV         AL,byte ptr 0x200[SI] 
2137    98                        CBW         
2138    50                        PUSH        AX 
2139    9A 00 00 00 00            CALL        clock_ 
213E    52                        PUSH        DX 
213F    50                        PUSH        AX 
2140    89 F0                     MOV         AX,SI 
2142    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
2145    E8 00 00                  CALL        char const far * far NetworkStatsTaskName( LoadTask far * ) 
2148    52                        PUSH        DX 
2149    50                        PUSH        AX 
214A    B8 00 00                  MOV         AX,App_DATA2 
214D    50                        PUSH        AX 
214E    B8 59 0B                  MOV         AX,offset L$591 
2151    50                        PUSH        AX 
2152    E8 00 00                  CALL        void far NetworkStatsLog( char const far *, ... ) 
2155    83 C4 1A                  ADD         SP,0x001a 
2158                          L$261:
2158    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
215B    80 BC 00 02 01            CMP         byte ptr 0x200[SI],0x01 
2160    74 03                     JE          L$263 
2162                          L$262:
2162    E9 7F 00                  JMP         L$269 
2165                          L$263:
2165    8B 84 02 02               MOV         AX,word ptr 0x202[SI] 
2169    8B 94 04 02               MOV         DX,word ptr 0x204[SI] 
216D    85 D2                     TEST        DX,DX 
216F    75 04                     JNE         L$264 
2171    85 C0                     TEST        AX,AX 
2173    74 ED                     JE          L$262 
2175                          L$264:
2175    89 C7                     MOV         DI,AX 
2177    8E DA                     MOV         DS,DX 
2179    8B 85 9A 08               MOV         AX,word ptr 0x89a[DI] 
217D    8B 95 9C 08               MOV         DX,word ptr 0x89c[DI] 
2181    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2184    89 84 0E 02               MOV         word ptr 0x20e[SI],AX 
2188    89 94 10 02               MOV         word ptr 0x210[SI],DX 
218C    C5 BC 02 02               LDS         DI,dword ptr 0x202[SI] 
2190    8B 95 96 08               MOV         DX,word ptr 0x896[DI] 
2194    8B 85 98 08               MOV         AX,word ptr 0x898[DI] 
2198    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
219B    89 94 12 02               MOV         word ptr 0x212[SI],DX 
219F    89 84 14 02               MOV         word ptr 0x214[SI],AX 
21A3    C5 BC 02 02               LDS         DI,dword ptr 0x202[SI] 
21A7    8A 05                     MOV         AL,byte ptr [DI] 
21A9    3C 03                     CMP         AL,0x03 
21AB    74 2A                     JE          L$266 
21AD    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
21B0    8B 84 14 02               MOV         AX,word ptr 0x214[SI] 
21B4    85 C0                     TEST        AX,AX 
21B6    7F 09                     JG          L$265 
21B8    75 21                     JNE         L$267 
21BA    83 BC 12 02 00            CMP         word ptr 0x212[SI],0x0000 
21BF    76 1A                     JBE         L$267 
21C1                          L$265:
21C1    8B 94 0E 02               MOV         DX,word ptr 0x20e[SI] 
21C5    8B 84 10 02               MOV         AX,word ptr 0x210[SI] 
21C9    3B 84 14 02               CMP         AX,word ptr 0x214[SI] 
21CD    7F 08                     JG          L$266 
21CF    75 0A                     JNE         L$267 
21D1    3B 94 12 02               CMP         DX,word ptr 0x212[SI] 
21D5    72 04                     JB          L$267 
21D7                          L$266:
21D7    B0 01                     MOV         AL,0x01 
21D9    EB 02                     JMP         L$268 
21DB                          L$267:
21DB    30 C0                     XOR         AL,AL 
21DD                          L$268:
21DD    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
21E0    88 84 16 02               MOV         byte ptr 0x216[SI],AL 
21E4                          L$269:
21E4    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
21E7    8B 94 06 02               MOV         DX,word ptr 0x206[SI] 
21EB    8B 84 08 02               MOV         AX,word ptr 0x208[SI] 
21EF    85 C0                     TEST        AX,AX 
21F1    75 04                     JNE         L$270 
21F3    85 D2                     TEST        DX,DX 
21F5    74 1A                     JE          L$271 
21F7                          L$270:
21F7    89 D0                     MOV         AX,DX 
21F9    8B 94 08 02               MOV         DX,word ptr 0x208[SI] 
21FD    9A 00 00 00 00            CALL        fclose_ 
2202    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2205    C7 84 06 02 00 00         MOV         word ptr 0x206[SI],0x0000 
220B    C7 84 08 02 00 00         MOV         word ptr 0x208[SI],0x0000 
2211                          L$271:
2211    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2214    8B 94 0A 02               MOV         DX,word ptr 0x20a[SI] 
2218    8B 84 0C 02               MOV         AX,word ptr 0x20c[SI] 
221C    85 C0                     TEST        AX,AX 
221E    75 04                     JNE         L$272 
2220    85 D2                     TEST        DX,DX 
2222    74 1A                     JE          L$273 
2224                          L$272:
2224    89 D0                     MOV         AX,DX 
2226    8B 94 0C 02               MOV         DX,word ptr 0x20c[SI] 
222A    9A 00 00 00 00            CALL        fclose_ 
222F    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2232    C7 84 0A 02 00 00         MOV         word ptr 0x20a[SI],0x0000 
2238    C7 84 0C 02 00 00         MOV         word ptr 0x20c[SI],0x0000 
223E                          L$273:
223E    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2241    8A 84 00 02               MOV         AL,byte ptr 0x200[SI] 
2245    3C 01                     CMP         AL,0x01 
2247    74 2D                     JE          L$278 
2249    84 C0                     TEST        AL,AL 
224B    74 03                     JE          L$275 
224D                          L$274:
224D    E9 16 E6                  JMP         L$55 
2250                          L$275:
2250    8B 84 02 02               MOV         AX,word ptr 0x202[SI] 
2254    8B 94 04 02               MOV         DX,word ptr 0x204[SI] 
2258    85 D2                     TEST        DX,DX 
225A    75 04                     JNE         L$276 
225C    85 C0                     TEST        AX,AX 
225E    74 ED                     JE          L$274 
2260                          L$276:
2260    9A 00 00 00 00            CALL        fclose_ 
2265                          L$277:
2265    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2268    C7 84 02 02 00 00         MOV         word ptr 0x202[SI],0x0000 
226E    C7 84 04 02 00 00         MOV         word ptr 0x204[SI],0x0000 
2274    EB D7                     JMP         L$274 
2276                          L$278:
2276    8B 94 02 02               MOV         DX,word ptr 0x202[SI] 
227A    8B 84 04 02               MOV         AX,word ptr 0x204[SI] 
227E    85 C0                     TEST        AX,AX 
2280    75 04                     JNE         L$279 
2282    85 D2                     TEST        DX,DX 
2284    74 C7                     JE          L$274 
2286                          L$279:
2286    89 D0                     MOV         AX,DX 
2288    8B 94 04 02               MOV         DX,word ptr 0x204[SI] 
228C    9A 00 00 00 00            CALL        void far HTTPRequest::Stop() 
2291    36 C5 3E 00 00            LDS         DI,dword ptr SS:NetworkDriver far * far Platform::network 
2296    8B 05                     MOV         AX,word ptr [DI] 
2298    89 46 FA                  MOV         word ptr -0x6[BP],AX 
229B    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
229E    89 46 FC                  MOV         word ptr -0x4[BP],AX 
22A1    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
22A4    26 8B 9C 02 02            MOV         BX,word ptr ES:0x202[SI] 
22A9    26 8B 8C 04 02            MOV         CX,word ptr ES:0x204[SI] 
22AE    89 F8                     MOV         AX,DI 
22B0    8C DA                     MOV         DX,DS 
22B2    C5 7E FA                  LDS         DI,dword ptr -0x6[BP] 
22B5    FF 5D 28                  CALL        dword ptr 0x28[DI] 
22B8    EB AB                     JMP         L$277 

Routine Size: 495 bytes,    Routine Base: App_TEXT + 20CB

22BA                          char const far * far LoadTask::GetURL():
22BA    53                        PUSH        BX 
22BB    89 C3                     MOV         BX,AX 
22BD    8E DA                     MOV         DS,DX 
22BF    80 BF 00 02 01            CMP         byte ptr 0x200[BX],0x01 
22C4    75 1A                     JNE         L$281 
22C6    8B 97 02 02               MOV         DX,word ptr 0x202[BX] 
22CA    8B 87 04 02               MOV         AX,word ptr 0x204[BX] 
22CE    85 C0                     TEST        AX,AX 
22D0    75 04                     JNE         L$280 
22D2    85 D2                     TEST        DX,DX 
22D4    74 0A                     JE          L$281 
22D6                          L$280:
22D6    89 D0                     MOV         AX,DX 
22D8    8B 97 04 02               MOV         DX,word ptr 0x204[BX] 
22DC    40                        INC         AX 
22DD    40                        INC         AX 
22DE    5B                        POP         BX 
22DF    CB                        RETF        
22E0                          L$281:
22E0    89 D8                     MOV         AX,BX 
22E2    8C DA                     MOV         DX,DS 
22E4    5B                        POP         BX 
22E5    CB                        RETF        

Routine Size: 44 bytes,    Routine Base: App_TEXT + 22BA

22E6                          bool far LoadTask::IsBusy():
22E6    53                        PUSH        BX 
22E7    51                        PUSH        CX 
22E8    89 C1                     MOV         CX,AX 
22EA    89 D3                     MOV         BX,DX 
22EC    0E                        PUSH        CS 
22ED    E8 00 00                  CALL        bool far LoadTask::NeedsNetworkIdle() 
22F0    84 C0                     TEST        AL,AL 
22F2    75 0C                     JNE         L$282 
22F4    89 C8                     MOV         AX,CX 
22F6    89 DA                     MOV         DX,BX 
22F8    0E                        PUSH        CS 
22F9    E8 00 00                  CALL        bool far LoadTask::HasContent() 
22FC    84 C0                     TEST        AL,AL 
22FE    74 02                     JE          L$283 
2300                          L$282:
2300    B0 01                     MOV         AL,0x01 
2302                          L$283:
2302    59                        POP         CX 
2303    5B                        POP         BX 
2304    CB                        RETF        

Routine Size: 31 bytes,    Routine Base: App_TEXT + 22E6

2305                          bool far LoadTask::NeedsNetworkIdle():
2305    53                        PUSH        BX 
2306    56                        PUSH        SI 
2307    89 C3                     MOV         BX,AX 
2309    8E DA                     MOV         DS,DX 
230B    80 BF 00 02 01            CMP         byte ptr 0x200[BX],0x01 
2310    75 1A                     JNE         L$285 
2312    8B 87 02 02               MOV         AX,word ptr 0x202[BX] 
2316    8B 97 04 02               MOV         DX,word ptr 0x204[BX] 
231A    85 D2                     TEST        DX,DX 
231C    75 04                     JNE         L$284 
231E    85 C0                     TEST        AX,AX 
2320    74 0A                     JE          L$285 
2322                          L$284:
2322    89 C6                     MOV         SI,AX 
2324    8E DA                     MOV         DS,DX 
2326    8A 04                     MOV         AL,byte ptr [SI] 
2328    3C 01                     CMP         AL,0x01 
232A    74 02                     JE          L$286 
232C                          L$285:
232C    30 C0                     XOR         AL,AL 
232E                          L$286:
232E    5E                        POP         SI 
232F    5B                        POP         BX 
2330    CB                        RETF        

Routine Size: 44 bytes,    Routine Base: App_TEXT + 2305

2331                          bool far LoadTask::HasContent():
2331    53                        PUSH        BX 
2332    56                        PUSH        SI 
2333    89 C3                     MOV         BX,AX 
2335    8E DA                     MOV         DS,DX 
2337    8A 87 00 02               MOV         AL,byte ptr 0x200[BX] 
233B    84 C0                     TEST        AL,AL 
233D    75 29                     JNE         L$290 
233F    8B 97 02 02               MOV         DX,word ptr 0x202[BX] 
2343    8B 87 04 02               MOV         AX,word ptr 0x204[BX] 
2347    85 C0                     TEST        AX,AX 
2349    75 04                     JNE         L$287 
234B    85 D2                     TEST        DX,DX 
234D    74 14                     JE          L$289 
234F                          L$287:
234F    89 D0                     MOV         AX,DX 
2351    8B 97 04 02               MOV         DX,word ptr 0x204[BX] 
2355    9A 00 00 00 00            CALL        feof_ 
235A    85 C0                     TEST        AX,AX 
235C    75 05                     JNE         L$289 
235E                          L$288:
235E    B0 01                     MOV         AL,0x01 
2360    5E                        POP         SI 
2361    5B                        POP         BX 
2362    CB                        RETF        
2363                          L$289:
2363    30 C0                     XOR         AL,AL 
2365    5E                        POP         SI 
2366    5B                        POP         BX 
2367    CB                        RETF        
2368                          L$290:
2368    3C 01                     CMP         AL,0x01 
236A    75 1F                     JNE         L$293 
236C    8B 97 02 02               MOV         DX,word ptr 0x202[BX] 
2370    8B 87 04 02               MOV         AX,word ptr 0x204[BX] 
2374    85 C0                     TEST        AX,AX 
2376    75 04                     JNE         L$291 
2378    85 D2                     TEST        DX,DX 
237A    74 0A                     JE          L$292 
237C                          L$291:
237C    89 D6                     MOV         SI,DX 
237E    8E D8                     MOV         DS,AX 
2380    8A 04                     MOV         AL,byte ptr [SI] 
2382    3C 02                     CMP         AL,0x02 
2384    74 D8                     JE          L$288 
2386                          L$292:
2386    30 C0                     XOR         AL,AL 
2388    5E                        POP         SI 
2389    5B                        POP         BX 
238A    CB                        RETF        
238B                          L$293:
238B    30 C0                     XOR         AL,AL 
238D    5E                        POP         SI 
238E    5B                        POP         BX 
238F    CB                        RETF        

Routine Size: 95 bytes,    Routine Base: App_TEXT + 2331

2390                          int unsigned far LoadTask::GetContent( char far *, int unsigned ):
2390    56                        PUSH        SI 
2391    57                        PUSH        DI 
2392    55                        PUSH        BP 
2393    89 E5                     MOV         BP,SP 
2395    83 EC 06                  SUB         SP,0x0006 
2398    89 C6                     MOV         SI,AX 
239A    89 56 FE                  MOV         word ptr -0x2[BP],DX 
239D    89 5E FA                  MOV         word ptr -0x6[BP],BX 
23A0    89 4E FC                  MOV         word ptr -0x4[BP],CX 
23A3    8E DA                     MOV         DS,DX 
23A5    8A 84 00 02               MOV         AL,byte ptr 0x200[SI] 
23A9    84 C0                     TEST        AL,AL 
23AB    75 50                     JNE         L$296 
23AD    8B 94 02 02               MOV         DX,word ptr 0x202[SI] 
23B1    8B 84 04 02               MOV         AX,word ptr 0x204[SI] 
23B5    85 C0                     TEST        AX,AX 
23B7    75 04                     JNE         L$294 
23B9    85 D2                     TEST        DX,DX 
23BB    74 54                     JE          L$297 
23BD                          L$294:
23BD    89 D0                     MOV         AX,DX 
23BF    8B 94 04 02               MOV         DX,word ptr 0x204[SI] 
23C3    9A 00 00 00 00            CALL        feof_ 
23C8    85 C0                     TEST        AX,AX 
23CA    75 1F                     JNE         L$295 
23CC    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
23CF    FF B4 04 02               PUSH        word ptr 0x204[SI] 
23D3    FF B4 02 02               PUSH        word ptr 0x202[SI] 
23D7    8B 4E 0A                  MOV         CX,word ptr 0xa[BP] 
23DA    BB 01 00                  MOV         BX,0x0001 
23DD    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
23E0    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
23E3    9A 00 00 00 00            CALL        fread_ 
23E8    E9 6B 01                  JMP         L$315 
23EB                          L$295:
23EB    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
23EE    8B 84 02 02               MOV         AX,word ptr 0x202[SI] 
23F2    8B 94 04 02               MOV         DX,word ptr 0x204[SI] 
23F6    9A 00 00 00 00            CALL        fclose_ 
23FB    EB 14                     JMP         L$297 
23FD                          L$296:
23FD    3C 01                     CMP         AL,0x01 
23FF    75 10                     JNE         L$297 
2401    8B 94 02 02               MOV         DX,word ptr 0x202[SI] 
2405    8B 84 04 02               MOV         AX,word ptr 0x204[SI] 
2409    85 C0                     TEST        AX,AX 
240B    75 07                     JNE         L$298 
240D    85 D2                     TEST        DX,DX 
240F    75 03                     JNE         L$298 
2411                          L$297:
2411    E9 40 01                  JMP         L$314 
2414                          L$298:
2414    89 D7                     MOV         DI,DX 
2416    8E D8                     MOV         DS,AX 
2418    8A 1D                     MOV         BL,byte ptr [DI] 
241A    80 FB 02                  CMP         BL,0x02 
241D    72 0E                     JB          L$299 
241F    76 15                     JBE         L$302 
2421    80 FB 04                  CMP         BL,0x04 
2424    74 0A                     JE          L$300 
2426    80 FB 03                  CMP         BL,0x03 
2429    74 08                     JE          L$301 
242B    EB E4                     JMP         L$297 
242D                          L$299:
242D    E9 20 01                  JMP         L$313 
2430                          L$300:
2430    E9 8B 00                  JMP         L$307 
2433                          L$301:
2433    E9 94 00                  JMP         L$309 
2436                          L$302:
2436    FF 76 0A                  PUSH        word ptr 0xa[BP] 
2439    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
243C    89 D0                     MOV         AX,DX 
243E    8C DA                     MOV         DX,DS 
2440    9A 00 00 00 00            CALL        int unsigned far HTTPRequest::ReadData( char far *, int unsigned ) 
2445    89 C1                     MOV         CX,AX 
2447    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
244A    C5 9C 02 02               LDS         BX,dword ptr 0x202[SI] 
244E    8B 87 9A 08               MOV         AX,word ptr 0x89a[BX] 
2452    8B 97 9C 08               MOV         DX,word ptr 0x89c[BX] 
2456    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2459    89 84 0E 02               MOV         word ptr 0x20e[SI],AX 
245D    89 94 10 02               MOV         word ptr 0x210[SI],DX 
2461    C5 9C 02 02               LDS         BX,dword ptr 0x202[SI] 
2465    8B 97 96 08               MOV         DX,word ptr 0x896[BX] 
2469    8B 87 98 08               MOV         AX,word ptr 0x898[BX] 
246D    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2470    89 94 12 02               MOV         word ptr 0x212[SI],DX 
2474    89 84 14 02               MOV         word ptr 0x214[SI],AX 
2478    C5 9C 02 02               LDS         BX,dword ptr 0x202[SI] 
247C    8A 07                     MOV         AL,byte ptr [BX] 
247E    3C 03                     CMP         AL,0x03 
2480    74 2A                     JE          L$304 
2482    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2485    8B 84 14 02               MOV         AX,word ptr 0x214[SI] 
2489    85 C0                     TEST        AX,AX 
248B    7F 09                     JG          L$303 
248D    75 21                     JNE         L$305 
248F    83 BC 12 02 00            CMP         word ptr 0x212[SI],0x0000 
2494    76 1A                     JBE         L$305 
2496                          L$303:
2496    8B 94 0E 02               MOV         DX,word ptr 0x20e[SI] 
249A    8B 84 10 02               MOV         AX,word ptr 0x210[SI] 
249E    3B 84 14 02               CMP         AX,word ptr 0x214[SI] 
24A2    7F 08                     JG          L$304 
24A4    75 0A                     JNE         L$305 
24A6    3B 94 12 02               CMP         DX,word ptr 0x212[SI] 
24AA    72 04                     JB          L$305 
24AC                          L$304:
24AC    B0 01                     MOV         AL,0x01 
24AE    EB 02                     JMP         L$306 
24B0                          L$305:
24B0    30 C0                     XOR         AL,AL 
24B2                          L$306:
24B2    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
24B5    88 84 16 02               MOV         byte ptr 0x216[SI],AL 
24B9    89 C8                     MOV         AX,CX 
24BB    E9 98 00                  JMP         L$315 
24BE                          L$307:
24BE    89 F0                     MOV         AX,SI 
24C0    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
24C3                          L$308:
24C3    0E                        PUSH        CS 
24C4    E8 00 00                  CALL        void far LoadTask::Stop() 
24C7    E9 8A 00                  JMP         L$314 
24CA                          L$309:
24CA    8B 85 9A 08               MOV         AX,word ptr 0x89a[DI] 
24CE    8B 95 9C 08               MOV         DX,word ptr 0x89c[DI] 
24D2    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
24D5    89 84 0E 02               MOV         word ptr 0x20e[SI],AX 
24D9    89 94 10 02               MOV         word ptr 0x210[SI],DX 
24DD    C5 9C 02 02               LDS         BX,dword ptr 0x202[SI] 
24E1    8B 87 96 08               MOV         AX,word ptr 0x896[BX] 
24E5    8B 97 98 08               MOV         DX,word ptr 0x898[BX] 
24E9    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
24EC    89 84 12 02               MOV         word ptr 0x212[SI],AX 
24F0    89 94 14 02               MOV         word ptr 0x214[SI],DX 
24F4    C6 84 16 02 01            MOV         byte ptr 0x216[SI],0x01 
24F9    8B 84 0A 02               MOV         AX,word ptr 0x20a[SI] 
24FD    8B 94 0C 02               MOV         DX,word ptr 0x20c[SI] 
2501    85 D2                     TEST        DX,DX 
2503    75 4F                     JNE         L$314 
2505    85 C0                     TEST        AX,AX 
2507    75 4B                     JNE         L$314 
2509                          L$310:
2509    89 F0                     MOV         AX,SI 
250B    8C DA                     MOV         DX,DS 
250D    EB B4                     JMP         L$308 
250F                          L$311:
250F    8B 85 9A 08               MOV         AX,word ptr 0x89a[DI] 
2513    8B 95 9C 08               MOV         DX,word ptr 0x89c[DI] 
2517    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
251A    89 84 0E 02               MOV         word ptr 0x20e[SI],AX 
251E    89 94 10 02               MOV         word ptr 0x210[SI],DX 
2522    C5 9C 02 02               LDS         BX,dword ptr 0x202[SI] 
2526    8B 97 96 08               MOV         DX,word ptr 0x896[BX] 
252A    8B 87 98 08               MOV         AX,word ptr 0x898[BX] 
252E    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2531    89 94 12 02               MOV         word ptr 0x212[SI],DX 
2535    89 84 14 02               MOV         word ptr 0x214[SI],AX 
2539    8B 94 0A 02               MOV         DX,word ptr 0x20a[SI] 
253D    8B 84 0C 02               MOV         AX,word ptr 0x20c[SI] 
2541    85 C0                     TEST        AX,AX 
2543    75 04                     JNE         L$312 
2545    85 D2                     TEST        DX,DX 
2547    74 C0                     JE          L$310 
2549                          L$312:
2549    C6 84 16 02 01            MOV         byte ptr 0x216[SI],0x01 
254E    EB 04                     JMP         L$314 
2550                          L$313:
2550    84 DB                     TEST        BL,BL 
2552    74 BB                     JE          L$311 
2554                          L$314:
2554    31 C0                     XOR         AX,AX 
2556                          L$315:
2556    89 EC                     MOV         SP,BP 
2558    5D                        POP         BP 
2559    5F                        POP         DI 
255A    5E                        POP         SI 
255B    CA 02 00                  RETF        0x0002 

Routine Size: 462 bytes,    Routine Base: App_TEXT + 2390

255E                          void far LoadTask::RefreshReceiveWindow():
255E    53                        PUSH        BX 
255F    89 C3                     MOV         BX,AX 
2561    8E DA                     MOV         DS,DX 
2563    80 BF 00 02 01            CMP         byte ptr 0x200[BX],0x01 
2568    75 15                     JNE         L$317 
256A    8B 87 02 02               MOV         AX,word ptr 0x202[BX] 
256E    8B 97 04 02               MOV         DX,word ptr 0x204[BX] 
2572    85 D2                     TEST        DX,DX 
2574    75 04                     JNE         L$316 
2576    85 C0                     TEST        AX,AX 
2578    74 05                     JE          L$317 
257A                          L$316:
257A    9A 00 00 00 00            CALL        void far HTTPRequest::RefreshReceiveWindow() 
257F                          L$317:
257F    5B                        POP         BX 
2580    CB                        RETF        

Routine Size: 35 bytes,    Routine Base: App_TEXT + 255E

2581                          char const far * far LoadTask::GetContentType():
2581    53                        PUSH        BX 
2582    51                        PUSH        CX 
2583    56                        PUSH        SI 
2584    57                        PUSH        DI 
2585    89 C3                     MOV         BX,AX 
2587    89 D7                     MOV         DI,DX 
2589    8E DA                     MOV         DS,DX 
258B    80 BF 00 02 01            CMP         byte ptr 0x200[BX],0x01 
2590    75 0E                     JNE         L$318 
2592    8B 87 02 02               MOV         AX,word ptr 0x202[BX] 
2596    8B 97 04 02               MOV         DX,word ptr 0x204[BX] 
259A    05 5F 06                  ADD         AX,0x065f 
259D    E9 C9 E2                  JMP         L$57 
25A0                          L$318:
25A0    9A 00 00 00 00            CALL        strlen_ 
25A5    89 DE                     MOV         SI,BX 
25A7    01 C6                     ADD         SI,AX 
25A9    8E DF                     MOV         DS,DI 
25AB                          L$319:
25AB    39 DE                     CMP         SI,BX 
25AD    76 63                     JBE         L$323 
25AF    4E                        DEC         SI 
25B0    80 3C 2E                  CMP         byte ptr [SI],0x2e 
25B3    75 F6                     JNE         L$319 
25B5    46                        INC         SI 
25B6    BB 97 0B                  MOV         BX,offset L$592 
25B9    B9 00 00                  MOV         CX,App_DATA2 
25BC    89 F0                     MOV         AX,SI 
25BE    89 FA                     MOV         DX,DI 
25C0    9A 00 00 00 00            CALL        stricmp_ 
25C5    85 C0                     TEST        AX,AX 
25C7    75 06                     JNE         L$320 
25C9    B8 9B 0B                  MOV         AX,offset L$593 
25CC    E9 78 00                  JMP         L$328 
25CF                          L$320:
25CF    BB A5 0B                  MOV         BX,offset L$594 
25D2    B9 00 00                  MOV         CX,App_DATA2 
25D5    89 F0                     MOV         AX,SI 
25D7    89 FA                     MOV         DX,DI 
25D9    9A 00 00 00 00            CALL        stricmp_ 
25DE    85 C0                     TEST        AX,AX 
25E0    75 05                     JNE         L$321 
25E2    B8 A9 0B                  MOV         AX,offset L$595 
25E5    EB 60                     JMP         L$328 
25E7                          L$321:
25E7    BB B3 0B                  MOV         BX,offset L$596 
25EA    B9 00 00                  MOV         CX,App_DATA2 
25ED    89 F0                     MOV         AX,SI 
25EF    89 FA                     MOV         DX,DI 
25F1    9A 00 00 00 00            CALL        stricmp_ 
25F6    85 C0                     TEST        AX,AX 
25F8    74 13                     JE          L$322 
25FA    BB B8 0B                  MOV         BX,offset L$597 
25FD    B9 00 00                  MOV         CX,App_DATA2 
2600    89 F0                     MOV         AX,SI 
2602    89 FA                     MOV         DX,DI 
2604    9A 00 00 00 00            CALL        stricmp_ 
2609    85 C0                     TEST        AX,AX 
260B    75 07                     JNE         L$324 
260D                          L$322:
260D    B8 BC 0B                  MOV         AX,offset L$598 
2610    EB 35                     JMP         L$328 
2612                          L$323:
2612    EB 30                     JMP         L$327 
2614                          L$324:
2614    BB C7 0B                  MOV         BX,offset L$599 
2617    B9 00 00                  MOV         CX,App_DATA2 
261A    89 F0                     MOV         AX,SI 
261C    89 FA                     MOV         DX,DI 
261E    9A 00 00 00 00            CALL        stricmp_ 
2623    85 C0                     TEST        AX,AX 
2625    74 13                     JE          L$325 
2627    BB CB 0B                  MOV         BX,offset L$600 
262A    B9 00 00                  MOV         CX,App_DATA2 
262D    89 F0                     MOV         AX,SI 
262F    89 FA                     MOV         DX,DI 
2631    9A 00 00 00 00            CALL        stricmp_ 
2636    85 C0                     TEST        AX,AX 
2638    75 05                     JNE         L$326 
263A                          L$325:
263A    B8 D0 0B                  MOV         AX,offset L$601 
263D    EB 08                     JMP         L$328 
263F                          L$326:
263F    B8 DA 0B                  MOV         AX,offset L$602 
2642    EB 03                     JMP         L$328 
2644                          L$327:
2644    B8 E5 0B                  MOV         AX,offset L$603 
2647                          L$328:
2647    BA 00 00                  MOV         DX,App_DATA2 
264A    E9 1C E2                  JMP         L$57 

Routine Size: 204 bytes,    Routine Base: App_TEXT + 2581

264D                          long far LoadTask::GetContentSize():
264D    53                        PUSH        BX 
264E    56                        PUSH        SI 
264F    89 C3                     MOV         BX,AX 
2651    8E DA                     MOV         DS,DX 
2653    80 BF 00 02 01            CMP         byte ptr 0x200[BX],0x01 
2658    75 1F                     JNE         L$330 
265A    8B 87 02 02               MOV         AX,word ptr 0x202[BX] 
265E    8B 97 04 02               MOV         DX,word ptr 0x204[BX] 
2662    85 D2                     TEST        DX,DX 
2664    75 04                     JNE         L$329 
2666    85 C0                     TEST        AX,AX 
2668    74 0F                     JE          L$330 
266A                          L$329:
266A    89 C6                     MOV         SI,AX 
266C    8E DA                     MOV         DS,DX 
266E    8B 84 96 08               MOV         AX,word ptr 0x896[SI] 
2672    8B 94 98 08               MOV         DX,word ptr 0x898[SI] 
2676    5E                        POP         SI 
2677    5B                        POP         BX 
2678    CB                        RETF        
2679                          L$330:
2679    8B 87 12 02               MOV         AX,word ptr 0x212[BX] 
267D    8B 97 14 02               MOV         DX,word ptr 0x214[BX] 
2681    5E                        POP         SI 
2682    5B                        POP         BX 
2683    CB                        RETF        

Routine Size: 55 bytes,    Routine Base: App_TEXT + 264D

2684                          long far LoadTask::GetBytesDownloaded():
2684    53                        PUSH        BX 
2685    56                        PUSH        SI 
2686    89 C3                     MOV         BX,AX 
2688    8E DA                     MOV         DS,DX 
268A    80 BF 00 02 01            CMP         byte ptr 0x200[BX],0x01 
268F    75 1F                     JNE         L$332 
2691    8B 87 02 02               MOV         AX,word ptr 0x202[BX] 
2695    8B 97 04 02               MOV         DX,word ptr 0x204[BX] 
2699    85 D2                     TEST        DX,DX 
269B    75 04                     JNE         L$331 
269D    85 C0                     TEST        AX,AX 
269F    74 0F                     JE          L$332 
26A1                          L$331:
26A1    89 C6                     MOV         SI,AX 
26A3    8E DA                     MOV         DS,DX 
26A5    8B 84 9A 08               MOV         AX,word ptr 0x89a[SI] 
26A9    8B 94 9C 08               MOV         DX,word ptr 0x89c[SI] 
26AD    5E                        POP         SI 
26AE    5B                        POP         BX 
26AF    CB                        RETF        
26B0                          L$332:
26B0    8B 87 0E 02               MOV         AX,word ptr 0x20e[BX] 
26B4    8B 97 10 02               MOV         DX,word ptr 0x210[BX] 
26B8    5E                        POP         SI 
26B9    5B                        POP         BX 
26BA    CB                        RETF        

Routine Size: 55 bytes,    Routine Base: App_TEXT + 2684

26BB                          bool far LoadTask::IsDownloadComplete():
26BB    53                        PUSH        BX 
26BC    51                        PUSH        CX 
26BD    56                        PUSH        SI 
26BE    57                        PUSH        DI 
26BF    89 C3                     MOV         BX,AX 
26C1    8E DA                     MOV         DS,DX 
26C3    80 BF 00 02 01            CMP         byte ptr 0x200[BX],0x01 
26C8    75 50                     JNE         L$336 
26CA    8B 97 02 02               MOV         DX,word ptr 0x202[BX] 
26CE    8B 87 04 02               MOV         AX,word ptr 0x204[BX] 
26D2    85 C0                     TEST        AX,AX 
26D4    75 04                     JNE         L$333 
26D6    85 D2                     TEST        DX,DX 
26D8    74 40                     JE          L$336 
26DA                          L$333:
26DA    89 D6                     MOV         SI,DX 
26DC    8E C0                     MOV         ES,AX 
26DE    26 8B 8C 96 08            MOV         CX,word ptr ES:0x896[SI] 
26E3    26 8B 84 98 08            MOV         AX,word ptr ES:0x898[SI] 
26E8    26 8B BC 9A 08            MOV         DI,word ptr ES:0x89a[SI] 
26ED    26 8B 94 9C 08            MOV         DX,word ptr ES:0x89c[SI] 
26F2    80 BF 16 02 00            CMP         byte ptr 0x216[BX],0x00 
26F7    75 2C                     JNE         L$338 
26F9    26 8A 1C                  MOV         BL,byte ptr ES:[SI] 
26FC    80 FB 03                  CMP         BL,0x03 
26FF    74 24                     JE          L$338 
2701    85 C0                     TEST        AX,AX 
2703    7F 06                     JG          L$334 
2705    75 0E                     JNE         L$335 
2707    85 C9                     TEST        CX,CX 
2709    76 0A                     JBE         L$335 
270B                          L$334:
270B    39 C2                     CMP         DX,AX 
270D    7F 16                     JG          L$338 
270F    75 04                     JNE         L$335 
2711    39 CF                     CMP         DI,CX 
2713    73 10                     JAE         L$338 
2715                          L$335:
2715    30 C0                     XOR         AL,AL 
2717    E9 4F E1                  JMP         L$57 
271A                          L$336:
271A    8A 87 16 02               MOV         AL,byte ptr 0x216[BX] 
271E    84 C0                     TEST        AL,AL 
2720    75 03                     JNE         L$338 
2722                          L$337:
2722    E9 44 E1                  JMP         L$57 
2725                          L$338:
2725    B0 01                     MOV         AL,0x01 
2727    EB F9                     JMP         L$337 

Routine Size: 110 bytes,    Routine Base: App_TEXT + 26BB

2729                          void far App::RequestNewPage( HTTPRequest::RequestType, char const far *, HTTPOptions far * ):
2729    51                        PUSH        CX 
272A    56                        PUSH        SI 
272B    57                        PUSH        DI 
272C    55                        PUSH        BP 
272D    89 E5                     MOV         BP,SP 
272F    50                        PUSH        AX 
2730    89 C6                     MOV         SI,AX 
2732    89 56 FE                  MOV         word ptr -0x2[BP],DX 
2735    8B 7E 0C                  MOV         DI,word ptr 0xc[BP] 
2738    8B 46 0E                  MOV         AX,word ptr 0xe[BP] 
273B    85 C0                     TEST        AX,AX 
273D    75 07                     JNE         L$340 
273F    85 FF                     TEST        DI,DI 
2741    75 03                     JNE         L$340 
2743                          L$339:
2743    E9 7E 00                  JMP         L$342 
2746                          L$340:
2746    8E D8                     MOV         DS,AX 
2748    80 3D 00                  CMP         byte ptr [DI],0x00 
274B    74 F6                     JE          L$339 
274D    89 F0                     MOV         AX,SI 
274F    0E                        PUSH        CS 
2750    E8 00 00                  CALL        void far App::StopLoad() 
2753    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2756    C7 84 2A 26 00 00         MOV         word ptr 0x262a[SI],0x0000 
275C    C7 84 2C 26 00 00         MOV         word ptr 0x262c[SI],0x0000 
2762    C6 84 15 24 00            MOV         byte ptr 0x2415[SI],0x00 
2767    31 C0                     XOR         AX,AX 
2769    50                        PUSH        AX 
276A    FF 76 12                  PUSH        word ptr 0x12[BP] 
276D    FF 76 10                  PUSH        word ptr 0x10[BP] 
2770    FF 76 0E                  PUSH        word ptr 0xe[BP] 
2773    57                        PUSH        DI 
2774    88 D8                     MOV         AL,BL 
2776    98                        CBW         
2777    8D 94 E4 1F               LEA         DX,0x1fe4[SI] 
277B    89 C3                     MOV         BX,AX 
277D    89 D0                     MOV         AX,DX 
277F    8C DA                     MOV         DX,DS 
2781    0E                        PUSH        CS 
2782    E8 00 00                  CALL        void far LoadTask::Load( HTTPRequest::RequestType, char const far *, HTTPOptions far *, int ) 
2785    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2788    C6 84 14 24 01            MOV         byte ptr 0x2414[SI],0x01 
278D    C7 84 18 24 00 00         MOV         word ptr 0x2418[SI],0x0000 
2793    C7 84 1A 24 00 00         MOV         word ptr 0x241a[SI],0x0000 
2799    80 BC E4 21 01            CMP         byte ptr 0x21e4[SI],0x01 
279E    75 24                     JNE         L$342 
27A0    8B 94 E6 21               MOV         DX,word ptr 0x21e6[SI] 
27A4    8B 84 E8 21               MOV         AX,word ptr 0x21e8[SI] 
27A8    85 C0                     TEST        AX,AX 
27AA    75 04                     JNE         L$341 
27AC    85 D2                     TEST        DX,DX 
27AE    74 14                     JE          L$342 
27B0                          L$341:
27B0    31 C0                     XOR         AX,AX 
27B2    50                        PUSH        AX 
27B3    8D 84 22 1D               LEA         AX,0x1d22[SI] 
27B7    BB EF 0B                  MOV         BX,offset L$604 
27BA    B9 00 00                  MOV         CX,App_DATA2 
27BD    8C DA                     MOV         DX,DS 
27BF    9A 00 00 00 00            CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
27C4                          L$342:
27C4    89 EC                     MOV         SP,BP 
27C6                          L$343:
27C6    5D                        POP         BP 
27C7    5F                        POP         DI 
27C8    5E                        POP         SI 
27C9    59                        POP         CX 
27CA    CA 08 00                  RETF        0x0008 

Routine Size: 164 bytes,    Routine Base: App_TEXT + 2729

27CD                          void far App::OpenURL( HTTPRequest::RequestType, char const far *, HTTPOptions far * ):
27CD    51                        PUSH        CX 
27CE    56                        PUSH        SI 
27CF    57                        PUSH        DI 
27D0    55                        PUSH        BP 
27D1    89 E5                     MOV         BP,SP 
27D3    89 C7                     MOV         DI,AX 
27D5    89 D6                     MOV         SI,DX 
27D7    88 D8                     MOV         AL,BL 
27D9    FF 76 12                  PUSH        word ptr 0x12[BP] 
27DC    FF 76 10                  PUSH        word ptr 0x10[BP] 
27DF    FF 76 0E                  PUSH        word ptr 0xe[BP] 
27E2    FF 76 0C                  PUSH        word ptr 0xc[BP] 
27E5    98                        CBW         
27E6    89 C3                     MOV         BX,AX 
27E8    89 F8                     MOV         AX,DI 
27EA    0E                        PUSH        CS 
27EB    E8 00 00                  CALL        void far App::RequestNewPage( HTTPRequest::RequestType, char const far *, HTTPOptions far * ) 
27EE    8B 5E 0C                  MOV         BX,word ptr 0xc[BP] 
27F1    8B 4E 0E                  MOV         CX,word ptr 0xe[BP] 
27F4    89 F8                     MOV         AX,DI 
27F6    89 F2                     MOV         DX,SI 
27F8    0E                        PUSH        CS 
27F9    E8 00 00                  CALL        void far App::AddPageHistoryEntry( char const far * ) 
27FC    EB C8                     JMP         L$343 

Routine Size: 49 bytes,    Routine Base: App_TEXT + 27CD

27FE                          void far App::AddPageHistoryEntry( char const far * ):
27FE    56                        PUSH        SI 
27FF    57                        PUSH        DI 
2800    55                        PUSH        BP 
2801    89 E5                     MOV         BP,SP 
2803    83 EC 0A                  SUB         SP,0x000a 
2806    89 C6                     MOV         SI,AX 
2808    89 56 FE                  MOV         word ptr -0x2[BP],DX 
280B    89 DF                     MOV         DI,BX 
280D    89 4E FC                  MOV         word ptr -0x4[BP],CX 
2810    85 C9                     TEST        CX,CX 
2812    75 04                     JNE         L$344 
2814    85 DB                     TEST        BX,BX 
2816    74 68                     JE          L$346 
2818                          L$344:
2818    8E D9                     MOV         DS,CX 
281A    80 3D 00                  CMP         byte ptr [DI],0x00 
281D    74 61                     JE          L$346 
281F    89 D8                     MOV         AX,BX 
2821    89 CA                     MOV         DX,CX 
2823    9A 00 00 00 00            CALL        strlen_ 
2828    40                        INC         AX 
2829    89 46 F6                  MOV         word ptr -0xa[BP],AX 
282C    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
282F    C5 9C 1E 26               LDS         BX,dword ptr 0x261e[SI] 
2833    80 3F 00                  CMP         byte ptr [BX],0x00 
2836    74 11                     JE          L$345 
2838    89 D8                     MOV         AX,BX 
283A    8C DA                     MOV         DX,DS 
283C    9A 00 00 00 00            CALL        strlen_ 
2841    40                        INC         AX 
2842    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2845    01 84 1E 26               ADD         word ptr 0x261e[SI],AX 
2849                          L$345:
2849    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
284C    8B 94 1E 26               MOV         DX,word ptr 0x261e[SI] 
2850    03 56 F6                  ADD         DX,word ptr -0xa[BP] 
2853    8D 84 1D 26               LEA         AX,0x261d[SI] 
2857    39 C2                     CMP         DX,AX 
2859    76 51                     JBE         L$348 
285B    8D 84 1D 24               LEA         AX,0x241d[SI] 
285F    89 46 FA                  MOV         word ptr -0x6[BP],AX 
2862    8C DA                     MOV         DX,DS 
2864    9A 00 00 00 00            CALL        strlen_ 
2869    89 46 F8                  MOV         word ptr -0x8[BP],AX 
286C    85 C0                     TEST        AX,AX 
286E    75 13                     JNE         L$347 
2870    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
2873    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2876    89 84 1E 26               MOV         word ptr 0x261e[SI],AX 
287A    8C 9C 20 26               MOV         word ptr 0x2620[SI],DS 
287E    EB 2C                     JMP         L$348 
2880                          L$346:
2880    E9 10 0B                  JMP         L$422 
2883                          L$347:
2883    B8 00 02                  MOV         AX,0x0200 
2886    2B 46 F8                  SUB         AX,word ptr -0x8[BP] 
2889    48                        DEC         AX 
288A    50                        PUSH        AX 
288B    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
288E    03 5E F8                  ADD         BX,word ptr -0x8[BP] 
2891    43                        INC         BX 
2892    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
2895    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
2898    89 CA                     MOV         DX,CX 
289A    9A 00 00 00 00            CALL        memmove_ 
289F    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
28A2    40                        INC         AX 
28A3    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
28A6    29 84 1E 26               SUB         word ptr 0x261e[SI],AX 
28AA    EB 9D                     JMP         L$345 
28AC                          L$348:
28AC    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
28AF    8B 84 1E 26               MOV         AX,word ptr 0x261e[SI] 
28B3    8B 94 20 26               MOV         DX,word ptr 0x2620[SI] 
28B7    89 FB                     MOV         BX,DI 
28B9    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
28BC    9A 00 00 00 00            CALL        strcpy_ 
28C1    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
28C4    8B 84 1E 26               MOV         AX,word ptr 0x261e[SI] 
28C8    8B 94 20 26               MOV         DX,word ptr 0x2620[SI] 
28CC    03 46 F6                  ADD         AX,word ptr -0xa[BP] 
28CF    8D 9C 1D 24               LEA         BX,0x241d[SI] 
28D3    89 C1                     MOV         CX,AX 
28D5    29 D9                     SUB         CX,BX 
28D7    BB 00 02                  MOV         BX,0x0200 
28DA    29 CB                     SUB         BX,CX 
28DC    89 D9                     MOV         CX,BX 
28DE    31 DB                     XOR         BX,BX 
28E0    9A 00 00 00 00            CALL        memset_ 
28E5    EB 99                     JMP         L$346 

Routine Size: 233 bytes,    Routine Base: App_TEXT + 27FE

28E7                          void far App::DownloadURL( char const far * ):
28E7    56                        PUSH        SI 
28E8    57                        PUSH        DI 
28E9    89 C6                     MOV         SI,AX 
28EB    89 D7                     MOV         DI,DX 
28ED    85 C9                     TEST        CX,CX 
28EF    75 04                     JNE         L$349 
28F1    85 DB                     TEST        BX,BX 
28F3    74 07                     JE          L$350 
28F5                          L$349:
28F5    8E D9                     MOV         DS,CX 
28F7    80 3F 00                  CMP         byte ptr [BX],0x00 
28FA    75 17                     JNE         L$351 
28FC                          L$350:
28FC    31 C0                     XOR         AX,AX 
28FE    50                        PUSH        AX 
28FF    8D 84 22 1D               LEA         AX,0x1d22[SI] 
2903    BB 07 0C                  MOV         BX,offset L$605 
2906    B9 00 00                  MOV         CX,App_DATA2 
2909    89 FA                     MOV         DX,DI 
290B    9A 00 00 00 00            CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
2910    5F                        POP         DI 
2911    5E                        POP         SI 
2912    CB                        RETF        
2913                          L$351:
2913    31 C0                     XOR         AX,AX 
2915    50                        PUSH        AX 
2916    50                        PUSH        AX 
2917    51                        PUSH        CX 
2918    53                        PUSH        BX 
2919    31 DB                     XOR         BX,BX 
291B    89 F0                     MOV         AX,SI 
291D    0E                        PUSH        CS 
291E    E8 00 00                  CALL        void far App::RequestNewPage( HTTPRequest::RequestType, char const far *, HTTPOptions far * ) 
2921    8E DF                     MOV         DS,DI 
2923    C6 84 15 24 01            MOV         byte ptr 0x2415[SI],0x01 
2928    8D 84 E4 1F               LEA         AX,0x1fe4[SI] 
292C    89 FA                     MOV         DX,DI 
292E    0E                        PUSH        CS 
292F    E8 00 00                  CALL        char const far * far LoadTask::GetURL() 
2932    89 C3                     MOV         BX,AX 
2934    89 D1                     MOV         CX,DX 
2936    89 F0                     MOV         AX,SI 
2938    89 FA                     MOV         DX,DI 
293A    0E                        PUSH        CS 
293B    E8 00 00                  CALL        void far App::AddPageHistoryEntry( char const far * ) 
293E    5F                        POP         DI 
293F    5E                        POP         SI 
2940    CB                        RETF        

Routine Size: 90 bytes,    Routine Base: App_TEXT + 28E7

2941                          void far App::StopLoad():
2941    53                        PUSH        BX 
2942    51                        PUSH        CX 
2943    56                        PUSH        SI 
2944    89 C6                     MOV         SI,AX 
2946    89 D1                     MOV         CX,DX 
2948    31 DB                     XOR         BX,BX 
294A    0E                        PUSH        CS 
294B    E8 00 00                  CALL        void far App::SetBulkTransferActive( bool ) 
294E    8E D9                     MOV         DS,CX 
2950    C6 84 15 24 00            MOV         byte ptr 0x2415[SI],0x00 
2955    C6 84 17 24 00            MOV         byte ptr 0x2417[SI],0x00 
295A    C7 84 18 24 00 00         MOV         word ptr 0x2418[SI],0x0000 
2960    C7 84 1A 24 00 00         MOV         word ptr 0x241a[SI],0x0000 
2966    8D 84 E4 1F               LEA         AX,0x1fe4[SI] 
296A    89 CA                     MOV         DX,CX 
296C    0E                        PUSH        CS 
296D    E8 00 00                  CALL        void far LoadTask::Stop() 
2970    8D 84 FC 21               LEA         AX,0x21fc[SI] 
2974    89 CA                     MOV         DX,CX 
2976    0E                        PUSH        CS 
2977    E8 00 00                  CALL        void far LoadTask::Stop() 
297A    E9 ED DE                  JMP         L$58 

Routine Size: 60 bytes,    Routine Base: App_TEXT + 2941

297D                          void far App::FinishFileDownload():
297D    53                        PUSH        BX 
297E    51                        PUSH        CX 
297F    56                        PUSH        SI 
2980    57                        PUSH        DI 
2981    55                        PUSH        BP 
2982    89 E5                     MOV         BP,SP 
2984    83 EC 68                  SUB         SP,0x0068 
2987    89 C6                     MOV         SI,AX 
2989    89 56 FE                  MOV         word ptr -0x2[BP],DX 
298C    8E DA                     MOV         DS,DX 
298E    8B 84 EE 21               MOV         AX,word ptr 0x21ee[SI] 
2992    8B 94 F0 21               MOV         DX,word ptr 0x21f0[SI] 
2996    85 D2                     TEST        DX,DX 
2998    75 07                     JNE         L$352 
299A    85 C0                     TEST        AX,AX 
299C    75 03                     JNE         L$352 
299E    E9 C5 DE                  JMP         L$55 
29A1                          L$352:
29A1    8D 84 E4 1F               LEA         AX,0x1fe4[SI] 
29A5    8C DA                     MOV         DX,DS 
29A7    0E                        PUSH        CS 
29A8    E8 00 00                  CALL        long far LoadTask::GetBytesDownloaded() 
29AB    89 46 F8                  MOV         word ptr -0x8[BP],AX 
29AE    89 56 FA                  MOV         word ptr -0x6[BP],DX 
29B1    9A 00 00 00 00            CALL        clock_ 
29B6    89 C7                     MOV         DI,AX 
29B8    89 D3                     MOV         BX,DX 
29BA    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
29BD    8B 84 28 26               MOV         AX,word ptr 0x2628[SI] 
29C1    0B 84 26 26               OR          AX,word ptr 0x2626[SI] 
29C5    74 0A                     JE          L$353 
29C7    8B 84 26 26               MOV         AX,word ptr 0x2626[SI] 
29CB    8B 94 28 26               MOV         DX,word ptr 0x2628[SI] 
29CF    EB 08                     JMP         L$354 
29D1                          L$353:
29D1    8B 84 22 26               MOV         AX,word ptr 0x2622[SI] 
29D5    8B 94 24 26               MOV         DX,word ptr 0x2624[SI] 
29D9                          L$354:
29D9    89 D1                     MOV         CX,DX 
29DB    09 C1                     OR          CX,AX 
29DD    74 0B                     JE          L$355 
29DF    29 C7                     SUB         DI,AX 
29E1    89 7E FC                  MOV         word ptr -0x4[BP],DI 
29E4    89 DF                     MOV         DI,BX 
29E6    19 D7                     SBB         DI,DX 
29E8    EB 05                     JMP         L$356 
29EA                          L$355:
29EA    89 4E FC                  MOV         word ptr -0x4[BP],CX 
29ED    31 FF                     XOR         DI,DI 
29EF                          L$356:
29EF    57                        PUSH        DI 
29F0    FF 76 FC                  PUSH        word ptr -0x4[BP] 
29F3    FF 76 FA                  PUSH        word ptr -0x6[BP] 
29F6    FF 76 F8                  PUSH        word ptr -0x8[BP] 
29F9    BB 60 00                  MOV         BX,0x0060 
29FC    8C D2                     MOV         DX,SS 
29FE    8D 46 98                  LEA         AX,-0x68[BP] 
2A01    E8 00 00                  CALL        void far FormatDownloadResult( char far *, int, long, long unsigned ) 
2A04    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
2A08    D0 E8                     SHR         AL,0x01 
2A0A    D0 E8                     SHR         AL,0x01 
2A0C    24 01                     AND         AL,0x01 
2A0E    74 33                     JE          L$357 
2A10    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
2A13    89 FA                     MOV         DX,DI 
2A15    BB E8 03                  MOV         BX,0x03e8 
2A18    31 C9                     XOR         CX,CX 
2A1A    9A 00 00 00 00            CALL        __I4M 
2A1F    BB E8 03                  MOV         BX,0x03e8 
2A22    31 C9                     XOR         CX,CX 
2A24    9A 00 00 00 00            CALL        __I4D 
2A29    52                        PUSH        DX 
2A2A    50                        PUSH        AX 
2A2B    57                        PUSH        DI 
2A2C    FF 76 FC                  PUSH        word ptr -0x4[BP] 
2A2F    FF 76 FA                  PUSH        word ptr -0x6[BP] 
2A32    FF 76 F8                  PUSH        word ptr -0x8[BP] 
2A35    B8 00 00                  MOV         AX,App_DATA2 
2A38    50                        PUSH        AX 
2A39    B8 1A 0C                  MOV         AX,offset L$606 
2A3C    50                        PUSH        AX 
2A3D    E8 00 00                  CALL        void far NetworkStatsLog( char const far *, ... ) 
2A40    83 C4 10                  ADD         SP,0x0010 
2A43                          L$357:
2A43    31 DB                     XOR         BX,BX 
2A45    89 F0                     MOV         AX,SI 
2A47    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
2A4A    0E                        PUSH        CS 
2A4B    E8 00 00                  CALL        void far App::SetBulkTransferActive( bool ) 
2A4E    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2A51    8B 84 EE 21               MOV         AX,word ptr 0x21ee[SI] 
2A55    8B 94 F0 21               MOV         DX,word ptr 0x21f0[SI] 
2A59    C7 84 EE 21 00 00         MOV         word ptr 0x21ee[SI],0x0000 
2A5F    C7 84 F0 21 00 00         MOV         word ptr 0x21f0[SI],0x0000 
2A65    9A 00 00 00 00            CALL        fclose_ 
2A6A    8D 84 E4 1F               LEA         AX,0x1fe4[SI] 
2A6E    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
2A71    0E                        PUSH        CS 
2A72    E8 00 00                  CALL        void far LoadTask::Stop() 
2A75    31 C0                     XOR         AX,AX 
2A77    50                        PUSH        AX 
2A78    8D 84 22 1D               LEA         AX,0x1d22[SI] 
2A7C    8C D1                     MOV         CX,SS 
2A7E    8D 5E 98                  LEA         BX,-0x68[BP] 
2A81    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
2A84    9A 00 00 00 00            CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
2A89    E9 DA DD                  JMP         L$55 

Routine Size: 271 bytes,    Routine Base: App_TEXT + 297D

2A8C                          void far App::SetBulkTransferActive( bool ):
2A8C    51                        PUSH        CX 
2A8D    56                        PUSH        SI 
2A8E    57                        PUSH        DI 
2A8F    55                        PUSH        BP 
2A90    89 E5                     MOV         BP,SP 
2A92    50                        PUSH        AX 
2A93    89 C6                     MOV         SI,AX 
2A95    89 56 FE                  MOV         word ptr -0x2[BP],DX 
2A98    88 D9                     MOV         CL,BL 
2A9A    8E DA                     MOV         DS,DX 
2A9C    3A 9C 16 24               CMP         BL,byte ptr 0x2416[SI] 
2AA0    74 08                     JE          L$358 
2AA2    84 DB                     TEST        BL,BL 
2AA4    74 07                     JE          L$359 
2AA6    B0 01                     MOV         AL,0x01 
2AA8    EB 05                     JMP         L$360 
2AAA                          L$358:
2AAA    E9 02 01                  JMP         L$367 
2AAD                          L$359:
2AAD    30 C0                     XOR         AL,AL 
2AAF                          L$360:
2AAF    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2AB2    88 84 16 24               MOV         byte ptr 0x2416[SI],AL 
2AB6    8D BC E4 1F               LEA         DI,0x1fe4[SI] 
2ABA    84 C9                     TEST        CL,CL 
2ABC    75 03                     JNE         L$361 
2ABE    E9 91 00                  JMP         L$362 
2AC1                          L$361:
2AC1    9A 00 00 00 00            CALL        clock_ 
2AC6    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2AC9    89 84 22 26               MOV         word ptr 0x2622[SI],AX 
2ACD    89 94 24 26               MOV         word ptr 0x2624[SI],DX 
2AD1    C7 84 26 26 00 00         MOV         word ptr 0x2626[SI],0x0000 
2AD7    C7 84 28 26 00 00         MOV         word ptr 0x2628[SI],0x0000 
2ADD    8B 84 22 26               MOV         AX,word ptr 0x2622[SI] 
2AE1    8B 94 24 26               MOV         DX,word ptr 0x2624[SI] 
2AE5    89 84 2E 26               MOV         word ptr 0x262e[SI],AX 
2AE9    89 94 30 26               MOV         word ptr 0x2630[SI],DX 
2AED    89 F8                     MOV         AX,DI 
2AEF    8C DA                     MOV         DX,DS 
2AF1    0E                        PUSH        CS 
2AF2    E8 00 00                  CALL        long far LoadTask::GetBytesDownloaded() 
2AF5    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2AF8    89 84 32 26               MOV         word ptr 0x2632[SI],AX 
2AFC    89 94 34 26               MOV         word ptr 0x2634[SI],DX 
2B00    C7 84 36 26 00 00         MOV         word ptr 0x2636[SI],0x0000 
2B06    C7 84 38 26 00 00         MOV         word ptr 0x2638[SI],0x0000 
2B0C    C7 84 3A 26 00 00         MOV         word ptr 0x263a[SI],0x0000 
2B12    C7 84 3C 26 00 00         MOV         word ptr 0x263c[SI],0x0000 
2B18    C7 84 3E 26 00 00         MOV         word ptr 0x263e[SI],0x0000 
2B1E    C7 84 40 26 00 00         MOV         word ptr 0x2640[SI],0x0000 
2B24    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
2B28    D0 E8                     SHR         AL,0x01 
2B2A    D0 E8                     SHR         AL,0x01 
2B2C    24 01                     AND         AL,0x01 
2B2E    74 52                     JE          L$363 
2B30    36 FF 36 06 00            PUSH        word ptr SS:AppConfig far App::config+0x6 
2B35    36 FF 36 04 00            PUSH        word ptr SS:AppConfig far App::config+0x4 
2B3A    FF B4 34 26               PUSH        word ptr 0x2634[SI] 
2B3E    FF B4 32 26               PUSH        word ptr 0x2632[SI] 
2B42    B8 00 00                  MOV         AX,App_DATA2 
2B45    50                        PUSH        AX 
2B46    B8 3E 0C                  MOV         AX,offset L$607 
2B49    50                        PUSH        AX 
2B4A    E8 00 00                  CALL        void far NetworkStatsLog( char const far *, ... ) 
2B4D    83 C4 0C                  ADD         SP,0x000c 
2B50    EB 30                     JMP         L$363 
2B52                          L$362:
2B52    BB 01 00                  MOV         BX,0x0001 
2B55    89 F0                     MOV         AX,SI 
2B57    8C DA                     MOV         DX,DS 
2B59    0E                        PUSH        CS 
2B5A    E8 00 00                  CALL        void far App::MaybeLogBulkTransferStats( bool ) 
2B5D    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
2B61    D0 E8                     SHR         AL,0x01 
2B63    D0 E8                     SHR         AL,0x01 
2B65    24 01                     AND         AL,0x01 
2B67    74 19                     JE          L$363 
2B69    89 F8                     MOV         AX,DI 
2B6B    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
2B6E    0E                        PUSH        CS 
2B6F    E8 00 00                  CALL        long far LoadTask::GetBytesDownloaded() 
2B72    52                        PUSH        DX 
2B73    50                        PUSH        AX 
2B74    B8 00 00                  MOV         AX,App_DATA2 
2B77    50                        PUSH        AX 
2B78    B8 5B 0C                  MOV         AX,offset L$608 
2B7B    50                        PUSH        AX 
2B7C    E8 00 00                  CALL        void far NetworkStatsLog( char const far *, ... ) 
2B7F    83 C4 08                  ADD         SP,0x0008 
2B82                          L$363:
2B82    36 8B 1E 00 00            MOV         BX,word ptr SS:NetworkDriver far * far Platform::network 
2B87    36 A1 02 00               MOV         AX,word ptr SS:NetworkDriver far * far Platform::network+0x2 
2B8B    85 C0                     TEST        AX,AX 
2B8D    75 04                     JNE         L$364 
2B8F    85 DB                     TEST        BX,BX 
2B91    74 1C                     JE          L$367 
2B93                          L$364:
2B93    8E D8                     MOV         DS,AX 
2B95    C5 37                     LDS         SI,dword ptr [BX] 
2B97    84 C9                     TEST        CL,CL 
2B99    74 04                     JE          L$365 
2B9B    B3 01                     MOV         BL,0x01 
2B9D    EB 02                     JMP         L$366 
2B9F                          L$365:
2B9F    30 DB                     XOR         BL,BL 
2BA1                          L$366:
2BA1    30 FF                     XOR         BH,BH 
2BA3    36 A1 00 00               MOV         AX,word ptr SS:NetworkDriver far * far Platform::network 
2BA7    36 8B 16 02 00            MOV         DX,word ptr SS:NetworkDriver far * far Platform::network+0x2 
2BAC    FF 5C 10                  CALL        dword ptr 0x10[SI] 
2BAF                          L$367:
2BAF    89 EC                     MOV         SP,BP 
2BB1    5D                        POP         BP 
2BB2    5F                        POP         DI 
2BB3    5E                        POP         SI 
2BB4    59                        POP         CX 
2BB5    CB                        RETF        

Routine Size: 298 bytes,    Routine Base: App_TEXT + 2A8C

2BB6                          void far App::PumpBulkTransfer():
2BB6    53                        PUSH        BX 
2BB7    51                        PUSH        CX 
2BB8    56                        PUSH        SI 
2BB9    57                        PUSH        DI 
2BBA    89 C3                     MOV         BX,AX 
2BBC    89 D1                     MOV         CX,DX 
2BBE    36 8B 36 00 00            MOV         SI,word ptr SS:NetworkDriver far * far Platform::network 
2BC3    36 8B 16 02 00            MOV         DX,word ptr SS:NetworkDriver far * far Platform::network+0x2 
2BC8    85 D2                     TEST        DX,DX 
2BCA    75 07                     JNE         L$369 
2BCC    85 F6                     TEST        SI,SI 
2BCE    75 03                     JNE         L$369 
2BD0                          L$368:
2BD0    E9 96 DC                  JMP         L$57 
2BD3                          L$369:
2BD3    8E DA                     MOV         DS,DX 
2BD5    C5 3C                     LDS         DI,dword ptr [SI] 
2BD7    89 F0                     MOV         AX,SI 
2BD9    FF 5D 08                  CALL        dword ptr 0x8[DI] 
2BDC    8E D9                     MOV         DS,CX 
2BDE    83 87 3E 26 01            ADD         word ptr 0x263e[BX],0x0001 
2BE3    83 97 40 26 00            ADC         word ptr 0x2640[BX],0x0000 
2BE8    EB E6                     JMP         L$368 

Routine Size: 52 bytes,    Routine Base: App_TEXT + 2BB6

2BEA                          bool far App::LogZeroReadNetStats( char const far *, LoadTask far &, long unsigned far &, bool ):
2BEA    56                        PUSH        SI 
2BEB    57                        PUSH        DI 
2BEC    55                        PUSH        BP 
2BED    89 E5                     MOV         BP,SP 
2BEF    83 EC 0C                  SUB         SP,0x000c 
2BF2    89 C7                     MOV         DI,AX 
2BF4    89 56 FE                  MOV         word ptr -0x2[BP],DX 
2BF7    89 5E F8                  MOV         word ptr -0x8[BP],BX 
2BFA    89 4E FA                  MOV         word ptr -0x6[BP],CX 
2BFD    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
2C00    8B 76 0E                  MOV         SI,word ptr 0xe[BP] 
2C03    9A 00 00 00 00            CALL        clock_ 
2C08    89 46 F6                  MOV         word ptr -0xa[BP],AX 
2C0B    89 56 FC                  MOV         word ptr -0x4[BP],DX 
2C0E    89 C1                     MOV         CX,AX 
2C10    8E 5E 10                  MOV         DS,word ptr 0x10[BP] 
2C13    2B 0C                     SUB         CX,word ptr [SI] 
2C15    89 4E F4                  MOV         word ptr -0xc[BP],CX 
2C18    89 D1                     MOV         CX,DX 
2C1A    1B 4C 02                  SBB         CX,word ptr 0x2[SI] 
2C1D    75 0C                     JNE         L$370 
2C1F    81 7E F4 F4 01            CMP         word ptr -0xc[BP],0x01f4 
2C24    73 05                     JAE         L$370 
2C26    30 C0                     XOR         AL,AL 
2C28    E9 9D 00                  JMP         L$376 
2C2B                          L$370:
2C2B    89 04                     MOV         word ptr [SI],AX 
2C2D    89 54 02                  MOV         word ptr 0x2[SI],DX 
2C30    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
2C34    D0 E8                     SHR         AL,0x01 
2C36    D0 E8                     SHR         AL,0x01 
2C38    24 01                     AND         AL,0x01 
2C3A    74 61                     JE          L$373 
2C3C    B8 69 0C                  MOV         AX,offset L$609 
2C3F    BA 00 00                  MOV         DX,App_DATA2 
2C42    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
2C45    80 BF 00 02 01            CMP         byte ptr 0x200[BX],0x01 
2C4A    75 19                     JNE         L$372 
2C4C    8B 8F 02 02               MOV         CX,word ptr 0x202[BX] 
2C50    8B B7 04 02               MOV         SI,word ptr 0x204[BX] 
2C54    85 F6                     TEST        SI,SI 
2C56    75 04                     JNE         L$371 
2C58    85 C9                     TEST        CX,CX 
2C5A    74 09                     JE          L$372 
2C5C                          L$371:
2C5C    89 C8                     MOV         AX,CX 
2C5E    89 F2                     MOV         DX,SI 
2C60    9A 00 00 00 00            CALL        char const far * far HTTPRequest::GetStatusString() 
2C65                          L$372:
2C65    80 7E 12 00               CMP         byte ptr 0x12[BP],0x00 
2C69    74 34                     JE          L$374 
2C6B    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2C6E    FF B5 1A 24               PUSH        word ptr 0x241a[DI] 
2C72    FF B5 18 24               PUSH        word ptr 0x2418[DI] 
2C76    52                        PUSH        DX 
2C77    50                        PUSH        AX 
2C78    89 D8                     MOV         AX,BX 
2C7A    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
2C7D    0E                        PUSH        CS 
2C7E    E8 00 00                  CALL        long far LoadTask::GetBytesDownloaded() 
2C81    52                        PUSH        DX 
2C82    50                        PUSH        AX 
2C83    FF 76 FC                  PUSH        word ptr -0x4[BP] 
2C86    FF 76 F6                  PUSH        word ptr -0xa[BP] 
2C89    FF 76 FA                  PUSH        word ptr -0x6[BP] 
2C8C    FF 76 F8                  PUSH        word ptr -0x8[BP] 
2C8F    B8 00 00                  MOV         AX,App_DATA2 
2C92    50                        PUSH        AX 
2C93    B8 6F 0C                  MOV         AX,offset L$610 
2C96    50                        PUSH        AX 
2C97    E8 00 00                  CALL        void far NetworkStatsLog( char const far *, ... ) 
2C9A    83 C4 18                  ADD         SP,0x0018 
2C9D                          L$373:
2C9D    EB 27                     JMP         L$375 
2C9F                          L$374:
2C9F    52                        PUSH        DX 
2CA0    50                        PUSH        AX 
2CA1    89 D8                     MOV         AX,BX 
2CA3    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
2CA6    0E                        PUSH        CS 
2CA7    E8 00 00                  CALL        long far LoadTask::GetBytesDownloaded() 
2CAA    52                        PUSH        DX 
2CAB    50                        PUSH        AX 
2CAC    FF 76 FC                  PUSH        word ptr -0x4[BP] 
2CAF    FF 76 F6                  PUSH        word ptr -0xa[BP] 
2CB2    FF 76 FA                  PUSH        word ptr -0x6[BP] 
2CB5    FF 76 F8                  PUSH        word ptr -0x8[BP] 
2CB8    B8 00 00                  MOV         AX,App_DATA2 
2CBB    50                        PUSH        AX 
2CBC    B8 AB 0C                  MOV         AX,offset L$611 
2CBF    50                        PUSH        AX 
2CC0    E8 00 00                  CALL        void far NetworkStatsLog( char const far *, ... ) 
2CC3    83 C4 14                  ADD         SP,0x0014 
2CC6                          L$375:
2CC6    B0 01                     MOV         AL,0x01 
2CC8                          L$376:
2CC8    89 EC                     MOV         SP,BP 
2CCA    5D                        POP         BP 
2CCB    5F                        POP         DI 
2CCC    5E                        POP         SI 
2CCD    CA 0A 00                  RETF        0x000a 

Routine Size: 230 bytes,    Routine Base: App_TEXT + 2BEA

2CD0                          void far App::HandleEmptyRead( char const far *, LoadTask far &, long unsigned far &, bool ):
2CD0    56                        PUSH        SI 
2CD1    57                        PUSH        DI 
2CD2    55                        PUSH        BP 
2CD3    89 E5                     MOV         BP,SP 
2CD5    83 EC 06                  SUB         SP,0x0006 
2CD8    89 C6                     MOV         SI,AX 
2CDA    89 56 FE                  MOV         word ptr -0x2[BP],DX 
2CDD    89 5E FA                  MOV         word ptr -0x6[BP],BX 
2CE0    89 4E FC                  MOV         word ptr -0x4[BP],CX 
2CE3    8B 7E 0A                  MOV         DI,word ptr 0xa[BP] 
2CE6    89 F8                     MOV         AX,DI 
2CE8    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
2CEB    0E                        PUSH        CS 
2CEC    E8 00 00                  CALL        bool far LoadTask::HasContent() 
2CEF    84 C0                     TEST        AL,AL 
2CF1    74 D5                     JE          L$376 
2CF3    89 F8                     MOV         AX,DI 
2CF5    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
2CF8    0E                        PUSH        CS 
2CF9    E8 00 00                  CALL        bool far LoadTask::IsDownloadComplete() 
2CFC    84 C0                     TEST        AL,AL 
2CFE    75 C8                     JNE         L$376 
2D00    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
2D03    8B 95 0A 02               MOV         DX,word ptr 0x20a[DI] 
2D07    8B 85 0C 02               MOV         AX,word ptr 0x20c[DI] 
2D0B    85 C0                     TEST        AX,AX 
2D0D    75 04                     JNE         L$377 
2D0F    85 D2                     TEST        DX,DX 
2D11    74 0F                     JE          L$378 
2D13                          L$377:
2D13    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2D16    83 84 3A 26 01            ADD         word ptr 0x263a[SI],0x0001 
2D1B    83 94 3C 26 00            ADC         word ptr 0x263c[SI],0x0000 
2D20    EB A6                     JMP         L$376 
2D22                          L$378:
2D22    36 8B 1E 00 00            MOV         BX,word ptr SS:NetworkDriver far * far Platform::network 
2D27    36 8B 16 02 00            MOV         DX,word ptr SS:NetworkDriver far * far Platform::network+0x2 
2D2C    85 D2                     TEST        DX,DX 
2D2E    75 04                     JNE         L$379 
2D30    85 DB                     TEST        BX,BX 
2D32    74 0B                     JE          L$380 
2D34                          L$379:
2D34    8E DA                     MOV         DS,DX 
2D36    C5 0F                     LDS         CX,dword ptr [BX] 
2D38    89 D8                     MOV         AX,BX 
2D3A    89 CB                     MOV         BX,CX 
2D3C    FF 5F 0C                  CALL        dword ptr 0xc[BX] 
2D3F                          L$380:
2D3F    8A 46 12                  MOV         AL,byte ptr 0x12[BP] 
2D42    84 C0                     TEST        AL,AL 
2D44    74 02                     JE          L$381 
2D46    B0 01                     MOV         AL,0x01 
2D48                          L$381:
2D48    30 E4                     XOR         AH,AH 
2D4A    50                        PUSH        AX 
2D4B    FF 76 10                  PUSH        word ptr 0x10[BP] 
2D4E    FF 76 0E                  PUSH        word ptr 0xe[BP] 
2D51    FF 76 0C                  PUSH        word ptr 0xc[BP] 
2D54    57                        PUSH        DI 
2D55    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
2D58    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
2D5B    89 F0                     MOV         AX,SI 
2D5D    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
2D60    0E                        PUSH        CS 
2D61    E8 00 00                  CALL        bool far App::LogZeroReadNetStats( char const far *, LoadTask far &, long unsigned far &, bool ) 
2D64    84 C0                     TEST        AL,AL 
2D66    75 03                     JNE         L$383 
2D68                          L$382:
2D68    E9 5D FF                  JMP         L$376 
2D6B                          L$383:
2D6B    89 F8                     MOV         AX,DI 
2D6D    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
2D70    0E                        PUSH        CS 
2D71    E8 00 00                  CALL        void far LoadTask::RefreshReceiveWindow() 
2D74    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
2D78    D0 E8                     SHR         AL,0x01 
2D7A    D0 E8                     SHR         AL,0x01 
2D7C    24 01                     AND         AL,0x01 
2D7E    74 E8                     JE          L$382 
2D80    36 8B 36 00 00            MOV         SI,word ptr SS:NetworkDriver far * far Platform::network 
2D85    36 8B 16 02 00            MOV         DX,word ptr SS:NetworkDriver far * far Platform::network+0x2 
2D8A    85 D2                     TEST        DX,DX 
2D8C    75 04                     JNE         L$384 
2D8E    85 F6                     TEST        SI,SI 
2D90    74 D6                     JE          L$382 
2D92                          L$384:
2D92    8E DA                     MOV         DS,DX 
2D94    C5 3C                     LDS         DI,dword ptr [SI] 
2D96    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
2D99    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
2D9C    89 F0                     MOV         AX,SI 
2D9E    FF 5D 2C                  CALL        dword ptr 0x2c[DI] 
2DA1    EB C5                     JMP         L$382 

Routine Size: 211 bytes,    Routine Base: App_TEXT + 2CD0

2DA3                          void far App::UpdateIdleNetwork():
2DA3    53                        PUSH        BX 
2DA4    51                        PUSH        CX 
2DA5    56                        PUSH        SI 
2DA6    55                        PUSH        BP 
2DA7    31 ED                     XOR         BP,BP 
2DA9    89 C3                     MOV         BX,AX 
2DAB    89 D1                     MOV         CX,DX 
2DAD    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
2DB1    24 01                     AND         AL,0x01 
2DB3    74 03                     JE          L$386 
2DB5                          L$385:
2DB5    E9 84 00                  JMP         L$391 
2DB8                          L$386:
2DB8    8B 96 00 00               MOV         DX,word ptr NetworkDriver far * far Platform::network[BP] 
2DBC    36 A1 02 00               MOV         AX,word ptr SS:NetworkDriver far * far Platform::network+0x2 
2DC0    85 C0                     TEST        AX,AX 
2DC2    75 04                     JNE         L$387 
2DC4    85 D2                     TEST        DX,DX 
2DC6    74 ED                     JE          L$385 
2DC8                          L$387:
2DC8    8D 87 E4 1F               LEA         AX,0x1fe4[BX] 
2DCC    89 CA                     MOV         DX,CX 
2DCE    0E                        PUSH        CS 
2DCF    E8 00 00                  CALL        bool far LoadTask::NeedsNetworkIdle() 
2DD2    84 C0                     TEST        AL,AL 
2DD4    75 0E                     JNE         L$388 
2DD6    8D 87 FC 21               LEA         AX,0x21fc[BX] 
2DDA    89 CA                     MOV         DX,CX 
2DDC    0E                        PUSH        CS 
2DDD    E8 00 00                  CALL        bool far LoadTask::NeedsNetworkIdle() 
2DE0    84 C0                     TEST        AL,AL 
2DE2    74 0F                     JE          L$389 
2DE4                          L$388:
2DE4    8E D9                     MOV         DS,CX 
2DE6    8D B7 E4 02               LEA         SI,0x2e4[BX] 
2DEA    8B 44 02                  MOV         AX,word ptr 0x2[SI] 
2DED    2B 04                     SUB         AX,word ptr [SI] 
2DEF    85 C0                     TEST        AX,AX 
2DF1    7E 3B                     JLE         L$390 
2DF3                          L$389:
2DF3    8D 87 E4 1F               LEA         AX,0x1fe4[BX] 
2DF7    89 CA                     MOV         DX,CX 
2DF9    0E                        PUSH        CS 
2DFA    E8 00 00                  CALL        bool far LoadTask::IsBusy() 
2DFD    84 C0                     TEST        AL,AL 
2DFF    75 3B                     JNE         L$391 
2E01    8D 87 FC 21               LEA         AX,0x21fc[BX] 
2E05    89 CA                     MOV         DX,CX 
2E07    0E                        PUSH        CS 
2E08    E8 00 00                  CALL        bool far LoadTask::IsBusy() 
2E0B    84 C0                     TEST        AL,AL 
2E0D    75 2D                     JNE         L$391 
2E0F    8E D9                     MOV         DS,CX 
2E11    8D B7 F0 12               LEA         SI,0x12f0[BX] 
2E15    80 7C 04 05               CMP         byte ptr 0x4[SI],0x05 
2E19    75 21                     JNE         L$391 
2E1B    80 7F 40 00               CMP         byte ptr 0x40[BX],0x00 
2E1F    74 1B                     JE          L$391 
2E21    81 C3 E4 02               ADD         BX,0x02e4 
2E25    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
2E28    2B 07                     SUB         AX,word ptr [BX] 
2E2A    85 C0                     TEST        AX,AX 
2E2C    7F 0E                     JG          L$391 
2E2E                          L$390:
2E2E    C5 9E 00 00               LDS         BX,dword ptr NetworkDriver far * far Platform::network[BP] 
2E32    C4 37                     LES         SI,dword ptr [BX] 
2E34    89 D8                     MOV         AX,BX 
2E36    8C DA                     MOV         DX,DS 
2E38    26 FF 5C 0C               CALL        dword ptr ES:0xc[SI] 
2E3C                          L$391:
2E3C    5D                        POP         BP 
2E3D    E9 2A DA                  JMP         L$58 

Routine Size: 157 bytes,    Routine Base: App_TEXT + 2DA3

2E40                          void far App::MaybeLogBulkTransferStats( bool ):
2E40    51                        PUSH        CX 
2E41    56                        PUSH        SI 
2E42    57                        PUSH        DI 
2E43    55                        PUSH        BP 
2E44    89 E5                     MOV         BP,SP 
2E46    83 EC 18                  SUB         SP,0x0018 
2E49    89 C6                     MOV         SI,AX 
2E4B    89 56 FE                  MOV         word ptr -0x2[BP],DX 
2E4E    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
2E52    D0 E8                     SHR         AL,0x01 
2E54    D0 E8                     SHR         AL,0x01 
2E56    24 01                     AND         AL,0x01 
2E58    75 03                     JNE         L$393 
2E5A                          L$392:
2E5A    E9 52 FD                  JMP         L$367 
2E5D                          L$393:
2E5D    9A 00 00 00 00            CALL        clock_ 
2E62    89 46 F6                  MOV         word ptr -0xa[BP],AX 
2E65    89 56 F8                  MOV         word ptr -0x8[BP],DX 
2E68    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2E6B    2B 84 2E 26               SUB         AX,word ptr 0x262e[SI] 
2E6F    89 46 FA                  MOV         word ptr -0x6[BP],AX 
2E72    1B 94 30 26               SBB         DX,word ptr 0x2630[SI] 
2E76    89 56 FC                  MOV         word ptr -0x4[BP],DX 
2E79    84 DB                     TEST        BL,BL 
2E7B    75 09                     JNE         L$394 
2E7D    85 D2                     TEST        DX,DX 
2E7F    75 05                     JNE         L$394 
2E81    3D F4 01                  CMP         AX,0x01f4 
2E84    72 D4                     JB          L$392 
2E86                          L$394:
2E86    8D 84 E4 1F               LEA         AX,0x1fe4[SI] 
2E8A    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
2E8D    0E                        PUSH        CS 
2E8E    E8 00 00                  CALL        long far LoadTask::GetBytesDownloaded() 
2E91    89 46 EE                  MOV         word ptr -0x12[BP],AX 
2E94    89 D7                     MOV         DI,DX 
2E96    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2E99    2B 84 32 26               SUB         AX,word ptr 0x2632[SI] 
2E9D    89 46 EA                  MOV         word ptr -0x16[BP],AX 
2EA0    89 D0                     MOV         AX,DX 
2EA2    1B 84 34 26               SBB         AX,word ptr 0x2634[SI] 
2EA6    89 46 EC                  MOV         word ptr -0x14[BP],AX 
2EA9    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
2EAC    2B 84 22 26               SUB         AX,word ptr 0x2622[SI] 
2EB0    89 46 F0                  MOV         word ptr -0x10[BP],AX 
2EB3    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
2EB6    1B 84 24 26               SBB         AX,word ptr 0x2624[SI] 
2EBA    89 46 F2                  MOV         word ptr -0xe[BP],AX 
2EBD    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
2EC0    8B 56 F2                  MOV         DX,word ptr -0xe[BP] 
2EC3    BB E8 03                  MOV         BX,0x03e8 
2EC6    31 C9                     XOR         CX,CX 
2EC8    9A 00 00 00 00            CALL        __I4M 
2ECD    BB E8 03                  MOV         BX,0x03e8 
2ED0    31 C9                     XOR         CX,CX 
2ED2    9A 00 00 00 00            CALL        __I4D 
2ED7    89 46 F4                  MOV         word ptr -0xc[BP],AX 
2EDA    89 56 E8                  MOV         word ptr -0x18[BP],DX 
2EDD    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
2EE0    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
2EE3    BB E8 03                  MOV         BX,0x03e8 
2EE6    31 C9                     XOR         CX,CX 
2EE8    9A 00 00 00 00            CALL        __I4M 
2EED    BB E8 03                  MOV         BX,0x03e8 
2EF0    31 C9                     XOR         CX,CX 
2EF2    9A 00 00 00 00            CALL        __I4D 
2EF7    36 FF 36 06 00            PUSH        word ptr SS:AppConfig far App::config+0x6 
2EFC    36 FF 36 04 00            PUSH        word ptr SS:AppConfig far App::config+0x4 
2F01    FF B4 40 26               PUSH        word ptr 0x2640[SI] 
2F05    FF B4 3E 26               PUSH        word ptr 0x263e[SI] 
2F09    FF B4 3C 26               PUSH        word ptr 0x263c[SI] 
2F0D    FF B4 3A 26               PUSH        word ptr 0x263a[SI] 
2F11    FF B4 38 26               PUSH        word ptr 0x2638[SI] 
2F15    FF B4 36 26               PUSH        word ptr 0x2636[SI] 
2F19    FF 76 EC                  PUSH        word ptr -0x14[BP] 
2F1C    FF 76 EA                  PUSH        word ptr -0x16[BP] 
2F1F    57                        PUSH        DI 
2F20    FF 76 EE                  PUSH        word ptr -0x12[BP] 
2F23    52                        PUSH        DX 
2F24    50                        PUSH        AX 
2F25    FF 76 FC                  PUSH        word ptr -0x4[BP] 
2F28    FF 76 FA                  PUSH        word ptr -0x6[BP] 
2F2B    FF 76 E8                  PUSH        word ptr -0x18[BP] 
2F2E    FF 76 F4                  PUSH        word ptr -0xc[BP] 
2F31    FF 76 F2                  PUSH        word ptr -0xe[BP] 
2F34    FF 76 F0                  PUSH        word ptr -0x10[BP] 
2F37    B8 00 00                  MOV         AX,App_DATA2 
2F3A    50                        PUSH        AX 
2F3B    B8 DD 0C                  MOV         AX,offset L$612 
2F3E    50                        PUSH        AX 
2F3F    E8 00 00                  CALL        void far NetworkStatsLog( char const far *, ... ) 
2F42    83 C4 2C                  ADD         SP,0x002c 
2F45    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
2F48    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2F4B    89 84 2E 26               MOV         word ptr 0x262e[SI],AX 
2F4F    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
2F52    89 84 30 26               MOV         word ptr 0x2630[SI],AX 
2F56    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
2F59    89 84 32 26               MOV         word ptr 0x2632[SI],AX 
2F5D    89 BC 34 26               MOV         word ptr 0x2634[SI],DI 
2F61    C7 84 36 26 00 00         MOV         word ptr 0x2636[SI],0x0000 
2F67    C7 84 38 26 00 00         MOV         word ptr 0x2638[SI],0x0000 
2F6D    C7 84 3A 26 00 00         MOV         word ptr 0x263a[SI],0x0000 
2F73    C7 84 3C 26 00 00         MOV         word ptr 0x263c[SI],0x0000 
2F79    C7 84 3E 26 00 00         MOV         word ptr 0x263e[SI],0x0000 
2F7F    C7 84 40 26 00 00         MOV         word ptr 0x2640[SI],0x0000 
2F85    E9 27 FC                  JMP         L$367 

Routine Size: 328 bytes,    Routine Base: App_TEXT + 2E40

2F88                          void far App::LogLoadTaskNetStats( char const far *, LoadTask far &, bool ):
2F88    56                        PUSH        SI 
2F89    57                        PUSH        DI 
2F8A    55                        PUSH        BP 
2F8B    89 E5                     MOV         BP,SP 
2F8D    83 EC 28                  SUB         SP,0x0028 
2F90    89 C7                     MOV         DI,AX 
2F92    89 56 FE                  MOV         word ptr -0x2[BP],DX 
2F95    89 5E DE                  MOV         word ptr -0x22[BP],BX 
2F98    89 4E E0                  MOV         word ptr -0x20[BP],CX 
2F9B    8B 76 0A                  MOV         SI,word ptr 0xa[BP] 
2F9E    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
2FA2    D0 E8                     SHR         AL,0x01 
2FA4    D0 E8                     SHR         AL,0x01 
2FA6    24 01                     AND         AL,0x01 
2FA8    75 03                     JNE         L$395 
2FAA    E9 48 02                  JMP         L$412 
2FAD                          L$395:
2FAD    89 56 E6                  MOV         word ptr -0x1a[BP],DX 
2FB0    89 FB                     MOV         BX,DI 
2FB2    81 C3 42 26               ADD         BX,0x2642 
2FB6    89 5E EC                  MOV         word ptr -0x14[BP],BX 
2FB9    89 56 F2                  MOV         word ptr -0xe[BP],DX 
2FBC    89 FB                     MOV         BX,DI 
2FBE    81 C3 46 26               ADD         BX,0x2646 
2FC2    89 5E F0                  MOV         word ptr -0x10[BP],BX 
2FC5    89 56 F8                  MOV         word ptr -0x8[BP],DX 
2FC8    89 FB                     MOV         BX,DI 
2FCA    81 C3 A6 26               ADD         BX,0x26a6 
2FCE    89 5E F6                  MOV         word ptr -0xa[BP],BX 
2FD1    89 56 FA                  MOV         word ptr -0x6[BP],DX 
2FD4    89 FB                     MOV         BX,DI 
2FD6    81 C3 B2 26               ADD         BX,0x26b2 
2FDA    89 5E F4                  MOV         word ptr -0xc[BP],BX 
2FDD    8D 85 FC 21               LEA         AX,0x21fc[DI] 
2FE1    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
2FE4    3B 56 FE                  CMP         DX,word ptr -0x2[BP] 
2FE7    75 37                     JNE         L$396 
2FE9    39 C6                     CMP         SI,AX 
2FEB    75 33                     JNE         L$396 
2FED    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
2FF0    89 46 E6                  MOV         word ptr -0x1a[BP],AX 
2FF3    89 FB                     MOV         BX,DI 
2FF5    81 C3 44 26               ADD         BX,0x2644 
2FF9    89 5E EC                  MOV         word ptr -0x14[BP],BX 
2FFC    89 46 F2                  MOV         word ptr -0xe[BP],AX 
2FFF    89 FB                     MOV         BX,DI 
3001    81 C3 76 26               ADD         BX,0x2676 
3005    89 5E F0                  MOV         word ptr -0x10[BP],BX 
3008    89 46 F8                  MOV         word ptr -0x8[BP],AX 
300B    89 FB                     MOV         BX,DI 
300D    81 C3 AA 26               ADD         BX,0x26aa 
3011    89 5E F6                  MOV         word ptr -0xa[BP],BX 
3014    89 46 FA                  MOV         word ptr -0x6[BP],AX 
3017    89 FB                     MOV         BX,DI 
3019    81 C3 B6 26               ADD         BX,0x26b6 
301D    89 5E F4                  MOV         word ptr -0xc[BP],BX 
3020                          L$396:
3020    C7 46 EE FF FF            MOV         word ptr -0x12[BP],0xffff 
3025    C7 46 DC 53 0D            MOV         word ptr -0x24[BP],offset L$613 
302A    C7 46 FC 00 00            MOV         word ptr -0x4[BP],App_DATA2 
302F    89 F0                     MOV         AX,SI 
3031    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
3034    0E                        PUSH        CS 
3035    E8 00 00                  CALL        char const far * far LoadTask::GetURL() 
3038    89 46 DA                  MOV         word ptr -0x26[BP],AX 
303B    89 56 D8                  MOV         word ptr -0x28[BP],DX 
303E    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
3041    80 BC 00 02 01            CMP         byte ptr 0x200[SI],0x01 
3046    75 45                     JNE         L$399 
3048    8B 94 02 02               MOV         DX,word ptr 0x202[SI] 
304C    8B 84 04 02               MOV         AX,word ptr 0x204[SI] 
3050    85 C0                     TEST        AX,AX 
3052    75 04                     JNE         L$397 
3054    85 D2                     TEST        DX,DX 
3056    74 2E                     JE          L$398 
3058                          L$397:
3058    89 D3                     MOV         BX,DX 
305A    8E D8                     MOV         DS,AX 
305C    8A 07                     MOV         AL,byte ptr [BX] 
305E    98                        CBW         
305F    89 46 EE                  MOV         word ptr -0x12[BP],AX 
3062    89 D0                     MOV         AX,DX 
3064    8C DA                     MOV         DX,DS 
3066    9A 00 00 00 00            CALL        char const far * far HTTPRequest::GetStatusString() 
306B    89 46 DC                  MOV         word ptr -0x24[BP],AX 
306E    89 56 FC                  MOV         word ptr -0x4[BP],DX 
3071    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
3074    8B 84 02 02               MOV         AX,word ptr 0x202[SI] 
3078    8B 94 04 02               MOV         DX,word ptr 0x204[SI] 
307C    40                        INC         AX 
307D    40                        INC         AX 
307E    89 46 DA                  MOV         word ptr -0x26[BP],AX 
3081    89 56 D8                  MOV         word ptr -0x28[BP],DX 
3084    EB 21                     JMP         L$401 
3086                          L$398:
3086    C7 46 DC 59 0D            MOV         word ptr -0x24[BP],offset L$614 
308B    EB 15                     JMP         L$400 
308D                          L$399:
308D    8B 94 02 02               MOV         DX,word ptr 0x202[SI] 
3091    8B 84 04 02               MOV         AX,word ptr 0x204[SI] 
3095    85 C0                     TEST        AX,AX 
3097    75 0E                     JNE         L$401 
3099    85 D2                     TEST        DX,DX 
309B    75 0A                     JNE         L$401 
309D    C7 46 DC 64 0D            MOV         word ptr -0x24[BP],offset L$615 
30A2                          L$400:
30A2    C7 46 FC 00 00            MOV         word ptr -0x4[BP],App_DATA2 
30A7                          L$401:
30A7    89 F0                     MOV         AX,SI 
30A9    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
30AC    0E                        PUSH        CS 
30AD    E8 00 00                  CALL        long far LoadTask::GetBytesDownloaded() 
30B0    89 46 E2                  MOV         word ptr -0x1e[BP],AX 
30B3    89 56 EA                  MOV         word ptr -0x16[BP],DX 
30B6    9A 00 00 00 00            CALL        clock_ 
30BB    89 46 E4                  MOV         word ptr -0x1c[BP],AX 
30BE    89 56 E8                  MOV         word ptr -0x18[BP],DX 
30C1    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
30C4    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
30C7    8B 5E EC                  MOV         BX,word ptr -0x14[BP] 
30CA    3B 07                     CMP         AX,word ptr [BX] 
30CC    75 15                     JNE         L$402 
30CE    8B 5E F0                  MOV         BX,word ptr -0x10[BP] 
30D1    8B 4E F2                  MOV         CX,word ptr -0xe[BP] 
30D4    8B 46 DC                  MOV         AX,word ptr -0x24[BP] 
30D7    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
30DA    9A 00 00 00 00            CALL        strcmp_ 
30DF    85 C0                     TEST        AX,AX 
30E1    74 02                     JE          L$403 
30E3                          L$402:
30E3    B0 01                     MOV         AL,0x01 
30E5                          L$403:
30E5    88 C4                     MOV         AH,AL 
30E7    8B 56 EA                  MOV         DX,word ptr -0x16[BP] 
30EA    C5 5E F6                  LDS         BX,dword ptr -0xa[BP] 
30ED    3B 57 02                  CMP         DX,word ptr 0x2[BX] 
30F0    75 07                     JNE         L$404 
30F2    8B 56 E2                  MOV         DX,word ptr -0x1e[BP] 
30F5    3B 17                     CMP         DX,word ptr [BX] 
30F7    74 04                     JE          L$405 
30F9                          L$404:
30F9    B0 01                     MOV         AL,0x01 
30FB    EB 02                     JMP         L$406 
30FD                          L$405:
30FD    30 C0                     XOR         AL,AL 
30FF                          L$406:
30FF    80 7E 0E 00               CMP         byte ptr 0xe[BP],0x00 
3103    75 21                     JNE         L$407 
3105    84 E4                     TEST        AH,AH 
3107    75 1D                     JNE         L$407 
3109    84 C0                     TEST        AL,AL 
310B    74 2D                     JE          L$409 
310D    8B 56 E4                  MOV         DX,word ptr -0x1c[BP] 
3110    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
3113    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
3116    2B 17                     SUB         DX,word ptr [BX] 
3118    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
311B    1B 47 02                  SBB         AX,word ptr 0x2[BX] 
311E    75 06                     JNE         L$407 
3120    81 FA F4 01               CMP         DX,0x01f4 
3124    72 14                     JB          L$409 
3126                          L$407:
3126    83 7E D8 00               CMP         word ptr -0x28[BP],0x0000 
312A    75 06                     JNE         L$408 
312C    83 7E DA 00               CMP         word ptr -0x26[BP],0x0000 
3130    74 0B                     JE          L$410 
3132                          L$408:
3132    8B 46 DA                  MOV         AX,word ptr -0x26[BP] 
3135    8B 56 D8                  MOV         DX,word ptr -0x28[BP] 
3138    EB 09                     JMP         L$411 
313A                          L$409:
313A    E9 B8 00                  JMP         L$412 
313D                          L$410:
313D    B8 69 0D                  MOV         AX,offset L$616 
3140    BA 00 00                  MOV         DX,App_DATA2 
3143                          L$411:
3143    52                        PUSH        DX 
3144    50                        PUSH        AX 
3145    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
3148    FF B5 1A 24               PUSH        word ptr 0x241a[DI] 
314C    FF B5 18 24               PUSH        word ptr 0x2418[DI] 
3150    8A 9D 14 24               MOV         BL,byte ptr 0x2414[DI] 
3154    30 FF                     XOR         BH,BH 
3156    53                        PUSH        BX 
3157    89 F0                     MOV         AX,SI 
3159    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
315C    0E                        PUSH        CS 
315D    E8 00 00                  CALL        bool far LoadTask::IsDownloadComplete() 
3160    30 E4                     XOR         AH,AH 
3162    50                        PUSH        AX 
3163    89 F0                     MOV         AX,SI 
3165    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
3168    0E                        PUSH        CS 
3169    E8 00 00                  CALL        bool far LoadTask::IsBusy() 
316C    88 C3                     MOV         BL,AL 
316E    53                        PUSH        BX 
316F    89 F0                     MOV         AX,SI 
3171    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
3174    0E                        PUSH        CS 
3175    E8 00 00                  CALL        bool far LoadTask::HasContent() 
3178    30 E4                     XOR         AH,AH 
317A    50                        PUSH        AX 
317B    89 F0                     MOV         AX,SI 
317D    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
3180    0E                        PUSH        CS 
3181    E8 00 00                  CALL        long far LoadTask::GetContentSize() 
3184    52                        PUSH        DX 
3185    50                        PUSH        AX 
3186    FF 76 EA                  PUSH        word ptr -0x16[BP] 
3189    FF 76 E2                  PUSH        word ptr -0x1e[BP] 
318C    FF 76 FC                  PUSH        word ptr -0x4[BP] 
318F    FF 76 DC                  PUSH        word ptr -0x24[BP] 
3192    FF 76 EE                  PUSH        word ptr -0x12[BP] 
3195    FF 76 E8                  PUSH        word ptr -0x18[BP] 
3198    FF 76 E4                  PUSH        word ptr -0x1c[BP] 
319B    FF 76 E0                  PUSH        word ptr -0x20[BP] 
319E    FF 76 DE                  PUSH        word ptr -0x22[BP] 
31A1    B8 00 00                  MOV         AX,App_DATA2 
31A4    50                        PUSH        AX 
31A5    B8 6A 0D                  MOV         AX,offset L$617 
31A8    50                        PUSH        AX 
31A9    E8 00 00                  CALL        void far NetworkStatsLog( char const far *, ... ) 
31AC    83 C4 2A                  ADD         SP,0x002a 
31AF    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
31B2    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
31B5    8B 5E EC                  MOV         BX,word ptr -0x14[BP] 
31B8    89 07                     MOV         word ptr [BX],AX 
31BA    B8 2F 00                  MOV         AX,0x002f 
31BD    50                        PUSH        AX 
31BE    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
31C1    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
31C4    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
31C7    8B 56 F2                  MOV         DX,word ptr -0xe[BP] 
31CA    9A 00 00 00 00            CALL        strncpy_ 
31CF    C5 5E F0                  LDS         BX,dword ptr -0x10[BP] 
31D2    C6 47 2F 00               MOV         byte ptr 0x2f[BX],0x00 
31D6    8B 46 E2                  MOV         AX,word ptr -0x1e[BP] 
31D9    C5 5E F6                  LDS         BX,dword ptr -0xa[BP] 
31DC    89 07                     MOV         word ptr [BX],AX 
31DE    8B 46 EA                  MOV         AX,word ptr -0x16[BP] 
31E1    89 47 02                  MOV         word ptr 0x2[BX],AX 
31E4    8B 46 E4                  MOV         AX,word ptr -0x1c[BP] 
31E7    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
31EA    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
31ED    89 07                     MOV         word ptr [BX],AX 
31EF    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
31F2    89 47 02                  MOV         word ptr 0x2[BX],AX 
31F5                          L$412:
31F5    89 EC                     MOV         SP,BP 
31F7    5D                        POP         BP 
31F8    5F                        POP         DI 
31F9    5E                        POP         SI 
31FA    CA 06 00                  RETF        0x0006 

Routine Size: 629 bytes,    Routine Base: App_TEXT + 2F88

31FD                          void far App::MaybeLogLoopNetStats( bool ):
31FD    51                        PUSH        CX 
31FE    56                        PUSH        SI 
31FF    57                        PUSH        DI 
3200    55                        PUSH        BP 
3201    89 E5                     MOV         BP,SP 
3203    50                        PUSH        AX 
3204    89 C6                     MOV         SI,AX 
3206    89 56 FE                  MOV         word ptr -0x2[BP],DX 
3209    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
320D    D0 E8                     SHR         AL,0x01 
320F    D0 E8                     SHR         AL,0x01 
3211    24 01                     AND         AL,0x01 
3213    75 03                     JNE         L$414 
3215                          L$413:
3215    E9 97 F9                  JMP         L$367 
3218                          L$414:
3218    9A 00 00 00 00            CALL        clock_ 
321D    89 C7                     MOV         DI,AX 
321F    89 D1                     MOV         CX,DX 
3221    84 DB                     TEST        BL,BL 
3223    75 12                     JNE         L$415 
3225    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
3228    2B 84 AE 26               SUB         AX,word ptr 0x26ae[SI] 
322C    1B 94 B0 26               SBB         DX,word ptr 0x26b0[SI] 
3230    75 05                     JNE         L$415 
3232    3D F4 01                  CMP         AX,0x01f4 
3235    72 DE                     JB          L$413 
3237                          L$415:
3237    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
323A    89 BC AE 26               MOV         word ptr 0x26ae[SI],DI 
323E    89 8C B0 26               MOV         word ptr 0x26b0[SI],CX 
3242    8A 84 16 24               MOV         AL,byte ptr 0x2416[SI] 
3246    30 E4                     XOR         AH,AH 
3248    50                        PUSH        AX 
3249    FF B4 1A 24               PUSH        word ptr 0x241a[SI] 
324D    FF B4 18 24               PUSH        word ptr 0x2418[SI] 
3251    8D 9C E4 02               LEA         BX,0x2e4[SI] 
3255    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
3258    2B 17                     SUB         DX,word ptr [BX] 
325A    85 D2                     TEST        DX,DX 
325C    7E 04                     JLE         L$416 
325E    B0 01                     MOV         AL,0x01 
3260    EB 02                     JMP         L$417 
3262                          L$416:
3262    30 C0                     XOR         AL,AL 
3264                          L$417:
3264    30 E4                     XOR         AH,AH 
3266    50                        PUSH        AX 
3267    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
326A    8A 44 40                  MOV         AL,byte ptr 0x40[SI] 
326D    84 C0                     TEST        AL,AL 
326F    74 02                     JE          L$418 
3271    B0 01                     MOV         AL,0x01 
3273                          L$418:
3273    30 E4                     XOR         AH,AH 
3275    50                        PUSH        AX 
3276    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
3279    8D 9C F0 12               LEA         BX,0x12f0[SI] 
327D    80 7F 04 05               CMP         byte ptr 0x4[BX],0x05 
3281    75 04                     JNE         L$419 
3283    B0 01                     MOV         AL,0x01 
3285    EB 02                     JMP         L$420 
3287                          L$419:
3287    30 C0                     XOR         AL,AL 
3289                          L$420:
3289    30 E4                     XOR         AH,AH 
328B    50                        PUSH        AX 
328C    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
328F    8A 84 14 24               MOV         AL,byte ptr 0x2414[SI] 
3293    50                        PUSH        AX 
3294    8D 9C FC 21               LEA         BX,0x21fc[SI] 
3298    89 D8                     MOV         AX,BX 
329A    8C DA                     MOV         DX,DS 
329C    0E                        PUSH        CS 
329D    E8 00 00                  CALL        bool far LoadTask::HasContent() 
32A0    30 E4                     XOR         AH,AH 
32A2    50                        PUSH        AX 
32A3    89 D8                     MOV         AX,BX 
32A5    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
32A8    0E                        PUSH        CS 
32A9    E8 00 00                  CALL        bool far LoadTask::IsBusy() 
32AC    30 E4                     XOR         AH,AH 
32AE    50                        PUSH        AX 
32AF    8D 9C E4 1F               LEA         BX,0x1fe4[SI] 
32B3    89 D8                     MOV         AX,BX 
32B5    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
32B8    0E                        PUSH        CS 
32B9    E8 00 00                  CALL        bool far LoadTask::HasContent() 
32BC    30 E4                     XOR         AH,AH 
32BE    50                        PUSH        AX 
32BF    89 D8                     MOV         AX,BX 
32C1    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
32C4    0E                        PUSH        CS 
32C5    E8 00 00                  CALL        bool far LoadTask::IsBusy() 
32C8    30 E4                     XOR         AH,AH 
32CA    50                        PUSH        AX 
32CB    51                        PUSH        CX 
32CC    57                        PUSH        DI 
32CD    B8 00 00                  MOV         AX,App_DATA2 
32D0    50                        PUSH        AX 
32D1    B8 DD 0D                  MOV         AX,offset L$618 
32D4    50                        PUSH        AX 
32D5    E8 00 00                  CALL        void far NetworkStatsLog( char const far *, ... ) 
32D8    83 C4 1E                  ADD         SP,0x001e 
32DB    E9 D1 F8                  JMP         L$367 

Routine Size: 225 bytes,    Routine Base: App_TEXT + 31FD

32DE                          void far App::ShowErrorPage( char const far * ):
32DE    56                        PUSH        SI 
32DF    57                        PUSH        DI 
32E0    55                        PUSH        BP 
32E1    89 E5                     MOV         BP,SP 
32E3    83 EC 06                  SUB         SP,0x0006 
32E6    89 C7                     MOV         DI,AX 
32E8    89 D6                     MOV         SI,DX 
32EA    89 5E FC                  MOV         word ptr -0x4[BP],BX 
32ED    89 4E FE                  MOV         word ptr -0x2[BP],CX 
32F0    0E                        PUSH        CS 
32F1    E8 00 00                  CALL        void far App::StopLoad() 
32F4    89 F8                     MOV         AX,DI 
32F6    89 F2                     MOV         DX,SI 
32F8    0E                        PUSH        CS 
32F9    E8 00 00                  CALL        void far App::ResetPage() 
32FC    BB 70 0E                  MOV         BX,offset L$619 
32FF    B9 00 00                  MOV         CX,App_DATA2 
3302    89 F8                     MOV         AX,DI 
3304    89 F2                     MOV         DX,SI 
3306    9A 00 00 00 00            CALL        void far Page::SetTitle( char const far * ) 
330B    8D 85 E4 1F               LEA         AX,0x1fe4[DI] 
330F    89 F2                     MOV         DX,SI 
3311    0E                        PUSH        CS 
3312    E8 00 00                  CALL        char const far * far LoadTask::GetURL() 
3315    89 FB                     MOV         BX,DI 
3317    83 C3 42                  ADD         BX,0x0042 
331A    89 5E FA                  MOV         word ptr -0x6[BP],BX 
331D    89 C3                     MOV         BX,AX 
331F    89 D1                     MOV         CX,DX 
3321    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
3324    89 F2                     MOV         DX,SI 
3326    9A 00 00 00 00            CALL        strcpy_ 
332B    8D 85 22 1D               LEA         AX,0x1d22[DI] 
332F    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
3332    89 F1                     MOV         CX,SI 
3334    89 F2                     MOV         DX,SI 
3336    9A 00 00 00 00            CALL        void far AppInterface::UpdateAddressBar( URL const far & ) 
333B    81 C7 F0 12               ADD         DI,0x12f0 
333F    BB 76 0E                  MOV         BX,offset L$620 
3342    B9 00 00                  MOV         CX,App_DATA2 
3345    89 F8                     MOV         AX,DI 
3347    89 F2                     MOV         DX,SI 
3349    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
334E    BB 7D 0E                  MOV         BX,offset L$621 
3351    B9 00 00                  MOV         CX,App_DATA2 
3354    89 F8                     MOV         AX,DI 
3356    89 F2                     MOV         DX,SI 
3358    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
335D    BB 99 0E                  MOV         BX,offset L$622 
3360    B9 00 00                  MOV         CX,App_DATA2 
3363    89 F8                     MOV         AX,DI 
3365    89 F2                     MOV         DX,SI 
3367    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
336C    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
336F    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
3372    89 F8                     MOV         AX,DI 
3374    89 F2                     MOV         DX,SI 
3376    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
337B    BB 9E 0E                  MOV         BX,offset L$623 
337E                          L$421:
337E    B9 00 00                  MOV         CX,App_DATA2 
3381    89 F8                     MOV         AX,DI 
3383    89 F2                     MOV         DX,SI 
3385    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
338A    89 F8                     MOV         AX,DI 
338C    89 F2                     MOV         DX,SI 
338E    9A 00 00 00 00            CALL        void far HTMLParser::Finish() 
3393                          L$422:
3393    89 EC                     MOV         SP,BP 
3395    5D                        POP         BP 
3396    5F                        POP         DI 
3397    5E                        POP         SI 
3398    CB                        RETF        

Routine Size: 187 bytes,    Routine Base: App_TEXT + 32DE

3399                          void far App::ShowNoHTTPSPage():
3399    53                        PUSH        BX 
339A    51                        PUSH        CX 
339B    56                        PUSH        SI 
339C    57                        PUSH        DI 
339D    55                        PUSH        BP 
339E    89 E5                     MOV         BP,SP 
33A0    83 EC 06                  SUB         SP,0x0006 
33A3    89 C7                     MOV         DI,AX 
33A5    89 D6                     MOV         SI,DX 
33A7    0E                        PUSH        CS 
33A8    E8 00 00                  CALL        void far App::ResetPage() 
33AB    BB A6 0E                  MOV         BX,offset L$624 
33AE    B9 00 00                  MOV         CX,App_DATA2 
33B1    89 F8                     MOV         AX,DI 
33B3    89 F2                     MOV         DX,SI 
33B5    9A 00 00 00 00            CALL        void far Page::SetTitle( char const far * ) 
33BA    89 F8                     MOV         AX,DI 
33BC    05 E4 1F                  ADD         AX,0x1fe4 
33BF    89 46 FE                  MOV         word ptr -0x2[BP],AX 
33C2    89 F2                     MOV         DX,SI 
33C4    0E                        PUSH        CS 
33C5    E8 00 00                  CALL        char const far * far LoadTask::GetURL() 
33C8    89 FB                     MOV         BX,DI 
33CA    83 C3 42                  ADD         BX,0x0042 
33CD    89 5E FC                  MOV         word ptr -0x4[BP],BX 
33D0    89 C3                     MOV         BX,AX 
33D2    89 D1                     MOV         CX,DX 
33D4    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
33D7    89 F2                     MOV         DX,SI 
33D9    9A 00 00 00 00            CALL        strcpy_ 
33DE    8D 85 22 1D               LEA         AX,0x1d22[DI] 
33E2    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
33E5    89 F1                     MOV         CX,SI 
33E7    89 F2                     MOV         DX,SI 
33E9    9A 00 00 00 00            CALL        void far AppInterface::UpdateAddressBar( URL const far & ) 
33EE    89 F8                     MOV         AX,DI 
33F0    89 F2                     MOV         DX,SI 
33F2    0E                        PUSH        CS 
33F3    E8 00 00                  CALL        void far App::StopLoad() 
33F6    36 8B 1E 00 00            MOV         BX,word ptr SS:char const far * far frogFindURL 
33FB    36 8B 0E 02 00            MOV         CX,word ptr SS:char const far * far frogFindURL+0x2 
3400    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
3403    89 F2                     MOV         DX,SI 
3405    9A 00 00 00 00            CALL        strcpy_ 
340A    B8 E1 01                  MOV         AX,0x01e1 
340D    50                        PUSH        AX 
340E    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
3411    89 F2                     MOV         DX,SI 
3413    0E                        PUSH        CS 
3414    E8 00 00                  CALL        char const far * far LoadTask::GetURL() 
3417    89 FB                     MOV         BX,DI 
3419    83 C3 61                  ADD         BX,0x0061 
341C    89 5E FA                  MOV         word ptr -0x6[BP],BX 
341F    89 C3                     MOV         BX,AX 
3421    89 D1                     MOV         CX,DX 
3423    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
3426    89 F2                     MOV         DX,SI 
3428    9A 00 00 00 00            CALL        strncpy_ 
342D    81 C7 F0 12               ADD         DI,0x12f0 
3431    BB B8 0E                  MOV         BX,offset L$625 
3434    B9 00 00                  MOV         CX,App_DATA2 
3437    89 F8                     MOV         AX,DI 
3439    89 F2                     MOV         DX,SI 
343B    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
3440    BB BF 0E                  MOV         BX,offset L$626 
3443    B9 00 00                  MOV         CX,App_DATA2 
3446    89 F8                     MOV         AX,DI 
3448    89 F2                     MOV         DX,SI 
344A    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
344F    BB DA 0E                  MOV         BX,offset L$627 
3452    B9 00 00                  MOV         CX,App_DATA2 
3455    89 F8                     MOV         AX,DI 
3457    89 F2                     MOV         DX,SI 
3459    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
345E    BB DF 0E                  MOV         BX,offset L$628 
3461    B9 00 00                  MOV         CX,App_DATA2 
3464    89 F8                     MOV         AX,DI 
3466    89 F2                     MOV         DX,SI 
3468    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
346D    BB 0E 0F                  MOV         BX,offset L$629 
3470    B9 00 00                  MOV         CX,App_DATA2 
3473    89 F8                     MOV         AX,DI 
3475    89 F2                     MOV         DX,SI 
3477    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
347C    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
347F    89 F1                     MOV         CX,SI 
3481    89 F8                     MOV         AX,DI 
3483    89 F2                     MOV         DX,SI 
3485    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
348A    BB 18 0F                  MOV         BX,offset L$630 
348D    B9 00 00                  MOV         CX,App_DATA2 
3490    89 F8                     MOV         AX,DI 
3492    89 F2                     MOV         DX,SI 
3494    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
3499    BB 3B 0F                  MOV         BX,offset L$631 
349C    B9 00 00                  MOV         CX,App_DATA2 
349F    89 F8                     MOV         AX,DI 
34A1    89 F2                     MOV         DX,SI 
34A3    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
34A8    89 F8                     MOV         AX,DI 
34AA    89 F2                     MOV         DX,SI 
34AC    9A 00 00 00 00            CALL        void far HTMLParser::Finish() 
34B1    E9 B2 D3                  JMP         L$55 

Routine Size: 283 bytes,    Routine Base: App_TEXT + 3399

34B4                          void far App::PreviousPage():
34B4    53                        PUSH        BX 
34B5    56                        PUSH        SI 
34B6    89 C6                     MOV         SI,AX 
34B8    8E DA                     MOV         DS,DX 
34BA    05 1D 24                  ADD         AX,0x241d 
34BD    3B 84 1E 26               CMP         AX,word ptr 0x261e[SI] 
34C1    73 2F                     JAE         L$425 
34C3    8D 84 1D 24               LEA         AX,0x241d[SI] 
34C7                          L$423:
34C7    FF 8C 1E 26               DEC         word ptr 0x261e[SI] 
34CB    3B 84 1E 26               CMP         AX,word ptr 0x261e[SI] 
34CF    73 0B                     JAE         L$424 
34D1    C4 9C 1E 26               LES         BX,dword ptr 0x261e[SI] 
34D5    26 80 7F FF 00            CMP         byte ptr ES:-0x1[BX],0x00 
34DA    75 EB                     JNE         L$423 
34DC                          L$424:
34DC    31 C0                     XOR         AX,AX 
34DE    50                        PUSH        AX 
34DF    50                        PUSH        AX 
34E0    FF B4 20 26               PUSH        word ptr 0x2620[SI] 
34E4    FF B4 1E 26               PUSH        word ptr 0x261e[SI] 
34E8    31 DB                     XOR         BX,BX 
34EA    89 F0                     MOV         AX,SI 
34EC    8C DA                     MOV         DX,DS 
34EE    0E                        PUSH        CS 
34EF    E8 00 00                  CALL        void far App::RequestNewPage( HTTPRequest::RequestType, char const far *, HTTPOptions far * ) 
34F2                          L$425:
34F2    5E                        POP         SI 
34F3    5B                        POP         BX 
34F4    CB                        RETF        

Routine Size: 65 bytes,    Routine Base: App_TEXT + 34B4

34F5                          void far App::NextPage():
34F5    53                        PUSH        BX 
34F6    51                        PUSH        CX 
34F7    56                        PUSH        SI 
34F8    89 C6                     MOV         SI,AX 
34FA    89 D1                     MOV         CX,DX 
34FC    8E DA                     MOV         DS,DX 
34FE    C5 9C 1E 26               LDS         BX,dword ptr 0x261e[SI] 
3502    80 3F 00                  CMP         byte ptr [BX],0x00 
3505    75 03                     JNE         L$427 
3507                          L$426:
3507    E9 60 D3                  JMP         L$58 
350A                          L$427:
350A    89 D8                     MOV         AX,BX 
350C    8C DA                     MOV         DX,DS 
350E    9A 00 00 00 00            CALL        strlen_ 
3513    8E D9                     MOV         DS,CX 
3515    C5 94 1E 26               LDS         DX,dword ptr 0x261e[SI] 
3519    89 C3                     MOV         BX,AX 
351B    01 D3                     ADD         BX,DX 
351D    1E                        PUSH        DS 
351E    07                        POP         ES 
351F    43                        INC         BX 
3520    8D 84 1D 26               LEA         AX,0x261d[SI] 
3524    39 C3                     CMP         BX,AX 
3526    73 DF                     JAE         L$426 
3528    80 3F 00                  CMP         byte ptr [BX],0x00 
352B    74 DA                     JE          L$426 
352D    8E C1                     MOV         ES,CX 
352F    26 89 9C 1E 26            MOV         word ptr ES:0x261e[SI],BX 
3534    26 8C 9C 20 26            MOV         word ptr ES:0x2620[SI],DS 
3539    31 C0                     XOR         AX,AX 
353B    50                        PUSH        AX 
353C    50                        PUSH        AX 
353D    8E D9                     MOV         DS,CX 
353F    FF B4 20 26               PUSH        word ptr 0x2620[SI] 
3543    FF B4 1E 26               PUSH        word ptr 0x261e[SI] 
3547    31 DB                     XOR         BX,BX 
3549    89 F0                     MOV         AX,SI 
354B    89 CA                     MOV         DX,CX 
354D    0E                        PUSH        CS 
354E    E8 00 00                  CALL        void far App::RequestNewPage( HTTPRequest::RequestType, char const far *, HTTPOptions far * ) 
3551    EB B4                     JMP         L$426 

Routine Size: 94 bytes,    Routine Base: App_TEXT + 34F5

3553                          void far App::ReloadPage():
3553    53                        PUSH        BX 
3554    56                        PUSH        SI 
3555    89 C6                     MOV         SI,AX 
3557    8E DA                     MOV         DS,DX 
3559    C4 9C 1E 26               LES         BX,dword ptr 0x261e[SI] 
355D    26 80 3F 00               CMP         byte ptr ES:[BX],0x00 
3561    74 0E                     JE          L$428 
3563    31 C0                     XOR         AX,AX 
3565    50                        PUSH        AX 
3566    50                        PUSH        AX 
3567    06                        PUSH        ES 
3568    53                        PUSH        BX 
3569    31 DB                     XOR         BX,BX 
356B    89 F0                     MOV         AX,SI 
356D    0E                        PUSH        CS 
356E    E8 00 00                  CALL        void far App::RequestNewPage( HTTPRequest::RequestType, char const far *, HTTPOptions far * ) 
3571                          L$428:
3571    5E                        POP         SI 
3572    5B                        POP         BX 
3573    CB                        RETF        

Routine Size: 33 bytes,    Routine Base: App_TEXT + 3553

3574                          void far App::LoadImageNodeContent( Node far * ):
3574    56                        PUSH        SI 
3575    57                        PUSH        DI 
3576    55                        PUSH        BP 
3577    89 E5                     MOV         BP,SP 
3579    50                        PUSH        AX 
357A    50                        PUSH        AX 
357B    89 C6                     MOV         SI,AX 
357D    8E DA                     MOV         DS,DX 
357F    89 DA                     MOV         DX,BX 
3581    8B 9C 18 24               MOV         BX,word ptr 0x2418[SI] 
3585    8B 84 1A 24               MOV         AX,word ptr 0x241a[SI] 
3589    85 C0                     TEST        AX,AX 
358B    75 04                     JNE         L$429 
358D    85 DB                     TEST        BX,BX 
358F    74 1A                     JE          L$432 
3591                          L$429:
3591    8B 84 5A 02               MOV         AX,word ptr 0x25a[SI] 
3595    8B 9C 5C 02               MOV         BX,word ptr 0x25c[SI] 
3599    39 D9                     CMP         CX,BX 
359B    74 03                     JE          L$431 
359D                          L$430:
359D    E9 F3 FD                  JMP         L$422 
35A0                          L$431:
35A0    39 C2                     CMP         DX,AX 
35A2    75 F9                     JNE         L$430 
35A4    C6 84 17 24 01            MOV         byte ptr 0x2417[SI],0x01 
35A9    EB F2                     JMP         L$430 
35AB                          L$432:
35AB    89 94 18 24               MOV         word ptr 0x2418[SI],DX 
35AF    89 8C 1A 24               MOV         word ptr 0x241a[SI],CX 
35B3    8E C1                     MOV         ES,CX 
35B5    89 D3                     MOV         BX,DX 
35B7    26 8A 47 02               MOV         AL,byte ptr ES:0x2[BX] 
35BB    24 7F                     AND         AL,0x7f 
35BD    34 C0                     XOR         AL,0xc0 
35BF    04 40                     ADD         AL,0x40 
35C1    98                        CBW         
35C2    89 C3                     MOV         BX,AX 
35C4    D1 E3                     SHL         BX,0x01 
35C6    D1 E3                     SHL         BX,0x01 
35C8    36 C4 BF 00 00            LES         DI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
35CD    26 8B 1D                  MOV         BX,word ptr ES:[DI] 
35D0    89 5E FC                  MOV         word ptr -0x4[BP],BX 
35D3    26 8B 45 02               MOV         AX,word ptr ES:0x2[DI] 
35D7    89 46 FE                  MOV         word ptr -0x2[BP],AX 
35DA    8D 84 FC 21               LEA         AX,0x21fc[SI] 
35DE    1E                        PUSH        DS 
35DF    50                        PUSH        AX 
35E0    89 D3                     MOV         BX,DX 
35E2    89 F8                     MOV         AX,DI 
35E4    8C C2                     MOV         DX,ES 
35E6    C5 76 FC                  LDS         SI,dword ptr -0x4[BP] 
35E9    FF 5C 20                  CALL        dword ptr 0x20[SI] 
35EC    EB AF                     JMP         L$430 

Routine Size: 122 bytes,    Routine Base: App_TEXT + 3574

35EE                          void far VideoDriver::InvertVideoOutput():
35EE    53                        PUSH        BX 
35EF    51                        PUSH        CX 
35F0    56                        PUSH        SI 
35F1    57                        PUSH        DI 
35F2    55                        PUSH        BP 
35F3    89 E5                     MOV         BP,SP 
35F5    83 EC 10                  SUB         SP,0x0010 
35F8    89 C3                     MOV         BX,AX 
35FA    89 D1                     MOV         CX,DX 
35FC    8E DA                     MOV         DS,DX 
35FE    C5 77 04                  LDS         SI,dword ptr 0x4[BX] 
3601    80 7C 08 00               CMP         byte ptr 0x8[SI],0x00 
3605    74 03                     JE          L$433 
3607    E9 5C D2                  JMP         L$55 
360A                          L$433:
360A    36 A0 00 00               MOV         AL,byte ptr SS:AppConfig far App::config 
360E    D0 E8                     SHR         AL,0x01 
3610    D0 E8                     SHR         AL,0x01 
3612    24 01                     AND         AL,0x01 
3614    75 04                     JNE         L$434 
3616    B0 01                     MOV         AL,0x01 
3618    EB 02                     JMP         L$435 
361A                          L$434:
361A    30 C0                     XOR         AL,AL 
361C                          L$435:
361C    24 01                     AND         AL,0x01 
361E    36 80 26 00 00 FB         AND         byte ptr SS:AppConfig far App::config,0xfb 
3624    D0 E0                     SHL         AL,0x01 
3626    D0 E0                     SHL         AL,0x01 
3628    36 08 06 00 00            OR          byte ptr SS:AppConfig far App::config,AL 
362D    8E D9                     MOV         DS,CX 
362F    8B 77 04                  MOV         SI,word ptr 0x4[BX] 
3632    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
3635    8B 3F                     MOV         DI,word ptr [BX] 
3637    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
363A    89 76 F0                  MOV         word ptr -0x10[BP],SI 
363D    89 46 F2                  MOV         word ptr -0xe[BP],AX 
3640    31 C0                     XOR         AX,AX 
3642    89 46 F4                  MOV         word ptr -0xc[BP],AX 
3645    89 46 F6                  MOV         word ptr -0xa[BP],AX 
3648    89 7E F8                  MOV         word ptr -0x8[BP],DI 
364B    89 56 FA                  MOV         word ptr -0x6[BP],DX 
364E    89 46 FC                  MOV         word ptr -0x4[BP],AX 
3651    89 46 FE                  MOV         word ptr -0x2[BP],AX 
3654    36 C5 36 00 00            LDS         SI,dword ptr SS:InputDriver far * far Platform::input 
3659    C4 3C                     LES         DI,dword ptr [SI] 
365B    89 F0                     MOV         AX,SI 
365D    8C DA                     MOV         DX,DS 
365F    26 FF 5D 0C               CALL        dword ptr ES:0xc[DI] 
3663    C5 76 F0                  LDS         SI,dword ptr -0x10[BP] 
3666    8B 74 0A                  MOV         SI,word ptr 0xa[SI] 
3669    8B 7E F0                  MOV         DI,word ptr -0x10[BP] 
366C    8E 5D 0C                  MOV         DS,word ptr 0xc[DI] 
366F    8E C1                     MOV         ES,CX 
3671    26 FF 77 02               PUSH        word ptr ES:0x2[BX] 
3675    26 FF 37                  PUSH        word ptr ES:[BX] 
3678    31 C0                     XOR         AX,AX 
367A    50                        PUSH        AX 
367B    50                        PUSH        AX 
367C    8C D1                     MOV         CX,SS 
367E    8D 5E F0                  LEA         BX,-0x10[BP] 
3681    89 F8                     MOV         AX,DI 
3683    8B 56 F2                  MOV         DX,word ptr -0xe[BP] 
3686    FF 5C 10                  CALL        dword ptr 0x10[SI] 
3689    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
368E    C4 37                     LES         SI,dword ptr [BX] 
3690    89 D8                     MOV         AX,BX 
3692    8C DA                     MOV         DX,DS 
3694    26 FF 5C 10               CALL        dword ptr ES:0x10[SI] 
3698    E9 CB D1                  JMP         L$55 

Routine Size: 173 bytes,    Routine Base: App_TEXT + 35EE

369B                          void far App::ShowDownloadProgressPage( char const far * ):
369B    56                        PUSH        SI 
369C    57                        PUSH        DI 
369D    55                        PUSH        BP 
369E    89 E5                     MOV         BP,SP 
36A0    50                        PUSH        AX 
36A1    50                        PUSH        AX 
36A2    50                        PUSH        AX 
36A3    89 D6                     MOV         SI,DX 
36A5    89 5E FC                  MOV         word ptr -0x4[BP],BX 
36A8    89 4E FE                  MOV         word ptr -0x2[BP],CX 
36AB    0E                        PUSH        CS 
36AC    E8 00 00                  CALL        void far App::ResetPage() 
36AF    8B 7E FA                  MOV         DI,word ptr -0x6[BP] 
36B2    81 C7 F0 12               ADD         DI,0x12f0 
36B6    BB 43 0F                  MOV         BX,offset L$632 
36B9    B9 00 00                  MOV         CX,App_DATA2 
36BC    89 F8                     MOV         AX,DI 
36BE    89 F2                     MOV         DX,SI 
36C0    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
36C5    BB 58 0F                  MOV         BX,offset L$633 
36C8    B9 00 00                  MOV         CX,App_DATA2 
36CB    89 F8                     MOV         AX,DI 
36CD    89 F2                     MOV         DX,SI 
36CF    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
36D4    BB 6D 0F                  MOV         BX,offset L$634 
36D7    B9 00 00                  MOV         CX,App_DATA2 
36DA    89 F8                     MOV         AX,DI 
36DC    89 F2                     MOV         DX,SI 
36DE    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
36E3    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
36E6    83 C3 42                  ADD         BX,0x0042 
36E9    89 F1                     MOV         CX,SI 
36EB    89 F8                     MOV         AX,DI 
36ED    89 F2                     MOV         DX,SI 
36EF    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
36F4    BB 72 0F                  MOV         BX,offset L$635 
36F7    B9 00 00                  MOV         CX,App_DATA2 
36FA    89 F8                     MOV         AX,DI 
36FC    89 F2                     MOV         DX,SI 
36FE    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
3703    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
3706    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
3709    89 F8                     MOV         AX,DI 
370B    89 F2                     MOV         DX,SI 
370D    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
3712    BB 7B 0F                  MOV         BX,offset L$636 
3715    B9 00 00                  MOV         CX,App_DATA2 
3718    89 F8                     MOV         AX,DI 
371A    89 F2                     MOV         DX,SI 
371C    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
3721    BB 80 0F                  MOV         BX,offset L$637 
3724    B9 00 00                  MOV         CX,App_DATA2 
3727    89 F8                     MOV         AX,DI 
3729    89 F2                     MOV         DX,SI 
372B    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
3730    BB 9A 0F                  MOV         BX,offset L$638 
3733    B9 00 00                  MOV         CX,App_DATA2 
3736    89 F8                     MOV         AX,DI 
3738    89 F2                     MOV         DX,SI 
373A    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
373F    BB C0 0F                  MOV         BX,offset L$639 
3742    B9 00 00                  MOV         CX,App_DATA2 
3745    89 F8                     MOV         AX,DI 
3747    89 F2                     MOV         DX,SI 
3749    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
374E    BB C8 0F                  MOV         BX,offset L$640 
3751    E9 2A FC                  JMP         L$421 

Routine Size: 185 bytes,    Routine Base: App_TEXT + 369B

3754                          void far App::ShowDownloadDialogPage():
3754    53                        PUSH        BX 
3755    51                        PUSH        CX 
3756    56                        PUSH        SI 
3757    57                        PUSH        DI 
3758    55                        PUSH        BP 
3759    89 E5                     MOV         BP,SP 
375B    81 EC C2 00               SUB         SP,0x00c2 
375F    50                        PUSH        AX 
3760    52                        PUSH        DX 
3761    81 ED 80 00               SUB         BP,0x0080 
3765    89 C6                     MOV         SI,AX 
3767    81 C6 F0 12               ADD         SI,0x12f0 
376B    BB E0 0F                  MOV         BX,offset L$641 
376E    B9 00 00                  MOV         CX,App_DATA2 
3771    89 F0                     MOV         AX,SI 
3773    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
3778    BB F5 0F                  MOV         BX,offset L$642 
377B    B9 00 00                  MOV         CX,App_DATA2 
377E    89 F0                     MOV         AX,SI 
3780    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
3783    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
3788    BB 21 10                  MOV         BX,offset L$643 
378B    B9 00 00                  MOV         CX,App_DATA2 
378E    89 F0                     MOV         AX,SI 
3790    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
3793    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
3798    8B 7E BC                  MOV         DI,word ptr -0x44[BP] 
379B    81 C7 E4 1F               ADD         DI,0x1fe4 
379F    89 FB                     MOV         BX,DI 
37A1    8B 4E BA                  MOV         CX,word ptr -0x46[BP] 
37A4    89 F0                     MOV         AX,SI 
37A6    89 CA                     MOV         DX,CX 
37A8    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
37AD    BB 26 10                  MOV         BX,offset L$644 
37B0    B9 00 00                  MOV         CX,App_DATA2 
37B3    89 F0                     MOV         AX,SI 
37B5    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
37B8    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
37BD    89 F8                     MOV         AX,DI 
37BF    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
37C2    0E                        PUSH        CS 
37C3    E8 00 00                  CALL        char const far * far LoadTask::GetContentType() 
37C6    89 C3                     MOV         BX,AX 
37C8    89 D1                     MOV         CX,DX 
37CA    89 F0                     MOV         AX,SI 
37CC    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
37CF    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
37D4    8E 5E BA                  MOV         DS,word ptr -0x46[BP] 
37D7    8B 7E BC                  MOV         DI,word ptr -0x44[BP] 
37DA    8B BD E6 21               MOV         DI,word ptr 0x21e6[DI] 
37DE    8B 5E BC                  MOV         BX,word ptr -0x44[BP] 
37E1    8E 9F E8 21               MOV         DS,word ptr 0x21e8[BX] 
37E5    8B 85 96 08               MOV         AX,word ptr 0x896[DI] 
37E9    89 46 7E                  MOV         word ptr 0x7e[BP],AX 
37EC    8B BD 98 08               MOV         DI,word ptr 0x898[DI] 
37F0    09 F8                     OR          AX,DI 
37F2    74 52                     JE          L$439 
37F4    BB 3C 10                  MOV         BX,offset L$645 
37F7    B9 00 00                  MOV         CX,App_DATA2 
37FA    89 F0                     MOV         AX,SI 
37FC    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
37FF    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
3804    85 FF                     TEST        DI,DI 
3806    7C 09                     JL          L$436 
3808    75 14                     JNE         L$437 
380A    81 7E 7E E8 03            CMP         word ptr 0x7e[BP],0x03e8 
380F    73 0D                     JAE         L$437 
3811                          L$436:
3811    57                        PUSH        DI 
3812    FF 76 7E                  PUSH        word ptr 0x7e[BP] 
3815    B8 00 00                  MOV         AX,App_DATA2 
3818    50                        PUSH        AX 
3819    B8 47 10                  MOV         AX,offset L$646 
381C    EB 43                     JMP         L$441 
381E                          L$437:
381E    83 FF 0F                  CMP         DI,0x000f 
3821    7C 09                     JL          L$438 
3823    75 23                     JNE         L$440 
3825    81 7E 7E 40 42            CMP         word ptr 0x7e[BP],0x4240 
382A    73 1C                     JAE         L$440 
382C                          L$438:
382C    8B 46 7E                  MOV         AX,word ptr 0x7e[BP] 
382F    89 FA                     MOV         DX,DI 
3831    BB E8 03                  MOV         BX,0x03e8 
3834    31 C9                     XOR         CX,CX 
3836    9A 00 00 00 00            CALL        __I4D 
383B    52                        PUSH        DX 
383C    50                        PUSH        AX 
383D    B8 00 00                  MOV         AX,App_DATA2 
3840    50                        PUSH        AX 
3841    B8 50 10                  MOV         AX,offset L$647 
3844    EB 1B                     JMP         L$441 
3846                          L$439:
3846    EB 3E                     JMP         L$442 
3848                          L$440:
3848    8B 46 7E                  MOV         AX,word ptr 0x7e[BP] 
384B    89 FA                     MOV         DX,DI 
384D    BB 40 42                  MOV         BX,0x4240 
3850    B9 0F 00                  MOV         CX,0x000f 
3853    9A 00 00 00 00            CALL        __I4D 
3858    52                        PUSH        DX 
3859    50                        PUSH        AX 
385A    B8 00 00                  MOV         AX,App_DATA2 
385D    50                        PUSH        AX 
385E    B8 56 10                  MOV         AX,offset L$648 
3861                          L$441:
3861    50                        PUSH        AX 
3862    B8 20 00                  MOV         AX,0x0020 
3865    50                        PUSH        AX 
3866    8D 56 4E                  LEA         DX,0x4e[BP] 
3869    16                        PUSH        SS 
386A    52                        PUSH        DX 
386B    9A 00 00 00 00            CALL        snprintf_ 
3870    83 C4 0E                  ADD         SP,0x000e 
3873    8B 46 BC                  MOV         AX,word ptr -0x44[BP] 
3876    05 F0 12                  ADD         AX,0x12f0 
3879    8C D1                     MOV         CX,SS 
387B    8D 5E 4E                  LEA         BX,0x4e[BP] 
387E    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
3881    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
3886                          L$442:
3886    8B 4E BA                  MOV         CX,word ptr -0x46[BP] 
3889    8B 46 BC                  MOV         AX,word ptr -0x44[BP] 
388C    05 E4 1F                  ADD         AX,0x1fe4 
388F                          L$443:
388F    89 46 7C                  MOV         word ptr 0x7c[BP],AX 
3892    BB 2F 00                  MOV         BX,0x002f 
3895    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
3898    89 CA                     MOV         DX,CX 
389A    9A 00 00 00 00            CALL        strchr_ 
389F    85 D2                     TEST        DX,DX 
38A1    75 04                     JNE         L$444 
38A3    85 C0                     TEST        AX,AX 
38A5    74 05                     JE          L$445 
38A7                          L$444:
38A7    89 D1                     MOV         CX,DX 
38A9    40                        INC         AX 
38AA    EB E3                     JMP         L$443 
38AC                          L$445:
38AC    31 F6                     XOR         SI,SI 
38AE    31 D2                     XOR         DX,DX 
38B0    8E D9                     MOV         DS,CX 
38B2    EB 0C                     JMP         L$447 
38B4                          L$446:
38B4    89 D7                     MOV         DI,DX 
38B6    88 43 6E                  MOV         byte ptr 0x6e[BP+DI],AL 
38B9    46                        INC         SI 
38BA    42                        INC         DX 
38BB    83 FA 08                  CMP         DX,0x0008 
38BE    7D 0F                     JGE         L$448 
38C0                          L$447:
38C0    8B 7E 7C                  MOV         DI,word ptr 0x7c[BP] 
38C3    01 D7                     ADD         DI,DX 
38C5    8A 05                     MOV         AL,byte ptr [DI] 
38C7    84 C0                     TEST        AL,AL 
38C9    74 04                     JE          L$448 
38CB    3C 2E                     CMP         AL,0x2e 
38CD    75 E5                     JNE         L$446 
38CF                          L$448:
38CF    BB 2E 00                  MOV         BX,0x002e 
38D2    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
38D5    89 CA                     MOV         DX,CX 
38D7    9A 00 00 00 00            CALL        strchr_ 
38DC    89 C3                     MOV         BX,AX 
38DE    8E C2                     MOV         ES,DX 
38E0    85 D2                     TEST        DX,DX 
38E2    75 04                     JNE         L$449 
38E4    85 C0                     TEST        AX,AX 
38E6    74 14                     JE          L$451 
38E8                          L$449:
38E8    31 C0                     XOR         AX,AX 
38EA    06                        PUSH        ES 
38EB    1F                        POP         DS 
38EC                          L$450:
38EC    89 DF                     MOV         DI,BX 
38EE    01 C7                     ADD         DI,AX 
38F0    8A 15                     MOV         DL,byte ptr [DI] 
38F2    88 52 6E                  MOV         byte ptr 0x6e[BP+SI],DL 
38F5    46                        INC         SI 
38F6    40                        INC         AX 
38F7    3D 04 00                  CMP         AX,0x0004 
38FA    7C F0                     JL          L$450 
38FC                          L$451:
38FC    C6 42 6E 00               MOV         byte ptr 0x6e[BP+SI],0x00 
3900    8B 76 BC                  MOV         SI,word ptr -0x44[BP] 
3903    81 C6 F0 12               ADD         SI,0x12f0 
3907    BB 5C 10                  MOV         BX,offset L$649 
390A    B9 00 00                  MOV         CX,App_DATA2 
390D    89 F0                     MOV         AX,SI 
390F    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
3912    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
3917    BB 65 10                  MOV         BX,offset L$650 
391A    B9 00 00                  MOV         CX,App_DATA2 
391D    89 F0                     MOV         AX,SI 
391F    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
3922    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
3927    BB 81 10                  MOV         BX,offset L$651 
392A    B9 00 00                  MOV         CX,App_DATA2 
392D    89 F0                     MOV         AX,SI 
392F    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
3932    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
3937    BB 90 00                  MOV         BX,0x0090 
393A    8C D2                     MOV         DX,SS 
393C    8D 46 BE                  LEA         AX,-0x42[BP] 
393F    9A 00 00 00 00            CALL        getcwd_ 
3944    85 D2                     TEST        DX,DX 
3946    75 2C                     JNE         L$452 
3948    85 C0                     TEST        AX,AX 
394A    75 28                     JNE         L$452 
394C    BB B4 10                  MOV         BX,offset L$652 
394F    B9 00 00                  MOV         CX,App_DATA2 
3952    89 F0                     MOV         AX,SI 
3954    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
3957    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
395C    9A 00 00 00 00            CALL        __get_errno_ptr_ 
3961    89 C7                     MOV         DI,AX 
3963    8E DA                     MOV         DS,DX 
3965    8B 05                     MOV         AX,word ptr [DI] 
3967    9A 00 00 00 00            CALL        strerror_ 
396C    89 C3                     MOV         BX,AX 
396E    89 D1                     MOV         CX,DX 
3970    89 F0                     MOV         AX,SI 
3972    EB 3C                     JMP         L$454 
3974                          L$452:
3974    8C D1                     MOV         CX,SS 
3976    8D 5E BE                  LEA         BX,-0x42[BP] 
3979    89 F0                     MOV         AX,SI 
397B    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
397E    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
3983    8C D2                     MOV         DX,SS 
3985    8D 46 BE                  LEA         AX,-0x42[BP] 
3988    9A 00 00 00 00            CALL        strlen_ 
398D    89 C7                     MOV         DI,AX 
398F    80 7B BD 5C               CMP         byte ptr -0x43[BP+DI],0x5c 
3993    74 10                     JE          L$453 
3995    BB CD 10                  MOV         BX,offset L$653 
3998    B9 00 00                  MOV         CX,App_DATA2 
399B    89 F0                     MOV         AX,SI 
399D    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
39A0    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
39A5                          L$453:
39A5    8B 46 BC                  MOV         AX,word ptr -0x44[BP] 
39A8    05 F0 12                  ADD         AX,0x12f0 
39AB    8C D1                     MOV         CX,SS 
39AD    8D 5E 6E                  LEA         BX,0x6e[BP] 
39B0                          L$454:
39B0    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
39B3    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
39B8    8B 76 BC                  MOV         SI,word ptr -0x44[BP] 
39BB    81 C6 F0 12               ADD         SI,0x12f0 
39BF    BB CF 10                  MOV         BX,offset L$654 
39C2    B9 00 00                  MOV         CX,App_DATA2 
39C5    89 F0                     MOV         AX,SI 
39C7    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
39CA    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
39CF    BB D7 10                  MOV         BX,offset L$655 
39D2    B9 00 00                  MOV         CX,App_DATA2 
39D5    89 F0                     MOV         AX,SI 
39D7    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
39DA    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
39DF    BB DC 10                  MOV         BX,offset L$656 
39E2    B9 00 00                  MOV         CX,App_DATA2 
39E5    89 F0                     MOV         AX,SI 
39E7    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
39EA    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
39EF    BB 04 11                  MOV         BX,offset L$657 
39F2    B9 00 00                  MOV         CX,App_DATA2 
39F5    89 F0                     MOV         AX,SI 
39F7    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
39FA    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
39FF    BB 0C 11                  MOV         BX,offset L$658 
3A02    B9 00 00                  MOV         CX,App_DATA2 
3A05    89 F0                     MOV         AX,SI 
3A07    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
3A0A    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
3A0F    89 F0                     MOV         AX,SI 
3A11    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
3A14    9A 00 00 00 00            CALL        void far HTMLParser::Finish() 
3A19    8D A6 80 00               LEA         SP,0x80[BP] 
3A1D    E9 48 CE                  JMP         L$56 

Routine Size: 716 bytes,    Routine Base: App_TEXT + 3754

3A20                          void far App::ShowRequestedDownloadDialogPage():
3A20    53                        PUSH        BX 
3A21    51                        PUSH        CX 
3A22    56                        PUSH        SI 
3A23    57                        PUSH        DI 
3A24    55                        PUSH        BP 
3A25    89 E5                     MOV         BP,SP 
3A27    83 EC 06                  SUB         SP,0x0006 
3A2A    89 C6                     MOV         SI,AX 
3A2C    89 56 FE                  MOV         word ptr -0x2[BP],DX 
3A2F    0E                        PUSH        CS 
3A30    E8 00 00                  CALL        void far App::ResetPage() 
3A33    8D BC E4 1F               LEA         DI,0x1fe4[SI] 
3A37    89 F8                     MOV         AX,DI 
3A39    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
3A3C    0E                        PUSH        CS 
3A3D    E8 00 00                  CALL        char const far * far LoadTask::GetURL() 
3A40    89 F3                     MOV         BX,SI 
3A42    83 C3 42                  ADD         BX,0x0042 
3A45    89 5E FA                  MOV         word ptr -0x6[BP],BX 
3A48    89 C3                     MOV         BX,AX 
3A4A    89 D1                     MOV         CX,DX 
3A4C    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
3A4F    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
3A52    9A 00 00 00 00            CALL        strcpy_ 
3A57    89 F0                     MOV         AX,SI 
3A59    05 22 1D                  ADD         AX,0x1d22 
3A5C    89 46 FC                  MOV         word ptr -0x4[BP],AX 
3A5F    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
3A62    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
3A65    89 CA                     MOV         DX,CX 
3A67    9A 00 00 00 00            CALL        void far AppInterface::UpdateAddressBar( URL const far & ) 
3A6C    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
3A6F    C7 84 18 24 00 00         MOV         word ptr 0x2418[SI],0x0000 
3A75    C7 84 1A 24 00 00         MOV         word ptr 0x241a[SI],0x0000 
3A7B    31 C0                     XOR         AX,AX 
3A7D    50                        PUSH        AX 
3A7E    BB 24 11                  MOV         BX,offset L$659 
3A81    B9 00 00                  MOV         CX,App_DATA2 
3A84    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
3A87    8C DA                     MOV         DX,DS 
3A89    9A 00 00 00 00            CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
3A8E    89 F0                     MOV         AX,SI 
3A90    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
3A93    0E                        PUSH        CS 
3A94    E8 00 00                  CALL        void far App::ShowDownloadDialogPage() 
3A97    89 F8                     MOV         AX,DI 
3A99    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
3A9C    0E                        PUSH        CS 
3A9D    E8 00 00                  CALL        void far LoadTask::Stop() 
3AA0    E9 C3 CD                  JMP         L$55 

Routine Size: 131 bytes,    Routine Base: App_TEXT + 3A20

3AA3                          void far App::BeginFileDownload( char const far * ):
3AA3    56                        PUSH        SI 
3AA4    57                        PUSH        DI 
3AA5    55                        PUSH        BP 
3AA6    89 E5                     MOV         BP,SP 
3AA8    83 EC 08                  SUB         SP,0x0008 
3AAB    89 C6                     MOV         SI,AX 
3AAD    89 56 FE                  MOV         word ptr -0x2[BP],DX 
3AB0    89 DF                     MOV         DI,BX 
3AB2    89 4E F8                  MOV         word ptr -0x8[BP],CX 
3AB5    BB 39 11                  MOV         BX,offset L$660 
3AB8    B9 00 00                  MOV         CX,App_DATA2 
3ABB    89 F8                     MOV         AX,DI 
3ABD    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
3AC0    9A 00 00 00 00            CALL        fopen_ 
3AC5    89 46 FA                  MOV         word ptr -0x6[BP],AX 
3AC8    89 56 FC                  MOV         word ptr -0x4[BP],DX 
3ACB    85 D2                     TEST        DX,DX 
3ACD    75 07                     JNE         L$456 
3ACF    85 C0                     TEST        AX,AX 
3AD1    75 03                     JNE         L$456 
3AD3                          L$455:
3AD3    E9 BD F8                  JMP         L$422 
3AD6                          L$456:
3AD6    89 FB                     MOV         BX,DI 
3AD8    8B 4E F8                  MOV         CX,word ptr -0x8[BP] 
3ADB    89 F0                     MOV         AX,SI 
3ADD    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
3AE0    0E                        PUSH        CS 
3AE1    E8 00 00                  CALL        void far App::ShowDownloadProgressPage( char const far * ) 
3AE4    31 C0                     XOR         AX,AX 
3AE6    50                        PUSH        AX 
3AE7    50                        PUSH        AX 
3AE8    50                        PUSH        AX 
3AE9    8D 84 E4 1F               LEA         AX,0x1fe4[SI] 
3AED    FF 76 FE                  PUSH        word ptr -0x2[BP] 
3AF0    50                        PUSH        AX 
3AF1    31 DB                     XOR         BX,BX 
3AF3    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
3AF6    0E                        PUSH        CS 
3AF7    E8 00 00                  CALL        void far LoadTask::Load( HTTPRequest::RequestType, char const far *, HTTPOptions far *, int ) 
3AFA    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
3AFD    C6 84 14 24 01            MOV         byte ptr 0x2414[SI],0x01 
3B02    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
3B05    89 84 EE 21               MOV         word ptr 0x21ee[SI],AX 
3B09    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
3B0C    89 84 F0 21               MOV         word ptr 0x21f0[SI],AX 
3B10    BB 01 00                  MOV         BX,0x0001 
3B13    89 F0                     MOV         AX,SI 
3B15    8C DA                     MOV         DX,DS 
3B17    0E                        PUSH        CS 
3B18    E8 00 00                  CALL        void far App::SetBulkTransferActive( bool ) 
3B1B    31 C0                     XOR         AX,AX 
3B1D    50                        PUSH        AX 
3B1E    8D 84 22 1D               LEA         AX,0x1d22[SI] 
3B22    BB 3C 11                  MOV         BX,offset L$661 
3B25    B9 00 00                  MOV         CX,App_DATA2 
3B28    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
3B2B    9A 00 00 00 00            CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
3B30    EB A1                     JMP         L$455 

Routine Size: 143 bytes,    Routine Base: App_TEXT + 3AA3

3B32                          void far App::CancelFileDownload():
3B32    53                        PUSH        BX 
3B33    51                        PUSH        CX 
3B34    56                        PUSH        SI 
3B35    89 C3                     MOV         BX,AX 
3B37    89 D6                     MOV         SI,DX 
3B39    8E DA                     MOV         DS,DX 
3B3B    8B 87 EE 21               MOV         AX,word ptr 0x21ee[BX] 
3B3F    8B 97 F0 21               MOV         DX,word ptr 0x21f0[BX] 
3B43    85 D2                     TEST        DX,DX 
3B45    75 07                     JNE         L$458 
3B47    85 C0                     TEST        AX,AX 
3B49    75 03                     JNE         L$458 
3B4B                          L$457:
3B4B    E9 1C CD                  JMP         L$58 
3B4E                          L$458:
3B4E    89 D8                     MOV         AX,BX 
3B50    89 F2                     MOV         DX,SI 
3B52    0E                        PUSH        CS 
3B53    E8 00 00                  CALL        void far App::StopLoad() 
3B56    31 C0                     XOR         AX,AX 
3B58    50                        PUSH        AX 
3B59    8D 87 22 1D               LEA         AX,0x1d22[BX] 
3B5D    BB 54 11                  MOV         BX,offset L$662 
3B60    B9 00 00                  MOV         CX,App_DATA2 
3B63    89 F2                     MOV         DX,SI 
3B65    9A 00 00 00 00            CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
3B6A    EB DF                     JMP         L$457 

Routine Size: 58 bytes,    Routine Base: App_TEXT + 3B32

No disassembly errors

List of external references

SYMBOL
-------
__get_errno_ptr_	395D 
__I4D			003B 0053 0134 0147 0231 0252 0266 0274 1319 2A25 2ED3 2EF3 3837 3854 
__I4M			013E 0227 130F 2A1B 2EC9 2EE9 
App far * far App::app	05CB 05D0 060D 076E 0773 0871 0878 1FF0 1FF5 2029 202E 2090 2095 
AppConfig far App::config
			0604 0640 0904 090A 0910 0916 091B 091F 0924 0939 094C 0966 096B 0971 097E 0987 0990 0A02 0A0F 0A14 0A1B 0A2A 0A35 0A3E 0A45 0A50 0A5B 0A64 0A7C 0ADA 0AFA 0B18 0B35 0B52 0B6F 0BCB 0BFE 0C1C 0C3A 0C6D 0CA0 0D04 0D09 0D6C 0D9C 0E04 0E53 123F 12E6 1366 136B 1375 1381 18F5 1996 1A94 1F79 2086 20DC 2A06 2B26 2B33 2B38 2B5F 2C32 2D76 2DAF 2E50 2EFA 2EFF 2FA0 320B 360C 3621 362B 
bool far App::LogZeroReadNetStats( char const far *, LoadTask far &, long unsigned far &, bool )
			2D62 
bool far AppInterface::FocusNode( Node far * )
			0F86 
bool far HTMLParser::SetContentType( char const far * )
			11DF 
bool far HTTPRequest::IsReceiving() const
			02FA 
bool far HTTPRequest::IsSending() const
			02E2 
bool far IsCommandLineArg( char const far *, char const far * )
			0AD1 0AF1 0B0F 0B2C 0B49 0B66 0B83 0B98 0BAD 0BC2 0BE0 0BF5 0C13 0C31 0C4F 0C64 0C82 0C97 0D7B 0DCE 0DE3 0DF8 
bool far LoadTask::HasContent()
			105C 175A 22FA 2CED 3176 329E 32BA 
bool far LoadTask::IsBusy()
			0651 065F 15AD 16AE 1781 195A 2DFB 2E09 316A 32AA 32C6 
bool far LoadTask::IsDownloadComplete()
			145A 1485 14D9 18D3 2CFA 315E 
bool far LoadTask::NeedsNetworkIdle()
			22EE 2DD0 2DDE 
char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[]
			1F16 
char const far * far frogFindURL
			33F9 33FE 
char const far * far HTTPRequest::GetStatusString()
			1631 2106 2C61 3067 
char const far * far LoadTask::GetContentType()
			11CF 37C4 
char const far * far LoadTask::GetURL()
			117C 1671 2930 3036 3313 33C6 3415 3A3E 
char const far * far NetworkStatsTaskName( LoadTask far * )
			1FA2 2146 
clock_			0665 09D5 1269 12D5 13F3 151E 17A1 1862 1915 19B8 1ABC 1F96 213A 29B2 2AC2 2C04 2E5E 30B7 3219 
far AppInterface::AppInterface( App far & )
			06C0 
far HTMLParser::HTMLParser( Page far & )
			06B0 
far Page::Page( App far & )
			068F 
far PageRenderer::PageRenderer( App far & )
			06A0 
fclose_			04EB 0560 21FE 222B 2261 23F7 2A66 
feof_			2356 23C4 
fopen_			04A2 04C0 0508 0524 1CC7 1D45 20B0 3AC1 
fprintf_		04DF 0554 
fread_			23E4 
fwrite_			1349 13B4 
getcwd_			3940 
ImageDecoder far * far ImageDecoder::Get()
			1899 
InputDriver far * far Platform::input
			0FFF 13E6 1406 1855 1875 3657 368C 
int unsigned far HTTPRequest::ReadData( char far *, int unsigned )
			2441 
int unsigned far LoadTask::GetContent( char far *, int unsigned )
			12A5 17D0 
LinearAllocator far MemoryManager::pageAllocator
			0E14 1AA0 1AEB 
long far CalculateTransferSpeedKbps( long, long unsigned )
			019C 0289 
long far GetNetworkStatusTaskBytes( LoadTask far & )
			0367 037B 1A43 
long far LoadTask::GetBytesDownloaded()
			009F 0199 0344 1910 212C 29A9 2AF3 2B70 2C7F 2CA8 2E8F 30AE 
long far LoadTask::GetContentSize()
			0091 2121 3182 
long unsigned far ParseByteSize( char const far * )
			0D00 0D64 0D94 
MemBlockAllocator far MemoryManager::pageBlockAllocator
			0E38 
memmove_		1F70 289B 
memset_			0851 28E1 
NetworkDriver far * far Platform::network
			0619 061E 15F2 1FC4 2294 2B85 2B89 2BA5 2BAA 2BC1 2BC6 2D25 2D2A 2D83 2D88 2DBA 2DBE 2E30 
Node far * far Page::ProcessNextLoadTask( Node far *, LoadTask far & )
			1A83 
NodeHandler far * far Node::nodeHandlers[]
			17F8 1A16 35CB 
snprintf_		0067 00E7 0109 01BD 01D9 02AC 386C 
strchr_			389B 38D8 
strcmp_			30DB 
strcpy_			118F 167E 1C63 1D6F 1DC5 1DD8 1E1C 1EAE 1ED7 28BD 3327 33DA 3406 3A53 
strerror_		3968 
stricmp_		0483 25C1 25DA 25F2 2605 261F 2632 
strlen_			1F5F 25A1 2824 283D 2865 350F 3989 
strncpy_		31CB 3429 
strstr_			0CB5 0CD4 0D19 0D38 1C74 1C9D 1CE9 1D1F 1E09 1E2F 1E45 1EBF 1EE7 
strtoul_		0416 
StylePool far & far StylePool::Get()
			0898 0E8F 
vfprintf_		0545 
void far App::AddPageHistoryEntry( char const far * )
			27FA 293C 
void far App::FinishFileDownload()
			1467 1492 16BB 
void far App::HandleEmptyRead( char const far *, LoadTask far &, long unsigned far &, bool )
			14B9 184B 
void far App::LogLoadTaskNetStats( char const far *, LoadTask far &, bool )
			1039 1053 
void far App::MaybeLogBulkTransferStats( bool )
			1583 2B5B 
void far App::MaybeLogLoopNetStats( bool )
			1BEB 
void far App::OpenURL( HTTPRequest::RequestType, char const far *, HTTPOptions far * )
			0F5B 
void far App::PumpBulkTransfer()
			138B 
void far App::RequestNewPage( HTTPRequest::RequestType, char const far *, HTTPOptions far * )
			27EC 291F 34F0 354F 356F 
void far App::ResetPage()
			116E 32FA 33A9 36AD 3A31 
void far App::SetBulkTransferActive( bool )
			174F 294C 2A4C 3B19 
void far App::ShowDownloadDialogPage()
			11F7 3A95 
void far App::ShowDownloadProgressPage( char const far * )
			3AE2 
void far App::ShowErrorPage( char const far * )
			115B 1207 1614 
void far App::ShowNoHTTPSPage()
			164A 
void far App::ShowRequestedDownloadDialogPage()
			114A 1662 
void far App::StopLoad()2751 32F2 33F4 3B54 
void far App::UpdateIdleNetwork()
			1BE0 
void far AppInterface::ClearStatusMessage( StatusBarNode::StatusType )
			1B1A 
void far AppInterface::Init()
			0EC2 
void far AppInterface::Reset()
			08CE 
void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType )
			1119 11C3 1564 18C1 18EF 1B06 27C0 290C 2A85 3A8A 3B2C 3B66 
void far AppInterface::Update()
			1BD5 
void far AppInterface::UpdateAddressBar( URL const far & )
			119E 1690 3337 33EA 3A68 
void far AppInterface::UpdateStatusBarNetwork()
			1BF3 
void far FormatByteCount( char far *, int, long )
			00AC 00C7 0204 
void far FormatDownloadProgress( char far *, int, LoadTask far &, long unsigned, long unsigned )
			1537 
void far FormatDownloadResult( char far *, int, long, long unsigned )
			2A02 
void far FormatLoadProgress( char far *, int, char const far *, LoadTask far & )
			0175 1552 1941 
void far HTMLParser::Finish()
			16E7 338F 34AD 3A15 
void far HTMLParser::Parse( char far *, int unsigned )
			13C9 
void far HTMLParser::Reset()
			08B6 
void far HTMLParser::Write( char const far * )
			334A 3359 3368 3377 3386 343C 344B 345A 3469 3478 3486 3495 34A4 36C1 36D0 36DF 36F0 36FF 370E 371D 372C 373B 374A 3774 3784 3794 37A9 37B9 37D0 3800 3882 3913 3923 3933 3958 397F 39A1 39B4 39CB 39DB 39EB 39FB 3A0B 
void far HTTPRequest::Open( HTTPRequest::RequestType, char far *, HTTPOptions far * )
			2080 
void far HTTPRequest::RefreshReceiveWindow()
			257B 
void far HTTPRequest::SetRejectHTTPSRedirects( bool )
			201D 
void far HTTPRequest::SetResponseTimeoutSeconds( int )
			2059 
void far HTTPRequest::Stop()
			228D 
void far ImageDecoder::Allocate()
			0E6A 
void far Layout::Update()
			1B69 
void far LoadTask::Load( HTTPRequest::RequestType, char const far *, HTTPOptions far *, int )
			2783 3AF8 
void far LoadTask::RefreshReceiveWindow()
			2D72 
void far LoadTask::Stop()
			182A 1A57 1C33 24C5 296E 2978 2A73 3A9E 
void far MemBlockAllocator::Init()
			0E3D 
void far MemoryDebugLog( char const far *, ... )
			0A72 0E20 0E30 0E4A 0E62 0E77 0E87 0EA1 0EB1 0ECF 0EDF 0EF9 0F09 0F25 0F41 0F6F 0F93 0FA7 0FCA 0FE5 0FF5 101A 10B3 10CD 10ED 1220 1236 142B 15C3 16D8 16FA 1710 1726 1792 197A 1B2D 1B43 1B59 1B7C 1B8C 1BB1 1BC1 1C09 
void far MemoryDebugLogSetEnabled( bool )
			0946 
void far NetworkStatsLog( char const far *, ... )
			0674 099E 132C 1924 19C7 1ACB 1FAF 2153 2A3E 2B4B 2B7D 2C98 2CC1 2F40 31AA 32D6 
void far NetworkStatsReset()
			095A 
void far NetworkStatsVLog( char const far *, char far * far * )
			0587 05B5 
void far Page::Reset()	08AB 0EEC 
void far Page::SetTitle( char const far * )
			3307 33B6 
void far PageRenderer::Init()
			0F18 
void far PageRenderer::RefreshAll()
			08D7 
void far PageRenderer::Reset()
			08C3 
void far PageRenderer::Update()
			1B9E 
void far Platform::Update()
			0FD2 
void far PumpNetwork()	063C 1289 13E1 1850 1B61 1B94 1BC9 
void far StylePool::Init()
			0E94 
void far UpdateNetworkStatusTaskActivity( LoadTask far &, bool far &, bool far & )
			039E 03B3 

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 BYTE USE16 00000000 bytes

Segment: _DATA PARA USE16 00000004 bytes
0000                          char const far * far frogFindURL:
0000    67 11 00 00                                     DD	L$663

Segment: _BSS PARA USE16 0000000C bytes
0000                          App far * far App::app:
0004                          AppConfig far App::config:

BSS Size: 12 bytes

Segment: App_DATA1 PARA USE16 00000000 bytes

Segment: App_DATA2 BYTE USE16 00001187 bytes
0000                          L$459:
0000    25 6C 64 20 42 00                               %ld B.
0006                          L$460:
0006    25 6C 64 20 4B 42 00                            %ld KB.
000D                          L$461:
000D    25 6C 64 20 4D 42 00                            %ld MB.
0014                          L$462:
0014    25 73 20 25 73 2F 25 73 00                      %s %s/%s.
001D                          L$463:
001D    25 73 20 25 73 00                               %s %s.
0023                          L$464:
0023    44 6F 77 6E 6C 6F 61 64 69 6E 67 00             Downloading.
002F                          L$465:
002F    25 73 20 5B 25 6C 64 20 4B 42 2F 73 5D 00       %s [%ld KB/s].
003D                          L$466:
003D    25 73 00                                        %s.
0040                          L$467:
0040    44 6F 77 6E 6C 6F 61 64 20 63 6F 6D 70 6C 65 74 Download complet
0050    65 3A 20 25 73 20 69 6E 20 25 6C 64 2E 25 6C 64 e: %s in %ld.%ld
0060    20 73 65 63 20 28 25 6C 64 20 4B 42 2F 73 29 00  sec (%ld KB/s).
0070                          L$468:
0070    77 00                                           w.
0072                          L$469:
0072    4E 45 54 53 54 41 54 2E 54 58 54 00             NETSTAT.TXT.
007E                          L$470:
007E    77 00                                           w.
0080                          L$471:
0080    43 3A 5C 4E 45 54 53 54 41 54 2E 54 58 54 00    C:\NETSTAT.TXT.
008F                          L$472:
008F    4E 45 54 53 54 41 54 20 65 6E 61 62 6C 65 64 0A NETSTAT enabled.
009F    00                                              .
00A0                          L$473:
00A0    61 00                                           a.
00A2                          L$474:
00A2    4E 45 54 53 54 41 54 2E 54 58 54 00             NETSTAT.TXT.
00AE                          L$475:
00AE    61 00                                           a.
00B0                          L$476:
00B0    43 3A 5C 4E 45 54 53 54 41 54 2E 54 58 54 00    C:\NETSTAT.TXT.
00BF                          L$477:
00BF    0A 00                                           ..
00C1                          L$478:
00C1    70 61 67 65 00                                  page.
00C6                          L$479:
00C6    63 6F 6E 74 65 6E 74 00                         content.
00CE                          L$480:
00CE    74 61 73 6B 00                                  task.
00D3                          L$481:
00D3    6D 61 6E 75 61 6C 2D 70 75 6D 70 20 74 69 63 6B manual-pump tick
00E3    73 3D 25 6C 64 20 70 61 67 65 42 75 73 79 3D 25 s=%ld pageBusy=%
00F3    64 20 63 6F 6E 74 65 6E 74 42 75 73 79 3D 25 64 d contentBusy=%d
0103    00                                              .
0104                          L$482:
0104    6E 65 74 73 74 61 74 73 00                      netstats.
010D                          L$483:
010D    6E 65 74 73 74 61 74 00                         netstat.
0115                          L$484:
0115    64 6F 77 6E 6C 6F 61 64 73 74 61 74 73 00       downloadstats.
0123                          L$485:
0123    6E 6F 69 6D 61 67 65 73 00                      noimages.
012C                          L$486:
012C    64 75 6D 70 70 61 67 65 00                      dumppage.
0135                          L$487:
0135    69 6E 76 65 72 74 00                            invert.
013C                          L$488:
013C    75 73 65 73 77 61 70 00                         useswap.
0144                          L$489:
0144    6E 6F 65 6D 73 00                               noems.
014A                          L$490:
014A    6E 6F 78 6D 73 00                               noxms.
0150                          L$491:
0150    64 65 62 75 67 00                               debug.
0156                          L$492:
0156    64 65 62 75 67 6D 65 6D 00                      debugmem.
015F                          L$493:
015F    6D 65 6D 6C 6F 67 00                            memlog.
0166                          L$494:
0166    62 6F 6F 74 6C 6F 67 00                         bootlog.
016E                          L$495:
016E    74 72 61 6E 73 6C 69 74 00                      translit.
0177                          L$496:
0177    74 72 61 6E 73 6C 69 74 65 72 61 74 65 00       transliterate.
0185                          L$497:
0185    6E 65 74 6C 65 67 61 63 79 00                   netlegacy.
018F                          L$498:
018F    70 61 67 65 64 72 61 69 6E 00                   pagedrain.
0199                          L$499:
0199    6A 70 65 67 66 61 73 74 00                      jpegfast.
01A2                          L$500:
01A2    6A 70 67 66 61 73 74 00                         jpgfast.
01AA                          L$501:
01AA    6A 70 65 67 62 65 73 74 00                      jpegbest.
01B3                          L$502:
01B3    6A 70 67 62 65 73 74 00                         jpgbest.
01BB                          L$503:
01BB    2D 62 75 6C 6B 70 75 6D 70 3D 00                -bulkpump=.
01C6                          L$504:
01C6    2F 62 75 6C 6B 70 75 6D 70 3D 00                /bulkpump=.
01D1                          L$505:
01D1    2D 6C 69 6E 61 6C 6C 6F 63 3D 00                -linalloc=.
01DC                          L$506:
01DC    2F 6C 69 6E 61 6C 6C 6F 63 3D 00                /linalloc=.
01E7                          L$507:
01E7    6C 69 6E 61 6C 6C 6F 63 00                      linalloc.
01F0                          L$508:
01F0    63 6F 6E 66 69 67 20 6E 65 74 6C 65 67 61 63 79 config netlegacy
0200    3D 25 64 20 70 61 67 65 64 72 61 69 6E 3D 25 64 =%d pagedrain=%d
0210    20 6A 70 65 67 3D 25 64 20 6A 70 65 67 66 61 73  jpeg=%d jpegfas
0220    74 3D 25 64 20 62 75 6C 6B 70 75 6D 70 3D 25 6C t=%d bulkpump=%l
0230    75 20 63 6C 6F 63 6B 73 50 65 72 53 65 63 3D 25 u clocksPerSec=%
0240    6C 64 00                                        ld.
0243                          L$509:
0243    42 4F 4F 54 20 61 70 70 20 63 6F 6E 66 69 67 20 BOOT app config 
0253    70 61 72 73 65 64 20 69 6D 61 67 65 73 3D 25 64 parsed images=%d
0263    20 65 6D 73 3D 25 64 20 78 6D 73 3D 25 64 20 73  ems=%d xms=%d s
0273    77 61 70 3D 25 64 20 6E 65 74 6C 65 67 61 63 79 wap=%d netlegacy
0283    3D 25 64 20 70 61 67 65 64 72 61 69 6E 3D 25 64 =%d pagedrain=%d
0293    20 6E 65 74 73 74 61 74 73 3D 25 64 20 6A 70 65  netstats=%d jpe
02A3    67 3D 25 64 20 6A 70 65 67 66 61 73 74 3D 25 64 g=%d jpegfast=%d
02B3    20 62 75 6C 6B 70 75 6D 70 3D 25 6C 75 00        bulkpump=%lu.
02C1                          L$510:
02C1    4C 49 4E 41 4C 4C 4F 43 20 63 6F 6E 66 69 67 20 LINALLOC config 
02D1    63 68 75 6E 6B 3D 25 75 00                      chunk=%u.
02DA                          L$511:
02DA    42 4F 4F 54 20 6D 65 6D 62 6C 6F 63 6B 20 69 6E BOOT memblock in
02EA    69 74 20 62 65 67 69 6E 00                      it begin.
02F3                          L$512:
02F3    42 4F 4F 54 20 6D 65 6D 62 6C 6F 63 6B 20 69 6E BOOT memblock in
0303    69 74 20 64 6F 6E 65 00                         it done.
030B                          L$513:
030B    42 4F 4F 54 20 69 6D 61 67 65 20 64 65 63 6F 64 BOOT image decod
031B    65 72 20 61 6C 6C 6F 63 61 74 65 20 62 65 67 69 er allocate begi
032B    6E 00                                           n.
032D                          L$514:
032D    42 4F 4F 54 20 69 6D 61 67 65 20 64 65 63 6F 64 BOOT image decod
033D    65 72 20 61 6C 6C 6F 63 61 74 65 20 64 6F 6E 65 er allocate done
034D    00                                              .
034E                          L$515:
034E    42 4F 4F 54 20 73 74 79 6C 65 20 70 6F 6F 6C 20 BOOT style pool 
035E    69 6E 69 74 20 62 65 67 69 6E 00                init begin.
0369                          L$516:
0369    42 4F 4F 54 20 73 74 79 6C 65 20 70 6F 6F 6C 20 BOOT style pool 
0379    69 6E 69 74 20 64 6F 6E 65 00                   init done.
0383                          L$517:
0383    42 4F 4F 54 20 75 69 20 69 6E 69 74 20 62 65 67 BOOT ui init beg
0393    69 6E 00                                        in.
0396                          L$518:
0396    42 4F 4F 54 20 75 69 20 69 6E 69 74 20 64 6F 6E BOOT ui init don
03A6    65 00                                           e.
03A8                          L$519:
03A8    42 4F 4F 54 20 70 61 67 65 20 72 65 73 65 74 20 BOOT page reset 
03B8    62 65 67 69 6E 00                               begin.
03BE                          L$520:
03BE    42 4F 4F 54 20 70 61 67 65 20 72 65 73 65 74 20 BOOT page reset 
03CE    64 6F 6E 65 00                                  done.
03D3                          L$521:
03D3    42 4F 4F 54 20 70 61 67 65 20 72 65 6E 64 65 72 BOOT page render
03E3    65 72 20 69 6E 69 74 20 62 65 67 69 6E 00       er init begin.
03F1                          L$522:
03F1    42 4F 4F 54 20 70 61 67 65 20 72 65 6E 64 65 72 BOOT page render
0401    65 72 20 69 6E 69 74 20 64 6F 6E 65 00          er init done.
040E                          L$523:
040E    42 4F 4F 54 20 69 6E 69 74 69 61 6C 20 6F 70 65 BOOT initial ope
041E    6E 20 75 72 6C 20 62 65 67 69 6E 00             n url begin.
042A                          L$524:
042A    42 4F 4F 54 20 69 6E 69 74 69 61 6C 20 6F 70 65 BOOT initial ope
043A    6E 20 75 72 6C 20 64 6F 6E 65 00                n url done.
0445                          L$525:
0445    42 4F 4F 54 20 69 6E 69 74 69 61 6C 20 66 6F 63 BOOT initial foc
0455    75 73 20 61 64 64 72 65 73 73 20 62 65 67 69 6E us address begin
0465    00                                              .
0466                          L$526:
0466    42 4F 4F 54 20 69 6E 69 74 69 61 6C 20 66 6F 63 BOOT initial foc
0476    75 73 20 61 64 64 72 65 73 73 20 64 6F 6E 65 00 us address done.
0486                          L$527:
0486    42 4F 4F 54 20 61 70 70 20 6D 61 69 6E 20 6C 6F BOOT app main lo
0496    6F 70 20 62 65 67 69 6E 00                      op begin.
049F                          L$528:
049F    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
04AF    70 6C 61 74 66 6F 72 6D 20 75 70 64 61 74 65 20 platform update 
04BF    62 65 67 69 6E 00                               begin.
04C5                          L$529:
04C5    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
04D5    70 6C 61 74 66 6F 72 6D 20 75 70 64 61 74 65 20 platform update 
04E5    64 6F 6E 65 00                                  done.
04EA                          L$530:
04EA    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
04FA    6D 6F 75 73 65 20 72 65 66 72 65 73 68 20 62 65 mouse refresh be
050A    67 69 6E 00                                     gin.
050E                          L$531:
050E    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
051E    6D 6F 75 73 65 20 72 65 66 72 65 73 68 20 64 6F mouse refresh do
052E    6E 65 00                                        ne.
0531                          L$532:
0531    70 61 67 65 00                                  page.
0536                          L$533:
0536    63 6F 6E 74 65 6E 74 00                         content.
053E                          L$534:
053E    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
054E    70 61 67 65 20 6C 6F 61 64 20 62 65 67 69 6E 20 page load begin 
055E    68 61 73 3D 25 64 20 72 65 71 75 65 73 74 65 64 has=%d requested
056E    3D 25 64 20 70 61 72 73 65 72 46 69 6E 69 73 68 =%d parserFinish
057E    65 64 3D 25 64 20 64 6F 77 6E 6C 6F 61 64 3D 25 ed=%d download=%
058E    64 00                                           d.
0590                          L$535:
0590    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
05A0    70 61 67 65 20 6C 6F 61 64 20 63 6F 6E 74 65 6E page load conten
05B0    74 20 62 65 67 69 6E 00                         t begin.
05B8                          L$536:
05B8    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
05C8    70 61 67 65 20 6C 6F 61 64 20 72 65 71 75 65 73 page load reques
05D8    74 65 64 20 62 65 67 69 6E 00                   ted begin.
05E2                          L$537:
05E2    44 6F 77 6E 6C 6F 61 64 69 6E 67 20 63 6F 6E 74 Downloading cont
05F2    65 6E 74 2E 2E 2E 00                            ent....
05F9                          L$538:
05F9    44 6F 77 6E 6C 6F 61 64 20 69 73 20 6F 6E 6C 79 Download is only
0609    20 61 76 61 69 6C 61 62 6C 65 20 66 6F 72 20 72  available for r
0619    65 6D 6F 74 65 20 55 52 4C 73 00                emote URLs.
0624                          L$539:
0624    50 61 72 73 69 6E 67 20 70 61 67 65 20 63 6F 6E Parsing page con
0634    74 65 6E 74 2E 2E 2E 00                         tent....
063C                          L$540:
063C    55 6E 73 75 70 70 6F 72 74 65 64 20 66 69 6C 65 Unsupported file
064C    20 66 6F 72 6D 61 74 00                          format.
0654                          L$541:
0654    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
0664    70 61 67 65 20 6C 6F 61 64 20 72 65 71 75 65 73 page load reques
0674    74 65 64 20 64 6F 6E 65 00                      ted done.
067D                          L$542:
067D    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
068D    70 61 67 65 20 6C 6F 61 64 20 72 65 61 64 20 62 page load read b
069D    65 67 69 6E 00                                  egin.
06A2                          L$543:
06A2    66 69 72 73 74 42 79 74 65 20 74 69 63 6B 73 3D firstByte ticks=
06B2    25 6C 64 20 73 65 74 75 70 4D 73 3D 25 6C 64 00 %ld setupMs=%ld.
06C2                          L$544:
06C2    70 61 67 65 00                                  page.
06C7                          L$545:
06C7    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
06D7    70 61 67 65 20 6C 6F 61 64 20 72 65 61 64 20 64 page load read d
06E7    6F 6E 65 20 62 79 74 65 73 3D 25 75 00          one bytes=%u.
06F4                          L$546:
06F4    4C 6F 61 64 69 6E 67 20 63 6F 6D 70 6C 65 74 65 Loading complete
0704    00                                              .
0705                          L$547:
0705    4C 6F 61 64 69 6E 67 00                         Loading.
070D                          L$548:
070D    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
071D    70 61 67 65 20 6C 6F 61 64 20 65 6D 70 74 79 20 page load empty 
072D    62 65 67 69 6E 20 72 65 71 75 65 73 74 65 64 3D begin requested=
073D    25 64 20 62 75 73 79 3D 25 64 20 70 61 72 73 65 %d busy=%d parse
074D    72 46 69 6E 69 73 68 65 64 3D 25 64 00          rFinished=%d.
075A                          L$549:
075A    46 61 69 6C 65 64 20 74 6F 20 6D 61 6B 65 20 6E Failed to make n
076A    65 74 77 6F 72 6B 20 72 65 71 75 65 73 74 00    etwork request.
0779                          L$550:
0779    4E 6F 20 6E 65 74 77 6F 72 6B 20 69 6E 74 65 72 No network inter
0789    66 61 63 65 20 61 76 61 69 6C 61 62 6C 65 00    face available.
0798                          L$551:
0798    46 69 6C 65 20 6E 6F 74 20 66 6F 75 6E 64 00    File not found.
07A7                          L$552:
07A7    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
07B7    70 61 72 73 65 72 20 66 69 6E 69 73 68 20 63 61 parser finish ca
07C7    6C 6C 20 62 65 67 69 6E 00                      ll begin.
07D0                          L$553:
07D0    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
07E0    70 61 72 73 65 72 20 66 69 6E 69 73 68 20 63 61 parser finish ca
07F0    6C 6C 20 64 6F 6E 65 00                         ll done.
07F8                          L$554:
07F8    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
0808    70 61 67 65 20 6C 6F 61 64 20 65 6D 70 74 79 20 page load empty 
0818    64 6F 6E 65 00                                  done.
081D                          L$555:
081D    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
082D    70 61 67 65 20 6C 6F 61 64 20 64 6F 6E 65 00    page load done.
083C                          L$556:
083C    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
084C    63 6F 6E 74 65 6E 74 20 6C 6F 61 64 20 62 65 67 content load beg
085C    69 6E 20 68 61 73 3D 25 64 20 62 75 73 79 3D 25 in has=%d busy=%
086C    64 20 74 61 72 67 65 74 3D 25 70 00             d target=%p.
0878                          L$557:
0878    63 6F 6E 74 65 6E 74 00                         content.
0880                          L$558:
0880    4A 50 45 47 20 64 65 63 6F 64 65 20 63 61 6E 63 JPEG decode canc
0890    65 6C 6C 65 64 00                               elled.
0896                          L$559:
0896    49 6D 61 67 65 20 6C 6F 61 64 65 64 00          Image loaded.
08A3                          L$560:
08A3    63 6F 6E 74 65 6E 74 20 69 6D 61 67 65 2D 6C 6F content image-lo
08B3    61 64 65 64 20 74 69 63 6B 73 3D 25 6C 64 20 62 aded ticks=%ld b
08C3    79 74 65 73 3D 25 6C 64 20 74 61 72 67 65 74 3D ytes=%ld target=
08D3    25 70 00                                        %p.
08D6                          L$561:
08D6    4C 6F 61 64 69 6E 67 20 69 6D 61 67 65 00       Loading image.
08E4                          L$562:
08E4    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
08F4    63 6F 6E 74 65 6E 74 20 6C 6F 61 64 20 69 64 6C content load idl
0904    65 20 62 65 67 69 6E 20 74 61 72 67 65 74 3D 25 e begin target=%
0914    70 00                                           p.
0916                          L$563:
0916    63 6F 6E 74 65 6E 74 20 66 69 6E 69 73 68 20 62 content finish b
0926    65 67 69 6E 20 74 69 63 6B 73 3D 25 6C 64 20 74 egin ticks=%ld t
0936    61 72 67 65 74 3D 25 70 20 6C 61 79 6F 75 74 46 arget=%p layoutF
0946    69 6E 69 73 68 65 64 3D 25 64 00                inished=%d.
0951                          L$564:
0951    63 6F 6E 74 65 6E 74 20 66 69 6E 69 73 68 20 64 content finish d
0961    6F 6E 65 20 74 69 63 6B 73 3D 25 6C 64 20 6E 65 one ticks=%ld ne
0971    78 74 3D 25 70 20 6C 61 79 6F 75 74 46 69 6E 69 xt=%p layoutFini
0981    73 68 65 64 3D 25 64 20 70 61 67 65 4D 65 6D 45 shed=%d pageMemE
0991    72 72 3D 25 64 00                               rr=%d.
0997                          L$565:
0997    4F 75 74 20 6F 66 20 6D 65 6D 6F 72 79 20 77 68 Out of memory wh
09A7    65 6E 20 6C 6F 61 64 69 6E 67 20 70 61 67 65 00 en loading page.
09B7                          L$566:
09B7    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
09C7    63 6F 6E 74 65 6E 74 20 6C 6F 61 64 20 69 64 6C content load idl
09D7    65 20 64 6F 6E 65 00                            e done.
09DE                          L$567:
09DE    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
09EE    63 6F 6E 74 65 6E 74 20 6C 6F 61 64 20 64 6F 6E content load don
09FE    65 00                                           e.
0A00                          L$568:
0A00    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
0A10    6C 61 79 6F 75 74 20 75 70 64 61 74 65 20 62 65 layout update be
0A20    67 69 6E 00                                     gin.
0A24                          L$569:
0A24    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
0A34    6C 61 79 6F 75 74 20 75 70 64 61 74 65 20 64 6F layout update do
0A44    6E 65 00                                        ne.
0A47                          L$570:
0A47    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
0A57    72 65 6E 64 65 72 65 72 20 75 70 64 61 74 65 20 renderer update 
0A67    62 65 67 69 6E 00                               begin.
0A6D                          L$571:
0A6D    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
0A7D    72 65 6E 64 65 72 65 72 20 75 70 64 61 74 65 20 renderer update 
0A8D    64 6F 6E 65 00                                  done.
0A92                          L$572:
0A92    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
0AA2    75 69 20 75 70 64 61 74 65 20 62 65 67 69 6E 00 ui update begin.
0AB2                          L$573:
0AB2    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
0AC2    75 69 20 75 70 64 61 74 65 20 64 6F 6E 65 00    ui update done.
0AD1                          L$574:
0AD1    68 74 74 70 3A 2F 2F 00                         http://.
0AD9                          L$575:
0AD9    66 69 6C 65 3A 2F 2F 00                         file://.
0AE1                          L$576:
0AE1    72 62 00                                        rb.
0AE4                          L$577:
0AE4    68 74 74 70 73 3A 2F 2F 00                      https://.
0AED                          L$578:
0AED    3A 2F 2F 00                                     ://.
0AF1                          L$579:
0AF1    72 62 00                                        rb.
0AF4                          L$580:
0AF4    66 69 6C 65 3A 2F 2F 00                         file://.
0AFC                          L$581:
0AFC    68 74 74 70 3A 2F 2F 00                         http://.
0B04                          L$582:
0B04    2F 2E 2F 00                                     /./.
0B08                          L$583:
0B08    2F 2E 2E 2F 00                                  /../.
0B0D                          L$584:
0B0D    3A 2F 2F 00                                     ://.
0B11                          L$585:
0B11    2F 2E 2E 2F 00                                  /../.
0B16                          L$586:
0B16    2F 2E 2E 2F 00                                  /../.
0B1B                          L$587:
0B1B    74 61 73 6B 2D 6F 70 65 6E 20 25 73 20 74 69 63 task-open %s tic
0B2B    6B 73 3D 25 6C 64 20 74 79 70 65 3D 25 64 20 75 ks=%ld type=%d u
0B3B    72 6C 3D 22 25 2E 31 32 30 73 22 00             rl="%.120s".
0B47                          L$588:
0B47    77 62 00                                        wb.
0B4A                          L$589:
0B4A    64 75 6D 70 2E 68 74 6D 00                      dump.htm.
0B53                          L$590:
0B53    6C 6F 63 61 6C 00                               local.
0B59                          L$591:
0B59    74 61 73 6B 2D 73 74 6F 70 20 25 73 20 74 69 63 task-stop %s tic
0B69    6B 73 3D 25 6C 64 20 74 79 70 65 3D 25 64 20 62 ks=%ld type=%d b
0B79    79 74 65 73 3D 25 6C 64 20 73 69 7A 65 3D 25 6C ytes=%ld size=%l
0B89    64 20 73 74 61 74 75 73 3D 22 25 73 22 00       d status="%s".
0B97                          L$592:
0B97    67 69 66 00                                     gif.
0B9B                          L$593:
0B9B    69 6D 61 67 65 2F 67 69 66 00                   image/gif.
0BA5                          L$594:
0BA5    70 6E 67 00                                     png.
0BA9                          L$595:
0BA9    69 6D 61 67 65 2F 70 6E 67 00                   image/png.
0BB3                          L$596:
0BB3    6A 70 65 67 00                                  jpeg.
0BB8                          L$597:
0BB8    6A 70 67 00                                     jpg.
0BBC                          L$598:
0BBC    69 6D 61 67 65 2F 6A 70 65 67 00                image/jpeg.
0BC7                          L$599:
0BC7    68 74 6D 00                                     htm.
0BCB                          L$600:
0BCB    68 74 6D 6C 00                                  html.
0BD0                          L$601:
0BD0    74 65 78 74 2F 68 74 6D 6C 00                   text/html.
0BDA                          L$602:
0BDA    74 65 78 74 2F 70 6C 61 69 6E 00                text/plain.
0BE5                          L$603:
0BE5    74 65 78 74 2F 68 74 6D 6C 00                   text/html.
0BEF                          L$604:
0BEF    43 6F 6E 6E 65 63 74 69 6E 67 20 74 6F 20 73 65 Connecting to se
0BFF    72 76 65 72 2E 2E 2E 00                         rver....
0C07                          L$605:
0C07    4E 6F 20 55 52 4C 20 74 6F 20 64 6F 77 6E 6C 6F No URL to downlo
0C17    61 64 00                                        ad.
0C1A                          L$606:
0C1A    63 6F 6D 70 6C 65 74 65 20 62 79 74 65 73 3D 25 complete bytes=%
0C2A    6C 64 20 74 69 63 6B 73 3D 25 6C 64 20 6D 73 3D ld ticks=%ld ms=
0C3A    25 6C 64 00                                     %ld.
0C3E                          L$607:
0C3E    62 65 67 69 6E 20 62 79 74 65 73 3D 25 6C 64 20 begin bytes=%ld 
0C4E    62 75 6C 6B 70 75 6D 70 3D 25 6C 75 00          bulkpump=%lu.
0C5B                          L$608:
0C5B    65 6E 64 20 62 79 74 65 73 3D 25 6C 64 00       end bytes=%ld.
0C69                          L$609:
0C69    6C 6F 63 61 6C 00                               local.
0C6F                          L$610:
0C6F    72 65 61 64 2D 7A 65 72 6F 20 74 61 73 6B 3D 25 read-zero task=%
0C7F    73 20 74 69 63 6B 73 3D 25 6C 64 20 62 79 74 65 s ticks=%ld byte
0C8F    73 3D 25 6C 64 20 73 74 61 74 75 73 3D 22 25 73 s=%ld status="%s
0C9F    22 20 74 61 72 67 65 74 3D 25 70 00             " target=%p.
0CAB                          L$611:
0CAB    72 65 61 64 2D 7A 65 72 6F 20 74 61 73 6B 3D 25 read-zero task=%
0CBB    73 20 74 69 63 6B 73 3D 25 6C 64 20 62 79 74 65 s ticks=%ld byte
0CCB    73 3D 25 6C 64 20 73 74 61 74 75 73 3D 22 25 73 s=%ld status="%s
0CDB    22 00                                           ".
0CDD                          L$612:
0CDD    64 6F 77 6E 6C 6F 61 64 20 74 69 63 6B 73 3D 25 download ticks=%
0CED    6C 64 20 6D 73 3D 25 6C 64 20 73 61 6D 70 6C 65 ld ms=%ld sample
0CFD    54 69 63 6B 73 3D 25 6C 64 20 73 61 6D 70 6C 65 Ticks=%ld sample
0D0D    4D 73 3D 25 6C 64 20 62 79 74 65 73 3D 25 6C 64 Ms=%ld bytes=%ld
0D1D    20 73 61 6D 70 6C 65 3D 25 6C 64 20 72 65 61 64  sample=%ld read
0D2D    73 3D 25 6C 75 20 7A 65 72 6F 3D 25 6C 75 20 70 s=%lu zero=%lu p
0D3D    75 6D 70 73 3D 25 6C 75 20 62 75 6C 6B 70 75 6D umps=%lu bulkpum
0D4D    70 3D 25 6C 75 00                               p=%lu.
0D53                          L$613:
0D53    6C 6F 63 61 6C 00                               local.
0D59                          L$614:
0D59    6E 6F 2D 72 65 71 75 65 73 74 00                no-request.
0D64                          L$615:
0D64    69 64 6C 65 00                                  idle.
0D69                          L$616:
0D69    00                                              .
0D6A                          L$617:
0D6A    74 61 73 6B 20 25 73 20 74 69 63 6B 73 3D 25 6C task %s ticks=%l
0D7A    64 20 73 74 61 74 75 73 3D 25 64 20 74 65 78 74 d status=%d text
0D8A    3D 22 25 73 22 20 62 79 74 65 73 3D 25 6C 64 20 ="%s" bytes=%ld 
0D9A    73 69 7A 65 3D 25 6C 64 20 68 61 73 3D 25 64 20 size=%ld has=%d 
0DAA    62 75 73 79 3D 25 64 20 64 6F 6E 65 3D 25 64 20 busy=%d done=%d 
0DBA    72 65 71 75 65 73 74 65 64 3D 25 64 20 74 61 72 requested=%d tar
0DCA    67 65 74 3D 25 70 20 75 72 6C 3D 22 25 2E 39 36 get=%p url="%.96
0DDA    73 22 00                                        s".
0DDD                          L$618:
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
0E70                          L$619:
0E70    45 72 72 6F 72 00                               Error.
0E76                          L$620:
0E76    3C 68 74 6D 6C 3E 00                            <html>.
0E7D                          L$621:
0E7D    3C 68 31 3E 45 72 72 6F 72 20 6C 6F 61 64 69 6E <h1>Error loadin
0E8D    67 20 70 61 67 65 3C 2F 68 31 3E 00             g page</h1>.
0E99                          L$622:
0E99    3C 68 72 3E 00                                  <hr>.
0E9E                          L$623:
0E9E    3C 2F 68 74 6D 6C 3E 00                         </html>.
0EA6                          L$624:
0EA6    48 54 54 50 53 20 75 6E 73 75 70 70 6F 72 74 65 HTTPS unsupporte
0EB6    64 00                                           d.
0EB8                          L$625:
0EB8    3C 68 74 6D 6C 3E 00                            <html>.
0EBF                          L$626:
0EBF    3C 68 31 3E 48 54 54 50 53 20 75 6E 73 75 70 70 <h1>HTTPS unsupp
0ECF    6F 72 74 65 64 3C 2F 68 31 3E 00                orted</h1>.
0EDA                          L$627:
0EDA    3C 68 72 3E 00                                  <hr>.
0EDF                          L$628:
0EDF    53 6F 72 72 79 20 74 68 69 73 20 62 72 6F 77 73 Sorry this brows
0EEF    65 72 20 64 6F 65 73 20 6E 6F 74 20 73 75 70 70 er does not supp
0EFF    6F 72 74 20 48 54 54 50 53 21 3C 62 72 3E 00    ort HTTPS!<br>.
0F0E                          L$629:
0F0E    3C 61 20 68 72 65 66 3D 22 00                   <a href=".
0F18                          L$630:
0F18    22 3E 56 69 73 69 74 20 74 68 69 73 20 73 69 74 ">Visit this sit
0F28    65 20 76 69 61 20 46 72 6F 67 46 69 6E 64 3C 2F e via FrogFind</
0F38    61 3E 00                                        a>.
0F3B                          L$631:
0F3B    3C 2F 68 74 6D 6C 3E 00                         </html>.
0F43                          L$632:
0F43    3C 68 74 6D 6C 3E 3C 62 6F 64 79 3E 3C 63 65 6E <html><body><cen
0F53    74 65 72 3E 00                                  ter>.
0F58                          L$633:
0F58    3C 68 31 3E 44 6F 77 6E 6C 6F 61 64 69 6E 67 3C <h1>Downloading<
0F68    2F 68 31 3E 00                                  /h1>.
0F6D                          L$634:
0F6D    3C 68 72 3E 00                                  <hr>.
0F72                          L$635:
0F72    3C 62 72 3E 20 74 6F 20 00                      <br> to .
0F7B                          L$636:
0F7B    3C 68 72 3E 00                                  <hr>.
0F80                          L$637:
0F80    3C 66 6F 72 6D 20 61 63 74 69 6F 6E 3D 22 63 61 <form action="ca
0F90    6E 63 65 6C 3A 2F 2F 22 3E 00                   ncel://">.
0F9A                          L$638:
0F9A    3C 69 6E 70 75 74 20 74 79 70 65 3D 22 62 75 74 <input type="but
0FAA    74 6F 6E 22 20 76 61 6C 75 65 3D 22 43 61 6E 63 ton" value="Canc
0FBA    65 6C 22 2F 3E 00                               el"/>.
0FC0                          L$639:
0FC0    3C 2F 66 6F 72 6D 3E 00                         </form>.
0FC8                          L$640:
0FC8    3C 2F 63 65 6E 74 65 72 3E 3C 2F 62 6F 64 79 3E </center></body>
0FD8    3C 2F 68 74 6D 6C 3E 00                         </html>.
0FE0                          L$641:
0FE0    3C 68 74 6D 6C 3E 3C 62 6F 64 79 3E 3C 63 65 6E <html><body><cen
0FF0    74 65 72 3E 00                                  ter>.
0FF5                          L$642:
0FF5    3C 68 31 3E 44 6F 20 79 6F 75 20 77 61 6E 74 20 <h1>Do you want 
1005    74 6F 20 64 6F 77 6E 6C 6F 61 64 20 74 68 69 73 to download this
1015    20 66 69 6C 65 3F 3C 2F 68 31 3E 00              file?</h1>.
1021                          L$643:
1021    3C 68 72 3E 00                                  <hr>.
1026                          L$644:
1026    3C 62 72 3E 3C 62 3E 43 6F 6E 74 65 6E 74 20 74 <br><b>Content t
1036    79 70 65 3A 20 00                               ype: .
103C                          L$645:
103C    3C 62 72 3E 53 69 7A 65 3A 20 00                <br>Size: .
1047                          L$646:
1047    25 64 20 62 79 74 65 73 00                      %d bytes.
1050                          L$647:
1050    25 64 20 4B 42 00                               %d KB.
1056                          L$648:
1056    25 64 20 4D 42 00                               %d MB.
105C                          L$649:
105C    3C 2F 62 3E 3C 68 72 3E 00                      </b><hr>.
1065                          L$650:
1065    3C 66 6F 72 6D 20 61 63 74 69 6F 6E 3D 22 64 6F <form action="do
1075    77 6E 6C 6F 61 64 3A 2F 2F 22 3E 00             wnload://">.
1081                          L$651:
1081    3C 69 6E 70 75 74 20 6E 61 6D 65 3D 22 70 61 74 <input name="pat
1091    68 22 20 74 79 70 65 3D 22 74 65 78 74 22 20 77 h" type="text" w
10A1    69 64 74 68 3D 22 37 35 25 22 20 76 61 6C 75 65 idth="75%" value
10B1    3D 22 00                                        =".
10B4                          L$652:
10B4    43 61 6E 27 74 20 67 65 74 20 63 75 72 72 65 6E Can't get curren
10C4    74 20 70 61 74 68 3A 20 00                      t path: .
10CD                          L$653:
10CD    5C 00                                           \.
10CF                          L$654:
10CF    22 2F 3E 3C 62 72 3E 00                         "/><br>.
10D7                          L$655:
10D7    3C 62 72 3E 00                                  <br>.
10DC                          L$656:
10DC    3C 69 6E 70 75 74 20 74 79 70 65 3D 22 62 75 74 <input type="but
10EC    74 6F 6E 22 20 76 61 6C 75 65 3D 22 44 6F 77 6E ton" value="Down
10FC    6C 6F 61 64 22 2F 3E 00                         load"/>.
1104                          L$657:
1104    3C 2F 66 6F 72 6D 3E 00                         </form>.
110C                          L$658:
110C    3C 2F 63 65 6E 74 65 72 3E 3C 2F 62 6F 64 79 3E </center></body>
111C    3C 2F 68 74 6D 6C 3E 00                         </html>.
1124                          L$659:
1124    43 68 6F 6F 73 65 20 64 6F 77 6E 6C 6F 61 64 20 Choose download 
1134    70 61 74 68 00                                  path.
1139                          L$660:
1139    77 62 00                                        wb.
113C                          L$661:
113C    43 6F 6E 6E 65 63 74 69 6E 67 20 74 6F 20 73 65 Connecting to se
114C    72 76 65 72 2E 2E 2E 00                         rver....
1154                          L$662:
1154    44 6F 77 6E 6C 6F 61 64 20 63 61 6E 63 65 6C 6C Download cancell
1164    65 64 00                                        ed.
1167                          L$663:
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
0012    75 04                     JNE         L$664 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$665 
0018                          L$664:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$666 
0026                          L$665:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$666:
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
0012    75 04                     JNE         L$667 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$668 
0018                          L$667:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$669 
0026                          L$668:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$669:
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
			App_TEXT		00002BEA
bool far LoadTask::HasContent()
			App_TEXT		00002331
bool far LoadTask::IsBusy()
			App_TEXT		000022E6
bool far LoadTask::IsDownloadComplete()
			App_TEXT		000026BB
bool far LoadTask::NeedsNetworkIdle()
			App_TEXT		00002305
char const far * far LoadTask::GetContentType()
			App_TEXT		00002581
char const far * far LoadTask::GetURL()
			App_TEXT		000022BA
far App::App()		App_TEXT		0000067C
far App::~App()		App_TEXT		0000086E
int unsigned far LoadTask::GetContent( char far *, int unsigned )
			App_TEXT		00002390
long far LoadTask::GetBytesDownloaded()
			App_TEXT		00002684
long far LoadTask::GetContentSize()
			App_TEXT		0000264D
void far App::AddPageHistoryEntry( char const far * )
			App_TEXT		000027FE
void far App::BeginFileDownload( char const far * )
			App_TEXT		00003AA3
void far App::CancelFileDownload()
			App_TEXT		00003B32
void far App::DebugPumpNetwork()
			App_TEXT		00000635
void far App::DownloadURL( char const far * )
			App_TEXT		000028E7
void far App::FinishFileDownload()
			App_TEXT		0000297D
void far App::GetNetworkStatusBarInfo( long far &, bool far &, bool far & )
			App_TEXT		0000034E
void far App::HandleEmptyRead( char const far *, LoadTask far &, long unsigned far &, bool )
			App_TEXT		00002CD0
void far App::LoadImageNodeContent( Node far * )
			App_TEXT		00003574
void far App::LogLoadTaskNetStats( char const far *, LoadTask far &, bool )
			App_TEXT		00002F88
void far App::LogNetworkStats( char const far *, ... )
			App_TEXT		0000056A
void far App::MaybeLogBulkTransferStats( bool )
			App_TEXT		00002E40
void far App::MaybeLogLoopNetStats( bool )
			App_TEXT		000031FD
void far App::NextPage()App_TEXT		000034F5
void far App::OpenURL( HTTPRequest::RequestType, char const far *, HTTPOptions far * )
			App_TEXT		000027CD
void far App::PreviousPage()
			App_TEXT		000034B4
void far App::PumpBulkTransfer()
			App_TEXT		00002BB6
void far App::ReloadPage()
			App_TEXT		00003553
void far App::RequestNewPage( HTTPRequest::RequestType, char const far *, HTTPOptions far * )
			App_TEXT		00002729
void far App::ResetPage()
			App_TEXT		0000087D
void far App::Run( int, char far * far * )
			App_TEXT		000008DD
void far App::SetBulkTransferActive( bool )
			App_TEXT		00002A8C
void far App::ShowDownloadDialogPage()
			App_TEXT		00003754
void far App::ShowDownloadProgressPage( char const far * )
			App_TEXT		0000369B
void far App::ShowErrorPage( char const far * )
			App_TEXT		000032DE
void far App::ShowNoHTTPSPage()
			App_TEXT		00003399
void far App::ShowRequestedDownloadDialogPage()
			App_TEXT		00003A20
void far App::StopLoad()App_TEXT		00002941
void far App::UpdateIdleNetwork()
			App_TEXT		00002DA3
void far LoadTask::Load( HTTPRequest::RequestType, char const far *, HTTPOptions far *, int )
			App_TEXT		00001C20
void far LoadTask::RefreshReceiveWindow()
			App_TEXT		0000255E
void far LoadTask::Stop()
			App_TEXT		000020CB
void far VideoDriver::InvertVideoOutput()
			App_TEXT		000035EE
