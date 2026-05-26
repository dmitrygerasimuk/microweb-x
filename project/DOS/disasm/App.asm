Module: F:\DOS\MICROWEB\dev\src\App.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: App_TEXT BYTE USE16 00003B0C bytes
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
0022    B8 00 00                  MOV         AX,offset L$455 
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
0045    B8 06 00                  MOV         AX,offset L$456 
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
005D    B8 0D 00                  MOV         AX,offset L$457 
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
00DD    B8 14 00                  MOV         AX,offset L$458 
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
00FF    B8 1D 00                  MOV         AX,offset L$459 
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
0168    B8 23 00                  MOV         AX,offset L$460 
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
01B3    B8 2F 00                  MOV         AX,offset L$461 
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
01CF    B8 3D 00                  MOV         AX,offset L$462 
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
029E    B8 40 00                  MOV         AX,offset L$463 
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
0496    BB 70 00                  MOV         BX,offset L$464 
0499    B9 00 00                  MOV         CX,App_DATA2 
049C    B8 72 00                  MOV         AX,offset L$465 
049F    89 CA                     MOV         DX,CX 
04A1    9A 00 00 00 00            CALL        fopen_ 
04A6    89 D1                     MOV         CX,DX 
04A8    89 C2                     MOV         DX,AX 
04AA    89 CB                     MOV         BX,CX 
04AC    85 C9                     TEST        CX,CX 
04AE    75 1C                     JNE         L$43 
04B0    85 C0                     TEST        AX,AX 
04B2    75 18                     JNE         L$43 
04B4    BB 7E 00                  MOV         BX,offset L$466 
04B7    B9 00 00                  MOV         CX,App_DATA2 
04BA    B8 80 00                  MOV         AX,offset L$467 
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
04D8    B8 8F 00                  MOV         AX,offset L$468 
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
04FC    BB A0 00                  MOV         BX,offset L$469 
04FF    B9 00 00                  MOV         CX,App_DATA2 
0502    B8 A2 00                  MOV         AX,offset L$470 
0505    89 CA                     MOV         DX,CX 
0507    9A 00 00 00 00            CALL        fopen_ 
050C    89 C7                     MOV         DI,AX 
050E    89 D6                     MOV         SI,DX 
0510    85 D2                     TEST        DX,DX 
0512    75 18                     JNE         L$46 
0514    85 C0                     TEST        AX,AX 
0516    75 14                     JNE         L$46 
0518    BB AE 00                  MOV         BX,offset L$471 
051B    B9 00 00                  MOV         CX,App_DATA2 
051E    B8 B0 00                  MOV         AX,offset L$472 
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
054D    B8 BF 00                  MOV         AX,offset L$473 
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
05E0    B8 C1 00                  MOV         AX,offset L$474 
05E3    EB 14                     JMP         L$51 
05E5                          L$49:
05E5    81 C1 F8 21               ADD         CX,0x21f8 
05E9    39 DA                     CMP         DX,BX 
05EB    75 09                     JNE         L$50 
05ED    39 C8                     CMP         AX,CX 
05EF    75 05                     JNE         L$50 
05F1    B8 C6 00                  MOV         AX,offset L$475 
05F4    EB 03                     JMP         L$51 
05F6                          L$50:
05F6    B8 CE 00                  MOV         AX,offset L$476 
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
066F    B8 D3 00                  MOV         AX,offset L$477 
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
08EF    89 5E 52                  MOV         word ptr 0x52[BP],BX 
08F2    8E DA                     MOV         DS,DX 
08F4    C6 84 18 24 01            MOV         byte ptr 0x2418[SI],0x01 
08F9    31 C0                     XOR         AX,AX 
08FB    89 46 6E                  MOV         word ptr 0x6e[BP],AX 
08FE    89 46 70                  MOV         word ptr 0x70[BP],AX 
0901    36 80 0E 00 00 31         OR          byte ptr SS:AppConfig far App::config,0x31 
0907    36 80 26 00 00 35         AND         byte ptr SS:AppConfig far App::config,0x35 
090D    36 80 26 01 00 F0         AND         byte ptr SS:AppConfig far App::config+0x1,0xf0 
0913    36 80 0E 01 00 08         OR          byte ptr SS:AppConfig far App::config+0x1,0x08 
0919    36 A3 04 00               MOV         word ptr SS:AppConfig far App::config+0x4,AX 
091D    36 A3 06 00               MOV         word ptr SS:AppConfig far App::config+0x6,AX 
0921    36 C7 06 02 00 00 40      MOV         word ptr SS:AppConfig far App::config+0x2,0x4000 
0928    83 FB 01                  CMP         BX,0x0001 
092B    7E 08                     JLE         L$59 
092D    C7 46 74 01 00            MOV         word ptr 0x74[BP],0x0001 
0932    E9 53 04                  JMP         L$90 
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
0956    E9 9C 00                  JMP         L$62 
0959                          L$61:
0959    E8 00 00                  CALL        void far NetworkStatsReset() 
095C    31 C0                     XOR         AX,AX 
095E    50                        PUSH        AX 
095F    B8 E8 03                  MOV         AX,0x03e8 
0962    50                        PUSH        AX 
0963    36 FF 36 06 00            PUSH        word ptr SS:AppConfig far App::config+0x6 
0968    36 FF 36 04 00            PUSH        word ptr SS:AppConfig far App::config+0x4 
096D    88 E1                     MOV         CL,AH 
096F    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
0973    D2 E8                     SHR         AL,CL 
0975    24 01                     AND         AL,0x01 
0977    30 E4                     XOR         AH,AH 
0979    50                        PUSH        AX 
097A    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
097E    D0 E8                     SHR         AL,0x01 
0980    24 01                     AND         AL,0x01 
0982    50                        PUSH        AX 
0983    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
0987    24 01                     AND         AL,0x01 
0989    50                        PUSH        AX 
098A    B8 00 00                  MOV         AX,App_DATA2 
098D    50                        PUSH        AX 
098E    B8 F0 01                  MOV         AX,offset L$504 
0991    50                        PUSH        AX 
0992    E8 00 00                  CALL        void far NetworkStatsLog( char const far *, ... ) 
0995    83 C4 12                  ADD         SP,0x0012 
0998    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
099B    C7 84 3E 26 FF FF         MOV         word ptr 0x263e[SI],0xffff 
09A1    C7 84 40 26 FF FF         MOV         word ptr 0x2640[SI],0xffff 
09A7    C6 84 42 26 00            MOV         byte ptr 0x2642[SI],0x00 
09AC    C6 84 72 26 00            MOV         byte ptr 0x2672[SI],0x00 
09B1    C7 84 A2 26 FF FF         MOV         word ptr 0x26a2[SI],0xffff 
09B7    C7 84 A4 26 FF FF         MOV         word ptr 0x26a4[SI],0xffff 
09BD    C7 84 A6 26 FF FF         MOV         word ptr 0x26a6[SI],0xffff 
09C3    C7 84 A8 26 FF FF         MOV         word ptr 0x26a8[SI],0xffff 
09C9    9A 00 00 00 00            CALL        clock_ 
09CE    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
09D1    89 84 AA 26               MOV         word ptr 0x26aa[SI],AX 
09D5    89 94 AC 26               MOV         word ptr 0x26ac[SI],DX 
09D9    8B 84 AA 26               MOV         AX,word ptr 0x26aa[SI] 
09DD    89 84 AE 26               MOV         word ptr 0x26ae[SI],AX 
09E1    89 94 B0 26               MOV         word ptr 0x26b0[SI],DX 
09E5    8B 94 AA 26               MOV         DX,word ptr 0x26aa[SI] 
09E9    8B 84 AC 26               MOV         AX,word ptr 0x26ac[SI] 
09ED    89 94 B2 26               MOV         word ptr 0x26b2[SI],DX 
09F1    89 84 B4 26               MOV         word ptr 0x26b4[SI],AX 
09F5                          L$62:
09F5    36 FF 36 06 00            PUSH        word ptr SS:AppConfig far App::config+0x6 
09FA    36 FF 36 04 00            PUSH        word ptr SS:AppConfig far App::config+0x4 
09FF    B1 03                     MOV         CL,0x03 
0A01    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
0A05    D2 E8                     SHR         AL,CL 
0A07    24 01                     AND         AL,0x01 
0A09    30 E4                     XOR         AH,AH 
0A0B    50                        PUSH        AX 
0A0C    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
0A10    D0 E8                     SHR         AL,0x01 
0A12    D0 E8                     SHR         AL,0x01 
0A14    24 01                     AND         AL,0x01 
0A16    50                        PUSH        AX 
0A17    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
0A1B    D0 E8                     SHR         AL,0x01 
0A1D    24 01                     AND         AL,0x01 
0A1F    50                        PUSH        AX 
0A20    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
0A24    24 01                     AND         AL,0x01 
0A26    50                        PUSH        AX 
0A27    36 A0 00 00               MOV         AL,byte ptr SS:AppConfig far App::config 
0A2B    D2 E8                     SHR         AL,CL 
0A2D    24 01                     AND         AL,0x01 
0A2F    50                        PUSH        AX 
0A30    B1 05                     MOV         CL,0x05 
0A32    36 A0 00 00               MOV         AL,byte ptr SS:AppConfig far App::config 
0A36    D2 E8                     SHR         AL,CL 
0A38    24 01                     AND         AL,0x01 
0A3A    50                        PUSH        AX 
0A3B    B1 04                     MOV         CL,0x04 
0A3D    36 A0 00 00               MOV         AL,byte ptr SS:AppConfig far App::config 
0A41    D2 E8                     SHR         AL,CL 
0A43    24 01                     AND         AL,0x01 
0A45    50                        PUSH        AX 
0A46    36 A0 00 00               MOV         AL,byte ptr SS:AppConfig far App::config 
0A4A    24 01                     AND         AL,0x01 
0A4C    50                        PUSH        AX 
0A4D    B8 00 00                  MOV         AX,App_DATA2 
0A50    50                        PUSH        AX 
0A51    B8 3B 02                  MOV         AX,offset L$505 
0A54    50                        PUSH        AX 
0A55    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0A5A    83 C4 18                  ADD         SP,0x0018 
0A5D    36 8B 16 02 00            MOV         DX,word ptr SS:AppConfig far App::config+0x2 
0A62    89 D0                     MOV         AX,DX 
0A64    81 FA 00 04               CMP         DX,0x0400 
0A68    73 59                     JAE         L$65 
0A6A    B8 00 04                  MOV         AX,0x0400 
0A6D    E9 86 03                  JMP         L$94 
0A70                          L$63:
0A70    8E 5E 72                  MOV         DS,word ptr 0x72[BP] 
0A73    C5 1D                     LDS         BX,dword ptr [DI] 
0A75    8A 07                     MOV         AL,byte ptr [BX] 
0A77    3C 2D                     CMP         AL,0x2d 
0A79    74 18                     JE          L$64 
0A7B    3C 2F                     CMP         AL,0x2f 
0A7D    74 14                     JE          L$64 
0A7F    83 7E 70 00               CMP         word ptr 0x70[BP],0x0000 
0A83    75 5C                     JNE         L$67 
0A85    83 7E 6E 00               CMP         word ptr 0x6e[BP],0x0000 
0A89    75 56                     JNE         L$67 
0A8B    89 5E 6E                  MOV         word ptr 0x6e[BP],BX 
0A8E    8C 5E 70                  MOV         word ptr 0x70[BP],DS 
0A91    EB 4E                     JMP         L$67 
0A93                          L$64:
0A93    8B 46 74                  MOV         AX,word ptr 0x74[BP] 
0A96    D1 E0                     SHL         AX,0x01 
0A98    D1 E0                     SHL         AX,0x01 
0A9A    8B 96 8A 00               MOV         DX,word ptr 0x8a[BP] 
0A9E    89 56 76                  MOV         word ptr 0x76[BP],DX 
0AA1    8B BE 88 00               MOV         DI,word ptr 0x88[BP] 
0AA5    01 C7                     ADD         DI,AX 
0AA7    8E DA                     MOV         DS,DX 
0AA9    8B 05                     MOV         AX,word ptr [DI] 
0AAB    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0AAE    BB 23 01                  MOV         BX,offset L$481 
0AB1    B9 00 00                  MOV         CX,App_DATA2 
0AB4    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0AB7    84 C0                     TEST        AL,AL 
0AB9    74 0B                     JE          L$66 
0ABB    36 80 26 00 00 FE         AND         byte ptr SS:AppConfig far App::config,0xfe 
0AC1    EB 1E                     JMP         L$67 
0AC3                          L$65:
0AC3    E9 27 03                  JMP         L$93 
0AC6                          L$66:
0AC6    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0AC9    8B 05                     MOV         AX,word ptr [DI] 
0ACB    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0ACE    BB 2C 01                  MOV         BX,offset L$482 
0AD1    B9 00 00                  MOV         CX,App_DATA2 
0AD4    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0AD7    84 C0                     TEST        AL,AL 
0AD9    74 09                     JE          L$68 
0ADB    36 80 0E 00 00 02         OR          byte ptr SS:AppConfig far App::config,0x02 
0AE1                          L$67:
0AE1    E9 A1 02                  JMP         L$89 
0AE4                          L$68:
0AE4    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0AE7    8B 05                     MOV         AX,word ptr [DI] 
0AE9    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0AEC    BB 35 01                  MOV         BX,offset L$483 
0AEF    B9 00 00                  MOV         CX,App_DATA2 
0AF2    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0AF5    84 C0                     TEST        AL,AL 
0AF7    74 08                     JE          L$69 
0AF9    36 80 0E 00 00 04         OR          byte ptr SS:AppConfig far App::config,0x04 
0AFF    EB E0                     JMP         L$67 
0B01                          L$69:
0B01    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0B04    8B 05                     MOV         AX,word ptr [DI] 
0B06    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0B09    BB 3C 01                  MOV         BX,offset L$484 
0B0C    B9 00 00                  MOV         CX,App_DATA2 
0B0F    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0B12    84 C0                     TEST        AL,AL 
0B14    74 08                     JE          L$70 
0B16    36 80 0E 00 00 08         OR          byte ptr SS:AppConfig far App::config,0x08 
0B1C    EB C3                     JMP         L$67 
0B1E                          L$70:
0B1E    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0B21    8B 05                     MOV         AX,word ptr [DI] 
0B23    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0B26    BB 44 01                  MOV         BX,offset L$485 
0B29    B9 00 00                  MOV         CX,App_DATA2 
0B2C    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0B2F    84 C0                     TEST        AL,AL 
0B31    74 08                     JE          L$71 
0B33    36 80 26 00 00 EF         AND         byte ptr SS:AppConfig far App::config,0xef 
0B39    EB A6                     JMP         L$67 
0B3B                          L$71:
0B3B    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0B3E    8B 05                     MOV         AX,word ptr [DI] 
0B40    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0B43    BB 4A 01                  MOV         BX,offset L$486 
0B46    B9 00 00                  MOV         CX,App_DATA2 
0B49    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0B4C    84 C0                     TEST        AL,AL 
0B4E    74 08                     JE          L$72 
0B50    36 80 26 00 00 DF         AND         byte ptr SS:AppConfig far App::config,0xdf 
0B56    EB 89                     JMP         L$67 
0B58                          L$72:
0B58    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0B5B    8B 05                     MOV         AX,word ptr [DI] 
0B5D    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0B60    BB 50 01                  MOV         BX,offset L$487 
0B63    B9 00 00                  MOV         CX,App_DATA2 
0B66    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0B69    84 C0                     TEST        AL,AL 
0B6B    75 3F                     JNE         L$73 
0B6D    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0B70    8B 05                     MOV         AX,word ptr [DI] 
0B72    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0B75    BB 56 01                  MOV         BX,offset L$488 
0B78    B9 00 00                  MOV         CX,App_DATA2 
0B7B    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0B7E    84 C0                     TEST        AL,AL 
0B80    75 2A                     JNE         L$73 
0B82    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0B85    8B 05                     MOV         AX,word ptr [DI] 
0B87    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0B8A    BB 5F 01                  MOV         BX,offset L$489 
0B8D    B9 00 00                  MOV         CX,App_DATA2 
0B90    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0B93    84 C0                     TEST        AL,AL 
0B95    75 15                     JNE         L$73 
0B97    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0B9A    8B 05                     MOV         AX,word ptr [DI] 
0B9C    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0B9F    BB 66 01                  MOV         BX,offset L$490 
0BA2    B9 00 00                  MOV         CX,App_DATA2 
0BA5    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0BA8    84 C0                     TEST        AL,AL 
0BAA    74 09                     JE          L$74 
0BAC                          L$73:
0BAC    36 80 0E 00 00 40         OR          byte ptr SS:AppConfig far App::config,0x40 
0BB2    E9 D0 01                  JMP         L$89 
0BB5                          L$74:
0BB5    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0BB8    8B 05                     MOV         AX,word ptr [DI] 
0BBA    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0BBD    BB 6E 01                  MOV         BX,offset L$491 
0BC0    B9 00 00                  MOV         CX,App_DATA2 
0BC3    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0BC6    84 C0                     TEST        AL,AL 
0BC8    75 15                     JNE         L$75 
0BCA    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0BCD    8B 05                     MOV         AX,word ptr [DI] 
0BCF    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0BD2    BB 77 01                  MOV         BX,offset L$492 
0BD5    B9 00 00                  MOV         CX,App_DATA2 
0BD8    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0BDB    84 C0                     TEST        AL,AL 
0BDD    74 09                     JE          L$76 
0BDF                          L$75:
0BDF    36 80 0E 00 00 80         OR          byte ptr SS:AppConfig far App::config,0x80 
0BE5    E9 9D 01                  JMP         L$89 
0BE8                          L$76:
0BE8    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0BEB    8B 05                     MOV         AX,word ptr [DI] 
0BED    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0BF0    BB 85 01                  MOV         BX,offset L$493 
0BF3    B9 00 00                  MOV         CX,App_DATA2 
0BF6    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0BF9    84 C0                     TEST        AL,AL 
0BFB    74 09                     JE          L$77 
0BFD    36 80 0E 01 00 01         OR          byte ptr SS:AppConfig far App::config+0x1,0x01 
0C03    E9 7F 01                  JMP         L$89 
0C06                          L$77:
0C06    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0C09    8B 05                     MOV         AX,word ptr [DI] 
0C0B    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0C0E    BB 8F 01                  MOV         BX,offset L$494 
0C11    B9 00 00                  MOV         CX,App_DATA2 
0C14    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0C17    84 C0                     TEST        AL,AL 
0C19    74 09                     JE          L$78 
0C1B    36 80 0E 01 00 02         OR          byte ptr SS:AppConfig far App::config+0x1,0x02 
0C21    E9 61 01                  JMP         L$89 
0C24                          L$78:
0C24    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0C27    8B 05                     MOV         AX,word ptr [DI] 
0C29    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0C2C    BB 99 01                  MOV         BX,offset L$495 
0C2F    B9 00 00                  MOV         CX,App_DATA2 
0C32    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0C35    84 C0                     TEST        AL,AL 
0C37    75 15                     JNE         L$79 
0C39    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0C3C    8B 05                     MOV         AX,word ptr [DI] 
0C3E    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0C41    BB A2 01                  MOV         BX,offset L$496 
0C44    B9 00 00                  MOV         CX,App_DATA2 
0C47    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0C4A    84 C0                     TEST        AL,AL 
0C4C    74 09                     JE          L$80 
0C4E                          L$79:
0C4E    36 80 0E 01 00 08         OR          byte ptr SS:AppConfig far App::config+0x1,0x08 
0C54    E9 2E 01                  JMP         L$89 
0C57                          L$80:
0C57    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0C5A    8B 05                     MOV         AX,word ptr [DI] 
0C5C    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0C5F    BB AA 01                  MOV         BX,offset L$497 
0C62    B9 00 00                  MOV         CX,App_DATA2 
0C65    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0C68    84 C0                     TEST        AL,AL 
0C6A    75 15                     JNE         L$81 
0C6C    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0C6F    8B 05                     MOV         AX,word ptr [DI] 
0C71    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0C74    BB B3 01                  MOV         BX,offset L$498 
0C77    B9 00 00                  MOV         CX,App_DATA2 
0C7A    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0C7D    84 C0                     TEST        AL,AL 
0C7F    74 09                     JE          L$82 
0C81                          L$81:
0C81    36 80 26 01 00 F7         AND         byte ptr SS:AppConfig far App::config+0x1,0xf7 
0C87    E9 FB 00                  JMP         L$89 
0C8A                          L$82:
0C8A    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0C8D    8B 05                     MOV         AX,word ptr [DI] 
0C8F    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0C92    BB BB 01                  MOV         BX,offset L$499 
0C95    B9 00 00                  MOV         CX,App_DATA2 
0C98    9A 00 00 00 00            CALL        strstr_ 
0C9D    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0CA0    8B 0D                     MOV         CX,word ptr [DI] 
0CA2    8B 5D 02                  MOV         BX,word ptr 0x2[DI] 
0CA5    39 DA                     CMP         DX,BX 
0CA7    75 04                     JNE         L$83 
0CA9    39 C8                     CMP         AX,CX 
0CAB    74 1F                     JE          L$84 
0CAD                          L$83:
0CAD    89 C8                     MOV         AX,CX 
0CAF    89 DA                     MOV         DX,BX 
0CB1    BB C6 01                  MOV         BX,offset L$500 
0CB4    B9 00 00                  MOV         CX,App_DATA2 
0CB7    9A 00 00 00 00            CALL        strstr_ 
0CBC    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0CBF    8B 0D                     MOV         CX,word ptr [DI] 
0CC1    8B 5D 02                  MOV         BX,word ptr 0x2[DI] 
0CC4    39 DA                     CMP         DX,BX 
0CC6    75 2A                     JNE         L$85 
0CC8    39 C8                     CMP         AX,CX 
0CCA    75 26                     JNE         L$85 
0CCC                          L$84:
0CCC    8B 5E 74                  MOV         BX,word ptr 0x74[BP] 
0CCF    D1 E3                     SHL         BX,0x01 
0CD1    D1 E3                     SHL         BX,0x01 
0CD3    8E 9E 8A 00               MOV         DS,word ptr 0x8a[BP] 
0CD7    03 9E 88 00               ADD         BX,word ptr 0x88[BP] 
0CDB    8B 07                     MOV         AX,word ptr [BX] 
0CDD    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
0CE0    05 0A 00                  ADD         AX,0x000a 
0CE3    E8 00 00                  CALL        long unsigned far ParseByteSize( char const far * ) 
0CE6    36 A3 04 00               MOV         word ptr SS:AppConfig far App::config+0x4,AX 
0CEA    36 89 16 06 00            MOV         word ptr SS:AppConfig far App::config+0x6,DX 
0CEF    E9 93 00                  JMP         L$89 
0CF2                          L$85:
0CF2    89 C8                     MOV         AX,CX 
0CF4    89 DA                     MOV         DX,BX 
0CF6    BB D1 01                  MOV         BX,offset L$501 
0CF9    B9 00 00                  MOV         CX,App_DATA2 
0CFC    9A 00 00 00 00            CALL        strstr_ 
0D01    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0D04    8B 1D                     MOV         BX,word ptr [DI] 
0D06    8B 4D 02                  MOV         CX,word ptr 0x2[DI] 
0D09    39 CA                     CMP         DX,CX 
0D0B    75 04                     JNE         L$86 
0D0D    39 D8                     CMP         AX,BX 
0D0F    74 1F                     JE          L$87 
0D11                          L$86:
0D11    89 D8                     MOV         AX,BX 
0D13    89 CA                     MOV         DX,CX 
0D15    BB DC 01                  MOV         BX,offset L$502 
0D18    B9 00 00                  MOV         CX,App_DATA2 
0D1B    9A 00 00 00 00            CALL        strstr_ 
0D20    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0D23    8B 0D                     MOV         CX,word ptr [DI] 
0D25    8B 5D 02                  MOV         BX,word ptr 0x2[DI] 
0D28    39 DA                     CMP         DX,BX 
0D2A    75 28                     JNE         L$88 
0D2C    39 C8                     CMP         AX,CX 
0D2E    75 24                     JNE         L$88 
0D30                          L$87:
0D30    8B 5E 74                  MOV         BX,word ptr 0x74[BP] 
0D33    D1 E3                     SHL         BX,0x01 
0D35    D1 E3                     SHL         BX,0x01 
0D37    8E 9E 8A 00               MOV         DS,word ptr 0x8a[BP] 
0D3B    03 9E 88 00               ADD         BX,word ptr 0x88[BP] 
0D3F    8B 07                     MOV         AX,word ptr [BX] 
0D41    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
0D44    05 0A 00                  ADD         AX,0x000a 
0D47    E8 00 00                  CALL        long unsigned far ParseByteSize( char const far * ) 
0D4A    85 C0                     TEST        AX,AX 
0D4C    74 37                     JE          L$89 
0D4E    36 A3 02 00               MOV         word ptr SS:AppConfig far App::config+0x2,AX 
0D52    EB 31                     JMP         L$89 
0D54                          L$88:
0D54    89 C8                     MOV         AX,CX 
0D56    89 DA                     MOV         DX,BX 
0D58    BB E7 01                  MOV         BX,offset L$503 
0D5B    B9 00 00                  MOV         CX,App_DATA2 
0D5E    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0D61    84 C0                     TEST        AL,AL 
0D63    74 20                     JE          L$89 
0D65    8B 5E 74                  MOV         BX,word ptr 0x74[BP] 
0D68    43                        INC         BX 
0D69    3B 5E 52                  CMP         BX,word ptr 0x52[BP] 
0D6C    7D 17                     JGE         L$89 
0D6E    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0D71    8B 45 04                  MOV         AX,word ptr 0x4[DI] 
0D74    8B 55 06                  MOV         DX,word ptr 0x6[DI] 
0D77    E8 00 00                  CALL        long unsigned far ParseByteSize( char const far * ) 
0D7A    85 C0                     TEST        AX,AX 
0D7C    74 07                     JE          L$89 
0D7E    36 A3 02 00               MOV         word ptr SS:AppConfig far App::config+0x2,AX 
0D82    89 5E 74                  MOV         word ptr 0x74[BP],BX 
0D85                          L$89:
0D85    FF 46 74                  INC         word ptr 0x74[BP] 
0D88                          L$90:
0D88    8B 46 74                  MOV         AX,word ptr 0x74[BP] 
0D8B    3B 46 52                  CMP         AX,word ptr 0x52[BP] 
0D8E    7C 03                     JL          L$91 
0D90    E9 A2 FB                  JMP         L$59 
0D93                          L$91:
0D93    D1 E0                     SHL         AX,0x01 
0D95    D1 E0                     SHL         AX,0x01 
0D97    8B 96 8A 00               MOV         DX,word ptr 0x8a[BP] 
0D9B    89 56 72                  MOV         word ptr 0x72[BP],DX 
0D9E    8B BE 88 00               MOV         DI,word ptr 0x88[BP] 
0DA2    01 C7                     ADD         DI,AX 
0DA4    8E DA                     MOV         DS,DX 
0DA6    8B 05                     MOV         AX,word ptr [DI] 
0DA8    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0DAB    BB 04 01                  MOV         BX,offset L$478 
0DAE    B9 00 00                  MOV         CX,App_DATA2 
0DB1    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0DB4    84 C0                     TEST        AL,AL 
0DB6    75 2D                     JNE         L$92 
0DB8    8E 5E 72                  MOV         DS,word ptr 0x72[BP] 
0DBB    8B 05                     MOV         AX,word ptr [DI] 
0DBD    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0DC0    BB 0D 01                  MOV         BX,offset L$479 
0DC3    B9 00 00                  MOV         CX,App_DATA2 
0DC6    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0DC9    84 C0                     TEST        AL,AL 
0DCB    75 18                     JNE         L$92 
0DCD    8E 5E 72                  MOV         DS,word ptr 0x72[BP] 
0DD0    8B 05                     MOV         AX,word ptr [DI] 
0DD2    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0DD5    BB 15 01                  MOV         BX,offset L$480 
0DD8    B9 00 00                  MOV         CX,App_DATA2 
0DDB    E8 00 00                  CALL        bool far IsCommandLineArg( char const far *, char const far * ) 
0DDE    84 C0                     TEST        AL,AL 
0DE0    75 03                     JNE         L$92 
0DE2    E9 8B FC                  JMP         L$63 
0DE5                          L$92:
0DE5    36 80 0E 01 00 04         OR          byte ptr SS:AppConfig far App::config+0x1,0x04 
0DEB    EB 98                     JMP         L$89 
0DED                          L$93:
0DED    81 FA 00 40               CMP         DX,0x4000 
0DF1    76 03                     JBE         L$94 
0DF3    B8 00 40                  MOV         AX,0x4000 
0DF6                          L$94:
0DF6    36 A3 0E 00               MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0xe,AX 
0DFA    50                        PUSH        AX 
0DFB    B8 00 00                  MOV         AX,App_DATA2 
0DFE    50                        PUSH        AX 
0DFF    B8 B1 02                  MOV         AX,offset L$506 
0E02    50                        PUSH        AX 
0E03    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0E08    83 C4 06                  ADD         SP,0x0006 
0E0B    B8 00 00                  MOV         AX,App_DATA2 
0E0E    50                        PUSH        AX 
0E0F    B8 CA 02                  MOV         AX,offset L$507 
0E12    50                        PUSH        AX 
0E13    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0E18    83 C4 04                  ADD         SP,0x0004 
0E1B    B8 00 00                  MOV         AX,offset MemBlockAllocator far MemoryManager::pageBlockAllocator 
0E1E    8C D2                     MOV         DX,SS 
0E20    9A 00 00 00 00            CALL        void far MemBlockAllocator::Init() 
0E25    B8 00 00                  MOV         AX,App_DATA2 
0E28    50                        PUSH        AX 
0E29    B8 E3 02                  MOV         AX,offset L$508 
0E2C    50                        PUSH        AX 
0E2D    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0E32    83 C4 04                  ADD         SP,0x0004 
0E35    36 A0 00 00               MOV         AL,byte ptr SS:AppConfig far App::config 
0E39    24 01                     AND         AL,0x01 
0E3B    74 25                     JE          L$95 
0E3D    B8 00 00                  MOV         AX,App_DATA2 
0E40    50                        PUSH        AX 
0E41    B8 FB 02                  MOV         AX,offset L$509 
0E44    50                        PUSH        AX 
0E45    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0E4A    83 C4 04                  ADD         SP,0x0004 
0E4D    9A 00 00 00 00            CALL        void far ImageDecoder::Allocate() 
0E52    B8 00 00                  MOV         AX,App_DATA2 
0E55    50                        PUSH        AX 
0E56    B8 1D 03                  MOV         AX,offset L$510 
0E59    50                        PUSH        AX 
0E5A    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0E5F    83 C4 04                  ADD         SP,0x0004 
0E62                          L$95:
0E62    B8 00 00                  MOV         AX,App_DATA2 
0E65    50                        PUSH        AX 
0E66    B8 3E 03                  MOV         AX,offset L$511 
0E69    50                        PUSH        AX 
0E6A    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0E6F    83 C4 04                  ADD         SP,0x0004 
0E72    9A 00 00 00 00            CALL        StylePool far & far StylePool::Get() 
0E77    9A 00 00 00 00            CALL        void far StylePool::Init() 
0E7C    B8 00 00                  MOV         AX,App_DATA2 
0E7F    50                        PUSH        AX 
0E80    B8 59 03                  MOV         AX,offset L$512 
0E83    50                        PUSH        AX 
0E84    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0E89    83 C4 04                  ADD         SP,0x0004 
0E8C    B8 00 00                  MOV         AX,App_DATA2 
0E8F    50                        PUSH        AX 
0E90    B8 73 03                  MOV         AX,offset L$513 
0E93    50                        PUSH        AX 
0E94    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0E99    83 C4 04                  ADD         SP,0x0004 
0E9C    8D BC 22 1D               LEA         DI,0x1d22[SI] 
0EA0    89 F8                     MOV         AX,DI 
0EA2    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
0EA5    9A 00 00 00 00            CALL        void far AppInterface::Init() 
0EAA    B8 00 00                  MOV         AX,App_DATA2 
0EAD    50                        PUSH        AX 
0EAE    B8 86 03                  MOV         AX,offset L$514 
0EB1    50                        PUSH        AX 
0EB2    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0EB7    83 C4 04                  ADD         SP,0x0004 
0EBA    B8 00 00                  MOV         AX,App_DATA2 
0EBD    50                        PUSH        AX 
0EBE    B8 98 03                  MOV         AX,offset L$515 
0EC1    50                        PUSH        AX 
0EC2    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0EC7    83 C4 04                  ADD         SP,0x0004 
0ECA    89 F0                     MOV         AX,SI 
0ECC    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
0ECF    9A 00 00 00 00            CALL        void far Page::Reset() 
0ED4    B8 00 00                  MOV         AX,App_DATA2 
0ED7    50                        PUSH        AX 
0ED8    B8 AE 03                  MOV         AX,offset L$516 
0EDB    50                        PUSH        AX 
0EDC    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0EE1    83 C4 04                  ADD         SP,0x0004 
0EE4    B8 00 00                  MOV         AX,App_DATA2 
0EE7    50                        PUSH        AX 
0EE8    B8 C3 03                  MOV         AX,offset L$517 
0EEB    50                        PUSH        AX 
0EEC    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0EF1    83 C4 04                  ADD         SP,0x0004 
0EF4    8D 84 E0 02               LEA         AX,0x2e0[SI] 
0EF8    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
0EFB    9A 00 00 00 00            CALL        void far PageRenderer::Init() 
0F00    B8 00 00                  MOV         AX,App_DATA2 
0F03    50                        PUSH        AX 
0F04    B8 E1 03                  MOV         AX,offset L$518 
0F07    50                        PUSH        AX 
0F08    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0F0D    83 C4 04                  ADD         SP,0x0004 
0F10    83 7E 70 00               CMP         word ptr 0x70[BP],0x0000 
0F14    75 06                     JNE         L$96 
0F16    83 7E 6E 00               CMP         word ptr 0x6e[BP],0x0000 
0F1A    74 2E                     JE          L$97 
0F1C                          L$96:
0F1C    B8 00 00                  MOV         AX,App_DATA2 
0F1F    50                        PUSH        AX 
0F20    B8 FE 03                  MOV         AX,offset L$519 
0F23    50                        PUSH        AX 
0F24    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0F29    83 C4 04                  ADD         SP,0x0004 
0F2C    31 C0                     XOR         AX,AX 
0F2E    50                        PUSH        AX 
0F2F    50                        PUSH        AX 
0F30    FF 76 70                  PUSH        word ptr 0x70[BP] 
0F33    FF 76 6E                  PUSH        word ptr 0x6e[BP] 
0F36    31 DB                     XOR         BX,BX 
0F38    89 F0                     MOV         AX,SI 
0F3A    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
0F3D    0E                        PUSH        CS 
0F3E    E8 00 00                  CALL        void far App::OpenURL( HTTPRequest::RequestType, char const far *, HTTPOptions far * ) 
0F41    B8 00 00                  MOV         AX,App_DATA2 
0F44    50                        PUSH        AX 
0F45    B8 1A 04                  MOV         AX,offset L$520 
0F48    EB 2B                     JMP         L$98 
0F4A                          L$97:
0F4A    B8 00 00                  MOV         AX,App_DATA2 
0F4D    50                        PUSH        AX 
0F4E    B8 35 04                  MOV         AX,offset L$521 
0F51    50                        PUSH        AX 
0F52    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0F57    83 C4 04                  ADD         SP,0x0004 
0F5A    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
0F5D    8B 9C 22 1D               MOV         BX,word ptr 0x1d22[SI] 
0F61    8B 8C 24 1D               MOV         CX,word ptr 0x1d24[SI] 
0F65    89 F8                     MOV         AX,DI 
0F67    8C DA                     MOV         DX,DS 
0F69    9A 00 00 00 00            CALL        bool far AppInterface::FocusNode( Node far * ) 
0F6E    B8 00 00                  MOV         AX,App_DATA2 
0F71    50                        PUSH        AX 
0F72    B8 56 04                  MOV         AX,offset L$522 
0F75                          L$98:
0F75    50                        PUSH        AX 
0F76    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0F7B    83 C4 04                  ADD         SP,0x0004 
0F7E    C6 46 7A 01               MOV         byte ptr 0x7a[BP],0x01 
0F82    B8 00 00                  MOV         AX,App_DATA2 
0F85    50                        PUSH        AX 
0F86    B8 76 04                  MOV         AX,offset L$523 
0F89    50                        PUSH        AX 
0F8A    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0F8F    83 C4 04                  ADD         SP,0x0004 
0F92                          L$99:
0F92    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
0F95    80 BC 18 24 00            CMP         byte ptr 0x2418[SI],0x00 
0F9A    75 03                     JNE         L$100 
0F9C    E9 68 0C                  JMP         L$213 
0F9F                          L$100:
0F9F    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
0FA3    74 10                     JE          L$101 
0FA5    B8 00 00                  MOV         AX,App_DATA2 
0FA8    50                        PUSH        AX 
0FA9    B8 8F 04                  MOV         AX,offset L$524 
0FAC    50                        PUSH        AX 
0FAD    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0FB2    83 C4 04                  ADD         SP,0x0004 
0FB5                          L$101:
0FB5    9A 00 00 00 00            CALL        void far Platform::Update() 
0FBA    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
0FBE    74 20                     JE          L$102 
0FC0    B8 00 00                  MOV         AX,App_DATA2 
0FC3    50                        PUSH        AX 
0FC4    B8 B5 04                  MOV         AX,offset L$525 
0FC7    50                        PUSH        AX 
0FC8    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0FCD    83 C4 04                  ADD         SP,0x0004 
0FD0    B8 00 00                  MOV         AX,App_DATA2 
0FD3    50                        PUSH        AX 
0FD4    B8 DA 04                  MOV         AX,offset L$526 
0FD7    50                        PUSH        AX 
0FD8    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0FDD    83 C4 04                  ADD         SP,0x0004 
0FE0                          L$102:
0FE0    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
0FE5    C4 3F                     LES         DI,dword ptr [BX] 
0FE7    89 D8                     MOV         AX,BX 
0FE9    8C DA                     MOV         DX,DS 
0FEB    26 FF 5D 28               CALL        dword ptr ES:0x28[DI] 
0FEF    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
0FF3    74 10                     JE          L$103 
0FF5    B8 00 00                  MOV         AX,App_DATA2 
0FF8    50                        PUSH        AX 
0FF9    B8 FE 04                  MOV         AX,offset L$527 
0FFC    50                        PUSH        AX 
0FFD    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
1002    83 C4 04                  ADD         SP,0x0004 
1005                          L$103:
1005    31 C0                     XOR         AX,AX 
1007    50                        PUSH        AX 
1008    8D BC E0 1F               LEA         DI,0x1fe0[SI] 
100C    FF 76 78                  PUSH        word ptr 0x78[BP] 
100F    57                        PUSH        DI 
1010    BB 21 05                  MOV         BX,offset L$528 
1013    B9 00 00                  MOV         CX,App_DATA2 
1016    89 F0                     MOV         AX,SI 
1018    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
101B    0E                        PUSH        CS 
101C    E8 00 00                  CALL        void far App::LogLoadTaskNetStats( char const far *, LoadTask far &, bool ) 
101F    31 C0                     XOR         AX,AX 
1021    50                        PUSH        AX 
1022    8D 84 F8 21               LEA         AX,0x21f8[SI] 
1026    FF 76 78                  PUSH        word ptr 0x78[BP] 
1029    50                        PUSH        AX 
102A    BB 26 05                  MOV         BX,offset L$529 
102D    B9 00 00                  MOV         CX,App_DATA2 
1030    89 F0                     MOV         AX,SI 
1032    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
1035    0E                        PUSH        CS 
1036    E8 00 00                  CALL        void far App::LogLoadTaskNetStats( char const far *, LoadTask far &, bool ) 
1039    89 F8                     MOV         AX,DI 
103B    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
103E    0E                        PUSH        CS 
103F    E8 00 00                  CALL        bool far LoadTask::HasContent() 
1042    84 C0                     TEST        AL,AL 
1044    74 02                     JE          L$104 
1046    B0 01                     MOV         AL,0x01 
1048                          L$104:
1048    88 C2                     MOV         DL,AL 
104A    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
104E    74 4C                     JE          L$110 
1050    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
1053    8B 84 EA 21               MOV         AX,word ptr 0x21ea[SI] 
1057    8B 9C EC 21               MOV         BX,word ptr 0x21ec[SI] 
105B    85 DB                     TEST        BX,BX 
105D    75 04                     JNE         L$105 
105F    85 C0                     TEST        AX,AX 
1061    74 05                     JE          L$106 
1063                          L$105:
1063    B8 01 00                  MOV         AX,0x0001 
1066    EB 02                     JMP         L$107 
1068                          L$106:
1068    31 C0                     XOR         AX,AX 
106A                          L$107:
106A    50                        PUSH        AX 
106B    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
106E    8D 9C F0 12               LEA         BX,0x12f0[SI] 
1072    80 7F 04 05               CMP         byte ptr 0x4[BX],0x05 
1076    75 04                     JNE         L$108 
1078    B0 01                     MOV         AL,0x01 
107A    EB 02                     JMP         L$109 
107C                          L$108:
107C    30 C0                     XOR         AL,AL 
107E                          L$109:
107E    30 E4                     XOR         AH,AH 
1080    50                        PUSH        AX 
1081    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
1084    8A 84 10 24               MOV         AL,byte ptr 0x2410[SI] 
1088    50                        PUSH        AX 
1089    88 D0                     MOV         AL,DL 
108B    50                        PUSH        AX 
108C    B8 00 00                  MOV         AX,App_DATA2 
108F    50                        PUSH        AX 
1090    B8 2E 05                  MOV         AX,offset L$530 
1093    50                        PUSH        AX 
1094    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
1099    83 C4 0C                  ADD         SP,0x000c 
109C                          L$110:
109C    84 D2                     TEST        DL,DL 
109E    74 62                     JE          L$114 
10A0    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
10A4    74 10                     JE          L$111 
10A6    B8 00 00                  MOV         AX,App_DATA2 
10A9    50                        PUSH        AX 
10AA    B8 80 05                  MOV         AX,offset L$531 
10AD    50                        PUSH        AX 
10AE    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
10B3    83 C4 04                  ADD         SP,0x0004 
10B6                          L$111:
10B6    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
10B9    80 BC 10 24 00            CMP         byte ptr 0x2410[SI],0x00 
10BE    74 45                     JE          L$115 
10C0    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
10C4    74 10                     JE          L$112 
10C6    B8 00 00                  MOV         AX,App_DATA2 
10C9    50                        PUSH        AX 
10CA    B8 A8 05                  MOV         AX,offset L$532 
10CD    50                        PUSH        AX 
10CE    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
10D3    83 C4 04                  ADD         SP,0x0004 
10D6                          L$112:
10D6    8D BC 22 1D               LEA         DI,0x1d22[SI] 
10DA    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
10DD    8B 94 EA 21               MOV         DX,word ptr 0x21ea[SI] 
10E1    8B 84 EC 21               MOV         AX,word ptr 0x21ec[SI] 
10E5    85 C0                     TEST        AX,AX 
10E7    75 04                     JNE         L$113 
10E9    85 D2                     TEST        DX,DX 
10EB    74 1B                     JE          L$116 
10ED                          L$113:
10ED    31 C0                     XOR         AX,AX 
10EF    50                        PUSH        AX 
10F0    BB D2 05                  MOV         BX,offset L$533 
10F3    B9 00 00                  MOV         CX,App_DATA2 
10F6    89 F8                     MOV         AX,DI 
10F8    8C DA                     MOV         DX,DS 
10FA    9A 00 00 00 00            CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
10FF    E9 E9 00                  JMP         L$122 
1102                          L$114:
1102    E9 6E 04                  JMP         L$156 
1105                          L$115:
1105    E9 01 01                  JMP         L$123 
1108                          L$116:
1108    80 BC 11 24 00            CMP         byte ptr 0x2411[SI],0x00 
110D    74 3B                     JE          L$120 
110F    80 BC E0 21 01            CMP         byte ptr 0x21e0[SI],0x01 
1114    75 1A                     JNE         L$118 
1116    8B 94 E2 21               MOV         DX,word ptr 0x21e2[SI] 
111A    8B 84 E4 21               MOV         AX,word ptr 0x21e4[SI] 
111E    85 C0                     TEST        AX,AX 
1120    75 04                     JNE         L$117 
1122    85 D2                     TEST        DX,DX 
1124    74 0A                     JE          L$118 
1126                          L$117:
1126    89 F0                     MOV         AX,SI 
1128    8C DA                     MOV         DX,DS 
112A    0E                        PUSH        CS 
112B    E8 00 00                  CALL        void far App::ShowRequestedDownloadDialogPage() 
112E    EB 0F                     JMP         L$119 
1130                          L$118:
1130    BB E9 05                  MOV         BX,offset L$534 
1133    B9 00 00                  MOV         CX,App_DATA2 
1136    89 F0                     MOV         AX,SI 
1138    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
113B    0E                        PUSH        CS 
113C    E8 00 00                  CALL        void far App::ShowErrorPage( char const far * ) 
113F                          L$119:
113F    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
1142    C6 84 11 24 00            MOV         byte ptr 0x2411[SI],0x00 
1147    E9 A1 00                  JMP         L$122 
114A                          L$120:
114A    89 F0                     MOV         AX,SI 
114C    8C DA                     MOV         DX,DS 
114E    0E                        PUSH        CS 
114F    E8 00 00                  CALL        void far App::ResetPage() 
1152    8D 84 E0 1F               LEA         AX,0x1fe0[SI] 
1156    89 46 50                  MOV         word ptr 0x50[BP],AX 
1159    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
115C    0E                        PUSH        CS 
115D    E8 00 00                  CALL        char const far * far LoadTask::GetURL() 
1160    8D 5C 42                  LEA         BX,0x42[SI] 
1163    89 5E 4C                  MOV         word ptr 0x4c[BP],BX 
1166    89 C3                     MOV         BX,AX 
1168    89 D1                     MOV         CX,DX 
116A    8B 46 4C                  MOV         AX,word ptr 0x4c[BP] 
116D    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
1170    9A 00 00 00 00            CALL        strcpy_ 
1175    8B 5E 4C                  MOV         BX,word ptr 0x4c[BP] 
1178    8B 4E 78                  MOV         CX,word ptr 0x78[BP] 
117B    89 F8                     MOV         AX,DI 
117D    89 CA                     MOV         DX,CX 
117F    9A 00 00 00 00            CALL        void far AppInterface::UpdateAddressBar( URL const far & ) 
1184    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
1187    8B 94 5A 02               MOV         DX,word ptr 0x25a[SI] 
118B    8B 84 5C 02               MOV         AX,word ptr 0x25c[SI] 
118F    89 94 14 24               MOV         word ptr 0x2414[SI],DX 
1193    89 84 16 24               MOV         word ptr 0x2416[SI],AX 
1197    31 C0                     XOR         AX,AX 
1199    50                        PUSH        AX 
119A    BB 14 06                  MOV         BX,offset L$535 
119D    B9 00 00                  MOV         CX,App_DATA2 
11A0    89 F8                     MOV         AX,DI 
11A2    8C DA                     MOV         DX,DS 
11A4    9A 00 00 00 00            CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
11A9    8B 46 50                  MOV         AX,word ptr 0x50[BP] 
11AC    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
11AF    0E                        PUSH        CS 
11B0    E8 00 00                  CALL        char const far * far LoadTask::GetContentType() 
11B3    8D BC F0 12               LEA         DI,0x12f0[SI] 
11B7    89 C3                     MOV         BX,AX 
11B9    89 D1                     MOV         CX,DX 
11BB    89 F8                     MOV         AX,DI 
11BD    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
11C0    9A 00 00 00 00            CALL        bool far HTMLParser::SetContentType( char const far * ) 
11C5    84 C0                     TEST        AL,AL 
11C7    75 22                     JNE         L$122 
11C9    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
11CC    80 BC E0 21 01            CMP         byte ptr 0x21e0[SI],0x01 
11D1    75 0A                     JNE         L$121 
11D3    89 F0                     MOV         AX,SI 
11D5    8C DA                     MOV         DX,DS 
11D7    0E                        PUSH        CS 
11D8    E8 00 00                  CALL        void far App::ShowDownloadDialogPage() 
11DB    EB 0E                     JMP         L$122 
11DD                          L$121:
11DD    BB 2C 06                  MOV         BX,offset L$536 
11E0    B9 00 00                  MOV         CX,App_DATA2 
11E3    89 F0                     MOV         AX,SI 
11E5    8C DA                     MOV         DX,DS 
11E7    0E                        PUSH        CS 
11E8    E8 00 00                  CALL        void far App::ShowErrorPage( char const far * ) 
11EB                          L$122:
11EB    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
11EE    C6 84 10 24 00            MOV         byte ptr 0x2410[SI],0x00 
11F3    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
11F7    74 10                     JE          L$123 
11F9    B8 00 00                  MOV         AX,App_DATA2 
11FC    50                        PUSH        AX 
11FD    B8 44 06                  MOV         AX,offset L$537 
1200    50                        PUSH        AX 
1201    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
1206    83 C4 04                  ADD         SP,0x0004 
1209                          L$123:
1209    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
120D    74 10                     JE          L$124 
120F    B8 00 00                  MOV         AX,App_DATA2 
1212    50                        PUSH        AX 
1213    B8 6D 06                  MOV         AX,offset L$538 
1216    50                        PUSH        AX 
1217    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
121C    83 C4 04                  ADD         SP,0x0004 
121F                          L$124:
121F    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
1223    D0 E8                     SHR         AL,0x01 
1225    24 01                     AND         AL,0x01 
1227    74 1F                     JE          L$125 
1229    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
122C    8B 84 EA 21               MOV         AX,word ptr 0x21ea[SI] 
1230    8B 94 EC 21               MOV         DX,word ptr 0x21ec[SI] 
1234    85 D2                     TEST        DX,DX 
1236    75 10                     JNE         L$125 
1238    85 C0                     TEST        AX,AX 
123A    75 0C                     JNE         L$125 
123C    8A 84 E0 21               MOV         AL,byte ptr 0x21e0[SI] 
1240    3C 01                     CMP         AL,0x01 
1242    75 04                     JNE         L$125 
1244    88 C3                     MOV         BL,AL 
1246    EB 02                     JMP         L$126 
1248                          L$125:
1248    30 DB                     XOR         BL,BL 
124A                          L$126:
124A    9A 00 00 00 00            CALL        clock_ 
124F    05 C8 00                  ADD         AX,0x00c8 
1252    89 46 54                  MOV         word ptr 0x54[BP],AX 
1255    83 D2 00                  ADC         DX,0x0000 
1258    89 56 5A                  MOV         word ptr 0x5a[BP],DX 
125B    31 C0                     XOR         AX,AX 
125D    89 46 6C                  MOV         word ptr 0x6c[BP],AX 
1260    89 46 6A                  MOV         word ptr 0x6a[BP],AX 
1263    31 FF                     XOR         DI,DI 
1265    84 DB                     TEST        BL,BL 
1267    74 03                     JE          L$127 
1269    E8 00 00                  CALL        void far PumpNetwork() 
126C                          L$127:
126C    B8 00 02                  MOV         AX,0x0200 
126F    50                        PUSH        AX 
1270    8D 84 B6 26               LEA         AX,0x26b6[SI] 
1274    89 46 64                  MOV         word ptr 0x64[BP],AX 
1277    8D 84 E0 1F               LEA         AX,0x1fe0[SI] 
127B    89 46 58                  MOV         word ptr 0x58[BP],AX 
127E    8B 5E 64                  MOV         BX,word ptr 0x64[BP] 
1281    8B 4E 78                  MOV         CX,word ptr 0x78[BP] 
1284    89 CA                     MOV         DX,CX 
1286    0E                        PUSH        CS 
1287    E8 00 00                  CALL        int unsigned far LoadTask::GetContent( char far *, int unsigned ) 
128A    89 46 68                  MOV         word ptr 0x68[BP],AX 
128D    85 C0                     TEST        AX,AX 
128F    75 03                     JNE         L$128 
1291    E9 C2 01                  JMP         L$141 
1294                          L$128:
1294    01 46 6C                  ADD         word ptr 0x6c[BP],AX 
1297    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
129A    8B 9C EA 21               MOV         BX,word ptr 0x21ea[SI] 
129E    8B 94 EC 21               MOV         DX,word ptr 0x21ec[SI] 
12A2    85 D2                     TEST        DX,DX 
12A4    75 07                     JNE         L$129 
12A6    85 DB                     TEST        BX,BX 
12A8    75 03                     JNE         L$129 
12AA    E9 D0 00                  JMP         L$132 
12AD                          L$129:
12AD    8B 84 24 26               MOV         AX,word ptr 0x2624[SI] 
12B1    0B 84 22 26               OR          AX,word ptr 0x2622[SI] 
12B5    75 64                     JNE         L$130 
12B7    9A 00 00 00 00            CALL        clock_ 
12BC    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
12BF    89 84 22 26               MOV         word ptr 0x2622[SI],AX 
12C3    89 94 24 26               MOV         word ptr 0x2624[SI],DX 
12C7    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
12CB    D0 E8                     SHR         AL,0x01 
12CD    D0 E8                     SHR         AL,0x01 
12CF    24 01                     AND         AL,0x01 
12D1    74 48                     JE          L$130 
12D3    8B 84 22 26               MOV         AX,word ptr 0x2622[SI] 
12D7    89 46 4E                  MOV         word ptr 0x4e[BP],AX 
12DA    89 56 50                  MOV         word ptr 0x50[BP],DX 
12DD    8B 84 1E 26               MOV         AX,word ptr 0x261e[SI] 
12E1    29 46 4E                  SUB         word ptr 0x4e[BP],AX 
12E4    8B 84 20 26               MOV         AX,word ptr 0x2620[SI] 
12E8    19 46 50                  SBB         word ptr 0x50[BP],AX 
12EB    8B 46 4E                  MOV         AX,word ptr 0x4e[BP] 
12EE    8B 56 50                  MOV         DX,word ptr 0x50[BP] 
12F1    BB E8 03                  MOV         BX,0x03e8 
12F4    31 C9                     XOR         CX,CX 
12F6    9A 00 00 00 00            CALL        __I4M 
12FB    BB E8 03                  MOV         BX,0x03e8 
12FE    31 C9                     XOR         CX,CX 
1300    9A 00 00 00 00            CALL        __I4D 
1305    52                        PUSH        DX 
1306    50                        PUSH        AX 
1307    FF 76 50                  PUSH        word ptr 0x50[BP] 
130A    FF 76 4E                  PUSH        word ptr 0x4e[BP] 
130D    B8 00 00                  MOV         AX,App_DATA2 
1310    50                        PUSH        AX 
1311    B8 92 06                  MOV         AX,offset L$539 
1314    50                        PUSH        AX 
1315    E8 00 00                  CALL        void far NetworkStatsLog( char const far *, ... ) 
1318    83 C4 0C                  ADD         SP,0x000c 
131B                          L$130:
131B    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
131E    FF B4 EC 21               PUSH        word ptr 0x21ec[SI] 
1322    FF B4 EA 21               PUSH        word ptr 0x21ea[SI] 
1326    8D 84 B6 26               LEA         AX,0x26b6[SI] 
132A    8B 4E 68                  MOV         CX,word ptr 0x68[BP] 
132D    BB 01 00                  MOV         BX,0x0001 
1330    8C DA                     MOV         DX,DS 
1332    9A 00 00 00 00            CALL        fwrite_ 
1337    31 C0                     XOR         AX,AX 
1339    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
133C    83 84 32 26 01            ADD         word ptr 0x2632[SI],0x0001 
1341    11 84 34 26               ADC         word ptr 0x2634[SI],AX 
1345    8B 56 68                  MOV         DX,word ptr 0x68[BP] 
1348    01 56 6A                  ADD         word ptr 0x6a[BP],DX 
134B    11 C7                     ADC         DI,AX 
134D    36 A1 06 00               MOV         AX,word ptr SS:AppConfig far App::config+0x6 
1351    36 0B 06 04 00            OR          AX,word ptr SS:AppConfig far App::config+0x4 
1356    74 5B                     JE          L$135 
1358    36 A1 06 00               MOV         AX,word ptr SS:AppConfig far App::config+0x6 
135C    39 C7                     CMP         DI,AX 
135E    77 0C                     JA          L$131 
1360    75 51                     JNE         L$135 
1362    8B 46 6A                  MOV         AX,word ptr 0x6a[BP] 
1365    36 3B 06 04 00            CMP         AX,word ptr SS:AppConfig far App::config+0x4 
136A    72 47                     JB          L$135 
136C                          L$131:
136C    89 F0                     MOV         AX,SI 
136E    8C DA                     MOV         DX,DS 
1370    0E                        PUSH        CS 
1371    E8 00 00                  CALL        void far App::PumpBulkTransfer() 
1374    C7 46 6A 00 00            MOV         word ptr 0x6a[BP],0x0000 
1379    31 FF                     XOR         DI,DI 
137B    EB 36                     JMP         L$135 
137D                          L$132:
137D    8B 9C E6 21               MOV         BX,word ptr 0x21e6[SI] 
1381    8B 94 E8 21               MOV         DX,word ptr 0x21e8[SI] 
1385    85 D2                     TEST        DX,DX 
1387    75 04                     JNE         L$133 
1389    85 DB                     TEST        BX,BX 
138B    74 11                     JE          L$134 
138D                          L$133:
138D    52                        PUSH        DX 
138E    53                        PUSH        BX 
138F    89 C1                     MOV         CX,AX 
1391    BB 01 00                  MOV         BX,0x0001 
1394    8B 46 64                  MOV         AX,word ptr 0x64[BP] 
1397    8C DA                     MOV         DX,DS 
1399    9A 00 00 00 00            CALL        fwrite_ 
139E                          L$134:
139E    FF 76 68                  PUSH        word ptr 0x68[BP] 
13A1    8D 9C B6 26               LEA         BX,0x26b6[SI] 
13A5    8D 84 F0 12               LEA         AX,0x12f0[SI] 
13A9    8B 4E 78                  MOV         CX,word ptr 0x78[BP] 
13AC    89 CA                     MOV         DX,CX 
13AE    9A 00 00 00 00            CALL        void far HTMLParser::Parse( char far *, int unsigned ) 
13B3                          L$135:
13B3    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
13B6    8B 94 EA 21               MOV         DX,word ptr 0x21ea[SI] 
13BA    8B 84 EC 21               MOV         AX,word ptr 0x21ec[SI] 
13BE    85 C0                     TEST        AX,AX 
13C0    75 07                     JNE         L$136 
13C2    85 D2                     TEST        DX,DX 
13C4    75 03                     JNE         L$136 
13C6    E8 00 00                  CALL        void far PumpNetwork() 
13C9                          L$136:
13C9    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
13CE    C4 0F                     LES         CX,dword ptr [BX] 
13D0    89 D8                     MOV         AX,BX 
13D2    8C DA                     MOV         DX,DS 
13D4    89 CB                     MOV         BX,CX 
13D6    26 FF 5F 28               CALL        dword ptr ES:0x28[BX] 
13DA    9A 00 00 00 00            CALL        clock_ 
13DF    3B 56 5A                  CMP         DX,word ptr 0x5a[BP] 
13E2    72 07                     JB          L$137 
13E4    75 1D                     JNE         L$138 
13E6    3B 46 54                  CMP         AX,word ptr 0x54[BP] 
13E9    73 18                     JAE         L$138 
13EB                          L$137:
13EB    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
13F0    C4 0F                     LES         CX,dword ptr [BX] 
13F2    89 D8                     MOV         AX,BX 
13F4    8C DA                     MOV         DX,DS 
13F6    89 CB                     MOV         BX,CX 
13F8    26 FF 5F 30               CALL        dword ptr ES:0x30[BX] 
13FC    84 C0                     TEST        AL,AL 
13FE    75 03                     JNE         L$138 
1400    E9 69 FE                  JMP         L$127 
1403                          L$138:
1403    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
1407    74 13                     JE          L$139 
1409    FF 76 6C                  PUSH        word ptr 0x6c[BP] 
140C    B8 00 00                  MOV         AX,App_DATA2 
140F    50                        PUSH        AX 
1410    B8 B7 06                  MOV         AX,offset L$541 
1413    50                        PUSH        AX 
1414    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
1419    83 C4 06                  ADD         SP,0x0006 
141C                          L$139:
141C    83 7E 6C 00               CMP         word ptr 0x6c[BP],0x0000 
1420    74 5F                     JE          L$143 
1422    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
1425    80 BC E0 21 01            CMP         byte ptr 0x21e0[SI],0x01 
142A    75 55                     JNE         L$143 
142C    8B 94 EA 21               MOV         DX,word ptr 0x21ea[SI] 
1430    8B 84 EC 21               MOV         AX,word ptr 0x21ec[SI] 
1434    85 C0                     TEST        AX,AX 
1436    75 04                     JNE         L$140 
1438    85 D2                     TEST        DX,DX 
143A    74 6D                     JE          L$145 
143C                          L$140:
143C    8D 84 E0 1F               LEA         AX,0x1fe0[SI] 
1440    8C DA                     MOV         DX,DS 
1442    0E                        PUSH        CS 
1443    E8 00 00                  CALL        bool far LoadTask::IsDownloadComplete() 
1446    84 C0                     TEST        AL,AL 
1448    74 5F                     JE          L$145 
144A    89 F0                     MOV         AX,SI 
144C    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
144F    0E                        PUSH        CS 
1450    E8 00 00                  CALL        void far App::FinishFileDownload() 
1453    E9 FD 00                  JMP         L$153 
1456                          L$141:
1456    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
1459    8B 94 EA 21               MOV         DX,word ptr 0x21ea[SI] 
145D    8B 84 EC 21               MOV         AX,word ptr 0x21ec[SI] 
1461    85 C0                     TEST        AX,AX 
1463    75 04                     JNE         L$142 
1465    85 D2                     TEST        DX,DX 
1467    74 1B                     JE          L$144 
1469                          L$142:
1469    8B 46 58                  MOV         AX,word ptr 0x58[BP] 
146C    8C DA                     MOV         DX,DS 
146E    0E                        PUSH        CS 
146F    E8 00 00                  CALL        bool far LoadTask::IsDownloadComplete() 
1472    84 C0                     TEST        AL,AL 
1474    74 0E                     JE          L$144 
1476    89 F0                     MOV         AX,SI 
1478    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
147B    0E                        PUSH        CS 
147C    E8 00 00                  CALL        void far App::FinishFileDownload() 
147F    EB 82                     JMP         L$138 
1481                          L$143:
1481    E9 7E 02                  JMP         L$176 
1484                          L$144:
1484    31 C0                     XOR         AX,AX 
1486    50                        PUSH        AX 
1487    8D 84 AA 26               LEA         AX,0x26aa[SI] 
148B    FF 76 78                  PUSH        word ptr 0x78[BP] 
148E    50                        PUSH        AX 
148F    8D 84 E0 1F               LEA         AX,0x1fe0[SI] 
1493    FF 76 78                  PUSH        word ptr 0x78[BP] 
1496    50                        PUSH        AX 
1497    BB B2 06                  MOV         BX,offset L$540 
149A    B9 00 00                  MOV         CX,App_DATA2 
149D    89 F0                     MOV         AX,SI 
149F    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
14A2    0E                        PUSH        CS 
14A3    E8 00 00                  CALL        void far App::HandleEmptyRead( char const far *, LoadTask far &, long unsigned far &, bool ) 
14A6    E9 5A FF                  JMP         L$138 
14A9                          L$145:
14A9    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
14AC    8B 94 EA 21               MOV         DX,word ptr 0x21ea[SI] 
14B0    8B 84 EC 21               MOV         AX,word ptr 0x21ec[SI] 
14B4    85 C0                     TEST        AX,AX 
14B6    75 21                     JNE         L$146 
14B8    85 D2                     TEST        DX,DX 
14BA    75 1D                     JNE         L$146 
14BC    8D 84 E0 1F               LEA         AX,0x1fe0[SI] 
14C0    8C DA                     MOV         DX,DS 
14C2    0E                        PUSH        CS 
14C3    E8 00 00                  CALL        bool far LoadTask::IsDownloadComplete() 
14C6    84 C0                     TEST        AL,AL 
14C8    74 0F                     JE          L$146 
14CA    31 C0                     XOR         AX,AX 
14CC    50                        PUSH        AX 
14CD    8D 84 22 1D               LEA         AX,0x1d22[SI] 
14D1    BB E4 06                  MOV         BX,offset L$542 
14D4    B9 00 00                  MOV         CX,App_DATA2 
14D7    EB 72                     JMP         L$152 
14D9                          L$146:
14D9    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
14DC    8B 94 EA 21               MOV         DX,word ptr 0x21ea[SI] 
14E0    8B 84 EC 21               MOV         AX,word ptr 0x21ec[SI] 
14E4    85 C0                     TEST        AX,AX 
14E6    75 04                     JNE         L$147 
14E8    85 D2                     TEST        DX,DX 
14EA    74 3A                     JE          L$150 
14EC                          L$147:
14EC    8B 84 24 26               MOV         AX,word ptr 0x2624[SI] 
14F0    0B 84 22 26               OR          AX,word ptr 0x2622[SI] 
14F4    74 0A                     JE          L$148 
14F6    8B BC 22 26               MOV         DI,word ptr 0x2622[SI] 
14FA    8B 9C 24 26               MOV         BX,word ptr 0x2624[SI] 
14FE    EB 08                     JMP         L$149 
1500                          L$148:
1500    8B BC 1E 26               MOV         DI,word ptr 0x261e[SI] 
1504    8B 9C 20 26               MOV         BX,word ptr 0x2620[SI] 
1508                          L$149:
1508    9A 00 00 00 00            CALL        clock_ 
150D    52                        PUSH        DX 
150E    50                        PUSH        AX 
150F    53                        PUSH        BX 
1510    57                        PUSH        DI 
1511    8D 84 E0 1F               LEA         AX,0x1fe0[SI] 
1515    FF 76 78                  PUSH        word ptr 0x78[BP] 
1518    50                        PUSH        AX 
1519    BB 60 00                  MOV         BX,0x0060 
151C    8C D2                     MOV         DX,SS 
151E    8D 46 AA                  LEA         AX,-0x56[BP] 
1521    E8 00 00                  CALL        void far FormatDownloadProgress( char far *, int, LoadTask far &, long unsigned, long unsigned ) 
1524    EB 19                     JMP         L$151 
1526                          L$150:
1526    8D 84 E0 1F               LEA         AX,0x1fe0[SI] 
152A    1E                        PUSH        DS 
152B    50                        PUSH        AX 
152C    B8 00 00                  MOV         AX,App_DATA2 
152F    50                        PUSH        AX 
1530    B8 F5 06                  MOV         AX,offset L$543 
1533    50                        PUSH        AX 
1534    BB 60 00                  MOV         BX,0x0060 
1537    8C D2                     MOV         DX,SS 
1539    8D 46 AA                  LEA         AX,-0x56[BP] 
153C    E8 00 00                  CALL        void far FormatLoadProgress( char far *, int, char const far *, LoadTask far & ) 
153F                          L$151:
153F    31 C0                     XOR         AX,AX 
1541    50                        PUSH        AX 
1542    8D 84 22 1D               LEA         AX,0x1d22[SI] 
1546    8C D1                     MOV         CX,SS 
1548    8D 5E AA                  LEA         BX,-0x56[BP] 
154B                          L$152:
154B    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
154E    9A 00 00 00 00            CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
1553                          L$153:
1553    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
1556    8B 94 EA 21               MOV         DX,word ptr 0x21ea[SI] 
155A    8B 84 EC 21               MOV         AX,word ptr 0x21ec[SI] 
155E    85 C0                     TEST        AX,AX 
1560    75 04                     JNE         L$154 
1562    85 D2                     TEST        DX,DX 
1564    74 0A                     JE          L$155 
1566                          L$154:
1566    31 DB                     XOR         BX,BX 
1568    89 F0                     MOV         AX,SI 
156A    8C DA                     MOV         DX,DS 
156C    0E                        PUSH        CS 
156D    E8 00 00                  CALL        void far App::MaybeLogBulkTransferStats( bool ) 
1570                          L$155:
1570    E9 8F 01                  JMP         L$176 
1573                          L$156:
1573    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
1577    74 3C                     JE          L$159 
1579    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
157C    8D 9C F0 12               LEA         BX,0x12f0[SI] 
1580    80 7F 04 05               CMP         byte ptr 0x4[BX],0x05 
1584    75 04                     JNE         L$157 
1586    B0 01                     MOV         AL,0x01 
1588    EB 02                     JMP         L$158 
158A                          L$157:
158A    30 C0                     XOR         AL,AL 
158C                          L$158:
158C    30 E4                     XOR         AH,AH 
158E    50                        PUSH        AX 
158F    8D 84 E0 1F               LEA         AX,0x1fe0[SI] 
1593    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
1596    0E                        PUSH        CS 
1597    E8 00 00                  CALL        bool far LoadTask::IsBusy() 
159A    30 E4                     XOR         AH,AH 
159C    50                        PUSH        AX 
159D    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
15A0    8A 84 10 24               MOV         AL,byte ptr 0x2410[SI] 
15A4    50                        PUSH        AX 
15A5    B8 00 00                  MOV         AX,App_DATA2 
15A8    50                        PUSH        AX 
15A9    B8 FD 06                  MOV         AX,offset L$544 
15AC    50                        PUSH        AX 
15AD    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
15B2    83 C4 0A                  ADD         SP,0x000a 
15B5                          L$159:
15B5    8D 84 E0 1F               LEA         AX,0x1fe0[SI] 
15B9    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
15BC    80 BC 10 24 00            CMP         byte ptr 0x2410[SI],0x00 
15C1    74 63                     JE          L$165 
15C3    80 BC E0 21 01            CMP         byte ptr 0x21e0[SI],0x01 
15C8    75 5E                     JNE         L$166 
15CA    8B 94 E2 21               MOV         DX,word ptr 0x21e2[SI] 
15CE    8B 84 E4 21               MOV         AX,word ptr 0x21e4[SI] 
15D2    85 C0                     TEST        AX,AX 
15D4    75 37                     JNE         L$164 
15D6    85 D2                     TEST        DX,DX 
15D8    75 33                     JNE         L$164 
15DA    36 C5 1E 00 00            LDS         BX,dword ptr SS:NetworkDriver far * far Platform::network 
15DF    C4 3F                     LES         DI,dword ptr [BX] 
15E1    89 D8                     MOV         AX,BX 
15E3    8C DA                     MOV         DX,DS 
15E5    26 FF 5D 14               CALL        dword ptr ES:0x14[DI] 
15E9    84 C0                     TEST        AL,AL 
15EB    74 05                     JE          L$160 
15ED    BB 4A 07                  MOV         BX,offset L$545 
15F0    EB 03                     JMP         L$161 
15F2                          L$160:
15F2    BB 69 07                  MOV         BX,offset L$546 
15F5                          L$161:
15F5    B9 00 00                  MOV         CX,App_DATA2 
15F8                          L$162:
15F8    89 F0                     MOV         AX,SI 
15FA    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
15FD    0E                        PUSH        CS 
15FE    E8 00 00                  CALL        void far App::ShowErrorPage( char const far * ) 
1601                          L$163:
1601    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
1604    C7 84 10 24 00 00         MOV         word ptr 0x2410[SI],0x0000 
160A    E9 DF 00                  JMP         L$175 
160D                          L$164:
160D    89 D3                     MOV         BX,DX 
160F    8E D8                     MOV         DS,AX 
1611    8A 07                     MOV         AL,byte ptr [BX] 
1613    3C 04                     CMP         AL,0x04 
1615    75 13                     JNE         L$167 
1617    89 D0                     MOV         AX,DX 
1619    8C DA                     MOV         DX,DS 
161B    9A 00 00 00 00            CALL        char const far * far HTTPRequest::GetStatusString() 
1620    89 C3                     MOV         BX,AX 
1622    89 D1                     MOV         CX,DX 
1624    EB D2                     JMP         L$162 
1626                          L$165:
1626    EB 5D                     JMP         L$170 
1628                          L$166:
1628    EB 27                     JMP         L$169 
162A                          L$167:
162A    3C 05                     CMP         AL,0x05 
162C    75 0B                     JNE         L$168 
162E    89 F0                     MOV         AX,SI 
1630    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
1633    0E                        PUSH        CS 
1634    E8 00 00                  CALL        void far App::ShowNoHTTPSPage() 
1637    EB C8                     JMP         L$163 
1639                          L$168:
1639    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
163C    80 BC 11 24 00            CMP         byte ptr 0x2411[SI],0x00 
1641    74 65                     JE          L$172 
1643    3C 03                     CMP         AL,0x03 
1645    75 61                     JNE         L$172 
1647    89 F0                     MOV         AX,SI 
1649    8C DA                     MOV         DX,DS 
164B    0E                        PUSH        CS 
164C    E8 00 00                  CALL        void far App::ShowRequestedDownloadDialogPage() 
164F    EB B0                     JMP         L$163 
1651                          L$169:
1651    80 BC E0 21 00            CMP         byte ptr 0x21e0[SI],0x00 
1656    75 50                     JNE         L$172 
1658    8C DA                     MOV         DX,DS 
165A    0E                        PUSH        CS 
165B    E8 00 00                  CALL        char const far * far LoadTask::GetURL() 
165E    89 C3                     MOV         BX,AX 
1660    89 D1                     MOV         CX,DX 
1662    8C D2                     MOV         DX,SS 
1664    8D 86 AA FD               LEA         AX,-0x256[BP] 
1668    9A 00 00 00 00            CALL        strcpy_ 
166D    8D 84 22 1D               LEA         AX,0x1d22[SI] 
1671    8C D1                     MOV         CX,SS 
1673    8D 9E AA FD               LEA         BX,-0x256[BP] 
1677    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
167A    9A 00 00 00 00            CALL        void far AppInterface::UpdateAddressBar( URL const far & ) 
167F    BB 88 07                  MOV         BX,offset L$547 
1682    E9 70 FF                  JMP         L$161 
1685                          L$170:
1685    8B 9C EA 21               MOV         BX,word ptr 0x21ea[SI] 
1689    8B 94 EC 21               MOV         DX,word ptr 0x21ec[SI] 
168D    85 D2                     TEST        DX,DX 
168F    75 04                     JNE         L$171 
1691    85 DB                     TEST        BX,BX 
1693    74 15                     JE          L$173 
1695                          L$171:
1695    8C DA                     MOV         DX,DS 
1697    0E                        PUSH        CS 
1698    E8 00 00                  CALL        bool far LoadTask::IsBusy() 
169B    84 C0                     TEST        AL,AL 
169D    75 4D                     JNE         L$175 
169F    89 F0                     MOV         AX,SI 
16A1    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
16A4    0E                        PUSH        CS 
16A5    E8 00 00                  CALL        void far App::FinishFileDownload() 
16A8                          L$172:
16A8    EB 42                     JMP         L$175 
16AA                          L$173:
16AA    8D 9C F0 12               LEA         BX,0x12f0[SI] 
16AE    80 7F 04 05               CMP         byte ptr 0x4[BX],0x05 
16B2    74 38                     JE          L$175 
16B4    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
16B8    74 10                     JE          L$174 
16BA    B8 00 00                  MOV         AX,App_DATA2 
16BD    50                        PUSH        AX 
16BE    B8 97 07                  MOV         AX,offset L$548 
16C1    50                        PUSH        AX 
16C2    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
16C7    83 C4 04                  ADD         SP,0x0004 
16CA                          L$174:
16CA    8D 84 F0 12               LEA         AX,0x12f0[SI] 
16CE    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
16D1    9A 00 00 00 00            CALL        void far HTMLParser::Finish() 
16D6    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
16DA    74 10                     JE          L$175 
16DC    B8 00 00                  MOV         AX,App_DATA2 
16DF    50                        PUSH        AX 
16E0    B8 C0 07                  MOV         AX,offset L$549 
16E3    50                        PUSH        AX 
16E4    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
16E9    83 C4 04                  ADD         SP,0x0004 
16EC                          L$175:
16EC    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
16F0    74 10                     JE          L$176 
16F2    B8 00 00                  MOV         AX,App_DATA2 
16F5    50                        PUSH        AX 
16F6    B8 E8 07                  MOV         AX,offset L$550 
16F9    50                        PUSH        AX 
16FA    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
16FF    83 C4 04                  ADD         SP,0x0004 
1702                          L$176:
1702    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
1706    74 10                     JE          L$177 
1708    B8 00 00                  MOV         AX,App_DATA2 
170B    50                        PUSH        AX 
170C    B8 0D 08                  MOV         AX,offset L$551 
170F    50                        PUSH        AX 
1710    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
1715    83 C4 04                  ADD         SP,0x0004 
1718                          L$177:
1718    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
171B    80 BC 12 24 00            CMP         byte ptr 0x2412[SI],0x00 
1720    74 1A                     JE          L$178 
1722    8B 94 EA 21               MOV         DX,word ptr 0x21ea[SI] 
1726    8B 84 EC 21               MOV         AX,word ptr 0x21ec[SI] 
172A    85 C0                     TEST        AX,AX 
172C    75 0E                     JNE         L$178 
172E    85 D2                     TEST        DX,DX 
1730    75 0A                     JNE         L$178 
1732    31 DB                     XOR         BX,BX 
1734    89 F0                     MOV         AX,SI 
1736    8C DA                     MOV         DX,DS 
1738    0E                        PUSH        CS 
1739    E8 00 00                  CALL        void far App::SetBulkTransferActive( bool ) 
173C                          L$178:
173C    8D 84 F8 21               LEA         AX,0x21f8[SI] 
1740    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
1743    0E                        PUSH        CS 
1744    E8 00 00                  CALL        bool far LoadTask::HasContent() 
1747    84 C0                     TEST        AL,AL 
1749    74 04                     JE          L$179 
174B    B3 01                     MOV         BL,0x01 
174D    EB 02                     JMP         L$180 
174F                          L$179:
174F    30 DB                     XOR         BL,BL 
1751                          L$180:
1751    88 D9                     MOV         CL,BL 
1753    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
1757    74 2B                     JE          L$181 
1759    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
175C    FF B4 16 24               PUSH        word ptr 0x2416[SI] 
1760    FF B4 14 24               PUSH        word ptr 0x2414[SI] 
1764    8D 84 F8 21               LEA         AX,0x21f8[SI] 
1768    8C DA                     MOV         DX,DS 
176A    0E                        PUSH        CS 
176B    E8 00 00                  CALL        bool far LoadTask::IsBusy() 
176E    30 E4                     XOR         AH,AH 
1770    50                        PUSH        AX 
1771    30 FF                     XOR         BH,BH 
1773    53                        PUSH        BX 
1774    B8 00 00                  MOV         AX,App_DATA2 
1777    50                        PUSH        AX 
1778    B8 2C 08                  MOV         AX,offset L$552 
177B    50                        PUSH        AX 
177C    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
1781    83 C4 0C                  ADD         SP,0x000c 
1784                          L$181:
1784    84 C9                     TEST        CL,CL 
1786    75 03                     JNE         L$182 
1788    E9 B1 01                  JMP         L$194 
178B                          L$182:
178B    9A 00 00 00 00            CALL        clock_ 
1790    05 C8 00                  ADD         AX,0x00c8 
1793    89 46 56                  MOV         word ptr 0x56[BP],AX 
1796    83 D2 00                  ADC         DX,0x0000 
1799    89 56 60                  MOV         word ptr 0x60[BP],DX 
179C    C7 46 66 00 00            MOV         word ptr 0x66[BP],0x0000 
17A1                          L$183:
17A1    B8 00 02                  MOV         AX,0x0200 
17A4    50                        PUSH        AX 
17A5    8D 84 B6 26               LEA         AX,0x26b6[SI] 
17A9    89 46 5C                  MOV         word ptr 0x5c[BP],AX 
17AC    8D BC F8 21               LEA         DI,0x21f8[SI] 
17B0    89 C3                     MOV         BX,AX 
17B2    8B 4E 78                  MOV         CX,word ptr 0x78[BP] 
17B5    89 F8                     MOV         AX,DI 
17B7    89 CA                     MOV         DX,CX 
17B9    0E                        PUSH        CS 
17BA    E8 00 00                  CALL        int unsigned far LoadTask::GetContent( char far *, int unsigned ) 
17BD    89 C2                     MOV         DX,AX 
17BF    85 C0                     TEST        AX,AX 
17C1    74 56                     JE          L$184 
17C3    01 46 66                  ADD         word ptr 0x66[BP],AX 
17C6    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
17C9    C4 8C 14 24               LES         CX,dword ptr 0x2414[SI] 
17CD    89 CB                     MOV         BX,CX 
17CF    26 8A 47 02               MOV         AL,byte ptr ES:0x2[BX] 
17D3    24 7F                     AND         AL,0x7f 
17D5    34 C0                     XOR         AL,0xc0 
17D7    04 40                     ADD         AL,0x40 
17D9    98                        CBW         
17DA    89 C3                     MOV         BX,AX 
17DC    D1 E3                     SHL         BX,0x01 
17DE    D1 E3                     SHL         BX,0x01 
17E0    36 C5 BF 00 00            LDS         DI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
17E5    8B 1D                     MOV         BX,word ptr [DI] 
17E7    89 5E 4E                  MOV         word ptr 0x4e[BP],BX 
17EA    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
17ED    89 46 4C                  MOV         word ptr 0x4c[BP],AX 
17F0    52                        PUSH        DX 
17F1    FF 76 78                  PUSH        word ptr 0x78[BP] 
17F4    FF 76 5C                  PUSH        word ptr 0x5c[BP] 
17F7    89 CB                     MOV         BX,CX 
17F9    8C C1                     MOV         CX,ES 
17FB    89 F8                     MOV         AX,DI 
17FD    8C DA                     MOV         DX,DS 
17FF    8E 5E 4C                  MOV         DS,word ptr 0x4c[BP] 
1802    8B 7E 4E                  MOV         DI,word ptr 0x4e[BP] 
1805    FF 5D 24                  CALL        dword ptr 0x24[DI] 
1808    84 C0                     TEST        AL,AL 
180A    75 2E                     JNE         L$185 
180C    8D 84 F8 21               LEA         AX,0x21f8[SI] 
1810    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
1813    0E                        PUSH        CS 
1814    E8 00 00                  CALL        void far LoadTask::Stop() 
1817    EB 21                     JMP         L$185 
1819                          L$184:
1819    B8 01 00                  MOV         AX,0x0001 
181C    50                        PUSH        AX 
181D    8D 84 AE 26               LEA         AX,0x26ae[SI] 
1821    FF 76 78                  PUSH        word ptr 0x78[BP] 
1824    50                        PUSH        AX 
1825    FF 76 78                  PUSH        word ptr 0x78[BP] 
1828    57                        PUSH        DI 
1829    BB 68 08                  MOV         BX,offset L$553 
182C    B9 00 00                  MOV         CX,App_DATA2 
182F    89 F0                     MOV         AX,SI 
1831    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
1834    0E                        PUSH        CS 
1835    E8 00 00                  CALL        void far App::HandleEmptyRead( char const far *, LoadTask far &, long unsigned far &, bool ) 
1838    EB 39                     JMP         L$187 
183A                          L$185:
183A    E8 00 00                  CALL        void far PumpNetwork() 
183D    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
1842    C4 3F                     LES         DI,dword ptr [BX] 
1844    89 D8                     MOV         AX,BX 
1846    8C DA                     MOV         DX,DS 
1848    26 FF 5D 28               CALL        dword ptr ES:0x28[DI] 
184C    9A 00 00 00 00            CALL        clock_ 
1851    3B 56 60                  CMP         DX,word ptr 0x60[BP] 
1854    72 07                     JB          L$186 
1856    75 1B                     JNE         L$187 
1858    3B 46 56                  CMP         AX,word ptr 0x56[BP] 
185B    73 16                     JAE         L$187 
185D                          L$186:
185D    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
1862    C4 3F                     LES         DI,dword ptr [BX] 
1864    89 D8                     MOV         AX,BX 
1866    8C DA                     MOV         DX,DS 
1868    26 FF 5D 30               CALL        dword ptr ES:0x30[DI] 
186C    84 C0                     TEST        AL,AL 
186E    75 03                     JNE         L$187 
1870    E9 2E FF                  JMP         L$183 
1873                          L$187:
1873    83 7E 66 00               CMP         word ptr 0x66[BP],0x0000 
1877    74 37                     JE          L$190 
1879    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
187C    80 BC F8 23 01            CMP         byte ptr 0x23f8[SI],0x01 
1881    75 2D                     JNE         L$190 
1883    9A 00 00 00 00            CALL        ImageDecoder far * far ImageDecoder::Get() 
1888    89 C3                     MOV         BX,AX 
188A    85 D2                     TEST        DX,DX 
188C    75 04                     JNE         L$188 
188E    85 C0                     TEST        AX,AX 
1890    74 21                     JE          L$191 
1892                          L$188:
1892    8E DA                     MOV         DS,DX 
1894    8A 47 08                  MOV         AL,byte ptr 0x8[BX] 
1897    3C 04                     CMP         AL,0x04 
1899    75 18                     JNE         L$191 
189B    31 C0                     XOR         AX,AX 
189D    50                        PUSH        AX 
189E    8D 84 22 1D               LEA         AX,0x1d22[SI] 
18A2    BB 70 08                  MOV         BX,offset L$554 
18A5    B9 00 00                  MOV         CX,App_DATA2 
18A8                          L$189:
18A8    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
18AB    9A 00 00 00 00            CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
18B0                          L$190:
18B0    E9 72 02                  JMP         L$206 
18B3                          L$191:
18B3    8D BC F8 21               LEA         DI,0x21f8[SI] 
18B7    89 F8                     MOV         AX,DI 
18B9    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
18BC    0E                        PUSH        CS 
18BD    E8 00 00                  CALL        bool far LoadTask::IsDownloadComplete() 
18C0    8D 94 22 1D               LEA         DX,0x1d22[SI] 
18C4    89 56 62                  MOV         word ptr 0x62[BP],DX 
18C7    84 C0                     TEST        AL,AL 
18C9    74 4C                     JE          L$193 
18CB    31 C0                     XOR         AX,AX 
18CD    50                        PUSH        AX 
18CE    BB 86 08                  MOV         BX,offset L$555 
18D1    B9 00 00                  MOV         CX,App_DATA2 
18D4    89 D0                     MOV         AX,DX 
18D6    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
18D9    9A 00 00 00 00            CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
18DE    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
18E2    D0 E8                     SHR         AL,0x01 
18E4    D0 E8                     SHR         AL,0x01 
18E6    24 01                     AND         AL,0x01 
18E8    74 2A                     JE          L$192 
18EA    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
18ED    FF B4 16 24               PUSH        word ptr 0x2416[SI] 
18F1    FF B4 14 24               PUSH        word ptr 0x2414[SI] 
18F5    89 F8                     MOV         AX,DI 
18F7    8C DA                     MOV         DX,DS 
18F9    0E                        PUSH        CS 
18FA    E8 00 00                  CALL        long far LoadTask::GetBytesDownloaded() 
18FD    52                        PUSH        DX 
18FE    50                        PUSH        AX 
18FF    9A 00 00 00 00            CALL        clock_ 
1904    52                        PUSH        DX 
1905    50                        PUSH        AX 
1906    B8 00 00                  MOV         AX,App_DATA2 
1909    50                        PUSH        AX 
190A    B8 93 08                  MOV         AX,offset L$556 
190D    50                        PUSH        AX 
190E    E8 00 00                  CALL        void far NetworkStatsLog( char const far *, ... ) 
1911    83 C4 10                  ADD         SP,0x0010 
1914                          L$192:
1914    E9 0E 02                  JMP         L$206 
1917                          L$193:
1917    FF 76 78                  PUSH        word ptr 0x78[BP] 
191A    57                        PUSH        DI 
191B    B8 00 00                  MOV         AX,App_DATA2 
191E    50                        PUSH        AX 
191F    B8 C6 08                  MOV         AX,offset L$557 
1922    50                        PUSH        AX 
1923    BB 40 00                  MOV         BX,0x0040 
1926    8C D2                     MOV         DX,SS 
1928    8D 46 0A                  LEA         AX,0xa[BP] 
192B    E8 00 00                  CALL        void far FormatLoadProgress( char far *, int, char const far *, LoadTask far & ) 
192E    31 C0                     XOR         AX,AX 
1930    50                        PUSH        AX 
1931    8C D1                     MOV         CX,SS 
1933    8D 5E 0A                  LEA         BX,0xa[BP] 
1936    8B 46 62                  MOV         AX,word ptr 0x62[BP] 
1939    E9 6C FF                  JMP         L$189 
193C                          L$194:
193C    8D 84 F8 21               LEA         AX,0x21f8[SI] 
1940    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
1943    0E                        PUSH        CS 
1944    E8 00 00                  CALL        bool far LoadTask::IsBusy() 
1947    84 C0                     TEST        AL,AL 
1949    75 C9                     JNE         L$192 
194B    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
194F    74 1B                     JE          L$195 
1951    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
1954    FF B4 16 24               PUSH        word ptr 0x2416[SI] 
1958    FF B4 14 24               PUSH        word ptr 0x2414[SI] 
195C    B8 00 00                  MOV         AX,App_DATA2 
195F    50                        PUSH        AX 
1960    B8 D4 08                  MOV         AX,offset L$558 
1963    50                        PUSH        AX 
1964    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
1969    83 C4 08                  ADD         SP,0x0008 
196C                          L$195:
196C    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
196F    8B 94 14 24               MOV         DX,word ptr 0x2414[SI] 
1973    8B 84 16 24               MOV         AX,word ptr 0x2416[SI] 
1977    85 C0                     TEST        AX,AX 
1979    75 04                     JNE         L$196 
197B    85 D2                     TEST        DX,DX 
197D    74 52                     JE          L$199 
197F                          L$196:
197F    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
1983    D0 E8                     SHR         AL,0x01 
1985    D0 E8                     SHR         AL,0x01 
1987    24 01                     AND         AL,0x01 
1989    74 2C                     JE          L$198 
198B    8A 44 40                  MOV         AL,byte ptr 0x40[SI] 
198E    84 C0                     TEST        AL,AL 
1990    74 02                     JE          L$197 
1992    B0 01                     MOV         AL,0x01 
1994                          L$197:
1994    30 E4                     XOR         AH,AH 
1996    50                        PUSH        AX 
1997    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
199A    FF B4 16 24               PUSH        word ptr 0x2416[SI] 
199E    FF B4 14 24               PUSH        word ptr 0x2414[SI] 
19A2    9A 00 00 00 00            CALL        clock_ 
19A7    52                        PUSH        DX 
19A8    50                        PUSH        AX 
19A9    B8 00 00                  MOV         AX,App_DATA2 
19AC    50                        PUSH        AX 
19AD    B8 06 09                  MOV         AX,offset L$559 
19B0    50                        PUSH        AX 
19B1    E8 00 00                  CALL        void far NetworkStatsLog( char const far *, ... ) 
19B4    83 C4 0E                  ADD         SP,0x000e 
19B7                          L$198:
19B7    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
19BA    80 BC 13 24 00            CMP         byte ptr 0x2413[SI],0x00 
19BF    74 13                     JE          L$200 
19C1    8B 84 5A 02               MOV         AX,word ptr 0x25a[SI] 
19C5    8B 94 5C 02               MOV         DX,word ptr 0x25c[SI] 
19C9    89 46 5E                  MOV         word ptr 0x5e[BP],AX 
19CC    89 56 4A                  MOV         word ptr 0x4a[BP],DX 
19CF    EB 11                     JMP         L$201 
19D1                          L$199:
19D1    E9 3B 01                  JMP         L$205 
19D4                          L$200:
19D4    8B 84 14 24               MOV         AX,word ptr 0x2414[SI] 
19D8    89 46 5E                  MOV         word ptr 0x5e[BP],AX 
19DB    8B 84 16 24               MOV         AX,word ptr 0x2416[SI] 
19DF    89 46 4A                  MOV         word ptr 0x4a[BP],AX 
19E2                          L$201:
19E2    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
19E5    C6 84 13 24 00            MOV         byte ptr 0x2413[SI],0x00 
19EA    C4 94 14 24               LES         DX,dword ptr 0x2414[SI] 
19EE    89 D3                     MOV         BX,DX 
19F0    26 8A 47 02               MOV         AL,byte ptr ES:0x2[BX] 
19F4    24 7F                     AND         AL,0x7f 
19F6    34 C0                     XOR         AL,0xc0 
19F8    04 40                     ADD         AL,0x40 
19FA    98                        CBW         
19FB    89 C3                     MOV         BX,AX 
19FD    D1 E3                     SHL         BX,0x01 
19FF    D1 E3                     SHL         BX,0x01 
1A01    36 C5 BF 00 00            LDS         DI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
1A06    8B 1D                     MOV         BX,word ptr [DI] 
1A08    89 5E 50                  MOV         word ptr 0x50[BP],BX 
1A0B    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
1A0E    89 46 4C                  MOV         word ptr 0x4c[BP],AX 
1A11    8D 84 F8 21               LEA         AX,0x21f8[SI] 
1A15    89 46 4E                  MOV         word ptr 0x4e[BP],AX 
1A18    FF 76 78                  PUSH        word ptr 0x78[BP] 
1A1B    50                        PUSH        AX 
1A1C    89 D3                     MOV         BX,DX 
1A1E    8C C1                     MOV         CX,ES 
1A20    89 F8                     MOV         AX,DI 
1A22    8C DA                     MOV         DX,DS 
1A24    8E 5E 4C                  MOV         DS,word ptr 0x4c[BP] 
1A27    8B 7E 50                  MOV         DI,word ptr 0x50[BP] 
1A2A    FF 5D 28                  CALL        dword ptr 0x28[DI] 
1A2D    8B 46 4E                  MOV         AX,word ptr 0x4e[BP] 
1A30    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
1A33    E8 00 00                  CALL        long far GetNetworkStatusTaskBytes( LoadTask far & ) 
1A36    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
1A39    01 84 2E 26               ADD         word ptr 0x262e[SI],AX 
1A3D    11 94 30 26               ADC         word ptr 0x2630[SI],DX 
1A41    8B 46 4E                  MOV         AX,word ptr 0x4e[BP] 
1A44    8C DA                     MOV         DX,DS 
1A46    0E                        PUSH        CS 
1A47    E8 00 00                  CALL        void far LoadTask::Stop() 
1A4A    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
1A4D    C7 84 06 24 00 00         MOV         word ptr 0x2406[SI],0x0000 
1A53    C7 84 08 24 00 00         MOV         word ptr 0x2408[SI],0x0000 
1A59    C7 84 0A 24 00 00         MOV         word ptr 0x240a[SI],0x0000 
1A5F    C7 84 0C 24 00 00         MOV         word ptr 0x240c[SI],0x0000 
1A65    1E                        PUSH        DS 
1A66    FF 76 4E                  PUSH        word ptr 0x4e[BP] 
1A69    8B 5E 5E                  MOV         BX,word ptr 0x5e[BP] 
1A6C    8B 4E 4A                  MOV         CX,word ptr 0x4a[BP] 
1A6F    89 F0                     MOV         AX,SI 
1A71    8C DA                     MOV         DX,DS 
1A73    9A 00 00 00 00            CALL        Node far * far Page::ProcessNextLoadTask( Node far *, LoadTask far & ) 
1A78    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
1A7B    89 84 14 24               MOV         word ptr 0x2414[SI],AX 
1A7F    89 94 16 24               MOV         word ptr 0x2416[SI],DX 
1A83    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
1A87    D0 E8                     SHR         AL,0x01 
1A89    D0 E8                     SHR         AL,0x01 
1A8B    24 01                     AND         AL,0x01 
1A8D    74 32                     JE          L$203 
1A8F    36 A0 1C 00               MOV         AL,byte ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x1c 
1A93    98                        CBW         
1A94    50                        PUSH        AX 
1A95    8A 44 40                  MOV         AL,byte ptr 0x40[SI] 
1A98    84 C0                     TEST        AL,AL 
1A9A    74 02                     JE          L$202 
1A9C    B0 01                     MOV         AL,0x01 
1A9E                          L$202:
1A9E    30 E4                     XOR         AH,AH 
1AA0    50                        PUSH        AX 
1AA1    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
1AA4    FF B4 16 24               PUSH        word ptr 0x2416[SI] 
1AA8    FF B4 14 24               PUSH        word ptr 0x2414[SI] 
1AAC    9A 00 00 00 00            CALL        clock_ 
1AB1    52                        PUSH        DX 
1AB2    50                        PUSH        AX 
1AB3    B8 00 00                  MOV         AX,App_DATA2 
1AB6    50                        PUSH        AX 
1AB7    B8 41 09                  MOV         AX,offset L$560 
1ABA    50                        PUSH        AX 
1ABB    E8 00 00                  CALL        void far NetworkStatsLog( char const far *, ... ) 
1ABE    83 C4 10                  ADD         SP,0x0010 
1AC1                          L$203:
1AC1    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
1AC4    8B 94 14 24               MOV         DX,word ptr 0x2414[SI] 
1AC8    8B 84 16 24               MOV         AX,word ptr 0x2416[SI] 
1ACC    85 C0                     TEST        AX,AX 
1ACE    75 3F                     JNE         L$205 
1AD0    85 D2                     TEST        DX,DX 
1AD2    75 3B                     JNE         L$205 
1AD4    80 7C 40 00               CMP         byte ptr 0x40[SI],0x00 
1AD8    74 35                     JE          L$205 
1ADA    36 A0 1C 00               MOV         AL,byte ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x1c 
1ADE    84 C0                     TEST        AL,AL 
1AE0    74 1B                     JE          L$204 
1AE2    31 C0                     XOR         AX,AX 
1AE4    50                        PUSH        AX 
1AE5    8B 84 46 02               MOV         AX,word ptr 0x246[SI] 
1AE9    8B 94 48 02               MOV         DX,word ptr 0x248[SI] 
1AED    05 22 1D                  ADD         AX,0x1d22 
1AF0    BB 87 09                  MOV         BX,offset L$561 
1AF3    B9 00 00                  MOV         CX,App_DATA2 
1AF6    9A 00 00 00 00            CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
1AFB    EB 12                     JMP         L$205 
1AFD                          L$204:
1AFD    8B 84 46 02               MOV         AX,word ptr 0x246[SI] 
1B01    8B 94 48 02               MOV         DX,word ptr 0x248[SI] 
1B05    05 22 1D                  ADD         AX,0x1d22 
1B08    31 DB                     XOR         BX,BX 
1B0A    9A 00 00 00 00            CALL        void far AppInterface::ClearStatusMessage( StatusBarNode::StatusType ) 
1B0F                          L$205:
1B0F    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
1B13    74 10                     JE          L$206 
1B15    B8 00 00                  MOV         AX,App_DATA2 
1B18    50                        PUSH        AX 
1B19    B8 A7 09                  MOV         AX,offset L$562 
1B1C    50                        PUSH        AX 
1B1D    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
1B22    83 C4 04                  ADD         SP,0x0004 
1B25                          L$206:
1B25    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
1B29    74 10                     JE          L$207 
1B2B    B8 00 00                  MOV         AX,App_DATA2 
1B2E    50                        PUSH        AX 
1B2F    B8 CE 09                  MOV         AX,offset L$563 
1B32    50                        PUSH        AX 
1B33    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
1B38    83 C4 04                  ADD         SP,0x0004 
1B3B                          L$207:
1B3B    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
1B3F    74 10                     JE          L$208 
1B41    B8 00 00                  MOV         AX,App_DATA2 
1B44    50                        PUSH        AX 
1B45    B8 F0 09                  MOV         AX,offset L$564 
1B48    50                        PUSH        AX 
1B49    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
1B4E    83 C4 04                  ADD         SP,0x0004 
1B51                          L$208:
1B51    E8 00 00                  CALL        void far PumpNetwork() 
1B54    89 F0                     MOV         AX,SI 
1B56    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
1B59    9A 00 00 00 00            CALL        void far Layout::Update() 
1B5E    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
1B62    74 20                     JE          L$209 
1B64    B8 00 00                  MOV         AX,App_DATA2 
1B67    50                        PUSH        AX 
1B68    B8 14 0A                  MOV         AX,offset L$565 
1B6B    50                        PUSH        AX 
1B6C    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
1B71    83 C4 04                  ADD         SP,0x0004 
1B74    B8 00 00                  MOV         AX,App_DATA2 
1B77    50                        PUSH        AX 
1B78    B8 37 0A                  MOV         AX,offset L$566 
1B7B    50                        PUSH        AX 
1B7C    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
1B81    83 C4 04                  ADD         SP,0x0004 
1B84                          L$209:
1B84    E8 00 00                  CALL        void far PumpNetwork() 
1B87    8D 84 E0 02               LEA         AX,0x2e0[SI] 
1B8B    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
1B8E    9A 00 00 00 00            CALL        void far PageRenderer::Update() 
1B93    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
1B97    74 20                     JE          L$210 
1B99    B8 00 00                  MOV         AX,App_DATA2 
1B9C    50                        PUSH        AX 
1B9D    B8 5D 0A                  MOV         AX,offset L$567 
1BA0    50                        PUSH        AX 
1BA1    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
1BA6    83 C4 04                  ADD         SP,0x0004 
1BA9    B8 00 00                  MOV         AX,App_DATA2 
1BAC    50                        PUSH        AX 
1BAD    B8 82 0A                  MOV         AX,offset L$568 
1BB0    50                        PUSH        AX 
1BB1    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
1BB6    83 C4 04                  ADD         SP,0x0004 
1BB9                          L$210:
1BB9    E8 00 00                  CALL        void far PumpNetwork() 
1BBC    8D BC 22 1D               LEA         DI,0x1d22[SI] 
1BC0    89 F8                     MOV         AX,DI 
1BC2    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
1BC5    9A 00 00 00 00            CALL        void far AppInterface::Update() 
1BCA    89 F0                     MOV         AX,SI 
1BCC    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
1BCF    0E                        PUSH        CS 
1BD0    E8 00 00                  CALL        void far App::UpdateIdleNetwork() 
1BD3    31 DB                     XOR         BX,BX 
1BD5    89 F0                     MOV         AX,SI 
1BD7    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
1BDA    0E                        PUSH        CS 
1BDB    E8 00 00                  CALL        void far App::MaybeLogLoopNetStats( bool ) 
1BDE    89 F8                     MOV         AX,DI 
1BE0    8B 56 78                  MOV         DX,word ptr 0x78[BP] 
1BE3    9A 00 00 00 00            CALL        void far AppInterface::UpdateStatusBarNetwork() 
1BE8    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
1BEC    75 03                     JNE         L$212 
1BEE                          L$211:
1BEE    E9 A1 F3                  JMP         L$99 
1BF1                          L$212:
1BF1    B8 00 00                  MOV         AX,App_DATA2 
1BF4    50                        PUSH        AX 
1BF5    B8 A2 0A                  MOV         AX,offset L$569 
1BF8    50                        PUSH        AX 
1BF9    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
1BFE    83 C4 04                  ADD         SP,0x0004 
1C01    C6 46 7A 00               MOV         byte ptr 0x7a[BP],0x00 
1C05    EB E7                     JMP         L$211 
1C07                          L$213:
1C07    8D 66 7C                  LEA         SP,0x7c[BP] 
1C0A    5D                        POP         BP 
1C0B    5F                        POP         DI 
1C0C    5E                        POP         SI 
1C0D    59                        POP         CX 
1C0E    CA 04 00                  RETF        0x0004 

Routine Size: 4916 bytes,    Routine Base: App_TEXT + 08DD

1C11                          void far LoadTask::Load( HTTPRequest::RequestType, char const far *, HTTPOptions far *, int ):
1C11    51                        PUSH        CX 
1C12    56                        PUSH        SI 
1C13    57                        PUSH        DI 
1C14    55                        PUSH        BP 
1C15    89 E5                     MOV         BP,SP 
1C17    83 EC 16                  SUB         SP,0x0016 
1C1A    50                        PUSH        AX 
1C1B    52                        PUSH        DX 
1C1C    88 5E FE                  MOV         byte ptr -0x2[BP],BL 
1C1F    8B 76 0C                  MOV         SI,word ptr 0xc[BP] 
1C22    0E                        PUSH        CS 
1C23    E8 00 00                  CALL        void far LoadTask::Stop() 
1C26    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
1C29    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
1C2C    C7 87 0E 02 00 00         MOV         word ptr 0x20e[BX],0x0000 
1C32    C7 87 10 02 00 00         MOV         word ptr 0x210[BX],0x0000 
1C38    C7 87 12 02 00 00         MOV         word ptr 0x212[BX],0x0000 
1C3E    C7 87 14 02 00 00         MOV         word ptr 0x214[BX],0x0000 
1C44    C6 87 16 02 00            MOV         byte ptr 0x216[BX],0x00 
1C49    89 F3                     MOV         BX,SI 
1C4B    8B 4E 0E                  MOV         CX,word ptr 0xe[BP] 
1C4E    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
1C51    8C DA                     MOV         DX,DS 
1C53    9A 00 00 00 00            CALL        strcpy_ 
1C58    BB C1 0A                  MOV         BX,offset L$570 
1C5B    B9 00 00                  MOV         CX,App_DATA2 
1C5E    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
1C61    8B 56 E6                  MOV         DX,word ptr -0x1a[BP] 
1C64    9A 00 00 00 00            CALL        strstr_ 
1C69    3B 56 E6                  CMP         DX,word ptr -0x1a[BP] 
1C6C    75 13                     JNE         L$215 
1C6E    3B 46 E8                  CMP         AX,word ptr -0x18[BP] 
1C71    75 0E                     JNE         L$215 
1C73                          L$214:
1C73    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
1C76    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
1C79    C6 87 00 02 01            MOV         byte ptr 0x200[BX],0x01 
1C7E    E9 4C 01                  JMP         L$224 
1C81                          L$215:
1C81    BB C9 0A                  MOV         BX,offset L$571 
1C84    B9 00 00                  MOV         CX,App_DATA2 
1C87    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
1C8A    8B 56 E6                  MOV         DX,word ptr -0x1a[BP] 
1C8D    9A 00 00 00 00            CALL        strstr_ 
1C92    8B 7E E8                  MOV         DI,word ptr -0x18[BP] 
1C95    83 C7 07                  ADD         DI,0x0007 
1C98    3B 56 E6                  CMP         DX,word ptr -0x1a[BP] 
1C9B    75 30                     JNE         L$216 
1C9D    3B 46 E8                  CMP         AX,word ptr -0x18[BP] 
1CA0    75 2B                     JNE         L$216 
1CA2    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
1CA5    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
1CA8    C6 87 00 02 00            MOV         byte ptr 0x200[BX],0x00 
1CAD    BB D1 0A                  MOV         BX,offset L$572 
1CB0    B9 00 00                  MOV         CX,App_DATA2 
1CB3    89 F8                     MOV         AX,DI 
1CB5    8C DA                     MOV         DX,DS 
1CB7    9A 00 00 00 00            CALL        fopen_ 
1CBC    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
1CBF    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
1CC2    89 87 02 02               MOV         word ptr 0x202[BX],AX 
1CC6    89 97 04 02               MOV         word ptr 0x204[BX],DX 
1CCA    E9 00 01                  JMP         L$224 
1CCD                          L$216:
1CCD    BB D4 0A                  MOV         BX,offset L$573 
1CD0    B9 00 00                  MOV         CX,App_DATA2 
1CD3    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
1CD6    8B 56 E6                  MOV         DX,word ptr -0x1a[BP] 
1CD9    9A 00 00 00 00            CALL        strstr_ 
1CDE    3B 56 E6                  CMP         DX,word ptr -0x1a[BP] 
1CE1    75 20                     JNE         L$217 
1CE3    3B 46 E8                  CMP         AX,word ptr -0x18[BP] 
1CE6    75 1B                     JNE         L$217 
1CE8    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
1CEB    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
1CEE    C6 87 00 02 01            MOV         byte ptr 0x200[BX],0x01 
1CF3    83 C3 05                  ADD         BX,0x0005 
1CF6    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
1CF9    05 04 00                  ADD         AX,0x0004 
1CFC    8C D9                     MOV         CX,DS 
1CFE    8C DA                     MOV         DX,DS 
1D00    E9 C5 00                  JMP         L$223 
1D03                          L$217:
1D03    BB DD 0A                  MOV         BX,offset L$574 
1D06    B9 00 00                  MOV         CX,App_DATA2 
1D09    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
1D0C    8B 56 E6                  MOV         DX,word ptr -0x1a[BP] 
1D0F    9A 00 00 00 00            CALL        strstr_ 
1D14    85 D2                     TEST        DX,DX 
1D16    74 03                     JE          L$219 
1D18                          L$218:
1D18    E9 58 FF                  JMP         L$214 
1D1B                          L$219:
1D1B    85 C0                     TEST        AX,AX 
1D1D    75 F9                     JNE         L$218 
1D1F    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
1D22    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
1D25    C6 87 00 02 00            MOV         byte ptr 0x200[BX],0x00 
1D2A    BB E1 0A                  MOV         BX,offset L$575 
1D2D    B9 00 00                  MOV         CX,App_DATA2 
1D30    89 F0                     MOV         AX,SI 
1D32    8B 56 0E                  MOV         DX,word ptr 0xe[BP] 
1D35    9A 00 00 00 00            CALL        fopen_ 
1D3A    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
1D3D    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
1D40    89 87 02 02               MOV         word ptr 0x202[BX],AX 
1D44    89 97 04 02               MOV         word ptr 0x204[BX],DX 
1D48    8B 87 02 02               MOV         AX,word ptr 0x202[BX] 
1D4C    85 D2                     TEST        DX,DX 
1D4E    75 04                     JNE         L$220 
1D50    85 C0                     TEST        AX,AX 
1D52    74 1C                     JE          L$221 
1D54                          L$220:
1D54    BB E4 0A                  MOV         BX,offset L$576 
1D57    B9 00 00                  MOV         CX,App_DATA2 
1D5A    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
1D5D    8C DA                     MOV         DX,DS 
1D5F    9A 00 00 00 00            CALL        strcpy_ 
1D64    89 F3                     MOV         BX,SI 
1D66    8B 4E 0E                  MOV         CX,word ptr 0xe[BP] 
1D69    89 F8                     MOV         AX,DI 
1D6B    8B 56 E6                  MOV         DX,word ptr -0x1a[BP] 
1D6E    EB 58                     JMP         L$223 
1D70                          L$221:
1D70    8E 5E 0E                  MOV         DS,word ptr 0xe[BP] 
1D73    8A 04                     MOV         AL,byte ptr [SI] 
1D75    3C 41                     CMP         AL,0x41 
1D77    72 26                     JB          L$222 
1D79    3C 7A                     CMP         AL,0x7a 
1D7B    77 22                     JA          L$222 
1D7D    80 7C 01 3A               CMP         byte ptr 0x1[SI],0x3a 
1D81    75 1C                     JNE         L$222 
1D83    80 7C 02 5C               CMP         byte ptr 0x2[SI],0x5c 
1D87    75 16                     JNE         L$222 
1D89    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
1D8C    C6 87 00 02 00            MOV         byte ptr 0x200[BX],0x00 
1D91    C7 87 02 02 00 00         MOV         word ptr 0x202[BX],0x0000 
1D97    C7 87 04 02 00 00         MOV         word ptr 0x204[BX],0x0000 
1D9D    EB 2E                     JMP         L$224 
1D9F                          L$222:
1D9F    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
1DA2    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
1DA5    C6 87 00 02 01            MOV         byte ptr 0x200[BX],0x01 
1DAA    BB EC 0A                  MOV         BX,offset L$577 
1DAD    B9 00 00                  MOV         CX,App_DATA2 
1DB0    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
1DB3    8C DA                     MOV         DX,DS 
1DB5    9A 00 00 00 00            CALL        strcpy_ 
1DBA    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
1DBD    05 07 00                  ADD         AX,0x0007 
1DC0    89 F3                     MOV         BX,SI 
1DC2    8B 4E 0E                  MOV         CX,word ptr 0xe[BP] 
1DC5    8B 56 E6                  MOV         DX,word ptr -0x1a[BP] 
1DC8                          L$223:
1DC8    9A 00 00 00 00            CALL        strcpy_ 
1DCD                          L$224:
1DCD    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
1DD0    89 5E FC                  MOV         word ptr -0x4[BP],BX 
1DD3    8B 46 E6                  MOV         AX,word ptr -0x1a[BP] 
1DD6    89 46 F8                  MOV         word ptr -0x8[BP],AX 
1DD9    8E D8                     MOV         DS,AX 
1DDB    EB 01                     JMP         L$226 
1DDD                          L$225:
1DDD    43                        INC         BX 
1DDE                          L$226:
1DDE    8A 07                     MOV         AL,byte ptr [BX] 
1DE0    84 C0                     TEST        AL,AL 
1DE2    74 09                     JE          L$227 
1DE4    3C 5C                     CMP         AL,0x5c 
1DE6    75 F5                     JNE         L$225 
1DE8    C6 07 2F                  MOV         byte ptr [BX],0x2f 
1DEB    EB F0                     JMP         L$225 
1DED                          L$227:
1DED    BB F4 0A                  MOV         BX,offset L$578 
1DF0    B9 00 00                  MOV         CX,App_DATA2 
1DF3    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
1DF6    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
1DF9    9A 00 00 00 00            CALL        strstr_ 
1DFE    85 D2                     TEST        DX,DX 
1E00    75 04                     JNE         L$228 
1E02    85 C0                     TEST        AX,AX 
1E04    74 0D                     JE          L$229 
1E06                          L$228:
1E06    89 C3                     MOV         BX,AX 
1E08    43                        INC         BX 
1E09    43                        INC         BX 
1E0A    89 D1                     MOV         CX,DX 
1E0C    9A 00 00 00 00            CALL        strcpy_ 
1E11    EB DA                     JMP         L$227 
1E13                          L$229:
1E13    BB F8 0A                  MOV         BX,offset L$579 
1E16    B9 00 00                  MOV         CX,App_DATA2 
1E19    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
1E1C    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
1E1F    9A 00 00 00 00            CALL        strstr_ 
1E24    89 46 F0                  MOV         word ptr -0x10[BP],AX 
1E27    89 D7                     MOV         DI,DX 
1E29    BB FD 0A                  MOV         BX,offset L$580 
1E2C    B9 00 00                  MOV         CX,App_DATA2 
1E2F    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
1E32    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
1E35    9A 00 00 00 00            CALL        strstr_ 
1E3A    89 46 F6                  MOV         word ptr -0xa[BP],AX 
1E3D    85 D2                     TEST        DX,DX 
1E3F    75 04                     JNE         L$230 
1E41    85 C0                     TEST        AX,AX 
1E43    74 06                     JE          L$231 
1E45                          L$230:
1E45    05 03 00                  ADD         AX,0x0003 
1E48    89 46 F6                  MOV         word ptr -0xa[BP],AX 
1E4B                          L$231:
1E4B    85 FF                     TEST        DI,DI 
1E4D    75 06                     JNE         L$232 
1E4F    83 7E F0 00               CMP         word ptr -0x10[BP],0x0000 
1E53    74 23                     JE          L$234 
1E55                          L$232:
1E55    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
1E58    3B 46 FC                  CMP         AX,word ptr -0x4[BP] 
1E5B    76 1B                     JBE         L$234 
1E5D    89 7E F2                  MOV         word ptr -0xe[BP],DI 
1E60    89 C6                     MOV         SI,AX 
1E62    4E                        DEC         SI 
1E63    8E 5E F2                  MOV         DS,word ptr -0xe[BP] 
1E66                          L$233:
1E66    3B 76 FC                  CMP         SI,word ptr -0x4[BP] 
1E69    76 0F                     JBE         L$235 
1E6B    80 3C 2F                  CMP         byte ptr [SI],0x2f 
1E6E    74 0A                     JE          L$235 
1E70    3B 76 F6                  CMP         SI,word ptr -0xa[BP] 
1E73    76 05                     JBE         L$235 
1E75    4E                        DEC         SI 
1E76    EB EE                     JMP         L$233 
1E78                          L$234:
1E78    EB 6A                     JMP         L$239 
1E7A                          L$235:
1E7A    8E 5E F2                  MOV         DS,word ptr -0xe[BP] 
1E7D    80 3C 2F                  CMP         byte ptr [SI],0x2f 
1E80    75 05                     JNE         L$236 
1E82    3B 76 FC                  CMP         SI,word ptr -0x4[BP] 
1E85    77 34                     JA          L$238 
1E87                          L$236:
1E87    85 FF                     TEST        DI,DI 
1E89    75 06                     JNE         L$237 
1E8B    83 7E F0 00               CMP         word ptr -0x10[BP],0x0000 
1E8F    74 53                     JE          L$239 
1E91                          L$237:
1E91    8B 5E F0                  MOV         BX,word ptr -0x10[BP] 
1E94    83 C3 03                  ADD         BX,0x0003 
1E97    89 F9                     MOV         CX,DI 
1E99    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
1E9C    89 FA                     MOV         DX,DI 
1E9E    9A 00 00 00 00            CALL        strcpy_ 
1EA3    BB 06 0B                  MOV         BX,offset L$582 
1EA6    B9 00 00                  MOV         CX,App_DATA2 
1EA9    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
1EAC    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
1EAF    9A 00 00 00 00            CALL        strstr_ 
1EB4    89 46 F0                  MOV         word ptr -0x10[BP],AX 
1EB7    89 D7                     MOV         DI,DX 
1EB9    EB CC                     JMP         L$236 
1EBB                          L$238:
1EBB    8B 5E F0                  MOV         BX,word ptr -0x10[BP] 
1EBE    83 C3 03                  ADD         BX,0x0003 
1EC1    89 F9                     MOV         CX,DI 
1EC3    89 F0                     MOV         AX,SI 
1EC5    8C DA                     MOV         DX,DS 
1EC7    9A 00 00 00 00            CALL        strcpy_ 
1ECC    BB 01 0B                  MOV         BX,offset L$581 
1ECF    B9 00 00                  MOV         CX,App_DATA2 
1ED2    89 F0                     MOV         AX,SI 
1ED4    8B 56 F2                  MOV         DX,word ptr -0xe[BP] 
1ED7    9A 00 00 00 00            CALL        strstr_ 
1EDC    89 46 F0                  MOV         word ptr -0x10[BP],AX 
1EDF    89 D7                     MOV         DI,DX 
1EE1    E9 67 FF                  JMP         L$231 
1EE4                          L$239:
1EE4    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
1EE7    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
1EEA    89 46 FA                  MOV         word ptr -0x6[BP],AX 
1EED    16                        PUSH        SS 
1EEE    07                        POP         ES 
1EEF    EB 01                     JMP         L$241 
1EF1                          L$240:
1EF1    43                        INC         BX 
1EF2                          L$241:
1EF2    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
1EF5    80 3F 00                  CMP         byte ptr [BX],0x00 
1EF8    74 4B                     JE          L$245 
1EFA    89 D9                     MOV         CX,BX 
1EFC    8C D8                     MOV         AX,DS 
1EFE    8C 5E F4                  MOV         word ptr -0xc[BP],DS 
1F01    8D 7E EA                  LEA         DI,-0x16[BP] 
1F04    16                        PUSH        SS 
1F05    1F                        POP         DS 
1F06    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
1F09    A5                        MOVSW       
1F0A    A5                        MOVSW       
1F0B    A4                        MOVSB       
1F0C    8E D8                     MOV         DS,AX 
1F0E    80 3F 26                  CMP         byte ptr [BX],0x26 
1F11    75 DE                     JNE         L$240 
1F13    31 F6                     XOR         SI,SI 
1F15    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
1F18    EB 0F                     JMP         L$244 
1F1A                          L$242:
1F1A    30 E4                     XOR         AH,AH 
1F1C    89 C2                     MOV         DX,AX 
1F1E                          L$243:
1F1E    3A 52 EA                  CMP         DL,byte ptr -0x16[BP+SI] 
1F21    75 CE                     JNE         L$240 
1F23    46                        INC         SI 
1F24    83 FE 04                  CMP         SI,0x0004 
1F27    7D 1E                     JGE         L$246 
1F29                          L$244:
1F29    89 CF                     MOV         DI,CX 
1F2B    01 F7                     ADD         DI,SI 
1F2D    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
1F30    84 C0                     TEST        AL,AL 
1F32    74 BD                     JE          L$240 
1F34    3C 41                     CMP         AL,0x41 
1F36    72 E2                     JB          L$242 
1F38    3C 5A                     CMP         AL,0x5a 
1F3A    77 DE                     JA          L$242 
1F3C    30 E4                     XOR         AH,AH 
1F3E    89 C2                     MOV         DX,AX 
1F40    83 C2 20                  ADD         DX,0x0020 
1F43    EB D9                     JMP         L$243 
1F45                          L$245:
1F45    EB 21                     JMP         L$247 
1F47                          L$246:
1F47    8D 77 05                  LEA         SI,0x5[BX] 
1F4A    89 F0                     MOV         AX,SI 
1F4C    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
1F4F    9A 00 00 00 00            CALL        strlen_ 
1F54    40                        INC         AX 
1F55    50                        PUSH        AX 
1F56    8D 47 01                  LEA         AX,0x1[BX] 
1F59    89 F3                     MOV         BX,SI 
1F5B    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
1F5E    89 CA                     MOV         DX,CX 
1F60    9A 00 00 00 00            CALL        memmove_ 
1F65    E9 7C FF                  JMP         L$239 
1F68                          L$247:
1F68    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
1F6C    D0 E8                     SHR         AL,0x01 
1F6E    D0 E8                     SHR         AL,0x01 
1F70    24 01                     AND         AL,0x01 
1F72    74 31                     JE          L$248 
1F74    FF 76 E6                  PUSH        word ptr -0x1a[BP] 
1F77    FF 76 E8                  PUSH        word ptr -0x18[BP] 
1F7A    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
1F7D    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
1F80    8A 87 00 02               MOV         AL,byte ptr 0x200[BX] 
1F84    98                        CBW         
1F85    50                        PUSH        AX 
1F86    9A 00 00 00 00            CALL        clock_ 
1F8B    52                        PUSH        DX 
1F8C    50                        PUSH        AX 
1F8D    89 D8                     MOV         AX,BX 
1F8F    8B 56 E6                  MOV         DX,word ptr -0x1a[BP] 
1F92    E8 00 00                  CALL        char const far * far NetworkStatsTaskName( LoadTask far * ) 
1F95    52                        PUSH        DX 
1F96    50                        PUSH        AX 
1F97    B8 00 00                  MOV         AX,App_DATA2 
1F9A    50                        PUSH        AX 
1F9B    B8 0B 0B                  MOV         AX,offset L$583 
1F9E    50                        PUSH        AX 
1F9F    E8 00 00                  CALL        void far NetworkStatsLog( char const far *, ... ) 
1FA2    83 C4 12                  ADD         SP,0x0012 
1FA5                          L$248:
1FA5    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
1FA8    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
1FAB    80 BF 00 02 01            CMP         byte ptr 0x200[BX],0x01 
1FB0    75 46                     JNE         L$250 
1FB2    36 C5 1E 00 00            LDS         BX,dword ptr SS:NetworkDriver far * far Platform::network 
1FB7    C4 37                     LES         SI,dword ptr [BX] 
1FB9    89 D8                     MOV         AX,BX 
1FBB    8C DA                     MOV         DX,DS 
1FBD    26 FF 5C 24               CALL        dword ptr ES:0x24[SI] 
1FC1    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
1FC4    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
1FC7    89 87 02 02               MOV         word ptr 0x202[BX],AX 
1FCB    89 97 04 02               MOV         word ptr 0x204[BX],DX 
1FCF    8B 97 02 02               MOV         DX,word ptr 0x202[BX] 
1FD3    8B 87 04 02               MOV         AX,word ptr 0x204[BX] 
1FD7    85 C0                     TEST        AX,AX 
1FD9    75 04                     JNE         L$249 
1FDB    85 D2                     TEST        DX,DX 
1FDD    74 19                     JE          L$250 
1FDF                          L$249:
1FDF    36 A1 00 00               MOV         AX,word ptr SS:App far * far App::app 
1FE3    36 8B 16 02 00            MOV         DX,word ptr SS:App far * far App::app+0x2 
1FE8    05 F8 21                  ADD         AX,0x21f8 
1FEB    3B 56 E6                  CMP         DX,word ptr -0x1a[BP] 
1FEE    75 0B                     JNE         L$251 
1FF0    39 D8                     CMP         AX,BX 
1FF2    75 07                     JNE         L$251 
1FF4    B3 01                     MOV         BL,0x01 
1FF6    EB 05                     JMP         L$252 
1FF8                          L$250:
1FF8    E9 B8 00                  JMP         L$256 
1FFB                          L$251:
1FFB    30 DB                     XOR         BL,BL 
1FFD                          L$252:
1FFD    30 FF                     XOR         BH,BH 
1FFF    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
2002    8B 76 E8                  MOV         SI,word ptr -0x18[BP] 
2005    8B 84 02 02               MOV         AX,word ptr 0x202[SI] 
2009    8B 94 04 02               MOV         DX,word ptr 0x204[SI] 
200D    9A 00 00 00 00            CALL        void far HTTPRequest::SetRejectHTTPSRedirects( bool ) 
2012    83 7E 14 00               CMP         word ptr 0x14[BP],0x0000 
2016    7F 20                     JG          L$255 
2018    36 A1 00 00               MOV         AX,word ptr SS:App far * far App::app 
201C    36 8B 16 02 00            MOV         DX,word ptr SS:App far * far App::app+0x2 
2021    05 F8 21                  ADD         AX,0x21f8 
2024    3B 56 E6                  CMP         DX,word ptr -0x1a[BP] 
2027    75 09                     JNE         L$253 
2029    39 F0                     CMP         AX,SI 
202B    75 05                     JNE         L$253 
202D    B9 08 00                  MOV         CX,0x0008 
2030    EB 03                     JMP         L$254 
2032                          L$253:
2032    B9 14 00                  MOV         CX,0x0014 
2035                          L$254:
2035    89 4E 14                  MOV         word ptr 0x14[BP],CX 
2038                          L$255:
2038    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
203B    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
203E    8B 87 02 02               MOV         AX,word ptr 0x202[BX] 
2042    8B 97 04 02               MOV         DX,word ptr 0x204[BX] 
2046    8B 5E 14                  MOV         BX,word ptr 0x14[BP] 
2049    9A 00 00 00 00            CALL        void far HTTPRequest::SetResponseTimeoutSeconds( int ) 
204E    FF 76 12                  PUSH        word ptr 0x12[BP] 
2051    FF 76 10                  PUSH        word ptr 0x10[BP] 
2054    FF 76 E6                  PUSH        word ptr -0x1a[BP] 
2057    FF 76 E8                  PUSH        word ptr -0x18[BP] 
205A    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
205D    98                        CBW         
205E    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
2061    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
2064    8B 8F 02 02               MOV         CX,word ptr 0x202[BX] 
2068    8B 97 04 02               MOV         DX,word ptr 0x204[BX] 
206C    89 C3                     MOV         BX,AX 
206E    89 C8                     MOV         AX,CX 
2070    9A 00 00 00 00            CALL        void far HTTPRequest::Open( HTTPRequest::RequestType, char far *, HTTPOptions far * ) 
2075    36 A0 00 00               MOV         AL,byte ptr SS:AppConfig far App::config 
2079    D0 E8                     SHR         AL,0x01 
207B    24 01                     AND         AL,0x01 
207D    74 34                     JE          L$256 
207F    36 A1 00 00               MOV         AX,word ptr SS:App far * far App::app 
2083    36 8B 16 02 00            MOV         DX,word ptr SS:App far * far App::app+0x2 
2088    05 E0 1F                  ADD         AX,0x1fe0 
208B    3B 56 E6                  CMP         DX,word ptr -0x1a[BP] 
208E    75 23                     JNE         L$256 
2090    3B 46 E8                  CMP         AX,word ptr -0x18[BP] 
2093    75 1E                     JNE         L$256 
2095    BB 37 0B                  MOV         BX,offset L$584 
2098    B9 00 00                  MOV         CX,App_DATA2 
209B    B8 3A 0B                  MOV         AX,offset L$585 
209E    89 CA                     MOV         DX,CX 
20A0    9A 00 00 00 00            CALL        fopen_ 
20A5    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
20A8    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
20AB    89 87 06 02               MOV         word ptr 0x206[BX],AX 
20AF    89 97 08 02               MOV         word ptr 0x208[BX],DX 
20B3                          L$256:
20B3    89 EC                     MOV         SP,BP 
20B5    5D                        POP         BP 
20B6    5F                        POP         DI 
20B7    5E                        POP         SI 
20B8    59                        POP         CX 
20B9    CA 0A 00                  RETF        0x000a 

Routine Size: 1195 bytes,    Routine Base: App_TEXT + 1C11

20BC                          void far LoadTask::Stop():
20BC    53                        PUSH        BX 
20BD    51                        PUSH        CX 
20BE    56                        PUSH        SI 
20BF    57                        PUSH        DI 
20C0    55                        PUSH        BP 
20C1    89 E5                     MOV         BP,SP 
20C3    83 EC 06                  SUB         SP,0x0006 
20C6    89 C6                     MOV         SI,AX 
20C8    89 56 FE                  MOV         word ptr -0x2[BP],DX 
20CB    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
20CF    D0 E8                     SHR         AL,0x01 
20D1    D0 E8                     SHR         AL,0x01 
20D3    24 01                     AND         AL,0x01 
20D5    74 72                     JE          L$260 
20D7    8E DA                     MOV         DS,DX 
20D9    80 BC 00 02 01            CMP         byte ptr 0x200[SI],0x01 
20DE    75 23                     JNE         L$258 
20E0    8B 94 02 02               MOV         DX,word ptr 0x202[SI] 
20E4    8B 84 04 02               MOV         AX,word ptr 0x204[SI] 
20E8    85 C0                     TEST        AX,AX 
20EA    75 04                     JNE         L$257 
20EC    85 D2                     TEST        DX,DX 
20EE    74 13                     JE          L$258 
20F0                          L$257:
20F0    89 D0                     MOV         AX,DX 
20F2    8B 94 04 02               MOV         DX,word ptr 0x204[SI] 
20F6    9A 00 00 00 00            CALL        char const far * far HTTPRequest::GetStatusString() 
20FB    89 D7                     MOV         DI,DX 
20FD    89 C2                     MOV         DX,AX 
20FF    89 F8                     MOV         AX,DI 
2101    EB 06                     JMP         L$259 
2103                          L$258:
2103    BA 43 0B                  MOV         DX,offset L$586 
2106    B8 00 00                  MOV         AX,App_DATA2 
2109                          L$259:
2109    50                        PUSH        AX 
210A    52                        PUSH        DX 
210B    89 F0                     MOV         AX,SI 
210D    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
2110    0E                        PUSH        CS 
2111    E8 00 00                  CALL        long far LoadTask::GetContentSize() 
2114    52                        PUSH        DX 
2115    50                        PUSH        AX 
2116    89 F0                     MOV         AX,SI 
2118    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
211B    0E                        PUSH        CS 
211C    E8 00 00                  CALL        long far LoadTask::GetBytesDownloaded() 
211F    52                        PUSH        DX 
2120    50                        PUSH        AX 
2121    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2124    8A 84 00 02               MOV         AL,byte ptr 0x200[SI] 
2128    98                        CBW         
2129    50                        PUSH        AX 
212A    9A 00 00 00 00            CALL        clock_ 
212F    52                        PUSH        DX 
2130    50                        PUSH        AX 
2131    89 F0                     MOV         AX,SI 
2133    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
2136    E8 00 00                  CALL        char const far * far NetworkStatsTaskName( LoadTask far * ) 
2139    52                        PUSH        DX 
213A    50                        PUSH        AX 
213B    B8 00 00                  MOV         AX,App_DATA2 
213E    50                        PUSH        AX 
213F    B8 49 0B                  MOV         AX,offset L$587 
2142    50                        PUSH        AX 
2143    E8 00 00                  CALL        void far NetworkStatsLog( char const far *, ... ) 
2146    83 C4 1A                  ADD         SP,0x001a 
2149                          L$260:
2149    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
214C    80 BC 00 02 01            CMP         byte ptr 0x200[SI],0x01 
2151    74 03                     JE          L$262 
2153                          L$261:
2153    E9 7F 00                  JMP         L$268 
2156                          L$262:
2156    8B 84 02 02               MOV         AX,word ptr 0x202[SI] 
215A    8B 94 04 02               MOV         DX,word ptr 0x204[SI] 
215E    85 D2                     TEST        DX,DX 
2160    75 04                     JNE         L$263 
2162    85 C0                     TEST        AX,AX 
2164    74 ED                     JE          L$261 
2166                          L$263:
2166    89 C7                     MOV         DI,AX 
2168    8E DA                     MOV         DS,DX 
216A    8B 85 9A 08               MOV         AX,word ptr 0x89a[DI] 
216E    8B 95 9C 08               MOV         DX,word ptr 0x89c[DI] 
2172    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2175    89 84 0E 02               MOV         word ptr 0x20e[SI],AX 
2179    89 94 10 02               MOV         word ptr 0x210[SI],DX 
217D    C5 BC 02 02               LDS         DI,dword ptr 0x202[SI] 
2181    8B 95 96 08               MOV         DX,word ptr 0x896[DI] 
2185    8B 85 98 08               MOV         AX,word ptr 0x898[DI] 
2189    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
218C    89 94 12 02               MOV         word ptr 0x212[SI],DX 
2190    89 84 14 02               MOV         word ptr 0x214[SI],AX 
2194    C5 BC 02 02               LDS         DI,dword ptr 0x202[SI] 
2198    8A 05                     MOV         AL,byte ptr [DI] 
219A    3C 03                     CMP         AL,0x03 
219C    74 2A                     JE          L$265 
219E    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
21A1    8B 84 14 02               MOV         AX,word ptr 0x214[SI] 
21A5    85 C0                     TEST        AX,AX 
21A7    7F 09                     JG          L$264 
21A9    75 21                     JNE         L$266 
21AB    83 BC 12 02 00            CMP         word ptr 0x212[SI],0x0000 
21B0    76 1A                     JBE         L$266 
21B2                          L$264:
21B2    8B 94 0E 02               MOV         DX,word ptr 0x20e[SI] 
21B6    8B 84 10 02               MOV         AX,word ptr 0x210[SI] 
21BA    3B 84 14 02               CMP         AX,word ptr 0x214[SI] 
21BE    7F 08                     JG          L$265 
21C0    75 0A                     JNE         L$266 
21C2    3B 94 12 02               CMP         DX,word ptr 0x212[SI] 
21C6    72 04                     JB          L$266 
21C8                          L$265:
21C8    B0 01                     MOV         AL,0x01 
21CA    EB 02                     JMP         L$267 
21CC                          L$266:
21CC    30 C0                     XOR         AL,AL 
21CE                          L$267:
21CE    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
21D1    88 84 16 02               MOV         byte ptr 0x216[SI],AL 
21D5                          L$268:
21D5    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
21D8    8B 94 06 02               MOV         DX,word ptr 0x206[SI] 
21DC    8B 84 08 02               MOV         AX,word ptr 0x208[SI] 
21E0    85 C0                     TEST        AX,AX 
21E2    75 04                     JNE         L$269 
21E4    85 D2                     TEST        DX,DX 
21E6    74 1A                     JE          L$270 
21E8                          L$269:
21E8    89 D0                     MOV         AX,DX 
21EA    8B 94 08 02               MOV         DX,word ptr 0x208[SI] 
21EE    9A 00 00 00 00            CALL        fclose_ 
21F3    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
21F6    C7 84 06 02 00 00         MOV         word ptr 0x206[SI],0x0000 
21FC    C7 84 08 02 00 00         MOV         word ptr 0x208[SI],0x0000 
2202                          L$270:
2202    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2205    8B 94 0A 02               MOV         DX,word ptr 0x20a[SI] 
2209    8B 84 0C 02               MOV         AX,word ptr 0x20c[SI] 
220D    85 C0                     TEST        AX,AX 
220F    75 04                     JNE         L$271 
2211    85 D2                     TEST        DX,DX 
2213    74 1A                     JE          L$272 
2215                          L$271:
2215    89 D0                     MOV         AX,DX 
2217    8B 94 0C 02               MOV         DX,word ptr 0x20c[SI] 
221B    9A 00 00 00 00            CALL        fclose_ 
2220    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2223    C7 84 0A 02 00 00         MOV         word ptr 0x20a[SI],0x0000 
2229    C7 84 0C 02 00 00         MOV         word ptr 0x20c[SI],0x0000 
222F                          L$272:
222F    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2232    8A 84 00 02               MOV         AL,byte ptr 0x200[SI] 
2236    3C 01                     CMP         AL,0x01 
2238    74 2D                     JE          L$277 
223A    84 C0                     TEST        AL,AL 
223C    74 03                     JE          L$274 
223E                          L$273:
223E    E9 25 E6                  JMP         L$55 
2241                          L$274:
2241    8B 84 02 02               MOV         AX,word ptr 0x202[SI] 
2245    8B 94 04 02               MOV         DX,word ptr 0x204[SI] 
2249    85 D2                     TEST        DX,DX 
224B    75 04                     JNE         L$275 
224D    85 C0                     TEST        AX,AX 
224F    74 ED                     JE          L$273 
2251                          L$275:
2251    9A 00 00 00 00            CALL        fclose_ 
2256                          L$276:
2256    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2259    C7 84 02 02 00 00         MOV         word ptr 0x202[SI],0x0000 
225F    C7 84 04 02 00 00         MOV         word ptr 0x204[SI],0x0000 
2265    EB D7                     JMP         L$273 
2267                          L$277:
2267    8B 94 02 02               MOV         DX,word ptr 0x202[SI] 
226B    8B 84 04 02               MOV         AX,word ptr 0x204[SI] 
226F    85 C0                     TEST        AX,AX 
2271    75 04                     JNE         L$278 
2273    85 D2                     TEST        DX,DX 
2275    74 C7                     JE          L$273 
2277                          L$278:
2277    89 D0                     MOV         AX,DX 
2279    8B 94 04 02               MOV         DX,word ptr 0x204[SI] 
227D    9A 00 00 00 00            CALL        void far HTTPRequest::Stop() 
2282    36 C5 3E 00 00            LDS         DI,dword ptr SS:NetworkDriver far * far Platform::network 
2287    8B 05                     MOV         AX,word ptr [DI] 
2289    89 46 FA                  MOV         word ptr -0x6[BP],AX 
228C    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
228F    89 46 FC                  MOV         word ptr -0x4[BP],AX 
2292    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
2295    26 8B 9C 02 02            MOV         BX,word ptr ES:0x202[SI] 
229A    26 8B 8C 04 02            MOV         CX,word ptr ES:0x204[SI] 
229F    89 F8                     MOV         AX,DI 
22A1    8C DA                     MOV         DX,DS 
22A3    C5 7E FA                  LDS         DI,dword ptr -0x6[BP] 
22A6    FF 5D 28                  CALL        dword ptr 0x28[DI] 
22A9    EB AB                     JMP         L$276 

Routine Size: 495 bytes,    Routine Base: App_TEXT + 20BC

22AB                          char const far * far LoadTask::GetURL():
22AB    53                        PUSH        BX 
22AC    89 C3                     MOV         BX,AX 
22AE    8E DA                     MOV         DS,DX 
22B0    80 BF 00 02 01            CMP         byte ptr 0x200[BX],0x01 
22B5    75 1A                     JNE         L$280 
22B7    8B 97 02 02               MOV         DX,word ptr 0x202[BX] 
22BB    8B 87 04 02               MOV         AX,word ptr 0x204[BX] 
22BF    85 C0                     TEST        AX,AX 
22C1    75 04                     JNE         L$279 
22C3    85 D2                     TEST        DX,DX 
22C5    74 0A                     JE          L$280 
22C7                          L$279:
22C7    89 D0                     MOV         AX,DX 
22C9    8B 97 04 02               MOV         DX,word ptr 0x204[BX] 
22CD    40                        INC         AX 
22CE    40                        INC         AX 
22CF    5B                        POP         BX 
22D0    CB                        RETF        
22D1                          L$280:
22D1    89 D8                     MOV         AX,BX 
22D3    8C DA                     MOV         DX,DS 
22D5    5B                        POP         BX 
22D6    CB                        RETF        

Routine Size: 44 bytes,    Routine Base: App_TEXT + 22AB

22D7                          bool far LoadTask::IsBusy():
22D7    53                        PUSH        BX 
22D8    51                        PUSH        CX 
22D9    89 C1                     MOV         CX,AX 
22DB    89 D3                     MOV         BX,DX 
22DD    0E                        PUSH        CS 
22DE    E8 00 00                  CALL        bool far LoadTask::NeedsNetworkIdle() 
22E1    84 C0                     TEST        AL,AL 
22E3    75 0C                     JNE         L$281 
22E5    89 C8                     MOV         AX,CX 
22E7    89 DA                     MOV         DX,BX 
22E9    0E                        PUSH        CS 
22EA    E8 00 00                  CALL        bool far LoadTask::HasContent() 
22ED    84 C0                     TEST        AL,AL 
22EF    74 02                     JE          L$282 
22F1                          L$281:
22F1    B0 01                     MOV         AL,0x01 
22F3                          L$282:
22F3    59                        POP         CX 
22F4    5B                        POP         BX 
22F5    CB                        RETF        

Routine Size: 31 bytes,    Routine Base: App_TEXT + 22D7

22F6                          bool far LoadTask::NeedsNetworkIdle():
22F6    53                        PUSH        BX 
22F7    56                        PUSH        SI 
22F8    89 C3                     MOV         BX,AX 
22FA    8E DA                     MOV         DS,DX 
22FC    80 BF 00 02 01            CMP         byte ptr 0x200[BX],0x01 
2301    75 1A                     JNE         L$284 
2303    8B 87 02 02               MOV         AX,word ptr 0x202[BX] 
2307    8B 97 04 02               MOV         DX,word ptr 0x204[BX] 
230B    85 D2                     TEST        DX,DX 
230D    75 04                     JNE         L$283 
230F    85 C0                     TEST        AX,AX 
2311    74 0A                     JE          L$284 
2313                          L$283:
2313    89 C6                     MOV         SI,AX 
2315    8E DA                     MOV         DS,DX 
2317    8A 04                     MOV         AL,byte ptr [SI] 
2319    3C 01                     CMP         AL,0x01 
231B    74 02                     JE          L$285 
231D                          L$284:
231D    30 C0                     XOR         AL,AL 
231F                          L$285:
231F    5E                        POP         SI 
2320    5B                        POP         BX 
2321    CB                        RETF        

Routine Size: 44 bytes,    Routine Base: App_TEXT + 22F6

2322                          bool far LoadTask::HasContent():
2322    53                        PUSH        BX 
2323    56                        PUSH        SI 
2324    89 C3                     MOV         BX,AX 
2326    8E DA                     MOV         DS,DX 
2328    8A 87 00 02               MOV         AL,byte ptr 0x200[BX] 
232C    84 C0                     TEST        AL,AL 
232E    75 29                     JNE         L$289 
2330    8B 97 02 02               MOV         DX,word ptr 0x202[BX] 
2334    8B 87 04 02               MOV         AX,word ptr 0x204[BX] 
2338    85 C0                     TEST        AX,AX 
233A    75 04                     JNE         L$286 
233C    85 D2                     TEST        DX,DX 
233E    74 14                     JE          L$288 
2340                          L$286:
2340    89 D0                     MOV         AX,DX 
2342    8B 97 04 02               MOV         DX,word ptr 0x204[BX] 
2346    9A 00 00 00 00            CALL        feof_ 
234B    85 C0                     TEST        AX,AX 
234D    75 05                     JNE         L$288 
234F                          L$287:
234F    B0 01                     MOV         AL,0x01 
2351    5E                        POP         SI 
2352    5B                        POP         BX 
2353    CB                        RETF        
2354                          L$288:
2354    30 C0                     XOR         AL,AL 
2356    5E                        POP         SI 
2357    5B                        POP         BX 
2358    CB                        RETF        
2359                          L$289:
2359    3C 01                     CMP         AL,0x01 
235B    75 1F                     JNE         L$292 
235D    8B 97 02 02               MOV         DX,word ptr 0x202[BX] 
2361    8B 87 04 02               MOV         AX,word ptr 0x204[BX] 
2365    85 C0                     TEST        AX,AX 
2367    75 04                     JNE         L$290 
2369    85 D2                     TEST        DX,DX 
236B    74 0A                     JE          L$291 
236D                          L$290:
236D    89 D6                     MOV         SI,DX 
236F    8E D8                     MOV         DS,AX 
2371    8A 04                     MOV         AL,byte ptr [SI] 
2373    3C 02                     CMP         AL,0x02 
2375    74 D8                     JE          L$287 
2377                          L$291:
2377    30 C0                     XOR         AL,AL 
2379    5E                        POP         SI 
237A    5B                        POP         BX 
237B    CB                        RETF        
237C                          L$292:
237C    30 C0                     XOR         AL,AL 
237E    5E                        POP         SI 
237F    5B                        POP         BX 
2380    CB                        RETF        

Routine Size: 95 bytes,    Routine Base: App_TEXT + 2322

2381                          int unsigned far LoadTask::GetContent( char far *, int unsigned ):
2381    56                        PUSH        SI 
2382    57                        PUSH        DI 
2383    55                        PUSH        BP 
2384    89 E5                     MOV         BP,SP 
2386    83 EC 06                  SUB         SP,0x0006 
2389    89 C6                     MOV         SI,AX 
238B    89 56 FE                  MOV         word ptr -0x2[BP],DX 
238E    89 5E FA                  MOV         word ptr -0x6[BP],BX 
2391    89 4E FC                  MOV         word ptr -0x4[BP],CX 
2394    8E DA                     MOV         DS,DX 
2396    8A 84 00 02               MOV         AL,byte ptr 0x200[SI] 
239A    84 C0                     TEST        AL,AL 
239C    75 50                     JNE         L$295 
239E    8B 94 02 02               MOV         DX,word ptr 0x202[SI] 
23A2    8B 84 04 02               MOV         AX,word ptr 0x204[SI] 
23A6    85 C0                     TEST        AX,AX 
23A8    75 04                     JNE         L$293 
23AA    85 D2                     TEST        DX,DX 
23AC    74 54                     JE          L$296 
23AE                          L$293:
23AE    89 D0                     MOV         AX,DX 
23B0    8B 94 04 02               MOV         DX,word ptr 0x204[SI] 
23B4    9A 00 00 00 00            CALL        feof_ 
23B9    85 C0                     TEST        AX,AX 
23BB    75 1F                     JNE         L$294 
23BD    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
23C0    FF B4 04 02               PUSH        word ptr 0x204[SI] 
23C4    FF B4 02 02               PUSH        word ptr 0x202[SI] 
23C8    8B 4E 0A                  MOV         CX,word ptr 0xa[BP] 
23CB    BB 01 00                  MOV         BX,0x0001 
23CE    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
23D1    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
23D4    9A 00 00 00 00            CALL        fread_ 
23D9    E9 6B 01                  JMP         L$314 
23DC                          L$294:
23DC    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
23DF    8B 84 02 02               MOV         AX,word ptr 0x202[SI] 
23E3    8B 94 04 02               MOV         DX,word ptr 0x204[SI] 
23E7    9A 00 00 00 00            CALL        fclose_ 
23EC    EB 14                     JMP         L$296 
23EE                          L$295:
23EE    3C 01                     CMP         AL,0x01 
23F0    75 10                     JNE         L$296 
23F2    8B 94 02 02               MOV         DX,word ptr 0x202[SI] 
23F6    8B 84 04 02               MOV         AX,word ptr 0x204[SI] 
23FA    85 C0                     TEST        AX,AX 
23FC    75 07                     JNE         L$297 
23FE    85 D2                     TEST        DX,DX 
2400    75 03                     JNE         L$297 
2402                          L$296:
2402    E9 40 01                  JMP         L$313 
2405                          L$297:
2405    89 D7                     MOV         DI,DX 
2407    8E D8                     MOV         DS,AX 
2409    8A 1D                     MOV         BL,byte ptr [DI] 
240B    80 FB 02                  CMP         BL,0x02 
240E    72 0E                     JB          L$298 
2410    76 15                     JBE         L$301 
2412    80 FB 04                  CMP         BL,0x04 
2415    74 0A                     JE          L$299 
2417    80 FB 03                  CMP         BL,0x03 
241A    74 08                     JE          L$300 
241C    EB E4                     JMP         L$296 
241E                          L$298:
241E    E9 20 01                  JMP         L$312 
2421                          L$299:
2421    E9 8B 00                  JMP         L$306 
2424                          L$300:
2424    E9 94 00                  JMP         L$308 
2427                          L$301:
2427    FF 76 0A                  PUSH        word ptr 0xa[BP] 
242A    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
242D    89 D0                     MOV         AX,DX 
242F    8C DA                     MOV         DX,DS 
2431    9A 00 00 00 00            CALL        int unsigned far HTTPRequest::ReadData( char far *, int unsigned ) 
2436    89 C1                     MOV         CX,AX 
2438    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
243B    C5 9C 02 02               LDS         BX,dword ptr 0x202[SI] 
243F    8B 87 9A 08               MOV         AX,word ptr 0x89a[BX] 
2443    8B 97 9C 08               MOV         DX,word ptr 0x89c[BX] 
2447    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
244A    89 84 0E 02               MOV         word ptr 0x20e[SI],AX 
244E    89 94 10 02               MOV         word ptr 0x210[SI],DX 
2452    C5 9C 02 02               LDS         BX,dword ptr 0x202[SI] 
2456    8B 97 96 08               MOV         DX,word ptr 0x896[BX] 
245A    8B 87 98 08               MOV         AX,word ptr 0x898[BX] 
245E    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2461    89 94 12 02               MOV         word ptr 0x212[SI],DX 
2465    89 84 14 02               MOV         word ptr 0x214[SI],AX 
2469    C5 9C 02 02               LDS         BX,dword ptr 0x202[SI] 
246D    8A 07                     MOV         AL,byte ptr [BX] 
246F    3C 03                     CMP         AL,0x03 
2471    74 2A                     JE          L$303 
2473    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2476    8B 84 14 02               MOV         AX,word ptr 0x214[SI] 
247A    85 C0                     TEST        AX,AX 
247C    7F 09                     JG          L$302 
247E    75 21                     JNE         L$304 
2480    83 BC 12 02 00            CMP         word ptr 0x212[SI],0x0000 
2485    76 1A                     JBE         L$304 
2487                          L$302:
2487    8B 94 0E 02               MOV         DX,word ptr 0x20e[SI] 
248B    8B 84 10 02               MOV         AX,word ptr 0x210[SI] 
248F    3B 84 14 02               CMP         AX,word ptr 0x214[SI] 
2493    7F 08                     JG          L$303 
2495    75 0A                     JNE         L$304 
2497    3B 94 12 02               CMP         DX,word ptr 0x212[SI] 
249B    72 04                     JB          L$304 
249D                          L$303:
249D    B0 01                     MOV         AL,0x01 
249F    EB 02                     JMP         L$305 
24A1                          L$304:
24A1    30 C0                     XOR         AL,AL 
24A3                          L$305:
24A3    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
24A6    88 84 16 02               MOV         byte ptr 0x216[SI],AL 
24AA    89 C8                     MOV         AX,CX 
24AC    E9 98 00                  JMP         L$314 
24AF                          L$306:
24AF    89 F0                     MOV         AX,SI 
24B1    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
24B4                          L$307:
24B4    0E                        PUSH        CS 
24B5    E8 00 00                  CALL        void far LoadTask::Stop() 
24B8    E9 8A 00                  JMP         L$313 
24BB                          L$308:
24BB    8B 85 9A 08               MOV         AX,word ptr 0x89a[DI] 
24BF    8B 95 9C 08               MOV         DX,word ptr 0x89c[DI] 
24C3    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
24C6    89 84 0E 02               MOV         word ptr 0x20e[SI],AX 
24CA    89 94 10 02               MOV         word ptr 0x210[SI],DX 
24CE    C5 9C 02 02               LDS         BX,dword ptr 0x202[SI] 
24D2    8B 87 96 08               MOV         AX,word ptr 0x896[BX] 
24D6    8B 97 98 08               MOV         DX,word ptr 0x898[BX] 
24DA    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
24DD    89 84 12 02               MOV         word ptr 0x212[SI],AX 
24E1    89 94 14 02               MOV         word ptr 0x214[SI],DX 
24E5    C6 84 16 02 01            MOV         byte ptr 0x216[SI],0x01 
24EA    8B 84 0A 02               MOV         AX,word ptr 0x20a[SI] 
24EE    8B 94 0C 02               MOV         DX,word ptr 0x20c[SI] 
24F2    85 D2                     TEST        DX,DX 
24F4    75 4F                     JNE         L$313 
24F6    85 C0                     TEST        AX,AX 
24F8    75 4B                     JNE         L$313 
24FA                          L$309:
24FA    89 F0                     MOV         AX,SI 
24FC    8C DA                     MOV         DX,DS 
24FE    EB B4                     JMP         L$307 
2500                          L$310:
2500    8B 85 9A 08               MOV         AX,word ptr 0x89a[DI] 
2504    8B 95 9C 08               MOV         DX,word ptr 0x89c[DI] 
2508    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
250B    89 84 0E 02               MOV         word ptr 0x20e[SI],AX 
250F    89 94 10 02               MOV         word ptr 0x210[SI],DX 
2513    C5 9C 02 02               LDS         BX,dword ptr 0x202[SI] 
2517    8B 97 96 08               MOV         DX,word ptr 0x896[BX] 
251B    8B 87 98 08               MOV         AX,word ptr 0x898[BX] 
251F    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2522    89 94 12 02               MOV         word ptr 0x212[SI],DX 
2526    89 84 14 02               MOV         word ptr 0x214[SI],AX 
252A    8B 94 0A 02               MOV         DX,word ptr 0x20a[SI] 
252E    8B 84 0C 02               MOV         AX,word ptr 0x20c[SI] 
2532    85 C0                     TEST        AX,AX 
2534    75 04                     JNE         L$311 
2536    85 D2                     TEST        DX,DX 
2538    74 C0                     JE          L$309 
253A                          L$311:
253A    C6 84 16 02 01            MOV         byte ptr 0x216[SI],0x01 
253F    EB 04                     JMP         L$313 
2541                          L$312:
2541    84 DB                     TEST        BL,BL 
2543    74 BB                     JE          L$310 
2545                          L$313:
2545    31 C0                     XOR         AX,AX 
2547                          L$314:
2547    89 EC                     MOV         SP,BP 
2549    5D                        POP         BP 
254A    5F                        POP         DI 
254B    5E                        POP         SI 
254C    CA 02 00                  RETF        0x0002 

Routine Size: 462 bytes,    Routine Base: App_TEXT + 2381

254F                          char const far * far LoadTask::GetContentType():
254F    53                        PUSH        BX 
2550    51                        PUSH        CX 
2551    56                        PUSH        SI 
2552    57                        PUSH        DI 
2553    89 C3                     MOV         BX,AX 
2555    89 D7                     MOV         DI,DX 
2557    8E DA                     MOV         DS,DX 
2559    80 BF 00 02 01            CMP         byte ptr 0x200[BX],0x01 
255E    75 0E                     JNE         L$315 
2560    8B 87 02 02               MOV         AX,word ptr 0x202[BX] 
2564    8B 97 04 02               MOV         DX,word ptr 0x204[BX] 
2568    05 5F 06                  ADD         AX,0x065f 
256B    E9 FB E2                  JMP         L$57 
256E                          L$315:
256E    9A 00 00 00 00            CALL        strlen_ 
2573    89 DE                     MOV         SI,BX 
2575    01 C6                     ADD         SI,AX 
2577    8E DF                     MOV         DS,DI 
2579                          L$316:
2579    39 DE                     CMP         SI,BX 
257B    76 63                     JBE         L$320 
257D    4E                        DEC         SI 
257E    80 3C 2E                  CMP         byte ptr [SI],0x2e 
2581    75 F6                     JNE         L$316 
2583    46                        INC         SI 
2584    BB 87 0B                  MOV         BX,offset L$588 
2587    B9 00 00                  MOV         CX,App_DATA2 
258A    89 F0                     MOV         AX,SI 
258C    89 FA                     MOV         DX,DI 
258E    9A 00 00 00 00            CALL        stricmp_ 
2593    85 C0                     TEST        AX,AX 
2595    75 06                     JNE         L$317 
2597    B8 8B 0B                  MOV         AX,offset L$589 
259A    E9 78 00                  JMP         L$325 
259D                          L$317:
259D    BB 95 0B                  MOV         BX,offset L$590 
25A0    B9 00 00                  MOV         CX,App_DATA2 
25A3    89 F0                     MOV         AX,SI 
25A5    89 FA                     MOV         DX,DI 
25A7    9A 00 00 00 00            CALL        stricmp_ 
25AC    85 C0                     TEST        AX,AX 
25AE    75 05                     JNE         L$318 
25B0    B8 99 0B                  MOV         AX,offset L$591 
25B3    EB 60                     JMP         L$325 
25B5                          L$318:
25B5    BB A3 0B                  MOV         BX,offset L$592 
25B8    B9 00 00                  MOV         CX,App_DATA2 
25BB    89 F0                     MOV         AX,SI 
25BD    89 FA                     MOV         DX,DI 
25BF    9A 00 00 00 00            CALL        stricmp_ 
25C4    85 C0                     TEST        AX,AX 
25C6    74 13                     JE          L$319 
25C8    BB A8 0B                  MOV         BX,offset L$593 
25CB    B9 00 00                  MOV         CX,App_DATA2 
25CE    89 F0                     MOV         AX,SI 
25D0    89 FA                     MOV         DX,DI 
25D2    9A 00 00 00 00            CALL        stricmp_ 
25D7    85 C0                     TEST        AX,AX 
25D9    75 07                     JNE         L$321 
25DB                          L$319:
25DB    B8 AC 0B                  MOV         AX,offset L$594 
25DE    EB 35                     JMP         L$325 
25E0                          L$320:
25E0    EB 30                     JMP         L$324 
25E2                          L$321:
25E2    BB B7 0B                  MOV         BX,offset L$595 
25E5    B9 00 00                  MOV         CX,App_DATA2 
25E8    89 F0                     MOV         AX,SI 
25EA    89 FA                     MOV         DX,DI 
25EC    9A 00 00 00 00            CALL        stricmp_ 
25F1    85 C0                     TEST        AX,AX 
25F3    74 13                     JE          L$322 
25F5    BB BB 0B                  MOV         BX,offset L$596 
25F8    B9 00 00                  MOV         CX,App_DATA2 
25FB    89 F0                     MOV         AX,SI 
25FD    89 FA                     MOV         DX,DI 
25FF    9A 00 00 00 00            CALL        stricmp_ 
2604    85 C0                     TEST        AX,AX 
2606    75 05                     JNE         L$323 
2608                          L$322:
2608    B8 C0 0B                  MOV         AX,offset L$597 
260B    EB 08                     JMP         L$325 
260D                          L$323:
260D    B8 CA 0B                  MOV         AX,offset L$598 
2610    EB 03                     JMP         L$325 
2612                          L$324:
2612    B8 D5 0B                  MOV         AX,offset L$599 
2615                          L$325:
2615    BA 00 00                  MOV         DX,App_DATA2 
2618    E9 4E E2                  JMP         L$57 

Routine Size: 204 bytes,    Routine Base: App_TEXT + 254F

261B                          long far LoadTask::GetContentSize():
261B    53                        PUSH        BX 
261C    56                        PUSH        SI 
261D    89 C3                     MOV         BX,AX 
261F    8E DA                     MOV         DS,DX 
2621    80 BF 00 02 01            CMP         byte ptr 0x200[BX],0x01 
2626    75 1F                     JNE         L$327 
2628    8B 87 02 02               MOV         AX,word ptr 0x202[BX] 
262C    8B 97 04 02               MOV         DX,word ptr 0x204[BX] 
2630    85 D2                     TEST        DX,DX 
2632    75 04                     JNE         L$326 
2634    85 C0                     TEST        AX,AX 
2636    74 0F                     JE          L$327 
2638                          L$326:
2638    89 C6                     MOV         SI,AX 
263A    8E DA                     MOV         DS,DX 
263C    8B 84 96 08               MOV         AX,word ptr 0x896[SI] 
2640    8B 94 98 08               MOV         DX,word ptr 0x898[SI] 
2644    5E                        POP         SI 
2645    5B                        POP         BX 
2646    CB                        RETF        
2647                          L$327:
2647    8B 87 12 02               MOV         AX,word ptr 0x212[BX] 
264B    8B 97 14 02               MOV         DX,word ptr 0x214[BX] 
264F    5E                        POP         SI 
2650    5B                        POP         BX 
2651    CB                        RETF        

Routine Size: 55 bytes,    Routine Base: App_TEXT + 261B

2652                          long far LoadTask::GetBytesDownloaded():
2652    53                        PUSH        BX 
2653    56                        PUSH        SI 
2654    89 C3                     MOV         BX,AX 
2656    8E DA                     MOV         DS,DX 
2658    80 BF 00 02 01            CMP         byte ptr 0x200[BX],0x01 
265D    75 1F                     JNE         L$329 
265F    8B 87 02 02               MOV         AX,word ptr 0x202[BX] 
2663    8B 97 04 02               MOV         DX,word ptr 0x204[BX] 
2667    85 D2                     TEST        DX,DX 
2669    75 04                     JNE         L$328 
266B    85 C0                     TEST        AX,AX 
266D    74 0F                     JE          L$329 
266F                          L$328:
266F    89 C6                     MOV         SI,AX 
2671    8E DA                     MOV         DS,DX 
2673    8B 84 9A 08               MOV         AX,word ptr 0x89a[SI] 
2677    8B 94 9C 08               MOV         DX,word ptr 0x89c[SI] 
267B    5E                        POP         SI 
267C    5B                        POP         BX 
267D    CB                        RETF        
267E                          L$329:
267E    8B 87 0E 02               MOV         AX,word ptr 0x20e[BX] 
2682    8B 97 10 02               MOV         DX,word ptr 0x210[BX] 
2686    5E                        POP         SI 
2687    5B                        POP         BX 
2688    CB                        RETF        

Routine Size: 55 bytes,    Routine Base: App_TEXT + 2652

2689                          bool far LoadTask::IsDownloadComplete():
2689    53                        PUSH        BX 
268A    51                        PUSH        CX 
268B    56                        PUSH        SI 
268C    57                        PUSH        DI 
268D    89 C3                     MOV         BX,AX 
268F    8E DA                     MOV         DS,DX 
2691    80 BF 00 02 01            CMP         byte ptr 0x200[BX],0x01 
2696    75 50                     JNE         L$333 
2698    8B 97 02 02               MOV         DX,word ptr 0x202[BX] 
269C    8B 87 04 02               MOV         AX,word ptr 0x204[BX] 
26A0    85 C0                     TEST        AX,AX 
26A2    75 04                     JNE         L$330 
26A4    85 D2                     TEST        DX,DX 
26A6    74 40                     JE          L$333 
26A8                          L$330:
26A8    89 D6                     MOV         SI,DX 
26AA    8E C0                     MOV         ES,AX 
26AC    26 8B 8C 96 08            MOV         CX,word ptr ES:0x896[SI] 
26B1    26 8B 84 98 08            MOV         AX,word ptr ES:0x898[SI] 
26B6    26 8B BC 9A 08            MOV         DI,word ptr ES:0x89a[SI] 
26BB    26 8B 94 9C 08            MOV         DX,word ptr ES:0x89c[SI] 
26C0    80 BF 16 02 00            CMP         byte ptr 0x216[BX],0x00 
26C5    75 2C                     JNE         L$335 
26C7    26 8A 1C                  MOV         BL,byte ptr ES:[SI] 
26CA    80 FB 03                  CMP         BL,0x03 
26CD    74 24                     JE          L$335 
26CF    85 C0                     TEST        AX,AX 
26D1    7F 06                     JG          L$331 
26D3    75 0E                     JNE         L$332 
26D5    85 C9                     TEST        CX,CX 
26D7    76 0A                     JBE         L$332 
26D9                          L$331:
26D9    39 C2                     CMP         DX,AX 
26DB    7F 16                     JG          L$335 
26DD    75 04                     JNE         L$332 
26DF    39 CF                     CMP         DI,CX 
26E1    73 10                     JAE         L$335 
26E3                          L$332:
26E3    30 C0                     XOR         AL,AL 
26E5    E9 81 E1                  JMP         L$57 
26E8                          L$333:
26E8    8A 87 16 02               MOV         AL,byte ptr 0x216[BX] 
26EC    84 C0                     TEST        AL,AL 
26EE    75 03                     JNE         L$335 
26F0                          L$334:
26F0    E9 76 E1                  JMP         L$57 
26F3                          L$335:
26F3    B0 01                     MOV         AL,0x01 
26F5    EB F9                     JMP         L$334 

Routine Size: 110 bytes,    Routine Base: App_TEXT + 2689

26F7                          void far App::RequestNewPage( HTTPRequest::RequestType, char const far *, HTTPOptions far * ):
26F7    51                        PUSH        CX 
26F8    56                        PUSH        SI 
26F9    57                        PUSH        DI 
26FA    55                        PUSH        BP 
26FB    89 E5                     MOV         BP,SP 
26FD    50                        PUSH        AX 
26FE    89 C6                     MOV         SI,AX 
2700    89 56 FE                  MOV         word ptr -0x2[BP],DX 
2703    8B 7E 0C                  MOV         DI,word ptr 0xc[BP] 
2706    8B 46 0E                  MOV         AX,word ptr 0xe[BP] 
2709    85 C0                     TEST        AX,AX 
270B    75 07                     JNE         L$337 
270D    85 FF                     TEST        DI,DI 
270F    75 03                     JNE         L$337 
2711                          L$336:
2711    E9 7E 00                  JMP         L$339 
2714                          L$337:
2714    8E D8                     MOV         DS,AX 
2716    80 3D 00                  CMP         byte ptr [DI],0x00 
2719    74 F6                     JE          L$336 
271B    89 F0                     MOV         AX,SI 
271D    0E                        PUSH        CS 
271E    E8 00 00                  CALL        void far App::StopLoad() 
2721    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2724    C7 84 2E 26 00 00         MOV         word ptr 0x262e[SI],0x0000 
272A    C7 84 30 26 00 00         MOV         word ptr 0x2630[SI],0x0000 
2730    C6 84 11 24 00            MOV         byte ptr 0x2411[SI],0x00 
2735    31 C0                     XOR         AX,AX 
2737    50                        PUSH        AX 
2738    FF 76 12                  PUSH        word ptr 0x12[BP] 
273B    FF 76 10                  PUSH        word ptr 0x10[BP] 
273E    FF 76 0E                  PUSH        word ptr 0xe[BP] 
2741    57                        PUSH        DI 
2742    88 D8                     MOV         AL,BL 
2744    98                        CBW         
2745    8D 94 E0 1F               LEA         DX,0x1fe0[SI] 
2749    89 C3                     MOV         BX,AX 
274B    89 D0                     MOV         AX,DX 
274D    8C DA                     MOV         DX,DS 
274F    0E                        PUSH        CS 
2750    E8 00 00                  CALL        void far LoadTask::Load( HTTPRequest::RequestType, char const far *, HTTPOptions far *, int ) 
2753    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2756    C6 84 10 24 01            MOV         byte ptr 0x2410[SI],0x01 
275B    C7 84 14 24 00 00         MOV         word ptr 0x2414[SI],0x0000 
2761    C7 84 16 24 00 00         MOV         word ptr 0x2416[SI],0x0000 
2767    80 BC E0 21 01            CMP         byte ptr 0x21e0[SI],0x01 
276C    75 24                     JNE         L$339 
276E    8B 94 E2 21               MOV         DX,word ptr 0x21e2[SI] 
2772    8B 84 E4 21               MOV         AX,word ptr 0x21e4[SI] 
2776    85 C0                     TEST        AX,AX 
2778    75 04                     JNE         L$338 
277A    85 D2                     TEST        DX,DX 
277C    74 14                     JE          L$339 
277E                          L$338:
277E    31 C0                     XOR         AX,AX 
2780    50                        PUSH        AX 
2781    8D 84 22 1D               LEA         AX,0x1d22[SI] 
2785    BB DF 0B                  MOV         BX,offset L$600 
2788    B9 00 00                  MOV         CX,App_DATA2 
278B    8C DA                     MOV         DX,DS 
278D    9A 00 00 00 00            CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
2792                          L$339:
2792    89 EC                     MOV         SP,BP 
2794                          L$340:
2794    5D                        POP         BP 
2795    5F                        POP         DI 
2796    5E                        POP         SI 
2797    59                        POP         CX 
2798    CA 08 00                  RETF        0x0008 

Routine Size: 164 bytes,    Routine Base: App_TEXT + 26F7

279B                          void far App::OpenURL( HTTPRequest::RequestType, char const far *, HTTPOptions far * ):
279B    51                        PUSH        CX 
279C    56                        PUSH        SI 
279D    57                        PUSH        DI 
279E    55                        PUSH        BP 
279F    89 E5                     MOV         BP,SP 
27A1    89 C7                     MOV         DI,AX 
27A3    89 D6                     MOV         SI,DX 
27A5    88 D8                     MOV         AL,BL 
27A7    FF 76 12                  PUSH        word ptr 0x12[BP] 
27AA    FF 76 10                  PUSH        word ptr 0x10[BP] 
27AD    FF 76 0E                  PUSH        word ptr 0xe[BP] 
27B0    FF 76 0C                  PUSH        word ptr 0xc[BP] 
27B3    98                        CBW         
27B4    89 C3                     MOV         BX,AX 
27B6    89 F8                     MOV         AX,DI 
27B8    0E                        PUSH        CS 
27B9    E8 00 00                  CALL        void far App::RequestNewPage( HTTPRequest::RequestType, char const far *, HTTPOptions far * ) 
27BC    8B 5E 0C                  MOV         BX,word ptr 0xc[BP] 
27BF    8B 4E 0E                  MOV         CX,word ptr 0xe[BP] 
27C2    89 F8                     MOV         AX,DI 
27C4    89 F2                     MOV         DX,SI 
27C6    0E                        PUSH        CS 
27C7    E8 00 00                  CALL        void far App::AddPageHistoryEntry( char const far * ) 
27CA    EB C8                     JMP         L$340 

Routine Size: 49 bytes,    Routine Base: App_TEXT + 279B

27CC                          void far App::AddPageHistoryEntry( char const far * ):
27CC    56                        PUSH        SI 
27CD    57                        PUSH        DI 
27CE    55                        PUSH        BP 
27CF    89 E5                     MOV         BP,SP 
27D1    83 EC 0A                  SUB         SP,0x000a 
27D4    89 C6                     MOV         SI,AX 
27D6    89 56 FE                  MOV         word ptr -0x2[BP],DX 
27D9    89 DF                     MOV         DI,BX 
27DB    89 4E FC                  MOV         word ptr -0x4[BP],CX 
27DE    85 C9                     TEST        CX,CX 
27E0    75 04                     JNE         L$341 
27E2    85 DB                     TEST        BX,BX 
27E4    74 68                     JE          L$343 
27E6                          L$341:
27E6    8E D9                     MOV         DS,CX 
27E8    80 3D 00                  CMP         byte ptr [DI],0x00 
27EB    74 61                     JE          L$343 
27ED    89 D8                     MOV         AX,BX 
27EF    89 CA                     MOV         DX,CX 
27F1    9A 00 00 00 00            CALL        strlen_ 
27F6    40                        INC         AX 
27F7    89 46 F6                  MOV         word ptr -0xa[BP],AX 
27FA    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
27FD    C5 9C 1A 26               LDS         BX,dword ptr 0x261a[SI] 
2801    80 3F 00                  CMP         byte ptr [BX],0x00 
2804    74 11                     JE          L$342 
2806    89 D8                     MOV         AX,BX 
2808    8C DA                     MOV         DX,DS 
280A    9A 00 00 00 00            CALL        strlen_ 
280F    40                        INC         AX 
2810    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2813    01 84 1A 26               ADD         word ptr 0x261a[SI],AX 
2817                          L$342:
2817    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
281A    8B 94 1A 26               MOV         DX,word ptr 0x261a[SI] 
281E    03 56 F6                  ADD         DX,word ptr -0xa[BP] 
2821    8D 84 19 26               LEA         AX,0x2619[SI] 
2825    39 C2                     CMP         DX,AX 
2827    76 51                     JBE         L$345 
2829    8D 84 19 24               LEA         AX,0x2419[SI] 
282D    89 46 FA                  MOV         word ptr -0x6[BP],AX 
2830    8C DA                     MOV         DX,DS 
2832    9A 00 00 00 00            CALL        strlen_ 
2837    89 46 F8                  MOV         word ptr -0x8[BP],AX 
283A    85 C0                     TEST        AX,AX 
283C    75 13                     JNE         L$344 
283E    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
2841    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2844    89 84 1A 26               MOV         word ptr 0x261a[SI],AX 
2848    8C 9C 1C 26               MOV         word ptr 0x261c[SI],DS 
284C    EB 2C                     JMP         L$345 
284E                          L$343:
284E    E9 E2 0A                  JMP         L$418 
2851                          L$344:
2851    B8 00 02                  MOV         AX,0x0200 
2854    2B 46 F8                  SUB         AX,word ptr -0x8[BP] 
2857    48                        DEC         AX 
2858    50                        PUSH        AX 
2859    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
285C    03 5E F8                  ADD         BX,word ptr -0x8[BP] 
285F    43                        INC         BX 
2860    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
2863    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
2866    89 CA                     MOV         DX,CX 
2868    9A 00 00 00 00            CALL        memmove_ 
286D    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
2870    40                        INC         AX 
2871    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2874    29 84 1A 26               SUB         word ptr 0x261a[SI],AX 
2878    EB 9D                     JMP         L$342 
287A                          L$345:
287A    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
287D    8B 84 1A 26               MOV         AX,word ptr 0x261a[SI] 
2881    8B 94 1C 26               MOV         DX,word ptr 0x261c[SI] 
2885    89 FB                     MOV         BX,DI 
2887    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
288A    9A 00 00 00 00            CALL        strcpy_ 
288F    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2892    8B 84 1A 26               MOV         AX,word ptr 0x261a[SI] 
2896    8B 94 1C 26               MOV         DX,word ptr 0x261c[SI] 
289A    03 46 F6                  ADD         AX,word ptr -0xa[BP] 
289D    8D 9C 19 24               LEA         BX,0x2419[SI] 
28A1    89 C1                     MOV         CX,AX 
28A3    29 D9                     SUB         CX,BX 
28A5    BB 00 02                  MOV         BX,0x0200 
28A8    29 CB                     SUB         BX,CX 
28AA    89 D9                     MOV         CX,BX 
28AC    31 DB                     XOR         BX,BX 
28AE    9A 00 00 00 00            CALL        memset_ 
28B3    EB 99                     JMP         L$343 

Routine Size: 233 bytes,    Routine Base: App_TEXT + 27CC

28B5                          void far App::DownloadURL( char const far * ):
28B5    56                        PUSH        SI 
28B6    57                        PUSH        DI 
28B7    89 C6                     MOV         SI,AX 
28B9    89 D7                     MOV         DI,DX 
28BB    85 C9                     TEST        CX,CX 
28BD    75 04                     JNE         L$346 
28BF    85 DB                     TEST        BX,BX 
28C1    74 07                     JE          L$347 
28C3                          L$346:
28C3    8E D9                     MOV         DS,CX 
28C5    80 3F 00                  CMP         byte ptr [BX],0x00 
28C8    75 17                     JNE         L$348 
28CA                          L$347:
28CA    31 C0                     XOR         AX,AX 
28CC    50                        PUSH        AX 
28CD    8D 84 22 1D               LEA         AX,0x1d22[SI] 
28D1    BB F7 0B                  MOV         BX,offset L$601 
28D4    B9 00 00                  MOV         CX,App_DATA2 
28D7    89 FA                     MOV         DX,DI 
28D9    9A 00 00 00 00            CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
28DE    5F                        POP         DI 
28DF    5E                        POP         SI 
28E0    CB                        RETF        
28E1                          L$348:
28E1    31 C0                     XOR         AX,AX 
28E3    50                        PUSH        AX 
28E4    50                        PUSH        AX 
28E5    51                        PUSH        CX 
28E6    53                        PUSH        BX 
28E7    31 DB                     XOR         BX,BX 
28E9    89 F0                     MOV         AX,SI 
28EB    0E                        PUSH        CS 
28EC    E8 00 00                  CALL        void far App::RequestNewPage( HTTPRequest::RequestType, char const far *, HTTPOptions far * ) 
28EF    8E DF                     MOV         DS,DI 
28F1    C6 84 11 24 01            MOV         byte ptr 0x2411[SI],0x01 
28F6    8D 84 E0 1F               LEA         AX,0x1fe0[SI] 
28FA    89 FA                     MOV         DX,DI 
28FC    0E                        PUSH        CS 
28FD    E8 00 00                  CALL        char const far * far LoadTask::GetURL() 
2900    89 C3                     MOV         BX,AX 
2902    89 D1                     MOV         CX,DX 
2904    89 F0                     MOV         AX,SI 
2906    89 FA                     MOV         DX,DI 
2908    0E                        PUSH        CS 
2909    E8 00 00                  CALL        void far App::AddPageHistoryEntry( char const far * ) 
290C    5F                        POP         DI 
290D    5E                        POP         SI 
290E    CB                        RETF        

Routine Size: 90 bytes,    Routine Base: App_TEXT + 28B5

290F                          void far App::StopLoad():
290F    53                        PUSH        BX 
2910    51                        PUSH        CX 
2911    56                        PUSH        SI 
2912    89 C6                     MOV         SI,AX 
2914    89 D1                     MOV         CX,DX 
2916    31 DB                     XOR         BX,BX 
2918    0E                        PUSH        CS 
2919    E8 00 00                  CALL        void far App::SetBulkTransferActive( bool ) 
291C    8E D9                     MOV         DS,CX 
291E    C6 84 11 24 00            MOV         byte ptr 0x2411[SI],0x00 
2923    C6 84 13 24 00            MOV         byte ptr 0x2413[SI],0x00 
2928    C7 84 14 24 00 00         MOV         word ptr 0x2414[SI],0x0000 
292E    C7 84 16 24 00 00         MOV         word ptr 0x2416[SI],0x0000 
2934    8D 84 E0 1F               LEA         AX,0x1fe0[SI] 
2938    89 CA                     MOV         DX,CX 
293A    0E                        PUSH        CS 
293B    E8 00 00                  CALL        void far LoadTask::Stop() 
293E    8D 84 F8 21               LEA         AX,0x21f8[SI] 
2942    89 CA                     MOV         DX,CX 
2944    0E                        PUSH        CS 
2945    E8 00 00                  CALL        void far LoadTask::Stop() 
2948    E9 1F DF                  JMP         L$58 

Routine Size: 60 bytes,    Routine Base: App_TEXT + 290F

294B                          void far App::FinishFileDownload():
294B    53                        PUSH        BX 
294C    51                        PUSH        CX 
294D    56                        PUSH        SI 
294E    57                        PUSH        DI 
294F    55                        PUSH        BP 
2950    89 E5                     MOV         BP,SP 
2952    83 EC 68                  SUB         SP,0x0068 
2955    89 C6                     MOV         SI,AX 
2957    89 56 FE                  MOV         word ptr -0x2[BP],DX 
295A    8E DA                     MOV         DS,DX 
295C    8B 84 EA 21               MOV         AX,word ptr 0x21ea[SI] 
2960    8B 94 EC 21               MOV         DX,word ptr 0x21ec[SI] 
2964    85 D2                     TEST        DX,DX 
2966    75 07                     JNE         L$349 
2968    85 C0                     TEST        AX,AX 
296A    75 03                     JNE         L$349 
296C    E9 F7 DE                  JMP         L$55 
296F                          L$349:
296F    8D 84 E0 1F               LEA         AX,0x1fe0[SI] 
2973    8C DA                     MOV         DX,DS 
2975    0E                        PUSH        CS 
2976    E8 00 00                  CALL        long far LoadTask::GetBytesDownloaded() 
2979    89 46 F8                  MOV         word ptr -0x8[BP],AX 
297C    89 56 FA                  MOV         word ptr -0x6[BP],DX 
297F    9A 00 00 00 00            CALL        clock_ 
2984    89 C7                     MOV         DI,AX 
2986    89 D3                     MOV         BX,DX 
2988    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
298B    8B 84 24 26               MOV         AX,word ptr 0x2624[SI] 
298F    0B 84 22 26               OR          AX,word ptr 0x2622[SI] 
2993    74 0A                     JE          L$350 
2995    8B 84 22 26               MOV         AX,word ptr 0x2622[SI] 
2999    8B 94 24 26               MOV         DX,word ptr 0x2624[SI] 
299D    EB 08                     JMP         L$351 
299F                          L$350:
299F    8B 84 1E 26               MOV         AX,word ptr 0x261e[SI] 
29A3    8B 94 20 26               MOV         DX,word ptr 0x2620[SI] 
29A7                          L$351:
29A7    89 D1                     MOV         CX,DX 
29A9    09 C1                     OR          CX,AX 
29AB    74 0B                     JE          L$352 
29AD    29 C7                     SUB         DI,AX 
29AF    89 7E FC                  MOV         word ptr -0x4[BP],DI 
29B2    89 DF                     MOV         DI,BX 
29B4    19 D7                     SBB         DI,DX 
29B6    EB 05                     JMP         L$353 
29B8                          L$352:
29B8    89 4E FC                  MOV         word ptr -0x4[BP],CX 
29BB    31 FF                     XOR         DI,DI 
29BD                          L$353:
29BD    57                        PUSH        DI 
29BE    FF 76 FC                  PUSH        word ptr -0x4[BP] 
29C1    FF 76 FA                  PUSH        word ptr -0x6[BP] 
29C4    FF 76 F8                  PUSH        word ptr -0x8[BP] 
29C7    BB 60 00                  MOV         BX,0x0060 
29CA    8C D2                     MOV         DX,SS 
29CC    8D 46 98                  LEA         AX,-0x68[BP] 
29CF    E8 00 00                  CALL        void far FormatDownloadResult( char far *, int, long, long unsigned ) 
29D2    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
29D6    D0 E8                     SHR         AL,0x01 
29D8    D0 E8                     SHR         AL,0x01 
29DA    24 01                     AND         AL,0x01 
29DC    74 33                     JE          L$354 
29DE    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
29E1    89 FA                     MOV         DX,DI 
29E3    BB E8 03                  MOV         BX,0x03e8 
29E6    31 C9                     XOR         CX,CX 
29E8    9A 00 00 00 00            CALL        __I4M 
29ED    BB E8 03                  MOV         BX,0x03e8 
29F0    31 C9                     XOR         CX,CX 
29F2    9A 00 00 00 00            CALL        __I4D 
29F7    52                        PUSH        DX 
29F8    50                        PUSH        AX 
29F9    57                        PUSH        DI 
29FA    FF 76 FC                  PUSH        word ptr -0x4[BP] 
29FD    FF 76 FA                  PUSH        word ptr -0x6[BP] 
2A00    FF 76 F8                  PUSH        word ptr -0x8[BP] 
2A03    B8 00 00                  MOV         AX,App_DATA2 
2A06    50                        PUSH        AX 
2A07    B8 0A 0C                  MOV         AX,offset L$602 
2A0A    50                        PUSH        AX 
2A0B    E8 00 00                  CALL        void far NetworkStatsLog( char const far *, ... ) 
2A0E    83 C4 10                  ADD         SP,0x0010 
2A11                          L$354:
2A11    31 DB                     XOR         BX,BX 
2A13    89 F0                     MOV         AX,SI 
2A15    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
2A18    0E                        PUSH        CS 
2A19    E8 00 00                  CALL        void far App::SetBulkTransferActive( bool ) 
2A1C    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2A1F    8B 84 EA 21               MOV         AX,word ptr 0x21ea[SI] 
2A23    8B 94 EC 21               MOV         DX,word ptr 0x21ec[SI] 
2A27    C7 84 EA 21 00 00         MOV         word ptr 0x21ea[SI],0x0000 
2A2D    C7 84 EC 21 00 00         MOV         word ptr 0x21ec[SI],0x0000 
2A33    9A 00 00 00 00            CALL        fclose_ 
2A38    8D 84 E0 1F               LEA         AX,0x1fe0[SI] 
2A3C    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
2A3F    0E                        PUSH        CS 
2A40    E8 00 00                  CALL        void far LoadTask::Stop() 
2A43    31 C0                     XOR         AX,AX 
2A45    50                        PUSH        AX 
2A46    8D 84 22 1D               LEA         AX,0x1d22[SI] 
2A4A    8C D1                     MOV         CX,SS 
2A4C    8D 5E 98                  LEA         BX,-0x68[BP] 
2A4F    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
2A52    9A 00 00 00 00            CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
2A57    E9 0C DE                  JMP         L$55 

Routine Size: 271 bytes,    Routine Base: App_TEXT + 294B

2A5A                          void far App::SetBulkTransferActive( bool ):
2A5A    51                        PUSH        CX 
2A5B    56                        PUSH        SI 
2A5C    57                        PUSH        DI 
2A5D    55                        PUSH        BP 
2A5E    89 E5                     MOV         BP,SP 
2A60    50                        PUSH        AX 
2A61    89 C6                     MOV         SI,AX 
2A63    89 56 FE                  MOV         word ptr -0x2[BP],DX 
2A66    88 D9                     MOV         CL,BL 
2A68    8E DA                     MOV         DS,DX 
2A6A    3A 9C 12 24               CMP         BL,byte ptr 0x2412[SI] 
2A6E    74 08                     JE          L$355 
2A70    84 DB                     TEST        BL,BL 
2A72    74 07                     JE          L$356 
2A74    B0 01                     MOV         AL,0x01 
2A76    EB 05                     JMP         L$357 
2A78                          L$355:
2A78    E9 02 01                  JMP         L$364 
2A7B                          L$356:
2A7B    30 C0                     XOR         AL,AL 
2A7D                          L$357:
2A7D    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2A80    88 84 12 24               MOV         byte ptr 0x2412[SI],AL 
2A84    8D BC E0 1F               LEA         DI,0x1fe0[SI] 
2A88    84 C9                     TEST        CL,CL 
2A8A    75 03                     JNE         L$358 
2A8C    E9 91 00                  JMP         L$359 
2A8F                          L$358:
2A8F    9A 00 00 00 00            CALL        clock_ 
2A94    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2A97    89 84 1E 26               MOV         word ptr 0x261e[SI],AX 
2A9B    89 94 20 26               MOV         word ptr 0x2620[SI],DX 
2A9F    C7 84 22 26 00 00         MOV         word ptr 0x2622[SI],0x0000 
2AA5    C7 84 24 26 00 00         MOV         word ptr 0x2624[SI],0x0000 
2AAB    8B 84 1E 26               MOV         AX,word ptr 0x261e[SI] 
2AAF    8B 94 20 26               MOV         DX,word ptr 0x2620[SI] 
2AB3    89 84 26 26               MOV         word ptr 0x2626[SI],AX 
2AB7    89 94 28 26               MOV         word ptr 0x2628[SI],DX 
2ABB    89 F8                     MOV         AX,DI 
2ABD    8C DA                     MOV         DX,DS 
2ABF    0E                        PUSH        CS 
2AC0    E8 00 00                  CALL        long far LoadTask::GetBytesDownloaded() 
2AC3    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2AC6    89 84 2A 26               MOV         word ptr 0x262a[SI],AX 
2ACA    89 94 2C 26               MOV         word ptr 0x262c[SI],DX 
2ACE    C7 84 32 26 00 00         MOV         word ptr 0x2632[SI],0x0000 
2AD4    C7 84 34 26 00 00         MOV         word ptr 0x2634[SI],0x0000 
2ADA    C7 84 36 26 00 00         MOV         word ptr 0x2636[SI],0x0000 
2AE0    C7 84 38 26 00 00         MOV         word ptr 0x2638[SI],0x0000 
2AE6    C7 84 3A 26 00 00         MOV         word ptr 0x263a[SI],0x0000 
2AEC    C7 84 3C 26 00 00         MOV         word ptr 0x263c[SI],0x0000 
2AF2    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
2AF6    D0 E8                     SHR         AL,0x01 
2AF8    D0 E8                     SHR         AL,0x01 
2AFA    24 01                     AND         AL,0x01 
2AFC    74 52                     JE          L$360 
2AFE    36 FF 36 06 00            PUSH        word ptr SS:AppConfig far App::config+0x6 
2B03    36 FF 36 04 00            PUSH        word ptr SS:AppConfig far App::config+0x4 
2B08    FF B4 2C 26               PUSH        word ptr 0x262c[SI] 
2B0C    FF B4 2A 26               PUSH        word ptr 0x262a[SI] 
2B10    B8 00 00                  MOV         AX,App_DATA2 
2B13    50                        PUSH        AX 
2B14    B8 2E 0C                  MOV         AX,offset L$603 
2B17    50                        PUSH        AX 
2B18    E8 00 00                  CALL        void far NetworkStatsLog( char const far *, ... ) 
2B1B    83 C4 0C                  ADD         SP,0x000c 
2B1E    EB 30                     JMP         L$360 
2B20                          L$359:
2B20    BB 01 00                  MOV         BX,0x0001 
2B23    89 F0                     MOV         AX,SI 
2B25    8C DA                     MOV         DX,DS 
2B27    0E                        PUSH        CS 
2B28    E8 00 00                  CALL        void far App::MaybeLogBulkTransferStats( bool ) 
2B2B    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
2B2F    D0 E8                     SHR         AL,0x01 
2B31    D0 E8                     SHR         AL,0x01 
2B33    24 01                     AND         AL,0x01 
2B35    74 19                     JE          L$360 
2B37    89 F8                     MOV         AX,DI 
2B39    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
2B3C    0E                        PUSH        CS 
2B3D    E8 00 00                  CALL        long far LoadTask::GetBytesDownloaded() 
2B40    52                        PUSH        DX 
2B41    50                        PUSH        AX 
2B42    B8 00 00                  MOV         AX,App_DATA2 
2B45    50                        PUSH        AX 
2B46    B8 4B 0C                  MOV         AX,offset L$604 
2B49    50                        PUSH        AX 
2B4A    E8 00 00                  CALL        void far NetworkStatsLog( char const far *, ... ) 
2B4D    83 C4 08                  ADD         SP,0x0008 
2B50                          L$360:
2B50    36 8B 1E 00 00            MOV         BX,word ptr SS:NetworkDriver far * far Platform::network 
2B55    36 A1 02 00               MOV         AX,word ptr SS:NetworkDriver far * far Platform::network+0x2 
2B59    85 C0                     TEST        AX,AX 
2B5B    75 04                     JNE         L$361 
2B5D    85 DB                     TEST        BX,BX 
2B5F    74 1C                     JE          L$364 
2B61                          L$361:
2B61    8E D8                     MOV         DS,AX 
2B63    C5 37                     LDS         SI,dword ptr [BX] 
2B65    84 C9                     TEST        CL,CL 
2B67    74 04                     JE          L$362 
2B69    B3 01                     MOV         BL,0x01 
2B6B    EB 02                     JMP         L$363 
2B6D                          L$362:
2B6D    30 DB                     XOR         BL,BL 
2B6F                          L$363:
2B6F    30 FF                     XOR         BH,BH 
2B71    36 A1 00 00               MOV         AX,word ptr SS:NetworkDriver far * far Platform::network 
2B75    36 8B 16 02 00            MOV         DX,word ptr SS:NetworkDriver far * far Platform::network+0x2 
2B7A    FF 5C 10                  CALL        dword ptr 0x10[SI] 
2B7D                          L$364:
2B7D    89 EC                     MOV         SP,BP 
2B7F    5D                        POP         BP 
2B80    5F                        POP         DI 
2B81    5E                        POP         SI 
2B82    59                        POP         CX 
2B83    CB                        RETF        

Routine Size: 298 bytes,    Routine Base: App_TEXT + 2A5A

2B84                          void far App::PumpBulkTransfer():
2B84    53                        PUSH        BX 
2B85    51                        PUSH        CX 
2B86    56                        PUSH        SI 
2B87    57                        PUSH        DI 
2B88    89 C3                     MOV         BX,AX 
2B8A    89 D1                     MOV         CX,DX 
2B8C    36 8B 36 00 00            MOV         SI,word ptr SS:NetworkDriver far * far Platform::network 
2B91    36 8B 16 02 00            MOV         DX,word ptr SS:NetworkDriver far * far Platform::network+0x2 
2B96    85 D2                     TEST        DX,DX 
2B98    75 07                     JNE         L$366 
2B9A    85 F6                     TEST        SI,SI 
2B9C    75 03                     JNE         L$366 
2B9E                          L$365:
2B9E    E9 C8 DC                  JMP         L$57 
2BA1                          L$366:
2BA1    8E DA                     MOV         DS,DX 
2BA3    C5 3C                     LDS         DI,dword ptr [SI] 
2BA5    89 F0                     MOV         AX,SI 
2BA7    FF 5D 08                  CALL        dword ptr 0x8[DI] 
2BAA    8E D9                     MOV         DS,CX 
2BAC    83 87 3A 26 01            ADD         word ptr 0x263a[BX],0x0001 
2BB1    83 97 3C 26 00            ADC         word ptr 0x263c[BX],0x0000 
2BB6    EB E6                     JMP         L$365 

Routine Size: 52 bytes,    Routine Base: App_TEXT + 2B84

2BB8                          void far App::LogZeroReadNetStats( char const far *, LoadTask far &, long unsigned far &, bool ):
2BB8    56                        PUSH        SI 
2BB9    57                        PUSH        DI 
2BBA    55                        PUSH        BP 
2BBB    89 E5                     MOV         BP,SP 
2BBD    83 EC 0C                  SUB         SP,0x000c 
2BC0    89 C7                     MOV         DI,AX 
2BC2    89 56 F8                  MOV         word ptr -0x8[BP],DX 
2BC5    89 5E F6                  MOV         word ptr -0xa[BP],BX 
2BC8    89 4E FA                  MOV         word ptr -0x6[BP],CX 
2BCB    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
2BCE    8B 76 0E                  MOV         SI,word ptr 0xe[BP] 
2BD1    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
2BD5    D0 E8                     SHR         AL,0x01 
2BD7    D0 E8                     SHR         AL,0x01 
2BD9    24 01                     AND         AL,0x01 
2BDB    75 03                     JNE         L$368 
2BDD                          L$367:
2BDD    E9 C0 00                  JMP         L$374 
2BE0                          L$368:
2BE0    9A 00 00 00 00            CALL        clock_ 
2BE5    89 C1                     MOV         CX,AX 
2BE7    89 56 FC                  MOV         word ptr -0x4[BP],DX 
2BEA    8E 5E 10                  MOV         DS,word ptr 0x10[BP] 
2BED    2B 04                     SUB         AX,word ptr [SI] 
2BEF    1B 54 02                  SBB         DX,word ptr 0x2[SI] 
2BF2    75 05                     JNE         L$369 
2BF4    3D F4 01                  CMP         AX,0x01f4 
2BF7    72 E4                     JB          L$367 
2BF9                          L$369:
2BF9    C7 46 FE 59 0C            MOV         word ptr -0x2[BP],offset L$605 
2BFE    B8 00 00                  MOV         AX,App_DATA2 
2C01    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
2C04    80 BF 00 02 01            CMP         byte ptr 0x200[BX],0x01 
2C09    75 29                     JNE         L$371 
2C0B    8B 97 02 02               MOV         DX,word ptr 0x202[BX] 
2C0F    89 56 F4                  MOV         word ptr -0xc[BP],DX 
2C12    8B 97 04 02               MOV         DX,word ptr 0x204[BX] 
2C16    85 D2                     TEST        DX,DX 
2C18    75 06                     JNE         L$370 
2C1A    83 7E F4 00               CMP         word ptr -0xc[BP],0x0000 
2C1E    74 14                     JE          L$371 
2C20                          L$370:
2C20    8B 87 02 02               MOV         AX,word ptr 0x202[BX] 
2C24    9A 00 00 00 00            CALL        char const far * far HTTPRequest::GetStatusString() 
2C29    89 46 F4                  MOV         word ptr -0xc[BP],AX 
2C2C    89 D0                     MOV         AX,DX 
2C2E    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
2C31    89 56 FE                  MOV         word ptr -0x2[BP],DX 
2C34                          L$371:
2C34    80 7E 12 00               CMP         byte ptr 0x12[BP],0x00 
2C38    74 34                     JE          L$372 
2C3A    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
2C3D    FF B5 16 24               PUSH        word ptr 0x2416[DI] 
2C41    FF B5 14 24               PUSH        word ptr 0x2414[DI] 
2C45    50                        PUSH        AX 
2C46    FF 76 FE                  PUSH        word ptr -0x2[BP] 
2C49    89 D8                     MOV         AX,BX 
2C4B    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
2C4E    0E                        PUSH        CS 
2C4F    E8 00 00                  CALL        long far LoadTask::GetBytesDownloaded() 
2C52    52                        PUSH        DX 
2C53    50                        PUSH        AX 
2C54    FF 76 FC                  PUSH        word ptr -0x4[BP] 
2C57    51                        PUSH        CX 
2C58    FF 76 FA                  PUSH        word ptr -0x6[BP] 
2C5B    FF 76 F6                  PUSH        word ptr -0xa[BP] 
2C5E    B8 00 00                  MOV         AX,App_DATA2 
2C61    50                        PUSH        AX 
2C62    B8 5F 0C                  MOV         AX,offset L$606 
2C65    50                        PUSH        AX 
2C66    E8 00 00                  CALL        void far NetworkStatsLog( char const far *, ... ) 
2C69    83 C4 18                  ADD         SP,0x0018 
2C6C    EB 27                     JMP         L$373 
2C6E                          L$372:
2C6E    50                        PUSH        AX 
2C6F    FF 76 FE                  PUSH        word ptr -0x2[BP] 
2C72    89 D8                     MOV         AX,BX 
2C74    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
2C77    0E                        PUSH        CS 
2C78    E8 00 00                  CALL        long far LoadTask::GetBytesDownloaded() 
2C7B    52                        PUSH        DX 
2C7C    50                        PUSH        AX 
2C7D    FF 76 FC                  PUSH        word ptr -0x4[BP] 
2C80    51                        PUSH        CX 
2C81    FF 76 FA                  PUSH        word ptr -0x6[BP] 
2C84    FF 76 F6                  PUSH        word ptr -0xa[BP] 
2C87    B8 00 00                  MOV         AX,App_DATA2 
2C8A    50                        PUSH        AX 
2C8B    B8 9B 0C                  MOV         AX,offset L$607 
2C8E    50                        PUSH        AX 
2C8F    E8 00 00                  CALL        void far NetworkStatsLog( char const far *, ... ) 
2C92    83 C4 14                  ADD         SP,0x0014 
2C95                          L$373:
2C95    8E 5E 10                  MOV         DS,word ptr 0x10[BP] 
2C98    89 0C                     MOV         word ptr [SI],CX 
2C9A    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
2C9D    89 44 02                  MOV         word ptr 0x2[SI],AX 
2CA0                          L$374:
2CA0    89 EC                     MOV         SP,BP 
2CA2    5D                        POP         BP 
2CA3    5F                        POP         DI 
2CA4    5E                        POP         SI 
2CA5    CA 0A 00                  RETF        0x000a 

Routine Size: 240 bytes,    Routine Base: App_TEXT + 2BB8

2CA8                          void far App::HandleEmptyRead( char const far *, LoadTask far &, long unsigned far &, bool ):
2CA8    56                        PUSH        SI 
2CA9    57                        PUSH        DI 
2CAA    55                        PUSH        BP 
2CAB    89 E5                     MOV         BP,SP 
2CAD    83 EC 06                  SUB         SP,0x0006 
2CB0    89 C6                     MOV         SI,AX 
2CB2    89 56 FE                  MOV         word ptr -0x2[BP],DX 
2CB5    89 5E FA                  MOV         word ptr -0x6[BP],BX 
2CB8    8B 7E 0A                  MOV         DI,word ptr 0xa[BP] 
2CBB    89 F8                     MOV         AX,DI 
2CBD    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
2CC0    0E                        PUSH        CS 
2CC1    E8 00 00                  CALL        bool far LoadTask::HasContent() 
2CC4    84 C0                     TEST        AL,AL 
2CC6    74 D8                     JE          L$374 
2CC8    89 F8                     MOV         AX,DI 
2CCA    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
2CCD    0E                        PUSH        CS 
2CCE    E8 00 00                  CALL        bool far LoadTask::IsDownloadComplete() 
2CD1    84 C0                     TEST        AL,AL 
2CD3    75 CB                     JNE         L$374 
2CD5    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
2CD8    8B 95 0A 02               MOV         DX,word ptr 0x20a[DI] 
2CDC    8B 9D 0C 02               MOV         BX,word ptr 0x20c[DI] 
2CE0    85 DB                     TEST        BX,BX 
2CE2    75 04                     JNE         L$375 
2CE4    85 D2                     TEST        DX,DX 
2CE6    74 0F                     JE          L$376 
2CE8                          L$375:
2CE8    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2CEB    83 84 36 26 01            ADD         word ptr 0x2636[SI],0x0001 
2CF0    83 94 38 26 00            ADC         word ptr 0x2638[SI],0x0000 
2CF5    EB A9                     JMP         L$374 
2CF7                          L$376:
2CF7    36 8B 1E 00 00            MOV         BX,word ptr SS:NetworkDriver far * far Platform::network 
2CFC    36 8B 16 02 00            MOV         DX,word ptr SS:NetworkDriver far * far Platform::network+0x2 
2D01    85 D2                     TEST        DX,DX 
2D03    75 04                     JNE         L$377 
2D05    85 DB                     TEST        BX,BX 
2D07    74 12                     JE          L$378 
2D09                          L$377:
2D09    8E DA                     MOV         DS,DX 
2D0B    8B 07                     MOV         AX,word ptr [BX] 
2D0D    89 46 FC                  MOV         word ptr -0x4[BP],AX 
2D10    8E 5F 02                  MOV         DS,word ptr 0x2[BX] 
2D13    89 D8                     MOV         AX,BX 
2D15    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
2D18    FF 5F 0C                  CALL        dword ptr 0xc[BX] 
2D1B                          L$378:
2D1B    80 7E 12 00               CMP         byte ptr 0x12[BP],0x00 
2D1F    74 04                     JE          L$379 
2D21    B2 01                     MOV         DL,0x01 
2D23    EB 02                     JMP         L$380 
2D25                          L$379:
2D25    30 D2                     XOR         DL,DL 
2D27                          L$380:
2D27    30 F6                     XOR         DH,DH 
2D29    52                        PUSH        DX 
2D2A    FF 76 10                  PUSH        word ptr 0x10[BP] 
2D2D    FF 76 0E                  PUSH        word ptr 0xe[BP] 
2D30    FF 76 0C                  PUSH        word ptr 0xc[BP] 
2D33    57                        PUSH        DI 
2D34    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
2D37    89 F0                     MOV         AX,SI 
2D39    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
2D3C    0E                        PUSH        CS 
2D3D    E8 00 00                  CALL        void far App::LogZeroReadNetStats( char const far *, LoadTask far &, long unsigned far &, bool ) 
2D40    E9 5D FF                  JMP         L$374 

Routine Size: 155 bytes,    Routine Base: App_TEXT + 2CA8

2D43                          void far App::UpdateIdleNetwork():
2D43    53                        PUSH        BX 
2D44    51                        PUSH        CX 
2D45    56                        PUSH        SI 
2D46    55                        PUSH        BP 
2D47    31 ED                     XOR         BP,BP 
2D49    89 C3                     MOV         BX,AX 
2D4B    89 D1                     MOV         CX,DX 
2D4D    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
2D51    24 01                     AND         AL,0x01 
2D53    74 03                     JE          L$382 
2D55                          L$381:
2D55    E9 84 00                  JMP         L$387 
2D58                          L$382:
2D58    8B 96 00 00               MOV         DX,word ptr NetworkDriver far * far Platform::network[BP] 
2D5C    36 A1 02 00               MOV         AX,word ptr SS:NetworkDriver far * far Platform::network+0x2 
2D60    85 C0                     TEST        AX,AX 
2D62    75 04                     JNE         L$383 
2D64    85 D2                     TEST        DX,DX 
2D66    74 ED                     JE          L$381 
2D68                          L$383:
2D68    8D 87 E0 1F               LEA         AX,0x1fe0[BX] 
2D6C    89 CA                     MOV         DX,CX 
2D6E    0E                        PUSH        CS 
2D6F    E8 00 00                  CALL        bool far LoadTask::NeedsNetworkIdle() 
2D72    84 C0                     TEST        AL,AL 
2D74    75 0E                     JNE         L$384 
2D76    8D 87 F8 21               LEA         AX,0x21f8[BX] 
2D7A    89 CA                     MOV         DX,CX 
2D7C    0E                        PUSH        CS 
2D7D    E8 00 00                  CALL        bool far LoadTask::NeedsNetworkIdle() 
2D80    84 C0                     TEST        AL,AL 
2D82    74 0F                     JE          L$385 
2D84                          L$384:
2D84    8E D9                     MOV         DS,CX 
2D86    8D B7 E4 02               LEA         SI,0x2e4[BX] 
2D8A    8B 44 02                  MOV         AX,word ptr 0x2[SI] 
2D8D    2B 04                     SUB         AX,word ptr [SI] 
2D8F    85 C0                     TEST        AX,AX 
2D91    7E 3B                     JLE         L$386 
2D93                          L$385:
2D93    8D 87 E0 1F               LEA         AX,0x1fe0[BX] 
2D97    89 CA                     MOV         DX,CX 
2D99    0E                        PUSH        CS 
2D9A    E8 00 00                  CALL        bool far LoadTask::IsBusy() 
2D9D    84 C0                     TEST        AL,AL 
2D9F    75 3B                     JNE         L$387 
2DA1    8D 87 F8 21               LEA         AX,0x21f8[BX] 
2DA5    89 CA                     MOV         DX,CX 
2DA7    0E                        PUSH        CS 
2DA8    E8 00 00                  CALL        bool far LoadTask::IsBusy() 
2DAB    84 C0                     TEST        AL,AL 
2DAD    75 2D                     JNE         L$387 
2DAF    8E D9                     MOV         DS,CX 
2DB1    8D B7 F0 12               LEA         SI,0x12f0[BX] 
2DB5    80 7C 04 05               CMP         byte ptr 0x4[SI],0x05 
2DB9    75 21                     JNE         L$387 
2DBB    80 7F 40 00               CMP         byte ptr 0x40[BX],0x00 
2DBF    74 1B                     JE          L$387 
2DC1    81 C3 E4 02               ADD         BX,0x02e4 
2DC5    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
2DC8    2B 07                     SUB         AX,word ptr [BX] 
2DCA    85 C0                     TEST        AX,AX 
2DCC    7F 0E                     JG          L$387 
2DCE                          L$386:
2DCE    C5 9E 00 00               LDS         BX,dword ptr NetworkDriver far * far Platform::network[BP] 
2DD2    C4 37                     LES         SI,dword ptr [BX] 
2DD4    89 D8                     MOV         AX,BX 
2DD6    8C DA                     MOV         DX,DS 
2DD8    26 FF 5C 0C               CALL        dword ptr ES:0xc[SI] 
2DDC                          L$387:
2DDC    5D                        POP         BP 
2DDD    E9 8A DA                  JMP         L$58 

Routine Size: 157 bytes,    Routine Base: App_TEXT + 2D43

2DE0                          void far App::MaybeLogBulkTransferStats( bool ):
2DE0    51                        PUSH        CX 
2DE1    56                        PUSH        SI 
2DE2    57                        PUSH        DI 
2DE3    55                        PUSH        BP 
2DE4    89 E5                     MOV         BP,SP 
2DE6    83 EC 18                  SUB         SP,0x0018 
2DE9    89 C6                     MOV         SI,AX 
2DEB    89 56 FE                  MOV         word ptr -0x2[BP],DX 
2DEE    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
2DF2    D0 E8                     SHR         AL,0x01 
2DF4    D0 E8                     SHR         AL,0x01 
2DF6    24 01                     AND         AL,0x01 
2DF8    75 03                     JNE         L$389 
2DFA                          L$388:
2DFA    E9 80 FD                  JMP         L$364 
2DFD                          L$389:
2DFD    9A 00 00 00 00            CALL        clock_ 
2E02    89 46 F6                  MOV         word ptr -0xa[BP],AX 
2E05    89 56 F8                  MOV         word ptr -0x8[BP],DX 
2E08    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2E0B    2B 84 26 26               SUB         AX,word ptr 0x2626[SI] 
2E0F    89 46 FA                  MOV         word ptr -0x6[BP],AX 
2E12    1B 94 28 26               SBB         DX,word ptr 0x2628[SI] 
2E16    89 56 FC                  MOV         word ptr -0x4[BP],DX 
2E19    84 DB                     TEST        BL,BL 
2E1B    75 09                     JNE         L$390 
2E1D    85 D2                     TEST        DX,DX 
2E1F    75 05                     JNE         L$390 
2E21    3D F4 01                  CMP         AX,0x01f4 
2E24    72 D4                     JB          L$388 
2E26                          L$390:
2E26    8D 84 E0 1F               LEA         AX,0x1fe0[SI] 
2E2A    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
2E2D    0E                        PUSH        CS 
2E2E    E8 00 00                  CALL        long far LoadTask::GetBytesDownloaded() 
2E31    89 46 EE                  MOV         word ptr -0x12[BP],AX 
2E34    89 D7                     MOV         DI,DX 
2E36    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2E39    2B 84 2A 26               SUB         AX,word ptr 0x262a[SI] 
2E3D    89 46 EA                  MOV         word ptr -0x16[BP],AX 
2E40    89 D0                     MOV         AX,DX 
2E42    1B 84 2C 26               SBB         AX,word ptr 0x262c[SI] 
2E46    89 46 EC                  MOV         word ptr -0x14[BP],AX 
2E49    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
2E4C    2B 84 1E 26               SUB         AX,word ptr 0x261e[SI] 
2E50    89 46 F0                  MOV         word ptr -0x10[BP],AX 
2E53    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
2E56    1B 84 20 26               SBB         AX,word ptr 0x2620[SI] 
2E5A    89 46 F2                  MOV         word ptr -0xe[BP],AX 
2E5D    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
2E60    8B 56 F2                  MOV         DX,word ptr -0xe[BP] 
2E63    BB E8 03                  MOV         BX,0x03e8 
2E66    31 C9                     XOR         CX,CX 
2E68    9A 00 00 00 00            CALL        __I4M 
2E6D    BB E8 03                  MOV         BX,0x03e8 
2E70    31 C9                     XOR         CX,CX 
2E72    9A 00 00 00 00            CALL        __I4D 
2E77    89 46 F4                  MOV         word ptr -0xc[BP],AX 
2E7A    89 56 E8                  MOV         word ptr -0x18[BP],DX 
2E7D    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
2E80    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
2E83    BB E8 03                  MOV         BX,0x03e8 
2E86    31 C9                     XOR         CX,CX 
2E88    9A 00 00 00 00            CALL        __I4M 
2E8D    BB E8 03                  MOV         BX,0x03e8 
2E90    31 C9                     XOR         CX,CX 
2E92    9A 00 00 00 00            CALL        __I4D 
2E97    36 FF 36 06 00            PUSH        word ptr SS:AppConfig far App::config+0x6 
2E9C    36 FF 36 04 00            PUSH        word ptr SS:AppConfig far App::config+0x4 
2EA1    FF B4 3C 26               PUSH        word ptr 0x263c[SI] 
2EA5    FF B4 3A 26               PUSH        word ptr 0x263a[SI] 
2EA9    FF B4 38 26               PUSH        word ptr 0x2638[SI] 
2EAD    FF B4 36 26               PUSH        word ptr 0x2636[SI] 
2EB1    FF B4 34 26               PUSH        word ptr 0x2634[SI] 
2EB5    FF B4 32 26               PUSH        word ptr 0x2632[SI] 
2EB9    FF 76 EC                  PUSH        word ptr -0x14[BP] 
2EBC    FF 76 EA                  PUSH        word ptr -0x16[BP] 
2EBF    57                        PUSH        DI 
2EC0    FF 76 EE                  PUSH        word ptr -0x12[BP] 
2EC3    52                        PUSH        DX 
2EC4    50                        PUSH        AX 
2EC5    FF 76 FC                  PUSH        word ptr -0x4[BP] 
2EC8    FF 76 FA                  PUSH        word ptr -0x6[BP] 
2ECB    FF 76 E8                  PUSH        word ptr -0x18[BP] 
2ECE    FF 76 F4                  PUSH        word ptr -0xc[BP] 
2ED1    FF 76 F2                  PUSH        word ptr -0xe[BP] 
2ED4    FF 76 F0                  PUSH        word ptr -0x10[BP] 
2ED7    B8 00 00                  MOV         AX,App_DATA2 
2EDA    50                        PUSH        AX 
2EDB    B8 CD 0C                  MOV         AX,offset L$608 
2EDE    50                        PUSH        AX 
2EDF    E8 00 00                  CALL        void far NetworkStatsLog( char const far *, ... ) 
2EE2    83 C4 2C                  ADD         SP,0x002c 
2EE5    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
2EE8    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2EEB    89 84 26 26               MOV         word ptr 0x2626[SI],AX 
2EEF    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
2EF2    89 84 28 26               MOV         word ptr 0x2628[SI],AX 
2EF6    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
2EF9    89 84 2A 26               MOV         word ptr 0x262a[SI],AX 
2EFD    89 BC 2C 26               MOV         word ptr 0x262c[SI],DI 
2F01    C7 84 32 26 00 00         MOV         word ptr 0x2632[SI],0x0000 
2F07    C7 84 34 26 00 00         MOV         word ptr 0x2634[SI],0x0000 
2F0D    C7 84 36 26 00 00         MOV         word ptr 0x2636[SI],0x0000 
2F13    C7 84 38 26 00 00         MOV         word ptr 0x2638[SI],0x0000 
2F19    C7 84 3A 26 00 00         MOV         word ptr 0x263a[SI],0x0000 
2F1F    C7 84 3C 26 00 00         MOV         word ptr 0x263c[SI],0x0000 
2F25    E9 55 FC                  JMP         L$364 

Routine Size: 328 bytes,    Routine Base: App_TEXT + 2DE0

2F28                          void far App::LogLoadTaskNetStats( char const far *, LoadTask far &, bool ):
2F28    56                        PUSH        SI 
2F29    57                        PUSH        DI 
2F2A    55                        PUSH        BP 
2F2B    89 E5                     MOV         BP,SP 
2F2D    83 EC 28                  SUB         SP,0x0028 
2F30    89 C7                     MOV         DI,AX 
2F32    89 56 FE                  MOV         word ptr -0x2[BP],DX 
2F35    89 5E DE                  MOV         word ptr -0x22[BP],BX 
2F38    89 4E E0                  MOV         word ptr -0x20[BP],CX 
2F3B    8B 76 0A                  MOV         SI,word ptr 0xa[BP] 
2F3E    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
2F42    D0 E8                     SHR         AL,0x01 
2F44    D0 E8                     SHR         AL,0x01 
2F46    24 01                     AND         AL,0x01 
2F48    75 03                     JNE         L$391 
2F4A    E9 48 02                  JMP         L$408 
2F4D                          L$391:
2F4D    89 56 E6                  MOV         word ptr -0x1a[BP],DX 
2F50    89 FB                     MOV         BX,DI 
2F52    81 C3 3E 26               ADD         BX,0x263e 
2F56    89 5E EC                  MOV         word ptr -0x14[BP],BX 
2F59    89 56 F2                  MOV         word ptr -0xe[BP],DX 
2F5C    89 FB                     MOV         BX,DI 
2F5E    81 C3 42 26               ADD         BX,0x2642 
2F62    89 5E F0                  MOV         word ptr -0x10[BP],BX 
2F65    89 56 F8                  MOV         word ptr -0x8[BP],DX 
2F68    89 FB                     MOV         BX,DI 
2F6A    81 C3 A2 26               ADD         BX,0x26a2 
2F6E    89 5E F6                  MOV         word ptr -0xa[BP],BX 
2F71    89 56 FA                  MOV         word ptr -0x6[BP],DX 
2F74    89 FB                     MOV         BX,DI 
2F76    81 C3 AA 26               ADD         BX,0x26aa 
2F7A    89 5E F4                  MOV         word ptr -0xc[BP],BX 
2F7D    8D 85 F8 21               LEA         AX,0x21f8[DI] 
2F81    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
2F84    3B 56 FE                  CMP         DX,word ptr -0x2[BP] 
2F87    75 37                     JNE         L$392 
2F89    39 C6                     CMP         SI,AX 
2F8B    75 33                     JNE         L$392 
2F8D    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
2F90    89 46 E6                  MOV         word ptr -0x1a[BP],AX 
2F93    89 FB                     MOV         BX,DI 
2F95    81 C3 40 26               ADD         BX,0x2640 
2F99    89 5E EC                  MOV         word ptr -0x14[BP],BX 
2F9C    89 46 F2                  MOV         word ptr -0xe[BP],AX 
2F9F    89 FB                     MOV         BX,DI 
2FA1    81 C3 72 26               ADD         BX,0x2672 
2FA5    89 5E F0                  MOV         word ptr -0x10[BP],BX 
2FA8    89 46 F8                  MOV         word ptr -0x8[BP],AX 
2FAB    89 FB                     MOV         BX,DI 
2FAD    81 C3 A6 26               ADD         BX,0x26a6 
2FB1    89 5E F6                  MOV         word ptr -0xa[BP],BX 
2FB4    89 46 FA                  MOV         word ptr -0x6[BP],AX 
2FB7    89 FB                     MOV         BX,DI 
2FB9    81 C3 AE 26               ADD         BX,0x26ae 
2FBD    89 5E F4                  MOV         word ptr -0xc[BP],BX 
2FC0                          L$392:
2FC0    C7 46 EE FF FF            MOV         word ptr -0x12[BP],0xffff 
2FC5    C7 46 DC 43 0D            MOV         word ptr -0x24[BP],offset L$609 
2FCA    C7 46 FC 00 00            MOV         word ptr -0x4[BP],App_DATA2 
2FCF    89 F0                     MOV         AX,SI 
2FD1    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
2FD4    0E                        PUSH        CS 
2FD5    E8 00 00                  CALL        char const far * far LoadTask::GetURL() 
2FD8    89 46 DA                  MOV         word ptr -0x26[BP],AX 
2FDB    89 56 D8                  MOV         word ptr -0x28[BP],DX 
2FDE    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
2FE1    80 BC 00 02 01            CMP         byte ptr 0x200[SI],0x01 
2FE6    75 45                     JNE         L$395 
2FE8    8B 94 02 02               MOV         DX,word ptr 0x202[SI] 
2FEC    8B 84 04 02               MOV         AX,word ptr 0x204[SI] 
2FF0    85 C0                     TEST        AX,AX 
2FF2    75 04                     JNE         L$393 
2FF4    85 D2                     TEST        DX,DX 
2FF6    74 2E                     JE          L$394 
2FF8                          L$393:
2FF8    89 D3                     MOV         BX,DX 
2FFA    8E D8                     MOV         DS,AX 
2FFC    8A 07                     MOV         AL,byte ptr [BX] 
2FFE    98                        CBW         
2FFF    89 46 EE                  MOV         word ptr -0x12[BP],AX 
3002    89 D0                     MOV         AX,DX 
3004    8C DA                     MOV         DX,DS 
3006    9A 00 00 00 00            CALL        char const far * far HTTPRequest::GetStatusString() 
300B    89 46 DC                  MOV         word ptr -0x24[BP],AX 
300E    89 56 FC                  MOV         word ptr -0x4[BP],DX 
3011    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
3014    8B 84 02 02               MOV         AX,word ptr 0x202[SI] 
3018    8B 94 04 02               MOV         DX,word ptr 0x204[SI] 
301C    40                        INC         AX 
301D    40                        INC         AX 
301E    89 46 DA                  MOV         word ptr -0x26[BP],AX 
3021    89 56 D8                  MOV         word ptr -0x28[BP],DX 
3024    EB 21                     JMP         L$397 
3026                          L$394:
3026    C7 46 DC 49 0D            MOV         word ptr -0x24[BP],offset L$610 
302B    EB 15                     JMP         L$396 
302D                          L$395:
302D    8B 94 02 02               MOV         DX,word ptr 0x202[SI] 
3031    8B 84 04 02               MOV         AX,word ptr 0x204[SI] 
3035    85 C0                     TEST        AX,AX 
3037    75 0E                     JNE         L$397 
3039    85 D2                     TEST        DX,DX 
303B    75 0A                     JNE         L$397 
303D    C7 46 DC 54 0D            MOV         word ptr -0x24[BP],offset L$611 
3042                          L$396:
3042    C7 46 FC 00 00            MOV         word ptr -0x4[BP],App_DATA2 
3047                          L$397:
3047    89 F0                     MOV         AX,SI 
3049    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
304C    0E                        PUSH        CS 
304D    E8 00 00                  CALL        long far LoadTask::GetBytesDownloaded() 
3050    89 46 E2                  MOV         word ptr -0x1e[BP],AX 
3053    89 56 EA                  MOV         word ptr -0x16[BP],DX 
3056    9A 00 00 00 00            CALL        clock_ 
305B    89 46 E4                  MOV         word ptr -0x1c[BP],AX 
305E    89 56 E8                  MOV         word ptr -0x18[BP],DX 
3061    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
3064    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
3067    8B 5E EC                  MOV         BX,word ptr -0x14[BP] 
306A    3B 07                     CMP         AX,word ptr [BX] 
306C    75 15                     JNE         L$398 
306E    8B 5E F0                  MOV         BX,word ptr -0x10[BP] 
3071    8B 4E F2                  MOV         CX,word ptr -0xe[BP] 
3074    8B 46 DC                  MOV         AX,word ptr -0x24[BP] 
3077    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
307A    9A 00 00 00 00            CALL        strcmp_ 
307F    85 C0                     TEST        AX,AX 
3081    74 02                     JE          L$399 
3083                          L$398:
3083    B0 01                     MOV         AL,0x01 
3085                          L$399:
3085    88 C4                     MOV         AH,AL 
3087    8B 56 EA                  MOV         DX,word ptr -0x16[BP] 
308A    C5 5E F6                  LDS         BX,dword ptr -0xa[BP] 
308D    3B 57 02                  CMP         DX,word ptr 0x2[BX] 
3090    75 07                     JNE         L$400 
3092    8B 56 E2                  MOV         DX,word ptr -0x1e[BP] 
3095    3B 17                     CMP         DX,word ptr [BX] 
3097    74 04                     JE          L$401 
3099                          L$400:
3099    B0 01                     MOV         AL,0x01 
309B    EB 02                     JMP         L$402 
309D                          L$401:
309D    30 C0                     XOR         AL,AL 
309F                          L$402:
309F    80 7E 0E 00               CMP         byte ptr 0xe[BP],0x00 
30A3    75 21                     JNE         L$403 
30A5    84 E4                     TEST        AH,AH 
30A7    75 1D                     JNE         L$403 
30A9    84 C0                     TEST        AL,AL 
30AB    74 2D                     JE          L$405 
30AD    8B 56 E4                  MOV         DX,word ptr -0x1c[BP] 
30B0    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
30B3    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
30B6    2B 17                     SUB         DX,word ptr [BX] 
30B8    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
30BB    1B 47 02                  SBB         AX,word ptr 0x2[BX] 
30BE    75 06                     JNE         L$403 
30C0    81 FA F4 01               CMP         DX,0x01f4 
30C4    72 14                     JB          L$405 
30C6                          L$403:
30C6    83 7E D8 00               CMP         word ptr -0x28[BP],0x0000 
30CA    75 06                     JNE         L$404 
30CC    83 7E DA 00               CMP         word ptr -0x26[BP],0x0000 
30D0    74 0B                     JE          L$406 
30D2                          L$404:
30D2    8B 46 DA                  MOV         AX,word ptr -0x26[BP] 
30D5    8B 56 D8                  MOV         DX,word ptr -0x28[BP] 
30D8    EB 09                     JMP         L$407 
30DA                          L$405:
30DA    E9 B8 00                  JMP         L$408 
30DD                          L$406:
30DD    B8 59 0D                  MOV         AX,offset L$612 
30E0    BA 00 00                  MOV         DX,App_DATA2 
30E3                          L$407:
30E3    52                        PUSH        DX 
30E4    50                        PUSH        AX 
30E5    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
30E8    FF B5 16 24               PUSH        word ptr 0x2416[DI] 
30EC    FF B5 14 24               PUSH        word ptr 0x2414[DI] 
30F0    8A 9D 10 24               MOV         BL,byte ptr 0x2410[DI] 
30F4    30 FF                     XOR         BH,BH 
30F6    53                        PUSH        BX 
30F7    89 F0                     MOV         AX,SI 
30F9    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
30FC    0E                        PUSH        CS 
30FD    E8 00 00                  CALL        bool far LoadTask::IsDownloadComplete() 
3100    30 E4                     XOR         AH,AH 
3102    50                        PUSH        AX 
3103    89 F0                     MOV         AX,SI 
3105    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
3108    0E                        PUSH        CS 
3109    E8 00 00                  CALL        bool far LoadTask::IsBusy() 
310C    88 C3                     MOV         BL,AL 
310E    53                        PUSH        BX 
310F    89 F0                     MOV         AX,SI 
3111    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
3114    0E                        PUSH        CS 
3115    E8 00 00                  CALL        bool far LoadTask::HasContent() 
3118    30 E4                     XOR         AH,AH 
311A    50                        PUSH        AX 
311B    89 F0                     MOV         AX,SI 
311D    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
3120    0E                        PUSH        CS 
3121    E8 00 00                  CALL        long far LoadTask::GetContentSize() 
3124    52                        PUSH        DX 
3125    50                        PUSH        AX 
3126    FF 76 EA                  PUSH        word ptr -0x16[BP] 
3129    FF 76 E2                  PUSH        word ptr -0x1e[BP] 
312C    FF 76 FC                  PUSH        word ptr -0x4[BP] 
312F    FF 76 DC                  PUSH        word ptr -0x24[BP] 
3132    FF 76 EE                  PUSH        word ptr -0x12[BP] 
3135    FF 76 E8                  PUSH        word ptr -0x18[BP] 
3138    FF 76 E4                  PUSH        word ptr -0x1c[BP] 
313B    FF 76 E0                  PUSH        word ptr -0x20[BP] 
313E    FF 76 DE                  PUSH        word ptr -0x22[BP] 
3141    B8 00 00                  MOV         AX,App_DATA2 
3144    50                        PUSH        AX 
3145    B8 5A 0D                  MOV         AX,offset L$613 
3148    50                        PUSH        AX 
3149    E8 00 00                  CALL        void far NetworkStatsLog( char const far *, ... ) 
314C    83 C4 2A                  ADD         SP,0x002a 
314F    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
3152    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
3155    8B 5E EC                  MOV         BX,word ptr -0x14[BP] 
3158    89 07                     MOV         word ptr [BX],AX 
315A    B8 2F 00                  MOV         AX,0x002f 
315D    50                        PUSH        AX 
315E    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
3161    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
3164    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
3167    8B 56 F2                  MOV         DX,word ptr -0xe[BP] 
316A    9A 00 00 00 00            CALL        strncpy_ 
316F    C5 5E F0                  LDS         BX,dword ptr -0x10[BP] 
3172    C6 47 2F 00               MOV         byte ptr 0x2f[BX],0x00 
3176    8B 46 E2                  MOV         AX,word ptr -0x1e[BP] 
3179    C5 5E F6                  LDS         BX,dword ptr -0xa[BP] 
317C    89 07                     MOV         word ptr [BX],AX 
317E    8B 46 EA                  MOV         AX,word ptr -0x16[BP] 
3181    89 47 02                  MOV         word ptr 0x2[BX],AX 
3184    8B 46 E4                  MOV         AX,word ptr -0x1c[BP] 
3187    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
318A    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
318D    89 07                     MOV         word ptr [BX],AX 
318F    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
3192    89 47 02                  MOV         word ptr 0x2[BX],AX 
3195                          L$408:
3195    89 EC                     MOV         SP,BP 
3197    5D                        POP         BP 
3198    5F                        POP         DI 
3199    5E                        POP         SI 
319A    CA 06 00                  RETF        0x0006 

Routine Size: 629 bytes,    Routine Base: App_TEXT + 2F28

319D                          void far App::MaybeLogLoopNetStats( bool ):
319D    51                        PUSH        CX 
319E    56                        PUSH        SI 
319F    57                        PUSH        DI 
31A0    55                        PUSH        BP 
31A1    89 E5                     MOV         BP,SP 
31A3    50                        PUSH        AX 
31A4    89 C6                     MOV         SI,AX 
31A6    89 56 FE                  MOV         word ptr -0x2[BP],DX 
31A9    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
31AD    D0 E8                     SHR         AL,0x01 
31AF    D0 E8                     SHR         AL,0x01 
31B1    24 01                     AND         AL,0x01 
31B3    75 03                     JNE         L$410 
31B5                          L$409:
31B5    E9 C5 F9                  JMP         L$364 
31B8                          L$410:
31B8    9A 00 00 00 00            CALL        clock_ 
31BD    89 C7                     MOV         DI,AX 
31BF    89 D1                     MOV         CX,DX 
31C1    84 DB                     TEST        BL,BL 
31C3    75 12                     JNE         L$411 
31C5    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
31C8    2B 84 B2 26               SUB         AX,word ptr 0x26b2[SI] 
31CC    1B 94 B4 26               SBB         DX,word ptr 0x26b4[SI] 
31D0    75 05                     JNE         L$411 
31D2    3D F4 01                  CMP         AX,0x01f4 
31D5    72 DE                     JB          L$409 
31D7                          L$411:
31D7    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
31DA    89 BC B2 26               MOV         word ptr 0x26b2[SI],DI 
31DE    89 8C B4 26               MOV         word ptr 0x26b4[SI],CX 
31E2    8A 84 12 24               MOV         AL,byte ptr 0x2412[SI] 
31E6    30 E4                     XOR         AH,AH 
31E8    50                        PUSH        AX 
31E9    FF B4 16 24               PUSH        word ptr 0x2416[SI] 
31ED    FF B4 14 24               PUSH        word ptr 0x2414[SI] 
31F1    8D 9C E4 02               LEA         BX,0x2e4[SI] 
31F5    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
31F8    2B 17                     SUB         DX,word ptr [BX] 
31FA    85 D2                     TEST        DX,DX 
31FC    7E 04                     JLE         L$412 
31FE    B0 01                     MOV         AL,0x01 
3200    EB 02                     JMP         L$413 
3202                          L$412:
3202    30 C0                     XOR         AL,AL 
3204                          L$413:
3204    30 E4                     XOR         AH,AH 
3206    50                        PUSH        AX 
3207    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
320A    8A 44 40                  MOV         AL,byte ptr 0x40[SI] 
320D    84 C0                     TEST        AL,AL 
320F    74 02                     JE          L$414 
3211    B0 01                     MOV         AL,0x01 
3213                          L$414:
3213    30 E4                     XOR         AH,AH 
3215    50                        PUSH        AX 
3216    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
3219    8D 9C F0 12               LEA         BX,0x12f0[SI] 
321D    80 7F 04 05               CMP         byte ptr 0x4[BX],0x05 
3221    75 04                     JNE         L$415 
3223    B0 01                     MOV         AL,0x01 
3225    EB 02                     JMP         L$416 
3227                          L$415:
3227    30 C0                     XOR         AL,AL 
3229                          L$416:
3229    30 E4                     XOR         AH,AH 
322B    50                        PUSH        AX 
322C    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
322F    8A 84 10 24               MOV         AL,byte ptr 0x2410[SI] 
3233    50                        PUSH        AX 
3234    8D 9C F8 21               LEA         BX,0x21f8[SI] 
3238    89 D8                     MOV         AX,BX 
323A    8C DA                     MOV         DX,DS 
323C    0E                        PUSH        CS 
323D    E8 00 00                  CALL        bool far LoadTask::HasContent() 
3240    30 E4                     XOR         AH,AH 
3242    50                        PUSH        AX 
3243    89 D8                     MOV         AX,BX 
3245    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
3248    0E                        PUSH        CS 
3249    E8 00 00                  CALL        bool far LoadTask::IsBusy() 
324C    30 E4                     XOR         AH,AH 
324E    50                        PUSH        AX 
324F    8D 9C E0 1F               LEA         BX,0x1fe0[SI] 
3253    89 D8                     MOV         AX,BX 
3255    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
3258    0E                        PUSH        CS 
3259    E8 00 00                  CALL        bool far LoadTask::HasContent() 
325C    30 E4                     XOR         AH,AH 
325E    50                        PUSH        AX 
325F    89 D8                     MOV         AX,BX 
3261    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
3264    0E                        PUSH        CS 
3265    E8 00 00                  CALL        bool far LoadTask::IsBusy() 
3268    30 E4                     XOR         AH,AH 
326A    50                        PUSH        AX 
326B    51                        PUSH        CX 
326C    57                        PUSH        DI 
326D    B8 00 00                  MOV         AX,App_DATA2 
3270    50                        PUSH        AX 
3271    B8 CD 0D                  MOV         AX,offset L$614 
3274    50                        PUSH        AX 
3275    E8 00 00                  CALL        void far NetworkStatsLog( char const far *, ... ) 
3278    83 C4 1E                  ADD         SP,0x001e 
327B    E9 FF F8                  JMP         L$364 

Routine Size: 225 bytes,    Routine Base: App_TEXT + 319D

327E                          void far App::ShowErrorPage( char const far * ):
327E    56                        PUSH        SI 
327F    57                        PUSH        DI 
3280    55                        PUSH        BP 
3281    89 E5                     MOV         BP,SP 
3283    83 EC 06                  SUB         SP,0x0006 
3286    89 C7                     MOV         DI,AX 
3288    89 D6                     MOV         SI,DX 
328A    89 5E FC                  MOV         word ptr -0x4[BP],BX 
328D    89 4E FE                  MOV         word ptr -0x2[BP],CX 
3290    0E                        PUSH        CS 
3291    E8 00 00                  CALL        void far App::StopLoad() 
3294    89 F8                     MOV         AX,DI 
3296    89 F2                     MOV         DX,SI 
3298    0E                        PUSH        CS 
3299    E8 00 00                  CALL        void far App::ResetPage() 
329C    BB 60 0E                  MOV         BX,offset L$615 
329F    B9 00 00                  MOV         CX,App_DATA2 
32A2    89 F8                     MOV         AX,DI 
32A4    89 F2                     MOV         DX,SI 
32A6    9A 00 00 00 00            CALL        void far Page::SetTitle( char const far * ) 
32AB    8D 85 E0 1F               LEA         AX,0x1fe0[DI] 
32AF    89 F2                     MOV         DX,SI 
32B1    0E                        PUSH        CS 
32B2    E8 00 00                  CALL        char const far * far LoadTask::GetURL() 
32B5    89 FB                     MOV         BX,DI 
32B7    83 C3 42                  ADD         BX,0x0042 
32BA    89 5E FA                  MOV         word ptr -0x6[BP],BX 
32BD    89 C3                     MOV         BX,AX 
32BF    89 D1                     MOV         CX,DX 
32C1    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
32C4    89 F2                     MOV         DX,SI 
32C6    9A 00 00 00 00            CALL        strcpy_ 
32CB    8D 85 22 1D               LEA         AX,0x1d22[DI] 
32CF    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
32D2    89 F1                     MOV         CX,SI 
32D4    89 F2                     MOV         DX,SI 
32D6    9A 00 00 00 00            CALL        void far AppInterface::UpdateAddressBar( URL const far & ) 
32DB    81 C7 F0 12               ADD         DI,0x12f0 
32DF    BB 66 0E                  MOV         BX,offset L$616 
32E2    B9 00 00                  MOV         CX,App_DATA2 
32E5    89 F8                     MOV         AX,DI 
32E7    89 F2                     MOV         DX,SI 
32E9    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
32EE    BB 6D 0E                  MOV         BX,offset L$617 
32F1    B9 00 00                  MOV         CX,App_DATA2 
32F4    89 F8                     MOV         AX,DI 
32F6    89 F2                     MOV         DX,SI 
32F8    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
32FD    BB 89 0E                  MOV         BX,offset L$618 
3300    B9 00 00                  MOV         CX,App_DATA2 
3303    89 F8                     MOV         AX,DI 
3305    89 F2                     MOV         DX,SI 
3307    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
330C    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
330F    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
3312    89 F8                     MOV         AX,DI 
3314    89 F2                     MOV         DX,SI 
3316    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
331B    BB 8E 0E                  MOV         BX,offset L$619 
331E                          L$417:
331E    B9 00 00                  MOV         CX,App_DATA2 
3321    89 F8                     MOV         AX,DI 
3323    89 F2                     MOV         DX,SI 
3325    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
332A    89 F8                     MOV         AX,DI 
332C    89 F2                     MOV         DX,SI 
332E    9A 00 00 00 00            CALL        void far HTMLParser::Finish() 
3333                          L$418:
3333    89 EC                     MOV         SP,BP 
3335    5D                        POP         BP 
3336    5F                        POP         DI 
3337    5E                        POP         SI 
3338    CB                        RETF        

Routine Size: 187 bytes,    Routine Base: App_TEXT + 327E

3339                          void far App::ShowNoHTTPSPage():
3339    53                        PUSH        BX 
333A    51                        PUSH        CX 
333B    56                        PUSH        SI 
333C    57                        PUSH        DI 
333D    55                        PUSH        BP 
333E    89 E5                     MOV         BP,SP 
3340    83 EC 06                  SUB         SP,0x0006 
3343    89 C7                     MOV         DI,AX 
3345    89 D6                     MOV         SI,DX 
3347    0E                        PUSH        CS 
3348    E8 00 00                  CALL        void far App::ResetPage() 
334B    BB 96 0E                  MOV         BX,offset L$620 
334E    B9 00 00                  MOV         CX,App_DATA2 
3351    89 F8                     MOV         AX,DI 
3353    89 F2                     MOV         DX,SI 
3355    9A 00 00 00 00            CALL        void far Page::SetTitle( char const far * ) 
335A    89 F8                     MOV         AX,DI 
335C    05 E0 1F                  ADD         AX,0x1fe0 
335F    89 46 FE                  MOV         word ptr -0x2[BP],AX 
3362    89 F2                     MOV         DX,SI 
3364    0E                        PUSH        CS 
3365    E8 00 00                  CALL        char const far * far LoadTask::GetURL() 
3368    89 FB                     MOV         BX,DI 
336A    83 C3 42                  ADD         BX,0x0042 
336D    89 5E FC                  MOV         word ptr -0x4[BP],BX 
3370    89 C3                     MOV         BX,AX 
3372    89 D1                     MOV         CX,DX 
3374    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
3377    89 F2                     MOV         DX,SI 
3379    9A 00 00 00 00            CALL        strcpy_ 
337E    8D 85 22 1D               LEA         AX,0x1d22[DI] 
3382    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
3385    89 F1                     MOV         CX,SI 
3387    89 F2                     MOV         DX,SI 
3389    9A 00 00 00 00            CALL        void far AppInterface::UpdateAddressBar( URL const far & ) 
338E    89 F8                     MOV         AX,DI 
3390    89 F2                     MOV         DX,SI 
3392    0E                        PUSH        CS 
3393    E8 00 00                  CALL        void far App::StopLoad() 
3396    36 8B 1E 00 00            MOV         BX,word ptr SS:char const far * far frogFindURL 
339B    36 8B 0E 02 00            MOV         CX,word ptr SS:char const far * far frogFindURL+0x2 
33A0    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
33A3    89 F2                     MOV         DX,SI 
33A5    9A 00 00 00 00            CALL        strcpy_ 
33AA    B8 E1 01                  MOV         AX,0x01e1 
33AD    50                        PUSH        AX 
33AE    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
33B1    89 F2                     MOV         DX,SI 
33B3    0E                        PUSH        CS 
33B4    E8 00 00                  CALL        char const far * far LoadTask::GetURL() 
33B7    89 FB                     MOV         BX,DI 
33B9    83 C3 61                  ADD         BX,0x0061 
33BC    89 5E FA                  MOV         word ptr -0x6[BP],BX 
33BF    89 C3                     MOV         BX,AX 
33C1    89 D1                     MOV         CX,DX 
33C3    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
33C6    89 F2                     MOV         DX,SI 
33C8    9A 00 00 00 00            CALL        strncpy_ 
33CD    81 C7 F0 12               ADD         DI,0x12f0 
33D1    BB A8 0E                  MOV         BX,offset L$621 
33D4    B9 00 00                  MOV         CX,App_DATA2 
33D7    89 F8                     MOV         AX,DI 
33D9    89 F2                     MOV         DX,SI 
33DB    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
33E0    BB AF 0E                  MOV         BX,offset L$622 
33E3    B9 00 00                  MOV         CX,App_DATA2 
33E6    89 F8                     MOV         AX,DI 
33E8    89 F2                     MOV         DX,SI 
33EA    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
33EF    BB CA 0E                  MOV         BX,offset L$623 
33F2    B9 00 00                  MOV         CX,App_DATA2 
33F5    89 F8                     MOV         AX,DI 
33F7    89 F2                     MOV         DX,SI 
33F9    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
33FE    BB CF 0E                  MOV         BX,offset L$624 
3401    B9 00 00                  MOV         CX,App_DATA2 
3404    89 F8                     MOV         AX,DI 
3406    89 F2                     MOV         DX,SI 
3408    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
340D    BB FE 0E                  MOV         BX,offset L$625 
3410    B9 00 00                  MOV         CX,App_DATA2 
3413    89 F8                     MOV         AX,DI 
3415    89 F2                     MOV         DX,SI 
3417    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
341C    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
341F    89 F1                     MOV         CX,SI 
3421    89 F8                     MOV         AX,DI 
3423    89 F2                     MOV         DX,SI 
3425    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
342A    BB 08 0F                  MOV         BX,offset L$626 
342D    B9 00 00                  MOV         CX,App_DATA2 
3430    89 F8                     MOV         AX,DI 
3432    89 F2                     MOV         DX,SI 
3434    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
3439    BB 2B 0F                  MOV         BX,offset L$627 
343C    B9 00 00                  MOV         CX,App_DATA2 
343F    89 F8                     MOV         AX,DI 
3441    89 F2                     MOV         DX,SI 
3443    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
3448    89 F8                     MOV         AX,DI 
344A    89 F2                     MOV         DX,SI 
344C    9A 00 00 00 00            CALL        void far HTMLParser::Finish() 
3451    E9 12 D4                  JMP         L$55 

Routine Size: 283 bytes,    Routine Base: App_TEXT + 3339

3454                          void far App::PreviousPage():
3454    53                        PUSH        BX 
3455    56                        PUSH        SI 
3456    89 C6                     MOV         SI,AX 
3458    8E DA                     MOV         DS,DX 
345A    05 19 24                  ADD         AX,0x2419 
345D    3B 84 1A 26               CMP         AX,word ptr 0x261a[SI] 
3461    73 2F                     JAE         L$421 
3463    8D 84 19 24               LEA         AX,0x2419[SI] 
3467                          L$419:
3467    FF 8C 1A 26               DEC         word ptr 0x261a[SI] 
346B    3B 84 1A 26               CMP         AX,word ptr 0x261a[SI] 
346F    73 0B                     JAE         L$420 
3471    C4 9C 1A 26               LES         BX,dword ptr 0x261a[SI] 
3475    26 80 7F FF 00            CMP         byte ptr ES:-0x1[BX],0x00 
347A    75 EB                     JNE         L$419 
347C                          L$420:
347C    31 C0                     XOR         AX,AX 
347E    50                        PUSH        AX 
347F    50                        PUSH        AX 
3480    FF B4 1C 26               PUSH        word ptr 0x261c[SI] 
3484    FF B4 1A 26               PUSH        word ptr 0x261a[SI] 
3488    31 DB                     XOR         BX,BX 
348A    89 F0                     MOV         AX,SI 
348C    8C DA                     MOV         DX,DS 
348E    0E                        PUSH        CS 
348F    E8 00 00                  CALL        void far App::RequestNewPage( HTTPRequest::RequestType, char const far *, HTTPOptions far * ) 
3492                          L$421:
3492    5E                        POP         SI 
3493    5B                        POP         BX 
3494    CB                        RETF        

Routine Size: 65 bytes,    Routine Base: App_TEXT + 3454

3495                          void far App::NextPage():
3495    53                        PUSH        BX 
3496    51                        PUSH        CX 
3497    56                        PUSH        SI 
3498    89 C6                     MOV         SI,AX 
349A    89 D1                     MOV         CX,DX 
349C    8E DA                     MOV         DS,DX 
349E    C5 9C 1A 26               LDS         BX,dword ptr 0x261a[SI] 
34A2    80 3F 00                  CMP         byte ptr [BX],0x00 
34A5    75 03                     JNE         L$423 
34A7                          L$422:
34A7    E9 C0 D3                  JMP         L$58 
34AA                          L$423:
34AA    89 D8                     MOV         AX,BX 
34AC    8C DA                     MOV         DX,DS 
34AE    9A 00 00 00 00            CALL        strlen_ 
34B3    8E D9                     MOV         DS,CX 
34B5    C5 94 1A 26               LDS         DX,dword ptr 0x261a[SI] 
34B9    89 C3                     MOV         BX,AX 
34BB    01 D3                     ADD         BX,DX 
34BD    1E                        PUSH        DS 
34BE    07                        POP         ES 
34BF    43                        INC         BX 
34C0    8D 84 19 26               LEA         AX,0x2619[SI] 
34C4    39 C3                     CMP         BX,AX 
34C6    73 DF                     JAE         L$422 
34C8    80 3F 00                  CMP         byte ptr [BX],0x00 
34CB    74 DA                     JE          L$422 
34CD    8E C1                     MOV         ES,CX 
34CF    26 89 9C 1A 26            MOV         word ptr ES:0x261a[SI],BX 
34D4    26 8C 9C 1C 26            MOV         word ptr ES:0x261c[SI],DS 
34D9    31 C0                     XOR         AX,AX 
34DB    50                        PUSH        AX 
34DC    50                        PUSH        AX 
34DD    8E D9                     MOV         DS,CX 
34DF    FF B4 1C 26               PUSH        word ptr 0x261c[SI] 
34E3    FF B4 1A 26               PUSH        word ptr 0x261a[SI] 
34E7    31 DB                     XOR         BX,BX 
34E9    89 F0                     MOV         AX,SI 
34EB    89 CA                     MOV         DX,CX 
34ED    0E                        PUSH        CS 
34EE    E8 00 00                  CALL        void far App::RequestNewPage( HTTPRequest::RequestType, char const far *, HTTPOptions far * ) 
34F1    EB B4                     JMP         L$422 

Routine Size: 94 bytes,    Routine Base: App_TEXT + 3495

34F3                          void far App::ReloadPage():
34F3    53                        PUSH        BX 
34F4    56                        PUSH        SI 
34F5    89 C6                     MOV         SI,AX 
34F7    8E DA                     MOV         DS,DX 
34F9    C4 9C 1A 26               LES         BX,dword ptr 0x261a[SI] 
34FD    26 80 3F 00               CMP         byte ptr ES:[BX],0x00 
3501    74 0E                     JE          L$424 
3503    31 C0                     XOR         AX,AX 
3505    50                        PUSH        AX 
3506    50                        PUSH        AX 
3507    06                        PUSH        ES 
3508    53                        PUSH        BX 
3509    31 DB                     XOR         BX,BX 
350B    89 F0                     MOV         AX,SI 
350D    0E                        PUSH        CS 
350E    E8 00 00                  CALL        void far App::RequestNewPage( HTTPRequest::RequestType, char const far *, HTTPOptions far * ) 
3511                          L$424:
3511    5E                        POP         SI 
3512    5B                        POP         BX 
3513    CB                        RETF        

Routine Size: 33 bytes,    Routine Base: App_TEXT + 34F3

3514                          void far App::LoadImageNodeContent( Node far * ):
3514    56                        PUSH        SI 
3515    57                        PUSH        DI 
3516    55                        PUSH        BP 
3517    89 E5                     MOV         BP,SP 
3519    50                        PUSH        AX 
351A    50                        PUSH        AX 
351B    89 C6                     MOV         SI,AX 
351D    8E DA                     MOV         DS,DX 
351F    89 DA                     MOV         DX,BX 
3521    8B 9C 14 24               MOV         BX,word ptr 0x2414[SI] 
3525    8B 84 16 24               MOV         AX,word ptr 0x2416[SI] 
3529    85 C0                     TEST        AX,AX 
352B    75 04                     JNE         L$425 
352D    85 DB                     TEST        BX,BX 
352F    74 1A                     JE          L$428 
3531                          L$425:
3531    8B 84 5A 02               MOV         AX,word ptr 0x25a[SI] 
3535    8B 9C 5C 02               MOV         BX,word ptr 0x25c[SI] 
3539    39 D9                     CMP         CX,BX 
353B    74 03                     JE          L$427 
353D                          L$426:
353D    E9 F3 FD                  JMP         L$418 
3540                          L$427:
3540    39 C2                     CMP         DX,AX 
3542    75 F9                     JNE         L$426 
3544    C6 84 13 24 01            MOV         byte ptr 0x2413[SI],0x01 
3549    EB F2                     JMP         L$426 
354B                          L$428:
354B    89 94 14 24               MOV         word ptr 0x2414[SI],DX 
354F    89 8C 16 24               MOV         word ptr 0x2416[SI],CX 
3553    8E C1                     MOV         ES,CX 
3555    89 D3                     MOV         BX,DX 
3557    26 8A 47 02               MOV         AL,byte ptr ES:0x2[BX] 
355B    24 7F                     AND         AL,0x7f 
355D    34 C0                     XOR         AL,0xc0 
355F    04 40                     ADD         AL,0x40 
3561    98                        CBW         
3562    89 C3                     MOV         BX,AX 
3564    D1 E3                     SHL         BX,0x01 
3566    D1 E3                     SHL         BX,0x01 
3568    36 C4 BF 00 00            LES         DI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
356D    26 8B 1D                  MOV         BX,word ptr ES:[DI] 
3570    89 5E FC                  MOV         word ptr -0x4[BP],BX 
3573    26 8B 45 02               MOV         AX,word ptr ES:0x2[DI] 
3577    89 46 FE                  MOV         word ptr -0x2[BP],AX 
357A    8D 84 F8 21               LEA         AX,0x21f8[SI] 
357E    1E                        PUSH        DS 
357F    50                        PUSH        AX 
3580    89 D3                     MOV         BX,DX 
3582    89 F8                     MOV         AX,DI 
3584    8C C2                     MOV         DX,ES 
3586    C5 76 FC                  LDS         SI,dword ptr -0x4[BP] 
3589    FF 5C 20                  CALL        dword ptr 0x20[SI] 
358C    EB AF                     JMP         L$426 

Routine Size: 122 bytes,    Routine Base: App_TEXT + 3514

358E                          void far VideoDriver::InvertVideoOutput():
358E    53                        PUSH        BX 
358F    51                        PUSH        CX 
3590    56                        PUSH        SI 
3591    57                        PUSH        DI 
3592    55                        PUSH        BP 
3593    89 E5                     MOV         BP,SP 
3595    83 EC 10                  SUB         SP,0x0010 
3598    89 C3                     MOV         BX,AX 
359A    89 D1                     MOV         CX,DX 
359C    8E DA                     MOV         DS,DX 
359E    C5 77 04                  LDS         SI,dword ptr 0x4[BX] 
35A1    80 7C 08 00               CMP         byte ptr 0x8[SI],0x00 
35A5    74 03                     JE          L$429 
35A7    E9 BC D2                  JMP         L$55 
35AA                          L$429:
35AA    36 A0 00 00               MOV         AL,byte ptr SS:AppConfig far App::config 
35AE    D0 E8                     SHR         AL,0x01 
35B0    D0 E8                     SHR         AL,0x01 
35B2    24 01                     AND         AL,0x01 
35B4    75 04                     JNE         L$430 
35B6    B0 01                     MOV         AL,0x01 
35B8    EB 02                     JMP         L$431 
35BA                          L$430:
35BA    30 C0                     XOR         AL,AL 
35BC                          L$431:
35BC    24 01                     AND         AL,0x01 
35BE    36 80 26 00 00 FB         AND         byte ptr SS:AppConfig far App::config,0xfb 
35C4    D0 E0                     SHL         AL,0x01 
35C6    D0 E0                     SHL         AL,0x01 
35C8    36 08 06 00 00            OR          byte ptr SS:AppConfig far App::config,AL 
35CD    8E D9                     MOV         DS,CX 
35CF    8B 77 04                  MOV         SI,word ptr 0x4[BX] 
35D2    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
35D5    8B 3F                     MOV         DI,word ptr [BX] 
35D7    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
35DA    89 76 F0                  MOV         word ptr -0x10[BP],SI 
35DD    89 46 F2                  MOV         word ptr -0xe[BP],AX 
35E0    31 C0                     XOR         AX,AX 
35E2    89 46 F4                  MOV         word ptr -0xc[BP],AX 
35E5    89 46 F6                  MOV         word ptr -0xa[BP],AX 
35E8    89 7E F8                  MOV         word ptr -0x8[BP],DI 
35EB    89 56 FA                  MOV         word ptr -0x6[BP],DX 
35EE    89 46 FC                  MOV         word ptr -0x4[BP],AX 
35F1    89 46 FE                  MOV         word ptr -0x2[BP],AX 
35F4    36 C5 36 00 00            LDS         SI,dword ptr SS:InputDriver far * far Platform::input 
35F9    C4 3C                     LES         DI,dword ptr [SI] 
35FB    89 F0                     MOV         AX,SI 
35FD    8C DA                     MOV         DX,DS 
35FF    26 FF 5D 0C               CALL        dword ptr ES:0xc[DI] 
3603    C5 76 F0                  LDS         SI,dword ptr -0x10[BP] 
3606    8B 74 0A                  MOV         SI,word ptr 0xa[SI] 
3609    8B 7E F0                  MOV         DI,word ptr -0x10[BP] 
360C    8E 5D 0C                  MOV         DS,word ptr 0xc[DI] 
360F    8E C1                     MOV         ES,CX 
3611    26 FF 77 02               PUSH        word ptr ES:0x2[BX] 
3615    26 FF 37                  PUSH        word ptr ES:[BX] 
3618    31 C0                     XOR         AX,AX 
361A    50                        PUSH        AX 
361B    50                        PUSH        AX 
361C    8C D1                     MOV         CX,SS 
361E    8D 5E F0                  LEA         BX,-0x10[BP] 
3621    89 F8                     MOV         AX,DI 
3623    8B 56 F2                  MOV         DX,word ptr -0xe[BP] 
3626    FF 5C 10                  CALL        dword ptr 0x10[SI] 
3629    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
362E    C4 37                     LES         SI,dword ptr [BX] 
3630    89 D8                     MOV         AX,BX 
3632    8C DA                     MOV         DX,DS 
3634    26 FF 5C 10               CALL        dword ptr ES:0x10[SI] 
3638    E9 2B D2                  JMP         L$55 

Routine Size: 173 bytes,    Routine Base: App_TEXT + 358E

363B                          void far App::ShowDownloadProgressPage( char const far * ):
363B    56                        PUSH        SI 
363C    57                        PUSH        DI 
363D    55                        PUSH        BP 
363E    89 E5                     MOV         BP,SP 
3640    50                        PUSH        AX 
3641    50                        PUSH        AX 
3642    50                        PUSH        AX 
3643    89 D6                     MOV         SI,DX 
3645    89 5E FC                  MOV         word ptr -0x4[BP],BX 
3648    89 4E FE                  MOV         word ptr -0x2[BP],CX 
364B    0E                        PUSH        CS 
364C    E8 00 00                  CALL        void far App::ResetPage() 
364F    8B 7E FA                  MOV         DI,word ptr -0x6[BP] 
3652    81 C7 F0 12               ADD         DI,0x12f0 
3656    BB 33 0F                  MOV         BX,offset L$628 
3659    B9 00 00                  MOV         CX,App_DATA2 
365C    89 F8                     MOV         AX,DI 
365E    89 F2                     MOV         DX,SI 
3660    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
3665    BB 48 0F                  MOV         BX,offset L$629 
3668    B9 00 00                  MOV         CX,App_DATA2 
366B    89 F8                     MOV         AX,DI 
366D    89 F2                     MOV         DX,SI 
366F    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
3674    BB 5D 0F                  MOV         BX,offset L$630 
3677    B9 00 00                  MOV         CX,App_DATA2 
367A    89 F8                     MOV         AX,DI 
367C    89 F2                     MOV         DX,SI 
367E    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
3683    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
3686    83 C3 42                  ADD         BX,0x0042 
3689    89 F1                     MOV         CX,SI 
368B    89 F8                     MOV         AX,DI 
368D    89 F2                     MOV         DX,SI 
368F    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
3694    BB 62 0F                  MOV         BX,offset L$631 
3697    B9 00 00                  MOV         CX,App_DATA2 
369A    89 F8                     MOV         AX,DI 
369C    89 F2                     MOV         DX,SI 
369E    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
36A3    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
36A6    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
36A9    89 F8                     MOV         AX,DI 
36AB    89 F2                     MOV         DX,SI 
36AD    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
36B2    BB 6B 0F                  MOV         BX,offset L$632 
36B5    B9 00 00                  MOV         CX,App_DATA2 
36B8    89 F8                     MOV         AX,DI 
36BA    89 F2                     MOV         DX,SI 
36BC    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
36C1    BB 70 0F                  MOV         BX,offset L$633 
36C4    B9 00 00                  MOV         CX,App_DATA2 
36C7    89 F8                     MOV         AX,DI 
36C9    89 F2                     MOV         DX,SI 
36CB    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
36D0    BB 8A 0F                  MOV         BX,offset L$634 
36D3    B9 00 00                  MOV         CX,App_DATA2 
36D6    89 F8                     MOV         AX,DI 
36D8    89 F2                     MOV         DX,SI 
36DA    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
36DF    BB B0 0F                  MOV         BX,offset L$635 
36E2    B9 00 00                  MOV         CX,App_DATA2 
36E5    89 F8                     MOV         AX,DI 
36E7    89 F2                     MOV         DX,SI 
36E9    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
36EE    BB B8 0F                  MOV         BX,offset L$636 
36F1    E9 2A FC                  JMP         L$417 

Routine Size: 185 bytes,    Routine Base: App_TEXT + 363B

36F4                          void far App::ShowDownloadDialogPage():
36F4    53                        PUSH        BX 
36F5    51                        PUSH        CX 
36F6    56                        PUSH        SI 
36F7    57                        PUSH        DI 
36F8    55                        PUSH        BP 
36F9    89 E5                     MOV         BP,SP 
36FB    81 EC C2 00               SUB         SP,0x00c2 
36FF    50                        PUSH        AX 
3700    52                        PUSH        DX 
3701    81 ED 80 00               SUB         BP,0x0080 
3705    89 C6                     MOV         SI,AX 
3707    81 C6 F0 12               ADD         SI,0x12f0 
370B    BB D0 0F                  MOV         BX,offset L$637 
370E    B9 00 00                  MOV         CX,App_DATA2 
3711    89 F0                     MOV         AX,SI 
3713    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
3718    BB E5 0F                  MOV         BX,offset L$638 
371B    B9 00 00                  MOV         CX,App_DATA2 
371E    89 F0                     MOV         AX,SI 
3720    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
3723    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
3728    BB 11 10                  MOV         BX,offset L$639 
372B    B9 00 00                  MOV         CX,App_DATA2 
372E    89 F0                     MOV         AX,SI 
3730    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
3733    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
3738    8B 7E BC                  MOV         DI,word ptr -0x44[BP] 
373B    81 C7 E0 1F               ADD         DI,0x1fe0 
373F    89 FB                     MOV         BX,DI 
3741    8B 4E BA                  MOV         CX,word ptr -0x46[BP] 
3744    89 F0                     MOV         AX,SI 
3746    89 CA                     MOV         DX,CX 
3748    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
374D    BB 16 10                  MOV         BX,offset L$640 
3750    B9 00 00                  MOV         CX,App_DATA2 
3753    89 F0                     MOV         AX,SI 
3755    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
3758    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
375D    89 F8                     MOV         AX,DI 
375F    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
3762    0E                        PUSH        CS 
3763    E8 00 00                  CALL        char const far * far LoadTask::GetContentType() 
3766    89 C3                     MOV         BX,AX 
3768    89 D1                     MOV         CX,DX 
376A    89 F0                     MOV         AX,SI 
376C    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
376F    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
3774    8E 5E BA                  MOV         DS,word ptr -0x46[BP] 
3777    8B 7E BC                  MOV         DI,word ptr -0x44[BP] 
377A    8B BD E2 21               MOV         DI,word ptr 0x21e2[DI] 
377E    8B 5E BC                  MOV         BX,word ptr -0x44[BP] 
3781    8E 9F E4 21               MOV         DS,word ptr 0x21e4[BX] 
3785    8B 85 96 08               MOV         AX,word ptr 0x896[DI] 
3789    89 46 7E                  MOV         word ptr 0x7e[BP],AX 
378C    8B BD 98 08               MOV         DI,word ptr 0x898[DI] 
3790    09 F8                     OR          AX,DI 
3792    74 52                     JE          L$435 
3794    BB 2C 10                  MOV         BX,offset L$641 
3797    B9 00 00                  MOV         CX,App_DATA2 
379A    89 F0                     MOV         AX,SI 
379C    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
379F    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
37A4    85 FF                     TEST        DI,DI 
37A6    7C 09                     JL          L$432 
37A8    75 14                     JNE         L$433 
37AA    81 7E 7E E8 03            CMP         word ptr 0x7e[BP],0x03e8 
37AF    73 0D                     JAE         L$433 
37B1                          L$432:
37B1    57                        PUSH        DI 
37B2    FF 76 7E                  PUSH        word ptr 0x7e[BP] 
37B5    B8 00 00                  MOV         AX,App_DATA2 
37B8    50                        PUSH        AX 
37B9    B8 37 10                  MOV         AX,offset L$642 
37BC    EB 43                     JMP         L$437 
37BE                          L$433:
37BE    83 FF 0F                  CMP         DI,0x000f 
37C1    7C 09                     JL          L$434 
37C3    75 23                     JNE         L$436 
37C5    81 7E 7E 40 42            CMP         word ptr 0x7e[BP],0x4240 
37CA    73 1C                     JAE         L$436 
37CC                          L$434:
37CC    8B 46 7E                  MOV         AX,word ptr 0x7e[BP] 
37CF    89 FA                     MOV         DX,DI 
37D1    BB E8 03                  MOV         BX,0x03e8 
37D4    31 C9                     XOR         CX,CX 
37D6    9A 00 00 00 00            CALL        __I4D 
37DB    52                        PUSH        DX 
37DC    50                        PUSH        AX 
37DD    B8 00 00                  MOV         AX,App_DATA2 
37E0    50                        PUSH        AX 
37E1    B8 40 10                  MOV         AX,offset L$643 
37E4    EB 1B                     JMP         L$437 
37E6                          L$435:
37E6    EB 3E                     JMP         L$438 
37E8                          L$436:
37E8    8B 46 7E                  MOV         AX,word ptr 0x7e[BP] 
37EB    89 FA                     MOV         DX,DI 
37ED    BB 40 42                  MOV         BX,0x4240 
37F0    B9 0F 00                  MOV         CX,0x000f 
37F3    9A 00 00 00 00            CALL        __I4D 
37F8    52                        PUSH        DX 
37F9    50                        PUSH        AX 
37FA    B8 00 00                  MOV         AX,App_DATA2 
37FD    50                        PUSH        AX 
37FE    B8 46 10                  MOV         AX,offset L$644 
3801                          L$437:
3801    50                        PUSH        AX 
3802    B8 20 00                  MOV         AX,0x0020 
3805    50                        PUSH        AX 
3806    8D 56 4E                  LEA         DX,0x4e[BP] 
3809    16                        PUSH        SS 
380A    52                        PUSH        DX 
380B    9A 00 00 00 00            CALL        snprintf_ 
3810    83 C4 0E                  ADD         SP,0x000e 
3813    8B 46 BC                  MOV         AX,word ptr -0x44[BP] 
3816    05 F0 12                  ADD         AX,0x12f0 
3819    8C D1                     MOV         CX,SS 
381B    8D 5E 4E                  LEA         BX,0x4e[BP] 
381E    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
3821    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
3826                          L$438:
3826    8B 4E BA                  MOV         CX,word ptr -0x46[BP] 
3829    8B 46 BC                  MOV         AX,word ptr -0x44[BP] 
382C    05 E0 1F                  ADD         AX,0x1fe0 
382F                          L$439:
382F    89 46 7C                  MOV         word ptr 0x7c[BP],AX 
3832    BB 2F 00                  MOV         BX,0x002f 
3835    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
3838    89 CA                     MOV         DX,CX 
383A    9A 00 00 00 00            CALL        strchr_ 
383F    85 D2                     TEST        DX,DX 
3841    75 04                     JNE         L$440 
3843    85 C0                     TEST        AX,AX 
3845    74 05                     JE          L$441 
3847                          L$440:
3847    89 D1                     MOV         CX,DX 
3849    40                        INC         AX 
384A    EB E3                     JMP         L$439 
384C                          L$441:
384C    31 F6                     XOR         SI,SI 
384E    31 D2                     XOR         DX,DX 
3850    8E D9                     MOV         DS,CX 
3852    EB 0C                     JMP         L$443 
3854                          L$442:
3854    89 D7                     MOV         DI,DX 
3856    88 43 6E                  MOV         byte ptr 0x6e[BP+DI],AL 
3859    46                        INC         SI 
385A    42                        INC         DX 
385B    83 FA 08                  CMP         DX,0x0008 
385E    7D 0F                     JGE         L$444 
3860                          L$443:
3860    8B 7E 7C                  MOV         DI,word ptr 0x7c[BP] 
3863    01 D7                     ADD         DI,DX 
3865    8A 05                     MOV         AL,byte ptr [DI] 
3867    84 C0                     TEST        AL,AL 
3869    74 04                     JE          L$444 
386B    3C 2E                     CMP         AL,0x2e 
386D    75 E5                     JNE         L$442 
386F                          L$444:
386F    BB 2E 00                  MOV         BX,0x002e 
3872    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
3875    89 CA                     MOV         DX,CX 
3877    9A 00 00 00 00            CALL        strchr_ 
387C    89 C3                     MOV         BX,AX 
387E    8E C2                     MOV         ES,DX 
3880    85 D2                     TEST        DX,DX 
3882    75 04                     JNE         L$445 
3884    85 C0                     TEST        AX,AX 
3886    74 14                     JE          L$447 
3888                          L$445:
3888    31 C0                     XOR         AX,AX 
388A    06                        PUSH        ES 
388B    1F                        POP         DS 
388C                          L$446:
388C    89 DF                     MOV         DI,BX 
388E    01 C7                     ADD         DI,AX 
3890    8A 15                     MOV         DL,byte ptr [DI] 
3892    88 52 6E                  MOV         byte ptr 0x6e[BP+SI],DL 
3895    46                        INC         SI 
3896    40                        INC         AX 
3897    3D 04 00                  CMP         AX,0x0004 
389A    7C F0                     JL          L$446 
389C                          L$447:
389C    C6 42 6E 00               MOV         byte ptr 0x6e[BP+SI],0x00 
38A0    8B 76 BC                  MOV         SI,word ptr -0x44[BP] 
38A3    81 C6 F0 12               ADD         SI,0x12f0 
38A7    BB 4C 10                  MOV         BX,offset L$645 
38AA    B9 00 00                  MOV         CX,App_DATA2 
38AD    89 F0                     MOV         AX,SI 
38AF    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
38B2    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
38B7    BB 55 10                  MOV         BX,offset L$646 
38BA    B9 00 00                  MOV         CX,App_DATA2 
38BD    89 F0                     MOV         AX,SI 
38BF    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
38C2    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
38C7    BB 71 10                  MOV         BX,offset L$647 
38CA    B9 00 00                  MOV         CX,App_DATA2 
38CD    89 F0                     MOV         AX,SI 
38CF    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
38D2    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
38D7    BB 90 00                  MOV         BX,0x0090 
38DA    8C D2                     MOV         DX,SS 
38DC    8D 46 BE                  LEA         AX,-0x42[BP] 
38DF    9A 00 00 00 00            CALL        getcwd_ 
38E4    85 D2                     TEST        DX,DX 
38E6    75 2C                     JNE         L$448 
38E8    85 C0                     TEST        AX,AX 
38EA    75 28                     JNE         L$448 
38EC    BB A4 10                  MOV         BX,offset L$648 
38EF    B9 00 00                  MOV         CX,App_DATA2 
38F2    89 F0                     MOV         AX,SI 
38F4    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
38F7    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
38FC    9A 00 00 00 00            CALL        __get_errno_ptr_ 
3901    89 C7                     MOV         DI,AX 
3903    8E DA                     MOV         DS,DX 
3905    8B 05                     MOV         AX,word ptr [DI] 
3907    9A 00 00 00 00            CALL        strerror_ 
390C    89 C3                     MOV         BX,AX 
390E    89 D1                     MOV         CX,DX 
3910    89 F0                     MOV         AX,SI 
3912    EB 3C                     JMP         L$450 
3914                          L$448:
3914    8C D1                     MOV         CX,SS 
3916    8D 5E BE                  LEA         BX,-0x42[BP] 
3919    89 F0                     MOV         AX,SI 
391B    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
391E    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
3923    8C D2                     MOV         DX,SS 
3925    8D 46 BE                  LEA         AX,-0x42[BP] 
3928    9A 00 00 00 00            CALL        strlen_ 
392D    89 C7                     MOV         DI,AX 
392F    80 7B BD 5C               CMP         byte ptr -0x43[BP+DI],0x5c 
3933    74 10                     JE          L$449 
3935    BB BD 10                  MOV         BX,offset L$649 
3938    B9 00 00                  MOV         CX,App_DATA2 
393B    89 F0                     MOV         AX,SI 
393D    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
3940    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
3945                          L$449:
3945    8B 46 BC                  MOV         AX,word ptr -0x44[BP] 
3948    05 F0 12                  ADD         AX,0x12f0 
394B    8C D1                     MOV         CX,SS 
394D    8D 5E 6E                  LEA         BX,0x6e[BP] 
3950                          L$450:
3950    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
3953    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
3958    8B 76 BC                  MOV         SI,word ptr -0x44[BP] 
395B    81 C6 F0 12               ADD         SI,0x12f0 
395F    BB BF 10                  MOV         BX,offset L$650 
3962    B9 00 00                  MOV         CX,App_DATA2 
3965    89 F0                     MOV         AX,SI 
3967    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
396A    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
396F    BB C7 10                  MOV         BX,offset L$651 
3972    B9 00 00                  MOV         CX,App_DATA2 
3975    89 F0                     MOV         AX,SI 
3977    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
397A    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
397F    BB CC 10                  MOV         BX,offset L$652 
3982    B9 00 00                  MOV         CX,App_DATA2 
3985    89 F0                     MOV         AX,SI 
3987    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
398A    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
398F    BB F4 10                  MOV         BX,offset L$653 
3992    B9 00 00                  MOV         CX,App_DATA2 
3995    89 F0                     MOV         AX,SI 
3997    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
399A    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
399F    BB FC 10                  MOV         BX,offset L$654 
39A2    B9 00 00                  MOV         CX,App_DATA2 
39A5    89 F0                     MOV         AX,SI 
39A7    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
39AA    9A 00 00 00 00            CALL        void far HTMLParser::Write( char const far * ) 
39AF    89 F0                     MOV         AX,SI 
39B1    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
39B4    9A 00 00 00 00            CALL        void far HTMLParser::Finish() 
39B9    8D A6 80 00               LEA         SP,0x80[BP] 
39BD    E9 A8 CE                  JMP         L$56 

Routine Size: 716 bytes,    Routine Base: App_TEXT + 36F4

39C0                          void far App::ShowRequestedDownloadDialogPage():
39C0    53                        PUSH        BX 
39C1    51                        PUSH        CX 
39C2    56                        PUSH        SI 
39C3    57                        PUSH        DI 
39C4    55                        PUSH        BP 
39C5    89 E5                     MOV         BP,SP 
39C7    83 EC 06                  SUB         SP,0x0006 
39CA    89 C6                     MOV         SI,AX 
39CC    89 56 FE                  MOV         word ptr -0x2[BP],DX 
39CF    0E                        PUSH        CS 
39D0    E8 00 00                  CALL        void far App::ResetPage() 
39D3    8D BC E0 1F               LEA         DI,0x1fe0[SI] 
39D7    89 F8                     MOV         AX,DI 
39D9    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
39DC    0E                        PUSH        CS 
39DD    E8 00 00                  CALL        char const far * far LoadTask::GetURL() 
39E0    89 F3                     MOV         BX,SI 
39E2    83 C3 42                  ADD         BX,0x0042 
39E5    89 5E FA                  MOV         word ptr -0x6[BP],BX 
39E8    89 C3                     MOV         BX,AX 
39EA    89 D1                     MOV         CX,DX 
39EC    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
39EF    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
39F2    9A 00 00 00 00            CALL        strcpy_ 
39F7    89 F0                     MOV         AX,SI 
39F9    05 22 1D                  ADD         AX,0x1d22 
39FC    89 46 FC                  MOV         word ptr -0x4[BP],AX 
39FF    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
3A02    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
3A05    89 CA                     MOV         DX,CX 
3A07    9A 00 00 00 00            CALL        void far AppInterface::UpdateAddressBar( URL const far & ) 
3A0C    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
3A0F    C7 84 14 24 00 00         MOV         word ptr 0x2414[SI],0x0000 
3A15    C7 84 16 24 00 00         MOV         word ptr 0x2416[SI],0x0000 
3A1B    31 C0                     XOR         AX,AX 
3A1D    50                        PUSH        AX 
3A1E    BB 14 11                  MOV         BX,offset L$655 
3A21    B9 00 00                  MOV         CX,App_DATA2 
3A24    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
3A27    8C DA                     MOV         DX,DS 
3A29    9A 00 00 00 00            CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
3A2E    89 F0                     MOV         AX,SI 
3A30    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
3A33    0E                        PUSH        CS 
3A34    E8 00 00                  CALL        void far App::ShowDownloadDialogPage() 
3A37    89 F8                     MOV         AX,DI 
3A39    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
3A3C    0E                        PUSH        CS 
3A3D    E8 00 00                  CALL        void far LoadTask::Stop() 
3A40    E9 23 CE                  JMP         L$55 

Routine Size: 131 bytes,    Routine Base: App_TEXT + 39C0

3A43                          void far App::BeginFileDownload( char const far * ):
3A43    56                        PUSH        SI 
3A44    57                        PUSH        DI 
3A45    55                        PUSH        BP 
3A46    89 E5                     MOV         BP,SP 
3A48    83 EC 08                  SUB         SP,0x0008 
3A4B    89 C6                     MOV         SI,AX 
3A4D    89 56 FE                  MOV         word ptr -0x2[BP],DX 
3A50    89 DF                     MOV         DI,BX 
3A52    89 4E F8                  MOV         word ptr -0x8[BP],CX 
3A55    BB 29 11                  MOV         BX,offset L$656 
3A58    B9 00 00                  MOV         CX,App_DATA2 
3A5B    89 F8                     MOV         AX,DI 
3A5D    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
3A60    9A 00 00 00 00            CALL        fopen_ 
3A65    89 46 FA                  MOV         word ptr -0x6[BP],AX 
3A68    89 56 FC                  MOV         word ptr -0x4[BP],DX 
3A6B    85 D2                     TEST        DX,DX 
3A6D    75 07                     JNE         L$452 
3A6F    85 C0                     TEST        AX,AX 
3A71    75 03                     JNE         L$452 
3A73                          L$451:
3A73    E9 BD F8                  JMP         L$418 
3A76                          L$452:
3A76    89 FB                     MOV         BX,DI 
3A78    8B 4E F8                  MOV         CX,word ptr -0x8[BP] 
3A7B    89 F0                     MOV         AX,SI 
3A7D    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
3A80    0E                        PUSH        CS 
3A81    E8 00 00                  CALL        void far App::ShowDownloadProgressPage( char const far * ) 
3A84    31 C0                     XOR         AX,AX 
3A86    50                        PUSH        AX 
3A87    50                        PUSH        AX 
3A88    50                        PUSH        AX 
3A89    8D 84 E0 1F               LEA         AX,0x1fe0[SI] 
3A8D    FF 76 FE                  PUSH        word ptr -0x2[BP] 
3A90    50                        PUSH        AX 
3A91    31 DB                     XOR         BX,BX 
3A93    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
3A96    0E                        PUSH        CS 
3A97    E8 00 00                  CALL        void far LoadTask::Load( HTTPRequest::RequestType, char const far *, HTTPOptions far *, int ) 
3A9A    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
3A9D    C6 84 10 24 01            MOV         byte ptr 0x2410[SI],0x01 
3AA2    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
3AA5    89 84 EA 21               MOV         word ptr 0x21ea[SI],AX 
3AA9    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
3AAC    89 84 EC 21               MOV         word ptr 0x21ec[SI],AX 
3AB0    BB 01 00                  MOV         BX,0x0001 
3AB3    89 F0                     MOV         AX,SI 
3AB5    8C DA                     MOV         DX,DS 
3AB7    0E                        PUSH        CS 
3AB8    E8 00 00                  CALL        void far App::SetBulkTransferActive( bool ) 
3ABB    31 C0                     XOR         AX,AX 
3ABD    50                        PUSH        AX 
3ABE    8D 84 22 1D               LEA         AX,0x1d22[SI] 
3AC2    BB 2C 11                  MOV         BX,offset L$657 
3AC5    B9 00 00                  MOV         CX,App_DATA2 
3AC8    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
3ACB    9A 00 00 00 00            CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
3AD0    EB A1                     JMP         L$451 

Routine Size: 143 bytes,    Routine Base: App_TEXT + 3A43

3AD2                          void far App::CancelFileDownload():
3AD2    53                        PUSH        BX 
3AD3    51                        PUSH        CX 
3AD4    56                        PUSH        SI 
3AD5    89 C3                     MOV         BX,AX 
3AD7    89 D6                     MOV         SI,DX 
3AD9    8E DA                     MOV         DS,DX 
3ADB    8B 87 EA 21               MOV         AX,word ptr 0x21ea[BX] 
3ADF    8B 97 EC 21               MOV         DX,word ptr 0x21ec[BX] 
3AE3    85 D2                     TEST        DX,DX 
3AE5    75 07                     JNE         L$454 
3AE7    85 C0                     TEST        AX,AX 
3AE9    75 03                     JNE         L$454 
3AEB                          L$453:
3AEB    E9 7C CD                  JMP         L$58 
3AEE                          L$454:
3AEE    89 D8                     MOV         AX,BX 
3AF0    89 F2                     MOV         DX,SI 
3AF2    0E                        PUSH        CS 
3AF3    E8 00 00                  CALL        void far App::StopLoad() 
3AF6    31 C0                     XOR         AX,AX 
3AF8    50                        PUSH        AX 
3AF9    8D 87 22 1D               LEA         AX,0x1d22[BX] 
3AFD    BB 44 11                  MOV         BX,offset L$658 
3B00    B9 00 00                  MOV         CX,App_DATA2 
3B03    89 F2                     MOV         DX,SI 
3B05    9A 00 00 00 00            CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
3B0A    EB DF                     JMP         L$453 

Routine Size: 58 bytes,    Routine Base: App_TEXT + 3AD2

No disassembly errors

List of external references

SYMBOL
-------
__get_errno_ptr_	38FD 
__I4D			003B 0053 0134 0147 0231 0252 0266 0274 1301 29F3 2E73 2E93 37D7 37F4 
__I4M			013E 0227 12F7 29E9 2E69 2E89 
App far * far App::app	05CB 05D0 060D 076E 0773 0871 0878 1FE1 1FE6 201A 201F 2081 2086 
AppConfig far App::config
			0604 0640 0904 090A 0910 0916 091B 091F 0924 0939 094C 0966 096B 0971 097C 0985 09F8 09FD 0A03 0A0E 0A19 0A22 0A29 0A34 0A3F 0A48 0A60 0ABE 0ADE 0AFC 0B19 0B36 0B53 0BAF 0BE2 0C00 0C1E 0C51 0C84 0CE8 0CED 0D50 0D80 0DE8 0E37 1221 12C9 134F 1354 135A 1368 18E0 1981 1A85 1F6A 2077 20CD 29D4 2AF4 2B01 2B06 2B2D 2BD3 2D4F 2DF0 2E9A 2E9F 2F40 31AB 35AC 35C1 35CB 
bool far AppInterface::FocusNode( Node far * )
			0F6A 
bool far HTMLParser::SetContentType( char const far * )
			11C1 
bool far HTTPRequest::IsReceiving() const
			02FA 
bool far HTTPRequest::IsSending() const
			02E2 
bool far IsCommandLineArg( char const far *, char const far * )
			0AB5 0AD5 0AF3 0B10 0B2D 0B4A 0B67 0B7C 0B91 0BA6 0BC4 0BD9 0BF7 0C15 0C33 0C48 0C66 0C7B 0D5F 0DB2 0DC7 0DDC 
bool far LoadTask::HasContent()
			1040 1745 22EB 2CC2 3116 323E 325A 
bool far LoadTask::IsBusy()
			0651 065F 1598 1699 176C 1945 2D9B 2DA9 310A 324A 3266 
bool far LoadTask::IsDownloadComplete()
			1444 1470 14C4 18BE 2CCF 30FE 
bool far LoadTask::NeedsNetworkIdle()
			22DF 2D70 2D7E 
char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[]
			1F07 
char const far * far frogFindURL
			3399 339E 
char const far * far HTTPRequest::GetStatusString()
			161C 20F7 2C25 3007 
char const far * far LoadTask::GetContentType()
			11B1 3764 
char const far * far LoadTask::GetURL()
			115E 165C 28FE 2FD6 32B3 3366 33B5 39DE 
char const far * far NetworkStatsTaskName( LoadTask far * )
			1F93 2137 
clock_			0665 09CA 124B 12B8 13DB 1509 178C 184D 1900 19A3 1AAD 1F87 212B 2980 2A90 2BE1 2DFE 3057 31B9 
far AppInterface::AppInterface( App far & )
			06C0 
far HTMLParser::HTMLParser( Page far & )
			06B0 
far Page::Page( App far & )
			068F 
far PageRenderer::PageRenderer( App far & )
			06A0 
fclose_			04EB 0560 21EF 221C 2252 23E8 2A34 
feof_			2347 23B5 
fopen_			04A2 04C0 0508 0524 1CB8 1D36 20A1 3A61 
fprintf_		04DF 0554 
fread_			23D5 
fwrite_			1333 139A 
getcwd_			38E0 
ImageDecoder far * far ImageDecoder::Get()
			1884 
InputDriver far * far Platform::input
			0FE3 13CC 13EE 1840 1860 35F7 362C 
int unsigned far HTTPRequest::ReadData( char far *, int unsigned )
			2432 
int unsigned far LoadTask::GetContent( char far *, int unsigned )
			1288 17BB 
LinearAllocator far MemoryManager::pageAllocator
			0DF8 1A91 1ADC 
long far CalculateTransferSpeedKbps( long, long unsigned )
			019C 0289 
long far GetNetworkStatusTaskBytes( LoadTask far & )
			0367 037B 1A34 
long far LoadTask::GetBytesDownloaded()
			009F 0199 0344 18FB 211D 2977 2AC1 2B3E 2C50 2C79 2E2F 304E 
long far LoadTask::GetContentSize()
			0091 2112 3122 
long unsigned far ParseByteSize( char const far * )
			0CE4 0D48 0D78 
MemBlockAllocator far MemoryManager::pageBlockAllocator
			0E1C 
memmove_		1F61 2869 
memset_			0851 28AF 
NetworkDriver far * far Platform::network
			0619 061E 15DD 1FB5 2285 2B53 2B57 2B73 2B78 2B8F 2B94 2CFA 2CFF 2D5A 2D5E 2DD0 
Node far * far Page::ProcessNextLoadTask( Node far *, LoadTask far & )
			1A74 
NodeHandler far * far Node::nodeHandlers[]
			17E3 1A04 356B 
snprintf_		0067 00E7 0109 01BD 01D9 02AC 380C 
strchr_			383B 3878 
strcmp_			307B 
strcpy_			1171 1669 1C54 1D60 1DB6 1DC9 1E0D 1E9F 1EC8 288B 32C7 337A 33A6 39F3 
strerror_		3908 
stricmp_		0483 258F 25A8 25C0 25D3 25ED 2600 
strlen_			1F50 256F 27F2 280B 2833 34AF 3929 
strncpy_		316B 33C9 
strstr_			0C99 0CB8 0CFD 0D1C 1C65 1C8E 1CDA 1D10 1DFA 1E20 1E36 1EB0 1ED8 
strtoul_		0416 
StylePool far & far StylePool::Get()
			0898 0E73 
vfprintf_		0545 
void far App::AddPageHistoryEntry( char const far * )
			27C8 290A 
void far App::FinishFileDownload()
			1451 147D 16A6 
void far App::HandleEmptyRead( char const far *, LoadTask far &, long unsigned far &, bool )
			14A4 1836 
void far App::LogLoadTaskNetStats( char const far *, LoadTask far &, bool )
			101D 1037 
void far App::LogZeroReadNetStats( char const far *, LoadTask far &, long unsigned far &, bool )
			2D3E 
void far App::MaybeLogBulkTransferStats( bool )
			156E 2B29 
void far App::MaybeLogLoopNetStats( bool )
			1BDC 
void far App::OpenURL( HTTPRequest::RequestType, char const far *, HTTPOptions far * )
			0F3F 
void far App::PumpBulkTransfer()
			1372 
void far App::RequestNewPage( HTTPRequest::RequestType, char const far *, HTTPOptions far * )
			27BA 28ED 3490 34EF 350F 
void far App::ResetPage()
			1150 329A 3349 364D 39D1 
void far App::SetBulkTransferActive( bool )
			173A 291A 2A1A 3AB9 
void far App::ShowDownloadDialogPage()
			11D9 3A35 
void far App::ShowDownloadProgressPage( char const far * )
			3A82 
void far App::ShowErrorPage( char const far * )
			113D 11E9 15FF 
void far App::ShowNoHTTPSPage()
			1635 
void far App::ShowRequestedDownloadDialogPage()
			112C 164D 
void far App::StopLoad()271F 3292 3394 3AF4 
void far App::UpdateIdleNetwork()
			1BD1 
void far AppInterface::ClearStatusMessage( StatusBarNode::StatusType )
			1B0B 
void far AppInterface::Init()
			0EA6 
void far AppInterface::Reset()
			08CE 
void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType )
			10FB 11A5 154F 18AC 18DA 1AF7 278E 28DA 2A53 3A2A 3ACC 3B06 
void far AppInterface::Update()
			1BC6 
void far AppInterface::UpdateAddressBar( URL const far & )
			1180 167B 32D7 338A 3A08 
void far AppInterface::UpdateStatusBarNetwork()
			1BE4 
void far FormatByteCount( char far *, int, long )
			00AC 00C7 0204 
void far FormatDownloadProgress( char far *, int, LoadTask far &, long unsigned, long unsigned )
			1522 
void far FormatDownloadResult( char far *, int, long, long unsigned )
			29D0 
void far FormatLoadProgress( char far *, int, char const far *, LoadTask far & )
			0175 153D 192C 
void far HTMLParser::Finish()
			16D2 332F 344D 39B5 
void far HTMLParser::Parse( char far *, int unsigned )
			13AF 
void far HTMLParser::Reset()
			08B6 
void far HTMLParser::Write( char const far * )
			32EA 32F9 3308 3317 3326 33DC 33EB 33FA 3409 3418 3426 3435 3444 3661 3670 367F 3690 369F 36AE 36BD 36CC 36DB 36EA 3714 3724 3734 3749 3759 3770 37A0 3822 38B3 38C3 38D3 38F8 391F 3941 3954 396B 397B 398B 399B 39AB 
void far HTTPRequest::Open( HTTPRequest::RequestType, char far *, HTTPOptions far * )
			2071 
void far HTTPRequest::SetRejectHTTPSRedirects( bool )
			200E 
void far HTTPRequest::SetResponseTimeoutSeconds( int )
			204A 
void far HTTPRequest::Stop()
			227E 
void far ImageDecoder::Allocate()
			0E4E 
void far Layout::Update()
			1B5A 
void far LoadTask::Load( HTTPRequest::RequestType, char const far *, HTTPOptions far *, int )
			2751 3A98 
void far LoadTask::Stop()
			1815 1A48 1C24 24B6 293C 2946 2A41 3A3E 
void far MemBlockAllocator::Init()
			0E21 
void far MemoryDebugLog( char const far *, ... )
			0A56 0E04 0E14 0E2E 0E46 0E5B 0E6B 0E85 0E95 0EB3 0EC3 0EDD 0EED 0F09 0F25 0F53 0F77 0F8B 0FAE 0FC9 0FD9 0FFE 1095 10AF 10CF 1202 1218 1415 15AE 16C3 16E5 16FB 1711 177D 1965 1B1E 1B34 1B4A 1B6D 1B7D 1BA2 1BB2 1BFA 
void far MemoryDebugLogSetEnabled( bool )
			0946 
void far NetworkStatsLog( char const far *, ... )
			0674 0993 1316 190F 19B2 1ABC 1FA0 2144 2A0C 2B19 2B4B 2C67 2C90 2EE0 314A 3276 
void far NetworkStatsReset()
			095A 
void far NetworkStatsVLog( char const far *, char far * far * )
			0587 05B5 
void far Page::Reset()	08AB 0ED0 
void far Page::SetTitle( char const far * )
			32A7 3356 
void far PageRenderer::Init()
			0EFC 
void far PageRenderer::RefreshAll()
			08D7 
void far PageRenderer::Reset()
			08C3 
void far PageRenderer::Update()
			1B8F 
void far Platform::Update()
			0FB6 
void far PumpNetwork()	063C 126A 13C7 183B 1B52 1B85 1BBA 
void far StylePool::Init()
			0E78 
void far UpdateNetworkStatusTaskActivity( LoadTask far &, bool far &, bool far & )
			039E 03B3 

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 BYTE USE16 00000000 bytes

Segment: _DATA PARA USE16 00000004 bytes
0000                          char const far * far frogFindURL:
0000    57 11 00 00                                     DD	L$659

Segment: _BSS PARA USE16 0000000C bytes
0000                          App far * far App::app:
0004                          AppConfig far App::config:

BSS Size: 12 bytes

Segment: App_DATA1 PARA USE16 00000000 bytes

Segment: App_DATA2 BYTE USE16 00001177 bytes
0000                          L$455:
0000    25 6C 64 20 42 00                               %ld B.
0006                          L$456:
0006    25 6C 64 20 4B 42 00                            %ld KB.
000D                          L$457:
000D    25 6C 64 20 4D 42 00                            %ld MB.
0014                          L$458:
0014    25 73 20 25 73 2F 25 73 00                      %s %s/%s.
001D                          L$459:
001D    25 73 20 25 73 00                               %s %s.
0023                          L$460:
0023    44 6F 77 6E 6C 6F 61 64 69 6E 67 00             Downloading.
002F                          L$461:
002F    25 73 20 5B 25 6C 64 20 4B 42 2F 73 5D 00       %s [%ld KB/s].
003D                          L$462:
003D    25 73 00                                        %s.
0040                          L$463:
0040    44 6F 77 6E 6C 6F 61 64 20 63 6F 6D 70 6C 65 74 Download complet
0050    65 3A 20 25 73 20 69 6E 20 25 6C 64 2E 25 6C 64 e: %s in %ld.%ld
0060    20 73 65 63 20 28 25 6C 64 20 4B 42 2F 73 29 00  sec (%ld KB/s).
0070                          L$464:
0070    77 00                                           w.
0072                          L$465:
0072    4E 45 54 53 54 41 54 2E 54 58 54 00             NETSTAT.TXT.
007E                          L$466:
007E    77 00                                           w.
0080                          L$467:
0080    43 3A 5C 4E 45 54 53 54 41 54 2E 54 58 54 00    C:\NETSTAT.TXT.
008F                          L$468:
008F    4E 45 54 53 54 41 54 20 65 6E 61 62 6C 65 64 0A NETSTAT enabled.
009F    00                                              .
00A0                          L$469:
00A0    61 00                                           a.
00A2                          L$470:
00A2    4E 45 54 53 54 41 54 2E 54 58 54 00             NETSTAT.TXT.
00AE                          L$471:
00AE    61 00                                           a.
00B0                          L$472:
00B0    43 3A 5C 4E 45 54 53 54 41 54 2E 54 58 54 00    C:\NETSTAT.TXT.
00BF                          L$473:
00BF    0A 00                                           ..
00C1                          L$474:
00C1    70 61 67 65 00                                  page.
00C6                          L$475:
00C6    63 6F 6E 74 65 6E 74 00                         content.
00CE                          L$476:
00CE    74 61 73 6B 00                                  task.
00D3                          L$477:
00D3    6D 61 6E 75 61 6C 2D 70 75 6D 70 20 74 69 63 6B manual-pump tick
00E3    73 3D 25 6C 64 20 70 61 67 65 42 75 73 79 3D 25 s=%ld pageBusy=%
00F3    64 20 63 6F 6E 74 65 6E 74 42 75 73 79 3D 25 64 d contentBusy=%d
0103    00                                              .
0104                          L$478:
0104    6E 65 74 73 74 61 74 73 00                      netstats.
010D                          L$479:
010D    6E 65 74 73 74 61 74 00                         netstat.
0115                          L$480:
0115    64 6F 77 6E 6C 6F 61 64 73 74 61 74 73 00       downloadstats.
0123                          L$481:
0123    6E 6F 69 6D 61 67 65 73 00                      noimages.
012C                          L$482:
012C    64 75 6D 70 70 61 67 65 00                      dumppage.
0135                          L$483:
0135    69 6E 76 65 72 74 00                            invert.
013C                          L$484:
013C    75 73 65 73 77 61 70 00                         useswap.
0144                          L$485:
0144    6E 6F 65 6D 73 00                               noems.
014A                          L$486:
014A    6E 6F 78 6D 73 00                               noxms.
0150                          L$487:
0150    64 65 62 75 67 00                               debug.
0156                          L$488:
0156    64 65 62 75 67 6D 65 6D 00                      debugmem.
015F                          L$489:
015F    6D 65 6D 6C 6F 67 00                            memlog.
0166                          L$490:
0166    62 6F 6F 74 6C 6F 67 00                         bootlog.
016E                          L$491:
016E    74 72 61 6E 73 6C 69 74 00                      translit.
0177                          L$492:
0177    74 72 61 6E 73 6C 69 74 65 72 61 74 65 00       transliterate.
0185                          L$493:
0185    6E 65 74 6C 65 67 61 63 79 00                   netlegacy.
018F                          L$494:
018F    70 61 67 65 64 72 61 69 6E 00                   pagedrain.
0199                          L$495:
0199    6A 70 65 67 66 61 73 74 00                      jpegfast.
01A2                          L$496:
01A2    6A 70 67 66 61 73 74 00                         jpgfast.
01AA                          L$497:
01AA    6A 70 65 67 62 65 73 74 00                      jpegbest.
01B3                          L$498:
01B3    6A 70 67 62 65 73 74 00                         jpgbest.
01BB                          L$499:
01BB    2D 62 75 6C 6B 70 75 6D 70 3D 00                -bulkpump=.
01C6                          L$500:
01C6    2F 62 75 6C 6B 70 75 6D 70 3D 00                /bulkpump=.
01D1                          L$501:
01D1    2D 6C 69 6E 61 6C 6C 6F 63 3D 00                -linalloc=.
01DC                          L$502:
01DC    2F 6C 69 6E 61 6C 6C 6F 63 3D 00                /linalloc=.
01E7                          L$503:
01E7    6C 69 6E 61 6C 6C 6F 63 00                      linalloc.
01F0                          L$504:
01F0    63 6F 6E 66 69 67 20 6E 65 74 6C 65 67 61 63 79 config netlegacy
0200    3D 25 64 20 70 61 67 65 64 72 61 69 6E 3D 25 64 =%d pagedrain=%d
0210    20 6A 70 65 67 66 61 73 74 3D 25 64 20 62 75 6C  jpegfast=%d bul
0220    6B 70 75 6D 70 3D 25 6C 75 20 63 6C 6F 63 6B 73 kpump=%lu clocks
0230    50 65 72 53 65 63 3D 25 6C 64 00                PerSec=%ld.
023B                          L$505:
023B    42 4F 4F 54 20 61 70 70 20 63 6F 6E 66 69 67 20 BOOT app config 
024B    70 61 72 73 65 64 20 69 6D 61 67 65 73 3D 25 64 parsed images=%d
025B    20 65 6D 73 3D 25 64 20 78 6D 73 3D 25 64 20 73  ems=%d xms=%d s
026B    77 61 70 3D 25 64 20 6E 65 74 6C 65 67 61 63 79 wap=%d netlegacy
027B    3D 25 64 20 70 61 67 65 64 72 61 69 6E 3D 25 64 =%d pagedrain=%d
028B    20 6E 65 74 73 74 61 74 73 3D 25 64 20 6A 70 65  netstats=%d jpe
029B    67 66 61 73 74 3D 25 64 20 62 75 6C 6B 70 75 6D gfast=%d bulkpum
02AB    70 3D 25 6C 75 00                               p=%lu.
02B1                          L$506:
02B1    4C 49 4E 41 4C 4C 4F 43 20 63 6F 6E 66 69 67 20 LINALLOC config 
02C1    63 68 75 6E 6B 3D 25 75 00                      chunk=%u.
02CA                          L$507:
02CA    42 4F 4F 54 20 6D 65 6D 62 6C 6F 63 6B 20 69 6E BOOT memblock in
02DA    69 74 20 62 65 67 69 6E 00                      it begin.
02E3                          L$508:
02E3    42 4F 4F 54 20 6D 65 6D 62 6C 6F 63 6B 20 69 6E BOOT memblock in
02F3    69 74 20 64 6F 6E 65 00                         it done.
02FB                          L$509:
02FB    42 4F 4F 54 20 69 6D 61 67 65 20 64 65 63 6F 64 BOOT image decod
030B    65 72 20 61 6C 6C 6F 63 61 74 65 20 62 65 67 69 er allocate begi
031B    6E 00                                           n.
031D                          L$510:
031D    42 4F 4F 54 20 69 6D 61 67 65 20 64 65 63 6F 64 BOOT image decod
032D    65 72 20 61 6C 6C 6F 63 61 74 65 20 64 6F 6E 65 er allocate done
033D    00                                              .
033E                          L$511:
033E    42 4F 4F 54 20 73 74 79 6C 65 20 70 6F 6F 6C 20 BOOT style pool 
034E    69 6E 69 74 20 62 65 67 69 6E 00                init begin.
0359                          L$512:
0359    42 4F 4F 54 20 73 74 79 6C 65 20 70 6F 6F 6C 20 BOOT style pool 
0369    69 6E 69 74 20 64 6F 6E 65 00                   init done.
0373                          L$513:
0373    42 4F 4F 54 20 75 69 20 69 6E 69 74 20 62 65 67 BOOT ui init beg
0383    69 6E 00                                        in.
0386                          L$514:
0386    42 4F 4F 54 20 75 69 20 69 6E 69 74 20 64 6F 6E BOOT ui init don
0396    65 00                                           e.
0398                          L$515:
0398    42 4F 4F 54 20 70 61 67 65 20 72 65 73 65 74 20 BOOT page reset 
03A8    62 65 67 69 6E 00                               begin.
03AE                          L$516:
03AE    42 4F 4F 54 20 70 61 67 65 20 72 65 73 65 74 20 BOOT page reset 
03BE    64 6F 6E 65 00                                  done.
03C3                          L$517:
03C3    42 4F 4F 54 20 70 61 67 65 20 72 65 6E 64 65 72 BOOT page render
03D3    65 72 20 69 6E 69 74 20 62 65 67 69 6E 00       er init begin.
03E1                          L$518:
03E1    42 4F 4F 54 20 70 61 67 65 20 72 65 6E 64 65 72 BOOT page render
03F1    65 72 20 69 6E 69 74 20 64 6F 6E 65 00          er init done.
03FE                          L$519:
03FE    42 4F 4F 54 20 69 6E 69 74 69 61 6C 20 6F 70 65 BOOT initial ope
040E    6E 20 75 72 6C 20 62 65 67 69 6E 00             n url begin.
041A                          L$520:
041A    42 4F 4F 54 20 69 6E 69 74 69 61 6C 20 6F 70 65 BOOT initial ope
042A    6E 20 75 72 6C 20 64 6F 6E 65 00                n url done.
0435                          L$521:
0435    42 4F 4F 54 20 69 6E 69 74 69 61 6C 20 66 6F 63 BOOT initial foc
0445    75 73 20 61 64 64 72 65 73 73 20 62 65 67 69 6E us address begin
0455    00                                              .
0456                          L$522:
0456    42 4F 4F 54 20 69 6E 69 74 69 61 6C 20 66 6F 63 BOOT initial foc
0466    75 73 20 61 64 64 72 65 73 73 20 64 6F 6E 65 00 us address done.
0476                          L$523:
0476    42 4F 4F 54 20 61 70 70 20 6D 61 69 6E 20 6C 6F BOOT app main lo
0486    6F 70 20 62 65 67 69 6E 00                      op begin.
048F                          L$524:
048F    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
049F    70 6C 61 74 66 6F 72 6D 20 75 70 64 61 74 65 20 platform update 
04AF    62 65 67 69 6E 00                               begin.
04B5                          L$525:
04B5    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
04C5    70 6C 61 74 66 6F 72 6D 20 75 70 64 61 74 65 20 platform update 
04D5    64 6F 6E 65 00                                  done.
04DA                          L$526:
04DA    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
04EA    6D 6F 75 73 65 20 72 65 66 72 65 73 68 20 62 65 mouse refresh be
04FA    67 69 6E 00                                     gin.
04FE                          L$527:
04FE    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
050E    6D 6F 75 73 65 20 72 65 66 72 65 73 68 20 64 6F mouse refresh do
051E    6E 65 00                                        ne.
0521                          L$528:
0521    70 61 67 65 00                                  page.
0526                          L$529:
0526    63 6F 6E 74 65 6E 74 00                         content.
052E                          L$530:
052E    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
053E    70 61 67 65 20 6C 6F 61 64 20 62 65 67 69 6E 20 page load begin 
054E    68 61 73 3D 25 64 20 72 65 71 75 65 73 74 65 64 has=%d requested
055E    3D 25 64 20 70 61 72 73 65 72 46 69 6E 69 73 68 =%d parserFinish
056E    65 64 3D 25 64 20 64 6F 77 6E 6C 6F 61 64 3D 25 ed=%d download=%
057E    64 00                                           d.
0580                          L$531:
0580    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
0590    70 61 67 65 20 6C 6F 61 64 20 63 6F 6E 74 65 6E page load conten
05A0    74 20 62 65 67 69 6E 00                         t begin.
05A8                          L$532:
05A8    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
05B8    70 61 67 65 20 6C 6F 61 64 20 72 65 71 75 65 73 page load reques
05C8    74 65 64 20 62 65 67 69 6E 00                   ted begin.
05D2                          L$533:
05D2    44 6F 77 6E 6C 6F 61 64 69 6E 67 20 63 6F 6E 74 Downloading cont
05E2    65 6E 74 2E 2E 2E 00                            ent....
05E9                          L$534:
05E9    44 6F 77 6E 6C 6F 61 64 20 69 73 20 6F 6E 6C 79 Download is only
05F9    20 61 76 61 69 6C 61 62 6C 65 20 66 6F 72 20 72  available for r
0609    65 6D 6F 74 65 20 55 52 4C 73 00                emote URLs.
0614                          L$535:
0614    50 61 72 73 69 6E 67 20 70 61 67 65 20 63 6F 6E Parsing page con
0624    74 65 6E 74 2E 2E 2E 00                         tent....
062C                          L$536:
062C    55 6E 73 75 70 70 6F 72 74 65 64 20 66 69 6C 65 Unsupported file
063C    20 66 6F 72 6D 61 74 00                          format.
0644                          L$537:
0644    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
0654    70 61 67 65 20 6C 6F 61 64 20 72 65 71 75 65 73 page load reques
0664    74 65 64 20 64 6F 6E 65 00                      ted done.
066D                          L$538:
066D    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
067D    70 61 67 65 20 6C 6F 61 64 20 72 65 61 64 20 62 page load read b
068D    65 67 69 6E 00                                  egin.
0692                          L$539:
0692    66 69 72 73 74 42 79 74 65 20 74 69 63 6B 73 3D firstByte ticks=
06A2    25 6C 64 20 73 65 74 75 70 4D 73 3D 25 6C 64 00 %ld setupMs=%ld.
06B2                          L$540:
06B2    70 61 67 65 00                                  page.
06B7                          L$541:
06B7    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
06C7    70 61 67 65 20 6C 6F 61 64 20 72 65 61 64 20 64 page load read d
06D7    6F 6E 65 20 62 79 74 65 73 3D 25 75 00          one bytes=%u.
06E4                          L$542:
06E4    4C 6F 61 64 69 6E 67 20 63 6F 6D 70 6C 65 74 65 Loading complete
06F4    00                                              .
06F5                          L$543:
06F5    4C 6F 61 64 69 6E 67 00                         Loading.
06FD                          L$544:
06FD    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
070D    70 61 67 65 20 6C 6F 61 64 20 65 6D 70 74 79 20 page load empty 
071D    62 65 67 69 6E 20 72 65 71 75 65 73 74 65 64 3D begin requested=
072D    25 64 20 62 75 73 79 3D 25 64 20 70 61 72 73 65 %d busy=%d parse
073D    72 46 69 6E 69 73 68 65 64 3D 25 64 00          rFinished=%d.
074A                          L$545:
074A    46 61 69 6C 65 64 20 74 6F 20 6D 61 6B 65 20 6E Failed to make n
075A    65 74 77 6F 72 6B 20 72 65 71 75 65 73 74 00    etwork request.
0769                          L$546:
0769    4E 6F 20 6E 65 74 77 6F 72 6B 20 69 6E 74 65 72 No network inter
0779    66 61 63 65 20 61 76 61 69 6C 61 62 6C 65 00    face available.
0788                          L$547:
0788    46 69 6C 65 20 6E 6F 74 20 66 6F 75 6E 64 00    File not found.
0797                          L$548:
0797    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
07A7    70 61 72 73 65 72 20 66 69 6E 69 73 68 20 63 61 parser finish ca
07B7    6C 6C 20 62 65 67 69 6E 00                      ll begin.
07C0                          L$549:
07C0    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
07D0    70 61 72 73 65 72 20 66 69 6E 69 73 68 20 63 61 parser finish ca
07E0    6C 6C 20 64 6F 6E 65 00                         ll done.
07E8                          L$550:
07E8    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
07F8    70 61 67 65 20 6C 6F 61 64 20 65 6D 70 74 79 20 page load empty 
0808    64 6F 6E 65 00                                  done.
080D                          L$551:
080D    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
081D    70 61 67 65 20 6C 6F 61 64 20 64 6F 6E 65 00    page load done.
082C                          L$552:
082C    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
083C    63 6F 6E 74 65 6E 74 20 6C 6F 61 64 20 62 65 67 content load beg
084C    69 6E 20 68 61 73 3D 25 64 20 62 75 73 79 3D 25 in has=%d busy=%
085C    64 20 74 61 72 67 65 74 3D 25 70 00             d target=%p.
0868                          L$553:
0868    63 6F 6E 74 65 6E 74 00                         content.
0870                          L$554:
0870    4A 50 45 47 20 64 65 63 6F 64 65 20 63 61 6E 63 JPEG decode canc
0880    65 6C 6C 65 64 00                               elled.
0886                          L$555:
0886    49 6D 61 67 65 20 6C 6F 61 64 65 64 00          Image loaded.
0893                          L$556:
0893    63 6F 6E 74 65 6E 74 20 69 6D 61 67 65 2D 6C 6F content image-lo
08A3    61 64 65 64 20 74 69 63 6B 73 3D 25 6C 64 20 62 aded ticks=%ld b
08B3    79 74 65 73 3D 25 6C 64 20 74 61 72 67 65 74 3D ytes=%ld target=
08C3    25 70 00                                        %p.
08C6                          L$557:
08C6    4C 6F 61 64 69 6E 67 20 69 6D 61 67 65 00       Loading image.
08D4                          L$558:
08D4    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
08E4    63 6F 6E 74 65 6E 74 20 6C 6F 61 64 20 69 64 6C content load idl
08F4    65 20 62 65 67 69 6E 20 74 61 72 67 65 74 3D 25 e begin target=%
0904    70 00                                           p.
0906                          L$559:
0906    63 6F 6E 74 65 6E 74 20 66 69 6E 69 73 68 20 62 content finish b
0916    65 67 69 6E 20 74 69 63 6B 73 3D 25 6C 64 20 74 egin ticks=%ld t
0926    61 72 67 65 74 3D 25 70 20 6C 61 79 6F 75 74 46 arget=%p layoutF
0936    69 6E 69 73 68 65 64 3D 25 64 00                inished=%d.
0941                          L$560:
0941    63 6F 6E 74 65 6E 74 20 66 69 6E 69 73 68 20 64 content finish d
0951    6F 6E 65 20 74 69 63 6B 73 3D 25 6C 64 20 6E 65 one ticks=%ld ne
0961    78 74 3D 25 70 20 6C 61 79 6F 75 74 46 69 6E 69 xt=%p layoutFini
0971    73 68 65 64 3D 25 64 20 70 61 67 65 4D 65 6D 45 shed=%d pageMemE
0981    72 72 3D 25 64 00                               rr=%d.
0987                          L$561:
0987    4F 75 74 20 6F 66 20 6D 65 6D 6F 72 79 20 77 68 Out of memory wh
0997    65 6E 20 6C 6F 61 64 69 6E 67 20 70 61 67 65 00 en loading page.
09A7                          L$562:
09A7    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
09B7    63 6F 6E 74 65 6E 74 20 6C 6F 61 64 20 69 64 6C content load idl
09C7    65 20 64 6F 6E 65 00                            e done.
09CE                          L$563:
09CE    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
09DE    63 6F 6E 74 65 6E 74 20 6C 6F 61 64 20 64 6F 6E content load don
09EE    65 00                                           e.
09F0                          L$564:
09F0    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
0A00    6C 61 79 6F 75 74 20 75 70 64 61 74 65 20 62 65 layout update be
0A10    67 69 6E 00                                     gin.
0A14                          L$565:
0A14    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
0A24    6C 61 79 6F 75 74 20 75 70 64 61 74 65 20 64 6F layout update do
0A34    6E 65 00                                        ne.
0A37                          L$566:
0A37    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
0A47    72 65 6E 64 65 72 65 72 20 75 70 64 61 74 65 20 renderer update 
0A57    62 65 67 69 6E 00                               begin.
0A5D                          L$567:
0A5D    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
0A6D    72 65 6E 64 65 72 65 72 20 75 70 64 61 74 65 20 renderer update 
0A7D    64 6F 6E 65 00                                  done.
0A82                          L$568:
0A82    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
0A92    75 69 20 75 70 64 61 74 65 20 62 65 67 69 6E 00 ui update begin.
0AA2                          L$569:
0AA2    42 4F 4F 54 20 66 69 72 73 74 20 6C 6F 6F 70 20 BOOT first loop 
0AB2    75 69 20 75 70 64 61 74 65 20 64 6F 6E 65 00    ui update done.
0AC1                          L$570:
0AC1    68 74 74 70 3A 2F 2F 00                         http://.
0AC9                          L$571:
0AC9    66 69 6C 65 3A 2F 2F 00                         file://.
0AD1                          L$572:
0AD1    72 62 00                                        rb.
0AD4                          L$573:
0AD4    68 74 74 70 73 3A 2F 2F 00                      https://.
0ADD                          L$574:
0ADD    3A 2F 2F 00                                     ://.
0AE1                          L$575:
0AE1    72 62 00                                        rb.
0AE4                          L$576:
0AE4    66 69 6C 65 3A 2F 2F 00                         file://.
0AEC                          L$577:
0AEC    68 74 74 70 3A 2F 2F 00                         http://.
0AF4                          L$578:
0AF4    2F 2E 2F 00                                     /./.
0AF8                          L$579:
0AF8    2F 2E 2E 2F 00                                  /../.
0AFD                          L$580:
0AFD    3A 2F 2F 00                                     ://.
0B01                          L$581:
0B01    2F 2E 2E 2F 00                                  /../.
0B06                          L$582:
0B06    2F 2E 2E 2F 00                                  /../.
0B0B                          L$583:
0B0B    74 61 73 6B 2D 6F 70 65 6E 20 25 73 20 74 69 63 task-open %s tic
0B1B    6B 73 3D 25 6C 64 20 74 79 70 65 3D 25 64 20 75 ks=%ld type=%d u
0B2B    72 6C 3D 22 25 2E 31 32 30 73 22 00             rl="%.120s".
0B37                          L$584:
0B37    77 62 00                                        wb.
0B3A                          L$585:
0B3A    64 75 6D 70 2E 68 74 6D 00                      dump.htm.
0B43                          L$586:
0B43    6C 6F 63 61 6C 00                               local.
0B49                          L$587:
0B49    74 61 73 6B 2D 73 74 6F 70 20 25 73 20 74 69 63 task-stop %s tic
0B59    6B 73 3D 25 6C 64 20 74 79 70 65 3D 25 64 20 62 ks=%ld type=%d b
0B69    79 74 65 73 3D 25 6C 64 20 73 69 7A 65 3D 25 6C ytes=%ld size=%l
0B79    64 20 73 74 61 74 75 73 3D 22 25 73 22 00       d status="%s".
0B87                          L$588:
0B87    67 69 66 00                                     gif.
0B8B                          L$589:
0B8B    69 6D 61 67 65 2F 67 69 66 00                   image/gif.
0B95                          L$590:
0B95    70 6E 67 00                                     png.
0B99                          L$591:
0B99    69 6D 61 67 65 2F 70 6E 67 00                   image/png.
0BA3                          L$592:
0BA3    6A 70 65 67 00                                  jpeg.
0BA8                          L$593:
0BA8    6A 70 67 00                                     jpg.
0BAC                          L$594:
0BAC    69 6D 61 67 65 2F 6A 70 65 67 00                image/jpeg.
0BB7                          L$595:
0BB7    68 74 6D 00                                     htm.
0BBB                          L$596:
0BBB    68 74 6D 6C 00                                  html.
0BC0                          L$597:
0BC0    74 65 78 74 2F 68 74 6D 6C 00                   text/html.
0BCA                          L$598:
0BCA    74 65 78 74 2F 70 6C 61 69 6E 00                text/plain.
0BD5                          L$599:
0BD5    74 65 78 74 2F 68 74 6D 6C 00                   text/html.
0BDF                          L$600:
0BDF    43 6F 6E 6E 65 63 74 69 6E 67 20 74 6F 20 73 65 Connecting to se
0BEF    72 76 65 72 2E 2E 2E 00                         rver....
0BF7                          L$601:
0BF7    4E 6F 20 55 52 4C 20 74 6F 20 64 6F 77 6E 6C 6F No URL to downlo
0C07    61 64 00                                        ad.
0C0A                          L$602:
0C0A    63 6F 6D 70 6C 65 74 65 20 62 79 74 65 73 3D 25 complete bytes=%
0C1A    6C 64 20 74 69 63 6B 73 3D 25 6C 64 20 6D 73 3D ld ticks=%ld ms=
0C2A    25 6C 64 00                                     %ld.
0C2E                          L$603:
0C2E    62 65 67 69 6E 20 62 79 74 65 73 3D 25 6C 64 20 begin bytes=%ld 
0C3E    62 75 6C 6B 70 75 6D 70 3D 25 6C 75 00          bulkpump=%lu.
0C4B                          L$604:
0C4B    65 6E 64 20 62 79 74 65 73 3D 25 6C 64 00       end bytes=%ld.
0C59                          L$605:
0C59    6C 6F 63 61 6C 00                               local.
0C5F                          L$606:
0C5F    72 65 61 64 2D 7A 65 72 6F 20 74 61 73 6B 3D 25 read-zero task=%
0C6F    73 20 74 69 63 6B 73 3D 25 6C 64 20 62 79 74 65 s ticks=%ld byte
0C7F    73 3D 25 6C 64 20 73 74 61 74 75 73 3D 22 25 73 s=%ld status="%s
0C8F    22 20 74 61 72 67 65 74 3D 25 70 00             " target=%p.
0C9B                          L$607:
0C9B    72 65 61 64 2D 7A 65 72 6F 20 74 61 73 6B 3D 25 read-zero task=%
0CAB    73 20 74 69 63 6B 73 3D 25 6C 64 20 62 79 74 65 s ticks=%ld byte
0CBB    73 3D 25 6C 64 20 73 74 61 74 75 73 3D 22 25 73 s=%ld status="%s
0CCB    22 00                                           ".
0CCD                          L$608:
0CCD    64 6F 77 6E 6C 6F 61 64 20 74 69 63 6B 73 3D 25 download ticks=%
0CDD    6C 64 20 6D 73 3D 25 6C 64 20 73 61 6D 70 6C 65 ld ms=%ld sample
0CED    54 69 63 6B 73 3D 25 6C 64 20 73 61 6D 70 6C 65 Ticks=%ld sample
0CFD    4D 73 3D 25 6C 64 20 62 79 74 65 73 3D 25 6C 64 Ms=%ld bytes=%ld
0D0D    20 73 61 6D 70 6C 65 3D 25 6C 64 20 72 65 61 64  sample=%ld read
0D1D    73 3D 25 6C 75 20 7A 65 72 6F 3D 25 6C 75 20 70 s=%lu zero=%lu p
0D2D    75 6D 70 73 3D 25 6C 75 20 62 75 6C 6B 70 75 6D umps=%lu bulkpum
0D3D    70 3D 25 6C 75 00                               p=%lu.
0D43                          L$609:
0D43    6C 6F 63 61 6C 00                               local.
0D49                          L$610:
0D49    6E 6F 2D 72 65 71 75 65 73 74 00                no-request.
0D54                          L$611:
0D54    69 64 6C 65 00                                  idle.
0D59                          L$612:
0D59    00                                              .
0D5A                          L$613:
0D5A    74 61 73 6B 20 25 73 20 74 69 63 6B 73 3D 25 6C task %s ticks=%l
0D6A    64 20 73 74 61 74 75 73 3D 25 64 20 74 65 78 74 d status=%d text
0D7A    3D 22 25 73 22 20 62 79 74 65 73 3D 25 6C 64 20 ="%s" bytes=%ld 
0D8A    73 69 7A 65 3D 25 6C 64 20 68 61 73 3D 25 64 20 size=%ld has=%d 
0D9A    62 75 73 79 3D 25 64 20 64 6F 6E 65 3D 25 64 20 busy=%d done=%d 
0DAA    72 65 71 75 65 73 74 65 64 3D 25 64 20 74 61 72 requested=%d tar
0DBA    67 65 74 3D 25 70 20 75 72 6C 3D 22 25 2E 39 36 get=%p url="%.96
0DCA    73 22 00                                        s".
0DCD                          L$614:
0DCD    6C 6F 6F 70 20 74 69 63 6B 73 3D 25 6C 64 20 70 loop ticks=%ld p
0DDD    61 67 65 42 75 73 79 3D 25 64 20 70 61 67 65 48 ageBusy=%d pageH
0DED    61 73 3D 25 64 20 63 6F 6E 74 65 6E 74 42 75 73 as=%d contentBus
0DFD    79 3D 25 64 20 63 6F 6E 74 65 6E 74 48 61 73 3D y=%d contentHas=
0E0D    25 64 20 72 65 71 75 65 73 74 65 64 3D 25 64 20 %d requested=%d 
0E1D    70 61 72 73 65 72 46 69 6E 69 73 68 65 64 3D 25 parserFinished=%
0E2D    64 20 6C 61 79 6F 75 74 46 69 6E 69 73 68 65 64 d layoutFinished
0E3D    3D 25 64 20 72 65 6E 64 65 72 69 6E 67 3D 25 64 =%d rendering=%d
0E4D    20 74 61 72 67 65 74 3D 25 70 20 62 75 6C 6B 3D  target=%p bulk=
0E5D    25 64 00                                        %d.
0E60                          L$615:
0E60    45 72 72 6F 72 00                               Error.
0E66                          L$616:
0E66    3C 68 74 6D 6C 3E 00                            <html>.
0E6D                          L$617:
0E6D    3C 68 31 3E 45 72 72 6F 72 20 6C 6F 61 64 69 6E <h1>Error loadin
0E7D    67 20 70 61 67 65 3C 2F 68 31 3E 00             g page</h1>.
0E89                          L$618:
0E89    3C 68 72 3E 00                                  <hr>.
0E8E                          L$619:
0E8E    3C 2F 68 74 6D 6C 3E 00                         </html>.
0E96                          L$620:
0E96    48 54 54 50 53 20 75 6E 73 75 70 70 6F 72 74 65 HTTPS unsupporte
0EA6    64 00                                           d.
0EA8                          L$621:
0EA8    3C 68 74 6D 6C 3E 00                            <html>.
0EAF                          L$622:
0EAF    3C 68 31 3E 48 54 54 50 53 20 75 6E 73 75 70 70 <h1>HTTPS unsupp
0EBF    6F 72 74 65 64 3C 2F 68 31 3E 00                orted</h1>.
0ECA                          L$623:
0ECA    3C 68 72 3E 00                                  <hr>.
0ECF                          L$624:
0ECF    53 6F 72 72 79 20 74 68 69 73 20 62 72 6F 77 73 Sorry this brows
0EDF    65 72 20 64 6F 65 73 20 6E 6F 74 20 73 75 70 70 er does not supp
0EEF    6F 72 74 20 48 54 54 50 53 21 3C 62 72 3E 00    ort HTTPS!<br>.
0EFE                          L$625:
0EFE    3C 61 20 68 72 65 66 3D 22 00                   <a href=".
0F08                          L$626:
0F08    22 3E 56 69 73 69 74 20 74 68 69 73 20 73 69 74 ">Visit this sit
0F18    65 20 76 69 61 20 46 72 6F 67 46 69 6E 64 3C 2F e via FrogFind</
0F28    61 3E 00                                        a>.
0F2B                          L$627:
0F2B    3C 2F 68 74 6D 6C 3E 00                         </html>.
0F33                          L$628:
0F33    3C 68 74 6D 6C 3E 3C 62 6F 64 79 3E 3C 63 65 6E <html><body><cen
0F43    74 65 72 3E 00                                  ter>.
0F48                          L$629:
0F48    3C 68 31 3E 44 6F 77 6E 6C 6F 61 64 69 6E 67 3C <h1>Downloading<
0F58    2F 68 31 3E 00                                  /h1>.
0F5D                          L$630:
0F5D    3C 68 72 3E 00                                  <hr>.
0F62                          L$631:
0F62    3C 62 72 3E 20 74 6F 20 00                      <br> to .
0F6B                          L$632:
0F6B    3C 68 72 3E 00                                  <hr>.
0F70                          L$633:
0F70    3C 66 6F 72 6D 20 61 63 74 69 6F 6E 3D 22 63 61 <form action="ca
0F80    6E 63 65 6C 3A 2F 2F 22 3E 00                   ncel://">.
0F8A                          L$634:
0F8A    3C 69 6E 70 75 74 20 74 79 70 65 3D 22 62 75 74 <input type="but
0F9A    74 6F 6E 22 20 76 61 6C 75 65 3D 22 43 61 6E 63 ton" value="Canc
0FAA    65 6C 22 2F 3E 00                               el"/>.
0FB0                          L$635:
0FB0    3C 2F 66 6F 72 6D 3E 00                         </form>.
0FB8                          L$636:
0FB8    3C 2F 63 65 6E 74 65 72 3E 3C 2F 62 6F 64 79 3E </center></body>
0FC8    3C 2F 68 74 6D 6C 3E 00                         </html>.
0FD0                          L$637:
0FD0    3C 68 74 6D 6C 3E 3C 62 6F 64 79 3E 3C 63 65 6E <html><body><cen
0FE0    74 65 72 3E 00                                  ter>.
0FE5                          L$638:
0FE5    3C 68 31 3E 44 6F 20 79 6F 75 20 77 61 6E 74 20 <h1>Do you want 
0FF5    74 6F 20 64 6F 77 6E 6C 6F 61 64 20 74 68 69 73 to download this
1005    20 66 69 6C 65 3F 3C 2F 68 31 3E 00              file?</h1>.
1011                          L$639:
1011    3C 68 72 3E 00                                  <hr>.
1016                          L$640:
1016    3C 62 72 3E 3C 62 3E 43 6F 6E 74 65 6E 74 20 74 <br><b>Content t
1026    79 70 65 3A 20 00                               ype: .
102C                          L$641:
102C    3C 62 72 3E 53 69 7A 65 3A 20 00                <br>Size: .
1037                          L$642:
1037    25 64 20 62 79 74 65 73 00                      %d bytes.
1040                          L$643:
1040    25 64 20 4B 42 00                               %d KB.
1046                          L$644:
1046    25 64 20 4D 42 00                               %d MB.
104C                          L$645:
104C    3C 2F 62 3E 3C 68 72 3E 00                      </b><hr>.
1055                          L$646:
1055    3C 66 6F 72 6D 20 61 63 74 69 6F 6E 3D 22 64 6F <form action="do
1065    77 6E 6C 6F 61 64 3A 2F 2F 22 3E 00             wnload://">.
1071                          L$647:
1071    3C 69 6E 70 75 74 20 6E 61 6D 65 3D 22 70 61 74 <input name="pat
1081    68 22 20 74 79 70 65 3D 22 74 65 78 74 22 20 77 h" type="text" w
1091    69 64 74 68 3D 22 37 35 25 22 20 76 61 6C 75 65 idth="75%" value
10A1    3D 22 00                                        =".
10A4                          L$648:
10A4    43 61 6E 27 74 20 67 65 74 20 63 75 72 72 65 6E Can't get curren
10B4    74 20 70 61 74 68 3A 20 00                      t path: .
10BD                          L$649:
10BD    5C 00                                           \.
10BF                          L$650:
10BF    22 2F 3E 3C 62 72 3E 00                         "/><br>.
10C7                          L$651:
10C7    3C 62 72 3E 00                                  <br>.
10CC                          L$652:
10CC    3C 69 6E 70 75 74 20 74 79 70 65 3D 22 62 75 74 <input type="but
10DC    74 6F 6E 22 20 76 61 6C 75 65 3D 22 44 6F 77 6E ton" value="Down
10EC    6C 6F 61 64 22 2F 3E 00                         load"/>.
10F4                          L$653:
10F4    3C 2F 66 6F 72 6D 3E 00                         </form>.
10FC                          L$654:
10FC    3C 2F 63 65 6E 74 65 72 3E 3C 2F 62 6F 64 79 3E </center></body>
110C    3C 2F 68 74 6D 6C 3E 00                         </html>.
1114                          L$655:
1114    43 68 6F 6F 73 65 20 64 6F 77 6E 6C 6F 61 64 20 Choose download 
1124    70 61 74 68 00                                  path.
1129                          L$656:
1129    77 62 00                                        wb.
112C                          L$657:
112C    43 6F 6E 6E 65 63 74 69 6E 67 20 74 6F 20 73 65 Connecting to se
113C    72 76 65 72 2E 2E 2E 00                         rver....
1144                          L$658:
1144    44 6F 77 6E 6C 6F 61 64 20 63 61 6E 63 65 6C 6C Download cancell
1154    65 64 00                                        ed.
1157                          L$659:
1157    68 74 74 70 3A 2F 2F 66 72 6F 67 66 69 6E 64 2E http://frogfind.
1167    63 6F 6D 2F 72 65 61 64 2E 70 68 70 3F 61 3D 00 com/read.php?a=.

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
0012    75 04                     JNE         L$660 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$661 
0018                          L$660:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$662 
0026                          L$661:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$662:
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
			App_TEXT		00002322
bool far LoadTask::IsBusy()
			App_TEXT		000022D7
bool far LoadTask::IsDownloadComplete()
			App_TEXT		00002689
bool far LoadTask::NeedsNetworkIdle()
			App_TEXT		000022F6
char const far * far LoadTask::GetContentType()
			App_TEXT		0000254F
char const far * far LoadTask::GetURL()
			App_TEXT		000022AB
far App::App()		App_TEXT		0000067C
far App::~App()		App_TEXT		0000086E
int unsigned far LoadTask::GetContent( char far *, int unsigned )
			App_TEXT		00002381
long far LoadTask::GetBytesDownloaded()
			App_TEXT		00002652
long far LoadTask::GetContentSize()
			App_TEXT		0000261B
void far App::AddPageHistoryEntry( char const far * )
			App_TEXT		000027CC
void far App::BeginFileDownload( char const far * )
			App_TEXT		00003A43
void far App::CancelFileDownload()
			App_TEXT		00003AD2
void far App::DebugPumpNetwork()
			App_TEXT		00000635
void far App::DownloadURL( char const far * )
			App_TEXT		000028B5
void far App::FinishFileDownload()
			App_TEXT		0000294B
void far App::GetNetworkStatusBarInfo( long far &, bool far &, bool far & )
			App_TEXT		0000034E
void far App::HandleEmptyRead( char const far *, LoadTask far &, long unsigned far &, bool )
			App_TEXT		00002CA8
void far App::LoadImageNodeContent( Node far * )
			App_TEXT		00003514
void far App::LogLoadTaskNetStats( char const far *, LoadTask far &, bool )
			App_TEXT		00002F28
void far App::LogNetworkStats( char const far *, ... )
			App_TEXT		0000056A
void far App::LogZeroReadNetStats( char const far *, LoadTask far &, long unsigned far &, bool )
			App_TEXT		00002BB8
void far App::MaybeLogBulkTransferStats( bool )
			App_TEXT		00002DE0
void far App::MaybeLogLoopNetStats( bool )
			App_TEXT		0000319D
void far App::NextPage()App_TEXT		00003495
void far App::OpenURL( HTTPRequest::RequestType, char const far *, HTTPOptions far * )
			App_TEXT		0000279B
void far App::PreviousPage()
			App_TEXT		00003454
void far App::PumpBulkTransfer()
			App_TEXT		00002B84
void far App::ReloadPage()
			App_TEXT		000034F3
void far App::RequestNewPage( HTTPRequest::RequestType, char const far *, HTTPOptions far * )
			App_TEXT		000026F7
void far App::ResetPage()
			App_TEXT		0000087D
void far App::Run( int, char far * far * )
			App_TEXT		000008DD
void far App::SetBulkTransferActive( bool )
			App_TEXT		00002A5A
void far App::ShowDownloadDialogPage()
			App_TEXT		000036F4
void far App::ShowDownloadProgressPage( char const far * )
			App_TEXT		0000363B
void far App::ShowErrorPage( char const far * )
			App_TEXT		0000327E
void far App::ShowNoHTTPSPage()
			App_TEXT		00003339
void far App::ShowRequestedDownloadDialogPage()
			App_TEXT		000039C0
void far App::StopLoad()App_TEXT		0000290F
void far App::UpdateIdleNetwork()
			App_TEXT		00002D43
void far LoadTask::Load( HTTPRequest::RequestType, char const far *, HTTPOptions far *, int )
			App_TEXT		00001C11
void far LoadTask::Stop()
			App_TEXT		000020BC
void far VideoDriver::InvertVideoOutput()
			App_TEXT		0000358E
