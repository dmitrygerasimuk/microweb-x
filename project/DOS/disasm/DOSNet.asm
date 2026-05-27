Module: F:\DOS\MICROWEB\dev\src\DOS\DOSNet.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: DOSNet_TEXT BYTE USE16 00000828 bytes
0000                          void far ctrlBreakHandler():
0000    50                        PUSH        AX 
0001    51                        PUSH        CX 
0002    52                        PUSH        DX 
0003    53                        PUSH        BX 
0004    54                        PUSH        SP 
0005    55                        PUSH        BP 
0006    56                        PUSH        SI 
0007    57                        PUSH        DI 
0008    1E                        PUSH        DS 
0009    06                        PUSH        ES 
000A    50                        PUSH        AX 
000B    50                        PUSH        AX 
000C    89 E5                     MOV         BP,SP 
000E    FC                        CLD         
000F    B8 00 00                  MOV         AX,DGROUP:CONST 
0012    8E D8                     MOV         DS,AX 
0014    C6 06 00 00 01            MOV         byte ptr char unsigned volatile far CtrlBreakDetected,0x01 
0019    58                        POP         AX 
001A    58                        POP         AX 
001B    07                        POP         ES 
001C    1F                        POP         DS 
001D    5F                        POP         DI 
001E    5E                        POP         SI 
001F    5D                        POP         BP 
0020    5B                        POP         BX 
0021    5B                        POP         BX 
0022    5A                        POP         DX 
0023    59                        POP         CX 
0024    58                        POP         AX 
0025    CF                        IRET        

Routine Size: 38 bytes,    Routine Base: DOSNet_TEXT + 0000

0026                          far DOSNetworkDriver::DOSNetworkDriver():
0026    53                        PUSH        BX 
0027    56                        PUSH        SI 
0028    89 C3                     MOV         BX,AX 
002A    8E DA                     MOV         DS,DX 
002C    C7 07 04 00               MOV         word ptr [BX],offset void (far * const far __vftbl[])()+0x4 
0030    C7 47 02 00 00            MOV         word ptr 0x2[BX],seg void (far * const far __vftbl[])() 
0035    C7 47 14 00 00            MOV         word ptr 0x14[BX],0x0000 
003A    C7 47 16 00 00            MOV         word ptr 0x16[BX],0x0000 
003F    31 C0                     XOR         AX,AX 
0041                          L$1:
0041    89 C2                     MOV         DX,AX 
0043    D1 E2                     SHL         DX,0x01 
0045    D1 E2                     SHL         DX,0x01 
0047    89 DE                     MOV         SI,BX 
0049    01 D6                     ADD         SI,DX 
004B    C7 44 04 00 00            MOV         word ptr 0x4[SI],0x0000 
0050    C7 44 06 00 00            MOV         word ptr 0x6[SI],0x0000 
0055    C7 44 0C 00 00            MOV         word ptr 0xc[SI],0x0000 
005A    C7 44 0E 00 00            MOV         word ptr 0xe[SI],0x0000 
005F    40                        INC         AX 
0060    3D 02 00                  CMP         AX,0x0002 
0063    7C DC                     JL          L$1 
0065    89 D8                     MOV         AX,BX 
0067    8C DA                     MOV         DX,DS 
0069    5E                        POP         SI 
006A    5B                        POP         BX 
006B    CB                        RETF        

Routine Size: 70 bytes,    Routine Base: DOSNet_TEXT + 0026

006C                          void far DOSNetworkDriver::Init():
006C    53                        PUSH        BX 
006D    51                        PUSH        CX 
006E    56                        PUSH        SI 
006F    57                        PUSH        DI 
0070    55                        PUSH        BP 
0071    89 E5                     MOV         BP,SP 
0073    50                        PUSH        AX 
0074    89 C6                     MOV         SI,AX 
0076    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0079    8E DA                     MOV         DS,DX 
007B    C6 44 14 00               MOV         byte ptr 0x14[SI],0x00 
007F    B8 00 00                  MOV         AX,DOSNet_DATA2 
0082    50                        PUSH        AX 
0083    B8 00 00                  MOV         AX,offset L$92 
0086    50                        PUSH        AX 
0087    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
008C    83 C4 04                  ADD         SP,0x0004 
008F    9A 00 00 00 00            CALL        char signed far Utils::parseEnv() 
0094    98                        CBW         
0095    89 C2                     MOV         DX,AX 
0097    50                        PUSH        AX 
0098    B8 00 00                  MOV         AX,DOSNet_DATA2 
009B    50                        PUSH        AX 
009C    B8 18 00                  MOV         AX,offset L$93 
009F    50                        PUSH        AX 
00A0    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
00A5    83 C4 06                  ADD         SP,0x0006 
00A8    85 D2                     TEST        DX,DX 
00AA    74 10                     JE          L$3 
00AC    B8 00 00                  MOV         AX,DOSNet_DATA2 
00AF    50                        PUSH        AX 
00B0    B8 39 00                  MOV         AX,offset L$94 
00B3                          L$2:
00B3    50                        PUSH        AX 
00B4    9A 00 00 00 00            CALL        printf_ 
00B9    E9 8F 01                  JMP         L$18 
00BC                          L$3:
00BC    B8 04 00                  MOV         AX,0x0004 
00BF    50                        PUSH        AX 
00C0    B8 02 00                  MOV         AX,0x0002 
00C3    50                        PUSH        AX 
00C4    B8 00 00                  MOV         AX,DOSNet_DATA2 
00C7    50                        PUSH        AX 
00C8    B8 4F 00                  MOV         AX,offset L$95 
00CB    50                        PUSH        AX 
00CC    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
00D1    83 C4 08                  ADD         SP,0x0008 
00D4    B8 00 00                  MOV         AX,seg void far ctrlBreakHandler() 
00D7    50                        PUSH        AX 
00D8    B8 00 00                  MOV         AX,offset void far ctrlBreakHandler() 
00DB    50                        PUSH        AX 
00DC    89 C3                     MOV         BX,AX 
00DE    B9 00 00                  MOV         CX,seg void far ctrlBreakHandler() 
00E1    BA 04 00                  MOV         DX,0x0004 
00E4    B8 02 00                  MOV         AX,0x0002 
00E7    9A 00 00 00 00            CALL        char signed far Utils::initStack( char unsigned, char unsigned, void (far *)(), void (far *)()) 
00EC    98                        CBW         
00ED    89 C2                     MOV         DX,AX 
00EF    50                        PUSH        AX 
00F0    B8 00 00                  MOV         AX,DOSNet_DATA2 
00F3    50                        PUSH        AX 
00F4    B8 77 00                  MOV         AX,offset L$96 
00F7    50                        PUSH        AX 
00F8    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
00FD    83 C4 06                  ADD         SP,0x0006 
0100    85 D2                     TEST        DX,DX 
0102    74 09                     JE          L$4 
0104    B8 00 00                  MOV         AX,DOSNet_DATA2 
0107    50                        PUSH        AX 
0108    B8 99 00                  MOV         AX,offset L$97 
010B    EB A6                     JMP         L$2 
010D                          L$4:
010D    36 88 16 00 00            MOV         byte ptr SS:char unsigned far mTCP_releaseTimesliceEnabled,DL 
0112    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0115    8A 44 15                  MOV         AL,byte ptr 0x15[SI] 
0118    30 E4                     XOR         AH,AH 
011A    50                        PUSH        AX 
011B    36 A0 00 00               MOV         AL,byte ptr SS:char unsigned far mTCP_sleepCallEnabled 
011F    50                        PUSH        AX 
0120    B8 00 00                  MOV         AX,DOSNet_DATA2 
0123    50                        PUSH        AX 
0124    B8 B6 00                  MOV         AX,offset L$98 
0127    50                        PUSH        AX 
0128    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
012D    83 C4 08                  ADD         SP,0x0008 
0130    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0133    80 7C 17 00               CMP         byte ptr 0x17[SI],0x00 
0137    74 04                     JE          L$5 
0139    31 C0                     XOR         AX,AX 
013B    EB 03                     JMP         L$6 
013D                          L$5:
013D    B8 01 00                  MOV         AX,0x0001 
0140                          L$6:
0140    30 E4                     XOR         AH,AH 
0142    9A 00 00 00 00            CALL        void far Dns::setInitialSendSpin( char unsigned ) 
0147    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
014A    8A 44 17                  MOV         AL,byte ptr 0x17[SI] 
014D    30 E4                     XOR         AH,AH 
014F    50                        PUSH        AX 
0150    B8 00 00                  MOV         AX,DOSNet_DATA2 
0153    50                        PUSH        AX 
0154    B8 EC 00                  MOV         AX,offset L$99 
0157    50                        PUSH        AX 
0158    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
015D    83 C4 06                  ADD         SP,0x0006 
0160    31 C9                     XOR         CX,CX 
0162    EB 09                     JMP         L$8 
0164                          L$7:
0164    41                        INC         CX 
0165    83 F9 02                  CMP         CX,0x0002 
0168    7C 03                     JL          L$8 
016A    E9 B6 00                  JMP         L$16 
016D                          L$8:
016D    B8 B0 08                  MOV         AX,0x08b0 
0170    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
0175    85 D2                     TEST        DX,DX 
0177    75 04                     JNE         L$9 
0179    85 C0                     TEST        AX,AX 
017B    74 05                     JE          L$10 
017D                          L$9:
017D    9A 00 00 00 00            CALL        far HTTPRequest::HTTPRequest() 
0182                          L$10:
0182    89 CB                     MOV         BX,CX 
0184    D1 E3                     SHL         BX,0x01 
0186    D1 E3                     SHL         BX,0x01 
0188    8B 7E FE                  MOV         DI,word ptr -0x2[BP] 
018B    01 F3                     ADD         BX,SI 
018D    8E DF                     MOV         DS,DI 
018F    89 47 04                  MOV         word ptr 0x4[BX],AX 
0192    89 57 06                  MOV         word ptr 0x6[BX],DX 
0195    51                        PUSH        CX 
0196    B8 00 00                  MOV         AX,DOSNet_DATA2 
0199    50                        PUSH        AX 
019A    B8 09 01                  MOV         AX,offset L$100 
019D    50                        PUSH        AX 
019E    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
01A3    83 C4 06                  ADD         SP,0x0006 
01A6    8E DF                     MOV         DS,DI 
01A8    8B 57 04                  MOV         DX,word ptr 0x4[BX] 
01AB    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
01AE    85 C0                     TEST        AX,AX 
01B0    75 14                     JNE         L$11 
01B2    85 D2                     TEST        DX,DX 
01B4    75 10                     JNE         L$11 
01B6    B8 00 00                  MOV         AX,DOSNet_DATA2 
01B9    50                        PUSH        AX 
01BA    B8 2F 01                  MOV         AX,offset L$101 
01BD    50                        PUSH        AX 
01BE    9A 00 00 00 00            CALL        void far Platform::FatalError( char const far *, ... ) 
01C3    83 C4 04                  ADD         SP,0x0004 
01C6                          L$11:
01C6    B8 08 40                  MOV         AX,0x4008 
01C9    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
01CE    85 D2                     TEST        DX,DX 
01D0    75 04                     JNE         L$12 
01D2    85 C0                     TEST        AX,AX 
01D4    74 04                     JE          L$13 
01D6                          L$12:
01D6    0E                        PUSH        CS 
01D7    E8 00 00                  CALL        far DOSTCPSocket::DOSTCPSocket() 
01DA                          L$13:
01DA    89 CB                     MOV         BX,CX 
01DC    D1 E3                     SHL         BX,0x01 
01DE    D1 E3                     SHL         BX,0x01 
01E0    8B 7E FE                  MOV         DI,word ptr -0x2[BP] 
01E3    01 F3                     ADD         BX,SI 
01E5    8E DF                     MOV         DS,DI 
01E7    89 47 0C                  MOV         word ptr 0xc[BX],AX 
01EA    89 57 0E                  MOV         word ptr 0xe[BX],DX 
01ED    51                        PUSH        CX 
01EE    B8 00 00                  MOV         AX,DOSNet_DATA2 
01F1    50                        PUSH        AX 
01F2    B8 5A 01                  MOV         AX,offset L$102 
01F5    50                        PUSH        AX 
01F6    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
01FB    83 C4 06                  ADD         SP,0x0006 
01FE    8E DF                     MOV         DS,DI 
0200    8B 57 0C                  MOV         DX,word ptr 0xc[BX] 
0203    8B 47 0E                  MOV         AX,word ptr 0xe[BX] 
0206    85 C0                     TEST        AX,AX 
0208    74 03                     JE          L$15 
020A                          L$14:
020A    E9 57 FF                  JMP         L$7 
020D                          L$15:
020D    85 D2                     TEST        DX,DX 
020F    75 F9                     JNE         L$14 
0211    B8 00 00                  MOV         AX,DOSNet_DATA2 
0214    50                        PUSH        AX 
0215    B8 7F 01                  MOV         AX,offset L$103 
0218    50                        PUSH        AX 
0219    9A 00 00 00 00            CALL        void far Platform::FatalError( char const far *, ... ) 
021E    83 C4 04                  ADD         SP,0x0004 
0221    EB E7                     JMP         L$14 
0223                          L$16:
0223    B8 00 00                  MOV         AX,DOSNet_DATA2 
0226    50                        PUSH        AX 
0227    B8 A8 01                  MOV         AX,offset L$104 
022A    50                        PUSH        AX 
022B    9A 00 00 00 00            CALL        printf_ 
0230    83 C4 04                  ADD         SP,0x0004 
0233    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0236    C6 44 14 01               MOV         byte ptr 0x14[SI],0x01 
023A    C6 44 16 00               MOV         byte ptr 0x16[SI],0x00 
023E    B8 00 00                  MOV         AX,DOSNet_DATA2 
0241    50                        PUSH        AX 
0242    B8 C7 01                  MOV         AX,offset L$105 
0245                          L$17:
0245    50                        PUSH        AX 
0246    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
024B                          L$18:
024B    83 C4 04                  ADD         SP,0x0004 
024E                          L$19:
024E    89 EC                     MOV         SP,BP 
0250    5D                        POP         BP 
0251                          L$20:
0251    5F                        POP         DI 
0252                          L$21:
0252    5E                        POP         SI 
0253    59                        POP         CX 
0254    5B                        POP         BX 
0255    CB                        RETF        

Routine Size: 490 bytes,    Routine Base: DOSNet_TEXT + 006C

0256                          void far DOSNetworkDriver::Shutdown():
0256    53                        PUSH        BX 
0257    51                        PUSH        CX 
0258    56                        PUSH        SI 
0259    57                        PUSH        DI 
025A    55                        PUSH        BP 
025B    89 E5                     MOV         BP,SP 
025D    50                        PUSH        AX 
025E    50                        PUSH        AX 
025F    89 C6                     MOV         SI,AX 
0261    89 56 FC                  MOV         word ptr -0x4[BP],DX 
0264    8E DA                     MOV         DS,DX 
0266    8A 44 14                  MOV         AL,byte ptr 0x14[SI] 
0269    30 E4                     XOR         AH,AH 
026B    50                        PUSH        AX 
026C    B8 00 00                  MOV         AX,DOSNet_DATA2 
026F    50                        PUSH        AX 
0270    B8 DE 01                  MOV         AX,offset L$106 
0273    50                        PUSH        AX 
0274    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0279    83 C4 06                  ADD         SP,0x0006 
027C    31 C9                     XOR         CX,CX 
027E    EB 09                     JMP         L$23 
0280                          L$22:
0280    41                        INC         CX 
0281    83 F9 02                  CMP         CX,0x0002 
0284    7C 03                     JL          L$23 
0286    E9 91 00                  JMP         L$28 
0289                          L$23:
0289    89 C8                     MOV         AX,CX 
028B    D1 E0                     SHL         AX,0x01 
028D    D1 E0                     SHL         AX,0x01 
028F    8B 7E FC                  MOV         DI,word ptr -0x4[BP] 
0292    89 F3                     MOV         BX,SI 
0294    01 C3                     ADD         BX,AX 
0296    8E DF                     MOV         DS,DI 
0298    8B 57 04                  MOV         DX,word ptr 0x4[BX] 
029B    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
029E    85 C0                     TEST        AX,AX 
02A0    75 04                     JNE         L$24 
02A2    85 D2                     TEST        DX,DX 
02A4    74 1E                     JE          L$25 
02A6                          L$24:
02A6    51                        PUSH        CX 
02A7    B8 00 00                  MOV         AX,DOSNet_DATA2 
02AA    50                        PUSH        AX 
02AB    B8 0A 02                  MOV         AX,offset L$107 
02AE    50                        PUSH        AX 
02AF    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
02B4    83 C4 06                  ADD         SP,0x0006 
02B7    8E DF                     MOV         DS,DI 
02B9    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
02BC    8B 57 06                  MOV         DX,word ptr 0x6[BX] 
02BF    9A 00 00 00 00            CALL        void far HTTPRequest::Stop() 
02C4                          L$25:
02C4    89 C8                     MOV         AX,CX 
02C6    D1 E0                     SHL         AX,0x01 
02C8    D1 E0                     SHL         AX,0x01 
02CA    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
02CD    89 56 FE                  MOV         word ptr -0x2[BP],DX 
02D0    89 F3                     MOV         BX,SI 
02D2    01 C3                     ADD         BX,AX 
02D4    8E DA                     MOV         DS,DX 
02D6    8B 57 0C                  MOV         DX,word ptr 0xc[BX] 
02D9    8B 47 0E                  MOV         AX,word ptr 0xe[BX] 
02DC    85 C0                     TEST        AX,AX 
02DE    75 04                     JNE         L$26 
02E0    85 D2                     TEST        DX,DX 
02E2    74 9C                     JE          L$22 
02E4                          L$26:
02E4    89 D7                     MOV         DI,DX 
02E6    8E D8                     MOV         DS,AX 
02E8    8B 55 04                  MOV         DX,word ptr 0x4[DI] 
02EB    8B 45 06                  MOV         AX,word ptr 0x6[DI] 
02EE    85 C0                     TEST        AX,AX 
02F0    75 04                     JNE         L$27 
02F2    85 D2                     TEST        DX,DX 
02F4    74 8A                     JE          L$22 
02F6                          L$27:
02F6    51                        PUSH        CX 
02F7    B8 00 00                  MOV         AX,DOSNet_DATA2 
02FA    50                        PUSH        AX 
02FB    B8 29 02                  MOV         AX,offset L$108 
02FE    50                        PUSH        AX 
02FF    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0304    83 C4 06                  ADD         SP,0x0006 
0307    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
030A    C5 7F 0C                  LDS         DI,dword ptr 0xc[BX] 
030D    C4 1D                     LES         BX,dword ptr [DI] 
030F    89 F8                     MOV         AX,DI 
0311    8C DA                     MOV         DX,DS 
0313    26 FF 5F 14               CALL        dword ptr ES:0x14[BX] 
0317    E9 66 FF                  JMP         L$22 
031A                          L$28:
031A    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
031D    80 7C 14 00               CMP         byte ptr 0x14[SI],0x00 
0321    74 2C                     JE          L$29 
0323    B8 00 00                  MOV         AX,DOSNet_DATA2 
0326    50                        PUSH        AX 
0327    B8 48 02                  MOV         AX,offset L$109 
032A    50                        PUSH        AX 
032B    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0330    83 C4 04                  ADD         SP,0x0004 
0333    9A 00 00 00 00            CALL        void far Utils::endStack() 
0338    B8 00 00                  MOV         AX,DOSNet_DATA2 
033B    50                        PUSH        AX 
033C    B8 60 02                  MOV         AX,offset L$110 
033F    50                        PUSH        AX 
0340    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0345    83 C4 04                  ADD         SP,0x0004 
0348    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
034B    C6 44 14 00               MOV         byte ptr 0x14[SI],0x00 
034F                          L$29:
034F    B8 00 00                  MOV         AX,DOSNet_DATA2 
0352    50                        PUSH        AX 
0353    B8 77 02                  MOV         AX,offset L$111 
0356    E9 EC FE                  JMP         L$17 

Routine Size: 259 bytes,    Routine Base: DOSNet_TEXT + 0256

0359                          void far DOSNetworkDriver::Update():
0359    53                        PUSH        BX 
035A    56                        PUSH        SI 
035B    89 C6                     MOV         SI,AX 
035D    8E DA                     MOV         DS,DX 
035F    80 7C 14 00               CMP         byte ptr 0x14[SI],0x00 
0363    74 1D                     JE          L$32 
0365    80 7C 15 00               CMP         byte ptr 0x15[SI],0x00 
0369    75 06                     JNE         L$30 
036B    80 7C 16 00               CMP         byte ptr 0x16[SI],0x00 
036F    74 0B                     JE          L$31 
0371                          L$30:
0371    89 F0                     MOV         AX,SI 
0373    8C DA                     MOV         DX,DS 
0375    0E                        PUSH        CS 
0376    E8 00 00                  CALL        void far DOSNetworkDriver::DriveLegacyNetwork() 
0379    5E                        POP         SI 
037A    5B                        POP         BX 
037B    CB                        RETF        
037C                          L$31:
037C    31 DB                     XOR         BX,BX 
037E    0E                        PUSH        CS 
037F    E8 00 00                  CALL        void far DOSNetworkDriver::DriveNetwork( bool ) 
0382                          L$32:
0382    5E                        POP         SI 
0383    5B                        POP         BX 
0384    CB                        RETF        

Routine Size: 44 bytes,    Routine Base: DOSNet_TEXT + 0359

0385                          void far DOSNetworkDriver::UpdateIdle():
0385    53                        PUSH        BX 
0386    56                        PUSH        SI 
0387    89 C6                     MOV         SI,AX 
0389    8E DA                     MOV         DS,DX 
038B    80 7C 14 00               CMP         byte ptr 0x14[SI],0x00 
038F    74 1E                     JE          L$35 
0391    80 7C 15 00               CMP         byte ptr 0x15[SI],0x00 
0395    75 06                     JNE         L$33 
0397    80 7C 16 00               CMP         byte ptr 0x16[SI],0x00 
039B    74 0B                     JE          L$34 
039D                          L$33:
039D    89 F0                     MOV         AX,SI 
039F    8C DA                     MOV         DX,DS 
03A1    0E                        PUSH        CS 
03A2    E8 00 00                  CALL        void far DOSNetworkDriver::DriveLegacyNetwork() 
03A5    5E                        POP         SI 
03A6    5B                        POP         BX 
03A7    CB                        RETF        
03A8                          L$34:
03A8    BB 01 00                  MOV         BX,0x0001 
03AB    0E                        PUSH        CS 
03AC    E8 00 00                  CALL        void far DOSNetworkDriver::DriveNetwork( bool ) 
03AF                          L$35:
03AF    5E                        POP         SI 
03B0    5B                        POP         BX 
03B1    CB                        RETF        

Routine Size: 45 bytes,    Routine Base: DOSNet_TEXT + 0385

03B2                          void far DOSNetworkDriver::DriveLegacyNetwork():
03B2    53                        PUSH        BX 
03B3    51                        PUSH        CX 
03B4    55                        PUSH        BP 
03B5    31 ED                     XOR         BP,BP 
03B7    89 C3                     MOV         BX,AX 
03B9    89 D1                     MOV         CX,DX 
03BB    30 D2                     XOR         DL,DL 
03BD    EB 0C                     JMP         L$37 
03BF                          L$36:
03BF    9A 00 00 00 00            CALL        void far Packet_process_internal() 
03C4    FE C2                     INC         DL 
03C6    80 FA 05                  CMP         DL,0x05 
03C9    73 1F                     JAE         L$38 
03CB                          L$37:
03CB    36 A0 00 00               MOV         AL,byte ptr SS:char unsigned far Buffer_first 
03CF    3A 86 00 00               CMP         AL,byte ptr char unsigned far Buffer_next[BP] 
03D3    75 EA                     JNE         L$36 
03D5    80 BE 00 00 00            CMP         byte ptr char unsigned far mTCP_sleepCallEnabled[BP],0x00 
03DA    74 0E                     JE          L$38 
03DC    CD 28                     INT         0x28 
03DE    80 BE 00 00 00            CMP         byte ptr char unsigned far mTCP_releaseTimesliceEnabled[BP],0x00 
03E3    74 05                     JE          L$38 
03E5    B8 80 16                  MOV         AX,0x1680 
03E8    CD 2F                     INT         0x2f 
03EA                          L$38:
03EA    80 BE 00 00 00            CMP         byte ptr char unsigned far Ip::fragsInReassembly[BP],0x00 
03EF    74 05                     JE          L$39 
03F1    9A 00 00 00 00            CALL        void far Ip::purgeOverdue() 
03F6                          L$39:
03F6    83 BE 00 00 00            CMP         word ptr short unsigned far Arp::pendingEntries[BP],0x0000 
03FB    74 05                     JE          L$40 
03FD    9A 00 00 00 00            CALL        void far Arp::driveArp2() 
0402                          L$40:
0402    83 BE 00 00 00            CMP         word ptr short unsigned far Tcp::Pending_Sent[BP],0x0000 
0407    75 07                     JNE         L$41 
0409    83 BE 00 00 00            CMP         word ptr short unsigned far Tcp::Pending_Outgoing[BP],0x0000 
040E    74 05                     JE          L$42 
0410                          L$41:
0410    9A 00 00 00 00            CALL        void far Tcp::drivePackets2() 
0415                          L$42:
0415    80 BE 00 00 00            CMP         byte ptr char unsigned far Dns::queryPending[BP],0x00 
041A    74 05                     JE          L$43 
041C    9A 00 00 00 00            CALL        void far Dns::drivePendingQuery1() 
0421                          L$43:
0421    89 D8                     MOV         AX,BX 
0423    89 CA                     MOV         DX,CX 
0425    0E                        PUSH        CS 
0426    E8 00 00                  CALL        void far DOSNetworkDriver::DriveRequests() 
0429    5D                        POP         BP 
042A    59                        POP         CX 
042B    5B                        POP         BX 
042C    CB                        RETF        

Routine Size: 123 bytes,    Routine Base: DOSNet_TEXT + 03B2

042D                          void far DOSNetworkDriver::DriveNetwork( bool ):
042D    51                        PUSH        CX 
042E    56                        PUSH        SI 
042F    89 C6                     MOV         SI,AX 
0431    89 D1                     MOV         CX,DX 
0433    84 DB                     TEST        BL,BL 
0435    74 02                     JE          L$44 
0437    B3 01                     MOV         BL,0x01 
0439                          L$44:
0439    30 FF                     XOR         BH,BH 
043B    89 F0                     MOV         AX,SI 
043D    89 CA                     MOV         DX,CX 
043F    0E                        PUSH        CS 
0440    E8 00 00                  CALL        void far DOSNetworkDriver::ProcessPackets( bool ) 
0443    36 83 3E 00 00 00         CMP         word ptr SS:short unsigned far Arp::pendingEntries,0x0000 
0449    74 05                     JE          L$45 
044B    9A 00 00 00 00            CALL        void far Arp::driveArp2() 
0450                          L$45:
0450    36 83 3E 00 00 00         CMP         word ptr SS:short unsigned far Tcp::Pending_Sent,0x0000 
0456    75 08                     JNE         L$46 
0458    36 83 3E 00 00 00         CMP         word ptr SS:short unsigned far Tcp::Pending_Outgoing,0x0000 
045E    74 05                     JE          L$47 
0460                          L$46:
0460    9A 00 00 00 00            CALL        void far Tcp::drivePackets2() 
0465                          L$47:
0465    36 80 3E 00 00 00         CMP         byte ptr SS:char unsigned far Dns::queryPending,0x00 
046B    74 05                     JE          L$48 
046D    9A 00 00 00 00            CALL        void far Dns::drivePendingQuery1() 
0472                          L$48:
0472    89 F0                     MOV         AX,SI 
0474    89 CA                     MOV         DX,CX 
0476    0E                        PUSH        CS 
0477    E8 00 00                  CALL        void far DOSNetworkDriver::DriveRequests() 
047A    5E                        POP         SI 
047B    59                        POP         CX 
047C    CB                        RETF        

Routine Size: 80 bytes,    Routine Base: DOSNet_TEXT + 042D

047D                          void far DOSNetworkDriver::DriveRequests():
047D    53                        PUSH        BX 
047E    51                        PUSH        CX 
047F    56                        PUSH        SI 
0480    57                        PUSH        DI 
0481    89 C7                     MOV         DI,AX 
0483    89 D6                     MOV         SI,DX 
0485    31 C9                     XOR         CX,CX 
0487                          L$49:
0487    89 C8                     MOV         AX,CX 
0489    D1 E0                     SHL         AX,0x01 
048B    D1 E0                     SHL         AX,0x01 
048D    8E DE                     MOV         DS,SI 
048F    89 FB                     MOV         BX,DI 
0491    01 C3                     ADD         BX,AX 
0493    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
0496    8B 57 06                  MOV         DX,word ptr 0x6[BX] 
0499    9A 00 00 00 00            CALL        void far HTTPRequest::Update() 
049E    41                        INC         CX 
049F    83 F9 02                  CMP         CX,0x0002 
04A2    7C E3                     JL          L$49 
04A4    E9 AA FD                  JMP         L$20 

Routine Size: 42 bytes,    Routine Base: DOSNet_TEXT + 047D

04A7                          void far DOSNetworkDriver::ProcessPackets( bool ):
04A7    55                        PUSH        BP 
04A8    31 ED                     XOR         BP,BP 
04AA    84 DB                     TEST        BL,BL 
04AC    74 38                     JE          L$53 
04AE    30 D2                     XOR         DL,DL 
04B0    EB 0C                     JMP         L$51 
04B2                          L$50:
04B2    9A 00 00 00 00            CALL        void far Packet_process_internal() 
04B7    FE C2                     INC         DL 
04B9    80 FA 05                  CMP         DL,0x05 
04BC    73 1F                     JAE         L$52 
04BE                          L$51:
04BE    8A 9E 00 00               MOV         BL,byte ptr char unsigned far Buffer_first[BP] 
04C2    3A 9E 00 00               CMP         BL,byte ptr char unsigned far Buffer_next[BP] 
04C6    75 EA                     JNE         L$50 
04C8    80 BE 00 00 00            CMP         byte ptr char unsigned far mTCP_sleepCallEnabled[BP],0x00 
04CD    74 0E                     JE          L$52 
04CF    CD 28                     INT         0x28 
04D1    80 BE 00 00 00            CMP         byte ptr char unsigned far mTCP_releaseTimesliceEnabled[BP],0x00 
04D6    74 05                     JE          L$52 
04D8    B8 80 16                  MOV         AX,0x1680 
04DB    CD 2F                     INT         0x2f 
04DD                          L$52:
04DD    80 BE 00 00 00            CMP         byte ptr char unsigned far Ip::fragsInReassembly[BP],0x00 
04E2    74 28                     JE          L$58 
04E4    EB 21                     JMP         L$57 
04E6                          L$53:
04E6    30 D2                     XOR         DL,DL 
04E8    EB 0C                     JMP         L$55 
04EA                          L$54:
04EA    9A 00 00 00 00            CALL        void far Packet_process_internal() 
04EF    FE C2                     INC         DL 
04F1    80 FA 05                  CMP         DL,0x05 
04F4    73 0A                     JAE         L$56 
04F6                          L$55:
04F6    8A 9E 00 00               MOV         BL,byte ptr char unsigned far Buffer_first[BP] 
04FA    3A 9E 00 00               CMP         BL,byte ptr char unsigned far Buffer_next[BP] 
04FE    75 EA                     JNE         L$54 
0500                          L$56:
0500    80 BE 00 00 00            CMP         byte ptr char unsigned far Ip::fragsInReassembly[BP],0x00 
0505    74 05                     JE          L$58 
0507                          L$57:
0507    9A 00 00 00 00            CALL        void far Ip::purgeOverdue() 
050C                          L$58:
050C    5D                        POP         BP 
050D    CB                        RETF        

Routine Size: 103 bytes,    Routine Base: DOSNet_TEXT + 04A7

050E                          HTTPRequest far * far DOSNetworkDriver::CreateRequest():
050E    53                        PUSH        BX 
050F    56                        PUSH        SI 
0510    57                        PUSH        DI 
0511    89 C6                     MOV         SI,AX 
0513    8E DA                     MOV         DS,DX 
0515    80 7C 14 00               CMP         byte ptr 0x14[SI],0x00 
0519    74 24                     JE          L$61 
051B    31 C0                     XOR         AX,AX 
051D    EB 06                     JMP         L$60 
051F                          L$59:
051F    40                        INC         AX 
0520    3D 02 00                  CMP         AX,0x0002 
0523    7D 1A                     JGE         L$61 
0525                          L$60:
0525    89 C2                     MOV         DX,AX 
0527    D1 E2                     SHL         DX,0x01 
0529    D1 E2                     SHL         DX,0x01 
052B    89 F3                     MOV         BX,SI 
052D    01 D3                     ADD         BX,DX 
052F    C4 7F 04                  LES         DI,dword ptr 0x4[BX] 
0532    26 8A 15                  MOV         DL,byte ptr ES:[DI] 
0535    84 D2                     TEST        DL,DL 
0537    75 E6                     JNE         L$59 
0539    89 F8                     MOV         AX,DI 
053B    8C C2                     MOV         DX,ES 
053D    EB 04                     JMP         L$62 
053F                          L$61:
053F    31 C0                     XOR         AX,AX 
0541    31 D2                     XOR         DX,DX 
0543                          L$62:
0543    5F                        POP         DI 
0544    5E                        POP         SI 
0545    5B                        POP         BX 
0546                          L$63:
0546    CB                        RETF        

Routine Size: 57 bytes,    Routine Base: DOSNet_TEXT + 050E

0547                          void far DOSNetworkDriver::DestroyRequest( HTTPRequest far * ):
0547    89 D8                     MOV         AX,BX 
0549    89 CA                     MOV         DX,CX 
054B    85 C9                     TEST        CX,CX 
054D    75 04                     JNE         L$64 
054F    85 DB                     TEST        BX,BX 
0551    74 F3                     JE          L$63 
0553                          L$64:
0553    EA 00 00 00 00            JMP         void far HTTPRequest::Stop() 

Routine Size: 17 bytes,    Routine Base: DOSNet_TEXT + 0547

0558                          int far DOSNetworkDriver::ResolveAddress( char const far *, char unsigned far *, bool ):
0558    55                        PUSH        BP 
0559    89 E5                     MOV         BP,SP 
055B    89 D8                     MOV         AX,BX 
055D    89 CA                     MOV         DX,CX 
055F    80 7E 0A 00               CMP         byte ptr 0xa[BP],0x00 
0563    74 05                     JE          L$65 
0565    BB 01 00                  MOV         BX,0x0001 
0568    EB 02                     JMP         L$66 
056A                          L$65:
056A    31 DB                     XOR         BX,BX 
056C                          L$66:
056C    30 FF                     XOR         BH,BH 
056E    53                        PUSH        BX 
056F    8B 5E 06                  MOV         BX,word ptr 0x6[BP] 
0572    8B 4E 08                  MOV         CX,word ptr 0x8[BP] 
0575    9A 00 00 00 00            CALL        char signed far Dns::resolve( char const far *, char unsigned far *, char unsigned ) 
057A    98                        CBW         
057B    5D                        POP         BP 
057C    CA 06 00                  RETF        0x0006 

Routine Size: 39 bytes,    Routine Base: DOSNet_TEXT + 0558

057F                          NetworkTCPSocket far * far DOSNetworkDriver::CreateSocket():
057F    53                        PUSH        BX 
0580    51                        PUSH        CX 
0581    56                        PUSH        SI 
0582    57                        PUSH        DI 
0583    55                        PUSH        BP 
0584    89 E5                     MOV         BP,SP 
0586    50                        PUSH        AX 
0587    50                        PUSH        AX 
0588    89 C7                     MOV         DI,AX 
058A    31 C0                     XOR         AX,AX 
058C    EB 06                     JMP         L$68 
058E                          L$67:
058E    40                        INC         AX 
058F    3D 02 00                  CMP         AX,0x0002 
0592    7D 50                     JGE         L$70 
0594                          L$68:
0594    89 C6                     MOV         SI,AX 
0596    D1 E6                     SHL         SI,0x01 
0598    D1 E6                     SHL         SI,0x01 
059A    89 56 FE                  MOV         word ptr -0x2[BP],DX 
059D    01 FE                     ADD         SI,DI 
059F    8E DA                     MOV         DS,DX 
05A1    C5 5C 0C                  LDS         BX,dword ptr 0xc[SI] 
05A4    8B 4F 04                  MOV         CX,word ptr 0x4[BX] 
05A7    8B 5F 06                  MOV         BX,word ptr 0x6[BX] 
05AA    85 DB                     TEST        BX,BX 
05AC    75 E0                     JNE         L$67 
05AE    85 C9                     TEST        CX,CX 
05B0    75 DC                     JNE         L$67 
05B2    9A 00 00 00 00            CALL        TcpSocket far * far TcpSocketMgr::getSocket() 
05B7    85 D2                     TEST        DX,DX 
05B9    75 04                     JNE         L$69 
05BB    85 C0                     TEST        AX,AX 
05BD    74 25                     JE          L$70 
05BF                          L$69:
05BF    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
05C2    8B 7C 0C                  MOV         DI,word ptr 0xc[SI] 
05C5    8B 5C 0E                  MOV         BX,word ptr 0xe[SI] 
05C8    89 5E FC                  MOV         word ptr -0x4[BP],BX 
05CB    89 C3                     MOV         BX,AX 
05CD    89 D1                     MOV         CX,DX 
05CF    89 F8                     MOV         AX,DI 
05D1    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
05D4    0E                        PUSH        CS 
05D5    E8 00 00                  CALL        void far DOSTCPSocket::SetSock( TcpSocket far * ) 
05D8    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
05DB    8B 44 0C                  MOV         AX,word ptr 0xc[SI] 
05DE    8B 54 0E                  MOV         DX,word ptr 0xe[SI] 
05E1    E9 6A FC                  JMP         L$19 
05E4                          L$70:
05E4    31 C0                     XOR         AX,AX 
05E6    31 D2                     XOR         DX,DX 
05E8    E9 63 FC                  JMP         L$19 

Routine Size: 108 bytes,    Routine Base: DOSNet_TEXT + 057F

05EB                          void far DOSNetworkDriver::DestroySocket( NetworkTCPSocket far * ):
05EB    56                        PUSH        SI 
05EC    8E D9                     MOV         DS,CX 
05EE    C4 37                     LES         SI,dword ptr [BX] 
05F0    89 D8                     MOV         AX,BX 
05F2    89 CA                     MOV         DX,CX 
05F4    26 FF 5C 14               CALL        dword ptr ES:0x14[SI] 
05F8    5E                        POP         SI 
05F9    CB                        RETF        

Routine Size: 15 bytes,    Routine Base: DOSNet_TEXT + 05EB

05FA                          void far DOSNetworkDriver::LogDriverStats( char const far * ):
05FA    55                        PUSH        BP 
05FB    31 ED                     XOR         BP,BP 
05FD    36 A0 00 00               MOV         AL,byte ptr SS:char unsigned far TcpBuffer::allocatedXmitBuffers 
0601    30 E4                     XOR         AH,AH 
0603    50                        PUSH        AX 
0604    36 A0 00 00               MOV         AL,byte ptr SS:char unsigned far TcpBuffer::freeXmitBuffers 
0608    50                        PUSH        AX 
0609    FF B6 00 00               PUSH        word ptr short unsigned far Tcp::Pending_Outgoing[BP] 
060D    FF B6 00 00               PUSH        word ptr short unsigned far Tcp::Pending_Sent[BP] 
0611    FF B6 02 00               PUSH        word ptr long unsigned far Tcp::SentZeroWindowProbe+0x2[BP] 
0615    FF B6 00 00               PUSH        word ptr long unsigned far Tcp::SentZeroWindowProbe[BP] 
0619    FF B6 02 00               PUSH        word ptr long unsigned far Tcp::OurWindowReopened+0x2[BP] 
061D    FF B6 00 00               PUSH        word ptr long unsigned far Tcp::OurWindowReopened[BP] 
0621    FF B6 02 00               PUSH        word ptr long unsigned far Tcp::ChecksumErrors+0x2[BP] 
0625    FF B6 00 00               PUSH        word ptr long unsigned far Tcp::ChecksumErrors[BP] 
0629    FF B6 02 00               PUSH        word ptr long unsigned far Tcp::Packets_DroppedNoSpace+0x2[BP] 
062D    FF B6 00 00               PUSH        word ptr long unsigned far Tcp::Packets_DroppedNoSpace[BP] 
0631    FF B6 02 00               PUSH        word ptr long unsigned far Tcp::Packets_SeqOrAckError+0x2[BP] 
0635    FF B6 00 00               PUSH        word ptr long unsigned far Tcp::Packets_SeqOrAckError[BP] 
0639    FF B6 02 00               PUSH        word ptr long unsigned far Tcp::Packets_Retransmitted+0x2[BP] 
063D    FF B6 00 00               PUSH        word ptr long unsigned far Tcp::Packets_Retransmitted[BP] 
0641    FF B6 02 00               PUSH        word ptr long unsigned far Tcp::Packets_Sent+0x2[BP] 
0645    FF B6 00 00               PUSH        word ptr long unsigned far Tcp::Packets_Sent[BP] 
0649    FF B6 02 00               PUSH        word ptr long unsigned far Tcp::Packets_Received+0x2[BP] 
064D    FF B6 00 00               PUSH        word ptr long unsigned far Tcp::Packets_Received[BP] 
0651    36 A0 00 00               MOV         AL,byte ptr SS:char unsigned far Buffer_lowFreeCount 
0655    50                        PUSH        AX 
0656    FF B6 02 00               PUSH        word ptr long unsigned far Packets_send_retries+0x2[BP] 
065A    FF B6 00 00               PUSH        word ptr long unsigned far Packets_send_retries[BP] 
065E    FF B6 02 00               PUSH        word ptr long unsigned far Packets_send_errs+0x2[BP] 
0662    FF B6 00 00               PUSH        word ptr long unsigned far Packets_send_errs[BP] 
0666    FF B6 02 00               PUSH        word ptr long unsigned far Packets_sent+0x2[BP] 
066A    FF B6 00 00               PUSH        word ptr long unsigned far Packets_sent[BP] 
066E    FF B6 02 00               PUSH        word ptr long unsigned far Packets_dropped+0x2[BP] 
0672    FF B6 00 00               PUSH        word ptr long unsigned far Packets_dropped[BP] 
0676    FF B6 02 00               PUSH        word ptr long unsigned far Packets_received+0x2[BP] 
067A    FF B6 00 00               PUSH        word ptr long unsigned far Packets_received[BP] 
067E    9A 00 00 00 00            CALL        clock_ 
0683    52                        PUSH        DX 
0684    50                        PUSH        AX 
0685    51                        PUSH        CX 
0686    53                        PUSH        BX 
0687    B8 00 00                  MOV         AX,DOSNet_DATA2 
068A    50                        PUSH        AX 
068B    B8 95 02                  MOV         AX,offset L$112 
068E    50                        PUSH        AX 
068F    9A 00 00 00 00            CALL        void far App::LogNetworkStats( char const far *, ... ) 
0694    83 C4 4A                  ADD         SP,0x004a 
0697    5D                        POP         BP 
0698    CB                        RETF        

Routine Size: 159 bytes,    Routine Base: DOSNet_TEXT + 05FA

0699                          far DOSTCPSocket::DOSTCPSocket():
0699    53                        PUSH        BX 
069A    89 C3                     MOV         BX,AX 
069C    8E DA                     MOV         DS,DX 
069E    C7 07 04 00               MOV         word ptr [BX],offset void (far * const far __vftbl[])()+0x4 
06A2    C7 47 02 00 00            MOV         word ptr 0x2[BX],seg void (far * const far __vftbl[])() 
06A7    C7 47 04 00 00            MOV         word ptr 0x4[BX],0x0000 
06AC    C7 47 06 00 00            MOV         word ptr 0x6[BX],0x0000 
06B1    5B                        POP         BX 
06B2    CB                        RETF        

Routine Size: 26 bytes,    Routine Base: DOSNet_TEXT + 0699

06B3                          void far DOSTCPSocket::SetSock( TcpSocket far * ):
06B3    56                        PUSH        SI 
06B4    89 C6                     MOV         SI,AX 
06B6    8E DA                     MOV         DS,DX 
06B8    89 5C 04                  MOV         word ptr 0x4[SI],BX 
06BB    89 4C 06                  MOV         word ptr 0x6[SI],CX 
06BE    8B 5C 04                  MOV         BX,word ptr 0x4[SI] 
06C1    85 C9                     TEST        CX,CX 
06C3    75 04                     JNE         L$71 
06C5    85 DB                     TEST        BX,BX 
06C7    74 18                     JE          L$72 
06C9                          L$71:
06C9    8E C1                     MOV         ES,CX 
06CB    26 89 97 BE 00            MOV         word ptr ES:0xbe[BX],DX 
06D0    8D 4C 08                  LEA         CX,0x8[SI] 
06D3    26 89 8F BC 00            MOV         word ptr ES:0xbc[BX],CX 
06D8    C5 5C 04                  LDS         BX,dword ptr 0x4[SI] 
06DB    C7 87 C6 00 00 40         MOV         word ptr 0xc6[BX],0x4000 
06E1                          L$72:
06E1    5E                        POP         SI 
06E2    CB                        RETF        

Routine Size: 48 bytes,    Routine Base: DOSNet_TEXT + 06B3

06E3                          int far DOSTCPSocket::Send( char unsigned far *, int ):
06E3    56                        PUSH        SI 
06E4    55                        PUSH        BP 
06E5    89 E5                     MOV         BP,SP 
06E7    89 C6                     MOV         SI,AX 
06E9    8E DA                     MOV         DS,DX 
06EB    8B 54 04                  MOV         DX,word ptr 0x4[SI] 
06EE    8B 44 06                  MOV         AX,word ptr 0x6[SI] 
06F1    85 C0                     TEST        AX,AX 
06F3    75 09                     JNE         L$73 
06F5    85 D2                     TEST        DX,DX 
06F7    75 05                     JNE         L$73 
06F9    B8 FF FF                  MOV         AX,0xffff 
06FC    EB 0D                     JMP         L$74 
06FE                          L$73:
06FE    FF 76 08                  PUSH        word ptr 0x8[BP] 
0701    89 D0                     MOV         AX,DX 
0703    8B 54 06                  MOV         DX,word ptr 0x6[SI] 
0706    9A 00 00 00 00            CALL        short far TcpSocket::send( char unsigned far *, short unsigned ) 
070B                          L$74:
070B    5D                        POP         BP 
070C                          L$75:
070C    5E                        POP         SI 
070D    CA 02 00                  RETF        0x0002 

Routine Size: 45 bytes,    Routine Base: DOSNet_TEXT + 06E3

0710                          int far DOSTCPSocket::Receive( char unsigned far *, int ):
0710    56                        PUSH        SI 
0711    55                        PUSH        BP 
0712    89 E5                     MOV         BP,SP 
0714    89 C6                     MOV         SI,AX 
0716    8E DA                     MOV         DS,DX 
0718    8B 54 04                  MOV         DX,word ptr 0x4[SI] 
071B    8B 44 06                  MOV         AX,word ptr 0x6[SI] 
071E    85 C0                     TEST        AX,AX 
0720    75 09                     JNE         L$76 
0722    85 D2                     TEST        DX,DX 
0724    75 05                     JNE         L$76 
0726    B8 FF FF                  MOV         AX,0xffff 
0729    EB E0                     JMP         L$74 
072B                          L$76:
072B    FF 76 08                  PUSH        word ptr 0x8[BP] 
072E    89 D0                     MOV         AX,DX 
0730    8B 54 06                  MOV         DX,word ptr 0x6[SI] 
0733    9A 00 00 00 00            CALL        short far TcpSocket::recv( char unsigned far *, short unsigned ) 
0738    EB D1                     JMP         L$74 

Routine Size: 42 bytes,    Routine Base: DOSNet_TEXT + 0710

073A                          int far DOSTCPSocket::Connect( char unsigned far *, int ):
073A    56                        PUSH        SI 
073B    57                        PUSH        DI 
073C    55                        PUSH        BP 
073D    89 E5                     MOV         BP,SP 
073F    89 C6                     MOV         SI,AX 
0741    89 D7                     MOV         DI,DX 
0743    89 DA                     MOV         DX,BX 
0745    9A 00 00 00 00            CALL        rand_ 
074A    80 C4 08                  ADD         AH,0x08 
074D    89 C3                     MOV         BX,AX 
074F    FF 76 0A                  PUSH        word ptr 0xa[BP] 
0752    51                        PUSH        CX 
0753    52                        PUSH        DX 
0754    8E DF                     MOV         DS,DI 
0756    8B 44 04                  MOV         AX,word ptr 0x4[SI] 
0759    8B 54 06                  MOV         DX,word ptr 0x6[SI] 
075C    9A 00 00 00 00            CALL        char signed far TcpSocket::connectNonBlocking( short unsigned, char unsigned far *, short unsigned ) 
0761    98                        CBW         
0762    5D                        POP         BP 
0763    5F                        POP         DI 
0764    EB A6                     JMP         L$75 

Routine Size: 44 bytes,    Routine Base: DOSNet_TEXT + 073A

0766                          bool far DOSTCPSocket::IsConnectComplete():
0766    53                        PUSH        BX 
0767    56                        PUSH        SI 
0768    89 C3                     MOV         BX,AX 
076A    8E DA                     MOV         DS,DX 
076C    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
076F    8B 57 06                  MOV         DX,word ptr 0x6[BX] 
0772    85 D2                     TEST        DX,DX 
0774    75 04                     JNE         L$77 
0776    85 C0                     TEST        AX,AX 
0778    74 14                     JE          L$79 
077A                          L$77:
077A    89 C6                     MOV         SI,AX 
077C    8E DA                     MOV         DS,DX 
077E    8A 44 20                  MOV         AL,byte ptr 0x20[SI] 
0781    3C 05                     CMP         AL,0x05 
0783    74 04                     JE          L$78 
0785    3C 06                     CMP         AL,0x06 
0787    75 05                     JNE         L$79 
0789                          L$78:
0789    B0 01                     MOV         AL,0x01 
078B    5E                        POP         SI 
078C    5B                        POP         BX 
078D    CB                        RETF        
078E                          L$79:
078E    30 C0                     XOR         AL,AL 
0790    5E                        POP         SI 
0791    5B                        POP         BX 
0792    CB                        RETF        

Routine Size: 45 bytes,    Routine Base: DOSNet_TEXT + 0766

0793                          bool far DOSTCPSocket::IsClosed():
0793    53                        PUSH        BX 
0794    56                        PUSH        SI 
0795    89 C3                     MOV         BX,AX 
0797    8E DA                     MOV         DS,DX 
0799    8B 57 04                  MOV         DX,word ptr 0x4[BX] 
079C    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
079F    85 C0                     TEST        AX,AX 
07A1    75 04                     JNE         L$80 
07A3    85 D2                     TEST        DX,DX 
07A5    74 0A                     JE          L$81 
07A7                          L$80:
07A7    89 D6                     MOV         SI,DX 
07A9    8E D8                     MOV         DS,AX 
07AB    80 7C 20 01               CMP         byte ptr 0x20[SI],0x01 
07AF    75 05                     JNE         L$82 
07B1                          L$81:
07B1    B0 01                     MOV         AL,0x01 
07B3    5E                        POP         SI 
07B4    5B                        POP         BX 
07B5    CB                        RETF        
07B6                          L$82:
07B6    30 C0                     XOR         AL,AL 
07B8    5E                        POP         SI 
07B9    5B                        POP         BX 
07BA    CB                        RETF        

Routine Size: 40 bytes,    Routine Base: DOSNet_TEXT + 0793

07BB                          void far DOSTCPSocket::RefreshReceiveWindow():
07BB    53                        PUSH        BX 
07BC    56                        PUSH        SI 
07BD    89 C3                     MOV         BX,AX 
07BF    8E DA                     MOV         DS,DX 
07C1    8B 57 04                  MOV         DX,word ptr 0x4[BX] 
07C4    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
07C7    85 C0                     TEST        AX,AX 
07C9    75 04                     JNE         L$83 
07CB    85 D2                     TEST        DX,DX 
07CD    74 20                     JE          L$84 
07CF                          L$83:
07CF    89 D6                     MOV         SI,DX 
07D1    8E C0                     MOV         ES,AX 
07D3    26 80 7C 20 05            CMP         byte ptr ES:0x20[SI],0x05 
07D8    75 15                     JNE         L$84 
07DA    8E D8                     MOV         DS,AX 
07DC    8B 84 C4 00               MOV         AX,word ptr 0xc4[SI] 
07E0    3B 84 C6 00               CMP         AX,word ptr 0xc6[SI] 
07E4    73 09                     JAE         L$84 
07E6    89 D0                     MOV         AX,DX 
07E8    8C C2                     MOV         DX,ES 
07EA    9A 00 00 00 00            CALL        void far TcpSocket::sendWindowUpdateAck() 
07EF                          L$84:
07EF    5E                        POP         SI 
07F0    5B                        POP         BX 
07F1    CB                        RETF        

Routine Size: 55 bytes,    Routine Base: DOSNet_TEXT + 07BB

07F2                          void far DOSTCPSocket::Close():
07F2    53                        PUSH        BX 
07F3    51                        PUSH        CX 
07F4    56                        PUSH        SI 
07F5    89 C3                     MOV         BX,AX 
07F7    8E DA                     MOV         DS,DX 
07F9    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
07FC    8B 57 06                  MOV         DX,word ptr 0x6[BX] 
07FF    85 D2                     TEST        DX,DX 
0801    75 07                     JNE         L$86 
0803    85 C0                     TEST        AX,AX 
0805    75 03                     JNE         L$86 
0807                          L$85:
0807    E9 48 FA                  JMP         L$21 
080A                          L$86:
080A    89 C1                     MOV         CX,AX 
080C    89 D6                     MOV         SI,DX 
080E    C7 47 04 00 00            MOV         word ptr 0x4[BX],0x0000 
0813    C7 47 06 00 00            MOV         word ptr 0x6[BX],0x0000 
0818    9A 00 00 00 00            CALL        void far TcpSocket::closeNonblocking() 
081D    89 C8                     MOV         AX,CX 
081F    89 F2                     MOV         DX,SI 
0821    9A 00 00 00 00            CALL        char signed far TcpSocketMgr::freeSocket( TcpSocket far * ) 
0826    EB DF                     JMP         L$85 

Routine Size: 54 bytes,    Routine Base: DOSNet_TEXT + 07F2

No disassembly errors

List of external references

SYMBOL
-------
char signed far Dns::resolve( char const far *, char unsigned far *, char unsigned )
			0576 
char signed far TcpSocket::connectNonBlocking( short unsigned, char unsigned far *, short unsigned )
			075D 
char signed far TcpSocketMgr::freeSocket( TcpSocket far * )
			0822 
char signed far Utils::initStack( char unsigned, char unsigned, void (far *)(), void (far *)())
			00E8 
char signed far Utils::parseEnv()
			0090 
char unsigned far Buffer_first
			03CD 04C0 04F8 
char unsigned far Buffer_lowFreeCount
			0653 
char unsigned far Buffer_next
			03D1 04C4 04FC 
char unsigned far Dns::queryPending
			0417 0468 
char unsigned far Ip::fragsInReassembly
			03EC 04DF 0502 
char unsigned far mTCP_releaseTimesliceEnabled
			0110 03E0 04D3 
char unsigned far mTCP_sleepCallEnabled
			011D 03D7 04CA 
char unsigned far TcpBuffer::allocatedXmitBuffers
			05FF 
char unsigned far TcpBuffer::freeXmitBuffers
			0606 
char unsigned volatile far CtrlBreakDetected
			0016 
clock_			067F 
far DOSTCPSocket::DOSTCPSocket()
			01D8 
far HTTPRequest::HTTPRequest()
			017E 
long unsigned far Packets_dropped
			0670 0674 
long unsigned far Packets_received
			0678 067C 
long unsigned far Packets_send_errs
			0660 0664 
long unsigned far Packets_send_retries
			0658 065C 
long unsigned far Packets_sent
			0668 066C 
long unsigned far Tcp::ChecksumErrors
			0623 0627 
long unsigned far Tcp::OurWindowReopened
			061B 061F 
long unsigned far Tcp::Packets_DroppedNoSpace
			062B 062F 
long unsigned far Tcp::Packets_Received
			064B 064F 
long unsigned far Tcp::Packets_Retransmitted
			063B 063F 
long unsigned far Tcp::Packets_Sent
			0643 0647 
long unsigned far Tcp::Packets_SeqOrAckError
			0633 0637 
long unsigned far Tcp::SentZeroWindowProbe
			0613 0617 
printf_			00B5 022C 
rand_			0746 
short far TcpSocket::recv( char unsigned far *, short unsigned )
			0734 
short far TcpSocket::send( char unsigned far *, short unsigned )
			0707 
short unsigned far Arp::pendingEntries
			03F8 0446 
short unsigned far Tcp::Pending_Outgoing
			040B 045B 060B 
short unsigned far Tcp::Pending_Sent
			0404 0453 060F 
TcpSocket far * far TcpSocketMgr::getSocket()
			05B3 
void (far * const far __vftbl[])()
			002E 0033 
void (far * const far __vftbl[])()
			06A0 06A5 
void far * far operator new( int unsigned )
			0171 01CA 
void far App::LogNetworkStats( char const far *, ... )
			0690 
void far Arp::driveArp2()
			03FE 044C 
void far ctrlBreakHandler()
			00D5 00D9 00DF 
void far Dns::drivePendingQuery1()
			041D 046E 
void far Dns::setInitialSendSpin( char unsigned )
			0143 
void far DOSNetworkDriver::DriveLegacyNetwork()
			0377 03A3 
void far DOSNetworkDriver::DriveNetwork( bool )
			0380 03AD 
void far DOSNetworkDriver::DriveRequests()
			0427 0478 
void far DOSNetworkDriver::ProcessPackets( bool )
			0441 
void far DOSTCPSocket::SetSock( TcpSocket far * )
			05D6 
void far HTTPRequest::Stop()
			02C0 0554 
void far HTTPRequest::Update()
			049A 
void far Ip::purgeOverdue()
			03F2 0508 
void far MemoryDebugLog( char const far *, ... )
			0088 00A1 00CD 00F9 0129 0159 019F 01F7 0247 0275 02B0 0300 032C 0341 
void far Packet_process_internal()
			03C0 04B3 04EB 
void far Platform::FatalError( char const far *, ... )
			01BF 021A 
void far Tcp::drivePackets2()
			0411 0461 
void far TcpSocket::closeNonblocking()
			0819 
void far TcpSocket::sendWindowUpdateAck()
			07EB 
void far Utils::endStack()
			0334 

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 BYTE USE16 00000000 bytes

Segment: _DATA PARA USE16 00000000 bytes

Segment: _BSS PARA USE16 00000001 bytes
0000                          char unsigned volatile far CtrlBreakDetected:

BSS Size: 1 bytes

Segment: DOSNet_DATA1 PARA USE16 00000000 bytes

File contains no line numbers.
Comdat: void far DOSNetworkDriver::SetBulkTransferMode( bool ) SEGMENT ANY 'DOSNet_TEXT' 00000014 bytes
0000                          L$87:
0000                          void far DOSNetworkDriver::SetBulkTransferMode( bool ):
0000    56                        PUSH        SI 
0001    89 C6                     MOV         SI,AX 
0003    8E DA                     MOV         DS,DX 
0005    84 DB                     TEST        BL,BL 
0007    74 04                     JE          L$88 
0009    B0 01                     MOV         AL,0x01 
000B    EB 02                     JMP         L$89 
000D                          L$88:
000D    30 C0                     XOR         AL,AL 
000F                          L$89:
000F    88 44 16                  MOV         byte ptr 0x16[SI],AL 
0012    5E                        POP         SI 
0013    CB                        RETF        

Routine Size: 20 bytes,    Routine Base: W?SetBulkTransferMode$:DOSNetworkDriver$f(q)v + 0000

No disassembly errors

List of external references

SYMBOL
-------

File contains no line numbers.
Comdat: bool far DOSNetworkDriver::IsConnected() SEGMENT ANY 'DOSNet_TEXT' 00000010 bytes
0000                          L$90:
0000                          bool far DOSNetworkDriver::IsConnected():
0000    53                        PUSH        BX 
0001    89 C3                     MOV         BX,AX 
0003    8E DA                     MOV         DS,DX 
0005    8A 47 14                  MOV         AL,byte ptr 0x14[BX] 
0008    84 C0                     TEST        AL,AL 
000A    74 02                     JE          L$91 
000C    B0 01                     MOV         AL,0x01 
000E                          L$91:
000E    5B                        POP         BX 
000F    CB                        RETF        

Routine Size: 16 bytes,    Routine Base: W?IsConnected$:DOSNetworkDriver$f()q + 0000

No disassembly errors

List of external references

SYMBOL
-------

Segment: DOSNet_DATA2 BYTE USE16 00000364 bytes
0000                          L$92:
0000    42 4F 4F 54 20 6E 65 74 20 70 61 72 73 65 45 6E BOOT net parseEn
0010    76 20 62 65 67 69 6E 00                         v begin.
0018                          L$93:
0018    42 4F 4F 54 20 6E 65 74 20 70 61 72 73 65 45 6E BOOT net parseEn
0028    76 20 64 6F 6E 65 20 72 65 73 75 6C 74 3D 25 64 v done result=%d
0038    00                                              .
0039                          L$94:
0039    46 61 69 6C 65 64 20 69 6E 20 70 61 72 73 65 45 Failed in parseE
0049    6E 76 28 29 0A 00                               nv()..
004F                          L$95:
004F    42 4F 4F 54 20 6E 65 74 20 69 6E 69 74 53 74 61 BOOT net initSta
005F    63 6B 20 62 65 67 69 6E 20 72 65 71 3D 25 64 20 ck begin req=%d 
006F    72 69 6E 67 3D 25 64 00                         ring=%d.
0077                          L$96:
0077    42 4F 4F 54 20 6E 65 74 20 69 6E 69 74 53 74 61 BOOT net initSta
0087    63 6B 20 64 6F 6E 65 20 72 65 73 75 6C 74 3D 25 ck done result=%
0097    64 00                                           d.
0099                          L$97:
0099    46 61 69 6C 65 64 20 74 6F 20 69 6E 69 74 69 61 Failed to initia
00A9    6C 69 7A 65 20 54 43 50 2F 49 50 0A 00          lize TCP/IP..
00B6                          L$98:
00B6    42 4F 4F 54 20 6E 65 74 20 73 6C 65 65 70 3D 25 BOOT net sleep=%
00C6    64 20 72 65 6C 65 61 73 65 54 69 6D 65 73 6C 69 d releaseTimesli
00D6    63 65 20 64 69 73 61 62 6C 65 64 20 6C 65 67 61 ce disabled lega
00E6    63 79 3D 25 64 00                               cy=%d.
00EC                          L$99:
00EC    42 4F 4F 54 20 6E 65 74 20 64 6E 73 20 63 6F 6E BOOT net dns con
00FC    73 65 72 76 61 74 69 76 65 3D 25 64 00          servative=%d.
0109                          L$100:
0109    42 4F 4F 54 20 6E 65 74 20 72 65 71 75 65 73 74 BOOT net request
0119    20 61 6C 6C 6F 63 20 62 65 67 69 6E 20 69 6E 64  alloc begin ind
0129    65 78 3D 25 64 00                               ex=%d.
012F                          L$101:
012F    43 6F 75 6C 64 20 6E 6F 74 20 61 6C 6C 6F 63 61 Could not alloca
013F    74 65 20 6D 65 6D 6F 72 79 20 66 6F 72 20 48 54 te memory for HT
014F    54 50 20 72 65 71 75 65 73 74 00                TP request.
015A                          L$102:
015A    42 4F 4F 54 20 6E 65 74 20 73 6F 63 6B 65 74 20 BOOT net socket 
016A    61 6C 6C 6F 63 20 62 65 67 69 6E 20 69 6E 64 65 alloc begin inde
017A    78 3D 25 64 00                                  x=%d.
017F                          L$103:
017F    43 6F 75 6C 64 20 6E 6F 74 20 61 6C 6C 6F 63 61 Could not alloca
018F    74 65 20 6D 65 6D 6F 72 79 20 66 6F 72 20 54 43 te memory for TC
019F    50 20 73 6F 63 6B 65 74 00                      P socket.
01A8                          L$104:
01A8    4E 65 74 77 6F 72 6B 20 69 6E 74 65 72 66 61 63 Network interfac
01B8    65 20 69 6E 69 74 69 61 6C 69 73 65 64 0A 00    e initialised..
01C7                          L$105:
01C7    42 4F 4F 54 20 6E 65 74 20 69 6E 69 74 20 63 6F BOOT net init co
01D7    6D 70 6C 65 74 65 00                            mplete.
01DE                          L$106:
01DE    42 4F 4F 54 20 6E 65 74 20 64 72 69 76 65 72 20 BOOT net driver 
01EE    73 68 75 74 64 6F 77 6E 20 62 65 67 69 6E 20 63 shutdown begin c
01FE    6F 6E 6E 65 63 74 65 64 3D 25 64 00             onnected=%d.
020A                          L$107:
020A    42 4F 4F 54 20 6E 65 74 20 72 65 71 75 65 73 74 BOOT net request
021A    20 73 74 6F 70 20 69 6E 64 65 78 3D 25 64 00     stop index=%d.
0229                          L$108:
0229    42 4F 4F 54 20 6E 65 74 20 73 6F 63 6B 65 74 20 BOOT net socket 
0239    63 6C 6F 73 65 20 69 6E 64 65 78 3D 25 64 00    close index=%d.
0248                          L$109:
0248    42 4F 4F 54 20 6E 65 74 20 65 6E 64 53 74 61 63 BOOT net endStac
0258    6B 20 62 65 67 69 6E 00                         k begin.
0260                          L$110:
0260    42 4F 4F 54 20 6E 65 74 20 65 6E 64 53 74 61 63 BOOT net endStac
0270    6B 20 64 6F 6E 65 00                            k done.
0277                          L$111:
0277    42 4F 4F 54 20 6E 65 74 20 64 72 69 76 65 72 20 BOOT net driver 
0287    73 68 75 74 64 6F 77 6E 20 64 6F 6E 65 00       shutdown done.
0295                          L$112:
0295    6D 74 63 70 20 63 6F 6E 74 65 78 74 3D 25 73 20 mtcp context=%s 
02A5    74 69 63 6B 73 3D 25 6C 64 20 70 6B 74 52 78 3D ticks=%ld pktRx=
02B5    25 6C 75 20 70 6B 74 44 72 6F 70 3D 25 6C 75 20 %lu pktDrop=%lu 
02C5    70 6B 74 54 78 3D 25 6C 75 20 70 6B 74 45 72 72 pktTx=%lu pktErr
02D5    3D 25 6C 75 20 70 6B 74 52 65 74 72 79 3D 25 6C =%lu pktRetry=%l
02E5    75 20 6C 6F 77 46 72 65 65 3D 25 75 20 74 63 70 u lowFree=%u tcp
02F5    52 78 3D 25 6C 75 20 74 63 70 54 78 3D 25 6C 75 Rx=%lu tcpTx=%lu
0305    20 72 65 74 72 61 6E 73 3D 25 6C 75 20 73 65 71  retrans=%lu seq
0315    45 72 72 3D 25 6C 75 20 6E 6F 53 70 61 63 65 3D Err=%lu noSpace=
0325    25 6C 75 20 63 73 75 6D 3D 25 6C 75 20 77 69 6E %lu csum=%lu win
0335    41 63 6B 3D 25 6C 75 20 70 72 6F 62 65 3D 25 6C Ack=%lu probe=%l
0345    75 20 70 65 6E 64 69 6E 67 3D 25 75 2F 25 75 20 u pending=%u/%u 
0355    78 6D 69 74 46 72 65 65 3D 25 75 2F 25 75 00    xmitFree=%u/%u.

Comdat: void (far * const far __vftbl[])() SEGMENT ANY 'DOSNet_DATA1' 00000034 bytes
0000                          void (far * const far __vftbl[])():
0000    00 00 00 00                                     ....
0004    00 00 00 00                                     DD	void far DOSNetworkDriver::Init()
0008    00 00 00 00                                     DD	void far DOSNetworkDriver::Shutdown()
000C    00 00 00 00                                     DD	void far DOSNetworkDriver::Update()
0010    00 00 00 00                                     DD	void far DOSNetworkDriver::UpdateIdle()
0014    00 00 00 00                                     DD	L$87
0018    00 00 00 00                                     DD	L$90
001C    00 00 00 00                                     DD	int far DOSNetworkDriver::ResolveAddress( char const far *, char unsigned far *, bool )
0020    00 00 00 00                                     DD	NetworkTCPSocket far * far DOSNetworkDriver::CreateSocket()
0024    00 00 00 00                                     DD	void far DOSNetworkDriver::DestroySocket( NetworkTCPSocket far * )
0028    00 00 00 00                                     DD	HTTPRequest far * far DOSNetworkDriver::CreateRequest()
002C    00 00 00 00                                     DD	void far DOSNetworkDriver::DestroyRequest( HTTPRequest far * )
0030    00 00 00 00                                     DD	void far DOSNetworkDriver::LogDriverStats( char const far * )

Comdat: void (far * const far __vftbl[])() SEGMENT ANY 'DOSNet_DATA1' 00000020 bytes
0000                          void (far * const far __vftbl[])():
0000    00 00 00 00                                     ....
0004    00 00 00 00                                     DD	int far DOSTCPSocket::Send( char unsigned far *, int )
0008    00 00 00 00                                     DD	int far DOSTCPSocket::Receive( char unsigned far *, int )
000C    00 00 00 00                                     DD	int far DOSTCPSocket::Connect( char unsigned far *, int )
0010    00 00 00 00                                     DD	bool far DOSTCPSocket::IsConnectComplete()
0014    00 00 00 00                                     DD	bool far DOSTCPSocket::IsClosed()
0018    00 00 00 00                                     DD	void far DOSTCPSocket::Close()
001C    00 00 00 00                                     DD	void far DOSTCPSocket::RefreshReceiveWindow()

File contains no line numbers.
Comdat: Stack<Coord far >::Entry far * far Allocator::Alloc<Stack<Coord far >::Entry far >() SEGMENT ANY 'DOSNet_TEXT' 0000002F bytes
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
0012    75 04                     JNE         L$113 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$114 
0018                          L$113:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$115 
0026                          L$114:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$115:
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
Comdat: Stack<LayoutParams far >::Entry far * far Allocator::Alloc<Stack<LayoutParams far >::Entry far >() SEGMENT ANY 'DOSNet_TEXT' 0000002F bytes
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
0012    75 04                     JNE         L$116 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$117 
0018                          L$116:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$118 
0026                          L$117:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$118:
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

Comdat: char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] SEGMENT ANY 'DGROUP:_DATA' 00000005 bytes
0000                          char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[]:
0000    61 6D 70 3B 00                                  amp;.

List of public symbols

SYMBOL			SECTION			OFFSET
--------------------------------------------------------
bool far DOSTCPSocket::IsClosed()
			DOSNet_TEXT		00000793
bool far DOSTCPSocket::IsConnectComplete()
			DOSNet_TEXT		00000766
char unsigned volatile far CtrlBreakDetected
			_BSS			00000000
far DOSNetworkDriver::DOSNetworkDriver()
			DOSNet_TEXT		00000026
far DOSTCPSocket::DOSTCPSocket()
			DOSNet_TEXT		00000699
HTTPRequest far * far DOSNetworkDriver::CreateRequest()
			DOSNet_TEXT		0000050E
int far DOSNetworkDriver::ResolveAddress( char const far *, char unsigned far *, bool )
			DOSNet_TEXT		00000558
int far DOSTCPSocket::Connect( char unsigned far *, int )
			DOSNet_TEXT		0000073A
int far DOSTCPSocket::Receive( char unsigned far *, int )
			DOSNet_TEXT		00000710
int far DOSTCPSocket::Send( char unsigned far *, int )
			DOSNet_TEXT		000006E3
NetworkTCPSocket far * far DOSNetworkDriver::CreateSocket()
			DOSNet_TEXT		0000057F
void far ctrlBreakHandler()
			DOSNet_TEXT		00000000
void far DOSNetworkDriver::DestroyRequest( HTTPRequest far * )
			DOSNet_TEXT		00000547
void far DOSNetworkDriver::DestroySocket( NetworkTCPSocket far * )
			DOSNet_TEXT		000005EB
void far DOSNetworkDriver::DriveLegacyNetwork()
			DOSNet_TEXT		000003B2
void far DOSNetworkDriver::DriveNetwork( bool )
			DOSNet_TEXT		0000042D
void far DOSNetworkDriver::DriveRequests()
			DOSNet_TEXT		0000047D
void far DOSNetworkDriver::Init()
			DOSNet_TEXT		0000006C
void far DOSNetworkDriver::LogDriverStats( char const far * )
			DOSNet_TEXT		000005FA
void far DOSNetworkDriver::ProcessPackets( bool )
			DOSNet_TEXT		000004A7
void far DOSNetworkDriver::Shutdown()
			DOSNet_TEXT		00000256
void far DOSNetworkDriver::Update()
			DOSNet_TEXT		00000359
void far DOSNetworkDriver::UpdateIdle()
			DOSNet_TEXT		00000385
void far DOSTCPSocket::Close()
			DOSNet_TEXT		000007F2
void far DOSTCPSocket::RefreshReceiveWindow()
			DOSNet_TEXT		000007BB
void far DOSTCPSocket::SetSock( TcpSocket far * )
			DOSNet_TEXT		000006B3
