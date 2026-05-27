Module: F:\DOS\MICROWEB\dev\src\DOS\DOSNet.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: DOSNet_TEXT BYTE USE16 00000647 bytes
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
0070    89 C6                     MOV         SI,AX 
0072    89 D7                     MOV         DI,DX 
0074    8E DA                     MOV         DS,DX 
0076    C6 44 14 00               MOV         byte ptr 0x14[SI],0x00 
007A    9A 00 00 00 00            CALL        char signed far Utils::parseEnv() 
007F    98                        CBW         
0080    85 C0                     TEST        AX,AX 
0082    74 13                     JE          L$3 
0084    B8 00 00                  MOV         AX,DOSNet_DATA2 
0087    50                        PUSH        AX 
0088    B8 39 00                  MOV         AX,offset L$86 
008B                          L$2:
008B    50                        PUSH        AX 
008C    9A 00 00 00 00            CALL        printf_ 
0091    83 C4 04                  ADD         SP,0x0004 
0094    E9 7B 01                  JMP         L$22 
0097                          L$3:
0097    B8 00 00                  MOV         AX,seg void far ctrlBreakHandler() 
009A    50                        PUSH        AX 
009B    B8 00 00                  MOV         AX,offset void far ctrlBreakHandler() 
009E    50                        PUSH        AX 
009F    89 C3                     MOV         BX,AX 
00A1    B9 00 00                  MOV         CX,seg void far ctrlBreakHandler() 
00A4    BA 04 00                  MOV         DX,0x0004 
00A7    B8 02 00                  MOV         AX,0x0002 
00AA    9A 00 00 00 00            CALL        char signed far Utils::initStack( char unsigned, char unsigned, void (far *)(), void (far *)()) 
00AF    98                        CBW         
00B0    85 C0                     TEST        AX,AX 
00B2    74 09                     JE          L$4 
00B4    B8 00 00                  MOV         AX,DOSNet_DATA2 
00B7    50                        PUSH        AX 
00B8    B8 99 00                  MOV         AX,offset L$87 
00BB    EB CE                     JMP         L$2 
00BD                          L$4:
00BD    36 A2 00 00               MOV         byte ptr SS:char unsigned far mTCP_releaseTimesliceEnabled,AL 
00C1    8E DF                     MOV         DS,DI 
00C3    80 7C 17 00               CMP         byte ptr 0x17[SI],0x00 
00C7    75 03                     JNE         L$5 
00C9    B8 01 00                  MOV         AX,0x0001 
00CC                          L$5:
00CC    30 E4                     XOR         AH,AH 
00CE    9A 00 00 00 00            CALL        void far Dns::setInitialSendSpin( char unsigned ) 
00D3    31 C9                     XOR         CX,CX 
00D5    EB 09                     JMP         L$7 
00D7                          L$6:
00D7    41                        INC         CX 
00D8    83 F9 02                  CMP         CX,0x0002 
00DB    7C 03                     JL          L$7 
00DD    E9 88 00                  JMP         L$13 
00E0                          L$7:
00E0    B8 B0 08                  MOV         AX,0x08b0 
00E3    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
00E8    85 D2                     TEST        DX,DX 
00EA    75 04                     JNE         L$8 
00EC    85 C0                     TEST        AX,AX 
00EE    74 05                     JE          L$9 
00F0                          L$8:
00F0    9A 00 00 00 00            CALL        far HTTPRequest::HTTPRequest() 
00F5                          L$9:
00F5    89 CB                     MOV         BX,CX 
00F7    D1 E3                     SHL         BX,0x01 
00F9    D1 E3                     SHL         BX,0x01 
00FB    8E DF                     MOV         DS,DI 
00FD    01 F3                     ADD         BX,SI 
00FF    89 47 04                  MOV         word ptr 0x4[BX],AX 
0102    89 57 06                  MOV         word ptr 0x6[BX],DX 
0105    8B 57 04                  MOV         DX,word ptr 0x4[BX] 
0108    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
010B    85 C0                     TEST        AX,AX 
010D    75 14                     JNE         L$10 
010F    85 D2                     TEST        DX,DX 
0111    75 10                     JNE         L$10 
0113    B8 00 00                  MOV         AX,DOSNet_DATA2 
0116    50                        PUSH        AX 
0117    B8 2F 01                  MOV         AX,offset L$88 
011A    50                        PUSH        AX 
011B    9A 00 00 00 00            CALL        void far Platform::FatalError( char const far *, ... ) 
0120    83 C4 04                  ADD         SP,0x0004 
0123                          L$10:
0123    B8 08 40                  MOV         AX,0x4008 
0126    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
012B    85 D2                     TEST        DX,DX 
012D    75 04                     JNE         L$11 
012F    85 C0                     TEST        AX,AX 
0131    74 04                     JE          L$12 
0133                          L$11:
0133    0E                        PUSH        CS 
0134    E8 00 00                  CALL        far DOSTCPSocket::DOSTCPSocket() 
0137                          L$12:
0137    89 CB                     MOV         BX,CX 
0139    D1 E3                     SHL         BX,0x01 
013B    D1 E3                     SHL         BX,0x01 
013D    8E DF                     MOV         DS,DI 
013F    01 F3                     ADD         BX,SI 
0141    89 47 0C                  MOV         word ptr 0xc[BX],AX 
0144    89 57 0E                  MOV         word ptr 0xe[BX],DX 
0147    8B 57 0C                  MOV         DX,word ptr 0xc[BX] 
014A    8B 47 0E                  MOV         AX,word ptr 0xe[BX] 
014D    85 C0                     TEST        AX,AX 
014F    75 86                     JNE         L$6 
0151    85 D2                     TEST        DX,DX 
0153    75 82                     JNE         L$6 
0155    B8 00 00                  MOV         AX,DOSNet_DATA2 
0158    50                        PUSH        AX 
0159    B8 7F 01                  MOV         AX,offset L$89 
015C    50                        PUSH        AX 
015D    9A 00 00 00 00            CALL        void far Platform::FatalError( char const far *, ... ) 
0162    83 C4 04                  ADD         SP,0x0004 
0165    E9 6F FF                  JMP         L$6 
0168                          L$13:
0168    B8 00 00                  MOV         AX,DOSNet_DATA2 
016B    50                        PUSH        AX 
016C    B8 A8 01                  MOV         AX,offset L$90 
016F    50                        PUSH        AX 
0170    9A 00 00 00 00            CALL        printf_ 
0175    83 C4 04                  ADD         SP,0x0004 
0178    8E DF                     MOV         DS,DI 
017A    C6 44 14 01               MOV         byte ptr 0x14[SI],0x01 
017E    C6 44 16 00               MOV         byte ptr 0x16[SI],0x00 
0182    E9 8D 00                  JMP         L$22 

Routine Size: 281 bytes,    Routine Base: DOSNet_TEXT + 006C

0185                          void far DOSNetworkDriver::Shutdown():
0185    53                        PUSH        BX 
0186    51                        PUSH        CX 
0187    56                        PUSH        SI 
0188    57                        PUSH        DI 
0189    55                        PUSH        BP 
018A    89 E5                     MOV         BP,SP 
018C    50                        PUSH        AX 
018D    89 C7                     MOV         DI,AX 
018F    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0192    31 C9                     XOR         CX,CX 
0194    EB 06                     JMP         L$15 
0196                          L$14:
0196    41                        INC         CX 
0197    83 F9 02                  CMP         CX,0x0002 
019A    7D 5E                     JGE         L$20 
019C                          L$15:
019C    89 C8                     MOV         AX,CX 
019E    D1 E0                     SHL         AX,0x01 
01A0    D1 E0                     SHL         AX,0x01 
01A2    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
01A5    89 FB                     MOV         BX,DI 
01A7    01 C3                     ADD         BX,AX 
01A9    8B 57 04                  MOV         DX,word ptr 0x4[BX] 
01AC    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
01AF    85 C0                     TEST        AX,AX 
01B1    75 04                     JNE         L$16 
01B3    85 D2                     TEST        DX,DX 
01B5    74 0A                     JE          L$17 
01B7                          L$16:
01B7    89 D0                     MOV         AX,DX 
01B9    8B 57 06                  MOV         DX,word ptr 0x6[BX] 
01BC    9A 00 00 00 00            CALL        void far HTTPRequest::Stop() 
01C1                          L$17:
01C1    89 C8                     MOV         AX,CX 
01C3    D1 E0                     SHL         AX,0x01 
01C5    D1 E0                     SHL         AX,0x01 
01C7    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
01CA    89 FE                     MOV         SI,DI 
01CC    01 C6                     ADD         SI,AX 
01CE    8B 54 0C                  MOV         DX,word ptr 0xc[SI] 
01D1    8B 44 0E                  MOV         AX,word ptr 0xe[SI] 
01D4    85 C0                     TEST        AX,AX 
01D6    75 04                     JNE         L$18 
01D8    85 D2                     TEST        DX,DX 
01DA    74 BA                     JE          L$14 
01DC                          L$18:
01DC    89 D3                     MOV         BX,DX 
01DE    8E D8                     MOV         DS,AX 
01E0    8B 57 04                  MOV         DX,word ptr 0x4[BX] 
01E3    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
01E6    85 C0                     TEST        AX,AX 
01E8    75 04                     JNE         L$19 
01EA    85 D2                     TEST        DX,DX 
01EC    74 A8                     JE          L$14 
01EE                          L$19:
01EE    C4 37                     LES         SI,dword ptr [BX] 
01F0    89 D8                     MOV         AX,BX 
01F2    8C DA                     MOV         DX,DS 
01F4    26 FF 5C 14               CALL        dword ptr ES:0x14[SI] 
01F8    EB 9C                     JMP         L$14 
01FA                          L$20:
01FA    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
01FD    80 7D 14 00               CMP         byte ptr 0x14[DI],0x00 
0201    74 0C                     JE          L$21 
0203    9A 00 00 00 00            CALL        void far Utils::endStack() 
0208    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
020B    C6 45 14 00               MOV         byte ptr 0x14[DI],0x00 
020F                          L$21:
020F    89 EC                     MOV         SP,BP 
0211    5D                        POP         BP 
0212                          L$22:
0212    5F                        POP         DI 
0213                          L$23:
0213    5E                        POP         SI 
0214    59                        POP         CX 
0215    5B                        POP         BX 
0216    CB                        RETF        

Routine Size: 146 bytes,    Routine Base: DOSNet_TEXT + 0185

0217                          void far DOSNetworkDriver::Update():
0217    53                        PUSH        BX 
0218    56                        PUSH        SI 
0219    89 C6                     MOV         SI,AX 
021B    8E DA                     MOV         DS,DX 
021D    80 7C 14 00               CMP         byte ptr 0x14[SI],0x00 
0221    74 1D                     JE          L$26 
0223    80 7C 15 00               CMP         byte ptr 0x15[SI],0x00 
0227    75 06                     JNE         L$24 
0229    80 7C 16 00               CMP         byte ptr 0x16[SI],0x00 
022D    74 0B                     JE          L$25 
022F                          L$24:
022F    89 F0                     MOV         AX,SI 
0231    8C DA                     MOV         DX,DS 
0233    0E                        PUSH        CS 
0234    E8 00 00                  CALL        void far DOSNetworkDriver::DriveLegacyNetwork() 
0237    5E                        POP         SI 
0238    5B                        POP         BX 
0239    CB                        RETF        
023A                          L$25:
023A    31 DB                     XOR         BX,BX 
023C    0E                        PUSH        CS 
023D    E8 00 00                  CALL        void far DOSNetworkDriver::DriveNetwork( bool ) 
0240                          L$26:
0240    5E                        POP         SI 
0241    5B                        POP         BX 
0242    CB                        RETF        

Routine Size: 44 bytes,    Routine Base: DOSNet_TEXT + 0217

0243                          void far DOSNetworkDriver::UpdateIdle():
0243    53                        PUSH        BX 
0244    56                        PUSH        SI 
0245    89 C6                     MOV         SI,AX 
0247    8E DA                     MOV         DS,DX 
0249    80 7C 14 00               CMP         byte ptr 0x14[SI],0x00 
024D    74 1E                     JE          L$29 
024F    80 7C 15 00               CMP         byte ptr 0x15[SI],0x00 
0253    75 06                     JNE         L$27 
0255    80 7C 16 00               CMP         byte ptr 0x16[SI],0x00 
0259    74 0B                     JE          L$28 
025B                          L$27:
025B    89 F0                     MOV         AX,SI 
025D    8C DA                     MOV         DX,DS 
025F    0E                        PUSH        CS 
0260    E8 00 00                  CALL        void far DOSNetworkDriver::DriveLegacyNetwork() 
0263    5E                        POP         SI 
0264    5B                        POP         BX 
0265    CB                        RETF        
0266                          L$28:
0266    BB 01 00                  MOV         BX,0x0001 
0269    0E                        PUSH        CS 
026A    E8 00 00                  CALL        void far DOSNetworkDriver::DriveNetwork( bool ) 
026D                          L$29:
026D    5E                        POP         SI 
026E    5B                        POP         BX 
026F    CB                        RETF        

Routine Size: 45 bytes,    Routine Base: DOSNet_TEXT + 0243

0270                          void far DOSNetworkDriver::DriveLegacyNetwork():
0270    53                        PUSH        BX 
0271    51                        PUSH        CX 
0272    55                        PUSH        BP 
0273    31 ED                     XOR         BP,BP 
0275    89 C3                     MOV         BX,AX 
0277    89 D1                     MOV         CX,DX 
0279    30 D2                     XOR         DL,DL 
027B    EB 0C                     JMP         L$31 
027D                          L$30:
027D    9A 00 00 00 00            CALL        void far Packet_process_internal() 
0282    FE C2                     INC         DL 
0284    80 FA 05                  CMP         DL,0x05 
0287    73 1F                     JAE         L$32 
0289                          L$31:
0289    36 A0 00 00               MOV         AL,byte ptr SS:char unsigned far Buffer_first 
028D    3A 86 00 00               CMP         AL,byte ptr char unsigned far Buffer_next[BP] 
0291    75 EA                     JNE         L$30 
0293    80 BE 00 00 00            CMP         byte ptr char unsigned far mTCP_sleepCallEnabled[BP],0x00 
0298    74 0E                     JE          L$32 
029A    CD 28                     INT         0x28 
029C    80 BE 00 00 00            CMP         byte ptr char unsigned far mTCP_releaseTimesliceEnabled[BP],0x00 
02A1    74 05                     JE          L$32 
02A3    B8 80 16                  MOV         AX,0x1680 
02A6    CD 2F                     INT         0x2f 
02A8                          L$32:
02A8    80 BE 00 00 00            CMP         byte ptr char unsigned far Ip::fragsInReassembly[BP],0x00 
02AD    74 05                     JE          L$33 
02AF    9A 00 00 00 00            CALL        void far Ip::purgeOverdue() 
02B4                          L$33:
02B4    83 BE 00 00 00            CMP         word ptr short unsigned far Arp::pendingEntries[BP],0x0000 
02B9    74 05                     JE          L$34 
02BB    9A 00 00 00 00            CALL        void far Arp::driveArp2() 
02C0                          L$34:
02C0    83 BE 00 00 00            CMP         word ptr short unsigned far Tcp::Pending_Sent[BP],0x0000 
02C5    75 07                     JNE         L$35 
02C7    83 BE 00 00 00            CMP         word ptr short unsigned far Tcp::Pending_Outgoing[BP],0x0000 
02CC    74 05                     JE          L$36 
02CE                          L$35:
02CE    9A 00 00 00 00            CALL        void far Tcp::drivePackets2() 
02D3                          L$36:
02D3    80 BE 00 00 00            CMP         byte ptr char unsigned far Dns::queryPending[BP],0x00 
02D8    74 05                     JE          L$37 
02DA    9A 00 00 00 00            CALL        void far Dns::drivePendingQuery1() 
02DF                          L$37:
02DF    89 D8                     MOV         AX,BX 
02E1    89 CA                     MOV         DX,CX 
02E3    0E                        PUSH        CS 
02E4    E8 00 00                  CALL        void far DOSNetworkDriver::DriveRequests() 
02E7    5D                        POP         BP 
02E8    59                        POP         CX 
02E9    5B                        POP         BX 
02EA    CB                        RETF        

Routine Size: 123 bytes,    Routine Base: DOSNet_TEXT + 0270

02EB                          void far DOSNetworkDriver::DriveNetwork( bool ):
02EB    51                        PUSH        CX 
02EC    56                        PUSH        SI 
02ED    89 C6                     MOV         SI,AX 
02EF    89 D1                     MOV         CX,DX 
02F1    84 DB                     TEST        BL,BL 
02F3    74 02                     JE          L$38 
02F5    B3 01                     MOV         BL,0x01 
02F7                          L$38:
02F7    30 FF                     XOR         BH,BH 
02F9    89 F0                     MOV         AX,SI 
02FB    89 CA                     MOV         DX,CX 
02FD    0E                        PUSH        CS 
02FE    E8 00 00                  CALL        void far DOSNetworkDriver::ProcessPackets( bool ) 
0301    36 83 3E 00 00 00         CMP         word ptr SS:short unsigned far Arp::pendingEntries,0x0000 
0307    74 05                     JE          L$39 
0309    9A 00 00 00 00            CALL        void far Arp::driveArp2() 
030E                          L$39:
030E    36 83 3E 00 00 00         CMP         word ptr SS:short unsigned far Tcp::Pending_Sent,0x0000 
0314    75 08                     JNE         L$40 
0316    36 83 3E 00 00 00         CMP         word ptr SS:short unsigned far Tcp::Pending_Outgoing,0x0000 
031C    74 05                     JE          L$41 
031E                          L$40:
031E    9A 00 00 00 00            CALL        void far Tcp::drivePackets2() 
0323                          L$41:
0323    36 80 3E 00 00 00         CMP         byte ptr SS:char unsigned far Dns::queryPending,0x00 
0329    74 05                     JE          L$42 
032B    9A 00 00 00 00            CALL        void far Dns::drivePendingQuery1() 
0330                          L$42:
0330    89 F0                     MOV         AX,SI 
0332    89 CA                     MOV         DX,CX 
0334    0E                        PUSH        CS 
0335    E8 00 00                  CALL        void far DOSNetworkDriver::DriveRequests() 
0338    5E                        POP         SI 
0339    59                        POP         CX 
033A    CB                        RETF        

Routine Size: 80 bytes,    Routine Base: DOSNet_TEXT + 02EB

033B                          void far DOSNetworkDriver::DriveRequests():
033B    53                        PUSH        BX 
033C    51                        PUSH        CX 
033D    56                        PUSH        SI 
033E    57                        PUSH        DI 
033F    89 C7                     MOV         DI,AX 
0341    89 D6                     MOV         SI,DX 
0343    31 C9                     XOR         CX,CX 
0345                          L$43:
0345    89 C8                     MOV         AX,CX 
0347    D1 E0                     SHL         AX,0x01 
0349    D1 E0                     SHL         AX,0x01 
034B    8E DE                     MOV         DS,SI 
034D    89 FB                     MOV         BX,DI 
034F    01 C3                     ADD         BX,AX 
0351    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
0354    8B 57 06                  MOV         DX,word ptr 0x6[BX] 
0357    9A 00 00 00 00            CALL        void far HTTPRequest::Update() 
035C    41                        INC         CX 
035D    83 F9 02                  CMP         CX,0x0002 
0360    7C E3                     JL          L$43 
0362    E9 AD FE                  JMP         L$22 

Routine Size: 42 bytes,    Routine Base: DOSNet_TEXT + 033B

0365                          void far DOSNetworkDriver::ProcessPackets( bool ):
0365    55                        PUSH        BP 
0366    31 ED                     XOR         BP,BP 
0368    84 DB                     TEST        BL,BL 
036A    74 38                     JE          L$47 
036C    30 D2                     XOR         DL,DL 
036E    EB 0C                     JMP         L$45 
0370                          L$44:
0370    9A 00 00 00 00            CALL        void far Packet_process_internal() 
0375    FE C2                     INC         DL 
0377    80 FA 05                  CMP         DL,0x05 
037A    73 1F                     JAE         L$46 
037C                          L$45:
037C    8A 9E 00 00               MOV         BL,byte ptr char unsigned far Buffer_first[BP] 
0380    3A 9E 00 00               CMP         BL,byte ptr char unsigned far Buffer_next[BP] 
0384    75 EA                     JNE         L$44 
0386    80 BE 00 00 00            CMP         byte ptr char unsigned far mTCP_sleepCallEnabled[BP],0x00 
038B    74 0E                     JE          L$46 
038D    CD 28                     INT         0x28 
038F    80 BE 00 00 00            CMP         byte ptr char unsigned far mTCP_releaseTimesliceEnabled[BP],0x00 
0394    74 05                     JE          L$46 
0396    B8 80 16                  MOV         AX,0x1680 
0399    CD 2F                     INT         0x2f 
039B                          L$46:
039B    80 BE 00 00 00            CMP         byte ptr char unsigned far Ip::fragsInReassembly[BP],0x00 
03A0    74 28                     JE          L$52 
03A2    EB 21                     JMP         L$51 
03A4                          L$47:
03A4    30 D2                     XOR         DL,DL 
03A6    EB 0C                     JMP         L$49 
03A8                          L$48:
03A8    9A 00 00 00 00            CALL        void far Packet_process_internal() 
03AD    FE C2                     INC         DL 
03AF    80 FA 05                  CMP         DL,0x05 
03B2    73 0A                     JAE         L$50 
03B4                          L$49:
03B4    8A 9E 00 00               MOV         BL,byte ptr char unsigned far Buffer_first[BP] 
03B8    3A 9E 00 00               CMP         BL,byte ptr char unsigned far Buffer_next[BP] 
03BC    75 EA                     JNE         L$48 
03BE                          L$50:
03BE    80 BE 00 00 00            CMP         byte ptr char unsigned far Ip::fragsInReassembly[BP],0x00 
03C3    74 05                     JE          L$52 
03C5                          L$51:
03C5    9A 00 00 00 00            CALL        void far Ip::purgeOverdue() 
03CA                          L$52:
03CA    5D                        POP         BP 
03CB    CB                        RETF        

Routine Size: 103 bytes,    Routine Base: DOSNet_TEXT + 0365

03CC                          HTTPRequest far * far DOSNetworkDriver::CreateRequest():
03CC    53                        PUSH        BX 
03CD    56                        PUSH        SI 
03CE    57                        PUSH        DI 
03CF    89 C6                     MOV         SI,AX 
03D1    8E DA                     MOV         DS,DX 
03D3    80 7C 14 00               CMP         byte ptr 0x14[SI],0x00 
03D7    74 24                     JE          L$55 
03D9    31 C0                     XOR         AX,AX 
03DB    EB 06                     JMP         L$54 
03DD                          L$53:
03DD    40                        INC         AX 
03DE    3D 02 00                  CMP         AX,0x0002 
03E1    7D 1A                     JGE         L$55 
03E3                          L$54:
03E3    89 C2                     MOV         DX,AX 
03E5    D1 E2                     SHL         DX,0x01 
03E7    D1 E2                     SHL         DX,0x01 
03E9    89 F3                     MOV         BX,SI 
03EB    01 D3                     ADD         BX,DX 
03ED    C4 7F 04                  LES         DI,dword ptr 0x4[BX] 
03F0    26 8A 15                  MOV         DL,byte ptr ES:[DI] 
03F3    84 D2                     TEST        DL,DL 
03F5    75 E6                     JNE         L$53 
03F7    89 F8                     MOV         AX,DI 
03F9    8C C2                     MOV         DX,ES 
03FB    EB 04                     JMP         L$56 
03FD                          L$55:
03FD    31 C0                     XOR         AX,AX 
03FF    31 D2                     XOR         DX,DX 
0401                          L$56:
0401    5F                        POP         DI 
0402    5E                        POP         SI 
0403    5B                        POP         BX 
0404                          L$57:
0404    CB                        RETF        

Routine Size: 57 bytes,    Routine Base: DOSNet_TEXT + 03CC

0405                          void far DOSNetworkDriver::DestroyRequest( HTTPRequest far * ):
0405    89 D8                     MOV         AX,BX 
0407    89 CA                     MOV         DX,CX 
0409    85 C9                     TEST        CX,CX 
040B    75 04                     JNE         L$58 
040D    85 DB                     TEST        BX,BX 
040F    74 F3                     JE          L$57 
0411                          L$58:
0411    EA 00 00 00 00            JMP         void far HTTPRequest::Stop() 

Routine Size: 17 bytes,    Routine Base: DOSNet_TEXT + 0405

0416                          int far DOSNetworkDriver::ResolveAddress( char const far *, char unsigned far *, bool ):
0416    55                        PUSH        BP 
0417    89 E5                     MOV         BP,SP 
0419    89 D8                     MOV         AX,BX 
041B    89 CA                     MOV         DX,CX 
041D    80 7E 0A 00               CMP         byte ptr 0xa[BP],0x00 
0421    74 05                     JE          L$59 
0423    BB 01 00                  MOV         BX,0x0001 
0426    EB 02                     JMP         L$60 
0428                          L$59:
0428    31 DB                     XOR         BX,BX 
042A                          L$60:
042A    30 FF                     XOR         BH,BH 
042C    53                        PUSH        BX 
042D    8B 5E 06                  MOV         BX,word ptr 0x6[BP] 
0430    8B 4E 08                  MOV         CX,word ptr 0x8[BP] 
0433    9A 00 00 00 00            CALL        char signed far Dns::resolve( char const far *, char unsigned far *, char unsigned ) 
0438    98                        CBW         
0439    5D                        POP         BP 
043A    CA 06 00                  RETF        0x0006 

Routine Size: 39 bytes,    Routine Base: DOSNet_TEXT + 0416

043D                          NetworkTCPSocket far * far DOSNetworkDriver::CreateSocket():
043D    53                        PUSH        BX 
043E    51                        PUSH        CX 
043F    56                        PUSH        SI 
0440    57                        PUSH        DI 
0441    55                        PUSH        BP 
0442    89 E5                     MOV         BP,SP 
0444    50                        PUSH        AX 
0445    50                        PUSH        AX 
0446    89 C7                     MOV         DI,AX 
0448    31 C0                     XOR         AX,AX 
044A    EB 06                     JMP         L$62 
044C                          L$61:
044C    40                        INC         AX 
044D    3D 02 00                  CMP         AX,0x0002 
0450    7D 50                     JGE         L$64 
0452                          L$62:
0452    89 C6                     MOV         SI,AX 
0454    D1 E6                     SHL         SI,0x01 
0456    D1 E6                     SHL         SI,0x01 
0458    89 56 FE                  MOV         word ptr -0x2[BP],DX 
045B    01 FE                     ADD         SI,DI 
045D    8E DA                     MOV         DS,DX 
045F    C5 5C 0C                  LDS         BX,dword ptr 0xc[SI] 
0462    8B 4F 04                  MOV         CX,word ptr 0x4[BX] 
0465    8B 5F 06                  MOV         BX,word ptr 0x6[BX] 
0468    85 DB                     TEST        BX,BX 
046A    75 E0                     JNE         L$61 
046C    85 C9                     TEST        CX,CX 
046E    75 DC                     JNE         L$61 
0470    9A 00 00 00 00            CALL        TcpSocket far * far TcpSocketMgr::getSocket() 
0475    85 D2                     TEST        DX,DX 
0477    75 04                     JNE         L$63 
0479    85 C0                     TEST        AX,AX 
047B    74 25                     JE          L$64 
047D                          L$63:
047D    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0480    8B 7C 0C                  MOV         DI,word ptr 0xc[SI] 
0483    8B 5C 0E                  MOV         BX,word ptr 0xe[SI] 
0486    89 5E FC                  MOV         word ptr -0x4[BP],BX 
0489    89 C3                     MOV         BX,AX 
048B    89 D1                     MOV         CX,DX 
048D    89 F8                     MOV         AX,DI 
048F    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
0492    0E                        PUSH        CS 
0493    E8 00 00                  CALL        void far DOSTCPSocket::SetSock( TcpSocket far * ) 
0496    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0499    8B 44 0C                  MOV         AX,word ptr 0xc[SI] 
049C    8B 54 0E                  MOV         DX,word ptr 0xe[SI] 
049F    E9 6D FD                  JMP         L$21 
04A2                          L$64:
04A2    31 C0                     XOR         AX,AX 
04A4    31 D2                     XOR         DX,DX 
04A6    E9 66 FD                  JMP         L$21 

Routine Size: 108 bytes,    Routine Base: DOSNet_TEXT + 043D

04A9                          void far DOSNetworkDriver::DestroySocket( NetworkTCPSocket far * ):
04A9    56                        PUSH        SI 
04AA    8E D9                     MOV         DS,CX 
04AC    C4 37                     LES         SI,dword ptr [BX] 
04AE    89 D8                     MOV         AX,BX 
04B0    89 CA                     MOV         DX,CX 
04B2    26 FF 5C 14               CALL        dword ptr ES:0x14[SI] 
04B6    5E                        POP         SI 

Routine Size: 14 bytes,    Routine Base: DOSNet_TEXT + 04A9

04B7                          void far DOSNetworkDriver::LogDriverStats( char const far * ):
04B7    CB                        RETF        

Routine Size: 1 bytes,    Routine Base: DOSNet_TEXT + 04B7

04B8                          far DOSTCPSocket::DOSTCPSocket():
04B8    53                        PUSH        BX 
04B9    89 C3                     MOV         BX,AX 
04BB    8E DA                     MOV         DS,DX 
04BD    C7 07 04 00               MOV         word ptr [BX],offset void (far * const far __vftbl[])()+0x4 
04C1    C7 47 02 00 00            MOV         word ptr 0x2[BX],seg void (far * const far __vftbl[])() 
04C6    C7 47 04 00 00            MOV         word ptr 0x4[BX],0x0000 
04CB    C7 47 06 00 00            MOV         word ptr 0x6[BX],0x0000 
04D0    5B                        POP         BX 
04D1    CB                        RETF        

Routine Size: 26 bytes,    Routine Base: DOSNet_TEXT + 04B8

04D2                          void far DOSTCPSocket::SetSock( TcpSocket far * ):
04D2    56                        PUSH        SI 
04D3    89 C6                     MOV         SI,AX 
04D5    8E DA                     MOV         DS,DX 
04D7    89 5C 04                  MOV         word ptr 0x4[SI],BX 
04DA    89 4C 06                  MOV         word ptr 0x6[SI],CX 
04DD    8B 5C 04                  MOV         BX,word ptr 0x4[SI] 
04E0    85 C9                     TEST        CX,CX 
04E2    75 04                     JNE         L$65 
04E4    85 DB                     TEST        BX,BX 
04E6    74 18                     JE          L$66 
04E8                          L$65:
04E8    8E C1                     MOV         ES,CX 
04EA    26 89 97 BE 00            MOV         word ptr ES:0xbe[BX],DX 
04EF    8D 4C 08                  LEA         CX,0x8[SI] 
04F2    26 89 8F BC 00            MOV         word ptr ES:0xbc[BX],CX 
04F7    C5 5C 04                  LDS         BX,dword ptr 0x4[SI] 
04FA    C7 87 C6 00 00 40         MOV         word ptr 0xc6[BX],0x4000 
0500                          L$66:
0500    5E                        POP         SI 
0501    CB                        RETF        

Routine Size: 48 bytes,    Routine Base: DOSNet_TEXT + 04D2

0502                          int far DOSTCPSocket::Send( char unsigned far *, int ):
0502    56                        PUSH        SI 
0503    55                        PUSH        BP 
0504    89 E5                     MOV         BP,SP 
0506    89 C6                     MOV         SI,AX 
0508    8E DA                     MOV         DS,DX 
050A    8B 54 04                  MOV         DX,word ptr 0x4[SI] 
050D    8B 44 06                  MOV         AX,word ptr 0x6[SI] 
0510    85 C0                     TEST        AX,AX 
0512    75 09                     JNE         L$67 
0514    85 D2                     TEST        DX,DX 
0516    75 05                     JNE         L$67 
0518    B8 FF FF                  MOV         AX,0xffff 
051B    EB 0D                     JMP         L$68 
051D                          L$67:
051D    FF 76 08                  PUSH        word ptr 0x8[BP] 
0520    89 D0                     MOV         AX,DX 
0522    8B 54 06                  MOV         DX,word ptr 0x6[SI] 
0525    9A 00 00 00 00            CALL        short far TcpSocket::send( char unsigned far *, short unsigned ) 
052A                          L$68:
052A    5D                        POP         BP 
052B                          L$69:
052B    5E                        POP         SI 
052C    CA 02 00                  RETF        0x0002 

Routine Size: 45 bytes,    Routine Base: DOSNet_TEXT + 0502

052F                          int far DOSTCPSocket::Receive( char unsigned far *, int ):
052F    56                        PUSH        SI 
0530    55                        PUSH        BP 
0531    89 E5                     MOV         BP,SP 
0533    89 C6                     MOV         SI,AX 
0535    8E DA                     MOV         DS,DX 
0537    8B 54 04                  MOV         DX,word ptr 0x4[SI] 
053A    8B 44 06                  MOV         AX,word ptr 0x6[SI] 
053D    85 C0                     TEST        AX,AX 
053F    75 09                     JNE         L$70 
0541    85 D2                     TEST        DX,DX 
0543    75 05                     JNE         L$70 
0545    B8 FF FF                  MOV         AX,0xffff 
0548    EB E0                     JMP         L$68 
054A                          L$70:
054A    FF 76 08                  PUSH        word ptr 0x8[BP] 
054D    89 D0                     MOV         AX,DX 
054F    8B 54 06                  MOV         DX,word ptr 0x6[SI] 
0552    9A 00 00 00 00            CALL        short far TcpSocket::recv( char unsigned far *, short unsigned ) 
0557    EB D1                     JMP         L$68 

Routine Size: 42 bytes,    Routine Base: DOSNet_TEXT + 052F

0559                          int far DOSTCPSocket::Connect( char unsigned far *, int ):
0559    56                        PUSH        SI 
055A    57                        PUSH        DI 
055B    55                        PUSH        BP 
055C    89 E5                     MOV         BP,SP 
055E    89 C6                     MOV         SI,AX 
0560    89 D7                     MOV         DI,DX 
0562    89 DA                     MOV         DX,BX 
0564    9A 00 00 00 00            CALL        rand_ 
0569    80 C4 08                  ADD         AH,0x08 
056C    89 C3                     MOV         BX,AX 
056E    FF 76 0A                  PUSH        word ptr 0xa[BP] 
0571    51                        PUSH        CX 
0572    52                        PUSH        DX 
0573    8E DF                     MOV         DS,DI 
0575    8B 44 04                  MOV         AX,word ptr 0x4[SI] 
0578    8B 54 06                  MOV         DX,word ptr 0x6[SI] 
057B    9A 00 00 00 00            CALL        char signed far TcpSocket::connectNonBlocking( short unsigned, char unsigned far *, short unsigned ) 
0580    98                        CBW         
0581    5D                        POP         BP 
0582    5F                        POP         DI 
0583    EB A6                     JMP         L$69 

Routine Size: 44 bytes,    Routine Base: DOSNet_TEXT + 0559

0585                          bool far DOSTCPSocket::IsConnectComplete():
0585    53                        PUSH        BX 
0586    56                        PUSH        SI 
0587    89 C3                     MOV         BX,AX 
0589    8E DA                     MOV         DS,DX 
058B    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
058E    8B 57 06                  MOV         DX,word ptr 0x6[BX] 
0591    85 D2                     TEST        DX,DX 
0593    75 04                     JNE         L$71 
0595    85 C0                     TEST        AX,AX 
0597    74 14                     JE          L$73 
0599                          L$71:
0599    89 C6                     MOV         SI,AX 
059B    8E DA                     MOV         DS,DX 
059D    8A 44 20                  MOV         AL,byte ptr 0x20[SI] 
05A0    3C 05                     CMP         AL,0x05 
05A2    74 04                     JE          L$72 
05A4    3C 06                     CMP         AL,0x06 
05A6    75 05                     JNE         L$73 
05A8                          L$72:
05A8    B0 01                     MOV         AL,0x01 
05AA    5E                        POP         SI 
05AB    5B                        POP         BX 
05AC    CB                        RETF        
05AD                          L$73:
05AD    30 C0                     XOR         AL,AL 
05AF    5E                        POP         SI 
05B0    5B                        POP         BX 
05B1    CB                        RETF        

Routine Size: 45 bytes,    Routine Base: DOSNet_TEXT + 0585

05B2                          bool far DOSTCPSocket::IsClosed():
05B2    53                        PUSH        BX 
05B3    56                        PUSH        SI 
05B4    89 C3                     MOV         BX,AX 
05B6    8E DA                     MOV         DS,DX 
05B8    8B 57 04                  MOV         DX,word ptr 0x4[BX] 
05BB    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
05BE    85 C0                     TEST        AX,AX 
05C0    75 04                     JNE         L$74 
05C2    85 D2                     TEST        DX,DX 
05C4    74 0A                     JE          L$75 
05C6                          L$74:
05C6    89 D6                     MOV         SI,DX 
05C8    8E D8                     MOV         DS,AX 
05CA    80 7C 20 01               CMP         byte ptr 0x20[SI],0x01 
05CE    75 05                     JNE         L$76 
05D0                          L$75:
05D0    B0 01                     MOV         AL,0x01 
05D2    5E                        POP         SI 
05D3    5B                        POP         BX 
05D4    CB                        RETF        
05D5                          L$76:
05D5    30 C0                     XOR         AL,AL 
05D7    5E                        POP         SI 
05D8    5B                        POP         BX 
05D9    CB                        RETF        

Routine Size: 40 bytes,    Routine Base: DOSNet_TEXT + 05B2

05DA                          void far DOSTCPSocket::RefreshReceiveWindow():
05DA    53                        PUSH        BX 
05DB    56                        PUSH        SI 
05DC    89 C3                     MOV         BX,AX 
05DE    8E DA                     MOV         DS,DX 
05E0    8B 57 04                  MOV         DX,word ptr 0x4[BX] 
05E3    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
05E6    85 C0                     TEST        AX,AX 
05E8    75 04                     JNE         L$77 
05EA    85 D2                     TEST        DX,DX 
05EC    74 20                     JE          L$78 
05EE                          L$77:
05EE    89 D6                     MOV         SI,DX 
05F0    8E C0                     MOV         ES,AX 
05F2    26 80 7C 20 05            CMP         byte ptr ES:0x20[SI],0x05 
05F7    75 15                     JNE         L$78 
05F9    8E D8                     MOV         DS,AX 
05FB    8B 84 C4 00               MOV         AX,word ptr 0xc4[SI] 
05FF    3B 84 C6 00               CMP         AX,word ptr 0xc6[SI] 
0603    73 09                     JAE         L$78 
0605    89 D0                     MOV         AX,DX 
0607    8C C2                     MOV         DX,ES 
0609    9A 00 00 00 00            CALL        void far TcpSocket::sendWindowUpdateAck() 
060E                          L$78:
060E    5E                        POP         SI 
060F    5B                        POP         BX 
0610    CB                        RETF        

Routine Size: 55 bytes,    Routine Base: DOSNet_TEXT + 05DA

0611                          void far DOSTCPSocket::Close():
0611    53                        PUSH        BX 
0612    51                        PUSH        CX 
0613    56                        PUSH        SI 
0614    89 C3                     MOV         BX,AX 
0616    8E DA                     MOV         DS,DX 
0618    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
061B    8B 57 06                  MOV         DX,word ptr 0x6[BX] 
061E    85 D2                     TEST        DX,DX 
0620    75 07                     JNE         L$80 
0622    85 C0                     TEST        AX,AX 
0624    75 03                     JNE         L$80 
0626                          L$79:
0626    E9 EA FB                  JMP         L$23 
0629                          L$80:
0629    89 C1                     MOV         CX,AX 
062B    89 D6                     MOV         SI,DX 
062D    C7 47 04 00 00            MOV         word ptr 0x4[BX],0x0000 
0632    C7 47 06 00 00            MOV         word ptr 0x6[BX],0x0000 
0637    9A 00 00 00 00            CALL        void far TcpSocket::closeNonblocking() 
063C    89 C8                     MOV         AX,CX 
063E    89 F2                     MOV         DX,SI 
0640    9A 00 00 00 00            CALL        char signed far TcpSocketMgr::freeSocket( TcpSocket far * ) 
0645    EB DF                     JMP         L$79 

Routine Size: 54 bytes,    Routine Base: DOSNet_TEXT + 0611

No disassembly errors

List of external references

SYMBOL
-------
char signed far Dns::resolve( char const far *, char unsigned far *, char unsigned )
			0434 
char signed far TcpSocket::connectNonBlocking( short unsigned, char unsigned far *, short unsigned )
			057C 
char signed far TcpSocketMgr::freeSocket( TcpSocket far * )
			0641 
char signed far Utils::initStack( char unsigned, char unsigned, void (far *)(), void (far *)())
			00AB 
char signed far Utils::parseEnv()
			007B 
char unsigned far Buffer_first
			028B 037E 03B6 
char unsigned far Buffer_next
			028F 0382 03BA 
char unsigned far Dns::queryPending
			02D5 0326 
char unsigned far Ip::fragsInReassembly
			02AA 039D 03C0 
char unsigned far mTCP_releaseTimesliceEnabled
			00BF 029E 0391 
char unsigned far mTCP_sleepCallEnabled
			0295 0388 
char unsigned volatile far CtrlBreakDetected
			0016 
far DOSTCPSocket::DOSTCPSocket()
			0135 
far HTTPRequest::HTTPRequest()
			00F1 
printf_			008D 0171 
rand_			0565 
short far TcpSocket::recv( char unsigned far *, short unsigned )
			0553 
short far TcpSocket::send( char unsigned far *, short unsigned )
			0526 
short unsigned far Arp::pendingEntries
			02B6 0304 
short unsigned far Tcp::Pending_Outgoing
			02C9 0319 
short unsigned far Tcp::Pending_Sent
			02C2 0311 
TcpSocket far * far TcpSocketMgr::getSocket()
			0471 
void (far * const far __vftbl[])()
			002E 0033 
void (far * const far __vftbl[])()
			04BF 04C4 
void far * far operator new( int unsigned )
			00E4 0127 
void far Arp::driveArp2()
			02BC 030A 
void far ctrlBreakHandler()
			0098 009C 00A2 
void far Dns::drivePendingQuery1()
			02DB 032C 
void far Dns::setInitialSendSpin( char unsigned )
			00CF 
void far DOSNetworkDriver::DriveLegacyNetwork()
			0235 0261 
void far DOSNetworkDriver::DriveNetwork( bool )
			023E 026B 
void far DOSNetworkDriver::DriveRequests()
			02E5 0336 
void far DOSNetworkDriver::ProcessPackets( bool )
			02FF 
void far DOSTCPSocket::SetSock( TcpSocket far * )
			0494 
void far HTTPRequest::Stop()
			01BD 0412 
void far HTTPRequest::Update()
			0358 
void far Ip::purgeOverdue()
			02B0 03C6 
void far Packet_process_internal()
			027E 0371 03A9 
void far Platform::FatalError( char const far *, ... )
			011C 015E 
void far Tcp::drivePackets2()
			02CF 031F 
void far TcpSocket::closeNonblocking()
			0638 
void far TcpSocket::sendWindowUpdateAck()
			060A 
void far Utils::endStack()
			0204 

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 BYTE USE16 00000000 bytes

Segment: _DATA PARA USE16 00000000 bytes

Segment: _BSS PARA USE16 00000001 bytes
0000                          char unsigned volatile far CtrlBreakDetected:

BSS Size: 1 bytes

Segment: DOSNet_DATA1 PARA USE16 00000000 bytes

File contains no line numbers.
Comdat: void far DOSNetworkDriver::SetBulkTransferMode( bool ) SEGMENT ANY 'DOSNet_TEXT' 00000014 bytes
0000                          L$81:
0000                          void far DOSNetworkDriver::SetBulkTransferMode( bool ):
0000    56                        PUSH        SI 
0001    89 C6                     MOV         SI,AX 
0003    8E DA                     MOV         DS,DX 
0005    84 DB                     TEST        BL,BL 
0007    74 04                     JE          L$82 
0009    B0 01                     MOV         AL,0x01 
000B    EB 02                     JMP         L$83 
000D                          L$82:
000D    30 C0                     XOR         AL,AL 
000F                          L$83:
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
0000                          L$84:
0000                          bool far DOSNetworkDriver::IsConnected():
0000    53                        PUSH        BX 
0001    89 C3                     MOV         BX,AX 
0003    8E DA                     MOV         DS,DX 
0005    8A 47 14                  MOV         AL,byte ptr 0x14[BX] 
0008    84 C0                     TEST        AL,AL 
000A    74 02                     JE          L$85 
000C    B0 01                     MOV         AL,0x01 
000E                          L$85:
000E    5B                        POP         BX 
000F    CB                        RETF        

Routine Size: 16 bytes,    Routine Base: W?IsConnected$:DOSNetworkDriver$f()q + 0000

No disassembly errors

List of external references

SYMBOL
-------

Segment: DOSNet_DATA2 BYTE USE16 00000295 bytes
0000    42 4F 4F 54 20 6E 65 74 20 70 61 72 73 65 45 6E BOOT net parseEn
0010    76 20 62 65 67 69 6E 00 42 4F 4F 54 20 6E 65 74 v begin.BOOT net
0020    20 70 61 72 73 65 45 6E 76 20 64 6F 6E 65 20 72  parseEnv done r
0030    65 73 75 6C 74 3D 25 64 00                      esult=%d.
0039                          L$86:
0039    46 61 69 6C 65 64 20 69 6E 20 70 61 72 73 65 45 Failed in parseE
0049    6E 76 28 29 0A 00 42 4F 4F 54 20 6E 65 74 20 69 nv()..BOOT net i
0059    6E 69 74 53 74 61 63 6B 20 62 65 67 69 6E 20 72 nitStack begin r
0069    65 71 3D 25 64 20 72 69 6E 67 3D 25 64 00 42 4F eq=%d ring=%d.BO
0079    4F 54 20 6E 65 74 20 69 6E 69 74 53 74 61 63 6B OT net initStack
0089    20 64 6F 6E 65 20 72 65 73 75 6C 74 3D 25 64 00  done result=%d.
0099                          L$87:
0099    46 61 69 6C 65 64 20 74 6F 20 69 6E 69 74 69 61 Failed to initia
00A9    6C 69 7A 65 20 54 43 50 2F 49 50 0A 00 42 4F 4F lize TCP/IP..BOO
00B9    54 20 6E 65 74 20 73 6C 65 65 70 3D 25 64 20 72 T net sleep=%d r
00C9    65 6C 65 61 73 65 54 69 6D 65 73 6C 69 63 65 20 eleaseTimeslice 
00D9    64 69 73 61 62 6C 65 64 20 6C 65 67 61 63 79 3D disabled legacy=
00E9    25 64 00 42 4F 4F 54 20 6E 65 74 20 64 6E 73 20 %d.BOOT net dns 
00F9    63 6F 6E 73 65 72 76 61 74 69 76 65 3D 25 64 00 conservative=%d.
0109    42 4F 4F 54 20 6E 65 74 20 72 65 71 75 65 73 74 BOOT net request
0119    20 61 6C 6C 6F 63 20 62 65 67 69 6E 20 69 6E 64  alloc begin ind
0129    65 78 3D 25 64 00                               ex=%d.
012F                          L$88:
012F    43 6F 75 6C 64 20 6E 6F 74 20 61 6C 6C 6F 63 61 Could not alloca
013F    74 65 20 6D 65 6D 6F 72 79 20 66 6F 72 20 48 54 te memory for HT
014F    54 50 20 72 65 71 75 65 73 74 00 42 4F 4F 54 20 TP request.BOOT 
015F    6E 65 74 20 73 6F 63 6B 65 74 20 61 6C 6C 6F 63 net socket alloc
016F    20 62 65 67 69 6E 20 69 6E 64 65 78 3D 25 64 00  begin index=%d.
017F                          L$89:
017F    43 6F 75 6C 64 20 6E 6F 74 20 61 6C 6C 6F 63 61 Could not alloca
018F    74 65 20 6D 65 6D 6F 72 79 20 66 6F 72 20 54 43 te memory for TC
019F    50 20 73 6F 63 6B 65 74 00                      P socket.
01A8                          L$90:
01A8    4E 65 74 77 6F 72 6B 20 69 6E 74 65 72 66 61 63 Network interfac
01B8    65 20 69 6E 69 74 69 61 6C 69 73 65 64 0A 00 42 e initialised..B
01C8    4F 4F 54 20 6E 65 74 20 69 6E 69 74 20 63 6F 6D OOT net init com
01D8    70 6C 65 74 65 00 42 4F 4F 54 20 6E 65 74 20 64 plete.BOOT net d
01E8    72 69 76 65 72 20 73 68 75 74 64 6F 77 6E 20 62 river shutdown b
01F8    65 67 69 6E 20 63 6F 6E 6E 65 63 74 65 64 3D 25 egin connected=%
0208    64 00 42 4F 4F 54 20 6E 65 74 20 72 65 71 75 65 d.BOOT net reque
0218    73 74 20 73 74 6F 70 20 69 6E 64 65 78 3D 25 64 st stop index=%d
0228    00 42 4F 4F 54 20 6E 65 74 20 73 6F 63 6B 65 74 .BOOT net socket
0238    20 63 6C 6F 73 65 20 69 6E 64 65 78 3D 25 64 00  close index=%d.
0248    42 4F 4F 54 20 6E 65 74 20 65 6E 64 53 74 61 63 BOOT net endStac
0258    6B 20 62 65 67 69 6E 00 42 4F 4F 54 20 6E 65 74 k begin.BOOT net
0268    20 65 6E 64 53 74 61 63 6B 20 64 6F 6E 65 00 42  endStack done.B
0278    4F 4F 54 20 6E 65 74 20 64 72 69 76 65 72 20 73 OOT net driver s
0288    68 75 74 64 6F 77 6E 20 64 6F 6E 65 00          hutdown done.

Comdat: void (far * const far __vftbl[])() SEGMENT ANY 'DOSNet_DATA1' 00000034 bytes
0000                          void (far * const far __vftbl[])():
0000    00 00 00 00                                     ....
0004    00 00 00 00                                     DD	void far DOSNetworkDriver::Init()
0008    00 00 00 00                                     DD	void far DOSNetworkDriver::Shutdown()
000C    00 00 00 00                                     DD	void far DOSNetworkDriver::Update()
0010    00 00 00 00                                     DD	void far DOSNetworkDriver::UpdateIdle()
0014    00 00 00 00                                     DD	L$81
0018    00 00 00 00                                     DD	L$84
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
0012    75 04                     JNE         L$91 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$92 
0018                          L$91:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$93 
0026                          L$92:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$93:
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
0012    75 04                     JNE         L$94 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$95 
0018                          L$94:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$96 
0026                          L$95:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$96:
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
			DOSNet_TEXT		000005B2
bool far DOSTCPSocket::IsConnectComplete()
			DOSNet_TEXT		00000585
char unsigned volatile far CtrlBreakDetected
			_BSS			00000000
far DOSNetworkDriver::DOSNetworkDriver()
			DOSNet_TEXT		00000026
far DOSTCPSocket::DOSTCPSocket()
			DOSNet_TEXT		000004B8
HTTPRequest far * far DOSNetworkDriver::CreateRequest()
			DOSNet_TEXT		000003CC
int far DOSNetworkDriver::ResolveAddress( char const far *, char unsigned far *, bool )
			DOSNet_TEXT		00000416
int far DOSTCPSocket::Connect( char unsigned far *, int )
			DOSNet_TEXT		00000559
int far DOSTCPSocket::Receive( char unsigned far *, int )
			DOSNet_TEXT		0000052F
int far DOSTCPSocket::Send( char unsigned far *, int )
			DOSNet_TEXT		00000502
NetworkTCPSocket far * far DOSNetworkDriver::CreateSocket()
			DOSNet_TEXT		0000043D
void far ctrlBreakHandler()
			DOSNet_TEXT		00000000
void far DOSNetworkDriver::DestroyRequest( HTTPRequest far * )
			DOSNet_TEXT		00000405
void far DOSNetworkDriver::DestroySocket( NetworkTCPSocket far * )
			DOSNet_TEXT		000004A9
void far DOSNetworkDriver::DriveLegacyNetwork()
			DOSNet_TEXT		00000270
void far DOSNetworkDriver::DriveNetwork( bool )
			DOSNet_TEXT		000002EB
void far DOSNetworkDriver::DriveRequests()
			DOSNet_TEXT		0000033B
void far DOSNetworkDriver::Init()
			DOSNet_TEXT		0000006C
void far DOSNetworkDriver::LogDriverStats( char const far * )
			DOSNet_TEXT		000004B7
void far DOSNetworkDriver::ProcessPackets( bool )
			DOSNet_TEXT		00000365
void far DOSNetworkDriver::Shutdown()
			DOSNet_TEXT		00000185
void far DOSNetworkDriver::Update()
			DOSNet_TEXT		00000217
void far DOSNetworkDriver::UpdateIdle()
			DOSNet_TEXT		00000243
void far DOSTCPSocket::Close()
			DOSNet_TEXT		00000611
void far DOSTCPSocket::RefreshReceiveWindow()
			DOSNet_TEXT		000005DA
void far DOSTCPSocket::SetSock( TcpSocket far * )
			DOSNet_TEXT		000004D2
